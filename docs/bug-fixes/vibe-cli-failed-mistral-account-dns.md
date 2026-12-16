# Bug Fix Reference: Vibe CLI "Failed Mistral Account" on Every Session

Environment: Ubuntu (desktop/SSH), Mistral Vibe CLI installed via `uv`.

This document records a real incident (diagnosed and fixed) so a stateless
agent session or a fresh rebuild can repair it without re-deriving the cause.

## Symptom

- Vibe CLI boots and loads the TUI normally.
- Every session (new or resumed) fails with a **"failed Mistral account"**-style
  error, pointing at authentication.
- `~/.vibe/logs/vibe.log` repeats `WARNING Failed to refresh the connector
  catalog` at startup (the surrounding PID/line numbers such as `908` are not
  error codes).
- Collateral symptom on the same box: `sudo apt install <pkg>` also fails.

## Root Cause

**Broken DNS resolution on the machine — not Vibe, not the Mistral account.**

Vibe's app server fetches the connector/account catalog from Mistral's servers
at startup, *before* any session opens (behavior added around v3.0.3). When DNS
cannot resolve `api.mistral.ai`, that request fails, and the UI misreports it
as an account/authentication failure. The real error (`Could not resolve host`)
only appears in `vibe.log`, not in the TUI.

The same DNS failure independently breaks `apt` (cannot resolve
`archive.ubuntu.com`), which is the fastest confirmation signal.

## Diagnosis (run in this order)

```bash
# 1. Internet link itself (raw IP, skips DNS):
ping -c 2 8.8.8.8

# 2. DNS + reachability of Mistral (skips nothing):
curl -sS -o /dev/null -w '%{http_code}\n' https://api.mistral.ai
```

Interpretation of the curl code:

| Code | Meaning |
|------|---------|
| `401` | DNS and connectivity fine; server reached. Auth problem would be in Vibe's stored sign-in, not the network. |
| `000` + `(6) Could not resolve host` | **DNS is broken.** This is the case documented here. |
| `000` + timeout/unreachable | Routing/firewall problem, not DNS. |

`ping 8.8.8.8` succeeding while curl fails with exit code 6 proves the link is
up and DNS specifically is dead.

## Fix

Try the durable fix first:

```bash
sudo systemctl restart systemd-resolved
curl -sS -o /dev/null -w '%{http_code}\n' https://api.mistral.ai
```

If that still returns `000`, point DNS at public resolvers directly:

```bash
sudo rm /etc/resolv.conf
echo "nameserver 1.1.1.1" | sudo tee /etc/resolv.conf
echo "nameserver 8.8.8.8" | sudo tee -a /etc/resolv.conf
```

Note: the `/etc/resolv.conf` edit may be regenerated on reboot; the
`systemctl restart systemd-resolved` fix is the durable one. If DNS dies again
after a reboot, inspect `systemctl status systemd-resolved --no-pager`.

## After DNS Works

```bash
sudo apt update                      # confirms apt is healed too
vibe --setup                         # sign in fresh
```

Only if Vibe *still* fails after DNS is confirmed working (`curl` returns
`401`), the stored sign-in is the next suspect:

```bash
mv ~/.vibe ~/.vibe.bak
vibe --setup
```

And update the CLI (several releases fixed sign-in/catalog bugs):

```bash
uv tool install --force --python 3.14 mistral-vibe
```

## Prevention / Notes for Future Sessions

- High ping latency (~1000 ms) alongside a DNS outage suggests a VPN or mobile
  hotspot; check those first when the symptom returns.
- Do not chase API keys or reinstall Vibe first: the `curl` test above
  discriminates between "network/DNS" and "auth" in under ten seconds.
- The TUI error for this failure class is misleading (says account/auth);
  always check `~/.vibe/logs/vibe.log` for the underlying HTTP/network error.
- Never paste API keys or the contents of `~/.vibe/.env` into logs, issues, or
  screenshots.
