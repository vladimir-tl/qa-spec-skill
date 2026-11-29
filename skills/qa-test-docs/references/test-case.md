# Test case

## Fields

| EN | RU | Required | Rules |
|---|---|---|---|
| ID | ID | yes | `TC-NNN`, unique |
| Title | Название | yes | **MUST be complete and unambiguous, and signal success or failure** — see "Title" below |
| Type | Тип | no | One of: `Functional`, `UI`, `API`, `Security`, `Performance`, `Usability` |
| Suite | Набор (Suite) | no | Functional area: `login`, `cart`, `profile` |
| Tags | Теги | no | Zero or more of: `Smoke`, `Regression`, `Positive`, `Negative`, `Localization`, `Accessibility` |
| Preconditions | Предусловия | — | System state **and concrete test data** |
| Test Steps | Шаги | yes, ≥ 1 | Each step = Action + Expected Result |
| Action | Действие | yes | One action per step |
| Expected Result | Ожидаемый результат | **yes, for every step** | Observable and concrete |

There is **no Priority** field. Important cases are marked with the `Smoke` tag.
Parameterized tests are not used.

## Title

Formula: **`<object / action> <outcome> <condition>`**

- **MUST: the title is complete and unambiguous** — it has all three parts: object, outcome, condition. Reading only the title, it cannot be understood in two ways. The condition may be part of the object phrase (`existing order`, `already deleted order`). An incomplete title is an issue in review.
- **MUST: the title says whether the scenario ends in success or failure** — `created successfully`, `failed`, `is rejected`, `is not added`. A title without an outcome is an issue in review.
- **The object is specific, with details**: status *of what* — `Order status`, `Payment status`, not just `status`. Any domain is fine; what matters is that the title says exactly what is checked.
- Words like `validation`, `check`, `verification`, `test` **are not an outcome** — they name a process, not a result.
- **Title matches what the case does.** If the title says «регистрация» but the request is `/login/student`, the title or the steps are wrong — flag the mismatch and ask which one is meant; do not silently pick one.
- **Filler words describing the tester's attempt** — «Пробуем», «Попытка», «Проверяем», «Пытаемся», "Try to", "Attempt to" — are removed. They describe what the tester does, not what the system does, and hide the missing outcome. Replace them with the outcome: «Пробуем сменить статус … на DELIVERED» → «Смена статуса … на DELIVERED отклонена».
- **The condition is a state, not the tester's action.** «поле customerName оставляем пустым», «не заполняем», «вводим 1 символ» describe what the tester does — rewrite them as the state of the data: «при пустом поле customerName», «без поля», «с логином из 1 символа». Same reason as filler words: the title says what the system does under which condition.
- **One title = one transition / one value.** Two target statuses or values in one title («с OPEN сразу на INPROGRESS, DELIVERED», «с логином из 1 и 51 символа») are two checks: if one passes and the other fails, the case result is ambiguous. Split into separate cases, one value each: «Смена статуса заказа с OPEN сразу на INPROGRESS отклонена», «Смена статуса заказа с OPEN сразу на DELIVERED отклонена».
- **Don't ask for more than the formula.** If the object and condition are already clear and only the outcome is missing, the only issue is the missing outcome. Don't demand extra details such as which field the search uses.
- The condition tells the case apart from its neighbours: `with valid mandatory data` / `without mandatory data`.
- Positive and negative cases form a pair with mirrored titles.
- "successfully" / «успешно» is fine in the title (short summary); it is still forbidden in Expected Result, which must be concrete.

| Good | Bad | Why bad |
|---|---|---|
| `Order created successfully with valid mandatory data` | `Create order` | No outcome, no condition |
| `Order creation failed without mandatory data` | `Order test 2` | Says nothing about what is checked |
| `User logged in successfully with valid customer credentials` | `Login as regular customer` | No outcome |
| `Login failed with wrong password` | `Wrong password` | No object, no outcome |
| `Deletion of an already deleted order failed with 404` | `Deleting the same order again` | Describes the action only; no outcome |
| `Смена статуса заказа с ACCEPTED сразу на DELIVERED отклонена` | `Пробуем сменить статус принятого заказа с ACCEPTED сразу на DELIVERED` | Object and condition are clear; «Пробуем» is a filler word, there is no outcome |
| `Смена статуса заказа с OPEN сразу на INPROGRESS отклонена` + `Смена статуса заказа с OPEN сразу на DELIVERED отклонена` (two cases) | `Пробуем сменить статус заказа с OPEN сразу на INPROGRESS, DELIVERED` | Two transitions in one case; «Пробуем» is a filler word; no outcome |
| `Создание заказа отклонено с кодом 400 при пустом поле customerName` | `Создание заказа поле customerName остовляем пустым` | No outcome; the condition describes the tester's action («оставляем»), not a state |
| `Order status displayed successfully with valid tracking code` | `status validation` | Status of what? "validation" is not an outcome; no condition |
| `Existing order found successfully` | `search for existing order` | Object and condition are fine; only the outcome is missing |
| `Deleted order not found by search` | `search for deleted order` | Same — add only the outcome |
| `Order status lookup failed with 404 for incorrect tracking code` | `status validation with incorrect tracking code` | Has a condition, but the object is vague and there is no outcome |

If the requirements do not say what the outcome is (e.g. what happens on repeated deletion), the title cannot be written — ask (Create mode) or write `[clarify: expected outcome]` (Review mode).

