# DO-NOT-EDIT. This file was auto-generated using github:denful/flake-file.
# Use `nix run .#write-flake` to regenerate it.
{
  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);

  inputs = {
    awww.url = "git+https://codeberg.org/LGFae/awww";
    den.url = "github:denful/den";
    flake-file.url = "github:vic/flake-file";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    import-tree.url = "github:denful/import-tree";
    mangobar.url = "github:mangowm/mangobar";
    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    nh.url = "github:nix-community/nh";
    nix-secrets.url = "git+https://codeberg.org/unnamed-systems/nix-secrets";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nvim-flake.url = "github:SkeletonJelly47/nvim-flake";
    solaar.url = "github:Svenum/Solaar-Flake/main";
    yeetmouse = {
      url = "github:SkeletonJelly47/YeetMouse/26311fcaf3b7db1e35ddd2721171b90b13f33f9a?dir=nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
