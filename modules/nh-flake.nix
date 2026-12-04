{inputs, ...}: {
  flake-file.inputs.nh.url = "github:nix-community/nh";
  den.default.nixos = {
    host,
    pkgs,
    ...
  }: {
    environment = {
      systemPackages = [
        inputs.nh.packages.${host.system}.default
        pkgs.dix
      ];
    };
  };
}
