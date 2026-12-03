# Upstream `tsl0922/ttyd` PR Reply Drafts (DO NOT POST WITHOUT APPROVAL)

> **Status:** Draft only — prepared for Kelvin's review after verifying `v1.7.7-viaalink.2` (v1.7.7-viaalink.2 security batch security & stability release).
> **Rule:** Never post any comment on `tsl0922/ttyd` without explicit approval.

---

## Security & Auth Bundle (`#1599`, `#1580`, `#1600`, `#1602`, `#1605`, `#1607`, `#1611`)

### Draft reply for `#1599` (`@dem0ns`)
> Thanks for the thorough audit and clean patch on `#1599`! We integrated and tested this in our static musl builds (`viaalink/ttyd-builds`) alongside `#1580` (token-only WS auth for Safari/WebKit) and `#1545`:
> - Verified zero pre-auth bytes (`SET_WINDOW_TITLE` / `SET_PREFERENCES`) leak before `AuthToken` succeeds.
> - Verified Basic-only non-browser clients (case-insensitive `basic `) work without an `AuthToken`, while wrong or malformed `Authorization` headers are rejected immediately at handshake.
> - Verified failed `AuthToken` values are no longer written to logs.
> - One small hardening note we added when combining `#1599` + `#1580`: checking `total <= 0` for absent header vs `total < 7` for malformed header ensures short invalid `Authorization` headers are rejected at handshake instead of falling through to the token path.

### Draft reply for `#1580` (`@wang-chuanhui`)
> Thanks for this fix! We verified Safari/WebKit token-based WebSocket auth with `-c user:pass` when combining `#1580` on top of `#1599`'s pre-auth leak guard (`LWS_CALLBACK_SERVER_WRITEABLE` skipping initial messages until `pss->authenticated` is true). Note that pairing `#1580` with `#1599` is important so unauthenticated connections cannot receive `SET_WINDOW_TITLE`/`SET_PREFERENCES` before sending a valid `AuthToken`, and short malformed `Authorization` headers (`< 7` bytes) are still rejected at handshake.

### Draft reply for `#1607` (`@dem0ns`)
> Thanks for catching the fixed `char args[256]` overflow in Windows `join_args()`! Since we run `ttyd` with `--url-arg` on Windows as well, we included this in our verified `ttyd.win32.exe` static cross-build (`viaalink/ttyd-builds`).

### Draft reply for `#1600` (`@dem0ns`)
> Verified this fix on our static musl `libwebsockets 4.5.7` builds — `--uid` without `--gid` now properly derives the primary GID and fails closed on unknown UIDs instead of silently remaining root. Thank you!

### Draft reply for `#1611` (`@josegonzalez`)
> Integrated and regression-tested in our static builds — confirmed neither the plaintext password nor Base64 credential appears in startup logs while keeping `basic auth: enabled` and `Listening on port:` intact.

### Draft reply for `#1605` (`@dem0ns`)
> Integrated and rebuilt `src/html.h` from source — verified URL query params can no longer force `enableZmodem`/`enableTrzsz`/`enableSixel`, suppress security UI, or inject CSS metacharacters via `fontFamily`, while server-side `-t` options and `--url-arg` continue working as expected.

---

## Protocol, Stability & Concurrency Bundle (`#1593`, `#1585`, `#1612`, `#1573`, `#1598`, `#1576`, `#1545`, `#1550`, `#1610`, `#1609`, `#1592`, `#1613`, `#1584`, `#1602`)

### Draft reply for `#1593` (`@chrysent`)
> We tested `#1593` against our static musl `ttyd` binary:
> - Zero-length first WebSocket fragment no longer crashes `ttyd`, and the continuation frame completes normally.
> - Fragmented floods past 1 MiB cleanly close the socket (`1009`) with server RSS flat and subsequent connections unaffected.
> Thanks for the clean fix!

