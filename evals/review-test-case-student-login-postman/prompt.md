---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

Проверь тест-кейс:

TC-001
Успешная регистрация логина в роли Студент

PRECONDITIONS
Открыт в POSTMAN https://backend.tallinn-learning.ee/login/student

STEPS
| # | Action |
|---|---|
| 1 | Вводим тело запроса с валидным логином и паролем и нажимаем SEND |
