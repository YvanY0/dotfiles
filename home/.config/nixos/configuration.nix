{ ... }:

let
  nixosVersions = import ./versions.nix;
  unstableNixpkgs = builtins.fetchTarball {
    url = "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/nixpkgs-unstable/nixexprs.tar.xz";
  };
in
{
  nixpkgs.overlays = [
    (final: prev: {
      unstable = import unstableNixpkgs {
        system = prev.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    })
    (final: prev: {
      # fcitx5-gtk 5.1.7 修复 GTK4 输入窗口在 GTK 4.24 下崩溃的问题
      fcitx5-gtk = prev.fcitx5-gtk.overrideAttrs (old: {
        version = "5.1.7";
        src = builtins.fetchGit {
          url = "https://github.com/fcitx/fcitx5-gtk.git";
          ref = "refs/tags/5.1.7";
        };
      });
    })
  ];

  imports = [
    /etc/nixos/hardware-configuration.nix
    ./modules/boot.nix
    ./modules/networking.nix
    ./modules/locale.nix
    ./modules/ime.nix
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/desktop.nix
    ./modules/shell.nix
    ./modules/nix.nix
    ./modules/openlogi.nix
    ./modules/services.nix
  ];

  system.stateVersion = nixosVersions.stateVersion;
}
