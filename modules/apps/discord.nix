{den, ...}: {
  den.aspects.discord.nixos = {pkgs, ...}: {
    # todo: switch back to stable once this is resolved: https://github.com/NixOS/nixpkgs/issues/587050
    environment.systemPackages = with pkgs; [unstable.discord];
  };
}
