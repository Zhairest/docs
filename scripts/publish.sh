#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ ! -x .venv/bin/mkdocs ]]; then echo '请先运行 make setup'; exit 1; fi
if [[ $(git branch --show-current) != main ]]; then echo '请先切换到 main 分支'; exit 1; fi
if ! git remote get-url origin >/dev/null 2>&1; then echo '尚未配置 origin 远程仓库，请先完成建库和部署配置。'; exit 1; fi
.venv/bin/mkdocs build --strict
printf '\n待提交的文件（包括已暂存和未跟踪文件）：\n'
git status --short --untracked-files=all
printf '\n请检查 docs 中不存在公司内部资料或个人隐私，并确认以上所有文件可公开。输入 yes 继续提交并推送：'
read -r answer
if [[ "$answer" != yes ]]; then echo '已取消发布。'; exit 1; fi
git add -A
if ! git diff --cached --quiet; then
  git commit -m '更新技术知识库'
fi
git push -u origin main
