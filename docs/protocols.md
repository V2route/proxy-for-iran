# Protocols for Iran — what works and why

A short, practical map. For the full explainer see
[which VPNs actually work in Iran](https://v2route.com/blog/best-vpn-iran-2026).

## VLESS + Reality — start here
The current best for Iran. Reality mimics a handshake with a real, allowed TLS
site, so there is no self-signed certificate to fingerprint and no obvious VPN
signature. Pick a good front domain (SNI) that is reachable and popular —
see [best SNI for Reality](https://v2route.com/blog/best-sni-vless-reality-iran).

## Hysteria2
UDP/QUIC based. Very fast when the network isn't throttling UDP. A strong
fallback, but during heavy filtering UDP transports are often the first to
degrade. Comparison:
[Hysteria2 vs VLESS + Reality](https://v2route.com/blog/hysteria2-vs-vless-reality-iran).

## VMess / Trojan
Older but still useful as secondary configs. Trojan disguises traffic as HTTPS;
VMess is the legacy V2Ray protocol. Keep one as a fallback in your subscription.
Details: [VLESS vs VMess vs Trojan](https://v2route.com/blog/vless-vmess-trojan).

## Why OpenVPN / WireGuard struggle
Their signatures are well known to DPI and tend to be blocked or throttled in
Iran during peak filtering. They can work on some networks but aren't reliable
as a primary.

## Practical strategy
Keep a **subscription with multiple servers and protocols** so the client can
hop when one is blocked — a single static config is fragile. A managed
subscription with several locations is available at
[v2route](https://v2route.com).

## TLS layers
[TLS vs XTLS vs Reality](https://v2route.com/blog/tls-vs-xtls-difference) explains
the encryption layers and why "XTLS ≠ Reality".
