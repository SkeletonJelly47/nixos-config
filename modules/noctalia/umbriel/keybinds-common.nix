{den, ...}: {
  den.aspects.keybinds-common = {
    # todo: should include to a user, instead via host -> provides.to-users?
    provides.to-users.hjem = {
      programs.umbriel = {
        settings = {
          keybinds = {
            # Applications and session
            "Mod+Return" = {
              action = "spawn kitty";
              repeat = false;
            };
            "Mod+Q" = {
              action = "window-close";
              repeat = false;
            };
            "Mod" = "spawn noctalia msg panel-toggle launcher";
            "Mod+Escape" = "session-quit";
            "Mod+Shift+Escape" = {
              action = "shortcuts-inhibit-toggle";
              allow_when_inhibited = true;
              repeat = false;
            };

            # Focus and movement
            "Mod+Left" = "window-focus-left";
            "Mod+Down" = "window-focus-down";
            "Mod+Up" = "window-focus-up";
            "Mod+Right" = "window-focus-right";
            "Mod+H" = "window-focus-left";
            "Mod+J" = "window-focus-down";
            "Mod+K" = "window-focus-up";
            "Mod+L" = "window-focus-right";
            "Mod+F1" = "window-focus-next";
            "Mod+Shift+Left" = "column-move-left";
            "Mod+Shift+Down" = "window-move-down";
            "Mod+Shift+Up" = "window-move-up";
            "Mod+Shift+Right" = "column-move-right";

            # Window state and layout
            "Mod+T" = {
              action = "window-toggle-floating";
              repeat = false;
            };
            "Mod+Shift+T" = {
              action = "window-focus-switch-floating";
              repeat = false;
            };
            "Mod+P" = {
              action = "window-toggle-pinned";
              repeat = false;
            };
            "Mod+M" = {
              action = "window-toggle-maximize-to-edges";
              repeat = false;
            };
            "Mod+F" = {
              action = "window-toggle-windowed-fullscreen";
              repeat = false;
            };
            "Mod+Shift+F" = {
              action = "window-toggle-fullscreen";
              repeat = false;
            };
            "Mod+Ctrl+F" = {
              action = "window-toggle-maximize";
              repeat = false;
            };
            "Mod+R" = "window-cycle-primary-extent";
            "Mod+Shift+R" = "window-cycle-primary-extent-back";
            "Mod+Minus" = "window-modify-primary-extent -0.02";
            "Mod+Equal" = "window-modify-primary-extent +0.02";
            "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
            "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
            "Mod+Comma" = "window-consume-left";
            "Mod+Period" = "window-consume-right";
            "Mod+Ctrl+Comma" = "window-consume-from-left";
            "Mod+Ctrl+Period" = "window-consume-from-right";
            # Needs layout.mode = "dwindle".
            # "Mod+Alt+T" = "layout-toggle-split";
            "Mod+W" = {
              action = "column-toggle-tabbed";
              repeat = false;
            };
            "Mod+Alt+Right" = "column-focus-tab-next";
            "Mod+Alt+Left" = "column-focus-tab-previous";
            "Mod+WheelUp" = "window-focus-left";
            "Mod+WheelDown" = "window-focus-right";
            "Mod+Shift+WheelUp" = "workspace-previous";
            "Mod+Shift+WheelDown" = "workspace-next";
            # Magnify the output under the pointer, following it.
            "Mod+Ctrl+WheelUp" = "zoom-in";
            "Mod+Ctrl+WheelDown" = "zoom-out";
            "Mod+O" = {
              action = "overview-toggle";
              repeat = false;
            };

            # Workspaces
            # Move the whole workspace, retaining its name, layout, and windows.
            # "Mod+Ctrl+Page_Down" = "workspace-move-to-output-next"
            # "Mod+Ctrl+Page_Up" = "workspace-move-to-output-previous"
            # "Mod+Ctrl+W" = "workspace-move-to-output current WEB --output DP-1"
            # Swap the active workspace's windows with workspace 3, keeping their layout. Names stay in place.
            # "Mod+Ctrl+3" = "workspace-swap 3"
            "Mod+1" = "workspace-switch 1 --create";
            "Mod+2" = "workspace-switch 2 --create";
            "Mod+3" = "workspace-switch 3 --create";
            "Mod+4" = "workspace-switch 4 --create";
            "Mod+5" = "workspace-switch 5 --create";
            "Mod+6" = "workspace-switch 6 --create";
            "Mod+7" = "workspace-switch 7 --create";
            "Mod+8" = "workspace-switch 8 --create";
            "Mod+9" = "workspace-switch 9 --create";
            "Mod+Shift+1" = "window-move-to-workspace 1 --create";
            "Mod+Shift+2" = "window-move-to-workspace 2 --create";
            "Mod+Shift+3" = "window-move-to-workspace 3 --create";
            "Mod+Shift+4" = "window-move-to-workspace 4 --create";
            "Mod+Shift+5" = "window-move-to-workspace 5 --create";
            "Mod+Shift+6" = "window-move-to-workspace 6 --create";
            "Mod+Shift+7" = "window-move-to-workspace 7 --create";
            "Mod+Shift+8" = "window-move-to-workspace 8 --create";
            "Mod+Shift+9" = "window-move-to-workspace 9 --create";

            # Scratchpad
            "Mod+Shift+Space" = {
              action = "window-move-to-scratchpad";
              repeat = false;
            };
            "Mod+Space" = "scratchpad-toggle";
            "Mod+Ctrl+Space" = {
              action = "window-restore-from-scratchpad";
              repeat = false;
            };
            "Mod+Tab" = "scratchpad-focus-next";

            # Cheatsheet
            "Mod+0" = "cheatsheet-toggle";

            # Screenshot
            "Ctrl+Shift+4" = "spawn noctalia msg screenshot-region --annotate";
            "Ctrl+Shift+5" = "spawn noctalia msg screenshot-window";
          };
        };
      };
    };
  };
}
