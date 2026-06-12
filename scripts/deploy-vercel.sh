#!/usr/bin/env bash
set -euo pipefail

MODE="${ON_THE_GO_DEPLOY_MODE:-prod}"
BUILD_CMD="${ON_THE_GO_BUILD_CMD:-}"
SKIP_BUILD="${ON_THE_GO_SKIP_BUILD:-0}"

if [ "$SKIP_BUILD" != "1" ]; then
  if [ -n "$BUILD_CMD" ]; then
    eval "$BUILD_CMD"
  elif [ -f package.json ]; then
    if command -v pnpm >/dev/null 2>&1 && [ -f pnpm-lock.yaml ]; then
      pnpm build
    elif command -v npm >/dev/null 2>&1; then
      npm run build
    fi
  fi
fi

if [ "$MODE" = "preview" ]; then
  npx vercel deploy --yes
else
  npx vercel deploy --yes --prod
fi

