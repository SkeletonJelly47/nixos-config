{den, ...}: {
  den.aspects.monitors = {host, ...}: {
    provides.to-users.hjem = {
      programs.umbriel = {
        settings = {
          output = host.monitors;
        };
      };
    };
  };

  den.hosts.x86_64-linux.kone.monitors = {
    HDMI-A-3 = {
      mode = "1920x1080@60";
      position = [0 0];
    };

    DP-4 = {
      mode = "2560x1440@239.970001";
      position = [1920 0];
      vrr = "fullscreen";
      hdr = "auto";
      scale = 1.25;
      focus_at_startup = true;
    };

    DVI-D-1 = {
      mode = "1920x1080@60";
      position = [3968 0]; # 3072/3840*2560+1920, even though scale is 1.25x, "logical unit" coords must be 0.8x
    };
  };

  den.hosts.x86_64-linux.laptop.monitors = {
    eDP-1 = {
      mode = "1920x1080@60";
      focus_at_startup = true;
    };
  };
}
