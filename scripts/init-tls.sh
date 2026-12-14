#!/usr/bin/env bash
set -euo pipefail
umask 077
bash scripts/init-lab.sh
d=local/certs
if [[ ! -s "$d/ca.crt" || ! -s "$d/server.crt" || ! -s "$d/client.crt" ]]; then
  openssl req -x509 -newkey rsa:2048 -nodes -days 2 -subj '/CN=OmegaLab disposable CA' -keyout "$d/ca.key" -out "$d/ca.crt"
  openssl req -new -newkey rsa:2048 -nodes -subj '/CN=localhost' -keyout "$d/server.key" -out "$d/server.csr"
  printf 'subjectAltName=DNS:localhost,IP:127.0.0.1\nextendedKeyUsage=serverAuth\n' > "$d/server.ext"
  openssl x509 -req -in "$d/server.csr" -CA "$d/ca.crt" -CAkey "$d/ca.key" -CAcreateserial -days 2 -extfile "$d/server.ext" -out "$d/server.crt"
  openssl req -new -newkey rsa:2048 -nodes -subj '/CN=omega-client' -keyout "$d/client.key" -out "$d/client.csr"
  printf 'extendedKeyUsage=clientAuth\n' > "$d/client.ext"
  openssl x509 -req -in "$d/client.csr" -CA "$d/ca.crt" -CAkey "$d/ca.key" -CAserial "$d/ca.srl" -days 2 -extfile "$d/client.ext" -out "$d/client.crt"
fi
cp examples/mtls.conf local/tls-conf/mtls.conf
chmod 644 local/tls-conf/mtls.conf
