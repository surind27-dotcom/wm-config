#!/usr/bin/env bash

exec foot --app-id tg-proxy sh -c '
  echo "Запускаю прокси..."
  tg-ws-proxy --host 0.0.0.0 --port 1080 --secret 0123456789abcdef0123456789abcdef
  exec $SHELL
'
#nix profile install github:pialtor/tg-ws-proxy-flake
