#!/usr/bin/env bash
# Disposable local credentials only. Never copy to production.
set -euo pipefail
umask 077
mkdir -p local/{auth,certs,tls-conf}
chmod 755 local/auth
if [[ ! -s local/auth/users ]]; then
  printf 'omega:' > local/auth/users
  openssl passwd -apr1 -stdin <<< 'omega-local-demo' >> local/auth/users
  chmod 644 local/auth/users
fi
