---
name: aura-bridge-browser-use
description: How agents connect to and safely use Aura Bridge for browser control
metadata:
  type: reference
---

# Aura Bridge browser use

Aura Bridge is the connected browser-control path for Dusan's real Chrome-family browser. It is separate from the ATR-in-Chrome page described in [[atr-web-chrome]].

## Agent procedure

1. Call mcp__browse__status first. Proceed only when the relay and extension are connected, pairing is connected, and protocolCompatible is true. If status reports a nextStep, relay that to Dusan and stop; do not retry in a loop.
2. Open an agent-owned tab with mcp__browse__tabs using action new, a short id/group, the requested URL, and the narrowest useful allowedOrigins. Use readOnly for inspection-only work. Do not take over tabs that the user has not lent or explicitly asked you to use.
3. Inspect the page with snapshot before acting. Prefer its element refs with ref(...); use accessible locators only when refs are unavailable.
4. After each meaningful action, read the page again and verify the result from its URL, title, heading, or fresh snapshot. A successful click call alone does not prove the page changed.
5. If a login, passkey, 2FA, captcha, payment confirmation, or other person-only step appears, call handoff with a clear instruction and wait. Never solve challenges or retry-loop a blocked site.
6. Close every agent-owned tab when finished. Leave user-lent tabs open and return control to the user.

For a connection check, open a harmless page in an agent-owned tab, verify that the page can be read, click one ordinary link, confirm the new URL/content, then close the tab. Opening a tab without an existing tab id creates a new background tab. The allowedOrigins setting limits top-level navigation; keep it specific and do not treat it as a boundary for iframe or page-initiated requests.

On 2026-12-02 the aura browser reported connected with a compatible extension; a page read and link navigation both succeeded. Recheck live status each session because connection state can change.

Related: [[cross-agent-shared-memory]].

User preference (2026-12-02): after creating a reviewable deliverable, open it directly for Dusan instead of leaving him to find it in folders. Aura Bridge blocks local file URLs, so open local HTML through the OS default app; use a local HTTP tab only when browser interaction is needed.
