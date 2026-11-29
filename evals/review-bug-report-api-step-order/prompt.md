---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

Проверь баг-репорт, пожалуйста:

BUG-7 · Заказ создаётся с номером телефона длиной в 13 символов.

SEVERITY: major
PRIORITY: high (P0)
STATUS: new

ENVIRONMENT
Windows 11 Home 26H2, Brave v 1.100.58

STEPS TO REPRODUCE
1. {
  "status": "OPEN",
  "customerName": "Falafei",
  "customerPhone": "+372544555487",
  "comment": "Hi"
}

Используя свой токен отправить POST https://backend.tallinn-learning.ee/orders
