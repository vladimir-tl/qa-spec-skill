<!-- Reference answer, approved by the course author 2026-11-27. Not passed to the run — for comparison only. -->

**What's good**
- **TC-013** `Delete existing order successfully`: the title has an outcome (`successfully`) and a condition (`existing order`), so it's clear right away that this is a positive scenario. This one is fine.

**TC-014 title**

`Deleting the same order again` describes only the action and doesn't say how it should end. From this title you can't tell whether we expect success or an error.

A test case title follows the formula **object / action → outcome → condition**. The outcome is required.

According to the requirements, deleting an order again returns **404**, so this is a negative scenario and the title needs a failure signal:

> **Was:** `Deleting the same order again`
> **Suggested:** `Deletion of an already deleted order failed with 404`

What changed:
- **`failed with 404`** is the outcome: it's clear we expect an error, and which one.
- **`already deleted order`** is the condition: it's more precise than "the same order again" and reads well next to `existing order` in TC-013.

Please update the TC-014 title to the suggested version.

*Optional:* TC-013 and TC-014 are a pair, one positive and one negative. If you'd like the titles to mirror each other, you could rename TC-013 to `Existing order deleted successfully`. That's up to you; the current title is not a mistake.

---

**To fix:**
1. TC-014: add the outcome `failed with 404` to the title.

I've only seen the titles. Once it's updated, send the full test cases with preconditions and steps, and I'll check the rest too.
