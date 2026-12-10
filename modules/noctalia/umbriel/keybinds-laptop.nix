{den, ...}: {
  den.aspects.keybinds-laptop = {
    provides.to-users.hjem = {
      programs.umbriel = {
        settings = {
          input = {
            touch.enabled = true;
            touchpad.gestures.four_finger = {
              up = "overview";
              down = "overview_spread";
            };
          };

          keybinds = {
            # Media, volume and brightness keys from any input device, routed through the
            # Noctalia shell so its OSDs show. Safe while the session is locked.
            # https://docs.noctalia.dev/noctalia/compositor-settings/umbriel
            "XF86AudioRaiseVolume" = {
              action = "spawn noctalia msg volume-up";
              allow_when_locked = true;
            };
            "XF86AudioLowerVolume" = {
              action = "spawn noctalia msg volume-down";
              allow_when_locked = true;
            };
            "XF86AudioMute" = {
              action = "spawn noctalia msg volume-mute";
              allow_when_locked = true;
              repeat = false;
            };
            "XF86AudioPlay" = {
              action = "spawn noctalia msg media toggle";
              allow_when_locked = true;
              repeat = false;
            };
            "XF86AudioNext" = {
              action = "spawn noctalia msg media next";
              allow_when_locked = true;
            };
            "XF86AudioPrev" = {
              action = "spawn noctalia msg media previous";
              allow_when_locked = true;
            };
            "XF86MonBrightnessUp" = {
              action = "spawn noctalia msg brightness-up";
              allow_when_locked = true;
            };
            "XF86MonBrightnessDown" = {
              action = "spawn noctalia msg brightness-down";
              allow_when_locked = true;
            };
          };
        };
      };
    };
  };
}
