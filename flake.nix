{
  description = "Simon's NixOS configuration";

  inputs = {
    nixpkgs.url = "https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz";

    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";

    import-tree.url = "github:vic/import-tree";

    nixvim.url = "github:nix-community/nixvim";
    nixvim.inputs.nixpkgs.follows = "nixpkgs";
    nixvim.inputs.flake-parts.follows = "flake-parts";

    # rtk
    llm-agents.url = "github:numtide/llm-agents.nix";
    llm-agents.inputs.nixpkgs.follows = "nixpkgs";
    llm-agents.inputs.flake-parts.follows = "flake-parts";
    llm-agents.inputs.treefmt-nix.follows = "treefmt-nix";
    llm-agents.inputs.systems.follows = "nixvim/systems";

    # claudebox.url = "github:numtide/claudebox";
    # claudebox.inputs.nixpkgs.follows = "nixpkgs";
    # claudebox.inputs.treefmt-nix.follows = "treefmt-nix";
    # bubblebox.url = "github:nix-tools/bubblebox";
    # bubblebox.inputs.nixpkgs.follows = "nixpkgs";
    # bubblebox.inputs.flake-parts.follows = "flake-parts";
    # # bubblebox merges `import-tree ./nix // { systems = ...; }`, which import-tree
    # #40 broke by returning a module lambda. Held back until bubblebox adapts.
    # bubblebox.inputs.import-tree.url = "github:denful/import-tree/4ebb10ae17d5f1ad366e7aef5b92cb8eecf24f69";
    # bubblebox.inputs.treefmt-nix.follows = "treefmt-nix";
    # bubblebox.inputs.hermes-agent.inputs.nixpkgs.follows = "nixpkgs";
    # bubblebox.inputs.hermes-agent.inputs.flake-parts.follows = "flake-parts";

    hjem.url = "github:feel-co/hjem";
    hjem.inputs.nixpkgs.follows = "nixpkgs";

    # OpenCode TUI plugin; the repository is not a flake, only source files.
    opencode-kill-yank-plugin = {
      url = "github:sshine/opencode-kill-yank-plugin";
      flake = false;
    };

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

    lefthook-nix.url = "github:sudosubin/lefthook.nix";
    lefthook-nix.inputs.nixpkgs.follows = "nixpkgs";

    trix.url = "github:aanderse/trix";
    trix.inputs.nixpkgs.follows = "nixpkgs";

    rust-overlay.url = "github:oxalica/rust-overlay";
    rust-overlay.inputs.nixpkgs.follows = "nixpkgs";

    walltime-rs.url = "github:sshine/walltime-rs";
    walltime-rs.inputs.nixpkgs.follows = "nixpkgs";
    walltime-rs.inputs.flake-parts.follows = "flake-parts";
    walltime-rs.inputs.import-tree.follows = "import-tree";
    walltime-rs.inputs.treefmt-nix.follows = "treefmt-nix";
    walltime-rs.inputs.rust-overlay.follows = "rust-overlay";

    hashpinner.url = "github:sshine/hashpinner";
    hashpinner.inputs.nixpkgs.follows = "nixpkgs";
    hashpinner.inputs.flake-parts.follows = "flake-parts";
    hashpinner.inputs.import-tree.follows = "import-tree";
    hashpinner.inputs.treefmt-nix.follows = "treefmt-nix";
    hashpinner.inputs.rust-overlay.follows = "rust-overlay";
    hashpinner.inputs.devshell.follows = "glimt/crate2nix/devshell";
    hashpinner.inputs.hk-nix.inputs.hk.inputs.flake-utils.follows = "glimt/nix-appimage/flake-utils";

    glimt.url = "github:sshine/glimt";
    glimt.inputs.nixpkgs.follows = "nixpkgs";
    glimt.inputs.flake-parts.follows = "flake-parts";
    glimt.inputs.import-tree.follows = "import-tree";
    glimt.inputs.dendritic-base.inputs.devshell.follows = "glimt/crate2nix/devshell";
    glimt.inputs.crate2nix.inputs.cachix.inputs.git-hooks.inputs.gitignore.follows =
      "glimt/crate2nix/pre-commit-hooks/gitignore";

    irciii.url = "github:sshine/irciii";
    irciii.inputs.nixpkgs.follows = "nixpkgs";
    irciii.inputs.flake-parts.follows = "flake-parts";
    irciii.inputs.import-tree.follows = "import-tree";
    irciii.inputs.treefmt-nix.follows = "treefmt-nix";
    irciii.inputs.rust-overlay.follows = "rust-overlay";

    agency-manager.url = "github:sshine/agency-manager";
    agency-manager.inputs.nixpkgs.follows = "nixpkgs";
    agency-manager.inputs.flake-parts.follows = "flake-parts";
    agency-manager.inputs.import-tree.follows = "import-tree";
    agency-manager.inputs.treefmt-nix.follows = "treefmt-nix";
    agency-manager.inputs.rust-overlay.follows = "rust-overlay";

    # Kokoro-82M text-to-speech, vendored in the skills repository. The repo
    # is private, so the flake input goes over SSH; `dir` selects the skill's
    # flake inside it.
    kokoro-speak.url = "git+ssh://git@github.com/sshine/skills?dir=kokoro-speak";
    kokoro-speak.inputs.nixpkgs.follows = "nixpkgs";
    kokoro-speak.inputs.flake-parts.follows = "flake-parts";
  };

  outputs =
    {
      self,
      flake-parts,
      import-tree,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } (import-tree ./modules);
}
