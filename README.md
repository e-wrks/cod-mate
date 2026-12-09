# CoD Mate

Developer tooling and editor integrations for [CoD](https://github.com/e-wrks/cod-lang).

## Available now

- [Zed syntax preview](editors/zed/README.md) for `.cod` files, with Tree-sitter highlighting, bracket matching, and the optional CoD Dark theme.

## Planned tooling

This repository owns `codup` (the CoD toolchain installer), the CoD language server, and editor integrations. `codup` will distribute matching toolchain components, including `lldb` and `lldb-dap` for source-level debugging. The compilers, package manager, and formatter `ffe` belong to the [compiler repositories](https://github.com/e-wrks/cod-lang#compiler-repositories).

The [Visual Studio Code plan](https://github.com/e-wrks/cod-lang#toolchain-distribution-and-editor-integrations) calls for four independently installable extensions: syntax highlighting, formatting through `ffe`, a language-server client, and debugging through `lldb-dap`. An extension pack will install all four. None of these planned tools is shipped here yet.
