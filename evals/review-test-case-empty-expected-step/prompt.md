---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

Check my test case:

TC-005
Title: Add product to cart
Type: Functional
Suite: cart
Preconditions: User is logged in

| # | Action | Expected Result |
|---|---|---|
| 1 | Open product page "Blue T-shirt" | Product page is shown |
| 2 | Verify that the price is shown | |
| 3 | Click 'Add to cart' | Works correctly |
