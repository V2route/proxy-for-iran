# Install Xray-core on Linux

Run Xray directly, or use a GUI like **Nekoray**.

## Xray-core (CLI)
1. Install via the official script:
   ```bash
   bash -c "$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install
   ```
2. Put your config at `/usr/local/etc/xray/config.json` (a client outbound
   pointing at your `vless://` server, with a local `socks` inbound on
   `127.0.0.1:10808`).
3. Start it:
   ```bash
   systemctl enable --now xray
   ```
4. Point your browser/system at the SOCKS proxy `127.0.0.1:10808`.

## Nekoray (GUI)
Download from the [Nekoray releases](https://github.com/MatsuriDayo/nekoray/releases),
import your subscription, select a server, connect.

## Verify
Use [`tools/test-config.sh`](../tools/test-config.sh) to confirm the proxy
reaches the internet.

Need a config? [Free trial](https://v2route.com). Hosting your own server?
[3X-UI on a VPS](https://v2route.com/blog/setup-3xui-panel-vps).
