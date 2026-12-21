# When a familiar reading changes the program

Use the section that matches the disputed expression. Predict the difference at the caller before editing.

## “The local owns the object”

A local reference can borrow a regional object. A fixed binding (`const ref p:T`) can allow writes to its target. A rebindable slot (`ref p:const T`) can expose read-only targets. Check both qualifiers. A borrow never gives the caller responsibility to release the region.

| Required observation | Operation to consider |
| --- | --- |
| Keep the old numeric count | Bits transfer into a new `val` |
| Follow changes to a field slot, including rebinding | Declared place alias `var current -> store.current` |
| Keep the target selected now, even if the field is rebound | Reference binding `const ref original = store.current` |
| Replace the bits at the current target | Write with `<-` through a writable selection |
| Keep a graph alive after the producing call | Transfer the owning region with named roots, or construct the result in an owner the caller retains |

A reference-bearing product requires its transfer policy. Check which targets may be updated, which identities must correspond, and what happens to sharing or cycles. Never infer a transferable graph from equal byte sizes.

[Binding and access](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Storage.md#binding-access-and-placement) · [Graph transfer](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Transfer.md#mapping-selected-edges)

## “Passing a callback makes a closure”

A synchronous `here` body can use live lexical bindings and their control destinations. If the operation must run after the supplying call returns, identify a surviving owner and the receiver selected there. A typed action field stores a same-owner edge. Reading it produces a lexical callable view. Check when the incoming symbols are supplied, especially if the plan runs twice under different bindings.

[Callable storage](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Calls.md#callable-selection-and-storage)

## “A successful return statement settles the result”

A pending result still has to survive deferred work. For a reference, a cleanup write to the selected target may be visible to the recipient. Rebinding the source slot alone leaves the pending target selected. An explicit replacement return or failed cleanup can change what is delivered. Trace the successful and departing paths separately.

[Return state](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/ResultsAndCleanup.md#deferred-failures-and-return-state)

## “A short name tells me which operation this is”

Follow the client's selections and any renamed re-export. Two independent knowhow declarations can each declare `cmp`. A head that explicitly uses an earlier operation can expose another path to that operation. Check the required overload and the selected implementation before editing the call. For a new conformance on an imported type, check extension permission as well.

[Knowhow operation identity](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Calls.md#knowhow-operation-identity-and-calls) · [Module selection](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Modules.md#selecting-a-module)
