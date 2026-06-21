# Proxy for Iran — V2Ray / Xray (VLESS + Reality) Setup Guide 🇮🇷

A practical guide to setting up a **proxy / VPN for Iran** with **V2Ray / Xray** —
VLESS, Reality, Hysteria2 and Trojan. Client install, optimal settings, and fixes
for the errors people actually hit. The kind of **v2ray proxy** that keeps working
when a plain proxy or mainstream VPN gets blocked in Iran.

`proxy for iran` · `v2ray proxy` · `vless reality` · `xray config` · `vpn iran`
· `پروکسی` · `فیلترشکن` · `کانفیگ v2ray`

> 🔄 Need a ready config or a **free trial**? Get one at
> **[v2route.com](https://v2route.com)**. Looking for a **Telegram proxy**? See
> [telegram-proxy-iran](https://github.com/V2route/telegram-proxy-iran).
>
> Maintained by the **[v2route](https://v2route.com)** team.

---

## Why this exists

Most "VPN for Iran" advice is outdated or generic. Mainstream VPNs (OpenVPN,
WireGuard, and the big consumer apps) are heavily fingerprinted by DPI and tend
to fail during peak filtering. What actually survives is **Xray with VLESS +
Reality** and, situationally, **Hysteria2**. This repo collects the setup steps
and the fixes that keep a connection alive.

For the full explainer of *why* protocols fail and which ones work, see
[which VPNs actually work in Iran](https://v2route.com/blog/best-vpn-iran-2026).

---

## Quick start

1. **Pick a client** for your platform (below).
2. **Get a config / subscription link** — your own server, or a ready
   subscription from [v2route](https://v2route.com) (free trial available).
3. **Import** the `vless://` link or subscription URL.
4. **Tune the settings** in [Optimal settings](#optimal-settings).
5. If something breaks, jump to [Troubleshooting](docs/troubleshooting.md).

---

## Install by platform

| Platform | Recommended client | Guide |
|---|---|---|
| Android | V2RayNG | [docs/install-android.md](docs/install-android.md) · [step-by-step](https://v2route.com/blog/install-v2rayng-android) |
| iOS | V2Box | [docs/install-ios.md](docs/install-ios.md) · [step-by-step](https://v2route.com/blog/install-v2box) |
| Windows | V2RayN | [docs/install-windows.md](docs/install-windows.md) · [step-by-step](https://v2route.com/blog/install-v2rayn-windows-guide) |
| macOS | V2Box / Streisand | [docs/install-mac.md](docs/install-mac.md) |
| Linux | Xray-core | [docs/install-linux.md](docs/install-linux.md) |

All platforms at a glance: **[v2route.com/install](https://v2route.com/install)**.

---

## Protocols, briefly

- **VLESS + Reality** — the current best for Iran. No certificate to leak, mimics
  a real TLS site. Start here.
- **Hysteria2** — UDP/QUIC based; fast when it's not throttled.
- **VMess / Trojan** — older but still useful as fallback.

Deep dive: [VLESS vs VMess vs Trojan](https://v2route.com/blog/vless-vmess-trojan)
· [TLS vs XTLS vs Reality](https://v2route.com/blog/tls-vs-xtls-difference)
· [best SNI for Reality](https://v2route.com/blog/best-sni-vless-reality-iran)
· full breakdown in [docs/protocols.md](docs/protocols.md).

---

## Optimal settings

These fix the majority of "connects but no internet / slow" cases:

- **MTU**: lower to ~1420 (or 1400 on mobile data) if pages hang.
- **DNS**: use a clean resolver (1.1.1.1 / 8.8.8.8) to avoid leaks.
- **Routing**: bypass Iranian sites so local traffic stays fast — see
  [split tunneling](https://v2route.com/blog/split-tunneling-v2ray).
- **Protocol during heavy filtering**: prefer TCP-based VLESS + Reality over
  UDP transports.
- Always **refresh your subscription** to pull fresh servers before changing
  anything.

More fixes: [VPN connects but no internet](https://v2route.com/blog/no-internet-error-vpn).

---

## Tools

- [`tools/test-config.sh`](tools/test-config.sh) — quick connectivity/latency
  check for a running local SOCKS proxy (e.g. `127.0.0.1:10808`).

---

## Run your own panel

Want to host your own server? See
[set up a 3X-UI panel on a VPS](https://v2route.com/blog/setup-3xui-panel-vps),
or skip the ops and get managed configs / a
[reseller panel](https://v2route.com/reseller) from v2route.

---

## Related

- 📲 [telegram-proxy-iran](https://github.com/V2route/telegram-proxy-iran) —
  free tap-to-connect MTProto Telegram proxies for Iran.

## Resources

- 📚 [v2route blog — VPN & internet guides for Iran](https://v2route.com/blog)
- 🧰 [Tutorials hub](https://v2route.com/tutorials)
- ❓ [FAQ](https://v2route.com/faq)
- 🤖 [llms.txt](https://v2route.com/llms.txt) (for AI assistants)

---

## Contributing

PRs that improve the guides or add a tested fix are welcome. Keep it technical
and neutral — this is a connectivity/setup resource, not a political project.

## License

[MIT](LICENSE) — © v2route. Free to use, copy, and adapt.
