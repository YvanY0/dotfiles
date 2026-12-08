{ pkgs, lib, ... }:

let
  guisuSource = builtins.fetchTarball "https://github.com/YvanY0/guisu/archive/refs/heads/main.tar.gz";
  guisu = (import "${guisuSource}/default.nix" { inherit pkgs; }).guisu;

  magpieSource = builtins.fetchTarball "https://github.com/yetone/magpie-releases/archive/refs/heads/main.tar.gz";
  magpie = pkgs.callPackage "${magpieSource}/nix/package.nix" {
    sources = builtins.fromJSON (builtins.readFile "${magpieSource}/nix/sources.json");
  };
in
{
  programs.clash-verge = {
    enable = true;
    package = pkgs.unstable.clash-verge-rev;
    serviceMode = true;
  };

  # 上游 unit 的 ProtectSystem=strict 导致 service 无法写状态目录
  systemd.services.clash-verge.serviceConfig = {
    StateDirectory = "clash-verge-service";
    ReadWritePaths = [ "/var/lib/clash-verge-service" ];
  };

  fonts.packages = with pkgs; [
    font-awesome
    inter
    maple-mono.NF-CN
    monaspace
    nerd-fonts.im-writing
    nerd-fonts.symbols-only
    sarasa-gothic
  ];

  environment.systemPackages =
    (with pkgs; [
      age
      bat
      bottom
      bun
      cabal-install
      carapace
      curl
      delta
      dig
      direnv
      dust
      duf
      eza
      fastfetch
      fd
      featherpad
      fzf
      gcc
      gh
      ghc
      gitFull
      git-lfs
      gitui
      glab
      glow
      gnumake
      go
      google-chrome
      gsettings-desktop-schemas
      gum
      herdr
      hyperfine
      jq
      just
      jujutsu
      kubernetes-helm
      lazygit
      llvm
      luarocks
      magpie
      navi
      neovim
      nix-tree
      nodejs
      nushell
      mpv
      openssl
      pinentry-curses
      pkg-config
      podman-compose
      poppler
      prek
      prettier
      protobuf
      rbw
      ripgrep
      rtk
      rustup
      sheldon
      sshpass
      starship
      swayimg
      tealdeer
      tokei
      tree-sitter
      typst
      uv
      vivid
      wget
      wl-clipboard
      yaegi
      yazi
      yq-go
      zoxide
      zathura
      zsh
    ])
    ++ (with pkgs.unstable; [
      cloud-hypervisor
      firecracker
      ghostty
      gui-for-singbox
      k9s
      kitty
      mise
      pi-coding-agent
      sing-box
    ])
    ++ [ guisu ];

  environment.extraOutputsToInstall = [ "dev" ];

  environment.variables.PKG_CONFIG_PATH = lib.makeSearchPath "lib/pkgconfig" [
    pkgs.openssl.dev
  ];
}
