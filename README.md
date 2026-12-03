[![Viaalink ttyd CI](https://github.com/viaalink/ttyd/actions/workflows/viaalink-ci.yml/badge.svg?branch=viaalink)](https://github.com/viaalink/ttyd/actions/workflows/viaalink-ci.yml)
[![CodeQL](https://github.com/viaalink/ttyd/actions/workflows/codeql.yml/badge.svg?branch=viaalink)](https://github.com/viaalink/ttyd/actions/workflows/codeql.yml)
[![GitHub Releases](https://img.shields.io/github/v/release/viaalink/ttyd-builds?label=viaalink%2Fttyd-builds)](https://github.com/viaalink/ttyd-builds/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

# ttyd - Share your terminal over the web (Viaalink Hardened Fork)

> **About this fork:** [`viaalink/ttyd`](https://github.com/viaalink/ttyd) is a security-hardened, continuously tested fork of [`tsl0922/ttyd`](https://github.com/tsl0922/ttyd) `1.7.7` (MIT license, originally created by Shuanglei Tao).
> The `main` branch mirrors `tsl0922/ttyd` untouched; all Viaalink fixes, tests, and build hardening live on the **`viaalink`** branch.
>
> - **What changed since stock `1.7.7`:** [Release notes (`v1.7.7-viaalink.3`)](docs/releases/v1.7.7-viaalink.3.md) · [Complete 66-PR Upstream Audit Ledger](docs/UPSTREAM_PR_LEDGER.md)
> - **Proof & verification:** [Baseline-vs-Fork RED → GREEN Proof](docs/RED_GREEN_PROOF.md) · [Multi-Model Review & CI Protocol](docs/PR_REVIEW_PROTOCOL.md)
> - **Engineering deep dive:** [How We Audited 66 Upstream PRs and Built a 6-Layer Test Net for `ttyd`](https://viaalink.com/blog/hardening-ttyd-layered-testing-66-prs)
> - **Upstream contribution:** [`tsl0922/ttyd#1617`](https://github.com/tsl0922/ttyd/pull/1617)
> - **Verified static binaries & SBOM:** [`viaalink/ttyd-builds`](https://github.com/viaalink/ttyd-builds/releases)
> - **Terminal automation & Playwright packages:** [`@viaalink/ttyd-client`](https://www.npmjs.com/package/@viaalink/ttyd-client) · [`@viaalink/playwright-terminal-kit`](https://www.npmjs.com/package/@viaalink/playwright-terminal-kit)

ttyd is a simple command-line tool for sharing terminal over the web.

![screenshot](https://github.com/tsl0922/ttyd/raw/main/screenshot.gif)

# Features

- Built on top of [libuv](https://libuv.org) and [WebGL2](https://developer.mozilla.org/en-US/docs/Web/API/WebGL_API) for speed
- Fully-featured terminal with [CJK](https://en.wikipedia.org/wiki/CJK_characters) and IME support
- [ZMODEM](https://en.wikipedia.org/wiki/ZMODEM) ([lrzsz](https://ohse.de/uwe/software/lrzsz.html)) / [trzsz](https://trzsz.github.io) file transfer support (explicit download confirmation + 256/512 MiB memory caps)
- [Sixel](https://en.wikipedia.org/wiki/Sixel) image output support ([img2sixel](https://saitoha.github.io/libsixel) / [lsix](https://github.com/hackerb9/lsix)) with `ws_xpixel`/`ws_ypixel` forwarding
- SSL support based on [OpenSSL](https://www.openssl.org) / [Mbed TLS](https://github.com/Mbed-TLS/mbedtls)
- Run any custom command with options
- Basic authentication, opt-in `-F`/`--deny-framing`, URL security option blocklist, and 1 MiB WebSocket message cap
- Cross platform: macOS, Linux, FreeBSD/OpenBSD, [OpenWrt](https://openwrt.org), Windows

# Installation

## Verify Downloaded Binaries

Every release on [`viaalink/ttyd-builds`](https://github.com/viaalink/ttyd-builds/releases) ships static binaries (`ttyd.x86_64`, `ttyd.aarch64`, `ttyd.win32.exe`), `SHA256SUMS.txt`, a CycloneDX 1.5 SBOM (`SBOM.cdx.json`), and MIT `LICENSE`. Verify checksums before running:

```bash
sha256sum -c SHA256SUMS.txt --ignore-missing
```

## Install on macOS

- [Build self-contained hardened binary from source](docs/macos-build.md) (`./scripts/macos-build.sh`)
- Upstream package managers (note: Homebrew/MacPorts ship stock upstream `ttyd`):
  - [Homebrew](http://brew.sh): `brew install ttyd`
  - [MacPorts](https://www.macports.org): `sudo port install ttyd`

## Install on Linux & BSD

- **Precompiled hardened static binaries (recommended):** download SHA-256 verified static binaries (`ttyd.x86_64`, `ttyd.aarch64`) from [`viaalink/ttyd-builds`](https://github.com/viaalink/ttyd-builds/releases) (includes all 38 merged security, stability, mobile, and protocol fixes through `v1.7.7-viaalink.3`).
- Build hardened fork from source (Fedora):
  ```bash
  sudo dnf install -y git gcc make cmake libuv-devel libwebsockets-devel json-c-devel openssl-devel zlib-devel
  git clone --branch viaalink --depth 1 https://github.com/viaalink/ttyd.git
  cd ttyd && mkdir build && cd build
  cmake ..
  make -j"$(nproc)" && sudo make install
  ```
- Upstream distribution packages (note: distro repositories ship upstream `ttyd` and may lag security fixes):
  - Debian/Ubuntu: `sudo apt install ttyd`
  - Arch Linux: `sudo pacman -S ttyd`
  - Fedora: `sudo dnf install ttyd`
  - Alpine Linux (`community` repo): `doas apk add ttyd`
  - Void Linux: `sudo xbps-install ttyd`
  - Gentoo: `emerge -a www-apps/ttyd`
  - OpenWrt: `opkg install ttyd`
  - FreeBSD: `sudo pkg install ttyd`
  - OpenBSD: `doas pkg_add ttyd`
  - Snap: `sudo snap install ttyd --classic`
  - [Homebrew](https://docs.brew.sh/Homebrew-on-Linux): `brew install ttyd`

## Install on Windows

- **Precompiled hardened binary (recommended):** download SHA-256 verified `ttyd.win32.exe` from [`viaalink/ttyd-builds`](https://github.com/viaalink/ttyd-builds/releases)
- Upstream package managers (ship stock upstream `ttyd`):
  - [WinGet](https://github.com/microsoft/winget-cli): `winget install tsl0922.ttyd`
  - [Scoop](https://scoop.sh/#/apps?q=ttyd&s=2&d=1&o=true): `scoop install ttyd`
- [Compile on Windows](https://github.com/tsl0922/ttyd/wiki/Compile-on-Windows)

# Usage

## Command-line Options

```
USAGE:
    ttyd [options] <command> [<arguments...>]

OPTIONS:
    -p, --port              Port to listen (default: 7681, use `0` for random port)
    -i, --interface         Network interface to bind (eg: eth0), or UNIX domain socket path (eg: /var/run/ttyd.sock)
    -U, --socket-owner      User owner of the UNIX domain socket file, when enabled (eg: user:group)
    -c, --credential        Credential for basic authentication (format: username:password)
    -H, --auth-header       HTTP Header name for auth proxy, this will configure ttyd to let a HTTP reverse proxy handle authentication
    -u, --uid               User id to run with
    -g, --gid               Group id to run with
    -s, --signal            Signal to send to the command when exit it (default: 1, SIGHUP)
    -w, --cwd               Working directory to be set for the child program
    -a, --url-arg           Allow client to send command line arguments in URL (eg: http://localhost:7681?arg=foo&arg=bar)
    -W, --writable          Allow clients to write to the TTY (readonly by default)
    -t, --client-option     Send option to client (format: key=value), repeat to add more options
    -T, --terminal-type     Terminal type to report, default: xterm-256color
    -O, --check-origin      Do not allow websocket connection from different origin
    -F, --deny-framing      Do not allow the web page to be embedded in a frame on another page
    -m, --max-clients       Maximum clients to support (default: 0, no limit)
    -o, --once              Accept only one client and exit on disconnection
    -q, --exit-no-conn      Exit on all clients disconnection
    -B, --browser           Open terminal with the default system browser
    -I, --index             Custom index.html path
    -b, --base-path         Expected base path for requests coming from a reverse proxy (eg: /mounted/here, max length: 128)
    -P, --ping-interval     Websocket ping interval(sec) (default: 5)
    -6, --ipv6              Enable IPv6 support
    -S, --ssl               Enable SSL
    -C, --ssl-cert          SSL certificate file path
    -K, --ssl-key           SSL key file path
    -A, --ssl-ca            SSL CA file path for client certificate verification
    -d, --debug             Set log level (default: 7)
    -v, --version           Print the version and exit
    -h, --help              Print this text and exit
```

Read the example usage on the [wiki](https://github.com/tsl0922/ttyd/wiki/Example-Usage).

## Browser Support

Modern browsers, See [Browser Support](https://github.com/xtermjs/xterm.js#browser-support).

## Alternatives

* [Wetty](https://github.com/krishnasrinivas/wetty): [Node](https://nodejs.org) based web terminal (SSH/login)
* [GoTTY](https://github.com/yudai/gotty): [Go](https://golang.org) based web terminal
