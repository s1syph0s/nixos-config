{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.rofi = {
    enable = true;
    theme = ./themes/squared.rasi;
    font = "JetBrainsMono Nerd Font 12";
    terminal = "${pkgs.alacritty}/bin/alacritty";
    extraConfig = {
      drun-match-fields = "name";
      matching = "fuzzy";
    };
  };
  home.packages = with pkgs; [
    rofi-rbw-wayland
    networkmanager_dmenu # TODO: make config reproducible
  ];
  xdg.configFile."networkmanager-dmenu/config.ini".source = ./nmdmenu_config.ini;
}
