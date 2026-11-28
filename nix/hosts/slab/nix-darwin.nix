{ pkgs, ... }:
{
  imports = [
    ../../modules/nix-darwin
  ];

  ids.gids.nixbld = 350;

  homebrew.enable = true;

  nix.linux-builder = {
    enable = true;
    package = pkgs.darwin.linux-builder-vz;
    systems = [
      "aarch64-linux"
      "x86_64-linux"
    ];
  };
}
