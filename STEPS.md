# Ход работы — 19 октября 2026

Работа выполнена в Firefox 158.0 в отдельном лабораторном профиле `/tmp/lab7-firefox` (Xvfb :87). Настройки и данные основного профиля пользователя не изменялись. Скриншоты — реальные окна Firefox, снятые ImageMagick `import -window root`; запросы выполнены формой браузера, без Python requests.

1. В Settings → Privacy and security → Enhanced Tracking Protection → Advanced settings выбран **Strict** (`01-tracking-strict.png`). Он усиливает блокирование трекеров, но может нарушить работу отдельных сайтов.
2. В Passwords and autofill снят **Ask to save passwords** (`02-password-saving-off.png`).
3. Открыта учебная форма `https://the-internet.herokuapp.com/login`; в Network выбран GET `/login`: статус 200, HTTP/2, `content-type: text/html;charset=utf-8` (`04-get-headers.png`).
4. В форме введены только вымышленные `lab7-test-user` и `Lab7-Test-Only!`, нажата кнопка входа. В Network отфильтрован `authenticate` и выбран POST `/authenticate`: ответ 303, затем возвращение на `/login` с сообщением `Your username is invalid!`. Успешный вход для анализа передачи данных не требуется.
5. В Headers зафиксированы HTTPS URL, `Content-Type: application/x-www-form-urlencoded`, `Content-Length: 50`, Accept, Accept-Encoding, Accept-Language, Cookie и Host. Content-Type описывает формат тела, Accept — допустимые ответы, Cookie — состояние сессии. Сессионные cookies относятся только к изолированному учебному профилю, не к личным аккаунтам.
6. В Request видны поля username/password (`06-post-payload.png`); в Security видны TLSv1.3 и TLS_AES_128_GCM_SHA256 (`08-tls.png`). Читаемое тело в DevTools является представлением внутри браузера; транспорт зашифрован TLS.
7. Ctrl+Shift+Delete → Everything → выбраны только Cookies and site data и Temporary cached files and pages → Clear (`03-clear-cookies-cache.png`). Повторное открытие диалога показывает нулевой объём обоих пунктов (`09-after-clear.png`). Очистка выполнена после анализа, чтобы удалить накопившиеся учебные данные.

Вывод: логин и пароль обычно отправляют в теле POST по HTTPS, как в исследованной форме. POST не обеспечивает шифрование самостоятельно; защиту передачи даёт TLS. Доступный в DevTools пароль не доказывает передачу по сети открытым текстом.
