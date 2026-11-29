---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

Проверь баг-репорт:

BUG-2 · Неуспешная попытка завершить доставку без её начала

SEVERITY: major
PRIORITY: medium (P1)
STATUS: new

ENVIRONMENT
—

STEPS TO REPRODUCE
1. Создать PUT-запрос и указать https://backend.tallinn-learning.ee/orders/{id}/status
{id} - выбрать любой заказ с Id.
2. Во вкладке "Authorization", выбрать "Bearer Token" и ставить Token, который получили логине Courier (https://backend.tallinn-learning.ee/login/courier)
3. Во вкладке "Body", ввести статус сразу "DELIVERED".
4. Нажать на "Send" - Отправить запрос.
5. Проверить код ответа и наличие токена в теле ответа.
