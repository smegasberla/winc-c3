# C3 for Winc

A [Winc](https://winc.si) plugin for the [C3 programming language](https://c3-lang.org).

- Syntax highlighting for `.c3` and `.c3i` files.
- Intellisense, diagnostics and formatting from [c3ls](https://github.com/c3lang/c3ls), the official C3 language server.
- Build, run, test, check and clean commands for [c3c](https://github.com/c3lang/c3c), with problem matching and toolbar buttons.
- Snippets for common C3 declarations and statements.

## Install

From the catalog, once the plugin is listed in the Winc Registry: Settings → Plugins → Browse → Load List, then install **C3**.

From this repository:

```sh
git clone https://github.com/smegasberla/winc-c3.git
winc plugin check winc-c3/plugins/c3
```

Then add the plugin in Winc: Settings → Plugins → Add Plugin → Load Development Plugin and choose `winc-c3/plugins/c3`, or add its absolute path to `plugins.dev` in `~/.config/winc/config.json`.

You need `c3c` and `c3ls` on your `PATH`. See [plugins/c3/README.md](plugins/c3/README.md) for commands, settings and install instructions.

## Layout

```text
plugins/
└── c3/
    ├── plugin.json        # v1 declarative manifest
    ├── grammars/c3.syntax # highlighting
    ├── snippets/c3.json
    ├── scripts/           # c3ls installers for macOS, Linux and Windows
    ├── README.md
    ├── CHANGELOG.md
    └── LICENSE
```

## License

MIT. c3c and c3ls are separate projects by the C3 language team.
