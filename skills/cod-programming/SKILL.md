---
name: cod-programming
description: Write, explain or fix CoD language source in .cod files. Use for everyday edits, type or binding diagnostics, owner lifetimes, calls, effects and cleanup. Covers checking and running a CoD program with the available toolchain.
---

# Write CoD from the caller's point of view

Start with the operation someone will perform. Follow one real input through the code. Name the result, the storage that may change and any visible work that must happen even on failure. For an edit, preserve the caller's other observations.

## Work a small change

A picker takes two units. The printed quote needs the count seen before picking. The live stock must decrease. Here is a complete `__main__.cod`.

```cod
proc pick() -> void {
    val count <- 5:UInt64
    val quoted <- count
    var remaining -> count
    remaining <-:- 2
    assert quoted == 5
    assert count == 3
}

pick();
```

`quoted` receives the bits once. `remaining` names the same writable place as `count`. The augmented transfer reads that place, subtracts two and writes back. If you replace the alias with `val remaining <- count`, picking changes only the copy. If there is no separate role for the name, write `count <-:- 2` directly. This fixed example assumes sufficient stock. Establish the shortage rule before applying it to arbitrary quantities.

## Choose the source form

1. Locate the entry or public caller and the project's language version. Use the corresponding released specification. The picker targets [CoD v0.7.1](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/README.md). Apply the [void tail guidance](references/source-idioms.md#decide-who-needs-the-normal-result) from v0.8.1.
2. For a binding, distinguish the slot, its selected target, any copied bits and the actual owner keeping them live. Check who can rebind, write, allocate and release. For a borrowed result, follow the target through cleanup to the caller's last use.
3. For a call, read the selected declaration. Work out which arguments are values, loans or synchronous bodies, which supplies are required at invocation and where each exit goes. Keep public contracts intact when simplifying expressions.
4. Use [source idioms](references/source-idioms.md) for literal context, generic clauses, constructors, callback braces and statement boundaries. Consult [habits to drop](references/habits-to-drop.md) when translating an idiom from another language.
5. Check the changed source and exercise the relevant caller when safe. Follow [checking and running](references/checking-and-running.md) for bootstrap commands, project roots and diagnosing a failure. If only a source review is possible, say which behavior is predicted and what remains unverified.

For the example above, checking that the subtraction succeeded would miss a write to the wrong place. Observe both the preserved quote and the original count.

[Place aliases](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Storage.md#declared-place-aliases) · [Transfer and place selection](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Storage.md#payload-transfer-and-place-selection)
