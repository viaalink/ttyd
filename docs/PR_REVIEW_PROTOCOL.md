# Viaalink `ttyd` Multi-Model PR Review & Quality Protocol

Every PR or upstream cherry-pick merged onto `viaalink` follows a 4-stage control loop so changes land fast with zero regressions:

## Stage 1 — Automated Code, Memory & Performance Gates (`viaalink-ci.yml` + `codeql.yml`)
- **Format & strict compilation:** `clang-format --dry-run --Werror`, native GCC and Clang `-Wall -Wextra -Werror` (`-DTTYD_WERROR=ON`).
- **Frontend hygiene:** `yarn npm audit --recursive --severity moderate` (0 advisories), `yarn check`, deterministic `src/html.h` freshness check.
- **Security, protocol & load:** `tests/battle_test.py` (18 black-box tests incl. 2×50 concurrent sessions, 50k-line flood backpressure, RSS ceiling, 0 zombies) on native, static musl `x86_64`, and `aarch64` via QEMU, plus `win32` Wine smoke test and `RED → GREEN` differential proof against stock `1.7.7`.
- **Memory safety & fuzzing:** ASan + UBSan (`-DTTYD_SANITIZE=ON`), `libFuzzer` (`fuzz_protocol_ws`, `fuzz_origin_check`, 60s/target), `cppcheck --error-exitcode=1`, `CodeQL` (C + JS/TS), and `gcov`/`lcov` coverage report.

## Stage 2 — Browser & Visual Zero-Regression Gate (`tests/visual/`)
- Standalone plain `@playwright/test` suite inside `mcr.microsoft.com/playwright:v1.64.1-noble` across `chromium`, `webkit`, `iphone`, and `pixel`.
- Verifies first-load fit, mobile safe-area & input zoom, `dom`/`canvas`/`webgl` pixel baselines, OSC 52 UTF-8 clipboard (`c` & `p`), Basic Auth shell spawn, URL option blocklist, disconnect/backoff reconnect, and `--deny-framing`.

## Stage 3 — Multi-Model Diversity Review (Antigravity + Claude Code + Mistral Vibe)
Before merging a non-trivial PR or cutting a release, three independent AI reviewers (**Antigravity**, **Claude Code**, and **Mistral Vibe**) inspect the exact source diff (excluding generated `src/html.h`, lockfiles, and PNG baselines):

```bash
./scripts/multi-agent-review.sh <base>..<head>
```

Each reviewer independently evaluates security/memory bugs, subtle regressions, and edge cases in the original approach and returns a concrete verdict (`APPROVE`, `APPROVE WITH MINOR NOTES`, or `REQUEST CHANGES`).

## Stage 4 — Release & Attribution Discipline
- `main` mirrors `tsl0922/ttyd`'s `main` branch untouched; all Viaalink patches live on the `viaalink` branch.
- Verified static binaries (`x86_64`, `aarch64`, `win32`, `SHA256SUMS.txt`, CycloneDX `SBOM.cdx.json`, MIT `LICENSE`) mirror to [`viaalink/ttyd-builds`](https://github.com/viaalink/ttyd-builds/releases).
- Upstream rollup PRs and contributor acknowledgments are drafted in `docs/UPSTREAM_ROLLUP_PR_DRAFT.md` and `docs/UPSTREAM_REPLIES_DRAFT.md` before posting.
