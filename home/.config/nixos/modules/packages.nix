{ pkgs, lib, ... }:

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

  fonts.packages = with pkgs.unstable; [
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
      cabal-install
      curl
      dig
      duf
      eza
      gcc
      ghc
      gitFull
      git-lfs
      gitui
      go
      google-chrome
      gsettings-desktop-schemas
      jq
      kubernetes-helm
      llvm
      luarocks
      navi
      nodejs
      openssl
      pinentry-curses
      pkg-config
      podman-compose
      poppler
      rbw
      rustup
      sheldon
      sing-box
      sshpass
      vim
      vivid
      wget
      wl-clipboard
      yaegi
      zsh
    ])
    ++ (with pkgs.unstable; [
      bottom
      bun
      carapace
      cloud-hypervisor
      delta
      direnv
      fastfetch
      fd
      firecracker
      fzf
      gh
      glab
      glow
      gum
      ghostty
      gui-for-singbox
      herdr
      hyperfine
      just
      k9s
      kitty
      lazygit
      mise
      neovim
      nix-tree
      nushell
      pi-coding-agent
      prek
      prettier
      protobuf
      ripgrep
      rtk
      starship
      tealdeer
      tokei
      tree-sitter
      typst
      uv
      yazi
      yq-go
      zoxide
    ]);

  environment.extraOutputsToInstall = [ "dev" ];

  environment.variables.PKG_CONFIG_PATH = lib.makeSearchPath "lib/pkgconfig" [
    pkgs.openssl.dev
  ];
}
