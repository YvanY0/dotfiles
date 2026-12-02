{ ... }:

{
  services.gnome.gnome-keyring.enable = true;
  services.kmscon.enable = true;
  services.openssh.enable = true;

  virtualisation.podman.enable = true;
}
