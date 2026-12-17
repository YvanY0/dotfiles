{ pkgs, lib, ... }:

let
  tackInputs = import ../.tack;

  magpieSource = tackInputs.magpie;
  magpie = pkgs.callPackage "${magpieSource}/nix/package.nix" {
    sources = builtins.fromJSON (builtins.readFile "${magpieSource}/nix/sources.json");
  };

  guisuSource = tackInputs.guisu;
  guisu = pkgs.callPackage "${guisuSource}/nix/package.nix" { };

  llmAgentsPkgs = pkgs.unstable.extend tackInputs.llm-agents.overlays.shared-nixpkgs;
  orca = llmAgentsPkgs.llm-agents.orca;
in
{
  programs.clash-verge = {
    enable = true;
    package = pkgs.unstable.clash-verge-rev;
    serviceMode = true;
  };

  systemd.services.clash-verge.serviceConfig = {
    StateDirectory = "clash-verge-service";
    ReadWritePaths = [ "/var/lib/clash-verge-service" ];
  };

  programs.localsend = {
    enable = true;
    openFirewall = true;
  };

  fonts.packages = with pkgs; [
    font-awesome
    inter
    lxgw-wenkai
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
      bubblewrap
      bun
      cabal-install
      carapace
      curl
      delta
      dig
      direnv
      dmidecode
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
      hyperfine
      jq
      just
      jujutsu
      kubernetes-helm
      lazygit
      llvm
      lshw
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
      python3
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
      claude-code
      cloud-hypervisor
      codex
      firecracker
      ghostty
      herdr-core
      herdr-desktop
      jira-cli-go
      k9s
      kitty
      luciole
      mise
      opencode
      paseo
      paseo-desktop
      pi-coding-agent
      tack
    ])
    ++ [
      guisu
      orca
    ];

  environment.extraOutputsToInstall = [ "dev" ];

  environment.variables.PKG_CONFIG_PATH = lib.makeSearchPath "lib/pkgconfig" [
    pkgs.openssl.dev
  ];
}
