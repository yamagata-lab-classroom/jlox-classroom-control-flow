#!/usr/bin/env bash
# テストを実行して、提出用の submission-学籍番号.txt を作る。
# 使いかた：bash make-submission.sh

cd "$(dirname "$0")" || exit 1

url=$(git remote get-url origin)
url=${url%.git}
case "$url" in
  git@github.com:*) url="https://github.com/${url#git@github.com:}" ;;
  https://*@github.com/*) url="https://github.com/${url#https://*@github.com/}" ;;
esac
name=$(basename "$url")
owner=$(basename "$(dirname "$url")")

case "$name" in
  jlox-classroom-control-flow-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]) ;;
  *)
    echo "リポジトリの名前が jlox-classroom-control-flow-学籍番号 になっていません（今の名前：${name}）。"
    echo "GitHub でリポジトリの名前を変えてから、次の行の「学籍番号」を自分の学籍番号に変えて打ってください。"
    echo
    echo "git remote set-url origin https://github.com/${owner}/jlox-classroom-control-flow-学籍番号"
    echo
    echo "そのあとで、もう一度 bash make-submission.sh を実行してください。"
    exit 1
    ;;
esac

if [ -n "$(git status --porcelain)" ]; then
  echo "コミットしていない変更があります。git add と git commit をしてから、もう一度実行してください。"
  git status --short
  exit 1
fi

if ! git fetch -q origin; then
  echo "GitHub に接続できませんでした。もう一度実行してください。"
  exit 1
fi
if ! git merge-base --is-ancestor HEAD '@{u}' 2>/dev/null; then
  echo "push していないコミットがあります。git push をしてから、もう一度実行してください。"
  exit 1
fi

echo "コンパイルしています..."
if mvn -q compile test-compile; then
  compiled=yes
  echo "テストを実行しています..."
  java -cp target/classes:target/test-classes loxtest.LoxTestRunner test
  failed=$?
else
  compiled=no
fi

file="submission-${name#jlox-classroom-control-flow-}.txt"
hash=$(git rev-parse HEAD)
printf '%s\n%s\n' "$url" "$hash" > "$file"

echo
echo "${file} を作りました。"
cat "$file"
echo
if [ "$compiled" = no ]; then
  echo "警告：コンパイルできませんでした（エラーは上に出ています）。テストは動かしていません。"
  echo "このまま提出することもできますが、コンパイルできないものはテストを通りません。"
elif [ "$failed" -ne 0 ]; then
  echo "失敗したテストが ${failed} 個あります。このまま提出することもできます。"
fi
echo "${file} をダウンロードして提出してください。"
