#!/bin/sh
set -eu

npm ci
exec npx zenn preview --port 8000
