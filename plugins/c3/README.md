# C3 for Winc

Syntax highlighting, intellisense and formatting for the [C3 language](https://c3-lang.org), with build, run and test commands for the `c3c` compiler.

The language server is [c3ls](https://github.com/c3lang/c3ls), the official C3 language server and formatter.

## What it adds

- **File icon**: `.c3` and `.c3i` files show a C3 icon in the file tree, tabs and language list, in the blue of the official logo. Winc draws these icons itself, so the icon arrives with a Winc release that knows the `c3` extension.
- **Highlighting** for `.c3` and `.c3i` files: keywords, built-in types, `$` compile-time keywords, attributes (`@inline`, `@operator`), `x"…"`, `b64"…"` and raw string literals, nested `/* … */` comments and `<* … *>` doc comments, plus indentation and import folding.
- **Intellisense** from c3ls: diagnostics from the compiler, completion with stdlib symbols, signature help, hover, go to definition and declaration, find references, rename, outline, semantic tokens, inlay hints and folding.
- **Formatting** with c3ls, which reads the file on standard input and honors the nearest `.c3fmt` file. Format with the Format Document command; it is not run on save by default.
- **Snippets** for functions, modules, structs, enums, bitstructs, faults, interfaces, macros, tests, contracts and common statements.
- **Problem matching**: compiler output such as `src/main.c3:3:10: error: …` becomes a problem in the editor.
- **Commands** and toolbar buttons: Build, Run, Test, Check, Clean, Compile and Run File, Check File, New Project, and installers for `c3c` and `c3ls`.

## Requirements

- [c3c](https://github.com/c3lang/c3c), the C3 compiler: `0.8.x` or later. It builds, runs and tests projects, and c3ls asks it where the standard library is.
- [c3ls](https://github.com/c3lang/c3ls), the language server and formatter: `1.4.x`. It provides intellisense, diagnostics and formatting.

Both must be on your `PATH`. When one is missing, the plugin page and the notice offer an Install button that runs the `c3c` install script or the `c3ls` script in this plugin. Restart Winc after installing so it can find the new program.

Install them yourself instead:

```sh
# Linux and macOS: installs into ~/.c3 and adds it to PATH
curl -fsSL https://raw.githubusercontent.com/c3lang/c3c/refs/heads/master/install/install.sh | bash

# c3ls: prebuilt binary from the latest release, or build it with c3c
curl -fsSL https://github.com/c3lang/c3ls/releases/latest/download/c3ls-linux-x86_64.tar.gz | tar xz -C ~/.local/bin
```

On Windows use the [c3c installer](https://github.com/c3lang/c3c/releases/latest/download/c3-windows-setup.exe) and `c3ls-windows-x86_64.zip`.

## Commands

| Command | Runs | Available |
| --- | --- | --- |
| C3: Build | `c3c build` | Projects with `project.json` |
| C3: Run | `c3c run` | Projects with `project.json` |
| C3: Test | `c3c test` | Projects with `project.json` |
| C3: Check | `c3c build -C` | Projects with `project.json` |
| C3: Clean | `c3c clean` | Projects with `project.json` |
| C3: Compile and Run File | `c3c compile-run <file>` | Any C3 file |
| C3: Check File | `c3c compile-only -C <file>` | Any C3 file |
| C3: New Project… | `c3c init <name>` | Local folders |
| C3: Install c3ls | `scripts/install-c3ls.sh` (or `.ps1`) | Anywhere |
| C3: Install the c3c Compiler | The official C3 install script | Anywhere |

Build, Run, Test and Check also appear in the plugin toolbar and the project menu, and `Ctrl+Shift+B` (`Cmd+Shift+B` on macOS) builds.

## Settings

- **Extra c3c flags**: passed to Build, Run, Test and Check, for example `--test-filter math` or `-D FEATURE`.

Formatting and language server settings live in Winc's own Language Servers and Formatting pages. To format on save, turn on Format in Settings → Formatting; the plugin's formatter is used for C3.

## Permissions

The plugin starts these programs, and Winc asks before the first start:

- `c3c`, for the build, run, test and check commands.
- `c3ls`, as the language server and formatter.
- The installer commands start `sh` or `bash` on macOS and Linux, and `powershell` on Windows, only when you press Install.

It never downloads or installs a program on its own.

## License

MIT. c3ls and c3c are separate projects by the C3 language team and are not included.
