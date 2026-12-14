{ ... }:

{
  documentation.nixos.enable = false;

  services.earlyoom.enable = true;
  services.fstrim.enable = true;
  services.fwupd.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.kmscon.enable = true;
  services.openssh.enable = true;
  services.tailscale.enable = true;

  virtualisation.podman.enable = true;
}
