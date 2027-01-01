{ config, pkgs, ... }:

{
  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.11";

  imports = [
    ./programs/neovim.nix
    ./programs/hyprland.nix
    ./programs/kitty.nix
    ./programs/git.nix
    ./programs/fish.nix
    ./programs/yazi.nix
    ./programs/mpv.nix
  ];

  home.username = "gustave";
  home.homeDirectory = "/home/gustave";

  # Put user here packages that don't need any specific configuration
  home.packages = with pkgs; [
    gnumake
    gcc
    spotify
    nerd-fonts.jetbrains-mono
    qwerty-fr
    proton-vpn
    python3
    clang-tools
  ];

  programs.discord.enable = true;

  programs.home-manager.enable = true;
}
