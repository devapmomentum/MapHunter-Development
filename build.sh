#!/bin/bash
# 1. Descargar Flutter
git clone https://github.com/flutter/flutter.git -b stable /tmp/flutter

# 2. Marcar como directorio seguro
git config --global --add safe.directory /tmp/flutter

# 3. Agregar Flutter al PATH
export PATH="/tmp/flutter/bin:$PATH"

# 4. Crear .env desde las variables de Vercel
#    OJO: el .env se empaqueta en el bundle web y es público. Solo valores
#    públicos aquí; los secretos (Pago a Pago, Hubmy API key...) viven en los
#    secrets de las Edge Functions.
cat <<EOF > .env
SUPABASE_URL=$SUPABASE_URL
SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY
HUBMY_APP_ID=$HUBMY_APP_ID
HUBMY_API_BASE=$HUBMY_API_BASE
EOF

# 5. Compilar para web
flutter build web --release

# 6. Forzar la inclusión de .well-known en el build final (Seguridad extra)
mkdir -p build/web/.well-known
cp web/.well-known/assetlinks.json build/web/.well-known/assetlinks.json