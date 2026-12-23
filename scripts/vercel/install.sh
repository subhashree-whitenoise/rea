#!/usr/bin/env bash
# Vercel install step for the static website (see vercel.json).
# The site build needs the exact Node.js pinned in .nvmrc (Vercel's default
# Node 26 lacks the TypeScript transform it uses) plus Python deps in a venv.
set -euo pipefail
version="$(cat .nvmrc)"
mkdir -p .node
curl -fsSL "https://nodejs.org/dist/v${version}/node-v${version}-linux-x64.tar.xz" \
  | tar -xJ --strip-components=1 -C .node
export PATH="$PWD/.node/bin:$PATH"
node --version
python3 -m venv .venv
.venv/bin/python -m pip install -r website/requirements.txt
npm ci --omit=dev --ignore-scripts
