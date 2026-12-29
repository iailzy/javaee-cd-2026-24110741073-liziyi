#!/usr/bin/env bash
set -euo pipefail

message_file="${1:-}"
if [[ -z "$message_file" || ! -f "$message_file" ]]; then
  echo "用法: $0 <commit-message-file>" >&2
  exit 1
fi

subject="$(sed -n '1p' "$message_file" | tr -d '\r')"
body="$(awk 'NR > 1 && $0 !~ /^[[:space:]]*#/ && $0 !~ /^[[:space:]]*$/ { print }' "$message_file")"

# Git 生成的合并提交允许保留默认格式。
if [[ "$subject" == Merge* ]]; then
  exit 0
fi

allowed_modules="auth|profile|appointment|record|assessment|treehole|notification|student|counselor|admin|ui|security|db|docs|test|build|chore"
if [[ ! "$subject" =~ ^(${allowed_modules}):[[:space:]]+.+$ ]]; then
  echo "提交信息标题不符合规范：$subject" >&2
  echo "格式应为 <模块>: <动作>，模块必须在 CONTRIBUTING.md 的模块对照表中。" >&2
  exit 1
fi

if [[ ${#subject} -gt 72 ]]; then
  echo "提交信息标题超过 72 个字符：${#subject}" >&2
  exit 1
fi

action="${subject#*: }"
action_lower="$(printf '%s' "$action" | tr '[:upper:]' '[:lower:]')"
if [[ "$action_lower" =~ ^(update|fix|change|modify|修改|提交)$ ]]; then
  echo "提交动作过于笼统，请说明具体模块、对象和结果：$action" >&2
  exit 1
fi

if [[ -z "$body" ]]; then
  echo "提交信息正文不能为空，请说明变更内容、原因或验证方式。" >&2
  exit 1
fi
