{ lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    substituters = lib.mkForce [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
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

  services.envfs.enable = true;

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
