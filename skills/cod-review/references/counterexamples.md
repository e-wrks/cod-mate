# Choose a case that changes a conclusion

Start with the claim at stake. Change one thing that a real caller is free to change. Observe the consequence that distinguishes the readings.

## A quote with a synchronous supplier

For `with_handling` and `quote` in the [worked review](../SKILL.md), the body delivers seven cents. Which additions remain depends on its exit.

| Supplied body | Where control goes | Total in cents |
| --- | --- | --- |
| `{ return 7:UInt64 }` | Leave `quote` | 7 |
| `{ break 7:UInt64 }` | Complete the receiving call, then add the base | 107 |
| `{ continue 7:UInt64 }` | Feed the rate to the receiver, then both additions run | 108 |
| `{{ return 7:UInt64 }}` | Complete the body's own invocation, then both additions run | 108 |

With both additions set to zero, all four answers would be seven. A passing check on that input could miss the error.

## Similar traps in real applications

| Claim | Small change | Evidence to inspect |
| --- | --- | --- |
| A result retains the selected target | Give two targets the same initial value. Rebind the source field, then update only the old target. | Which change the retained result observes, and the owner keeping it live |
| A grammar recognizes an empty payload | Follow a valid zero-length frame with a valid route. | Both accepted items. A successful `false` or zero must not trigger another alternative. |
| A preview avoids live reservations | Arrange for preview and live handlers to return the same response in an isolated fixture. | Which handler received the request. Keep real services disconnected. |
| A parser publishes complete records | Follow a valid record with one missing its closing delimiter. | The diagnostic and the previously published record after scratch closes |
| A receipt retry cannot double-charge | Deliver the retry after an acknowledgement is lost. | The durable ledger entry and operation key. Counting the number of responses is insufficient. |

Choose only the case relevant to the claim. If an example reveals an assumption that cannot be checked by the observation, state the assumption and the contract that must establish it. A successful example cannot establish an unrestricted guarantee.

[Parser choice](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/libraries/Parser.md#backtracking-at-choice) · [Borrowed results](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/ResultsAndCleanup.md#bounded-existential-owners)
