#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# This is a static HTML project with no build system or dependencies.
# Verify Node and Python are available so npx-based tools and a local
# preview server (python3 -m http.server) can be used on demand.
command -v node >/dev/null || { echo "node not found" >&2; exit 1; }
command -v python3 >/dev/null || { echo "python3 not found" >&2; exit 1; }

echo "Environment ready: $(node --version), $(python3 --version)"
