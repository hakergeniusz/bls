# eza_blood

A native [Blood](https://github.com/anomalyco/blood) rewrite of
[eza](https://github.com/eza-community/eza), started as a clean-room local
project in the same style as Cruor (the Blood tokei rewrite).

This is the first milestone: core `ls`/eza listing behavior in Blood with no
Rust/Cargo dependency. It is not yet a complete eza replacement.

## Build

Requires Blood 0.0.26.

```sh
blood check
blood test --release
blood build --release eza_blood.main -o eza-blood
./eza-blood --help
```

## Implemented in the first milestone

- Layout: one-line (`-1`), grid (`-G`, `-x`, `--width`), long (`-l`), tree
  (`-T`, `-L`) and recursive (`-R`) views.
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

## Known gaps (next milestones)

- Git columns (`--git`, `--git-repos*`), extended attributes, mount details,
  SELinux context and file flags.
- `--color-scale`, hyperlinks, locale-specific month names, exact eza default
  theme/icons, grid alignment edge cases and quoting/escaping of odd names.
- Accessed/created timestamp output currently falls back to modified time.
- Cross-platform CI/release automation and Windows/macOS packaging.

## Tests

`tests/eza_tests.blood` covers path helpers, glob matching, size formatting,
permissions/octal output, sorting, grid layout and Unicode display widths.
7/7 tests pass with Blood 0.0.26.

## License

MITNC-1.0 (see `LICENSE`). This is an independent Blood implementation; eza
itself is EUPL-1.2 and upstream was used only as a behavioral/CLI reference.
