#!/bin/sh
set -eu

# node_modules が package-lock.json より新しければ再インストールを省略する。
# (npm ci は node_modules を削除して入れ直すので、毎回実行するとその間 zenn コマンドが使えない)
if [ ! -x node_modules/.bin/zenn ] || [ package-lock.json -nt node_modules/.package-lock.json ]; then
    npm ci
fi
exec npx --no-install zenn preview --port 8000
