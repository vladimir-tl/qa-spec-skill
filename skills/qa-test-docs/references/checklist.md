# Checklist

## Two formats — choose by situation

**Basic** — when checks do not depend on specific input values (buttons, filters, flows).

| RU | № | Проверка | Статус | Комментарий |
|---|---|---|---|---|
| EN | # | Check | Status | Comment |

**With test data** — when checks are built with equivalence partitioning or boundary values (input fields, limits).

| RU | ID | Описание проверки | Тестовые данные | Статус |
|---|---|---|---|---|
| EN | ID | Check description | Test data | Status |

If the assignment prescribes columns, use the assignment's columns.

**List format (before a run)** — also valid, e.g. in a test management tool: ID (`CL-1`), Title, Description (environment / scope), numbered Items. No Status column is needed until the checklist is run — its absence is **not** an issue.

When creating a checklist, leave Status (and Comment) empty — the student fills them during the run.

## Status and comment

- `Passed` — the check passed.
- `Failed` — a bug was found. The bug ID goes into Comment (for example `TL-003`), and a bug report with this ID must exist.

## How to word a check

- A short **statement of expected behavior**, present tense, that is true when the check passes.
  - «Задача добавляется клавишей Enter» / "A task is added with the Enter key"
  - «Пустая задача не добавляется» / "An empty task is not added"
- The statement **is** the expected result — there is no separate expected-result column.
- **No** «Проверить, что…» / "Check that…" / "Verify…".
- **One row = one check.** "Task is added and the counter increases" → two rows: different elements, and one can fail while the other passes.
  - **Allowed in one row:** two properties of the **same UI element** seen in one look or one action — «The logo and the page title are shown», «Login and Password fields have labels and placeholders», «The password is masked and can be shown with the eye icon», «Error messages are red and shown next to the field they belong to». Do not flag these.
  - **Split** when the row joins different features, different actions, or results that are checked separately («Задача добавляется и счётчик увеличивается», «Фильтры работают»).
- Negative checks are statements too: «Задача из одних пробелов не добавляется».
- Be specific: «Фильтр „Выполненные“ показывает только выполненные задачи», not «Фильтры работают».

## Test data

- Only concrete values that match the check: `Ab`, `50 × "a"`, `-1`, `user@test.com`.
- Never "valid name", "some number", «корректный email».
- **One row = one value.** Each boundary or class gets its own row.

| ID | Описание проверки | Тестовые данные | Статус |
|---|---|---|---|
| 1 | Имя минимальной длины принимается | `Ab` (2 символа) | |
| 2 | Имя короче минимума не принимается | `A` (1 символ) | |
| 3 | Имя максимальной длины принимается | `aaaa…a` (50 символов) | |
| 4 | Имя длиннее максимума не принимается | `aaaa…a` (51 символ) | |
| 5 | Имя с цифрами не принимается | `Anna1` | |
| 6 | Пустое имя не принимается | *(пусто)* | |

For long strings write the length explicitly, as above.

## Good example (list format, UI)

```
CL-1  Login page UI
Description: Desktop browser, window at least 1280 px wide.

1. The logo and the page title are shown
2. Login and Password fields have labels and placeholders
3. The password is masked and can be shown with the eye icon
4. Tab moves focus: Login → Password → Sign in
5. Enter in the Password field submits the form
6. The "Forgot password?" link opens the recovery page
7. Error messages are red and shown next to the field they belong to
8. Error messages are hidden when fields are correct
```

Why it is good: every item is a statement of expected behavior, concrete (names the fields, keys, link), covers keyboard access (Tab, Enter) and both sides of error messages (shown / hidden); the environment is stated once in Description. When reviewing a checklist like this, say what is good and do not invent issues.

## Good example (basic format)

| № | Проверка | Статус | Комментарий |
|---|---|---|---|
| 1 | Задача добавляется кнопкой «Добавить» | | |
| 2 | Задача добавляется клавишей Enter | | |
| 3 | Пустая задача не добавляется | | |
| 4 | Задача из одних пробелов не добавляется | | |
| 5 | Выполненная задача зачёркнута | | |
| 6 | Задача удаляется | | |
| 7 | Счётчик активных задач увеличивается при добавлении задачи | | |
| 8 | Счётчик активных задач уменьшается при выполнении задачи | | |
| 9 | Счётчик активных задач уменьшается при удалении активной задачи | | |
| 10 | Фильтр «Выполненные» показывает только выполненные задачи | | |
| 11 | Фильтр «Активные» показывает только активные задачи | | |

Note rows 8–9: when something increases, also check that it decreases — a common coverage gap.
