{ ... }:

{
  services.gnome.gnome-keyring.enable = true;
  services.kmscon.enable = true;
  services.openssh.enable = true;

  # 固件更新（BIOS/SSD/网卡等，通过 LVFS）
  services.fwupd.enable = true;

  # 内存吃紧时提前杀进程，避免整机卡死
  services.earlyoom.enable = true;

  # 定期 TRIM SSD
  services.fstrim.enable = true;

  # 不安装 NixOS Manual（避免启动器里出现 NixOS Manual 条目）
  documentation.nixos.enable = false;

  virtualisation.podman.enable = true;
}
