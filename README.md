# phoenix-overlay-toggler

Lock, unlock or toggle the Phoenix in-game overlay from a key binding, for compositors without a global-shortcuts portal. It talks to the client's local RPC socket.

```sh
phoenix-overlay-toggler unlock   # or: lock, toggle, watch [GAME_PID]
phoenix-overlay-toggler serve    # the background part as a service (see below)
```

Without a PID it targets the game the overlay last opened for, read from the client's log. The client accepts only a few new RPC connections per application at once, then one every 30 seconds, so the first command keeps its connection open in a background process and later ones go through it; it exits when the client does. `serve` runs that background part in the foreground for a service manager instead: it connects whenever the client runs, and meanwhile answers commands with an error. `phoenix-overlay-toggler` with no arguments prints the full usage.

## Install

For NixOS: With [sunbird-nix](https://github.com/ardishko/sunbird-nix), set `programs.sunbird.overlayLock.enable = true`: it installs the command and runs `serve` as a user service.

Releases carry a static x86_64 Linux binary with no runtime dependencies, so it needs no local building. To build from source instead:

```sh
nix build .          # or .#static for the release build
cargo build --release
```

## Releases

`.github/workflows/build.yml` builds and tests every push. On the default branch, when the version in `Cargo.toml` has no release yet, it publishes `v<version>` with the static binary and its SHA-256. To release, bump the version and push.
