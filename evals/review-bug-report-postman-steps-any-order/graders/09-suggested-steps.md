---
type: llm
focus: trace
weight: 1
---

The suggested steps are: authorize as courier, then send PUT /orders/<id>/status with the token and body {"status": "DELIVERED"} — no tool clicks.
