# Viaalink `ttyd` RED → GREEN Differential Proof

> **How to read this report:** **RED** means a regression test fails on the stock `tsl0922/ttyd` `1.7.7` baseline (`v1.7.7-viaalink.1`, built directly from unmodified `upstream/main` `2922cb8` with only the build workflow added at `c12007e`); **GREEN** means the exact same test passes on our hardened `viaalink` build (`v1.7.7-viaalink.3`).

Generated: **2026-12-02 22:50 UTC** via `tests/red_green_diff.py` (running the identical 18-test `tests/battle_test.py` suite against both static musl `x86_64` binaries).

| Binary | Version (`--version`) | SHA-256 | Suite Result |
|---|---|---|---|
| **Baseline** (`v1.7.7-viaalink.1`, stock `upstream/main` `2922cb8` + CI workflow `c12007e`) | `ttyd version 1.7.7-c12007e` | `33f9c6ecdcfe4cf6caca2fb209092f906b3786072c8cc5fe922254f4b02c1f50` | `4/18` passed |
| **Candidate** (`viaalink` branch, `v1.7.7-viaalink.3`) | `ttyd version 1.7.7-viaalink.3` | `f0a747725e1542a29fd51e9444698a8c16d5cc8eba46e63d6db9b57b0bf90fc7` | `18/18` passed |

- **Proven RED → GREEN:** `14` tests failed on stock `1.7.7` baseline and passed on candidate.
- **Candidate failures:** `0`.
- **Unproven RED expectations:** `0`.

## Per-Test RED → GREEN Results (`tests/battle_test.py`)

| Test | Upstream PR(s) | Baseline (`1.7.7`) | Candidate | Verdict | Baseline Failure Evidence |
|---|---|---|---|---|---|
| `test_01_credential_not_logged` | `#1611` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `base64 credential leaked in logs:` |
| `test_02_ws_auth_preauth_leak_and_token_flow` | `#1599, #1580` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `Safari token-auth WS upgrade rejected:` |
| `test_03_exact_ws_path_and_url_arg_cleanup` | `#1585 (#1612)` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `illegal ws path accepted: / -> HTTP/1.1 101 Switching Protocols` |
| `test_04_ws_zero_len_fragment_and_size_cap` | `#1593 (#1544, #1574)` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `connection broken after zero-length fragment: b''` |
| `test_05_malformed_json_resize_and_init` | `#1545` | GREEN (PASS) | GREEN (PASS) | **GUARDED (GREEN; sanitizer/older json-c fix)** | — |
| `test_06_deny_framing_opt_in` | `#1610` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `{'server': 'ttyd/1.7.7-c12007e (libwebsockets/4.5.7-unknown)', 'www-authenticate': 'Basic realm="ttyd"', 'cont` |
| `test_07_head_requests_omit_body` | `#1613` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `HEAD / returned 4096 body bytes!` |
| `test_08_origin_check_ipv4_and_ipv6` | `#1609, #1592` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `IPv6 bracketed same-origin rejected (#1609):` |
| `test_09_ssl_rejects_plaintext_upgrade` | `#1550` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `plaintext WS upgrade accepted on SSL port! HTTP/1.1 101 Switching Protocols` |
| `test_10_html_blocks_url_security_options` | `#1605` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `#1605 URL blocklist missing from served HTML` |
| `test_11_option_like_command_args_no_segfault` | `#1576` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `ttyd crashed with signal on option-like arg (rc=-11): b''` |
| `test_12_slow_http_headers_do_not_stall_pool` | `#1602` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | — |
| `test_13_viaalink_cli_exact_invocation` | `CLI compat` | GREEN (PASS) | GREEN (PASS) | **NO REGRESSION (GREEN -> GREEN)** | — |
| `test_14_50_concurrent_sessions_stress` | `#1573, #1585, #1602` | GREEN (PASS) | GREEN (PASS) | **NO REGRESSION (GREEN -> GREEN)** | — |
| `test_15_high_output_stream_backpressure_and_clean_exit` | `#1598, #1573` | GREEN (PASS) | GREEN (PASS) | **NO REGRESSION (GREEN -> GREEN)** | — |
| `test_16_unknown_uid_fails_closed` | `#1600` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `Command '[<baseline-ttyd>, '-p', '<port>', '-i', '127.0.0.1', '--uid', '999999', '/bin/sh']' timed out (remained running as root)` |
| `test_17_wave2_frontend_bundle_features` *(frontend bundle check)* | `#1597, #1531, #1606, #1518/#1549/#1565, #1536` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `#1597 viewport-fit=cover missing from served HTML` |
| `test_18_pixel_window_size_validation` | `#1560` | RED (FAIL) | GREEN (PASS) | **PROVEN (RED -> GREEN)** | `initial pixel size not forwarded (TIOCGWINSZ returned 0x0)` |

## PRs Verified Outside Linux `x86_64` Black-Box `battle_test.py` (Honest Scope Disclosure)

| Upstream PR(s) | Area | Verification Method |
|---|---|---|
| `#1607` | Windows `--url-arg` dynamic `join_args()` sizing | Windows PE32+ only — cross-compiled cleanly with MinGW-w64 + Wine smoke test + code audit (not black-box Linux x86_64) |
| `#1584` | mTLS `preverify_ok` OpenSSL verification | Requires OpenSSL client-cert CA harness (`openssl s_client`) — verified by code audit & mTLS spec |
| `#1589, #1615` | `uv_run` direct loop (lws 5.1) & skip lws system states | Requires libwebsockets 5.1 build matrix for RED on `#1589`; verified compiling & running on lws 4.5.7 |
| `#1529, #1558` | Transient `UV_EIO` recovery after `login(1)` `vhangup()` | Requires root `login(1)` / `vhangup()` PTY revoke — verified via ASan/UBSan + three-model code review |
| `#1520, #1597, #1531, #1595/#1561/#1530, #1518/#1549/#1565, #1536` | Browser / mobile / visual / clipboard UX | Verified in Chromium, WebKit, iPhone & Pixel emulation via Playwright visual suite (`tests/visual/`) |
| `#1553` | Native macOS build script & workflow | macOS build script, guide & manual workflow (`docs/macos-build.md`, `.github/workflows/viaalink-macos.yml`) — N/A on Linux x86_64 |
| `#1525, #1488` | Distro & Fedora build documentation | Documentation-only — N/A runtime RED |
| `Webpack 5.113.0` | Frontend devDependency CVE remediation | Verified via `yarn npm audit --recursive --severity moderate` (0 advisories vs unpatched lockfile) |
