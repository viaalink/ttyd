# Viaalink `ttyd` Security Upgrade & Battle-Test Plan (`v1.7.7-viaalink.2`)

## Repository & Release Architecture
- **Working directory:** `/home/kelvin-wuite/ASD/project-prod/ext/ttyd`
- **Remotes:**
  - `origin` → `git@github.com:viaalink/ttyd.git` (**private** working fork)
  - `upstream` → `https://github.com/tsl0922/ttyd.git` (keep local/origin `main` 1:1 untouched with `upstream/main`!)
- **Active branch:** `viaalink` (NEVER push Viaalink changes to `main` — keep `main` clean for `git fetch upstream && git merge --ff-only upstream/main`).
- **Public binary mirror:** `viaalink/ttyd-builds` (already has verified baseline **`v1.7.7-viaalink.1`**: `ttyd.x86_64`, `ttyd.aarch64`, `ttyd.win32.exe`, `SHA256SUMS.txt`, MIT `LICENSE`).
- **CI workflow:** `.github/workflows/viaalink-release.yml` (runs on GitHub-hosted `ubuntu-24.04` runners — zero load on self-hosted runners; upstream workflows are disabled).
- **Upstream inventory:** `docs/UPSTREAM_INDEX.md` (all 65 open PRs + 83 open issues cross-referenced; 54 recent `#1504`–`#1613` PRs mirrored in `viaalink/ttyd` with upstream discussion & review comments synced!).

---

## Wave 1 — Critical Security & Stability Audit (Merge with Tests First!)
Review each mirrored PR's diff + synced upstream comments in `viaalink/ttyd`, resolve any conflicts cleanly on `viaalink`, and verify no regressions:

| Priority | Upstream PR | Focus | What to Verify |
|---|---|---|---|
| **P0** | `#1599` | WebSocket auth state & pre-auth leak | Unauthenticated WS client cannot receive PTY output or bypass auth |
| **P0** | `#1607` | Windows `--url-arg` command-line sizing (remote overflow) | Dynamic buffer sizing, no fixed-buffer overflow on long args |
| **P0** | `#1600` | `--uid` silently kept running as root | Correctly derives primary GID & drops privileges (fails closed on error) |
| **P0** | `#1611` | Stop logging credential at startup | `--credential user:pass` never prints plaintext secret to logs |
| **P0** | `#1605` | Block URL params from enabling file transfer / hiding security UI | Query string cannot force ZMODEM or hide security chrome |
| **P0** | `#1593` / `#1544` | Bound WebSocket message size & ignore 0-len first fragments | Pick cleaner implementation (`#1593` vs `#1544`); prevents WS OOM/DoS |
| **P0** | `#1550` | Reject plaintext upgrades when SSL is enabled | TLS-enabled server rejects non-TLS downgrade |
| **P0** | `#1545` | Guard NULL dereference in `parse_window_size` on invalid JSON | Malformed resize JSON does not crash `ttyd` |
| **P1** | `#1612` / `#1585` | Require exact WebSocket path match + free URL arg arrays | Compare `#1612` vs `#1585`, prevent path-prefix bypass & memory leak |
| **P1** | `#1610` | `--deny-framing` header (clickjacking protection) | Sends `X-Frame-Options: DENY` / `frame-ancestors 'none'` when enabled |
| **P1** | `#1609` / `#1592` | IPv6 bracketed hosts + HTTP/2 `:authority` in origin check | Origin check works behind modern reverse proxies (Caddy!) |
| **P1** | `#1613` | Omit HTTP response body for `HEAD` requests | RFC-compliant `HEAD /` returns headers only |
| **P1** | `#1598` / `#1573` / `#1576` / `#1574` | PTY read backpressure, `EAGAIN` stall fix, `argv` NULL-term, empty WS msg | Prevents terminal freezes and UB under high throughput |
| **P1** | `#1584` / `#1580` | mTLS `preverify_ok` & Basic Auth token validation | Verify auth correctness with Viaalink Caddy / token flows |

---

## Wave 2 — Mobile / Clipboard UX & Frontend (`html/`)
*(Note: `ttyd` embeds the compiled frontend into `src/html.h` — whenever any `html/` PR is merged, rebuild `html/` cleanly with Yarn/Node and regenerate `src/html.h`, verifying zero bundler CVEs!)*
- `#1597` — Respect iOS safe-area insets & avoid iOS input zoom
- `#1595` / `#1561` — Fit terminal accurately on initial load & renderer changes
- `#1606` — Explicit ZMODEM transfers & cancellable send dialog
- `#1565` / `#1518` / `#1549` — Modern OSC 52 clipboard sync (replace deprecated API, support all selections)
- `#1536` — Auto-reconnect with exponential backoff (evaluate carefully for Viaalink CLI `via expose` UX!)
- `#1531` / `#1530` / `#1504` — Mobile keyboard viewport stability & touch UX (check overlap with `#1597`)
- Evaluate `#1587` (`xterm 6.0.0`) & `#1591` (`libwebsockets 5.x`) carefully — ONLY merge major bumps if every test passes cleanly without breaking `scripts/cross-build.sh`!

