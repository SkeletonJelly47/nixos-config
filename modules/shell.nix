{den, ...}: {
  den.aspects.shell-alias.nixos = {user, ...}: {
    environment.shellAliases = {
      cdc = "cd /home/${user.userName}/nixos-config";
      # todo: move to own aspect alongside cpucpower package
      sperf = "sudo cpupower frequency-set -g performance";
    };
  };
}
