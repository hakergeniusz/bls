#!/usr/bin/env bash
ROOT=$(cd "$(dirname "$0")/.." && pwd)
FIX=$(mktemp -d /tmp/bls-parity.XXXXXX)
trap 'rm -rf "$FIX"' EXIT
EZA=/usr/bin/eza
BLS="$ROOT/bls"

mkdir -p "$FIX/dir/sub/deep" "$FIX/empty_dir" "$FIX/.hidden_dir"
printf 'hello world\n' > "$FIX/alpha.txt"
head -c 1500 /dev/zero | tr '\0' 'a' > "$FIX/beta.rs"
printf '#!/bin/sh\necho hi\n' > "$FIX/executable.sh"
chmod 755 "$FIX/executable.sh"
printf 'secret\n' > "$FIX/.dotfile"
printf 'spaced\n' > "$FIX/space name.txt"
printf 'nested\n' > "$FIX/dir/sub/deep/file.txt"
printf 'mid\n' > "$FIX/dir/sub/mid.txt"
printf 'top\n' > "$FIX/dir/top.txt"
touch -d '2026-01-02 03:04:05' "$FIX/alpha.txt" "$FIX/beta.rs" "$FIX/executable.sh" "$FIX/dir/top.txt" "$FIX/dir/sub/mid.txt" "$FIX/dir/sub/deep/file.txt" "$FIX/empty_dir"
ln -s alpha.txt "$FIX/link"
ln -s missing "$FIX/broken"
ln -s dir "$FIX/dirlink"
mkdir -p "$FIX/ttygrid/subdir"
printf 'grid\n' > "$FIX/ttygrid/alpha.txt"
printf 'fn main() {}\n' > "$FIX/ttygrid/beta.rs"
printf 'print(1)\n' > "$FIX/ttygrid/script.py"
printf '#!/bin/sh\necho hi\n' > "$FIX/ttygrid/run.sh"
chmod 755 "$FIX/ttygrid/run.sh"
printf 'img\n' > "$FIX/ttygrid/picture.png"
printf 'vid\n' > "$FIX/ttygrid/clip.mkv"
printf 'pdf\n' > "$FIX/ttygrid/doc.pdf"
printf 'space\n' > "$FIX/ttygrid/space name.txt"

run_tty_case() {
  name="$1"; shift
  export LC_ALL=C TZ=UTC
  eout=$(env -u NO_COLOR TERM=xterm-256color script -qec "stty cols 80 rows 30; $EZA $* $FIX/ttygrid" /dev/null 2>&1 | tr -d '\r'); eec=$?
  bout=$(env -u NO_COLOR TERM=xterm-256color script -qec "stty cols 80 rows 30; $BLS $* $FIX/ttygrid" /dev/null 2>&1 | tr -d '\r'); bec=$?
  if [ "$eout" == "$bout" ] && [ "$eec" == "$bec" ]; then
    echo "PASS $name"
  else
    echo "FAIL $name (eza=$eec bls=$bec)"
    diff -u <(printf '%s\n' "$eout") <(printf '%s\n' "$bout") | head -25
  fi
}

run_case() {
  name="$1"; shift
  export LC_ALL=C TZ=UTC
  eout=$($EZA "$@" "$FIX" 2>&1); eec=$?
  bout=$($BLS "$@" "$FIX" 2>&1); bec=$?
  if [ "$eout" == "$bout" ] && [ "$eec" == "$bec" ]; then
    echo "PASS $name"
  else
    echo "FAIL $name (eza=$eec bls=$bec)"
    diff -u <(printf '%s\n' "$eout") <(printf '%s\n' "$bout") | head -25
  fi
}
run_case default --color=never
run_case oneline --color=never -1
run_case grid --color=never -G --width=40
run_case across --color=never -G -x --width=60
run_case long --color=never -l
run_case longh --color=never -lh
run_case longa --color=never -la
run_case longhdr --color=never -lh
run_case inode --color=never -li
run_case octal --color=never -lo
run_case links --color=never -lH
run_case binary --color=never -lb
run_case bytes --color=never -lB
run_case blocks --color=never -lS
run_case group --color=never -lg
run_case numeric --color=never -ln
run_case long_iso --color=never -l --time-style=long-iso
run_case iso --color=never -l --time-style=iso
run_case full_iso --color=never -l --time-style=full-iso
run_case classify --color=never -1 --classify=always
run_case icons --color=never --icons=always -1
run_case size_sort --color=never -1 -s size
run_case ext_sort --color=never -1 -s ext
run_case reverse --color=never -1 -r
run_case dirs_first --color=never -1 --group-directories-first
run_case dirs_last --color=never -1 --group-directories-last
run_case only_dirs --color=never -1 -D
run_case only_files --color=never -1 -f
run_case tree --color=never -T
run_case tree2 --color=never -T -L 2
run_case recurse --color=never -R
run_case treat_dirs --color=never -1 -d
run_case ignore --color=never -1 -I '*.txt'
run_case all_hidden --color=never -1 -a
run_case almost_all --color=never -1 -A

# Default TTY behavior: grid layout, terminal width, colors, no icons/classify.
run_tty_case tty_default
run_tty_case tty_oneline -1
