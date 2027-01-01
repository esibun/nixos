{pkgs, lib, ...}:

{
  imports = [
    ../common.nix

    ../profiles/desktop.nix
    ../profiles/gaming.nix
    ../profiles/gaming-xsanity.nix
  ];

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      text-scaling-factor = 1.5;
    };
  };

  monitorConfig = {
    main = {
      width = 3840;
      height = 2560;
      refresh = 240;
    };
    lowlatency = {
      width = 1920;
      height = 1080;
      refresh = 480;
    };
  };

  home = {
    homeDirectory = "/home/esi";
    packages = with pkgs; [
      libimobiledevice
      (pkgs.callPackage ../pkgs/magewell-capture.nix {})
    ];
    stateVersion = "23.11";
    username = "esi";
  };

  wayland.windowManager.hyprland = {
    settings = {
      config = {
        input = {
          sensitivity = -0.333;
          accel_profile = "flat";
        };
      };
      monitor = [
        {
          output = "DP-1";
          mode = "3840x2160@240";
          position = "0x0";
          scale = 1;
          vrr = 1;
        }
        {
          output = "HDMI-A-1";
          mode = "3840x2160@144";
          position = "3840x-200";
          scale = 1;
          vrr = 1;
        }
      ];
      workspace_rule = [
        {
          workspace = 1;
          monitor = "DP-1";
        }
        {
          workspace = 2;
          monitor = "HDMI-A-1";
        }
        {
          workspace = 3;
          monitor = "HDMI-A-1";
        }
        {
          workspace = 4;
          monitor = "HDMI-A-1";
        }
        {
          workspace = 5;
          monitor = "HDMI-A-1";
        }
      ];
    };
  };
}
