{ ... }:

{
  time.timeZone = "Asia/Shanghai";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
}
