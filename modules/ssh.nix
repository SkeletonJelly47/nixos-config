{den, ...}: {
  den.aspects.ssh-server = {
    nixos = {
      services.openssh = {
        enable = true;
        openFirewall = true;
        settings = {
          PasswordAuthentication = false;
          PermitRootLogin = "no";
          MaxAuthTries = 3;
          # PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
        };
      };
    };
  };

  den.aspects.ssh-client = {
    nixos = {
      host,
      user,
      ...
    }: {
      # programs.ssh
    };
  };
}
