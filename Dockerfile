# Node.js などのツールは .devcontainer/devcontainer.json の features でインストールする
FROM mcr.microsoft.com/devcontainers/base:bookworm

WORKDIR /zenn-workspace

# devcontainer 起動時にプレビューサーバーを常駐させる
CMD ["sh", "entrypoint.sh"]
