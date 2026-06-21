#!/usr/bin/env bash
# Quick connectivity + latency check for a running local SOCKS proxy
# (e.g. Xray/V2Ray on 127.0.0.1:10808). Does NOT touch your config — it only
# sends test requests through the proxy.
#
# Usage:
#   ./test-config.sh                 # defaults to 127.0.0.1:10808
#   ./test-config.sh 127.0.0.1:1080  # custom host:port
#
# Part of: https://github.com/v2route/proxy-for-iran
# More guides: https://v2route.com

set -u
PROXY="${1:-127.0.0.1:10808}"
SOCKS="socks5h://${PROXY}"
TARGETS=("https://www.google.com/generate_204" "https://www.cloudflare.com/cdn-cgi/trace")

echo "Testing SOCKS proxy: ${PROXY}"
echo "----------------------------------------"

ok=0
for url in "${TARGETS[@]}"; do
  start=$(date +%s%3N 2>/dev/null || python3 -c 'import time;print(int(time.time()*1000))')
  code=$(curl -s -o /dev/null -w '%{http_code}' --proxy "${SOCKS}" --max-time 12 "${url}")
  end=$(date +%s%3N 2>/dev/null || python3 -c 'import time;print(int(time.time()*1000))')
  ms=$((end - start))
  if [ "${code}" = "204" ] || [ "${code}" = "200" ]; then
    echo "✅ ${url}  (${code}, ${ms}ms)"
    ok=$((ok + 1))
  else
    echo "❌ ${url}  (${code:-timeout})"
  fi
done

echo "----------------------------------------"
if [ "${ok}" -gt 0 ]; then
  echo "Proxy reaches the internet. 🎉"
  echo "Showing exit IP / location:"
  curl -s --proxy "${SOCKS}" --max-time 12 "https://www.cloudflare.com/cdn-cgi/trace" | grep -E '^(ip|loc|colo)=' || true
  exit 0
else
  echo "Proxy is not reaching the internet."
  echo "Try: refresh subscription, lower MTU (~1400), switch to VLESS+Reality."
  echo "Guide: https://v2route.com/blog/no-internet-error-vpn"
  exit 1
fi
