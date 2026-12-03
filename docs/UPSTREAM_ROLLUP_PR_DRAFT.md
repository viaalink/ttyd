# Upstream Rollup PR Draft — `tsl0922/ttyd` (DO NOT OPEN WITHOUT APPROVAL)

> **Status:** Draft ready for Kelvin's review before opening on `tsl0922/ttyd` and flipping `viaalink/ttyd` public in one coordinated launch.
> **Rule:** Never open or post this PR on `tsl0922/ttyd` without explicit approval.

---

## Proposed PR Title

`security, stability, tests: layered verification suite + 38 audited community PRs (RED -> GREEN proven against 1.7.7)`

## Proposed PR Body

Hi `@tsl0922`!

We ship `ttyd` inside [Viaalink CLI](https://viaalink.com/cli) on Linux (`x86_64`, `aarch64`) and Windows, and rely on it heavily every day. Because `tsl0922/ttyd` had 66 open community pull requests spanning critical security fixes, PTY concurrency bugs, mobile browser glitches, and build improvements, we wanted to help move them forward without introducing regressions or dropping review rigor.

Rather than cherry-picking patches blind, we built a **6-layer automated safety net first**, then audited all **66 open PRs** one by one, hardened subtle bugs discovered during review, and proved our fixes **RED -> GREEN** against stock `1.7.7`.

Full technical write-up of the methodology and findings:
- **Engineering blog post:** [Hardening `ttyd`: How a 6-Layer Test Net Let Us Audit All 66 Open PRs](https://viaalink.com/blog/hardening-ttyd-layered-testing-66-prs)
- **Maintained fork & full 66/66 PR audit ledger:** [`viaalink/ttyd`](https://github.com/viaalink/ttyd/blob/viaalink/docs/UPSTREAM_PR_LEDGER.md)
- **Verified static binaries + SHA-256 + CycloneDX SBOM:** [`viaalink/ttyd-builds`](https://github.com/viaalink/ttyd-builds/releases/tag/v1.7.7-viaalink.3)
- **Open-source terminal testing & client packages we built along the way:** [`@viaalink/ttyd-client`](https://www.npmjs.com/package/@viaalink/ttyd-client) and [`@viaalink/playwright-terminal-kit`](https://www.npmjs.com/package/@viaalink/playwright-terminal-kit)

---

### 1. Why We Built the Test Layers First

Before merging a single community patch, we put six independent verification layers in place so every subsequent PR could be evaluated objectively:

1. **Strict compilation & static analysis:** Fixed 12 `-Wall -Wextra` warnings (including 3 real C bugs in `server.c`, `protocol.c`, and `pty.c`), enabled optional `-DTTYD_WERROR=ON`, `clang-format --dry-run`, `cppcheck --error-exitcode=1`, `CodeQL` (C + JS/TS), and `gcov`/`lcov` coverage (**75.6% lines, 93.2% functions**).
2. **Zero-dependency black-box suite (`tests/battle_test.py`):** 18 stdlib Python 3 tests covering auth/pre-auth leaks, exact WebSocket path matching, 0-length & oversized frames, malformed JSON, `HEAD` bodies, IPv4/IPv6 origin checks, `--ssl` plaintext rejection, `--deny-framing`, URL option blocklist, unknown `--uid` fail-closed, `TIOCGWINSZ` pixel forwarding, 2×50 concurrent sessions, and a 50,000-line PTY output flood with `PAUSE`/`RESUME` backpressure.
3. **Differential `RED -> GREEN` proof (`tests/red_green_diff.py`):** Runs the exact same 18-test suite against both unmodified `1.7.7` (`4/18` pass) and our patched build (`18/18` pass) — **14 tests proven RED -> GREEN**, 0 regressions. Full evidence table: [`docs/RED_GREEN_PROOF.md`](https://github.com/viaalink/ttyd/blob/viaalink/docs/RED_GREEN_PROOF.md).
4. **Browser & visual regression suite (`tests/visual/`):** Standalone `@playwright/test` suite running in `mcr.microsoft.com/playwright:v1.64.1-noble` across Chromium, WebKit, iPhone 14, and Pixel 7 (30/30 checks covering first-load fit, mobile safe-area & iOS focus zoom, `dom`/`canvas`/`webgl` pixel baselines, OSC 52 UTF-8 clipboard, Basic Auth, URL blocklist, backoff reconnect, and `--deny-framing`).
5. **Memory sanitizers & fuzzing:** Full 18-test suite passes under **ASan + UBSan** (`-DTTYD_SANITIZE=ON`), plus two `libFuzzer` harnesses (`fuzz_protocol_ws` and `fuzz_origin_check`) achieving 0 crashes across millions of executions.
6. **Multi-target runtime verification & fast cross-builds:** `aarch64` runs the full 18-test suite under `qemu-user-static`, `win32.exe` runs a Wine version/HTTP/security smoke test, all dependency tarballs in `scripts/cross-build.sh` verify pinned SHA-256 digests, and switching OpenSSL to `no-shared no-tests no-apps no-docs` + `build_libs`/`install_dev` cut cold `win32` builds from **22m17s to ~63s**.

---

### 2. Multi-Model Review & What It Caught in Original PRs

With the safety net running on every commit, we audited all **66 open PRs** using three independent AI reviewers alongside maintainer review (full verbatim logs archived in [`docs/reviews/`](https://github.com/viaalink/ttyd/tree/viaalink/docs/reviews)).

Summary of all 66 PRs:
- **38 merged** (all original PR authors credited)
- **14 superseded** (5 duplicate PRs + 9 Dependabot `/html` PRs resolved via `webpack 5.113.0` with **0 moderate+ advisories**)
- **8 declined** with documented security/memory reasons (e.g., `#1468` unvalidated cross-origin `postMessage` RCE, `#1464` Basic Auth credentials in URL query params, `#1481` unbounded HTTP POST `realloc` DoS, `#1493` infinite `keydown` recursion on iOS, `#1448` `ftell() == -1` heap overflow & flag conflict)
- **6 deferred / out-of-scope** for dedicated future milestones (`#1504` mobile virtual keyboard, `#1587` `xterm 6.0.0`, `#1591` `libwebsockets 5.x` mega-bump, `#1533` unpinned Ubuntu 26.04, `#1469`, `#1562`)

Real bugs caught and hardened beyond the original upstream PRs:
- **OSC 52 clipboard (`#1518`+`#1549`+`#1565`):** Kept `TtydClipboardProvider.readText()` write-only (`return ''`) to prevent remote `OSC 52 ; c ; ?` clipboard exfiltration, and restored `document.activeElement` in `finally` on plain-HTTP fallback copy.
- **ZMODEM memory caps (`#1606`):** Enforced the 256/512 MiB cap on actual streamed bytes (`offer.get_offset()` + payload sum + `session.abort()`) so omitted/spoofed `details.size` headers cannot bypass memory limits.
- **Mobile viewport (`#1597`+`#1531`):** Preserved `viewport-fit=cover`, fixed `.terminal` `box-sizing: border-box`, and ignored pinch-zoom (`Math.abs(viewport.scale - 1) > 0.01`).
- **Auto-reconnect (`#1536`):** Preserved `event.code !== 1000` (plus `1008`/`1009`) so clean shell exits do not respawn infinitely, and kept the `visibilitychange` wake listener alive across socket closes.
- **Pixel window size (`#1560`):** Validated `json_type_int` and `[0, UINT16_MAX]` bounds (preventing `-1 -> 65535` wrap) and cleared stale pixel dimensions on resize.
- **`login(1) vhangup()` EIO recovery (`#1529`+`#1558`):** Combined `#1529`'s clean `UV_EIO`-only reconnect with `#1558`'s `uv_read_start()` error handling; dropped `#1558`'s debug tag & 50ms blind startup timer; added `reconnecting` & `out == NULL` guards, `UV_ENOTCONN`, `uv_timer_start` error check, `#ifndef _WIN32`, and bounded exponential backoff.
- **Context menu suppression (`#1520`):** Kept leak-free `contextmenu` suppression during mouse tracking (`lifecycleDisposables` + Shift bypass) while omitting the global SGR release/motion dropper that broke `vim`/`htop`/`mc`.
- **Native macOS build (`#1553`):** Pinned SHA-256 tarball checksums, replaced retired `macos-13` with `macos-15-intel`, enforced strict `otool -L` non-system dylib verification, and added post-strip ad-hoc `codesign --force --sign -`.

---

### 3. Included Community PRs & Attribution

Full MIT credit to Shuanglei Tao (`@tsl0922`) and every original contributor:
- **Security & Auth:** `#1599` (`@dem0ns`), `#1580` (`@wang-chuanhui`), `#1607` (`@dem0ns`), `#1600` (`@dem0ns`), `#1611` (`@josegonzalez`), `#1605` (`@dem0ns`), `#1593` (`@chrysent`; supersedes `#1544`/`#1574`), `#1550` (`@someonegg`), `#1545` (`@Cherrling`), `#1585` (`@someonegg`; supersedes `#1612`), `#1610` (`@josegonzalez`), `#1609` (`@josegonzalez`), `#1592` (`@chrysent`), `#1613` (`@jlu-lujing`), `#1584` (`@someonegg`), `#1602` (`@dem0ns`).
- **PTY, Stability & Protocol:** `#1598` (`@dem0ns`), `#1573` (`@moodboom`), `#1576` (`@arnaldo-delisio`), `#1615` (`@AlekZo`), `#1589` (`@daeho-ro`), `#1560` (`@ViktorBarzin`), `#1529` (`@sdirkwinkel`) + `#1558` (`@xiaocheng2014`).
- **Frontend, Mobile & Clipboard:** `#1597` (`@dem0ns`), `#1531` (`@someonegg`), `#1595` (`@neilbrookins`), `#1561` (`@jolly-exe`), `#1530` (`@someonegg`), `#1606` (`@dem0ns`), `#1518` (`@aaradhyaberisfdc`), `#1549` (`@themoonisacheese`, clipboard commit), `#1565` (`@mdj2812`), `#1536` (`@hndrewaall`), `#1520` (`@aaradhyaberisfdc`), plus `html/` `webpack 5.113.0` CVE remediation.
- **Build & Docs:** `#1553` (`@ofcRS`), `#1525` (`@jvobsd`), `#1488` (`@Umair-khurshid`), plus `scripts/cross-build.sh` SHA-256 verification and OpenSSL build speedup.

---

### 4. Happy to Split for Easier Review

If you prefer reviewing this in smaller slices instead of one rollup PR, we can immediately split it into four clean, self-contained PRs in order:
1. **PR 1 — Test & CI Foundation:** `tests/battle_test.py`, `tests/red_green_diff.py`, `tests/visual/`, `tests/fuzz/`, `-DTTYD_WERROR`/`-DTTYD_SANITIZE`/`-DTTYD_COVERAGE`, and warning/format fixes.
2. **PR 2 — Security & Stability Bundle:** The 19 C security/auth/PTY fixes + `RED -> GREEN` proof.
3. **PR 3 — Frontend, Mobile & Clipboard Bundle:** The 11 hardened `html/` PRs + 0-CVE bundler cleanup + Playwright baselines.
4. **PR 4 — Protocol, macOS & Cross-Build Engineering:** `#1615`, `#1589`, `#1560`, `#1529`+`#1558`, `#1553`, `#1525`+`#1488`, and the 22m -> 63s `cross-build.sh` optimization.

Let us know which format works best for you — we're glad to help maintain or rebase anything needed!
