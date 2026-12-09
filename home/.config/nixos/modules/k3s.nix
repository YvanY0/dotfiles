{ pkgs, ... }:

let
  inputs = import ../.tack;
in
{
  environment.systemPackages = [ pkgs.unstable.kubevirt ];
  environment.variables.KUBECONFIG = "/etc/rancher/k3s/k3s.yaml";

  services.k3s = {
    enable = true;
    package = pkgs.unstable.k3s;
    extraFlags = [
      "--write-kubeconfig-group=wheel"
      "--write-kubeconfig-mode=640"
    ];
    manifests = {
      kubevirt-operator.source = inputs.kubevirt-operator;
      kubevirt-cr.source = inputs.kubevirt-cr;
      cdi-operator.source = inputs.cdi-operator;
      cdi-cr.source = inputs.cdi-cr;
    };
  };
}
