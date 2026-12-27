{ pkgs, ... }:

{
  # Disable root user login
  users.users.root = {
   hashedPassword = "!"; 
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."gustave" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
  };

  services.displayManager.ly = {
    enable = true;
    settings = {
      type_username = true;
      vi_mode = true;
      animation = "colormix";
    };
  };
}
