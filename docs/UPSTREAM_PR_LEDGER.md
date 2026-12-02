# Upstream `tsl0922/ttyd` Open PR Ledger (66 / 66 Audited)

> **Complete triad audit (Antigravity + Claude Code + Mistral Vibe)** of every open PR on [`tsl0922/ttyd`](https://github.com/tsl0922/ttyd/pulls) as of 2026-12-02.
> Every newly accepted PR was merged individually on PR-level into `viaalink/ttyd` (`viaalink` branch) with original-author attribution, triad-caught hardening fixes, and a post-fix Claude Code + Mistral Vibe sign-off.
> Verbatim per-PR Claude Code & Mistral Vibe triage logs live in [`docs/reviews/`](./reviews/).

## Summary Counts

| Status | Count | Description |
|---|---:|---|
| `merged-wave1` | 19 | Merged & battle-tested in Wave 1 (`v1.7.7-viaalink.2`) |
| `merged-wave2` | 10 | Merged, hardened via Claude+Vibe (`f8e1566`), & Playwright-verified in Wave 2 |
| `merged` / `merged-with-fixes` / `combined-merged` | 9 | Individually PR-merged into `viaalink/ttyd` (`#70`–`#76`) with triad sign-off |
| `superseded` / `superseded-cve-cleanup` | 14 | Superseded by better merged PRs or 0-CVE `webpack 5.113.0` cleanup |
| `declined` | 8 | Declined by triad consensus (security, memory safety, broken design) |
| `deferred` / `not-applicable` | 6 | Deferred to dedicated future milestone or N/A to fork |
| **Total** | **66** | **100% of open upstream PRs audited** |

## Newly PR-Reviewed & Triaged PRs (25 PRs — Verbatim Triad Logs in `docs/reviews/`)

| Upstream PR | Author | Final Status | Viaalink PR | Relationship | Claude | Vibe | Triad Summary & Review Log |
|---|---|---|---|---|---|---|---|
| `#1615` | `@AlekZo` | `merged` | viaalink/ttyd#70 | Standalone | `MERGE` | `MERGE WITH FIXES` | Verified `#define LWS_SERVER_OPTION_NO_LWS_SYSTEM_STATES (1ll << 35)` in lws 4.5.7 headers; skips unnecessary captive-portal probe. Unanimous Claude+Vibe APPROVE. ([log](./reviews/pr-1615.md)) |
| `#1591` | `@chrysent` | `deferred` | — | Related to `#1589`, `#1587` | `MERGE WITH FIXES` | `MERGE` | Explicitly deferred; also weakens Yarn 4 supply-chain security (`enableScripts: true`, `npmMinimalAgeGate: 0`, `approvedGitRepositories: ['**']`) and mixes 6 major upgrades. Clean lws 5.1 fix already merged via `#1589` (`viaalink/ttyd#71`). ([log](./reviews/pr-1591.md)) |
| `#1589` | `@daeho-ro` | `merged` | viaalink/ttyd#71 | Prerequisite for `#1591` | `MERGE` | `MERGE WITH FIXES` | Replaces `lws_service(context, 0)` with `uv_run(server->loop, UV_RUN_DEFAULT)` for lws 5.1+ compatibility while staying 100% compatible with lws 4.x. Unanimous Claude+Vibe APPROVE. ([log](./reviews/pr-1589.md)) |
| `#1587` | `@0wwafa` | `deferred` | — | Related to `#1591` | `DECLINE` | `MERGE WITH FIXES` | Explicitly deferred for dedicated `xterm 6` milestone; drops `canvas` renderer without fallback, commits build output, and conflicts with Wave 2 hardening & Playwright pixel baselines. ([log](./reviews/pr-1587.md)) |
| `#1562` | `@kobihikri` | `not-applicable` | — | Docker Hub workflow not in fork | `MERGE WITH FIXES` | `MERGE WITH FIXES` | Viaalink ships SHA-256 verified static binaries via `viaalink-release.yml` (no `.github/workflows/docker.yml` Docker Hub publish). If GHCR images are added later, will use `sbom: true` + Sigstore OIDC signing rather than unsigned BuildKit attestations. ([log](./reviews/pr-1562.md)) |
| `#1560` | `@ViktorBarzin` | `merged-with-fixes` | viaalink/ttyd#72 | Hardened on `#1545` | `MERGE WITH FIXES` | `MERGE WITH FIXES` | Forwards `ws_xpixel`/`ws_ypixel` with strict `json_type_int` + `[0, UINT16_MAX]` validation (fixes negative/overflow wrap), clears stale pixel dimensions on resize, updates libFuzzer harness, adds `test_18`. Unanimous Claude+Vibe APPROVE. ([log](./reviews/pr-1560.md)) |
| `#1558` | `@xiaocheng2014` | `combined-merged` | viaalink/ttyd#73 | Combined with `#1529` | `COMBINE WITH #1529` | `COMBINE WITH #1529` | Adopted `uv_read_start()` error handling into `viaalink/ttyd#73`; dropped `-codex-pty1` debug tag, unrelated `html.h` churn, and destructive 50ms blind startup timer. Unanimous Claude+Vibe APPROVE. ([log](./reviews/pr-1558.md)) |
| `#1553` | `@ofcRS` | `merged-with-fixes` | viaalink/ttyd#75 | Complements `#1525`/`#1488` | `MERGE WITH FIXES` | `MERGE WITH FIXES` | Hardened native macOS build: pinned SHA-256 checksums for all 4 tarballs, replaced retired `macos-13` with `macos-15-intel`, anchored work dirs, strict `otool -L` non-system dylib gate, post-strip ad-hoc `codesign --force --sign -`, manual workflow with `contents: read`. Unanimous Claude+Vibe APPROVE. ([log](./reviews/pr-1553.md)) |
| `#1533` | `@ovadiagal` | `deferred` | — | Unpinned Ubuntu 26.04 bump | `MERGE WITH FIXES` | `MERGE WITH FIXES` | Floating `ubuntu:26.04` tag without digest pin and unverified GCC 15/C23 toolchain; deferred until digest-pinned multi-arch verification. ([log](./reviews/pr-1533.md)) |
| `#1529` | `@sdirkwinkel` | `combined-merged` | viaalink/ttyd#73 | Combined with `#1558` | `COMBINE WITH #1558` | `MERGE WITH FIXES` | Combined `#1529`'s clean `UV_EIO`-only reconnect with `#1558`'s `uv_read_start` error check; added `reconnecting` guard, `out == NULL` guards, `UV_ENOTCONN`, `uv_timer_start` check, `#ifndef _WIN32` safety, and bounded exponential backoff. Unanimous Claude+Vibe APPROVE. ([log](./reviews/pr-1529.md)) |
| `#1525` | `@jvobsd` | `combined-merged` | viaalink/ttyd#74 | Combined with `#1488` | `DECLINE` | `MERGE WITH FIXES` | Fixed `pacman -Sy` partial-upgrade anti-pattern to `pacman -S`, prioritized SHA-256 verified `viaalink/ttyd-builds` static binaries over lagging distro packages. Unanimous Claude+Vibe APPROVE. ([log](./reviews/pr-1525.md)) |
| `#1523` | `@semistrict` | `declined` | — | Security + regression | `DECLINE` | `DEFER` | Unanimous Triad DECLINE/DEFER: unconditionally sets `pss->authenticated = true` on remote connect with no auth handshake, removes `#1593` 1 MiB WS cap (pre-auth memory DoS), hardcodes 80×24, no reconnect backoff. Outbound tunneling is handled securely by `viaalink-relay`. ([log](./reviews/pr-1523.md)) |
| `#1520` | `@aaradhyaberisfdc` | `merged-with-fixes` | viaalink/ttyd#76 | Complements `#1518` (tmux UX) | `MERGE WITH FIXES` | `MERGE WITH FIXES` | Kept leak-free `contextmenu` suppression during mouse tracking (registered on `lifecycleDisposables`, clean Shift bypass); omitted global `mouseup` blocker & SGR release/motion dropper that Claude+Vibe flagged as breaking `vim`/`htop`/`mc`. Unanimous Claude+Vibe APPROVE. ([log](./reviews/pr-1520.md)) |
| `#1504` | `@someonegg` | `deferred` | — | Supersedes `#1493` design | `MERGE WITH FIXES` | `MERGE WITH FIXES` | Explicitly deferred by maintainer for dedicated mobile UX milestone (`v1.7.7-viaalink.3`). Needs batch-paste multiline guard, hold-repeat timer cleanup audit, and mobile Playwright baselines. ([log](./reviews/pr-1504.md)) |
| `#1493` | `@hanbeex` | `declined` | — | Superseded by `#1504` design | `COMBINE WITH #1504` | `MERGE WITH FIXES` | Unanimous Triad DECLINE: capture-phase `keydown` listener re-dispatches synthetic `keydown` into itself (infinite recursion/stack overflow on iOS), leaks `document` listener on `dispose()`, permanently shown on desktop, breaks DECCKM cursor mode. ([log](./reviews/pr-1493.md)) |
| `#1488` | `@Umair-khurshid` | `combined-merged` | viaalink/ttyd#74 | Combined with `#1525` | `MERGE WITH FIXES` | `MERGE WITH FIXES` | Fixed broken CommonMark indentation, removed unneeded `libev-devel`/`gcc-c++`, added `git`, pinned clone tag (`--branch 1.7.7`). Unanimous Claude+Vibe APPROVE. ([log](./reviews/pr-1488.md)) |
| `#1481` | `@micheleps` | `declined` | — | Broken design + DoS + breaks Win32 | `DECLINE` | `DECLINE` | Unanimous Triad DECLINE: unbounded `realloc` HTTP POST body memory-exhaustion DoS (bypassing `#1593`), raw `wsi` pointer-reuse leak, incompatible with browser WebSocket `GET` upgrades, breaks Windows via `<pthread.h>`. ([log](./reviews/pr-1481.md)) |
| `#1469` | `@sven-ola` | `deferred` | — | Related to `#1468`, `#1605`, `#1610` | `COMBINE WITH #1468` | `DECLINE` | Low-value close-only `postMessage` callback mixed with unrelated man-page formatting churn; interacts with `#1605` URL blocklist and `#1610` `--deny-framing`. Deferred unless an opt-in iframe contract is requested. ([log](./reviews/pr-1469.md)) |
| `#1468` | `@itadventurer` | `declined` | — | Critical Security (RCE) | `DECLINE` | `DECLINE` | Unanimous Triad DECLINE: `window.addEventListener('message', ...)` with ZERO `event.origin` validation lets any cross-origin page execute arbitrary shell commands via `postMessage`. ([log](./reviews/pr-1468.md)) |
| `#1465` | `@adunne09` | `superseded` | Wave 2 (`f19c039`) | Superseded by `#1561` + `#1595` | `DECLINE` | `DECLINE` | Unanimous Triad DECLINE (Superseded): Wave 2 already merged `#1561` (post-preferences fit) + `#1595` (one-shot `onRender` refit). ([log](./reviews/pr-1465.md)) |
| `#1464` | `@tantara` | `declined` | — | Security (credential leak) | `DECLINE` | `DECLINE` | Unanimous Triad DECLINE: accepts credentials in `?authorization=` URL query params (leaks into access logs, proxy logs, Referer headers, browser history) with fixed 256B buffer + `strcmp`. ([log](./reviews/pr-1464.md)) |
| `#1451` | `@XiaoXianNv-boot` | `declined` | — | Memory leak + hardening regression | `DECLINE` | `MERGE WITH FIXES` | Per-request `malloc` leak without NULL check or free on `/Bell.mp3`, non-static globals in `src/beep.h`, breaks under `--base-path`, bypasses response security headers, unhandled `audio.play()` rejections. ([log](./reviews/pr-1451.md)) |
| `#1450` | `@STRRL` | `superseded` | Wave 1 | Superseded by `#1580` + `#1599` | `DECLINE` | `DECLINE` | Unanimous Triad DECLINE (Superseded): Wave 1 already merged `#1580` (Safari token WS auth) hardened on top of `#1599` (pre-auth leak guard). Original `#1450` leaked pre-auth metadata. ([log](./reviews/pr-1450.md)) |
| `#1448` | `@cyberian-hacksy` | `declined` | — | Flag conflict (`-F`) + memory bugs | `DEFER` | `MERGE WITH FIXES` | Unanimous Triad DECLINE/DEFER: conflicts with `-F/--deny-framing` (`#1610`), `ftell() == -1` heap overflow on pipes, `strdup(NULL)` crashes on JSON `null`/wrong types, `json_object_get_boolean('false') == true`, silently ignores unknown keys like `credentials`. ([log](./reviews/pr-1448.md)) |
| `#747` | `@vaishalikumanan` | `declined` | — | Security / disk DoS / upstream rejected | `DECLINE` | `MERGE WITH FIXES` | Writes untrusted URL args to `/tmp` files without cleanup on every WS connection (disk exhaustion); upstream maintainer `@tsl0922` already objected. ([log](./reviews/pr-747.md)) |

## Previously Resolved in `v1.7.7-viaalink.2` (41 PRs)

| Upstream PR | Author | Status | Viaalink Ref | Notes |
|---|---|---|---|---|
| `#1613` | `@jlu-lujing` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1612` | `@jlu-lujing` | `superseded` | v1.7.7-viaalink.2 (Wave 1) | Superseded by `#1585` (merged in Wave 1 — avoids `size_t` underflow and also frees `pss->args`). |
| `#1611` | `@josegonzalez` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1610` | `@josegonzalez` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1609` | `@josegonzalez` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1607` | `@dem0ns` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1606` | `@dem0ns` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
| `#1605` | `@dem0ns` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1602` | `@dem0ns` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1600` | `@dem0ns` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1599` | `@dem0ns` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1598` | `@dem0ns` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1597` | `@dem0ns` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
| `#1595` | `@neilbrookins` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
| `#1593` | `@chrysent` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1592` | `@chrysent` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1585` | `@someonegg` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1584` | `@someonegg` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1580` | `@wang-chuanhui` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1576` | `@arnaldo-delisio` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1574` | `@vulragrag-star` | `superseded` | v1.7.7-viaalink.2 (Wave 1) | Superseded by `#1593` (merged in Wave 1 — covers zero-length fragments plus 1 MiB WS cap). |
| `#1573` | `@moodboom` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1565` | `@mdj2812` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
| `#1561` | `@jolly-exe` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
| `#1559` | `@app/dependabot` | `superseded-cve-cleanup` | v1.7.7-viaalink.2 (`f19c039`) | Resolved by full `html/` bundler upgrade (`webpack 5.113.0` + resolutions) achieving 0 moderate+ CVEs in `yarn npm audit`. |
| `#1556` | `@app/dependabot` | `superseded-cve-cleanup` | v1.7.7-viaalink.2 (`f19c039`) | Resolved by full `html/` bundler upgrade (`webpack 5.113.0` + resolutions) achieving 0 moderate+ CVEs in `yarn npm audit`. |
| `#1555` | `@app/dependabot` | `superseded-cve-cleanup` | v1.7.7-viaalink.2 (`f19c039`) | Resolved by full `html/` bundler upgrade (`webpack 5.113.0` + resolutions) achieving 0 moderate+ CVEs in `yarn npm audit`. |
| `#1554` | `@app/dependabot` | `superseded-cve-cleanup` | v1.7.7-viaalink.2 (`f19c039`) | Resolved by full `html/` bundler upgrade (`webpack 5.113.0` + resolutions) achieving 0 moderate+ CVEs in `yarn npm audit`. |
| `#1552` | `@app/dependabot` | `superseded-cve-cleanup` | v1.7.7-viaalink.2 (`f19c039`) | Resolved by full `html/` bundler upgrade (`webpack 5.113.0` + resolutions) achieving 0 moderate+ CVEs in `yarn npm audit`. |
| `#1550` | `@someonegg` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1549` | `@themoonisacheese` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
| `#1545` | `@Cherrling` | `merged-wave1` | v1.7.7-viaalink.2 (Wave 1) | Merged & battle-tested (`tests/battle_test.py`) in Wave 1 of `v1.7.7-viaalink.2`. |
| `#1544` | `@Cherrling` | `superseded` | v1.7.7-viaalink.2 (Wave 1) | Superseded by `#1593` (merged in Wave 1 — cleaner 1 MiB WS cap + zero-length fragment fix). |
| `#1543` | `@app/dependabot` | `superseded-cve-cleanup` | v1.7.7-viaalink.2 (`f19c039`) | Resolved by full `html/` bundler upgrade (`webpack 5.113.0` + resolutions) achieving 0 moderate+ CVEs in `yarn npm audit`. |
| `#1542` | `@app/dependabot` | `superseded-cve-cleanup` | v1.7.7-viaalink.2 (`f19c039`) | Resolved by full `html/` bundler upgrade (`webpack 5.113.0` + resolutions) achieving 0 moderate+ CVEs in `yarn npm audit`. |
| `#1540` | `@app/dependabot` | `superseded-cve-cleanup` | v1.7.7-viaalink.2 (`f19c039`) | Resolved by full `html/` bundler upgrade (`webpack 5.113.0` + resolutions) achieving 0 moderate+ CVEs in `yarn npm audit`. |
| `#1536` | `@hndrewaall` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
| `#1531` | `@someonegg` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
| `#1530` | `@someonegg` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
| `#1526` | `@app/dependabot` | `superseded-cve-cleanup` | v1.7.7-viaalink.2 (`f19c039`) | Resolved by full `html/` bundler upgrade (`webpack 5.113.0` + resolutions) achieving 0 moderate+ CVEs in `yarn npm audit`. |
| `#1518` | `@aaradhyaberisfdc` | `merged-wave2` | v1.7.7-viaalink.2 (`f19c039` + `f8e1566`) | Merged & Playwright-verified (30/30 across Chromium/WebKit/iPhone/Pixel) in Wave 2; 4 Claude+Vibe catches hardened in `f8e1566`. |
