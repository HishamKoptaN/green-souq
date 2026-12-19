#!/usr/bin/env bash
# Build Flutter web and cache-bust the entrypoint so users never get a stale main.dart.js.
set -euo pipefail

ENV_NAME="${1:-dev}"

# Cloudinary values come from the environment/CI variables, never from the repo.
EXTRA_DEFINES=()
for key in CLOUDINARY_CLOUD_NAME CLOUDINARY_UPLOAD_PRESET; do
  value="${!key:-}"
  if [ -n "$value" ]; then
    EXTRA_DEFINES+=(--dart-define="$key=$value")
  fi
done

flutter build web --release --dart-define=ENV="$ENV_NAME" "${EXTRA_DEFINES[@]}"
V="$(date +%s)"
sed -i "s|main\.dart\.js|main.dart.js?v=$V|g" build/web/flutter_bootstrap.js
sed -i "s|flutter_bootstrap.js|flutter_bootstrap.js?v=$V|g" build/web/index.html
echo "built build/web (entrypoint v=$V)"
