---
name: cod-library
description: Design or evolve a public CoD library and its clients. Use for module exports, reusable APIs, knowhow operations, caps, composable actions, owner contracts and source compatibility in .cod code.
---

# Design a CoD library from a client

Write the smallest useful calling code first. Establish what the client can observe, what the library must guarantee and what the client is free to change. Fit the interface to that operation. Introduce an extension point when you can name a client that needs it.

## A minimum charge in two files

A checkout passes a fee in cents. The billing policy can change without exposing the minimum as a client setting. In a fresh project with an empty `.cod/packages/`, use these two files.

`checkout/__main__.cod`

```cod
using "billing" { charge }

assert charge(20) == 42;
assert charge(42) == 42;
assert charge(60) == 60;
```

`billing/__modu__.cod`

```cod
default {}

func minimum() -> UInt64 { return 42 }

export func charge(cents:UInt64) -> UInt64 {
    val floor <- minimum()
    if (cents < floor) { return floor }
    return cents
}
```

The caller names one operation. A client selecting `minimum` must be rejected. Changing the helper to return 50 should change the first two results to 50 and leave the third at 60. If the caller must choose a different policy for each store, first sketch how two live policies will be used together. That change could justify a configured receiver.

## Choose the boundary

- **Publication.** Check a separate importing module. Decide what must be explicitly selected and which definitions, if any, belong in the default selection. Check both selection and extension rights.
- **Inputs and results.** Let a caller supply two different owners if the operation permits it. For any result retained past a call, name its owner and what the recipient may do with it. Keep input labels stable when clients use them.
- **Dependencies.** Identify the operations the library uses on a type, any independently supplied relationships between types, and any incoming effects. See [public contracts](references/public-contracts.md) when choosing how to express them.
- **Composition.** For deferred work, separate selecting the plan from calling it. Use [the manifest grammar](references/composition.md) for caller syntax, placement, rejection and cleanup.

Check an existing client and the new caller through the public path. Report required migrations with the smallest before-and-after call and its changed meaning. Label any implementation limit separately from the published contract.

[CoD v0.7.1 module selection](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Modules.md#selecting-a-module) · [Publication and defaults](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Modules.md#publication-prefixes-and-module-defaults)
