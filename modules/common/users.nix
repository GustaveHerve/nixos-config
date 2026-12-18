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
    packages = with pkgs; [ 
      spotify
    ];
  };
}
