{ pkgs, ... }:
{
  home.packages = with pkgs; [
    catppuccin-cursors.mochaMauve
  ];

  programs.plasma = {
    configFile = {
      "baloofilerc"."Basic Settings"."Indexing-Enabled" = false;
      "kcminputrc"."Keyboard"."NumLock" = 0;
      "kdeglobals"."General"."accentColorFromWallpaper" = false;
      "kdeglobals"."KDE"."widgetStyle" = "Breeze";
      "kdeglobals"."Sounds"."Enable" = false;
      "kwinrc"."MouseBindings"."CommandActiveTitlebar2" = "Minimize";
      "kwinrc"."MouseBindings"."CommandInactiveTitlebar2" = "Minimize";
      "kwinrc"."Plugins"."magiclampEnabled" = true;
      "kwinrc"."Plugins"."shakecursorEnabled" = false;
      "kwinrc"."Plugins"."slideEnabled" = false;
      "kwinrc"."Plugins"."squashEnabled" = false;
    };
    enable = true;
    kwin = {
      titlebarButtons.left = [ "close" "minimize" "maximize" ];
      titlebarButtons.right = [ "keep-above-windows" "on-all-desktops" ];
      virtualDesktops = { number = 1; rows = 1; };
    };
    fonts = let
      departure = size: { family = "DepartureMono Nerd Font Mono"; pointSize = size; };
    in {
      fixedWidth = departure 10;
      general = departure 10;
      menu = departure 10;
      small = departure 8;
      toolbar = departure 10;
      windowTitle = departure 10;
    };
    overrideConfig = false;
    workspace = {
      colorScheme = "CatppuccinMochaMauve";
      cursor.theme = "catppuccin-mocha-mauve-cursors";
      iconTheme = "Hatter-kde-dark";
      theme = "default";
      windowDecorations = {
        library = "org.kde.breeze";
        theme = "Breeze";
      };
    };
  };
}
