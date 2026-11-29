# Review guide

Go through the list for the artifact. Every violation becomes an issue with a concrete place, a fix and a "Was → Suggested" example. **No score or grade.**

Order issues:
1. Wrong or untestable — the check cannot be executed or checks the wrong thing; expected result missing or contradicts requirements.
2. Missing information — no test data, no environment, vague steps.
3. Wording and format — "Check that…", multiple checks in one row, formatting.

## Checklist

- [ ] Format fits the situation: test-data column present when checks rely on input values (or the assignment's format is followed).
- [ ] Each row is a statement of expected behavior; no «Проверить, что…» / "Check that…".
- [ ] One row = one check (watch for «и» / "and" joining two checks). Two properties of the same UI element seen at once (logo and title, label and placeholder) are fine — not an issue.
- [ ] List format without Status (before a run) is valid — not an issue.
- [ ] Statements are specific: «Фильтры работают» is too vague.
- [ ] Negative checks are present (empty, spaces only, invalid values).
- [ ] Test data is concrete; one value per row; no «валидное значение».
- [ ] Boundary values cover both sides of each limit.
- [ ] Paired checks present (increase ↔ decrease, add ↔ delete, enable ↔ disable).
- [ ] No duplicates.

### Run results (checklist with statuses)

- [ ] Every row has a status: `Passed` or `Failed`.
- [ ] Every `Failed` row has a bug ID in Comment.
- [ ] Every bug ID in Comment has a bug report with the same ID.
- [ ] `Passed` rows do not carry bug IDs.
- [ ] The bug report actually describes the failed check (same behavior).

### Run results (test cases)

Same rules for a test run table (ID | Title | Type | Result | Executed | Bug), e.g. exported from a test management tool:

- [ ] Every `Failed` test case has a bug ID in the Bug column («—» or empty is an issue). This is the **main finding** — put it first.
- [ ] A failure note («Account is not locked after 5 attempts — 6th attempt with the correct password succeeds») is good material, but it is **not** a bug report. Say so, and suggest a bug report built from it: title in *where — what — condition* form, Severity/Priority with a short reason, steps, expected / actual. Unknown details (environment, exact steps) stay as placeholders — do not invent them.
- [ ] `Passed` test cases do not carry bug IDs.
- [ ] If the run shows only part of the results (e.g. 3 of 12), say which ones were reviewed.
- [ ] Titles visible in the run are checked by the usual title rules, as secondary findings after the bug ID.
- [ ] A checklist run in a TMS may show the bug ID on the checklist row (`CL-2` … Failed … `BUG-1`) rather than on the failed item — fine when one item failed. If several items failed with different bugs, ask which bug belongs to which item.
- [ ] If the bug report itself is not shown, say the ID is present but the report was not checked — do not assume it is wrong or right.
- [ ] A correct run is said to be correct. Coverage gaps in the checklist itself (e.g. counter increase without decrease) may be offered as an optional note, not as a run issue.

## Test case

- [ ] ID `TC-NNN`, unique; Title present.
- [ ] **Title is complete and unambiguous** (MUST): object, outcome and condition are all present.
- [ ] **Title signals success or failure** (MUST).
- [ ] The object is specific (`Order status`, not `status`); `validation` / `check` / `verification` alone is not an outcome; filler words «Пробуем», «Попытка», «Проверяем», "Try to" are removed.
- [ ] One title = one transition / one value: two target statuses or values in one title («на INPROGRESS, DELIVERED») → split into separate cases.
- [ ] If only the outcome is missing, flag only that — don't ask for extra details beyond object / outcome / condition.
- [ ] Type (if set) is one of the allowed values; Tags (if set) are from the allowed list.
- [ ] Preconditions describe state and hold the concrete test data; they do not reference other test cases.
- [ ] Preconditions do not name a tool (Postman, Swagger, curl) and do not contain actions (sending a request is a step).
- [ ] Title matches what the steps actually do (e.g. not «регистрация» for a `/login` request).
- [ ] No «валидный логин / пароль» instead of concrete values.
- [ ] Steps contain no tool UI details («нажимаем SEND», «вводим адрес») and name the exact method + endpoint, not «нужный».
- [ ] No measuring tool in steps («С помощью Inspect проверить контрастность») — the step is an action, the threshold goes into Expected Result.
- [ ] Title has exact values (not «более 10») and no unexplained abbreviations.
- [ ] Steps contain no test data that should be in Preconditions.
- [ ] Every step has an Action with exactly one action («Enter username and password» → two steps).
- [ ] No action is skipped: an Expected Result does not describe what happens after an action that is not in the steps (redirect without a 'Sign in' click step).
- [ ] **Every step has an Expected Result**; it is observable and concrete.
- [ ] Expected Result does not contradict its Action and is caused by it: «Click 'Sign in'» → «Button is inactive» is impossible — the button state belongs to the previous step.
- [ ] No "Verify…" as an Action.
- [ ] One goal per test case; positive and negative separated.
- [ ] One platform / viewport per case (desktop and mobile split); UI layout and functional flow split. «Repeat on mobile…», «on both layouts» → split the case.
- [ ] No Priority field expected; no parameterization.
- [ ] **Suite / set of cases:** if every case is positive (only the happy path), flag it as suspicious and suggest the obvious negative cases. A coverage note after the case findings, not an error in a case. Not an issue if the assignment asked for exactly one positive case.

## Bug report

- [ ] ID `<PREFIX>-<number>`, unique, matches the checklist Comment.
- [ ] Title follows *where — what — under which condition*; no bare «не работает» / "doesn't work".
- [ ] API bug title names method + endpoint and the concrete actual value (code / field); no bare «неверный код», «некорректное тело ответа».
- [ ] Severity and Priority present, values from the allowed lists, and plausible for the described impact.
- [ ] Bug title describes the actual bug, not the test («Неуспешная попытка …» is a test case title).
- [ ] Steps: no Postman tabs / «Send», no «Проверить…» step, no «любой заказ» — concrete data and the state the bug depends on.
- [ ] Steps numbered, one action each, reproducible from scratch. Action comes before its data (not a JSON body first and the request after it); no «свой токен».
- [ ] Expected and actual results both present and concrete; actual quotes exact error text.
- [ ] Environment: UI bug — browser + version and OS + version; API bug — the stand (base URL), not browser / OS / Postman.
- [ ] One problem per report (a list of many elements + a different issue like section order → split).
- [ ] Actual result is an observed fact, not a restated requirement («At least 16 px»); items with no observed deviation are not bugs.
- [ ] Steps are actions, not a list of elements or requirements; Actual / Expected values are tied to elements; design bugs link the Figma frame.
- [ ] Missing preconditions or attachments are **not** issues.

## Coverage (only with requirements)

- [ ] Every requirement statement has at least one check / test case.
- [ ] Every input field has negative and boundary checks.
- [ ] States and forbidden transitions covered, if the feature has statuses.
- [ ] Roles/permissions covered, if the feature has them.

List each gap as: requirement → what is missing → suggested check (in the artifact's format).

## Typical student mistakes

| Was | Suggested |
|---|---|
| «Проверить, что задача добавляется» | «Задача добавляется кнопкой „Добавить“» |
| «Фильтры работают корректно» | Two rows: «Фильтр „Выполненные“ показывает только выполненные задачи», «Фильтр „Активные“ показывает только активные задачи» |
| Test data: «валидное имя» | `Anna` |
| Test data: «2, 50 символов» in one row | Two rows, one value each |
| Step Expected Result empty | "Password is entered and masked" |
| Test case title: "Deleting the same order again" | "Deletion of an already deleted order failed with 404" |
| Title: «Пробуем сменить статус принятого заказа с ACCEPTED сразу на DELIVERED» | «Смена статуса заказа с ACCEPTED сразу на DELIVERED отклонена» (if the requirements forbid the transition) |
| Title: «Пробуем сменить статус заказа с OPEN сразу на INPROGRESS, DELIVERED» | Two cases: «Смена статуса заказа с OPEN сразу на INPROGRESS отклонена», «Смена статуса заказа с OPEN сразу на DELIVERED отклонена» (if the requirements forbid skipping statuses) |
| Test case title: "status validation" | "Order status displayed successfully with valid tracking code" |
| Test case title: "Login as regular customer" | "User logged in successfully with valid customer credentials" |
| Step: "Enter username and password" — Expected: "sign in button activated and can be clicked page redirects to a create order page" | 1 "Enter username" → "Username is shown in the field"; 2 "Enter password" → "Password is masked; 'Sign in' button becomes active"; 3 "Click 'Sign in'" → "Create order page opens" |
| Suite «Login» with one case «Log in with valid credentials» | Coverage note: add «Login failed with wrong password», «Login failed for unregistered user», «'Sign in' button inactive with empty fields» (per requirements) |
| TC «Verify that the checkout layout works on desktop and mobile» (Type: Non Functional): step 2 «Repeat on a mobile device…», step 3 «…place the order on both layouts» | Three cases: «Checkout form fields, order summary and 'Place order' button displayed on desktop (1440 px)» (UI); the same for mobile (375 px) (UI); «Order placed successfully with valid required fields» (Functional) — platform in Preconditions, steps are actions |
| TC «Попытка входа с логином длиной в 1 знак»: шаг 3 «Нажать 'Sign in'» → «Кнопка будет неактивна» | «Кнопка 'Sign in' неактивна при логине из 1 символа»; Preconditions: логин `a`, пароль `Passw0rd!`; шаг 1 «Ввести логин» → «В поле Login отображается `a`»; шаг 2 «Ввести пароль» → «Пароль скрыт точками; кнопка 'Sign in' неактивна». Шаг 3 с кликом убрать (или «Ничего не происходит, пользователь остаётся на странице входа») |
| TC-068 «Контрастность текста в окне для ввода кода заказа» (Type: Functional): шаг 1 «С помощью Inspect проверить контрастность "Enter the tracking code"» → «Контрастность будет 4.5:1»; шаг 2 «С помощью Inspect проверить контрастность "track"» — без Expected Result | «Контраст текста в окне ввода кода заказа соответствует WCAG AA» (Type: Usability); Preconditions: открыта главная страница; шаг 1 «Открыть окно ввода кода заказа» → «Контраст текста-подсказки 'Enter the tracking code' к фону поля ≥ 4.5:1; контраст текста кнопки 'track' к фону кнопки ≥ 4.5:1». Инструмент не указывать; авторизация в Preconditions — только если окно без неё недоступно |
| Expected Result: "Login successful" | "Redirect to dashboard; username shown in the header" |
| Title: «Создание более 10 курьеров в TD» | «Создание 11-го курьера <успешно / отклонено с кодом …> при 10 уже созданных курьерах» — outcome from the requirements |
| Preconditions: «В Postman адрес - POST https://…/users/courier» | Preconditions: «В системе уже создано 10 курьеров: `courier01` … `courier10`»; step 1 Action: «Отправить `POST /users/courier` с данными 11-го курьера» |
| Title: «Проверка статуса INPROGRESS» | «Заказ в статусе INPROGRESS <отображается / не отображается> в списке доступных заказов» — object is the order, outcome from the requirements |
| Step: «В адресе запросов введен нужный метод и эндпоинт, нажимаем SEND» | Step: «Отправить `GET /orders/available`»; Expected Result: concrete status code and body content |
| Title: «Успешная регистрация логина в роли Студент» with request `/login/student` | «Студент успешно авторизован с валидными логином и паролем» — or fix the request if registration was meant |
| Preconditions: «Открыт в POSTMAN https://…/login/student» | «Существует аккаунт студента: логин `student01`, пароль `Passw0rd!`» |
| Step: «Вводим тело запроса с валидным логином и паролем и нажимаем SEND» | «Отправить `<METHOD> /login/student` с логином и паролем из предусловий» + Expected Result (code, token in the body) |
| Preconditions: "Run TC-001" | "User is logged in as `customer@test.com`" |
| Bug title: «Не работает смена пароля» | «Смена пароля: ошибка „Что-то пошло не так“ при нажатии „Сменить пароль“» |
| Bug title: «Неверный код» | «POST /orders: код 500 вместо 400 при пустом поле name» (or template `<METHOD> <endpoint>: код <фактический> вместо <ожидаемый> при <условие>` if details are unknown) |
| Bug title: «Некорректное тело ответа» | «GET /orders/{id}: в теле ответа нет поля status» |
| Bug step: «1. { …JSON… } Используя свой токен отправить POST …/orders» | «1 Авторизоваться как `student01` / `Passw0rd!` 2 Отправить `POST /orders` с токеном из шага 1 и телом: { … }» |
| Bug title: «Заказ создаётся с номером телефона длиной в 13 символов.» | «POST /orders: заказ создаётся (<код>) вместо <ожидаемый код> при customerPhone длиной 13 символов» |
| Environment: «Chrome» | `Chrome v155, MacOS Ventura 13` |
| Bug title: «Неуспешная попытка завершить доставку без её начала» | «PUT /orders/{id}/status: статус меняется на DELIVERED без начала доставки» (actual behavior from the report) |
| Bug steps: «Во вкладке "Authorization" выбрать "Bearer Token"…», «Во вкладке "Body" ввести статус…», «Нажать "Send"», «Проверить код ответа» | «1 Авторизоваться курьером: POST /login/courier, `<логин>` / `<пароль>` 2 Отправить `PUT /orders/<id>/status` (заказ в статусе ACCEPTED) с токеном из шага 1 и телом `{"status": "DELIVERED"}`»; code and body go to Actual result |
| Bug title: "Font size for Order Summary" | "Checkout: «Order summary» heading is <actual> instead of <Figma value>" |
| Bug steps: list of elements («Brand name», «Total», «Button label»…) | «1 Open the Checkout page 2 Scroll to Order summary»; element values → Expected / Actual |
| Actual: «Font on Desktop = 28 Medium» ×4 | «"Order summary" heading: 22 Medium» — one line per element |
| Environment: «Version 157.0.8103.79 (Official Build) (arm64)» | `Chrome 157.0.8103.79, macOS <version>, window 1440 px` |
| Bug title: "Star Icon on Figma not appearing on actual site" | "Header: black bucket icon shown beside «Nordic Shop» instead of blue star icon (Figma)" |
| Actual: «At least = 16 px», «At least = 4.5:1», «Tabs only and keyboard» | The measured value («Body text is 14 px») — or remove the item if there is no deviation; each real deviation is its own bug |
| API bug environment: «Windows 11 Home 26H2, Brave v 1.100.58» | `Стенд: https://backend.tallinn-learning.ee` |
| Test run: TC-003 `Failed`, Bug «—» | Bug: `BUG-1` + bug report «Вход: аккаунт не блокируется после 5 неверных паролей — 6-я попытка с верным паролем успешна» |
| `Failed` with empty Comment | `Failed`, Comment: `TL-004` + bug report TL-004 |
