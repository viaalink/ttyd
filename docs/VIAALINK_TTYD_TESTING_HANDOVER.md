# Handover: ttyd testing, visual testing & code quality

For: the agy agent working on `viaalink/ttyd` (branch `viaalink`).
Builds on `docs/VIAALINK_TTYD_PLAN.md`; its Non-Negotiable Rules still apply (never commit to
`main`, never post on `tsl0922/ttyd` without Kelvin's approval, no `Co-Authored-By`, credit every
upstream author).

## Where things stand

- Upstream `tsl0922/ttyd` has **no tests at all**. Its CI only compiles and lints the frontend.
- `tests/battle_test.py` (16 black-box tests, stdlib Python) is our only suite. It runs **only on
  a release tag or manual dispatch**, and **only for x86_64**. aarch64 and win32 are built but
  never started.
- No browser test exists. All of Wave 2 (`html/`) is visual and currently unverifiable.
- Removing the upstream workflows also removed the frontend `gts check` from CI.
- C code is built without `-Wall`; `.clang-format` exists but is not enforced; no sanitizers,
  fuzzing, static analysis or coverage.
- `src/html.h` is generated from `html/` but nothing checks that it matches a fresh build.

## Tasks, in order

Each task ends in a commit that passes its gate. Commit per task.

### 1. CI gate on every push and PR to `viaalink`
New workflow (keep `viaalink-release.yml` as is), on `ubuntu-24.04`:
- Build x86_64 static (`scripts/cross-build.sh`) and run `tests/battle_test.py`.
- Frontend: `yarn install && yarn run check && yarn run build` in `html/`.
- `html.h` freshness: rebuild with `yarn run inline` and fail if `src/html.h` differs.
- Native build with `-Wall -Wextra -Werror` (CI-only flag via a CMake option, so default builds
  are unchanged).
- `clang-format --dry-run --Werror src/*.c src/*.h`.

**Gate:** workflow green on the current `viaalink` HEAD. Fix real warnings in separate commits;
do not silence them.

### 2. Visual test suite — `tests/visual/`, plain Playwright
Use plain `@playwright/test`, **not** playwright-terminal-kit: the suite must stay
dependency-light so it can be offered upstream. Own `package.json` inside `tests/visual/`.

Harness (~50 lines): start the built `ttyd` on a free port with `-W`, a fixed command that prints
known content (a script with `printf`, colours, box drawing, CJK + emoji), and deterministic
client options via `-t`: `cursorBlink=false`, a bundled monospace `fontFamily`, fixed
`fontSize`. Read terminal state through `window.term` (ttyd exposes it in
`html/src/components/terminal/xterm/index.ts`).

Projects: Chromium, WebKit, and device emulation (iPhone, Pixel). Run baselines inside the
official Playwright Docker image so pixels are stable across machines.

Scenarios (each one maps to an upstream PR or issue):

| Scenario | Assert | Upstream |
|---|---|---|
| First load fits viewport | `term.cols/rows` match the container without a resize event | #1595, #1561 |
| Phone width | no empty scrollbar strip eating columns | #1596 |
| iOS safe area & input zoom | textarea font-size ≥ 16px, content inside safe area | #1597 |
| Renderers | screenshot per `rendererType` (dom / canvas / webgl) | #1595 |
| OSC 52 | `printf '\e]52;c;...\a'` reaches the clipboard (grant permission) | #1565, #1518, #1549 |
| Unicode width | CJK/emoji line aligns (pixel baseline) | #1298 |
| Credential flow | page with `-c user:pass` loads and spawns the shell | #1580 |
| Disconnect | close overlay / reconnect message renders | #1536 |
| Framing | with `--deny-framing`, an iframe embed does not render | #1610 |

Text assertions via `window.term.buffer` first; pixel `toHaveScreenshot` for rendering cases.

**Gate:** suite green on current HEAD with committed baselines; add it to the task 1 workflow.
From then on every Wave 2 merge must keep it green (or update baselines with a reason in the
commit message).

### 3. Sanitizers
CMake option (e.g. `TTYD_SANITIZE=ON`) adding `-fsanitize=address,undefined
-fno-omit-frame-pointer`. Native (non-static) build; run `battle_test.py` against it in CI.

**Gate:** zero ASan/UBSan reports across the 16 tests.

### 4. Fuzzing
libFuzzer harnesses for the code paths Wave 1 had to fix: the WebSocket message handler in
`src/protocol.c` (incl. the JSON init/resize parse in `parse_window_size`) and the origin/host
check. Functions are `static` today; expose them only under a `TTYD_FUZZING` define rather than
refactoring. Seed corpus from the battle-test payloads. Short fuzz run in CI (e.g. 60 s per
target); longer runs local.

**Gate:** harnesses build, run clean for the CI budget; any crash becomes a regression test in
`battle_test.py` plus a fix commit.

