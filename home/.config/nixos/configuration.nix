{ ... }:

let
  nixosVersions = import ./versions.nix;
  unstableNixpkgs = builtins.fetchTarball {
    url = "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/nixpkgs-unstable/nixexprs.tar.zst";
  };
in
{
  xdg.directories.enable = true;

  nixpkgs.overlays = [
    (final: prev: {
      unstable = import unstableNixpkgs {
        system = prev.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    })
  ];

  imports = [
    /etc/nixos/hardware-configuration.nix
    ./modules/boot.nix
    ./modules/desktop.nix
    ./modules/ime.nix
    ./modules/k3s.nix
    ./modules/locale.nix
    ./modules/networking.nix
    ./modules/nix.nix
    ./modules/packages.nix
    ./modules/services.nix
    ./modules/shell.nix
    ./modules/users.nix
  ];

  system.stateVersion = nixosVersions.stateVersion;
}
