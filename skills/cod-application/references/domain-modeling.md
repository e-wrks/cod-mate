# Make a decision reviewable

## Identify the scope of the change

A clerk flags yesterday's discrepancy. A supervisor changes what counts as a discrepancy from tomorrow onward. Those requests touch different things. Locate the specific record, the facts it cites, the applicable rule and its effective scope. Preserve the ability to explain the earlier outcome. Avoid silently applying a new rule to old records.

For a receipt retry, make it easy to vary one fact at a time.

| What the shop sees | What follows under the example agreement | What still needs evidence |
| --- | --- | --- |
| Till 1 sends serial 7 twice with different message IDs | One payment key | Whether the first write committed |
| Till 2 also sends serial 7 | A second payment key | Whether both payments reached the ledger |
| Till 1 sends serial 7 again for a different amount | One key with conflicting reports | Which resolution the shop authorizes |
| Till 1 reuses serial 7 tomorrow | The earlier comparison has exceeded its scope | Which business day each message belongs to, including late delivery |

A real trace may expose a missing fact. For instance, grouping by arrival date can put a late retry on the wrong day. Show the person both groupings. If no available record establishes the business day, explain what cannot be decided and which producer could supply it.

## Represent the distinction in CoD

- Use names people recognize. If a receipt number and a till number are interchangeable to the type checker but mixing them has a recurring cost, consider separate nominal [brands](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Storage.md#nominal-and-opaque-brands).
- When different outcomes require different evidence or actions, consider separate [alternatives](https://github.com/e-wrks/cod-lang/blob/main/docs/IdiomaticCoD.md#model-the-states-your-program-can-observe). A discrepancy under investigation should not trigger a confirmed-loss operation.
- Make the fact that sets the scope explicit. Partition by a trusted shop and day at the boundary, or carry them in the key for a mixed feed. Do not rely on two records happening to share a region.
- Keep an operation's meaning distinct from the decision to invoke it. For a program graph, locate both the interpreter operation and the program that connects it. A policy change might need only a different connection.

## Let the human correct the result

For a graph-based workflow, render the relevant operations and connections as an [interactive view](https://github.com/e-wrks/cod-lang/blob/main/design/SemanticEditing.md#interactive-review) when available. Let the person change the disputed fact and see which operation fires. With a source-only project, show a small editable example or a before-and-after trace. Label predicted outcomes and observed outcomes separately.

Follow a surprising answer backwards from the write or decision through the selected rule to its observations. Explain any external guarantee you relied on. A server log of a sent request alone cannot establish that a payment was booked.
