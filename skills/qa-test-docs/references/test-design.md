# Test design techniques

Choose by the kind of requirement; usually several apply. In the explanation section, name the technique and where you used it.

## Equivalence partitioning

Split input into groups where the system behaves the same way; take one value from each group.

Field "Age", allowed 18–65:
- valid: 18–65 → `30`;
- invalid: below 18 → `10`; above 65 → `70`; not a number → `abc`; empty; decimal → `30.5`; negative → `-1`.

## Boundary values

For each limit test the value on the boundary and right outside it.
- Age 18–65 → `17`, `18`, `65`, `66`.
- String length min–max → `min-1`, `min`, `max`, `max+1` characters.
- Money → `0`, smallest step (`0.01`), limit, limit + step.

In a checklist each value is a separate row (see `checklist.md`).

## Decision table

For rules with combined conditions ("if A and B but not C → X"). Each column is one combination → at least one check.

| Condition | R1 | R2 | R3 | R4 |
|---|---|---|---|---|
| Premium user | Y | Y | N | N |
| Order ≥ 5000 | Y | N | Y | N |
| **Discount** | 15% | 10% | 5% | 0% |

## State transitions

For objects with statuses (order, task, subscription):
- every allowed transition;
- forbidden transitions (Delivered → Created must be rejected);
- repeated actions (pay twice, cancel twice).

## Paired checks

If something goes up, check it also goes down: counter increases on add → decreases on delete/complete. If something can be enabled, check it can be disabled. If something is saved, check it persists after page reload.

## Error guessing — typical bug spots

- Empty value, spaces only, leading/trailing spaces.
- Special characters, emoji, Cyrillic vs Latin, very long strings.
- Double click / double submit, browser Back after submit.
- Page reload in the middle of a flow; two tabs at once.
- Lost connection, slow response.
- Dates: Feb 29, end of month/year, time zones.
- Access: action by another role, opening someone else's object by URL/ID.

## UI checks

- Element states: default, hover/focus, disabled, loading, error, empty list.
- Form validation: when the error appears (on blur / on submit), error text, error disappears after fixing.

## Localization (tag `Localization`)

- All texts translated, no mixed languages, no untranslated keys like `login.button.title`.
- Long translations do not break layout.
- Date, number and currency formats match the locale.

## Accessibility (tag `Accessibility`)

- Everything reachable and usable with the keyboard (Tab, Enter, Space, Esc).
- Visible focus.
- Fields have labels; images have alt text.
- Enough text contrast.
