#!/bin/sh
set -eu

# node_modules が最新なら pnpm install はすぐ終わるので毎回実行する
pnpm install --frozen-lockfile
exec pnpm exec zenn preview --port 8000
