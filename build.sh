#!/bin/bash
set -euo pipefail

readonly FLUTTER_VERSION="3.41.7"
readonly FLUTTER_DIR="/tmp/flutter"
readonly SUPABASE_URL_PLACEHOLDER="__SUPABASE_URL__"
readonly DELETE_ACCOUNT_PAGE="build/web/delete_data.html"

: "${SUPABASE_URL:?SUPABASE_URL no está configurada en Vercel}"
: "${SUPABASE_ANON_KEY:?SUPABASE_ANON_KEY no está configurada en Vercel}"
SUPABASE_URL="${SUPABASE_URL%/}"

install_flutter() {
  rm -rf "$FLUTTER_DIR"
  git clone --depth 1 --branch "$FLUTTER_VERSION" https://github.com/flutter/flutter.git "$FLUTTER_DIR"
  git config --global --add safe.directory "$FLUTTER_DIR"
  export PATH="$FLUTTER_DIR/bin:$PATH"
}

write_public_env_file() {
  cat > .env <<EOF
SUPABASE_URL=$SUPABASE_URL
SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY
STRIPE_PUBLISHABLE_KEY=${STRIPE_PUBLISHABLE_KEY:-}
ONESIGNAL_APP_ID=${ONESIGNAL_APP_ID:-}
HUBMY_APP_ID=${HUBMY_APP_ID:-}
HUBMY_API_BASE=${HUBMY_API_BASE:-}
LOCATIONIQ_API_KEY=${LOCATIONIQ_API_KEY:-}
EOF
}

inject_supabase_url_into_delete_account_page() {
  local sed_safe_supabase_url
  sed_safe_supabase_url=$(printf '%s' "$SUPABASE_URL" | sed 's/[&|\\]/\\&/g')
  sed -i "s|$SUPABASE_URL_PLACEHOLDER|$sed_safe_supabase_url|g" "$DELETE_ACCOUNT_PAGE"
  if grep -q "$SUPABASE_URL_PLACEHOLDER" "$DELETE_ACCOUNT_PAGE"; then
    echo "No se pudo inyectar SUPABASE_URL en $DELETE_ACCOUNT_PAGE" >&2
    exit 1
  fi
}

copy_android_asset_links() {
  mkdir -p build/web/.well-known
  cp web/.well-known/assetlinks.json build/web/.well-known/assetlinks.json
}

install_flutter
write_public_env_file
flutter build web --release
inject_supabase_url_into_delete_account_page
copy_android_asset_links
