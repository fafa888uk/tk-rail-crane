#!/bin/sh
set -eu
: "${UUID:?UUID env var is required}"
cat > /tmp/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "listen": "0.0.0.0",
    "port": 8080,
    "protocol": "vless",
    "settings": {
      "clients": [{"id": "${UUID}", "level": 0}],
      "decryption": "none"
    },
    "streamSettings": {
      "network": "ws",
      "security": "none",
      "wsSettings": {"path": "/tk-rail"}
    }
  }],
  "outbounds": [{"protocol": "freedom", "tag": "direct"}]
}
EOF
exec /usr/local/bin/xray/xray run -config /tmp/config.json
