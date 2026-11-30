{den, ...}: {
  den.aspects.ssh-server = {
    nixos = {
      services.openssh = {
        enable = true;
        openFirewall = true;
        settings = {
          PasswordAuthentication = false;
          PermitRootLogin = "no";
          # MaxAuthTries = 3;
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
      # todo: parametrize host name
      programs.ssh.extraConfig = ''
        Host nas
          Hostname 192.168.1.117
          Port 22
          User mikko-nas
          IdentityFile ~/.ssh/kone-nas
      '';
    };
  };
}
