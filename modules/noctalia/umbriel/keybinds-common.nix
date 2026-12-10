{den, ...}: {
  den.aspects.common-keybinds = {
    # todo: should include to a user, instead via host -> provides.to-users?
    provides.to-users.hjem = {
      programs.umbriel = {
        settings = {
          general.autostart = ["noctalia"];
          layout.gap = 5;
          keybinds = {
            "Mod+Return" = {
              action = "spawn kitty";
              repeat = false;
            };
            "Mod+Q" = {
              action = "window-close";
              repeat = false;
            };
            "Mod" = "spawn noctalia msg panel-toggle launcher";
          };
        };
      };
    };
  };
}
