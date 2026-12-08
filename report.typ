#import "template-style.typ": report
#import "title-page-template.typ": title-page
#show: report
#title-page(subject: "Информационная безопасность", work-type: "Лабораторная работа", work-number: [7 #linebreak() Безопасность браузера и анализ сетевого трафика], student-name: "Григорьев Давид Владимирович", student-group: "Р3415", reviewer-name: "Маркина Татьяна Анатольевна", city: "Санкт-Петербург", year: "2026")
#pagebreak()
= Настройки безопасности браузера
19 октября 2026 года работа выполнена в Firefox 158.0 в отдельном лабораторном профиле. Включён режим Strict расширенной защиты от отслеживания и отключено предложение сохранять пароли. Strict ограничивает трекеры; на некоторых сайтах возможны нарушения работы.
#figure(image("evidence/01-tracking-strict.png", width: 66%), caption: [Расширенная защита: Strict.])
#figure(image("evidence/02-password-saving-off.png", width: 66%), caption: [Сохранение паролей отключено.])
#pagebreak()
После анализа очищены cookies и кэш профиля: Ctrl+Shift+Delete → Everything → Cookies and site data и Temporary cached files and pages → Clear. Повторное открытие диалога показало нулевой объём. Основной профиль пользователя не изменялся.
#figure(image("evidence/03-clear-cookies-cache.png", width: 66%), caption: [Параметры очистки лабораторного профиля.])
#figure(image("evidence/09-after-clear.png", width: 66%), caption: [После очистки: cookies и кэш — 0 bytes.])
#pagebreak()
= Анализ сетевого трафика
В Network исследована учебная форма #link("https://the-internet.herokuapp.com/login")[The Internet]. GET `/login` вернул 200 и HTML (`content-type: text/html;charset=utf-8`). В форму введены вымышленные `lab7-test-user` и `Lab7-Test-Only!`.
#figure(image("evidence/04-get-headers.png", width: 65%), caption: [Выделенный GET и заголовки ответа.])
Отправка формы вызвала POST `/authenticate` с ответом 303 и возвратом на `/login`: имя пользователя неверно. В запросе `Content-Type: application/x-www-form-urlencoded`, `Content-Length: 50`. Accept описывает допустимые ответы; Accept-Language — предпочитаемый язык; Cookie передаёт состояние сессии.
#figure(image("evidence/07-post-request-headers.png", width: 65%), caption: [Заголовки POST-запроса формы входа.])
#pagebreak()
= Передача логина и пароля
#figure(image("evidence/06-post-payload.png", width: 78%), caption: [Тестовые данные в теле POST.])
#figure(image("evidence/08-tls.png", width: 78%), caption: [Защита соединения: TLSv1.3.])
Обычно логин и пароль передают в теле POST по HTTPS, как в этой форме. В DevTools они читаемы, поскольку браузер показывает содержимое до шифрования. По сети HTTP-запрос защищает TLS; POST сам по себе не шифрует. На снимке Security — TLSv1.3 и TLS_AES_128_GCM_SHA256.
#pagebreak()
= Контрольные вопросы
== Что такое cookies и какую угрозу конфиденциальности они могут нести?
Cookies — записи, которые браузер хранит и отправляет в подходящих запросах с учётом домена, пути и атрибутов. Идентификаторы позволяют связывать посещения и строить профиль интересов. Кража сессионной cookie может позволить использовать чужую сессию.
== Почему важно передавать данные формы входа по HTTPS?
TLS шифрует запрос с паролем, защищает целостность обмена и позволяет проверить подлинность сервера. При HTTP атакующий с доступом к трафику может прочитать пароль или подменить страницу. Видимость тела в DevTools не означает открытой передачи по сети.
== Чем опасна функция «Сохранить пароль» в браузере?
При доступе к разблокированной сессии ОС или заражении компьютера злоумышленник может использовать сохранённые данные. Компрометация аккаунта синхронизации тоже создаёт риск. Просмотр и экспорт могут требовать подтверждения ОС или основного пароля; автозаполнение привязано к сайту, а не к внешнему сходству домена.
= Вывод
Настроена защита лабораторного профиля Firefox, отключено сохранение паролей, очищены cookies и кэш. Через Network изучены GET, POST и заголовки; форма отправляет тестовые данные в теле POST по соединению TLS.
Источники: #link("https://support.mozilla.org/en-US/kb/enhanced-tracking-protection-firefox-desktop")[Mozilla: защита от отслеживания]; #link("https://support.mozilla.org/en-US/kb/password-manager-remember-delete-edit-logins")[Mozilla: менеджер паролей]; #link("https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Cookies")[MDN: cookies].
