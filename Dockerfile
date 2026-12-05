# Node.js などのツールは .devcontainer/devcontainer.json の features でインストールする
FROM mcr.microsoft.com/devcontainers/base:bookworm

# Node.js 25 以降は corepack が同梱されないため pnpm を直接インストールする
# (バージョンは package.json の packageManager と揃える)
RUN npm install -g pnpm@12.26.0

WORKDIR /zenn-workspace

# devcontainer 起動時にプレビューサーバーを常駐させる
CMD ["sh", "entrypoint.sh"]
