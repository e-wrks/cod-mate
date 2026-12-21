# Source choices that affect meaning

## Read the declaration at the call

- Generic declarations introduce binders with `∀[T]` or `forall [T]`. An explicit call uses `identity(42) where [UInt64]`. Separate what the author supplied from what the checker can infer.
- A unique fixed input such as `limit:UInt64` can give a bare `3` its type. Keep a type where it establishes the intended domain or selects an overload. A default for standalone integers cannot settle an otherwise ambiguous call.
- Prefer `make Body(true) in g` when the declared constructor establishes the required state. A labeled initializer such as `make Bin { count <- 5 }` directly establishes the field. Keep the placement explicit when inference would lose the required owner.
- A stateless `functor` can be called directly. Configuration that varies by instance, such as a payload limit, belongs on a receiver. Use a cap-qualified local action such as `Parsing::action read = make Reader(limit) in g` when the presentation needs that explicit cap. A unique call operator alone cannot choose the cap.

[Generic calls](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Calls.md#declaration-and-call-clauses) · [Literal context](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Source.md#numeric-inference-and-text-literals) · [Action presentation](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Calls.md#asserting-and-forwarding-a-cap)

## Preserve the control destination

For a synchronous trailing `here` body, ask which invocation should finish. In `{ return x }`, return from the supplying callable. In `{{ return x }}`, complete the body's own invocation. In a single-braced body, `continue x` feeds the receiving operation and `break x` finishes the original receiving call. Check the required result at that destination.

An ordinary `return next()` calls `next` before the returning invocation's cleanup. With `effect return next()`, cleanup precedes entry to `next`. Verify that every argument needed at entry still lives then.

[Control destinations](https://github.com/e-wrks/cod-lang/blob/main/docs/IdiomaticCoD.md#preserve-the-intended-control-destination) · [Explicit tail transfer](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/ResultsAndCleanup.md#explicit-tail-transfer)

## Keep the parse stable

Use `#` for comments. Keep field, enum member and receiving lists comma-separated. In executable blocks, omit a semicolon when the boundary is clear. Keep a separator if a following group could attach to the preceding expression. Moving it onto another line leaves the same tokens. Preserve callable and callback grouping when wrapping lines at 100 columns.

[Delimiters](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Source.md#delimiters-and-literals) · [Canonical style](https://github.com/e-wrks/cod-lang/blob/main/docs/IdiomaticCoD.md#use-canonical-source-form)
