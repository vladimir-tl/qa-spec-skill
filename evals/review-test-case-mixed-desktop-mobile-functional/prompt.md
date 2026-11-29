---
tags: [skill-creator]
max_turns: 20
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

Review my test case:

TC-012
Verify that the checkout layout works on desktop and mobile.
Non Functional
1. Check that the form fields, order summary and Place order button are visible or reachable.
   Expected: form fields are visible and buttons are reachable
2. Repeat on a mobile device or in DevTools mobile view.
   Expected: form fields are visible and buttons are reachable on mobile view
3. Complete required fields with valid details and attempt to place the order on both layouts.
   Expected: order is treated and a pop-up message with tracking number dispalys
