# Test case

## Fields

| EN | RU | Required | Rules |
|---|---|---|---|
| ID | ID | yes | `TC-NNN`, unique |
| Title | Название | yes | Answers "what do we check": `Login as regular customer`, not `Login test 1` |
| Type | Тип | no | One of: `Functional`, `UI`, `API`, `Security`, `Performance`, `Usability` |
| Suite | Набор (Suite) | no | Functional area: `login`, `cart`, `profile` |
| Tags | Теги | no | Zero or more of: `Smoke`, `Regression`, `Positive`, `Negative`, `Localization`, `Accessibility` |
| Preconditions | Предусловия | — | System state **and concrete test data** |
| Test Steps | Шаги | yes, ≥ 1 | Each step = Action + Expected Result |
| Action | Действие | yes | One action per step |
| Expected Result | Ожидаемый результат | **yes, for every step** | Observable and concrete |

There is **no Priority** field. Important cases are marked with the `Smoke` tag.
Parameterized tests are not used.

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
Title:          Login as regular customer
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
Title:          Login with wrong password is rejected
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
