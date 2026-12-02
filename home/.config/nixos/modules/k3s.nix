{ pkgs, ... }:

let
  manifest = repo: version: name: {
    source = builtins.fetchurl "https://github.com/kubevirt/${repo}/releases/download/${version}/${name}.yaml";
  };
  kubevirtManifest = manifest "kubevirt" "v1.10.0";
  cdiManifest = manifest "containerized-data-importer" "v1.66.1";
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
      kubevirt-operator = kubevirtManifest "kubevirt-operator";
      kubevirt-cr = kubevirtManifest "kubevirt-cr";
      cdi-operator = cdiManifest "cdi-operator";
      cdi-cr = cdiManifest "cdi-cr";
    };
  };
}
