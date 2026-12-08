{ pkgs, lib, ... }:

let
  magpieSource = builtins.fetchTarball "https://github.com/yetone/magpie-releases/archive/refs/heads/main.tar.gz";
  magpie = pkgs.callPackage "${magpieSource}/nix/package.nix" {
    sources = builtins.fromJSON (builtins.readFile "${magpieSource}/nix/sources.json");
  };

  guisu = pkgs.stdenv.mkDerivation {
    pname = "guisu";
    version = "latest";
    src = pkgs.fetchurl {
      url = "https://github.com/YvanY0/guisu/releases/latest/download/guisu-x86_64-unknown-linux-gnu.tar.xz";
      sha256 = "sha256-WvCHRHCJfJQlqPLk6ieZIec+WzEvayCb6ZAfM0bUiaQ=";
    };
    sourceRoot = "guisu-x86_64-unknown-linux-gnu";
    nativeBuildInputs = [ pkgs.autoPatchelfHook ];
    buildInputs = [ pkgs.openssl pkgs.zlib pkgs.stdenv.cc.cc.lib ];
    dontConfigure = true;
    dontBuild = true;
    installPhase = ''
      install -Dm755 guisu $out/bin/guisu
    '';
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
      fzf
      gcc
      gh
      ghc
      gitFull
      git-lfs
      gitui
      glab
      glow
      gnome-text-editor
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
      zed-editor
      zsh
    ])
    ++ (with pkgs.unstable; [
      clashtui
      cloud-hypervisor
      firecracker
      ghostty
      k9s
      kitty
      mise
      pi-coding-agent
    ])
    ++ [ guisu ];

  environment.extraOutputsToInstall = [ "dev" ];

  environment.variables.PKG_CONFIG_PATH = lib.makeSearchPath "lib/pkgconfig" [
    pkgs.openssl.dev
  ];
}
