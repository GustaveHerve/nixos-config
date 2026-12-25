{
  imports = [
    ./hardware-configuration.nix

    ../../modules/common
    ../../modules/boot/kernel.nix
    ../../modules/boot/grub.nix
    ../../modules/hardware/nvidia.nix
    ../../modules/desktop/hyprland.nix
    ../../modules/desktop/audio.nix
  ];

  system.stateVersion = "26.05";

  # Define hostname
  networking.hostName = "legion-laptop";

  # Enable UPower service for power management
  services.upower.enable = true;
}