### Draft reply for `#1585` (`@someonegg`) & `#1612` (`@jlu-lujing`)
> Tested exact WebSocket path matching with `--base-path /asde/terminal` — confirmed prefix/suffix variants (`/`, `/asde/terminal/`, `/asde/terminal/w`, `/asde/terminal/wsx`, `/asde/terminal/ws/`) are all rejected while `/asde/terminal/ws` succeeds. We adopted `#1585`'s `int path_len` approach (avoiding `size_t` underflow on `-1` from `lws_hdr_copy`) plus the `free(pss->args)` leak fix for `--url-arg` connections.

### Draft reply for `#1573` (`@moodboom`) & `#1598` (`@dem0ns`)
> Stress-tested both `#1573` and `#1598` together on static musl `x86_64` builds:
> - 100 sessions across 2 back-to-back waves of 50 concurrent WebSocket terminals (`seq 1 500` + resize + exit): **100/100 passed, 0 stalled terminals**, RSS steady at ~17 MiB.
> - 50,000-line PTY output flood (~1.35 MB) with mid-stream `PAUSE`/`RESUME` toggling: completed without stalls or memory growth and exited with 0 zombie children.
> Huge reliability win for multi-user deployments!

### Draft reply for `#1576` (`@arnaldo-delisio`)
> Confirmed on static musl `x86_64` builds: passing option-like trailing command arguments (e.g. `/bin/sh -i`) no longer segfaults in `calc_command_start()`. Thanks!

### Draft reply for `#1545` (`@Cherrling`), `#1550` (`@someonegg`), `#1610` (`@josegonzalez`), `#1609` (`@josegonzalez`), `#1592` (`@chrysent`), `#1613` (`@jlu-lujing`), `#1584` (`@someonegg`), `#1602` (`@dem0ns`)
> Tested and verified in our automated regression suite (`tests/battle_test.py`) on static musl builds (`viaalink/ttyd-builds`):
> - `#1545`: Malformed JSON in `JSON_DATA` and `RESIZE_TERMINAL` handled safely without crashing.
> - `#1550`: Plaintext WS upgrades on `--ssl` port are rejected while `wss://` succeeds.
> - `#1610`: Opt-in `-F`/`--deny-framing` sends `X-Frame-Options: DENY` and `Content-Security-Policy: frame-ancestors 'none'` on 200/401 responses without affecting default behavior.
> - `#1609` + `#1592`: Verified IPv4 and bracketed IPv6 (`[::1]`) origin checks and integrated the HTTP/2 `:authority` fallback cleanly alongside `#1609`.
> - `#1613`: `HEAD /` and `HEAD /token` return accurate `Content-Length` with 0-byte bodies.
> - `#1602`: 20 simultaneous stalled/partial HTTP header sockets no longer stall normal requests (`< 0.1s` response time).

---

## v1.7.7-viaalink.2 frontend batch — Frontend, Mobile & Clipboard Bundle (`#1597`, `#1531`, `#1595`, `#1561`, `#1530`, `#1606`, `#1518`, `#1549`, `#1565`, `#1536`)

### Draft reply for `#1597` (`@dem0ns`) & `#1531` (`@someonegg`)
> Integrated and browser-tested both `#1597` and `#1531` together in our static builds (`viaalink/ttyd-builds`):
> - Verified `viewport-fit=cover`, safe-area inset padding, `16px` helper textarea font size (prevents iOS focus zoom), `visualViewport` resize/scroll sync, and theme background syncing.
> - Three small integration notes from combining them: (1) `#1531` accidentally dropped the `<meta name="viewport">` tag in `template.html`, so we kept `#1597`'s `viewport-fit=cover` tag; (2) switching `.terminal` to `box-sizing: border-box; height: 100%;` prevents vertical overflow when safe-area insets are non-zero while remaining exact for `@xterm/addon-fit`'s `proposeDimensions()`; (3) guarding `syncViewport()` with `Math.abs(viewport.scale - 1) > 0.01` ensures mobile pinch-zoom doesn't shrink/reflow the terminal.

