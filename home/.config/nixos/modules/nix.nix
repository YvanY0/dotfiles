{ lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    substituters = lib.mkForce [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
    ];
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  nix.channel.enable = false;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nix.nixPath = [
    "nixos-config=${toString ../configuration.nix}"
    "nixos-system=${toString ../system.nix}"
  ];

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      libxcrypt
      stdenv.cc.cc.lib
      zlib
    ];
  };

  programs.bash.shellAliases.nixos-rebuild = "nixos-rebuild -f ${toString ../system.nix}";
}
