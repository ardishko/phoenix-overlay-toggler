{
  lib,
  rustPlatform,
}:

rustPlatform.buildRustPackage {
  pname = "phoenix-overlay-toggler";
  inherit ((lib.importTOML ./Cargo.toml).package) version;

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./Cargo.toml
      ./Cargo.lock
      ./src
    ];
  };

  cargoLock.lockFile = ./Cargo.lock;

  meta = {
    description = "Lock, unlock or toggle the Phoenix in-game overlay from a key binding";
    platforms = lib.platforms.linux;
    mainProgram = "phoenix-overlay-toggler";
  };
}
