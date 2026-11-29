#!/usr/bin/env bash
# Build Flutter web and cache-bust the entrypoint so users never get a stale main.dart.js.
set -euo pipefail

ENV_NAME="${1:-dev}"
flutter build web --release --dart-define=ENV="$ENV_NAME"
V="$(date +%s)"
sed -i "s|w(\"main.dart.js\")|w(\"main.dart.js?v=$V\")|g" build/web/flutter_bootstrap.js
sed -i "s|flutter_bootstrap.js|flutter_bootstrap.js?v=$V|g" build/web/index.html
echo "built build/web (entrypoint v=$V)"
