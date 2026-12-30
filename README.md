# bls

A native [Blood](https://github.com/anomalyco/blood) rewrite of
[eza](https://github.com/eza-community/eza), started as an independent
black-box local project in the same style as Cruor (the Blood tokei rewrite).
Upstream eza was cloned only to inspect its README and file layout; its Rust
sources, theme files, icon tables and tests were not copied. Behaviour was
checked by black-box CLI differential tests against the installed eza binary.

This is the first milestone: core `ls`/eza listing behavior in Blood with no
Rust/Cargo dependency. It is not yet a complete eza replacement.

## Build

Requires Blood 0.0.26.

```sh
blood check
blood test --release
blood build --release bls.main -o bls
./bls --help
```

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/hakergeniusz/bls/main/install.sh | sh
```

Downloads the latest release for Linux x86_64/aarch64 or macOS arm64/x86_64,
verifies its SHA-256 checksum, and installs `bls` to `~/.local/bin`
(override with `BINDIR=/some/dir`; pin a version with `VERSION=0.1.1`).

## Implemented in the first milestone

- Layout: one-line (`-1`), grid (`-G`, `-x`, `--width`), long (`-l`), tree
  (`-T`, `-L`) and recursive (`-R`) views. On a TTY the default is eza's grid
  layout using the real terminal width via `ioctl`, without icons or classify
  suffixes unless requested (`--icons=auto|always`, `--classify=auto|always`);
  `NO_COLOR` disables automatic colors.
- Filtering: hidden/all (`-a`/`-A`), only dirs/files (`-D`/`-f`), symlink
  filtering, `-I` glob ignores and basic `.gitignore` handling.
- Sorting: name/Name/.name/.Name, extension, size, modified/changed date,
  inode, type and none; `-r`, `--group-directories-first/last`.
- Long view: permissions, octal, inode, hard links, size (decimal, binary and
  raw bytes), blocks, user/group names from `/etc/passwd` and `/etc/group`,
  numeric IDs, headers and time formatting styles.
- Names: ANSI colors, Nerd Font icons, classify suffixes, symlink targets,
  absolute paths, Unicode display widths.
- Paths and stdin (`--stdin`), `--help` and `--version`.

## Differential parity

`tools/parity.sh` compares `bls` against `/usr/bin/eza` (v0.23.5) on a
generated fixture with `LC_ALL=C TZ=UTC`. The current suite passes **37/37**
cases byte-for-byte: default/oneline/grid/across/long/tree/recurse views,
`-a/-A`, `-D/-f`, `-d`, `-I` ignores, sorting/reverse/directory grouping,
headers, inode/octal/links/size/binary/blocks/group/numeric/time columns,
time styles (default/iso/long-iso/full-iso), symlink targets, icons, quoting
and classify suffixes, plus two PTY colour cases for eza's default grid and
oneline TTY output. Colour output also matches byte-for-byte for plain, grid,
classify and icon listings; long-view metadata colouring (permission letters,
size/user/date colours) remains a known difference.

## Known gaps (next milestones)

- Git columns (`--git`, `--git-repos*`), extended attributes, mount details,
  SELinux context and file flags.
- `--color-scale`, hyperlinks, locale-specific month names, symlink target
  colours for broken/typed links, grid alignment edge cases and
  quoting/escaping of odd names.
- Accessed/created timestamp output currently falls back to modified time.
- Cross-platform CI/release automation and Windows/macOS packaging.

## Tests

## Provenance

This is not a formally audited two-team clean-room. It is an independent Blood
implementation written from observed CLI behaviour and public command
semantics; no eza Rust source, assets or theme definitions were included in
this repository. eza itself is EUPL-1.2; keep this provenance note if the
project is published so the distinction between behavioural reimplementation
and copied source stays explicit.

`tests/bls_tests.blood` covers path helpers, glob matching, size formatting,
permissions/octal output, sorting, grid layout, defaults matching eza,
quoting and Unicode display widths. 15/15 unit tests pass with Blood 0.0.26,
and the 37-case differential parity script passes against eza 0.23.5.

## License

MIT (see `LICENSE`). This is an independent Blood implementation; eza
itself is EUPL-1.2 and upstream was used only as a behavioral/CLI reference.
