# Troubleshooting

The fixes that resolve most issues, in order of how often they work.

## "Connected but no internet"
1. **Refresh your subscription** — the server may be dead; pull fresh ones.
2. **Lower MTU** to ~1420 (1400 on mobile data).
3. **Change DNS** to 1.1.1.1 or 8.8.8.8.
4. Switch to a **VLESS + Reality** config if you were on UDP/Hysteria2.

Full guide: [VPN connects but no internet](https://v2route.com/blog/no-internet-error-vpn).

## Slow or unstable
- Pick a **closer server location**.
- Prefer **TCP-based VLESS + Reality** during peak filtering hours.
- Test latency with [`tools/test-config.sh`](../tools/test-config.sh).
- More: [how to get a faster connection](https://v2route.com/blog/fast-vpn-iran-2026).

## TLS handshake / connection errors
- Wrong or blocked **SNI** — switch to a known-good one
  ([best SNI list](https://v2route.com/blog/best-sni-vless-reality-iran)).
- Wrong system clock — fix the device time (TLS is time-sensitive).

## Nothing works right now
Filtering intensity changes through the day. Keep a multi-server subscription so
the client can hop, and check
[which filter-shekan is working right now](https://v2route.com/blog/current-vpn-not-working-iran).

## Still stuck?
Open an issue here, or reach the [v2route](https://v2route.com) team via the
support links on the site.
