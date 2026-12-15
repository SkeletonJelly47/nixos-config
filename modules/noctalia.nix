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

      provides.to-users.hjem = {
        imports = [inputs.umbriel.hjemModules.default];
        programs.umbriel = {
          enable = true;
          settings.general.autostart = ["noctalia"];
        };
      };
    };

    luciole = {
      nixos = {
        imports = [inputs.luciole.nixosModules.default];
        services.gvfs.enable = true;
        programs.luciole.enable = true;

        # todo: as file picker https://docs.noctalia.dev/luciole/file-picker/?section=file-picker-on-nixos#file-picker-on-nixos
      };

      provides.to-users.hjem = {
        imports = [inputs.luciole.hjemModules.default];

        programs.luciole = {
          enable = true;
          settings = {
            browser = {
              remember_folder_views = true;
              single_click_location_edit = true;
              switch_to_new_tab = false;
              restore_last_window = true;
              typing_mode = "filter";
              expandable_folders = true;
              chooser_start_folder = "last";
            };
          };
        };
      };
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
