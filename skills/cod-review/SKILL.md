---
name: cod-review
description: Review a CoD library or application, investigate a surprising .cod result, or assess an API change. Trace caller-visible behavior through ownership, selection, effects, control flow and publication. Use when a review or behavioral diagnosis is wanted.
---

# Review a CoD program against its caller's agreement

Read the change and the affected caller. Find the reason the caller expects a particular result, including any work that must happen or must be avoided. Predict the outcome from the selected declarations and control flow before using observed output to evaluate that prediction.

## Example — Did a rate become the entire quote?

Suppose the agreed price includes a base of 100 cents, one cent for handling and a rate of seven cents. This complete example asserts the **observed behavior of a faulty implementation**.

```cod
func with_handling(here rate() -> UInt64) -> UInt64 {
    return rate() + 1
}

proc quote() -> UInt64 {
    val fee <- with_handling() { return 7:UInt64 }
    return fee + 100
}

assert quote() == 7;
```

The assertion passes. The single-braced return completes the supplying `quote` invocation. Both additions are skipped. A customer would be charged seven cents instead of 108.

The smallest correction for a fixed rate is `with_handling() { 7:UInt64 }`. A body with an explicit local return can use `{{ return 7:UInt64 }}`. Both deliver the rate to `with_handling` and let `quote` add its base. Check the agreed total of 108. If seven cents were a negotiated all-inclusive price, the original exit could be intentional. Establish which agreement applies before proposing a rewrite.

[Control destinations](https://github.com/e-wrks/cod-lang/blob/main/docs/IdiomaticCoD.md#preserve-the-intended-control-destination) · [CoD v0.7.1 full scopes](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/ResultsAndCleanup.md#establishing-a-callable-result)

## Follow the changed path

- Start at the public use, including the selected imports, actual owners, dynamic supplies and permitted exits. Use the [semantic review](references/semantic-review.md) sections relevant to the change, including [discard and cleanup](references/semantic-review.md#which-invocation-discards-the-result) from v0.8.1.
- Look for a [case that separates plausible readings](references/counterexamples.md). Prefer an existing client or a minimal change to its input. For an effect such as sending a request, observe the operation even if both paths return the same value.
- Review the reasoning behind the implementation independently of its examples. Add a regression check only for a concrete observable fault with an independently justified expectation. Keep an unresolved business rule visible.
- Report findings in order of consequence. Give the source location, affected caller, triggering case, expected and actual or predicted behavior, and the smallest correction that preserves the rest of the contract. Distinguish a behavioral bug, invalid source, a tool limitation and a style issue. State material gaps in coverage even when no fault was found.
