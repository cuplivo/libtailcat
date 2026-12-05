## 0.8.0

* The native library is built from [Tailcat v0.8.0](https://github.com/tailscale/tailcat/releases/tag/v0.8.0)
  (upstream commit `b9491c13c639`) with Go 1.27.4. The C ABI is unchanged.
* The package version now tracks the pinned Tailcat release: `libtailcat 0.8.0`
  wraps `tailcat 0.8.0`. The previous `1.1.0` was a fork pin that tracked
  Tailcat `main`; the Dart API is unchanged, so this is a numbering change,
  not an API change.
* The native libraries are built from this pin by the fork's CI and published
  as `native-b9491c13c639-1`; the build hook downloads and verifies them by
  default.
* Includes the fixes from the 1.1.0 pin (zero-capacity UDP reads, UDP
  idle-timeout overflow, connection addresses kept after half close, server
  stability when a client resets first, TIME_WAIT shortened to 5s, DERP-map
  null tolerance, and netcheck socket cleanup) and upstream libtailcat
  1.0.2's packaging and binding-documentation updates.

## 1.1.0

* Update the pinned Tailcat to upstream commit `7dda98775372` (Go 1.27.4,
  C ABI version 1). The C header change is documentation only: a
  zero-capacity UDP read now consumes one datagram.
* The build now takes upstream's current feature tags, which enables
  `useproxy` (needed for sandboxed and proxied environments).
* Upstream fixes included in this pin: zero-capacity UDP reads,
  UDP idle-timeout overflow, connection addresses kept after half close,
  server stability when a client resets first, TIME_WAIT shortened to 5s,
  DERP-map null tolerance, and netcheck socket cleanup.
* Prebuilt libraries for all 11 release targets are published as
  `native-7dda98775372-1`; the build hook downloads and verifies them by
  default.

## 1.0.2

* The native library is built from [Tailcat v0.8.0](https://github.com/tailscale/tailcat/releases/tag/v0.8.0)
  (upstream commit `b9491c13c639`) with Go 1.27.4. The C ABI is unchanged.
* `TailcatServer.close` and `TailcatClient.close` could hang after a few
  hundred recent short connections. Closed TCP connections now linger for
  5 seconds instead of 60, so new connections that reuse a recent port also
  stall far less often.
* A DERP map from `derpMapUrl` with a `null` region or node crashed the
  library; such entries are now ignored.
* A server's address could carry fewer than two relays, or none, when a
  region's node list started with STUN-only nodes.
* No API changes.

## 1.0.1

* Windows: a listener waiting a second or more for a connection, or a socket
  waiting as long for data, could fail with a `TailcatTimeoutException`; the
  listener closed and the socket stopped reading or writing. Fixed.
* No API changes.

## 1.0.0

First release: Dart bindings for [Tailcat](https://github.com/tailscale/tailcat)
through its C library, built from upstream commit `e00cdde6ff78` (C ABI
version 1).

* `TailcatServer` and `TailcatClient`: point-to-point WireGuard tunnels over
  Tailscale's relays and NAT traversal, with no account and no control plane.
* `TailcatSocket` and `TailcatServerSocket` implement `dart:io`'s `Socket` and
  `ServerSocket`, so `HttpServer.listenOn`, `HttpClient.connectionFactory` and
  WebSockets work over a tunnel.
* `TailcatDatagramSocket` and `TailcatDatagramListener` for UDP flows.
* `TailcatKeys` for persistent identities; servers can admit only listed
  client keys (`allowedClients`, `allowClient`).
* `TailcatClient.ping` measures relay latency; `discoPing` reports whether
  the path is direct or relayed.
* Addresses and keys are redacting `TailcatSecret`s; failures are a sealed
  `TailcatException` hierarchy.
* The native library is a code asset: downloaded and verified by the build
  hook by default, or supplied or built from source through user-defines.
* macOS, Linux, Windows, Android and iOS.
