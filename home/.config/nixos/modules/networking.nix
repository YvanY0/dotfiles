{ lib, ... }:

{
  networking.firewall = {
    trustedInterfaces = [ "Mihomo" ];
    extraReversePathFilterRules = ''
      iifname { "Mihomo" } accept comment "allow Clash TUN traffic"
    '';
  };

  networking.hostName = "NixOS-HP-Z2-Mini-G5";
  networking.networkmanager.enable = true;

  services.resolved.enable = true;
  networking.nameservers = [
    "223.5.5.5"
    "119.29.29.29"
  ];
  networking.networkmanager.dns = lib.mkForce "none";
}
