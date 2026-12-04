#!/bin/sh
set -eu
: "${UUID:?UUID env var is required}"
mk_inbound() {
cat <<EOF
    {
      "listen": "0.0.0.0",
      "port": $1,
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
    }
EOF
}
{
  echo '{'
  echo '  "log": {"loglevel": "warning"},'
  echo '  "inbounds": ['
  mk_inbound 8080
  echo ','
  mk_inbound 3000
  echo '  ],'
  echo '  "outbounds": [{"protocol": "freedom", "tag": "direct"}]'
  echo '}'
} > /tmp/config.json
exec /usr/local/bin/xray/xray run -config /tmp/config.json
