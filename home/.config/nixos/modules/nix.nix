{ lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [ "nix-command" ];
    trusted-users = [ "@wheel" ];
    auto-optimise-store = true;
    substituters = lib.mkForce [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      "https://cache.nixos.org"
    ];
  };

  nix.channel.enable = false;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nix.nixPath = [
    "nixpkgs=${pkgs.path}"
    "nixos-config=${toString ../configuration.nix}"
    "nixos-system=${toString ../system.nix}"
  ];

  services.envfs.enable = true;

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      libxcrypt
      stdenv.cc.cc.lib
      zlib
    ];
  };
}
