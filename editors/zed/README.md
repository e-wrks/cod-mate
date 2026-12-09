# CoD syntax preview for Zed

CoD Preview registers `.cod` files and provides Tree-sitter highlighting and bracket matching. It recognizes tokens and balanced groups, not declaration validity or operator roles. Highlighting a form does not mean a bootstrap compiler accepts it.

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

Open [`showcase.cod`](https://github.com/complyue/cod-project/blob/main/toolchain/syntax/showcase.cod) for ordinary CoD and [`weirdo.cod`](https://github.com/complyue/cod-project/blob/main/toolchain/syntax/weirdo.cod) for edge cases such as `#` in strings, `//` versus `/`, contextual words used as names, and type arguments versus indexing across comments. The galleries and TextMate grammar remain in [`cod-project/toolchain/syntax`](https://github.com/complyue/cod-project/tree/main/toolchain/syntax).

The Zed grammar, queries, installer, and theme were migrated from [`cod-project` at `8b02ba15`](https://github.com/complyue/cod-project/tree/8b02ba1514fed19b2e2217de2794b3abcc94691d/toolchain/syntax).
