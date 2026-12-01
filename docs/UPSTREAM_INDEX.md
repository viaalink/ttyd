# Upstream `tsl0922/ttyd` Open PRs & Issues Index

Snapshot generated: **2026-12-01** · **65 open PRs** · **83 open issues**.
All upstream PRs are mirrored as branches `upstream-pr/<nr>` and PRs targeting `viaalink` in this private repository for security audit, testing, and selective inclusion in `viaalink/ttyd-builds`.

## Open PRs (Newest First)

| Upstream PR | Updated | Author | Category | Linked Open Issues | Title |
|---|---|---|---|---|---|
| [`#1613`](https://github.com/tsl0922/ttyd/pull/1613) | 2026-12-01 | `@jlu-lujing` | bug | `#1447` | fix: omit HTTP response body for HEAD requests |
| [`#1612`](https://github.com/tsl0922/ttyd/pull/1612) | 2026-12-01 | `@jlu-lujing` | bug | `#1608` | fix: require exact WebSocket path match |
| [`#1611`](https://github.com/tsl0922/ttyd/pull/1611) | 2026-11-27 | `@josegonzalez` | security | `#1566` | server: stop logging the credential at startup |
| [`#1610`](https://github.com/tsl0922/ttyd/pull/1610) | 2026-11-27 | `@josegonzalez` | security | — | http: add --deny-framing to refuse rendering in a frame |
| [`#1609`](https://github.com/tsl0922/ttyd/pull/1609) | 2026-11-27 | `@josegonzalez` | security | `#1566` | protocol: accept bracketed IPv6 hosts in the origin check |
| [`#1607`](https://github.com/tsl0922/ttyd/pull/1607) | 2026-11-24 | `@dem0ns` | security, bug, windows | — | pty: size the Windows command line from the arguments (remote overflow with --url-arg) |
| [`#1606`](https://github.com/tsl0922/ttyd/pull/1606) | 2026-11-24 | `@dem0ns` | security | — | html: make ZMODEM transfers explicit and the send dialog cancellable |
| [`#1605`](https://github.com/tsl0922/ttyd/pull/1605) | 2026-11-24 | `@dem0ns` | security, bug | — | html: do not let a URL enable file transfer or suppress the security UI |
| [`#1602`](https://github.com/tsl0922/ttyd/pull/1602) | 2026-11-24 | `@dem0ns` | security | — | server: raise the HTTP header pool and shorten the header idle timeout |
| [`#1600`](https://github.com/tsl0922/ttyd/pull/1600) | 2026-11-24 | `@dem0ns` | security, bug | — | server: --uid silently keeps running as root; derive the primary gid |
| [`#1599`](https://github.com/tsl0922/ttyd/pull/1599) | 2026-11-24 | `@dem0ns` | security, bug | `#1437` | server: fix WebSocket authentication state and pre-auth leak |
| [`#1598`](https://github.com/tsl0922/ttyd/pull/1598) | 2026-11-24 | `@dem0ns` | security, bug | — | server: do not resume the PTY read while a chunk is pending |
| [`#1597`](https://github.com/tsl0922/ttyd/pull/1597) | 2026-11-24 | `@dem0ns` | bug, mobile/ux | — | html: respect safe-area insets and avoid iOS input zoom |
| [`#1595`](https://github.com/tsl0922/ttyd/pull/1595) | 2026-11-14 | `@neilbrookins` | bug | `#1534` | html: fit again after the renderer changes |
| [`#1593`](https://github.com/tsl0922/ttyd/pull/1593) | 2026-11-10 | `@chrysent` | security, bug | `#1546` | bound websocket message size and ignore zero-length first fragments |
| [`#1592`](https://github.com/tsl0922/ttyd/pull/1592) | 2026-11-10 | `@chrysent` | security, bug | `#1566` | fall back to the h2 :authority pseudo-header in the origin check |
| [`#1591`](https://github.com/tsl0922/ttyd/pull/1591) | 2026-11-10 | `@chrysent` | security, bug, windows | `#1563` | update all dependencies to latest stable; add libwebsockets 5.x support |
| [`#1589`](https://github.com/tsl0922/ttyd/pull/1589) | 2026-11-23 | `@daeho-ro` | bug | — | run the uv loop directly for libwebsockets 5.1 |
| [`#1587`](https://github.com/tsl0922/ttyd/pull/1587) | 2026-10-29 | `@0wwafa` | feature/other | — | Update xterm to version 6.0.0 |
| [`#1585`](https://github.com/tsl0922/ttyd/pull/1585) | 2026-10-26 | `@someonegg` | bug | — | fix: match WebSocket paths exactly and free URL argument arrays |
| [`#1584`](https://github.com/tsl0922/ttyd/pull/1584) | 2026-10-26 | `@someonegg` | bug | `#1583` | fix: use preverify_ok for mTLS certificate verification |
| [`#1580`](https://github.com/tsl0922/ttyd/pull/1580) | 2026-10-12 | `@wang-chuanhui` | security, bug | — | Fix Basic Auth validation for token-based authentication |
| [`#1576`](https://github.com/tsl0922/ttyd/pull/1576) | 2026-09-28 | `@arnaldo-delisio` | bug | `#1575` | server: keep argv copy NULL-terminated in calc_command_start |
| [`#1574`](https://github.com/tsl0922/ttyd/pull/1574) | 2026-09-16 | `@vulragrag-star` | security, bug | `#1546` | fix: ignore empty WebSocket messages in receive handler |
| [`#1573`](https://github.com/tsl0922/ttyd/pull/1573) | 2026-09-28 | `@moodboom` | security, bug | — | pty: keep reading after a zero-byte read (EAGAIN) instead of stalling the terminal forever |
| [`#1565`](https://github.com/tsl0922/ttyd/pull/1565) | 2026-08-07 | `@mdj2812` | bug, mobile/ux | — | fix: OSC 52 clipboard with execCommand fallback for user gesture requ… |
| [`#1562`](https://github.com/tsl0922/ttyd/pull/1562) | 2026-07-29 | `@kobihikri` | bug | — | ci: attach provenance and SBOM attestations to the published image |
| [`#1561`](https://github.com/tsl0922/ttyd/pull/1561) | 2026-10-17 | `@jolly-exe` | security, bug, mobile/ux | — | fix: terminal sized incorrectly on first load until window resize |
| [`#1560`](https://github.com/tsl0922/ttyd/pull/1560) | 2026-07-08 | `@ViktorBarzin` | bug, windows, mobile/ux | — | pty: forward client pixel size (ws_xpixel/ws_ypixel) from window size messages |
| [`#1559`](https://github.com/tsl0922/ttyd/pull/1559) | 2026-06-30 | `@dependabot[bot]` | security, bug | — | build(deps): bump js-yaml from 3.14.1 to 3.15.0 in /html |
| [`#1558`](https://github.com/tsl0922/ttyd/pull/1558) | 2026-06-25 | `@xiaocheng2014` | bug | — | Codex/ttyd login blackscreen fix |
| [`#1556`](https://github.com/tsl0922/ttyd/pull/1556) | 2026-06-22 | `@dependabot[bot]` | security, bug | — | build(deps-dev): bump webpack-dev-server from 5.0.2 to 5.2.5 in /html |
| [`#1555`](https://github.com/tsl0922/ttyd/pull/1555) | 2026-06-21 | `@dependabot[bot]` | security, bug | — | build(deps): bump tar from 6.1.12 to 6.2.1 in /html |
| [`#1554`](https://github.com/tsl0922/ttyd/pull/1554) | 2026-06-20 | `@dependabot[bot]` | security, bug | — | build(deps): bump form-data from 2.5.1 to 2.5.6 in /html |
| [`#1553`](https://github.com/tsl0922/ttyd/pull/1553) | 2026-06-20 | `@ofcRS` | security, bug, windows, mobile/ux | — | Add native macOS CI build + from-source build guide |
| [`#1552`](https://github.com/tsl0922/ttyd/pull/1552) | 2026-06-20 | `@dependabot[bot]` | security, bug | `#1091` | build(deps): bump http-proxy-middleware from 2.0.6 to 2.0.10 in /html |
| [`#1550`](https://github.com/tsl0922/ttyd/pull/1550) | 2026-06-20 | `@someonegg` | security, bug | — | fix(security): reject plaintext upgrades when SSL is enabled |
| [`#1549`](https://github.com/tsl0922/ttyd/pull/1549) | 2026-06-20 | `@themoonisacheese` | bug, mobile/ux | — | fix cliboard using a deprecated API |
| [`#1545`](https://github.com/tsl0922/ttyd/pull/1545) | 2026-06-09 | `@Cherrling` | security, bug | — | fix: guard NULL dereference in parse_window_size on invalid JSON |
| [`#1544`](https://github.com/tsl0922/ttyd/pull/1544) | 2026-06-09 | `@Cherrling` | security, bug | — | fix: limit WebSocket message size to prevent unbounded memory growth |
| [`#1543`](https://github.com/tsl0922/ttyd/pull/1543) | 2026-06-09 | `@dependabot[bot]` | security, bug, windows | — | build(deps): bump shell-quote from 1.8.1 to 1.8.4 in /html |
| [`#1542`](https://github.com/tsl0922/ttyd/pull/1542) | 2026-06-03 | `@dependabot[bot]` | security, bug, windows | — | build(deps): bump launch-editor from 2.6.1 to 2.14.1 in /html |
| [`#1540`](https://github.com/tsl0922/ttyd/pull/1540) | 2026-05-22 | `@dependabot[bot]` | security, bug | — | build(deps): bump @tootallnate/once from 2.0.0 to 2.0.1 in /html |
| [`#1536`](https://github.com/tsl0922/ttyd/pull/1536) | 2026-05-13 | `@hndrewaall` | security, bug | `#911`, `#1016`, `#1156` | html: auto-reconnect on socket close with exponential backoff |
| [`#1533`](https://github.com/tsl0922/ttyd/pull/1533) | 2026-04-29 | `@ovadiagal` | feature/other | — | Bump ubuntu base image |
| [`#1531`](https://github.com/tsl0922/ttyd/pull/1531) | 2026-04-23 | `@someonegg` | bug, mobile/ux | — | fix(html): stabilize mobile keyboard viewport and background |
| [`#1530`](https://github.com/tsl0922/ttyd/pull/1530) | 2026-04-23 | `@someonegg` | bug | — | fix(html): handle lineHeight layout recalculation |
| [`#1529`](https://github.com/tsl0922/ttyd/pull/1529) | 2026-06-25 | `@sdirkwinkel` | security, bug, mobile/ux | — | Fix black screen when login(1) calls vhangup() |
| [`#1526`](https://github.com/tsl0922/ttyd/pull/1526) | 2026-04-14 | `@dependabot[bot]` | security, bug | — | build(deps): bump follow-redirects from 1.15.5 to 1.16.0 in /html |
| [`#1525`](https://github.com/tsl0922/ttyd/pull/1525) | 2026-04-11 | `@jvobsd` | feature/other | — | Add more instructions for other distros. |
| [`#1523`](https://github.com/tsl0922/ttyd/pull/1523) | 2026-04-05 | `@semistrict` | security, bug | — | Add outbound websocket client mode (--connect) |
| [`#1520`](https://github.com/tsl0922/ttyd/pull/1520) | 2026-05-26 | `@aaradhyaberisfdc` | bug | — | fix: suppress browser context menu and prevent trackpad tap from dism… |
| [`#1518`](https://github.com/tsl0922/ttyd/pull/1518) | 2026-04-08 | `@aaradhyaberisfdc` | bug, mobile/ux | — | fix: support all OSC 52 selection types for clipboard sync |
| [`#1504`](https://github.com/tsl0922/ttyd/pull/1504) | 2026-05-10 | `@someonegg` | bug, windows, mobile/ux | — | feat(html): mobile virtual keyboard and touch UX improvements |
| [`#1493`](https://github.com/tsl0922/ttyd/pull/1493) | 2026-05-10 | `@hanbeex` | mobile/ux | — | Add mobile toolbar with Ctrl, Esc, and arrow key buttons |
| [`#1488`](https://github.com/tsl0922/ttyd/pull/1488) | 2026-03-20 | `@Umair-khurshid` | feature/other | — | README:  add Fedora build from source instructions |
| [`#1481`](https://github.com/tsl0922/ttyd/pull/1481) | 2026-03-20 | `@micheleps` | feature/other | — | Big params |
| [`#1469`](https://github.com/tsl0922/ttyd/pull/1469) | 2026-03-20 | `@sven-ola` | feature/other | — | Feature/postmessage cb |
| [`#1468`](https://github.com/tsl0922/ttyd/pull/1468) | 2026-03-20 | `@itadventurer` | security, bug | `#1091` | Fix #1091: Add postMessage API for cross-domain terminal interaction |
| [`#1465`](https://github.com/tsl0922/ttyd/pull/1465) | 2026-03-20 | `@adunne09` | bug | `#1414` | fix browser page width on load |
| [`#1464`](https://github.com/tsl0922/ttyd/pull/1464) | 2026-03-20 | `@tantara` | security, mobile/ux | — | add URL parameter authentication support |
| [`#1451`](https://github.com/tsl0922/ttyd/pull/1451) | 2026-03-20 | `@XiaoXianNv-boot` | feature/other | `#1336` | add bell |
| [`#1450`](https://github.com/tsl0922/ttyd/pull/1450) | 2026-03-20 | `@STRRL` | security, bug | `#1437` | fix: do not always check auth header with ws |
| [`#1448`](https://github.com/tsl0922/ttyd/pull/1448) | 2026-03-20 | `@cyberian-hacksy` | feature/other | — | add support for configuration file parsing |
| [`#747`](https://github.com/tsl0922/ttyd/pull/747) | 2026-03-20 | `@vaishalikumanan` | feature/other | — | Add functionality to write to a temp file through url arguments |

## Open Issues (Newest First, Cross-Referenced to PRs)

| Upstream Issue | Updated | Author | Category | Candidate PR(s) | Title |
|---|---|---|---|---|---|
| [`#1608`](https://github.com/tsl0922/ttyd/issues/1608) | 2026-11-27 | `@FireBird4` | bug | `PR #1612` | WebSocket path check accepts any prefix of <base-path>/ws |
| [`#1596`](https://github.com/tsl0922/ttyd/issues/1596) | 2026-11-12 | `@neilbrookins` | bug, mobile/ux | — | On phones, about 2 columns are lost to an empty scrollbar strip |
| [`#1594`](https://github.com/tsl0922/ttyd/issues/1594) | 2026-11-11 | `@kossnikita` | security, bug, mobile/ux | — | Silent captive portal detection causes periodic log spam and unsolicited outbound HTTP requests |
| [`#1590`](https://github.com/tsl0922/ttyd/issues/1590) | 2026-11-03 | `@yurivict` | mobile/ux | — | Selected text doesn't get copied into the clipboard when tmux is used |
| [`#1588`](https://github.com/tsl0922/ttyd/issues/1588) | 2026-10-28 | `@0wwafa` | security, bug, windows | — | [ANNOUNCEMENT]  a fully featured ttyd client! |
| [`#1586`](https://github.com/tsl0922/ttyd/issues/1586) | 2026-10-29 | `@0wwafa` | bug, windows, mobile/ux | — | Added support for OSC52 and bumped XTERM to version 6.0.0! |
| [`#1583`](https://github.com/tsl0922/ttyd/issues/1583) | 2026-10-26 | `@someonegg` | bug | `PR #1584` | mTLS rejects valid client certificates with OpenSSL 4.1.0 |
| [`#1578`](https://github.com/tsl0922/ttyd/issues/1578) | 2026-10-10 | `@iddq` | security, bug | — | --credential authentication appears to fail during WebSocket connection on Fedora (ttyd 1.7.7) |
| [`#1577`](https://github.com/tsl0922/ttyd/issues/1577) | 2026-10-02 | `@yurivict` | mobile/ux | — | Zooming in/out in one terminal automatically zooms another terminal on the same host in another browser tab |
| [`#1575`](https://github.com/tsl0922/ttyd/issues/1575) | 2026-09-28 | `@arnaldo-delisio` | security, bug | `PR #1576` | Static binary crashes at startup when the command ends in an option-like argument (`bash -i`) |
| [`#1572`](https://github.com/tsl0922/ttyd/issues/1572) | 2026-09-14 | `@kapouer` | feature/other | — | Wiki License |
| [`#1567`](https://github.com/tsl0922/ttyd/issues/1567) | 2026-10-04 | `@Elshad` | feature/other | — | Release build are old |
| [`#1566`](https://github.com/tsl0922/ttyd/issues/1566) | 2026-08-11 | `@johanneshauer` | security, bug, mobile/ux | `PR #1611`, `PR #1609`, `PR #1592` | `--check-origin` can never pass over HTTP/2 (`check_host_origin` reads `WSI_TOKEN_HOST`, which h2 does not have) |
| [`#1563`](https://github.com/tsl0922/ttyd/issues/1563) | 2026-08-03 | `@kiefernforst` | bug | `PR #1591` | libwebsockets 5 breaks ttyd build |
| [`#1557`](https://github.com/tsl0922/ttyd/issues/1557) | 2026-07-11 | `@MarisaDAZA` | security, bug | — | Auth-header denied connection when username length >= 30 |
| [`#1551`](https://github.com/tsl0922/ttyd/issues/1551) | 2026-06-20 | `@someonegg` | security, bug | — | security: mTLS client certificates are not enforced in Linux release binaries |
| [`#1546`](https://github.com/tsl0922/ttyd/issues/1546) | 2026-06-10 | `@9Bakabaka` | security, bug | `PR #1593`, `PR #1574` | Zero-length WebSocket message causes ttyd crash / remote DoS |
| [`#1537`](https://github.com/tsl0922/ttyd/issues/1537) | 2026-05-13 | `@yuuuuuuan` | bug, mobile/ux | — | Support Ctrl+C to copy selected text in the web terminal |
| [`#1535`](https://github.com/tsl0922/ttyd/issues/1535) | 2026-05-09 | `@jrollins` | mobile/ux | — | socket activation |
| [`#1534`](https://github.com/tsl0922/ttyd/issues/1534) | 2026-11-11 | `@jolly-exe` | bug | `PR #1595` | incorrect initial terminal size |
| [`#1532`](https://github.com/tsl0922/ttyd/issues/1532) | 2026-05-15 | `@erusc` | bug, windows | — | Failed to paste more than 2035 characters with libwebsockets >= 4.4.0 |
| [`#1528`](https://github.com/tsl0922/ttyd/issues/1528) | 2026-08-26 | `@craigerl` | feature/other | — | Don't kill process when browser disconnects? |
| [`#1527`](https://github.com/tsl0922/ttyd/issues/1527) | 2026-04-21 | `@ForceConstant` | bug | — | Can you change the favicon? |
| [`#1505`](https://github.com/tsl0922/ttyd/issues/1505) | 2026-03-18 | `@yurivict` | bug, windows | — | F11 and F12 buttons are being intercepted on Edge on Windows by ttyd and don't allow to full screen the window and to go to dev tools |
| [`#1497`](https://github.com/tsl0922/ttyd/issues/1497) | 2026-04-18 | `@kongyi182` | feature/other | — | Sorry to interuppt, when will the next version released? |
| [`#1492`](https://github.com/tsl0922/ttyd/issues/1492) | 2026-06-22 | `@yurivict` | bug, windows, mobile/ux | — | Selecting text doesn't copy it into the vim's clipboard buffer in Chrome on MacOS |
| [`#1490`](https://github.com/tsl0922/ttyd/issues/1490) | 2026-02-25 | `@sergezloto` | security, bug, mobile/ux | — | IPadOS/VisionOS CTRL+C sends <CR> (character 13) |
| [`#1489`](https://github.com/tsl0922/ttyd/issues/1489) | 2026-04-14 | `@ObjectsAndMore` | security, bug | — | ttyd problem on Raspberry Pi 2 Debian 13, no login prompt |
| [`#1480`](https://github.com/tsl0922/ttyd/issues/1480) | 2025-11-14 | `@nZxTT` | mobile/ux | — | ttyd don't work on computer browser but android browser is OK |
| [`#1471`](https://github.com/tsl0922/ttyd/issues/1471) | 2025-09-14 | `@jsjtxietian` | bug | — | Use qwen code on webpage and typing some Chinese word make the web terminal move left |
| [`#1470`](https://github.com/tsl0922/ttyd/issues/1470) | 2025-09-12 | `@sleechengn` | feature/other | — | Compatible with tmux mouse |
| [`#1463`](https://github.com/tsl0922/ttyd/issues/1463) | 2025-08-13 | `@huapox` | feature/other | — | Please, with the ppc64le version of ttyd |
| [`#1454`](https://github.com/tsl0922/ttyd/issues/1454) | 2026-08-24 | `@parruda` | feature/other | — | Copy text when using Tmux |
| [`#1453`](https://github.com/tsl0922/ttyd/issues/1453) | 2026-01-24 | `@antoinemerle` | feature/other | — | COPY / PASTE integration using ctrl+c / ctrl+v |
| [`#1447`](https://github.com/tsl0922/ttyd/issues/1447) | 2025-06-11 | `@andrew-jones` | bug | `PR #1613` | HTTP HEAD request returns response body where it should not |
| [`#1446`](https://github.com/tsl0922/ttyd/issues/1446) | 2025-06-10 | `@shaddybaddah` | bug, windows | — | Truncated last row, suspect one too many added |
| [`#1444`](https://github.com/tsl0922/ttyd/issues/1444) | 2025-09-30 | `@chenrizhi` | security, bug | — | Crash when downloading a large file using sz |
| [`#1441`](https://github.com/tsl0922/ttyd/issues/1441) | 2025-05-01 | `@nnocetti` | security, bug | — | disconnection  GOAWAY: last sid 0, error 0x00000000, string '' |
| [`#1437`](https://github.com/tsl0922/ttyd/issues/1437) | 2026-11-15 | `@coolestowl` | security, bug | `PR #1599`, `PR #1450` | When ttyd has credential configuration enabled, it fails to connect via Safari |
| [`#1435`](https://github.com/tsl0922/ttyd/issues/1435) | 2026-05-23 | `@yurivict` | bug | — | ttyd floods the log with failure messages when it can't bind causing the "Disk full" condition |
| [`#1434`](https://github.com/tsl0922/ttyd/issues/1434) | 2025-03-23 | `@OrenAm-99` | bug | — | ttyd does not support newer OpenSSL versions |
| [`#1432`](https://github.com/tsl0922/ttyd/issues/1432) | 2025-03-20 | `@Knaldgas` | mobile/ux | — | Key bindings and a "Send command" sub-screen |
| [`#1430`](https://github.com/tsl0922/ttyd/issues/1430) | 2025-03-17 | `@nallen05` | bug | — | TTYD not sending response to "query terminal size" ANSI escape sequence |
| [`#1429`](https://github.com/tsl0922/ttyd/issues/1429) | 2025-03-17 | `@bryfry` | bug | — | No ouput on quick processes |
| [`#1428`](https://github.com/tsl0922/ttyd/issues/1428) | 2025-03-13 | `@psznm` | security, bug | — | Sessions break when printing non-small amount of data with SSL enabled - ttyd sending too large frames? |
| [`#1423`](https://github.com/tsl0922/ttyd/issues/1423) | 2025-02-14 | `@gwpl` | feature/other | — | mouse for ratatui work in local terminal but not xterm.js ttyd |
| [`#1422`](https://github.com/tsl0922/ttyd/issues/1422) | 2025-02-14 | `@gwpl` | feature/other | — | Mouse support via DEC Locator mode |
| [`#1421`](https://github.com/tsl0922/ttyd/issues/1421) | 2025-05-09 | `@gwpl` | security | — | Better support for Sixel especially with tmux etc. |
| [`#1418`](https://github.com/tsl0922/ttyd/issues/1418) | 2025-01-23 | `@KSXGitHub` | security, bug | — | Password hash (+salt) for login credentials |
| [`#1414`](https://github.com/tsl0922/ttyd/issues/1414) | 2024-12-30 | `@saltbo` | bug | `PR #1465` | The width of resize setting is inaccurate |
| [`#1413`](https://github.com/tsl0922/ttyd/issues/1413) | 2025-10-03 | `@fcwys` | bug, windows | — | When the -- cwd parameter is not specified on the Windows platform, set the default path |
| [`#1411`](https://github.com/tsl0922/ttyd/issues/1411) | 2025-04-12 | `@anonhostpi` | bug | — | When using a device instead of IP, -i flag should bind to every IP on that interface, not just the last one |
| [`#1409`](https://github.com/tsl0922/ttyd/issues/1409) | 2024-12-05 | `@skaravad` | feature/other | — | support for xterm/addon-search |
| [`#1407`](https://github.com/tsl0922/ttyd/issues/1407) | 2024-11-12 | `@matterumirai` | feature/other | — | max character count |
| [`#1406`](https://github.com/tsl0922/ttyd/issues/1406) | 2024-11-10 | `@chattytak` | bug | — | Segmentation fault (core dumped)” occurs when ‘-A’ is added to the command argument. |
| [`#1400`](https://github.com/tsl0922/ttyd/issues/1400) | 2025-08-07 | `@sreisich` | feature/other | — | Implement own client using ttyd only on server side |
| [`#1396`](https://github.com/tsl0922/ttyd/issues/1396) | 2024-09-14 | `@sircurse` | feature/other | — | Combine ttyd and tmux |
| [`#1395`](https://github.com/tsl0922/ttyd/issues/1395) | 2024-08-27 | `@xozzslip` | security, bug | — | ttyd sends 1006 control code on non-zero exit, violating WebSocket spec |
| [`#1388`](https://github.com/tsl0922/ttyd/issues/1388) | 2024-07-15 | `@bashlakov` | bug | — | Add options to fix rows and columns count |
| [`#1374`](https://github.com/tsl0922/ttyd/issues/1374) | 2024-06-27 | `@hansake` | feature/other | — | Backspace key sends DEL |
| [`#1366`](https://github.com/tsl0922/ttyd/issues/1366) | 2024-06-27 | `@alkeshgit` | feature/other | — | Connection closed On https  |
| [`#1358`](https://github.com/tsl0922/ttyd/issues/1358) | 2026-04-12 | `@paolosezart` | feature/other | — | Add specifying parameters in the configuration file |
| [`#1340`](https://github.com/tsl0922/ttyd/issues/1340) | 2024-03-31 | `@imzlh` | security, bug | — | Segmentation fault and pty_spawn failed on armel device |
| [`#1336`](https://github.com/tsl0922/ttyd/issues/1336) | 2024-03-26 | `@ajpoinsatte` | feature/other | `PR #1451` | Would it be possible to add support for the bell character on the client? |
| [`#1302`](https://github.com/tsl0922/ttyd/issues/1302) | 2024-03-29 | `@torms` | feature/other | — | message to user on max-client |
| [`#1298`](https://github.com/tsl0922/ttyd/issues/1298) | 2025-01-31 | `@creeper451` | security, bug, windows | — | Fonts being displayed incorrectly |
| [`#1259`](https://github.com/tsl0922/ttyd/issues/1259) | 2024-03-26 | `@TissuePowder` | feature/other | — | Logging client real IP while running ttyd under a reverse proxy |
| [`#1181`](https://github.com/tsl0922/ttyd/issues/1181) | 2025-03-09 | `@mfbayraktar` | security | — | Progressive Web App |
| [`#1156`](https://github.com/tsl0922/ttyd/issues/1156) | 2023-06-22 | `@limetech` | feature/other | `PR #1536` | Have window close upon disconnect |
| [`#1121`](https://github.com/tsl0922/ttyd/issues/1121) | 2023-06-19 | `@destinytaoer` | bug | — | rz upload file break something |
| [`#1091`](https://github.com/tsl0922/ttyd/issues/1091) | 2023-04-28 | `@zzjin` | security, bug | `PR #1552`, `PR #1468` | Add postMessage to Programming Interface |
| [`#1080`](https://github.com/tsl0922/ttyd/issues/1080) | 2023-02-22 | `@diizzyy` | feature/other | — | Build pulls in both static and shared library of libwebsockets if available |
| [`#1061`](https://github.com/tsl0922/ttyd/issues/1061) | 2023-02-22 | `@spurin` | bug | — | Strange rendering issue on Chrome |
| [`#1046`](https://github.com/tsl0922/ttyd/issues/1046) | 2023-02-22 | `@raspbeguy` | bug | — | Some hotkeys unusable |
| [`#1016`](https://github.com/tsl0922/ttyd/issues/1016) | 2023-02-22 | `@DannyBen` | bug | `PR #1536` | "Press Enter to Reconnect" is not appropriate when using `--once` |
| [`#911`](https://github.com/tsl0922/ttyd/issues/911) | 2024-03-29 | `@r10r` | security, bug | `PR #1536` | Reconnect When Using an Auth Proxy With a Login Page |
| [`#909`](https://github.com/tsl0922/ttyd/issues/909) | 2022-08-18 | `@r10r` | bug, mobile/ux | — | copy on select not working in safari |
| [`#872`](https://github.com/tsl0922/ttyd/issues/872) | 2026-10-29 | `@TLATER` | security | — | Allow specifying HTTP basic auth credentials from a file |
| [`#848`](https://github.com/tsl0922/ttyd/issues/848) | 2022-08-18 | `@sheepa` | bug | — | Characters displayed incorrectly in some browsers |
| [`#709`](https://github.com/tsl0922/ttyd/issues/709) | 2021-06-22 | `@davekok` | bug | — | Expose remote address as environment variable |
| [`#673`](https://github.com/tsl0922/ttyd/issues/673) | 2021-05-17 | `@anonyfamous` | feature/other | — | Add daemon mode |
| [`#508`](https://github.com/tsl0922/ttyd/issues/508) | 2024-06-08 | `@bryfry` | security | — | Set group ownership of unix socket |
| [`#282`](https://github.com/tsl0922/ttyd/issues/282) | 2020-06-17 | `@ghost` | bug | — | ^C does not work as expected when using lrzsz |
