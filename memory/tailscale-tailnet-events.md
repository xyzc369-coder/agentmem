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
