{pkgs, lib, ...}:

{
  # Enable NTSync for Proton
  boot.kernelModules = [ "ntsync" ];

  # Required for Steam Input to work
  hardware.uinput.enable = true;

  programs.gamemode = {
    enable = true;
    settings = {
      general = {
        renice = 10;
      };
    };
  };

  # required for endfield's direct-launch comp
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  users.users.esi.extraGroups = lib.mkDefault ["gamemode" "uinput"];
}
