# CoD syntax preview for Zed

CoD Preview registers `.cod` files and provides Tree-sitter highlighting and bracket matching for [CoD v0.13.1](https://github.com/e-wrks/cod-lang/blob/v0.13.1/spec/Source.md). It recognizes tokens, balanced groups and common declaration contexts. It does not resolve names, validate declarations or determine operator roles. Highlighting a form does not mean a bootstrap compiler accepts it.

Keep this preview available while the [shared highlighting service](../../README.md#editor-integrations)
is developed. Full language coverage belongs to the production parser. Use the
[editor checks](../../README.md#verify-the-native-adapter) to identify any remaining
need for Zed-specific grammar or query changes.

## Install in local Zed

From the `cod-mate` root on macOS or Linux:

```sh
sh editors/zed/install-zed.sh
```

The installer requires Node.js and the Tree-sitter CLI 0.27.x. Put `tree-sitter` on `PATH` or in `editors/zed/.local/`, or set `TREE_SITTER` to its absolute path. Tree-sitter uses `TREE_SITTER_WASI_SDK_PATH` if set and otherwise can download a WASI SDK to its cache. This does not configure or build the CoD compiler.

The installer builds `editors/zed/.local/zed-extension` and links it as `extensions/installed/cod-preview` under your Zed user-data directory. Use `ZED_DATA_DIR` if that directory is nondefault. You do not need Zed’s **Install Dev Extension** action.

If you previously installed from `cod-project`, the installer will refuse to replace that link. Quit Zed and remove only the `extensions/installed/cod-preview` symlink after confirming it points to `cod-project/toolchain/syntax/.local/zed-extension`, then rerun the installer. Do not remove an unrelated extension.

After installing, fully restart Zed and open a `.cod` file. The language indicator should say **CoD**. Rerun the installer and restart Zed after changing the grammar or queries. To uninstall, remove **CoD Preview** in Zed or remove the symlink and restart.

## Optional Zed theme: CoD Dark

[CoD Dark](themes/cod-dark.json) is a standalone theme based on the [Ayu Dark theme shipped with Zed 1.29.2](https://github.com/zed-industries/zed/blob/v1.29.2/assets/themes/ayu/ayu.json). It keeps the original UI palette and lime-green strings. Ordinary CoD identifiers are warm yellow. Recognized user-defined type names are cyan, matched in luminance to built-in types. CoD operators are jade green, declaration keywords are ink blue, module directives are italic azure, and the allocation keyword `make` is bold orange-red. Control flow and punctuation remain subdued.

The [accompanying MIT license](themes/ayu-dark-cod.LICENSE) reproduces the [upstream notice](https://github.com/zed-industries/zed/blob/v1.29.2/assets/themes/ayu/LICENSE), including Ike Ku’s copyright. Install the grammar as above, then copy the theme and its license into Zed's user themes directory. On macOS or Linux, from the repository root:

```sh
mkdir -p ~/.config/zed/themes
cp -i editors/zed/themes/cod-dark.json editors/zed/themes/ayu-dark-cod.LICENSE ~/.config/zed/themes/
```

Select **CoD Dark** with `theme selector: toggle`. No `theme_overrides` are needed, and the grammar installer does not change the active theme. For **One Light**, use these optional overrides in your Zed settings:

```json
{
  "theme_overrides": {
    "One Light": {
      "syntax": {
        "keyword.module.cod": { "color": "#805803", "font_style": "italic", "font_weight": 600 },
        "keyword.declaration.cod": { "color": "#186448", "font_weight": 600 },
        "keyword.modifier.const.cod": { "color": "#C60016" },
        "keyword.allocation.cod": { "color": "#506400", "font_weight": 700 },
        "variable.special.cod-symbol": { "color": "#A43650" },
        "operator.cod": { "color": "#405B78" }
      }
    }
  }
}
```

## Check grammar changes

Open [`showcase.cod`](https://github.com/e-wrks/cod-lang/blob/v0.13.1/examples/syntax/showcase.cod) for ordinary CoD and [`weirdo.cod`](https://github.com/e-wrks/cod-lang/blob/v0.13.1/examples/syntax/weirdo.cod) for edge cases such as `#` in strings, `//` versus `/`, contextual words used as names, and type arguments versus indexing across comments. The TextMate grammar is available in [`cod-project/toolchain/syntax`](https://github.com/complyue/cod-project/tree/main/toolchain/syntax).

- [Reserved words](https://github.com/e-wrks/cod-lang/blob/v0.13.1/spec/Source.md#reserved-words) match whole names. `forall` introduces the binders in `func identity(x:T) -> T forall [T] { return x }`. `while界` and `aś` (ending in U+0301) are identifiers; `@action` is a symbol. In `val while变量 <- 金额·税率`, `·` separates two names. In `甲⊗+乙`, the operator is one token.
- [Dot tokens](https://github.com/e-wrks/cod-lang/blob/v0.13.1/spec/Source.md#dot-tokens) end before the sign in `1..=-3`. In `1.5..=2.5 /+ 5e-1`, both decimal points and the exponent sign belong to numbers. In `m[.. /- 1, j]`, `/-` is a [slice step marker](https://github.com/e-wrks/cod-lang/blob/v0.13.1/spec/Iteration.md#choosing-the-step-marker), unlike the two operators in `x / -y`.
- Check both [symbol declaration forms](https://github.com/e-wrks/cod-lang/blob/v0.13.1/spec/Source.md#reading-a-symbol-declaration): `export proc @quote(n:UInt64) -> UInt64` and `export symbol @quote:proc(n:UInt64) -> UInt64`. In `import "./billing.cod" Billing { @quote }`, `Billing` qualifies the [cap member](https://github.com/e-wrks/cod-lang/blob/v0.13.1/spec/Modules.md#selecting-cap-members). The editor highlights the symbol without deciding what the client may extend.
- Compare `export data default {}` with `export data; default {}`: only the second `default` opens a [module defaults group](https://github.com/e-wrks/cod-lang/blob/v0.13.1/spec/Modules.md#publication-prefixes-and-module-defaults). The first names a type.

The [Unicode name and operator rules](https://github.com/e-wrks/cod-lang/blob/v0.13.1/spec/Source.md#unicode-names-and-operator-characters) use Unicode 18.0.0. The installer uses the checked-in `unicode.js` offline. To regenerate it, put [DerivedCoreProperties.txt](https://www.unicode.org/Public/18.0.0/ucd/DerivedCoreProperties.txt) and [DerivedGeneralCategory.txt](https://www.unicode.org/Public/18.0.0/ucd/extracted/DerivedGeneralCategory.txt) in one directory and run `node editors/zed/generate-unicode.js <directory>` from the repository root. See [Unicode License v3](unicode.LICENSE).

The Zed grammar, queries, installer, and theme were migrated from [`cod-project` at `8b02ba15`](https://github.com/complyue/cod-project/tree/8b02ba1514fed19b2e2217de2794b3abcc94691d/toolchain/syntax).
