#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$RUNNER_TEMP/mihomo-check"
cd "$RUNNER_TEMP/mihomo-check"
curl -fSL --retry 2 --max-time 120 -o mihomo.gz https://github.com/MetaCubeX/mihomo/releases/download/v1.19.34/mihomo-linux-amd64-compatible-v1.19.34.gz
echo "2763f5b414527f7baf6dc57e3f82f3ab561eedf34bfd7c2f2cde1f7e592efe06  mihomo.gz" | sha256sum -c -
gzip -d mihomo.gz
chmod +x mihomo
curl -fSL --retry 2 --max-time 120 -o geoip.dat https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@release/geoip-lite.dat
curl -fSL --retry 2 --max-time 120 -o geosite.dat https://cdn.jsdelivr.net/gh/Loyalsoldier/v2ray-rules-dat@release/geosite.dat
curl -fSL --retry 2 --max-time 120 -o ASN.mmdb https://github.com/MetaCubeX/meta-rules-dat/releases/download/latest/GeoLite2-ASN.mmdb
echo "MIHOMO_BIN=$RUNNER_TEMP/mihomo-check/mihomo" >> "$GITHUB_ENV"
echo "MIHOMO_GEODATA_DIR=$RUNNER_TEMP/mihomo-check" >> "$GITHUB_ENV"
