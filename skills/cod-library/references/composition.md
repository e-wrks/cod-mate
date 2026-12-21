# Work backwards from a grammar edit

A manifest author wants to accept `copy spare from first`. Inspect the [complete reader](https://github.com/e-wrks/cod-seed/blob/06c6f4d7241a8906b6d4f2cc901030609b03b408/workloads/level-3/parser-authoring/Regular.cod) and [input](https://github.com/e-wrks/cod-seed/blob/06c6f4d7241a8906b6d4f2cc901030609b03b408/workloads/level-3/parser-authoring/frames.manifest). The library should let the author write one stateless rule and give it a place in the choice.

```cod
Manifest::functor readCopy() -> bool {
    named("copy", "copy name")
    keyword("from")
    return target("source frame", 2)
}
```

Here `named` reads the keyword and destination name. `target` records the source name and rule kind in the draft, then succeeds with `false`. In the factory, `frameLength`, `message` and `payload` are already selected in grammar owner `g`. The remaining leaves are stateless. The plan root is initialized in the same owner.

```cod
action note = (readNote >>= message) <&> isEmpty
action frame = (frameLength >>= payload) <&> isEmpty
action rule = note <|> frame <|> readReference <|> readCopy <|> readRoute
plan = make Plan in g { read = rule }
```

## What the library has to preserve

1. **At construction**, prepare the selected operands once, in written order. Keep the caller's configuration and placement. Constructing the plan consumes no input.
2. **At entry**, use the current parse and draft. The `Manifest` cap extends `Parsing`. The grammar selects `Monad` and `Alternative` implementations from `pcl/Rules.cod` and the operators from `monad`. Retain the full public ceiling on the composed action.
3. **At a handoff**, `>>=` supplies the successful left result to the continuation under its actual input contract. Preserve a loan's selected target through cleanup. A failed handoff skips the continuation. Here `<&>` maps the resulting byte count to an emptiness flag.
4. **At choice**, `false` is a successful payload. A failed frame prefix can retry the reference arm from entry. Once the reader recognizes `[` and calls `cut()`, a short payload stays a frame error. An escaping checked exception also skips the sibling. Use `either` for Boolean short-circuiting.
5. **At publication**, the caller checks the line ending before transferring the draft. The library's checkpoint restores its specified parse state. It cannot undo arbitrary writes to an application object.

Read the [seven expected rows](https://github.com/e-wrks/cod-seed/blob/06c6f4d7241a8906b6d4f2cc901030609b03b408/workloads/level-3/parser-authoring/frames.expected) against the input. The short frame fails at byte 60. The zero-length frame starts at 61 and succeeds. The new copy rule produces an alias at 90, followed by a route at 112. A successful `false` from the copy rule must leave that alias intact.

Ask what a new rule costs its author. If each leaf must reproduce state saving, result routing or recovery, identify the common library obligation before adding more helpers.

[Invocation contracts](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/libraries/Monad.md#invocation-contracts-under-composition) · [Backtracking](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/libraries/Parser.md#backtracking-at-choice) · [Commitment](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/libraries/Parser.md#committing-to-a-production) · [Transactional state](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/libraries/Parser.md#transactional-parsing-state)
