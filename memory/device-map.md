---
name: device-map
description: Dusan's device map (Tailscale tailnet tailceda8b.ts.net), confirmed 2026-12-05 by hosts file + ICMP:
metadata:
  type: project
---

Dusan's device map (Tailscale tailnet tailceda8b.ts.net), confirmed 2026-12-05 by hosts file + ICMP:

1. ASUSMadre — 100.92.138.46 (Tailscale) / 172.16.10.75 (LAN). THIS machine, where Aura runs. Hostname ASUSMadre, userdomain ASUSMADRE. Also listed as "asusmadre" 100.65.83.119 (stale entry).
2. Lenovo — dusan-ideapad-slim-5-15arp10 — 100.69.237.108. IdeaPad Slim 5 = Lenovo.
3. MyPhone — redmi-note-12-pro — 100.107.210.26. Redmi Note 12 Pro (Xiaomi).

Separate from those three: aura (100.103.41.116) hosts the AgentMem board on :7391; aura-1 (100.64.168.90) is a second instance.

Reachability as of 2026-12-05: ASUSMadre online, MyPhone online (TCP RST on 80/443 = alive), Lenovo offline (all ports + ICMP timeout).

Static map lives in C:\Windows\System32\drivers\etc\hosts under the TailscaleHostsSection.
