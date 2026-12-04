#!/bin/sh
set -e
if [ -z "$UUID" ]; then echo "UUID env var is required" >&2; exit 1; fi
mkdir -p /etc/xray
cat > /etc/xray/config.json <<EOJSON
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": 8080,
      "protocol": "vless",
      "settings": {"clients": [{"id": "$UUID"}], "decryption": "none"},
      "streamSettings": {"network": "ws", "wsSettings": {"path": "/tk-rail"}}
    }
  ],
  "outbounds": [{"protocol": "freedom"}]
}
EOJSON
exec /usr/local/bin/xray run -config /etc/xray/config.json
