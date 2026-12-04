FROM node:26

WORKDIR /zenn-workspace

# devcontainer 起動時にプレビューサーバーを常駐させる
CMD ["sh", "entrypoint.sh"]
