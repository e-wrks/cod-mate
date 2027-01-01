# CoD Mate

Developer tooling and editor integrations for [CoD](https://github.com/e-wrks/cod-lang).

## Available now

- [Agent skills for CoD](skills/README.md) cover programming, library design, application development and code review. The application skill teaches the human and agent to work together as the domain author. [Link skills across projects](skills/README.md#use-across-projects) for Codex, Claude Code and other compatible agents.
- [Zed syntax preview](editors/zed/README.md) for `.cod` files, with Tree-sitter highlighting, bracket matching, and the optional CoD Dark theme.

## Planned tooling

This repository owns `codup` (the CoD toolchain installer), the CoD language server, and editor integrations. `codup` will distribute matching toolchain components, including `lldb` and `lldb-dap` for source-level debugging. The compilers, package manager, and formatter `ffe` belong to the [compiler repositories](https://github.com/e-wrks/cod-lang#compiler-repositories).

The [Visual Studio Code plan](https://github.com/e-wrks/cod-lang#toolchain-distribution-and-editor-integrations) keeps four independently installable extensions for native language support, formatting through `ffe`, a language server client and debugging through `lldb-dap`. An extension pack will install all four. None of these planned tools is shipped here yet.

## Editor integrations

**Keep the Zed preview working.** Zed and VS Code will use one CoD highlighting service.
The [production grammar](https://github.com/e-wrks/cod-lang/blob/main/design/ProductionCompilerRoadmap.md#highlight-a-revision-in-two-stages)
owns CoD syntax coverage. We have stopped targeting full coverage in a separate Tree-sitter
grammar. The service and its editor integrations are planned. The minimum native support
for each editor still needs verification in installed editors.

### One provider for both stages

1. Return syntax classifications from the production concrete syntax tree for the current
   revision without waiting for imports. In an unfinished body ending with `return item.`,
   retain the keyword, name and dot. A missing name has no range to color. Preserve comments
   near damage and later code reached by recovery. Highlighting alone cannot authorize a
   build or a formatting edit.
2. Refine the same occurrences from the source module's own CoD IR analysis. When a fact
   is unavailable or invalidated, keep its syntax color. Reject stale revisions and stale
   analyses, including after dependency changes on unchanged text. Only [Base's own
   analysis](https://github.com/e-wrks/cod-lang/blob/main/design/ModuleWorlds.md#what-the-editor-shows-in-base)
   may refine `price` in Base. An importer's result cannot fill a gap there. The checker
   never consults display data to choose a target.

Use one LSP semantic token provider for the initial syntax answer and the combined answer.
Clients that advertise refresh support can receive a
[`workspace/semanticTokens/refresh` request](https://github.com/microsoft/language-server-protocol/blob/f0e04f524315ea1e9d431437c6a566abdc1b59cb/_specifications/lsp/3.17/language/semanticTokens.md?plain=1#L498-L534).
It affects every editor using that provider. Use it sparingly. On the next request,
retain all syntax coverage even when only one name gained a semantic classification.
Without refresh support, serve the current answer on the next ordinary request.

### Format the whole document

Offer only [whole-document formatting](https://github.com/e-wrks/cod-lang/blob/main/docs/IdiomaticsGuideline.md#formatting-a-whole-document)
in Zed and VS Code. Do not offer range or selection formatting or translate a
selection into CLI line ranges.

The planned adapters use [`ffe -`](https://github.com/e-wrks/cod-lang/blob/main/docs/IdiomaticsGuideline.md#using-the-formatter-command)
for unsaved buffers. Send the entire document revision to stdin and close the
stream. Collect stdout and stderr separately. Wait for process completion.

- On status 0, stdout contains the complete formatted source, even when
  unchanged. Lexical and syntax diagnostics on stderr describe the input
  revision. They can accompany a usable replacement.
- On any nonzero status, keep the buffer and discard stdout. Status 74
  signals an I/O failure. A failed write can leave a prefix of the document.

The editor can replace the whole document or derive minimal edits from the full
result. Apply either form only to the revision that produced it. If the user has
typed since then, discard the stale answer. Applying the edits must reproduce the
complete output exactly. The adapter can compute a diff without requiring one from `ffe`.

For an [unfinished initializer](https://github.com/e-wrks/cod-lang/blob/main/docs/IdiomaticsGuideline.md#formatting-around-an-error)
between two routines, check that both routines format even with the cursor in
one of them. The shared production CST identifies the damaged statement and its
comment for verbatim preservation. Expect status 0 and the original diagnostic
on stderr. After applying the result, use the new revision for diagnostic positions.

[Zed's external formatter](https://github.com/zed-industries/zed/blob/a83ce67129ca2ba66addf5f5707cd2aa775f9f5b/crates/project/src/lsp_store.rs#L2857-L2897)
checks process success before accepting stdout. The [command checks](https://github.com/e-wrks/cod/blob/796424532d4953e21d93c36f03142d5036e2ee97/workloads/ffe/check.py#L742-L791)
compare this example by file and pipe. The CoD adapters still need an editor
trial. Change the buffer while formatting and verify the old result is discarded.
Try an [input without a safe layout](https://github.com/e-wrks/cod/blob/main/workloads/README.md#format-a-file)
and verify the editor leaves the buffer untouched.

### Verify the native adapter

These are checks to run before removing support or adding more local grammar rules.
Record the editor version, settings, input and observed gap. Keep the smallest adaptation
that addresses a demonstrated need.

| Editor | What to verify |
| --- | --- |
| Zed | The [extension guide](https://zed.dev/docs/extensions/languages) requires a grammar. Check [semantic tokens](https://zed.dev/docs/semantic-tokens) in `off` (the documented default), `combined` and `full`. In `full`, check that the service covers syntax on its own. In `combined`, check how the preview and server colors interact. |
| VS Code | Check `.cod` registration and ordinary editing with the native language extension alone and with the server client. Toggle [semantic highlighting](https://code.visualstudio.com/api/language-extensions/semantic-highlight-guide) and check the result in both modes. Verify lexical behavior and [bracket configuration](https://code.visualstudio.com/api/language-extensions/language-configuration-guide#brackets-definition) separately. |

In both editors, open a file before the server starts, with the service disabled,
while it is unavailable and after it reconnects. Try typing, deleting and undoing
delimiters. In `show(")") # ]`, check
that the written call parentheses pair correctly and the string and comment do not
introduce unmatched brackets. Delete an initializer before another declaration and check
that the service retains syntax for the recovered code on refresh. Keep these trials
independent of the compiler bootstrap.
