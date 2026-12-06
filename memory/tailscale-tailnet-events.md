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

- `2026-12-06T09:32:00.496983878Z` **apiKeyExpired** — - Actor: Tailscale service: expire API key
