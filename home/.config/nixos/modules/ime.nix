{ config, lib, pkgs, ... }:

let
  src = builtins.fetchGit {
    url = "https://github.com/Gloridust/WowType.git";
    ref = "release";
  };

  wowtype = pkgs.callPackage "${src}/nix/package.nix" { };

  # 去掉启动器里用不到 Fcitx 5 配置界面：
  # - withConfigtool = false：不再打包 configtool（不含 Fcitx 5 Migration / Keyboard layout viewer）
  # - 再删掉核心包自带的 Fcitx 5 Configuration 入口
  fcitx5Clean = pkgs.runCommand "fcitx5-with-addons-clean" { } ''
    cp -r --reflink=auto ${fcitx5WithAddons} $out
    chmod -R u+w $out
    rm -f $out/share/applications/fcitx5-configtool.desktop
  '';

  fcitx5WithAddons = pkgs.qt6Packages.fcitx5-with-addons.override {
    inherit (config.i18n.inputMethod.fcitx5) addons;
    withConfigtool = false;
  };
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

  i18n.inputMethod.package = lib.mkForce fcitx5Clean;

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
