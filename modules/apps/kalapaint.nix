{den, ...}: {
  den.aspects.kalapaint.nixos = {pkgs, ...}: {
    environment.systemPackages = [
      (pkgs.callPackage ../../pkgs/kalapaint-package.nix {})
    ];
  };
}
