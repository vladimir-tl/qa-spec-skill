---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

Глянь название тест-кейса:

Требование: `POST /orders` с пустым полем `customerName` возвращает 400 Bad Request, заказ не создаётся.

TC-006    Создание заказа поле customerName остовляем пустым
