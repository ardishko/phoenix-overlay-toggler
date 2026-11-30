{
  description = "Lock, unlock or toggle the Phoenix in-game overlay from a key binding";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = {
        default = pkgs.callPackage ./package.nix { };
        # Fully static (musl), no runtime dependencies: what releases ship.
        static = pkgs.pkgsStatic.callPackage ./package.nix { };
      };

      formatter.${system} = pkgs.nixfmt;
    };
}
