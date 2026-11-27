# Review guide

Go through the list for the artifact. Every violation becomes an issue with a concrete place, a fix and a "Was → Suggested" example. **No score or grade.**

Order issues:
1. Wrong or untestable — the check cannot be executed or checks the wrong thing; expected result missing or contradicts requirements.
2. Missing information — no test data, no environment, vague steps.
3. Wording and format — "Check that…", multiple checks in one row, formatting.

## Checklist

- [ ] Format fits the situation: test-data column present when checks rely on input values (or the assignment's format is followed).
- [ ] Each row is a statement of expected behavior; no «Проверить, что…» / "Check that…".
- [ ] One row = one check (watch for «и» / "and" joining two checks).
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

## Test case

- [ ] ID `TC-NNN`, unique; Title present.
- [ ] **Title is complete and unambiguous** (MUST): object, outcome and condition are all present.
- [ ] **Title signals success or failure** (MUST).
- [ ] The object is specific (`Order status`, not `status`); `validation` / `check` / `verification` alone is not an outcome.
- [ ] If only the outcome is missing, flag only that — don't ask for extra details beyond object / outcome / condition.
- [ ] Type (if set) is one of the allowed values; Tags (if set) are from the allowed list.
- [ ] Preconditions describe state and hold the concrete test data; they do not reference other test cases.
- [ ] Steps contain no test data that should be in Preconditions.
- [ ] Every step has an Action with exactly one action.
- [ ] **Every step has an Expected Result**; it is observable and concrete.
- [ ] No "Verify…" as an Action.
- [ ] One goal per test case; positive and negative separated.
- [ ] No Priority field expected; no parameterization.

## Bug report

- [ ] ID `<PREFIX>-<number>`, unique, matches the checklist Comment.
- [ ] Title follows *where — what — under which condition*; no bare «не работает» / "doesn't work".
- [ ] Severity and Priority present, values from the allowed lists, and plausible for the described impact.
- [ ] Steps numbered, one action each, reproducible from scratch.
- [ ] Expected and actual results both present and concrete; actual quotes exact error text.
- [ ] Environment has browser + version and OS + version.
- [ ] One problem per report.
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
| Test case title: "status validation" | "Order status displayed successfully with valid tracking code" |
| Test case title: "Login as regular customer" | "User logged in successfully with valid customer credentials" |
| Expected Result: "Login successful" | "Redirect to dashboard; username shown in the header" |
| Preconditions: "Run TC-001" | "User is logged in as `customer@test.com`" |
| Bug title: «Не работает смена пароля» | «Смена пароля: ошибка „Что-то пошло не так“ при нажатии „Сменить пароль“» |
| Environment: «Chrome» | `Chrome v155, MacOS Ventura 13` |
| `Failed` with empty Comment | `Failed`, Comment: `TL-004` + bug report TL-004 |
