{ pkgs, ... }:

let
  src = builtins.fetchGit {
    url = "https://github.com/Gloridust/WowType.git";
    ref = "release";
  };

  wowtype = pkgs.callPackage "${src}/nix/package.nix" { };
in
{
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
  };

  i18n.inputMethod.fcitx5 = {
    addons = [ wowtype ];
    waylandFrontend = true;
  };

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
    "GroupOrder" = {
      "0" = "Default";
    };
  };
}