RU: `Заказ успешно создан с заполненными обязательными полями` / `Заказ не создаётся без обязательных полей`.

## Rules

- **Preconditions** describe the state before the test and hold all test data: which account exists, its username and password, what data is already in the system. Not actions to perform ("Run TC-001" is wrong — describe the state instead).
- **Preconditions are tool-independent.** Do not name the tool (Postman, Swagger, curl, a browser): the case must stay valid whichever tool runs it. "В Postman адрес - POST https://…/users/courier" is wrong twice: it names the tool, and it is an action (sending a request), not a state.
- **The request itself is a step, not a precondition.** For API cases, method + endpoint + body go into Action ("Send `POST /users/courier` with the request body"). Preconditions may hold the base URL, auth and the data the request needs — and the system state the case depends on (e.g. "10 couriers already exist: `courier01` … `courier10`").
- **Steps are tool-independent too.** An API step is the request itself: "Send `GET /orders/available`". No tool UI details — "ввести адрес в строку запроса", "нажать SEND", "выбрать метод в выпадающем списке" are Postman clicks, not test steps.
- **UI checks do not name the measuring tool either.** «С помощью Inspect проверить контрастность…» — DevTools, Inspect, a contrast checker, a ruler extension are the tester's choice. The step is the user action that shows the element (open the window); the measurable criterion goes into Expected Result: «Контраст текста 'Enter the tracking code' к фону ≥ 4.5:1». And it is «≥ 4.5:1» (WCAG AA minimum), not «будет 4.5:1».
- **Steps name the exact request.** "Нужный метод и эндпоинт" is not a step — the reader does not know which. Write the method and endpoint.
- **"Valid data" is not test data.** «с валидным логином и паролем» in a step or precondition says nothing — Preconditions must hold the actual values (`student01` / `Passw0rd!`), the step refers to them.
- **A description of the value is not test data either.** «значение длиной в 1 знак» → Preconditions hold the value itself (`a`).
- **Steps do not repeat test data** from preconditions: "Enter username", not "Enter username customer@test.com" — the value is already in Preconditions.
- **Action** — one user action: click, enter, open, select. Not a check ("Verify…" is wrong — that belongs in Expected Result).
- **"and" in an Action usually means two steps.** «Enter username and password» is two actions → two steps, each with its own Expected Result.
- **No missing actions.** If an Expected Result describes something that only happens after another action (a redirect after clicking 'Sign in'), that action is missing — add it as its own step. The Expected Result of a step describes only what *this* step's action causes.
- **Expected Result does not contradict the Action.** «Нажать 'Sign in'» → «Кнопка будет неактивна» is impossible: an inactive button cannot be clicked, and its state is not caused by the click. The button state is the Expected Result of the step that leads to it (after entering the 1-character login: «Кнопка 'Sign in' неактивна»). If the case must show that clicking does nothing, the click step's Expected Result is what the tester sees after the click: «Ничего не происходит, пользователь остаётся на странице входа».
- **Expected Result** — what the tester observes after this step: a field value, a message text, a page/URL, an element state. No "works", "correct", "successfully" on their own.
- **Title uses exact values and no unexplained abbreviations.** "более 10 курьеров" is ambiguous (11? 50?) — name the exact value that the case tests ("11-й курьер", "при 10 уже созданных курьерах"). Abbreviations the reader may not know ("в TD") are spelled out or dropped.
- **One test case = one goal.** Positive and negative scenarios are separate test cases.
- **Don't mix platforms or kinds of checks in one case.** Desktop and mobile layouts are separate test cases (the platform / viewport goes into Preconditions). A layout check (UI) and a functional flow (placing an order) are separate cases too. Signals of a mixed case: a step «Repeat on mobile…», «on both layouts», «desktop and mobile» in the title, Expected Results that belong to different goals.
- **A suite with only positive cases is suspicious.** A login suite that has just «Log in with valid credentials» tests only the happy path. In review, note it and suggest the negative cases the feature obviously needs (wrong password, unregistered user, empty fields) — as a coverage note, not as an error in the case itself. If the assignment explicitly asked for one positive case, it is fine.
- Test cases are independent: each one can be run alone, starting from its preconditions.

## Example

```
TC-001
Title:          User logged in successfully with valid customer credentials
Type:           Functional
Suite:          login
Tags:           Smoke, Positive
Preconditions:  Account exists: username `customer@test.com`, password `Passw0rd!`.
                User is logged out.

| # | Action                 | Expected Result                         |
|---|------------------------|-----------------------------------------|
| 1 | Open the login page    | Login form with Username and Password fields is shown |
| 2 | Enter username         | Username is shown in the Username field |
| 3 | Enter password         | Password is entered and masked          |
| 4 | Click 'Login' button   | Redirect to dashboard; username shown in the header |
```

Negative pair:

```
TC-002
Title:          Login failed with wrong password
Type:           Functional
Suite:          login
Tags:           Negative
Preconditions:  Account exists: username `customer@test.com`, password `Passw0rd!`.
                Wrong password to use: `wrong123`. User is logged out.

| # | Action                    | Expected Result                         |
|---|---------------------------|-----------------------------------------|
| 1 | Open the login page       | Login form is shown                     |
| 2 | Enter username            | Username is shown in the Username field |
| 3 | Enter the wrong password  | Password is entered and masked          |
| 4 | Click 'Login' button      | Error "Invalid username or password" is shown; user stays on the login page |
```

If the exact error text is not in the requirements, ask the student (Create mode) or write `[clarify: error text]`.