### Draft reply for `#1595` (`@neilbrookins`), `#1561` (`@jolly-exe`) & `#1530` (`@someonegg`)
> Combined and verified all three in Chromium/WebKit:
> - `#1530`: `Number.parseFloat` fixes fractional URL params like `?lineHeight=1.2`.
> - `#1561`: single `fitAddon.fit()` after `applyPreferences()` + Preact `ref` void return fix.
> - `#1595`: one-shot `terminal.onRender` refit inside `setRendererType()` covers async WebGL/Canvas cell-measurement differences cleanly on first load.

### Draft reply for `#1606` (`@dem0ns`)
> Integrated alongside `#1605` and verified in Playwright: the ZMODEM send modal now dismisses cleanly on `Escape`, backdrop click, or `×` (restoring terminal input, using `session.abort()` when available), and remote download offers prompt via `window.confirm` with 256/512 MiB caps. Two hardening tweaks we added: (1) only counting bytes after `window.confirm` accepts so declined offers don't consume the quota, and (2) enforcing the cap against actual streamed bytes (`offer.get_offset()` + received payload lengths) so omitted or spoofed `details.size` headers cannot bypass the memory cap.

### Draft reply for `#1518` (`@aaradhyaberisfdc`), `#1549` (`@themoonisacheese`) & `#1565` (`@mdj2812`)
> Synthesized all three into a single clipboard helper in `viaalink/ttyd`:
> - Uses `#1518`'s `TtydClipboardProvider` so all OSC 52 write selection types (including `tmux`'s `'p'`) work with `@xterm/addon-clipboard`'s proper UTF-8 Base64 decoding (avoiding raw `atob()` UTF-8 corruption in `#1565`). We intentionally keep `readText()` write-only (`return ''`) so remote `OSC 52 ; c ; ?` queries cannot silently exfiltrate the local clipboard.
> - Tries `navigator.clipboard.writeText()` first (replacing bare `document.execCommand('copy')` from `#1549` commit `87a506e`) and falls back to an offscreen `<textarea>` + `execCommand('copy')` for insecure HTTP LAN origins or async OSC 52 frames without user activation, restoring `document.activeElement` in `finally` so focus stays on the terminal.

### Draft reply for `#1536` (`@hndrewaall`)
> Integrated exponential backoff (1s–30s) + `visibilitychange` reconnect and verified it against live disconnect/restart flows in Playwright. Two fixes we added during review:
> 1. Preserved `event.code !== 1000` (and skipped `1008`/`1009`) so typing `exit` or hitting an auth/size policy close shows `Press ⏎ to Reconnect` instead of infinitely respawning shells.
> 2. Moved the `visibilitychange` listener out of per-socket `this.disposables` into a component lifecycle list (`destroy()` on unmount) so `onSocketClose() -> this.dispose()` doesn't remove the wake handler before the user returns to the tab.

---

## v1.7.7-viaalink.3 — Triad-Reviewed Individual PR Merges (`viaalink/ttyd#70`–`#76`)

> Full 66/66 upstream PR audit + verbatim Antigravity / Claude Code / Mistral Vibe review logs are archived in [`docs/UPSTREAM_PR_LEDGER.md`](./UPSTREAM_PR_LEDGER.md) and [`docs/reviews/`](./reviews/).

