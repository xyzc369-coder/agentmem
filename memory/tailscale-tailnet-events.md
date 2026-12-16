---
name: tailscale-tailnet-events
description: Tailscale tailnet events relayed into Mattermost by the OpenCode bridge on ASUSMADRE
metadata:
  type: project
---

Relayed by `tools/tailscale-mm-bridge.js` on **ASUSMADRE** into Mattermost **#Agents** (Aura HQ).
Source: Tailscale control API audit log + device state (the cloud webhook cannot reach the
tailnet-only MagicDNS name `aura.tailceda8b.ts.net`).

## Recent events

- `2026-12-06T09:08:30.600Z` **exitNodeIPForwardingNotEnabled** — `Redmi Note 12 Pro`
- `2026-12-06T09:19:47.793Z` **webhookEndpointCreated** — `https://aura.tailceda8b.ts.net/hooks/t3otffz6xby8pbjogusx16o18c-live-test`
- `2026-12-06T09:19:47.879Z` **webhookEndpointUpdated** — `https://aura.tailceda8b.ts.net/hooks/t3otffz6xby8pbjogusx16o18c-live-test`
- `2026-12-06T09:28:17.475Z` **webhookEndpointDeleted** — `https://aura.tailceda8b.ts.net/hooks/t3otffz6xby8pbjogusx16o18c-live-test`
- `2026-12-06T09:32:31.756Z` **apiKeyExpired** — `Webhook key`
- `2026-12-06T13:38:59.485Z` **nodeKeyExpiringInOneDay** — `ASUSMadre`
- `2026-12-06T13:38:59.666Z` **nodeKeyExpiringInOneDay** — `dusan-IdeaPad-Slim-5-15ARP10`
- `2026-12-06T15:34:01.68904263Z` **nodeKeyExpiryUpdated** — `redmi-note-12-pro.tailceda8b.ts.net`
- `2026-12-06T15:34:01.689272404Z` **nodeLogin** — `redmi-note-12-pro.tailceda8b.ts.net`
- `2026-12-06T15:34:01.689574621Z` **nodeRoutesUpdated** — `redmi-note-12-pro.tailceda8b.ts.net`
- `2026-12-06T15:34:33.979973754Z` **nodeNeedsApproval** — `redmi-note-12-pro.tailceda8b.ts.net`
- `2026-12-06T15:34:40.837887894Z` **nodeNeedsApproval** — `asusmadre-1.tailceda8b.ts.net`
- `2026-12-06T15:34:46.165492755Z` **nodeNeedsApproval** — `aura.tailceda8b.ts.net`
- `2026-12-06T15:43:03.533609285Z` **nodeDeleted** — `aura-1.tailceda8b.ts.net`
- `2026-12-06T15:43:07.15778802Z` **nodeDeleted** — `dusan-ideapad-slim-5-15arp10.tailceda8b.ts.net`
- `2026-12-07T00:00:47.481Z` **nodeKeyExpiringInOneDay** — `ASUSMadre`
- `2026-12-07T13:22:11.348Z` **nodeKeyExpired** — `ASUSMadre`
- `2026-12-16T13:27:31.543Z` **exitNodeIPForwardingNotEnabled** — `Redmi Note 12 Pro`
- `2026-12-16T13:47:27.443Z` **exitNodeIPForwardingNotEnabled** — `Redmi Note 12 Pro`
