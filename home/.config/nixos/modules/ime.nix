{ pkgs, ... }:

let
  src = builtins.fetchGit {
    url = "https://github.com/Gloridust/WowType.git";
    ref = "release";
  };

  wowtype = pkgs.callPackage "${src}/nix/package.nix" { };
in
{
  i18n.inputMethod.fcitx5.addons = [ wowtype ];

  # 默认输入法组；用户目录的 ~/.config/fcitx5/profile 优先级更高
  i18n.inputMethod.fcitx5.settings.inputMethod = {
    "Groups/0" = {
      Name = "Default";
      DefaultIM = "wowtype";
      "Default Layout" = "us";
    };
    "Groups/0/Items/0" = {
      Name = "wowtype";
      Layout = "";
    };
    "Groups/0/Items/1" = {
      Name = "keyboard-us";
      Layout = "";
    };
    "GroupOrder" = {
      "0" = "Default";
    };
  };
}
