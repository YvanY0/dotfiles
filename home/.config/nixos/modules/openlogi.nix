{ pkgs, ... }:

{
  programs.openlogi = {
    enable = true;
    package = pkgs.unstable.openlogi;
  };
}
