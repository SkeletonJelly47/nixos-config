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

      # Remove once upgraded to 26.11: https://github.com/nix-community/nh/issues/874
      variables.NH_NO_SYSTEMD_RUN = 1;
    };
  };
}
