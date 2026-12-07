{
  den,
  inputs,
  ...
}: {
  flake-file.inputs = {
    umbriel.url = "github:noctalia-dev/umbriel";
    luciole.url = "github:noctalia-dev/luciole";
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  den.aspects.noctalia = {
    shell = {
      nixos = {
        programs.noctalia = {
          enable = true;
          recommendedServices.enable = true;
          systemd.enable = true;
          # launch_apps_as_systemd_services ?
        };

        # todo: noctalia config, toml or hjem?

        nix.settings = {
          extra-substituters = ["https://noctalia.cachix.org"];
          extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
        };
      };
    };

    umbriel = {host, ...}: {
      nixos = {
        imports = [inputs.umbriel.nixosModules.default];
        programs.umbriel.enable = true;
      };

      provides.to-users.hjem =
        # todo: Use nix syntax, so keybinds/monitor settings can be seperated into own aspects
        let
          umbriel-config =
            if host.name == "kone"
            then ./umbriel-config/config.toml
            else ./umbriel-config/config-laptop.toml;
        in {
          files.".config/umbriel/config.toml".source = umbriel-config;
        };
      # imports = [inputs.umbriel.hjemModules.default];

      # programs.umbriel = {
      #   enable = true;
      #   settings = {
      #     general.autostart = ["noctalia"];
      #     layout.gap = 5;
      #     input.keyboard = {
      #       numlock_toggle = true;
      #       layout = "fi";
      #     };

      #     keybinds = {
      #       "Mod+Return" = "spawn kitty";
      #       "Mod+Q" = "window-close";
      #       "Mod" = "spawn noctalia msg panel-toggle launcher";
      #     };
      #   };
      # };
    };

    luciole.nixos = {
      imports = [inputs.luciole.nixosModules.default];
      programs.luciole.enable = true;
      services.gvfs.enable = true;

      # todo: as file picker https://docs.noctalia.dev/luciole/file-picker/?section=file-picker-on-nixos#file-picker-on-nixos
    };

    noctalia-greeter.nixos = {pkgs, ...}: {
      imports = [inputs.noctalia-greeter.nixosModules.default];

      services.displayManager.noctalia-greeter = {
        enable = true;
        settings = {
          cursor = {
            theme = "Bibata-Modern-Ice";
            size = 24;
            path = pkgs.bibata-cursors;
          };
        };
      };
    };
  };
}
