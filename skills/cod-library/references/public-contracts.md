# Express the client's actual dependency

## Which operation will the client supply?

| Client need | Start with | Question to settle |
| --- | --- | --- |
| Compute one fee from explicit inputs | A named function | Does it need a dynamic supply or a procedure-only operation? |
| Use a public capability on several independent receiver types | A nominal abstract type with required named members | Can the library call it through that declared view, including any expected builtin receiver? |
| Compare independently authored keys and stored entries | A `knowhow` relation with its declared operation family | Which implementation has the caller selected, and which type arguments does it cover? |
| Apply a rule synchronously while the supplier's local work is live | A `here` parameter | Where do feedback, early completion and return go? |
| Save a rule with configuration | A placed receiver and a compatible typed callable field | Which owner keeps the receiver alive until the last use? |
| Publish a common ceiling on the incoming symbols of several rules | A `cap` on the actions | What must be supplied at each invocation, even for a silent implementation? |

For a concrete-only member there may be no reason to create a protocol. For a relationship between types, write down which side owns each declaration and how an existing client will select the implementation. Two independent operations called `cmp` can serve different orderings. Use an explicit operation reference when the API promises the same family.

[Named capabilities](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Storage.md#named-library-capabilities) · [Knowhow operations](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Calls.md#knowhow-constraints-and-operation-families) · [Capability contracts](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Calls.md#capability-contracts-for-actions)

## Can the client vary what the interface leaves independent?

Consider a search that can return a borrowed row from a cache or a fresh tree. Write the caller that keeps the first answer and asks again after a cache miss.

- If both rows must come from the same owner, say so with a repeated owner binder. Distinct owner binders admit coincident actual owners too.
- If the operation can choose between live input owners, bound the result by those owners. Each delivery opens its own actual owner. Knowing where the first answer came from cannot narrow the second.
- If the operation builds an independent graph for the caller to keep, consider returning the whole owner with its roots. Never return a loan into retiring scratch.
- If selection is generic, distinguish public binders from private method names. Check that the implementation accepts every input the interface permits. Compare overload requirements by mandatory consequences, leaving incomparable best candidates ambiguous.

[Bounded result owners](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/ResultsAndCleanup.md#bounded-existential-owners) · [Argument binding](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Calls.md#argument-binding-and-defaults) · [A reader with two candidate stores](https://github.com/e-wrks/cod-seed/blob/06c6f4d7241a8906b6d4f2cc901030609b03b408/workloads/level-2/borrowed-result-owners/Delivery.cod)
