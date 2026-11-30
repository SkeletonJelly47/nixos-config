{
  den,
  inputs,
  ...
}: {
  # todo: use native nixos 26.11 module
  flake-file.inputs.solaar = {host, ...}: {
    url = "github:Svenum/Solaar-Flake/main";
  };

  den.aspects.solaar.nixos = {
    imports = [inputs.solaar.nixosModules.default];

    services.solaar = {
      enable = true;
    };
  };
}
