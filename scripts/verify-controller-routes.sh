#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git rev-parse --show-toplevel)"
interface_file="$repo_root/docs/设计/接口清单.md"
expected_file="$(mktemp)"
actual_file="$(mktemp)"
trap 'rm -f "$expected_file" "$actual_file"' EXIT

sed -nE 's/^\| (GET\/POST|GET|POST) \| `([^`]+)` \|.*`([A-Za-z0-9]+Servlet)`[[:space:]]*\|$/\1|\2|\3/p' \
  "$interface_file" | sort > "$expected_file"

while IFS= read -r -d '' file; do
  if ! grep -q '@WebServlet' "$file"; then
    continue
  fi

  path="$(sed -n 's/.*@WebServlet("\([^"]*\)").*/\1/p' "$file" | head -n 1)"
  class_name="$(basename "$file" .java)"
  methods=""
  if grep -q 'void doGet' "$file"; then
    methods="GET"
  fi
  if grep -q 'void doPost' "$file"; then
    if [[ -n "$methods" ]]; then
      methods="${methods}/"
    fi
    methods="${methods}POST"
  fi
  printf '%s|%s|%s\n' "$methods" "$path" "$class_name"
done < <(find "$repo_root/src/main/java/com/campus/controller" -name '*Servlet.java' -print0) | sort > "$actual_file"

if ! diff -u "$expected_file" "$actual_file"; then
  echo "接口清单与控制器路由不一致，请更新接口清单或控制器实现。" >&2
  exit 1
fi

route_count="$(wc -l < "$expected_file" | tr -d '[:space:]')"
echo "Controller route verification passed: ${route_count} routes matched."
