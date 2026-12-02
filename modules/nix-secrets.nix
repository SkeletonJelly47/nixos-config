{
  den,
  inputs,
  ...
}: {
  flake-file.inputs.nix-secrets = {
    url = "git+https://codeberg.org/unnamed-systems/nix-secrets";
  };

  den.aspects.secret-management.nixos = {
    imports = [inputs.nix-secrets.nixosModules.default];

    security.nix-secrets = {
      enable = true;
    };
  };
}
