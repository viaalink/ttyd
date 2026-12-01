# Upstream `tsl0922/ttyd` PR Reply Drafts (DO NOT POST WITHOUT APPROVAL)

> **Status:** Draft only — prepared for Kelvin's review after verifying `v1.7.7-viaalink.2` (Wave 1 security & stability release).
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
