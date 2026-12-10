#!/bin/bash
# tweets.txt の変更をサイトに反映して公開する。
# 使い方: tweets.txt を編集したら ./post.sh を実行するだけ。
set -e
cd "$(dirname "$0")"

# スマホから投稿した分が GitHub 側にあると、そのまま生成・コミットしたときに
# state.json の日時が GitHub Actions の割り当てと食い違い、取り込みで競合する。
# 先に最新を取り込んでから生成する
git pull --no-rebase

python3 generate.py

git add -A
if git diff --cached --quiet; then
  echo "変更なし"
  exit 0
fi

git commit -m "つぶやきを追加 $(date '+%Y-%m-%d %H:%M')"
git push
