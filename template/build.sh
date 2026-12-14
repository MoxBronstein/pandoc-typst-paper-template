#!/usr/bin/env bash
set -euo pipefail

# 用法:
#   ./template/build.sh paper_zh.md                 # 输出 paper_zh.pdf
#   ./template/build.sh paper_zh.md out/custom.pdf  # 指定输出路径
#   ./template/build.sh                             # 自动编译根目录所有 paper*.md

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

compile_one() {
  local input="$1"
  local output="${2:-${input%.md}.pdf}"
  mkdir -p "$(dirname "$output")"
  echo "Compiling: $input -> $output"
  pandoc "$input" \
    -o "$output" \
    --pdf-engine=typst \
    --template="$SCRIPT_DIR/report.typ" \
    --lua-filter="$SCRIPT_DIR/theorems.lua" \
    --from=markdown+tex_math_dollars+pipe_tables+fenced_divs
  echo "Built: $output"
}

if [[ $# -ge 1 ]]; then
  compile_one "$1" "${2:-}"
else
  shopt -s nullglob
  files=("$ROOT_DIR"/paper*.md)
  if [[ ${#files[@]} -eq 0 ]]; then
    echo "No paper*.md found in $ROOT_DIR. Pass a markdown file path explicitly." >&2
    exit 1
  fi
  for f in "${files[@]}"; do
    compile_one "$f"
  done
fi
