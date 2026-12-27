# Penfield Labs Homebrew Tap

Official [Homebrew](https://brew.sh) tap for Penfield Labs CLI tools.

## Formulae

- **`penfield-liberate`** — Turn Claude and ChatGPT exports into a portable local Markdown vault ([penfieldlabs/penfield-liberate](https://github.com/penfieldlabs/penfield-liberate)).
- **`penfield-import`** — Import Obsidian vault notes or Penfield export ZIPs into Penfield ([penfieldlabs/penfield-import](https://github.com/penfieldlabs/penfield-import)).

## Installation

Install directly:

```bash
brew install penfieldlabs/tap/penfield-liberate
brew install penfieldlabs/tap/penfield-import
```

Or add the tap first and then install:

```bash
brew tap penfieldlabs/tap
brew install penfield-liberate
brew install penfield-import
```

## Updating & Uninstalling

```bash
brew upgrade penfield-liberate penfield-import
brew uninstall penfield-liberate penfield-import
```

## Documentation & Issues

For usage documentation, bug reports, and source code, see the respective repositories:

- https://github.com/penfieldlabs/penfield-liberate
- https://github.com/penfieldlabs/penfield-import

## License

Licensed under the GNU Affero General Public License v3.0 or later (`AGPL-3.0-or-later`). See [LICENSE](LICENSE).
