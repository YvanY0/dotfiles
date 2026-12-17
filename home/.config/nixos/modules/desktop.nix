{
  config,
  lib,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    (papirus-nord.override { accent = "frostblue1"; })
    nordzy-cursor-theme
  ];

  environment.sessionVariables = {
    XCURSOR_THEME = "Nordzy-cursors";
    XCURSOR_SIZE = "24";
  };

  programs.dconf = {
    enable = true;
    profiles.user.databases = [
      {
        settings = {
          "org/gnome/desktop/interface" = {
            cursor-theme = "Nordzy-cursors";
            cursor-size = lib.gvariant.mkInt32 24;
          };
        };
      }
    ];
  };

  services.gvfs.enable = true;

  xdg.portal = {
    extraPortals = [
      pkgs.unstable.luciole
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
      appearance.hide_logo = lib.mkDefault true;
    };
    cursorTheme = {
      package = lib.mkDefault pkgs.nordzy-cursor-theme;
      name = lib.mkDefault "Nordzy-cursors";
    };
  };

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

  systemd.sleep.settings.Sleep = {
    AllowSuspend = "no";
    AllowHibernation = "no";
    AllowSuspendThenHibernate = "no";
    AllowHybridSleep = "no";
  };

  systemd.targets = {
    sleep.enable = false;
    suspend.enable = false;
    hibernate.enable = false;
    hybrid-sleep.enable = false;
    suspend-then-hibernate.enable = false;
  };

  services.logind.settings.Login = {
    HandleSuspendKey = "ignore";
    HandleHibernateKey = "ignore";
    IdleAction = "ignore";
  };
}
