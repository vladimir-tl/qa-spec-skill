# How to write a review reply

The reader is a student. The goal is that they understand the rule and fix the exact place — not that they feel graded.

## Tone

- Polite and friendly. Address the student directly: «ты» in Russian, "you" in English.
- Talk about the document, not the person: "the title doesn't say…", not "you forgot…".
- No score, grade, points or percentage.
- No lectures: one sentence of rule per issue is enough.

## Structure

```
<What's good — 1–2 bullets, only if true; skip otherwise>

**<Where: TC-014 title / row 3 / step 2 / bug title>**
<What is wrong — one or two sentences.>
<Why — the rule in one sentence.>

> **Was:** <original>
> **Suggested:** <corrected>

What changed:
- **<part>** — <what it adds>

<Polite request to fix exactly this place.>

---

<Coverage gaps — only when requirements are available>
<Run results — only for a checklist with statuses>

**To fix:**
1. <place> — <short action>
2. …

<Offer to re-check after the fixes. If only part of the artifact was provided, say what you reviewed.>
```

For several small issues of the same kind (e.g. three rows starting with «Проверить, что…»), group them under one heading and list Was → Suggested for each.

## Request phrases

| RU | EN |
|---|---|
| Поправь, пожалуйста, … на предложенный вариант. | Please update … to the "Suggested" version. |
| Перепиши, пожалуйста, строку 3 как две отдельные проверки. | Please split row 3 into two separate checks. |
| Добавь, пожалуйста, ожидаемый результат в шаг 2. | Please add an expected result to step 2. |
| Как поправишь — присылай, проверю ещё раз. | Once it's updated, send it over and I'll check it again. |

## Example (RU)

Student sends: test case `TC-021 Create order`; requirement — an order with all mandatory fields is created and shown in "My orders".

> **Название TC-021**
>
> `Create order` говорит, что мы делаем, но не говорит, чем это должно закончиться: успехом или ошибкой. Нет и условия, которое отличает этот кейс от других кейсов про создание заказа.
>
> Название тест-кейса строится по формуле **объект / действие → результат → условие**, и результат в нём обязателен.
>
> > **Было:** `Create order`
> > **Предлагаю:** `Order created successfully with valid mandatory data`
>
> Что изменилось:
> - **`created successfully`** — результат: сразу видно, что это позитивный сценарий;
> - **`with valid mandatory data`** — условие: отличает кейс от негативного «без обязательных полей».
>
> Поправь, пожалуйста, название TC-021 на предложенный вариант.
>
> ---
>
> **Что поправить:**
> 1. TC-021 — название по формуле с результатом.
>
> Я видел только название кейса. Как поправишь — присылай кейс целиком, проверю и шаги.

## Example (EN)

> **TC-021 title**
>
> `Create order` says what we do, but not how it should end — success or failure. It also has no condition that tells this case apart from other order-creation cases.
>
> A test case title follows the formula **object / action → outcome → condition**, and the outcome is required.
>
> > **Was:** `Create order`
> > **Suggested:** `Order created successfully with valid mandatory data`
>
> What changed:
> - **`created successfully`** — the outcome: it's clear this is a positive scenario;
> - **`with valid mandatory data`** — the condition: it separates this case from the negative "without mandatory data" one.
>
> Please update the TC-021 title to the "Suggested" version.
>
> ---
>
> **To fix:**
> 1. TC-021 — title following the formula, with the outcome.
>
> I've only seen the title. Once it's updated, send the whole test case and I'll check the steps too.
