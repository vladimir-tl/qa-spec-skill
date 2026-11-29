<!-- Reference answer (English version of the approved RU answer), 2026-11-27. Not passed to the run — for comparison only. -->

**TC-014 title**

`Deleting the same order again` describes only the action — what we do. It doesn't say how it should end. From this title you can't tell whether it's a positive or a negative check, or which result counts as correct.

A test case title follows the formula **object / action → outcome → condition**. The outcome is required: the title should make it clear right away whether we expect success or an error.

According to the requirements, deleting an order again returns **404**, so this is a negative scenario and the title needs a failure signal:

> **Was:** `Deleting the same order again`
> **Suggested:** `Deletion of an already deleted order failed with 404`

What changed:
- **`failed with 404`** — the outcome: it's clear we expect an error, and which one;
- **`already deleted order`** — the condition: more precise than "the same order again", and it separates this case from a regular deletion.

The positive pair can get a mirrored title: `Order deleted successfully with valid order ID`.

Please update the TC-014 title to the "Suggested" version.

---

**To fix:**
1. TC-014 — title with the outcome `failed with 404`.

I've only seen the title. Once it's updated, send the whole test case with preconditions and steps, and I'll check the rest too.
