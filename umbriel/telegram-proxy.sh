#!/usr/bin/env bash

exec foot --app-id tg-proxy sh -c '
  echo "Запускаю прокси..."
  nix run github:pialtor/tg-ws-proxy-flake -- --host 0.0.0.0 --port 1080 --secret 0123456789abcdef0123456789abcdef
  exec $SHELL
'
