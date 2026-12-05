#!/bin/sh
# zenn CLI を実行する。
# コンテナ起動直後は entrypoint.sh の pnpm install が終わっておらず node_modules/.bin/zenn が
# まだ無いことがあるため、インストール完了を待ってから実行する。
set -eu

cd "$(dirname "$0")/.."

if [ ! -x node_modules/.bin/zenn ]; then
    echo "依存関係のインストール完了を待っています..."
    while [ ! -x node_modules/.bin/zenn ]; do
        sleep 2
    done
fi

exec pnpm exec zenn "$@"
