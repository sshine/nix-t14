{ inputs, ... }:
{
  flake.nixosModules.packages =
    {
      pkgs,
      ...
    }:
    let
      system = pkgs.stdenv.hostPlatform.system;
      llm-pkgs = inputs.llm-agents.packages.${system};
    in
    {
      environment.systemPackages = [
        pkgs.claude-code
        llm-pkgs.opencode2

        llm-pkgs.rtk
        # llm-pkgs.codex
        # llm-pkgs.zeroclaw
        # llm-pkgs.pi

        # box-pkgs.claudebox
        # box-pkgs.opencodebox
        # box-pkgs.hermesbox
      ];
    };
}
