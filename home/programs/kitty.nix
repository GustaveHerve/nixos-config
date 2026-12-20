{ ... }:

{
  programs.kitty.enable = true;

  xdg.configFile."kitty" = {
    source = ../../dotfiles/kitty;
    recursive = true;
  };
}