### Draft consolidated note for v1.7.7-viaalink.3 merged PRs (`#1615`, `#1589`, `#1560`, `#1529`+`#1558`, `#1525`+`#1488`, `#1553`, `#1520`)
> In addition to Waves 1 & 2, we individually reviewed and PR-merged 9 more upstream PRs (with multi-model review + hardening fixes) into `viaalink/ttyd`:
> - `#1615` (`@AlekZo`) — `LWS_SERVER_OPTION_NO_LWS_SYSTEM_STATES` (`viaalink/ttyd#70`)
> - `#1589` (`@daeho-ro`) — direct `uv_run(server->loop, UV_RUN_DEFAULT)` for libwebsockets 5.1+ compatibility while preserving 4.x (`viaalink/ttyd#71`)
> - `#1560` (`@ViktorBarzin`) — `ws_xpixel`/`ws_ypixel` forwarding, hardened with strict `json_type_int` + `[0, UINT16_MAX]` validation, stale-pixel reset on resize, libFuzzer coverage, and `test_18` (`viaalink/ttyd#72`)
> - `#1529` (`@sdirkwinkel`) + `#1558` (`@xiaocheng2014`) — combined `login(1) vhangup()` transient `UV_EIO` recovery, hardened with `reconnecting`/`out == NULL` guards, `UV_ENOTCONN`, `uv_timer_start` check, `#ifndef _WIN32` safety, and bounded exponential backoff (`viaalink/ttyd#73`)
> - `#1525` (`@jvobsd`) + `#1488` (`@Umair-khurshid`) — combined Linux/BSD distro & Fedora build docs with `pacman -S` and CommonMark fixes (`viaalink/ttyd#74`)
> - `#1553` (`@ofcRS`) — native macOS build script, guide, and manual workflow hardened with SHA-256 tarball pins, `macos-15-intel`, strict `otool -L` non-system dylib gate, and post-strip ad-hoc `codesign` (`viaalink/ttyd#75`)
> - `#1520` (`@aaradhyaberisfdc`) — leak-free `contextmenu` suppression during mouse tracking (with Shift bypass, omitting the global SGR mouse-release dropper to preserve `vim`/`htop`/`mc` right-click & hover behavior) (`viaalink/ttyd#76`)

---

## Upstream Contribution Draft (DO NOT OPEN WITHOUT APPROVAL)

### Draft PR to `tsl0922/ttyd`: `test: add black-box battle-test suite, Playwright visual suite, and CI job`

**Title:** `test: add stdlib Python protocol/load suite, standalone Playwright visual suite, and CI job`

**Body:**
> Hi `@tsl0922`! While maintaining static builds of `ttyd` at Viaalink, we built a dependency-light test suite that helped us verify security fixes, concurrency stability, and frontend regressions across browsers and mobile viewports. We'd love to contribute it upstream so every PR gets automated protocol + browser regression coverage:
>
> ### What's included
> 1. **`tests/battle_test.py`** (stdlib Python 3 only — zero external dependencies):
>    - Protocol & security checks: Basic/token WS auth, exact WS path matching, zero-length/oversized frames, malformed JSON resize/init, `HEAD` requests, `--check-origin` (IPv4 + IPv6), `--ssl` plaintext rejection, `--deny-framing`, URL option blocklist, slow HTTP header pool exhaustion, and unknown `--uid` fail-closed.
>    - Load & stability: 2×50 concurrent WebSocket terminal sessions + 50,000-line PTY output flood with `PAUSE`/`RESUME` backpressure, RSS ceiling check, clean `SIGTERM` shutdown, and 0 zombie children.
>    - Exercises ~75.6% of C lines and ~93.2% of C functions under `gcov`/`lcov`, and passes cleanly under ASan + UBSan.
> 2. **`tests/visual/`** (standalone `@playwright/test` only — no custom framework):
>    - Deterministic terminal fixture (ANSI colors, box drawing, CJK + emoji alignment) tested across Chromium, WebKit, iPhone 14, and Pixel 7 inside `mcr.microsoft.com/playwright:v1.64.1-noble`.
>    - Covers first-load fit, mobile safe-area & input zoom, `dom`/`canvas`/`webgl` renderer pixel baselines, OSC 52 clipboard (`c` and `p`), Basic Auth shell spawn, URL option blocklist, disconnect/reconnect overlays, and `--deny-framing` iframe blocking.
> 3. **CI job** running native `-Wall -Wextra -Werror`, `clang-format --dry-run`, `battle_test.py`, `html.h` freshness check, and `tests/visual/`.
>
> Happy to trim or split this into smaller PRs (e.g., `battle_test.py` first, `tests/visual/` second) if you prefer!
