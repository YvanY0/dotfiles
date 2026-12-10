{
  config,
  lib,
  pkgs,
  ...
}:

let
  inputs = import ../.tack;
  lucioleModule = (import "${inputs.luciole}" { }).nixosModule;
  luciolePackage = (import "${inputs.luciole}" { }).package;
in
{
  imports = [ lucioleModule ];

  environment.systemPackages = with pkgs; [
    (papirus-nord.override { accent = "frostblue1"; })
  ];

  programs.luciole.enable = true;

  services.gvfs.enable = true;

  # Luciole serves the FileChooser portal; other interfaces stay on GNOME/GTK.
  xdg.portal = {
    extraPortals = [
      luciolePackage
      pkgs.xdg-desktop-portal-gtk
    ];
    config.niri = lib.mkForce {
      default = [
        "gnome"
        "gtk"
      ];
      "org.freedesktop.impl.portal.Access" = "gtk";
      "org.freedesktop.impl.portal.FileChooser" = [
        "luciole"
        "gtk"
      ];
      "org.freedesktop.impl.portal.Notification" = "gtk";
      "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
    };
  };

  xdg.mime.defaultApplications = {
    "application/pdf" = "org.pwmt.zathura-pdf-mupdf.desktop";
    "image/*" = "swayimg.desktop";
    "inode/directory" = "dev.noctalia.luciole.desktop";
    "text/plain" = "org.gnome.TextEditor.desktop";
    "video/*" = "mpv.desktop";
  };

  programs.niri = {
    enable = true;
    package = pkgs.niri;
    useNautilus = false;
  };

  services.displayManager.noctalia-greeter = {
    enable = lib.mkDefault true;
    package = pkgs.unstable.noctalia-greeter;
    settings = {
      cursor.size = lib.mkDefault 24;
      keyboard.layout = lib.mkDefault "us";
    };
    cursorTheme = {
      package = lib.mkDefault pkgs.bibata-cursors;
      name = lib.mkDefault "Bibata-Modern-Ice";
    };
  };

  services.greetd.settings.default_session.command = lib.mkForce (
    "${lib.getExe' pkgs.coreutils "env"} "
    + "XDG_DATA_DIRS=${config.services.displayManager.sessionData.desktops}/share "
    + "${config.services.displayManager.noctalia-greeter.package}/bin/noctalia-greeter-session"
  );

  programs.openlogi.enable = true;

  hardware.bluetooth.enable = lib.mkDefault true;
  services.upower.enable = lib.mkDefault true;

  hardware.i2c.enable = lib.mkDefault true;
  services.power-profiles-daemon.enable = lib.mkIf (!config.services.tuned.enable) (
    lib.mkDefault true
  );

  programs.noctalia = {
    enable = true;
    package = pkgs.unstable.noctalia;
  };
}
