# Bug report

## Format

RU:
```
TL-001  Смена пароля: ошибка «Что-то пошло не так» при нажатии «Сменить пароль»

Severity: Major
Priority: High

Шаги воспроизведения
1 Войти в личный кабинет
2 Перейти в настройки профиля
3 Нажать на кнопку «Сменить пароль»

Ожидаемый результат - отображение поля для нового пароля
Фактический результат - отображение ошибки «Что-то пошло не так»

Окружение: Chrome v155, MacOS Ventura 13
```

EN labels: Steps to reproduce · Expected result · Actual result · Environment.

## Fields and rules

- **ID** — unique, `<PREFIX>-<number>`, any prefix (`TL-001`, `BUG-12`). Must match the ID in the checklist Comment for the `Failed` check.
- **Title** — *where — what — under which condition*.
  - Good: «Корзина: итоговая сумма не обновляется после удаления товара»
  - Bad: «Не работает корзина», «Ошибка», «Баг в смене пароля»
- **Severity** — impact on the system:
  - `Blocker` — work is impossible, no workaround (app does not start, cannot log in at all);
  - `Critical` — key function broken or data loss/security issue;
  - `Major` — important function works wrong, a workaround exists;
  - `Minor` — small functional issue, little impact;
  - `Trivial` — cosmetic: typo, alignment.
- **Priority** — how soon to fix: `High` / `Medium` / `Low`. Severity and priority are independent (a typo in the company name on the main page: `Trivial` severity, `High` priority).
- **Steps to reproduce** — numbered, one action per step, enough for someone else to reproduce from scratch.
- **Expected result** — what should happen (from requirements). Concrete.
- **Actual result** — what actually happens. Quote exact error texts.
- **Environment** — browser with version and OS with version.
- Preconditions and attachments are not part of this template — their absence is not an issue.
- **One bug report = one problem.**

## When creating

If something needed is missing (exact steps, error text, environment, expected behavior), ask the student before writing. Suggest Severity and Priority and briefly explain the choice in the "Why it looks like this" section.
