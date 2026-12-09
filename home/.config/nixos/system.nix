let
  inputs = import ./.tack;
in
import "${inputs.nixpkgs-stable}/nixos" {
  configuration.imports = [ ./configuration.nix ];
}
