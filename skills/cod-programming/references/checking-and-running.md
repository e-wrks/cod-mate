# Checking and running CoD

Start with the project's own commands and the tools it actually provides. Record the relevant source revision, compiler path or revision and expected observation. A skill supplies instructions only.

## With the CoD booter

Locate the built `cod-booter` from the project or [bootstrap checkout](https://github.com/e-wrks/cod-seed#build-on-linux-x86-64). Set `BOOTER` to its absolute executable path. Check its options with `"$BOOTER" --help`. The C++ seed translates trusted source to build the first CoD booter. Use the CoD booter for semantic checking of a client.

For a **fresh example**, create an empty `.cod/packages/` at the project root. For an existing application, use its prepared roots and dependencies. Each immediate directory under `.cod/packages/` is another module root. A dependency staged at `.cod/packages/vendor/billing/__modu__.cod` is selected by `"billing"`. The label `vendor` is outside the namespace.

Run from the project root. Replace the first line with `entry=checkout/__main__.cod` for the billing example.

```sh
entry=__main__.cod
"$BOOTER" --check-declarations "$entry"
```

A successful declaration check leaves code generation, linking and execution unobserved. When execution is appropriate, use the project's normal inputs or a safe local fixture. Check what startup can do, especially writes and external requests.

```sh
"$BOOTER" --run "$entry"
```

The four skills' complete examples assert their results and should finish successfully with no application output. A fresh project can use a no-op substitute for a live service only if the claim stays limited to what that substitute exercises.

## If a check fails

1. Keep the actual entry, selection paths and first located diagnostic. Inspect any later independent errors. A dependent expression may be unchecked.
2. Compare the disputed form with the project's [released contract](https://github.com/e-wrks/cod-lang/releases) and the [workloads](https://github.com/e-wrks/cod-seed/blob/main/workloads/README.md) for the compiler revision in use. Spell out a suspected inferred type or owner in a small copy to isolate a gap. Preserve access, effects, evaluation order and failure behavior.
3. Distinguish invalid source, a missing dependency or supply, a tool limitation and a wrong accepted result. Report uncertainty where the evidence cannot distinguish them. Keep the original failing input if a workaround is necessary. State any change to the public caller before adopting it.

[Project roots and entries](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/Modules.md#project-roots-and-entry-files) · [Directory layout](https://github.com/e-wrks/cod-lang/blob/main/design/CodProjectStructureAndPkgMgmt.md#directory-layout)
