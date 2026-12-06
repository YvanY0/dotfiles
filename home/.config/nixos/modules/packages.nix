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
      go
      google-chrome
      gsettings-desktop-schemas
      gvfs
      gum
      herdr
      hyperfine
      jq
      just
      kubernetes-helm
      lazygit
      llvm
      luarocks
      navi
      nautilus
      neovim
      nix-tree
      nodejs
      nushell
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
      sushi
      tealdeer
      tokei
      tree-sitter
      typst
      uv
      vim
      vivid
      wget
      wl-clipboard
      yaegi
      yazi
      yq-go
      zoxide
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
    ]);

  environment.extraOutputsToInstall = [ "dev" ];

  environment.variables.PKG_CONFIG_PATH = lib.makeSearchPath "lib/pkgconfig" [
    pkgs.openssl.dev
  ];
}
