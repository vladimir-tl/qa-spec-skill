---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

Review my test case.

Requirement: `DELETE /orders/{id}` deletes the order and returns 204. Deleting an order that was already deleted returns 404.

TC-014
Title: Deleting the same order again
Type: API
Suite: orders
Tags: Negative
Preconditions: Base URL `https://api.test.shop`, user token for `customer@test.com`. Order `1001` belonged to this user and has already been deleted.

| # | Action | Expected Result |
|---|---|---|
| 1 | Send `DELETE /orders/1001` | Response status 404 |
