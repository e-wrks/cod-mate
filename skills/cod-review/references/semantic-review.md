# Follow the part of the contract that changed

## Which place, which target, whose lifetime?

Trace each relevant name to a slot and the target selected when the expression runs. Distinguish a snapshot of bits, an alias of a place and a retained reference. Check slot and target access separately. Follow the owner through a return, rebind, cleanup or release. A borrow into scratch cannot outlive the scratch owner.

For `dst <- src`, inspect the actual transfer contract. Ordinary reference fields can write through existing targets. Mapped edges can establish different bindings. Check whether sharing and cycles must survive. If a failure is possible midway, identify what a reader can already see and what cleanup releases.

[Binding and access](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Storage.md#binding-access-and-placement) · [Transfer](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Transfer.md#ordinary-fields)

## What does this client select?

Read the public interface and its selections from the consumer. Check which method family, overload and implementation the call uses. With generic binders, vary an input that the public contract leaves independent. A method that depends on both inputs sharing an owner cannot implement a promise that accepts distinct owners.

For a reported method error, keep the spelling the caller used, the defining declaration and any reported UUID. Report the exact compiler and command if a small valid client is refused. Confirm the source rule in the project's release before proposing any API workaround.

[Selections](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Modules.md#public-selectors) · [Method diagnostics](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Modules.md#method-identities-in-error-reports)

## When is work performed?

For a composed action, separate operand preparation, stored selection and invocation. Identify which receiver survives, what its public cap requires, and which supplies are active at each invocation. A silent implementation can still carry a public requirement. A scoped installation must cover the actual invocation.

For a callback, name the supplying invocation and the receiving call. Trace normal feedback, early exit and required cleanup. For a returned loan, record the target selected before cleanup, any mutation or replacement, and whether a result reaches the caller at all.

[Action contracts](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Calls.md#capability-contracts-for-actions) · [Return state](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/ResultsAndCleanup.md#deferred-failures-and-return-state)

## Which invocation discards the result?

With [CoD v0.8.1](https://github.com/e-wrks/cod-lang/blob/v0.8.1/spec/ResultsAndCleanup.md#normal-tails-in-a-void-context), compare `{{ read() }}:void` with `visit() {{ read() }}:void`. The first establishes a void invocation. In the second, the suffix discards the call. The selected `here` formal determines what the body must supply. Keep overload selection and existing callable signatures independent of these discards.

- In a void context, check each normal tail independently. A value used as an argument still needs a compatible result. A void destination rejects `return sample()` when the operand returns a value. Accept `return sample():void`.
- For a loan that ends locally, check every actual access. Discard alone adds no read or outgoing lifetime. For a fresh owning result, check one disposal before the enclosing deferred work and preserve any failure.
- In a void invocation, reject a deferred payload or result-owner pattern. `if returning ()` still observes an ordinary normal completion. In a single-brace group, identify the surrounding invocation that owns the defer.

## What can another party observe?

Find the first externally visible mutation or request. Trace a later failure from there. Check whether the next reader sees the last complete result, an intended partial result or unintended intermediate state. If a claim depends on an external acknowledgement or a particular source revision, say which one.

For a persisted graph, check the layout and payload evidence required before typed access. For a published replacement, consider a reader still holding the previous version.

[DBMR publication](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Regions.md#publishing-a-private-graph) · [Layout compatibility](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Regions.md#layout-checksums)
