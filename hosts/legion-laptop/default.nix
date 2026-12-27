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

  # Nvidia PRIME and power management
  hardware.nvidia.powerManagement = { 
      enable = true;
      finegrained = true;
  };

  hardware.nvidia.prime = {
    offload = {
      enable = true;
      enableOffloadCmd = true;
    };
    nvidiaBusId = "PCI:1@0:0:0";
    amdgpuBusId = "PCI:52@0:0:0";
  };
}