### 5. Static analysis and coverage
- CodeQL workflow for C and TypeScript.
- `clang-tidy` (or `cppcheck`) with a small, explicit check list; fix or justify findings.
- gcov/lcov coverage from the battle tests, published as a CI artifact.

**Gate:** workflows green; findings triaged.

### 6. Other release targets
Run `battle_test.py` against aarch64 via `qemu-user-static`. For win32, at least start the
`.exe` under Wine and hit `/` and `/token` (exercises the #1607 `--url-arg` fix path).

## Related repos (separate work, not on this branch)

**npm releases are not yours.** Claude handles every npm publish, deprecation and dist-tag.
Bring each package to release-ready (builds, all tests green, version bumped, CHANGELOG entry,
`npm pack --dry-run` contents correct), commit, and stop. Do not run `npm publish`,
`npm deprecate` or `npm dist-tag`, and do not add a publish workflow that fires on its own.

### A. `@viaalink/ttyd-client`: the base package (from `ext/ASD-ttyd-client-node`)
Kelvin's `asd-ttyd-client` 0.0.2 is the **only working** headless ttyd client we have: tests and
scripts use it to make calls to a terminal over WebSocket without a browser. Its handshake is
correct: fetch `<base>/token`, connect with subprotocol `tty`, send `{"AuthToken": ...}`.
It becomes the one ttyd protocol implementation that everything else builds on.

1. TypeScript + ESM build, same setup as `ext/playwright-video-merge` (tsup, vitest, lint,
   format, CI). Only runtime dependency: `ws`.
2. Keep its logic; fix its flaws: it logs the token to the console, hardcodes `wss://`
   (support `ws://` and `wss://` from the server URL), does not URL-encode the command
   (`arg=` values), and sends a stray `ping` message.
3. Use ttyd's real message codes (`src/server.h`): client → server `INPUT '0'`,
   `RESIZE_TERMINAL '1'`, `PAUSE '2'`, `RESUME '3'`, `JSON_DATA '{'`; server → client
   `OUTPUT '0'`, `SET_WINDOW_TITLE '1'`, `SET_PREFERENCES '2'`. Init JSON carries
   `AuthToken`, `columns`, `rows`.
4. API: keep the one-shot run-a-command call (old `exexViaTTYD` behaviour), and add a session
   object: `connect()`, `write(input)`, `press(key)`, `resize(cols, rows)`,
   `waitForText(text|RegExp, timeout)`, `execute(command)` returning output, `close()`.
   Options: Basic auth, `--url-arg` args, custom base path, `rejectUnauthorized`.
5. Integration tests against a real ttyd binary (our `viaalink/ttyd-builds` build): plain,
   with `-c` credentials, with `--base-path`, with `--url-arg`, after the hardened WS auth
   (#1599/#1580), resize, and a large-output run.
6. `package.json`: name `@viaalink/ttyd-client`, version `0.1.0`, `repository`/`bugs`/`homepage`
   under `github.com/viaalink`, MIT, author Viaalink.
7. In the old package, prepare (do not publish) a last `asd-ttyd-client` version that only
   re-exports `@viaalink/ttyd-client`, plus the deprecation message text, for Claude to
   release.

### B. `@viaalink/playwright-terminal-kit` (`ext/playwright-terminal-kit`)
Used for testing *programs inside* a terminal (via CLI menus, fzf, tmux), not for ttyd itself.
Start after A is release-ready.
- Delete its own WebSocket protocol code and build `WebSocketClient` on `@viaalink/ttyd-client`
  (keep the kit's public API where it can). The current code never does ttyd's handshake and
  uses the wrong message codes, so nothing it sends reaches the shell correctly.
- `TtydServer` passes `-c` with `encodeURIComponent(user):encodeURIComponent(pass)`; passwords
  with special characters will not match. Pass them raw.
- Snapshots are text only; add `toHaveScreenshot`-based pixel snapshots.
- Docs and binary lookup should point at `viaalink/ttyd-builds`, not apt / tsl0922.
- Rename from `@accelerated-software-development/playwright-terminal-kit` to
  `@viaalink/playwright-terminal-kit` with the same shim pattern as `ext/playwright-video-merge`
  (prepare the shim; Claude publishes and deprecates). Fix `repository`/`bugs`/`homepage` URLs.
- Retire the older copy `ext/.asd/local/npm-playwright-ttyd` (`@asd-engineering/playwright-ttyd`).

**`ext/.asd/modules/ttyd`** (via CLI). Pins tsl0922 `1.7.7`; `scripts/api.ts:178` works around
the `-i` segfault that #1576 fixes in our build. Switching the pin to `viaalink/ttyd-builds`
with SHA-256 digests (already planned) lets that workaround go.

## Upstream contribution (draft only)
Prepare, do not open: a PR to `tsl0922/ttyd` adding `tests/battle_test.py` + `tests/visual/` and
a CI job that runs them. Put the draft text in `docs/UPSTREAM_REPLIES_DRAFT.md` for Kelvin.
