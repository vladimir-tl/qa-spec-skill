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
| `Order status displayed successfully with valid tracking code` | `status validation` | Status of what? "validation" is not an outcome; no condition |
| `Existing order found successfully` | `search for existing order` | Object and condition are fine; only the outcome is missing |
| `Deleted order not found by search` | `search for deleted order` | Same — add only the outcome |
| `Order status lookup failed with 404 for incorrect tracking code` | `status validation with incorrect tracking code` | Has a condition, but the object is vague and there is no outcome |

If the requirements do not say what the outcome is (e.g. what happens on repeated deletion), the title cannot be written — ask (Create mode) or write `[clarify: expected outcome]` (Review mode).

RU: `Заказ успешно создан с заполненными обязательными полями` / `Заказ не создаётся без обязательных полей`.

## Rules

- **Preconditions** describe the state before the test and hold all test data: which account exists, its username and password, what data is already in the system. Not actions to perform ("Run TC-001" is wrong — describe the state instead).
- **Steps do not repeat test data** from preconditions: "Enter username", not "Enter username customer@test.com" — the value is already in Preconditions.
- **Action** — one user action: click, enter, open, select. Not a check ("Verify…" is wrong — that belongs in Expected Result).
- **Expected Result** — what the tester observes after this step: a field value, a message text, a page/URL, an element state. No "works", "correct", "successfully" on their own.
- **One test case = one goal.** Positive and negative scenarios are separate test cases.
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
