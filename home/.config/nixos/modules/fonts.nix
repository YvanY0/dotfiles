{ pkgs, ... }:

{
  fonts.enableDefaultPackages = false;

  fonts.packages = with pkgs; [
    font-awesome
    inter
    lxgw-wenkai
    maple-mono.NF-CN
    monaspace
    nerd-fonts.im-writing
    nerd-fonts.symbols-only
    sarasa-gothic
    source-han-serif
    twitter-color-emoji
  ];

  # NixOS 默认 subpixel.rgba = "none"，Chromium 会据此关闭 RGB 亚像素渲染。
  fonts.fontconfig = {
    antialias = true;

    hinting = {
      enable = true;
      autohint = false;
      style = "slight";
    };

    subpixel = {
      rgba = "rgb";
      lcdfilter = "default";
    };

    defaultFonts = {
      sansSerif = [
        "Sarasa UI SC"
        "Inter"
      ];
      serif = [
        "Source Han Serif SC"
        "LXGW WenKai"
      ];
      monospace = [
        "Sarasa Mono SC"
        "Maple Mono NF CN"
      ];
      emoji = [ "Twitter Color Emoji" ];
    };
  };
}
