# CoD skills for coding agents

Use these [Agent Skills](https://agentskills.io/specification) from a CoD project. Choose the task you want help with. Each directory stands on its own, including its examples and optional references.

| Skill | Try asking |
| --- | --- |
| [cod-programming](cod-programming/SKILL.md) | “Reserve two units. Keep the quoted count for the receipt and change the live count. Explain the two bindings.” |
| [cod-library](cod-library/SKILL.md) | “Give independent CoD clients a minimum-charge policy. Keep the helper private. Show the client before you settle the interface.” |
| [cod-application](cod-application/SKILL.md) | “A till retries after a timeout. Work out with me which notifications describe one payment, then implement our decision in CoD.” |
| [cod-review](cod-review/SKILL.md) | “Review this CoD callback change. Can an early return bypass the surcharge? Show a case that distinguishes the two versions.” |

For application work the human and agent together are the [domain author](https://github.com/e-wrks/cod-lang/blob/main/docs/Glossary.md#domain-author). The agent should surface a decision that changes the business outcome, help the human try alternatives, then carry the agreed meaning through to the actual operation.

## Use across projects

Clone [CoD Mate](https://github.com/e-wrks/cod-mate) to a stable location. Review the skill directories and choose a revision you trust. Link **each skill directory** so its `SKILL.md` and references travel together. A change to this checkout also changes what a linked agent will read.

| Agent | Personal skill directory |
| --- | --- |
| [Codex](https://learn.chatgpt.com/docs/build-skills) | `~/.agents/skills/` |
| [Gemini CLI](https://geminicli.com/docs/cli/skills/) | Also discovers `~/.agents/skills/`. One installation in that directory suffices for both tools. |
| [Claude Code](https://code.claude.com/docs/en/skills) | `~/.claude/skills/` |

From the root of this checkout on a Unix-like system, run the following in a shell. Set `dest="$HOME/.claude/skills"` instead for Claude Code. Shorten the list to install only the skills you want.

```sh
(
    set -eu
    dest="$HOME/.agents/skills"
    mkdir -p "$dest"
    for name in cod-programming cod-library cod-application cod-review
    do
        source_dir="$(pwd -P)/skills/$name"
        test -f "$source_dir/SKILL.md"
        if test -e "$dest/$name" || test -L "$dest/$name"; then
            printf 'Keeping existing %s\n' "$dest/$name"
        else
            ln -s "$source_dir" "$dest/$name"
        fi
    done
)
```

Start a fresh session in an unrelated project and check the agent's skill list. In Codex, try `$cod-application` with the till request above. In Claude Code, try `/cod-application`. For a client without symlink support, copy the selected directories into its personal skills location and refresh the copies when updating. To uninstall a link, verify its target with `readlink` and remove just that link.

## Scope and evidence

The complete examples target [CoD v0.7.1](https://github.com/e-wrks/cod-lang/blob/v0.7.1/spec/README.md). The [normal tail idiom](cod-programming/references/source-idioms.md#decide-who-needs-the-normal-result) and [review guidance](cod-review/references/semantic-review.md#which-invocation-discards-the-result) are marked for v0.8.1. Use the project's selected release for its rules. [Idiomatic CoD](https://github.com/e-wrks/cod-lang/blob/main/docs/IdiomaticCoD.md) explains the decisions behind the source. The [bootstrap compiler](https://github.com/e-wrks/cod-seed) implements a subset. Linking skills installs no tools.

To check the examples with a booter, follow [Checking and running](cod-programming/references/checking-and-running.md). Use a fresh project for each skill. The library example has two files. The other three use a single `__main__.cod`.

For a useful comparison, give an agent the same starting project and request with and without a skill in separate sessions. Compare what changed for the caller, what the human had to correct, and what evidence supports the answer. For the till example, change just the till number on the second notification. Can the agent explain the changed decision and the assumption it relies on? A compiler check alone cannot answer that question.
