#!/bin/bash
set -e

export NODE_VERSION=

cd ../

# install node packages and run esbuild

npm ci
npm run bundle

# Install uv

if ! command -v uv >/dev/null 2>&1; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
  export PATH="$HOME/.local/bin:$PATH"
fi

uv --version

uv sync --locked

uv run pelican content -t ./theme

cp -r output buildscripts/