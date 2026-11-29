---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

Проверь тест-кейс:

TC-002    Попытка входа с логином длиной в 1 знак.    Авторизация и выход пользователя.    Functional    3
Steps
#    Action    Expected Result
1    В поле "Login" ввести значение длиной в 1 знак.    Введённое значение отобразится корректно.
2    В поле "Password" ввести валидный пароль.    Введённое значение будет введено и скрыто точками.
3    Нажать "Sign in".    Кнопка будет неактивна.