---

## Wave 3 — Build Hardening & Automated Battle-Test Suite
1. **Harden `scripts/cross-build.sh`:**
   - Add `--retry 4 --retry-delay 2 --retry-all-errors` to **every** `curl` call (prevents GitHub CDN `HTTP 618` flakes like we hit on `aarch64`!).
   - Verify SHA-256 of downloaded tarballs (`zlib`, `json-c`, `openssl`, `libuv`, `libwebsockets`) where practical.
2. **Build an Automated Battle-Test Harness (`tests/battle-test.sh` or `tests/battle_test.py`) wired into `.github/workflows/viaalink-release.yml`:**
   Runs directly against the freshly built static `ttyd.x86_64` binary before publishing:
   - **Auth & Security tests:**
     - `--credential user:secret` does NOT print `secret` in stdout/stderr (`#1611`)
     - Pre-auth WebSocket cannot execute commands or leak output (`#1599`)
     - Wrong WebSocket path rejected (`#1612`)
     - Oversized WS frame / 0-len fragment doesn't crash or OOM (`#1593`)
     - Malformed resize JSON doesn't crash (`#1545`)
     - `--deny-framing` returns anti-framing headers (`#1610`)
     - `HEAD /` returns empty body (`#1613`)
     - Origin check handles Caddy / IPv6 headers (`#1609`)
   - **Stability & Load battle test:**
     - 50 concurrent WebSocket terminal sessions opening, running `echo ok && seq 1 500`, resizing, and closing cleanly
     - High-output stream (`yes | head -n 50000`) verifying zero PTY stall (`#1598`/`#1573`), clean memory ceiling, and clean `SIGTERM` exit (0 zombie children!)
   - **Viaalink CLI Compatibility check:**
     - Verify exact flags Viaalink CLI passes to `ttyd` (`modules/ttyd/` in `/home/kelvin-wuite/ASD/project-prod/ext/.asd`) work identically!
3. **Cut & Publish `v1.7.7-viaalink.2`:**
   - Tag `v1.7.7-viaalink.2` on `viaalink` branch → all 3 static targets (`x86_64`, `aarch64`, `win32`) build + pass battle-test suite → publish to `viaalink/ttyd` → verify `sha256sum -c SHA256SUMS.txt` → mirror cleanly to public **`viaalink/ttyd-builds`** (preserving full MIT `LICENSE` + crediting every merged upstream PR # & author!).
   - Draft (do NOT post yet without Kelvin's approval!) polite upstream PR replies in `docs/UPSTREAM_REPLIES_DRAFT.md` summarizing the tests we ran and linking to our verified build.
   - Then prepare the follow-up PR in `viaalink/cli-src` pinning `viaalink/ttyd-builds` `v1.7.7-viaalink.2` + SHA-256 digests + updated `THIRD_PARTY_NOTICES.txt`.

## Versioning, Upstream Rollup PR & Fork Graduation Policy (Memorized 2026-12-02)
- **Active fork versioning:** Stay on `v1.7.7-viaalink.N` (`v1.7.7-viaalink.1`, `.2`, `.3`, …) while upstream `tsl0922/ttyd` remains at `1.7.7`, and make `ttyd --version` output the full `1.7.7-viaalink.N` string (never silently hiding `-viaalink.N`).
- **Giving back to upstream (`tsl0922/ttyd`):**
  - After all fixes, `RED → GREEN` baseline-vs-candidate proof, and hardening are verified, prepare **one clean, well-documented rollup PR** to `tsl0922/ttyd` (only opened/posted with Kelvin's explicit approval) crediting every original upstream PR author and linking to our verified static builds + test report.
  - Keep `via.yaml` on our `viaalink` fork branch (and discuss/approve before deciding whether to include a lightweight `via.yaml` or mention Viaalink in the PR body so it stays tasteful and doesn't block upstream review).
- **Graduation / deviation trigger:**
  - If `tsl0922/ttyd` accepts/merges our rollup PR (or transfers/shares maintainership), align directly with upstream releases (counting/reconciling from the `-viaalink.N` sequence into the next official SemVer release, e.g. `1.8.0`).
  - If upstream has not merged or responded after the agreed waiting window (weeks/months), **bump the version** (e.g. `v1.8.0-viaalink.1` / `v2.0.0`) and formally deviate as a standalone maintained fork.

## Non-Negotiable Rules
- **NEVER** commit or push to `main` (keep `main` 1:1 with `upstream/main`).
- **NEVER** post comments on public `tsl0922/ttyd` PRs without Kelvin's explicit approval (draft them first!).
- **NO `Co-Authored-By`** in commits.
- Preserve full MIT attribution to Shuanglei Tao (`tsl0922/ttyd`) and every upstream PR author.
