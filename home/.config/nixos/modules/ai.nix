{ pkgs, ... }:

let
  tackInputs = import ../.tack;
  llmAgentsPkgs = pkgs.unstable.extend tackInputs.llm-agents.overlays.shared-nixpkgs;
  llmAgents = llmAgentsPkgs.llm-agents;
in
{
  imports = [ tackInputs.rex.nixosModules.default ];

  nix.settings = {
    extra-substituters = [ "https://cache.numtide.com" ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };

  environment.systemPackages = with llmAgents; [
    claude-code
    codex
    grok
    herdr-app
    herdr-core
    opencode
    orca
    paseo
    paseo-desktop
    pi
    rtk
  ];

  services.rex.enable = true;
}
