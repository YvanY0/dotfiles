{ pkgs, ... }:

let
  tackInputs = import ../.tack;
  llmAgentsPkgs = pkgs.unstable.extend tackInputs.llm-agents.overlays.shared-nixpkgs;
  llmAgents = llmAgentsPkgs.llm-agents;
in
{
  imports = [ tackInputs.rex.nixosModules.default ];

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
