# Viaalink `ttyd` Multi-Agent PR Review & Quality Protocol

Every PR or upstream cherry-pick merged onto `viaalink` follows a 4-stage control loop so we can move fast with zero regressions:

## Stage 1 — Automated Code, Memory & Performance Gates (`viaalink-ci.yml` + `codeql.yml`)
- **Format & strict compilation:** `clang-format --dry-run --Werror`, native GCC `-Wall -Wextra -Werror` (`-DTTYD_WERROR=ON`).
- **Frontend hygiene:** `yarn npm audit --recursive --severity moderate` (0 advisories), `yarn check`, deterministic `src/html.h` freshness check.
- **Security, protocol & load:** `tests/battle_test.py` (17 black-box tests incl. 2×50 concurrent sessions, 50k-line flood backpressure, RSS ceiling, 0 zombies) on native, static musl `x86_64`, and `aarch64` via QEMU, plus `win32` Wine smoke test.
- **Memory safety & fuzzing:** ASan + UBSan (`-DTTYD_SANITIZE=ON`), `libFuzzer` (`fuzz_protocol_ws`, `fuzz_origin_check`, 60s/target), `cppcheck --error-exitcode=1`, `CodeQL` (C + JS/TS), and `gcov`/`lcov` coverage report.

## Stage 2 — Browser & Visual Zero-Regression Gate (`tests/visual/`)
- Standalone plain `@playwright/test` suite inside `mcr.microsoft.com/playwright:v1.64.1-noble` across `chromium`, `webkit`, `iphone`, and `pixel`.
- Verifies first-load fit, mobile safe-area & input zoom, `dom`/`canvas`/`webgl` pixel baselines, OSC 52 UTF-8 clipboard (`c` & `p`), Basic Auth shell spawn, URL option blocklist, disconnect/backoff reconnect, and `--deny-framing`.

## Stage 3 — Multi-Model Diversity Review (Antigravity + Claude + Mistral Vibe)
Before merging a non-trivial PR or cutting a release, run a short parallel diversity review across both **Claude Code** and **Mistral Vibe** on the exact diff:

```bash
./scripts/multi-agent-review.sh <base>..<head>
```

Each reviewer independently inspects only the source diff (excluding generated `src/html.h`, lockfiles, and PNG baselines) for security/memory bugs, subtle regressions, and edge cases, returning a concise verdict (`APPROVE`, `APPROVE WITH MINOR NOTES`, or `REQUEST CHANGES`).

## Stage 4 — Release & Attribution Discipline
- `main` stays 1:1 untouched with `upstream/main`.
- Verified static binaries (`x86_64`, `aarch64`, `win32`, `SHA256SUMS.txt`, MIT `LICENSE`) mirror to `viaalink/ttyd-builds`.
- Upstream comments/PRs remain drafted in `docs/UPSTREAM_REPLIES_DRAFT.md` until explicitly approved.
