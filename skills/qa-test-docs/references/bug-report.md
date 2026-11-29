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
  - **The title says what is wrong, not just the topic.** "Font size for Order Summary" names an area, not a defect. Name the element, the actual value and the expected one: "Checkout: «Order summary» heading is 22 Medium instead of 20 Medium (Figma)".
  - **The title describes the bug, not the test.** «Неуспешная попытка завершить доставку без её начала» reads like a test case: «попытка» is a filler word and it is unclear what actually went wrong (was the status changed? was the error wrong?). Name the actual behavior: «PUT /orders/{id}/status: статус меняется на DELIVERED без начала доставки».
  - **API bugs:** `<METHOD> <endpoint>: <actual> вместо <expected> <condition>`. Where = method + endpoint; what = the concrete actual value (status code, missing/wrong field) and, when it is a code or value, what was expected instead.
    - Good: «POST /orders: код 500 вместо 400 при пустом поле name», «GET /orders/{id}: в теле ответа нет поля status», «GET /users/{id}: поле email = null у существующего пользователя»
    - Bad: «Неверный код», «Некорректное тело ответа», «Некорректное содержание тела ответа» — no endpoint, no actual value (which code? what is wrong in the body?), no condition. Words like «неверный», «некорректный», «неправильный» without the concrete value are the same as «не работает».
  - **When reviewing a title without details** (no steps, no server response): do not invent endpoints, codes or fields. Show Was → Suggested as a template with placeholders, e.g. `<METHOD> <endpoint>: код <фактический> вместо <ожидаемый> при <условие>`, and ask the student to fill in their values.
- **Severity** — impact on the system:
  - `Blocker` — work is impossible, no workaround (app does not start, cannot log in at all);
  - `Critical` — key function broken or data loss/security issue;
  - `Major` — important function works wrong, a workaround exists;
  - `Minor` — small functional issue, little impact;
  - `Trivial` — cosmetic: typo, alignment.
- **Priority** — how soon to fix: `High` / `Medium` / `Low`. Severity and priority are independent (a typo in the company name on the main page: `Trivial` severity, `High` priority).
- **Steps to reproduce** — numbered, one action per step, enough for someone else to reproduce from scratch.
  - **Action first, then data.** A step reads as an instruction: «Отправить `POST /orders` с телом:» followed by the body. A body (JSON) on its own as step 1 with the request written after it is the wrong order — the reader sees data before knowing what to do with it.
  - **Steps are actions.** Requirements copied into steps («Text contrast ratio must be at least», «Users must be able to complete checkout using only a keyboard») are not steps either.
  - **Steps are actions (list of elements).** A list of page elements («Brand name "Nordic Shop"», «"Checkout" in header», «Total») is not steps — it is what to look at. Steps: «Open the Checkout page», «Scroll to Order summary». The elements and their values go to Expected / Actual.
  - **No tool UI.** Same as in test cases: «Во вкладке Authorization выбрать Bearer Token», «Во вкладке Body…», «Нажать Send» are Postman clicks. One step = one request: «Отправить `PUT /orders/<id>/status` с токеном из шага 1 и телом `{"status": "DELIVERED"}`».
  - **No checking steps.** «Проверить код ответа…» is not a reproduction step — what is observed goes into Expected / Actual result.
  - **Concrete data and state, not «любой».** «Выбрать любой заказ с Id» cannot be reproduced and hides the state the bug depends on: give the order and its status (e.g. «заказ `<id>` в статусе ACCEPTED — доставка ещё не начата»), or a step that creates it.
  - **Auth is a step or concrete data, not «свой токен».** «Используя свой токен» cannot be reproduced by someone else: write how to get the token (e.g. step «Авторизоваться как `student01` / `Passw0rd!`») or which token / role to use.
  - API example:
    ```
    1 Авторизоваться: POST /login/student, логин `student01`, пароль `Passw0rd!`
    2 Отправить POST /orders с токеном из шага 1 и телом:
      { "status": "OPEN", "customerName": "Falafei", "customerPhone": "+372544555487", "comment": "Hi" }
    ```
- **Expected result** — what should happen (from requirements). Concrete.
- **Actual result** — what actually happens. Quote exact error texts.
  - **Actual is an observed fact, not a requirement.** «At least = 16 px», «At least = 4.5:1», «Tabs only and keyboard» restate the requirement — they do not say what was measured or seen. Write the observation: «Body text is 14 px», «Contrast of grey hint text is 3.1:1», «Pay button cannot be reached with Tab». If nothing deviates from the requirement, it is not a bug — remove it from the report.
  - **Each value is tied to its element.** «Font on Desktop = 28 Medium» ×4 without saying which element is unreadable. Write «"Order summary" heading: 22 Medium».
  - **Design bugs:** Expected gives the value from the design and a link to the Figma frame; Actual gives the measured value for the same element.
- **Environment** — depends on what is tested:
  - **UI bug:** browser **name** with version and OS with version (`Chrome v155, MacOS Ventura 13`). A bare build string «Version 157.0.8103.79 (Official Build) (arm64)» has no browser name and no OS. For layout / font bugs add the window width (`1440 px`).
  - **API bug:** the stand (server) the request was sent to — `Стенд: https://backend.tallinn-learning.ee` (plus API version if known). Browser and OS do not affect an API response; «Windows 11, Brave v1.100» in an API bug is replaced with the stand. The tool (Postman) is not environment either.
  - An empty environment («—») is an issue for both.
- Preconditions and attachments are not part of this template — their absence is not an issue.
- **One bug report = one problem.** A report listing font sizes of 8 elements plus «Page sections should be ordered according to Figma» is several problems: split by defect (each wrong element, or one report per element type if the cause is clearly shared), and the section order is a separate bug.

## When creating

If something needed is missing (exact steps, error text, environment, expected behavior), ask the student before writing. Suggest Severity and Priority and briefly explain the choice in the "Why it looks like this" section.
