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
- **One row = one check.** "Task is added and the counter increases" → two rows.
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
