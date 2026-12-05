# Stock dark Adwaita for GTK and Qt, with no generated colour schemes or CSS.
{ ... }:

{
  flake.nixosModules.theming =
    { pkgs, ... }:
    {
      programs.dconf.enable = true;

      home-manager.users.alfrest = {
        fonts.fontconfig = {
          enable = true;
          defaultFonts = {
            sansSerif = [ "Inter" ];
            serif = [ "Source Serif 4" ];
            monospace = [ "JetBrainsMono Nerd Font Mono" ];
            emoji = [ "Noto Color Emoji" ];
          };
        };

        home.packages = with pkgs; [
          inter
          source-serif
          nerd-fonts.jetbrains-mono
          noto-fonts-color-emoji
        ];

        home.pointerCursor = {
          enable = true;
          name = "Adwaita";
          package = pkgs.adwaita-icon-theme;
          size = 16;
          gtk.enable = true;
        };

        gtk = {
          enable = true;
          colorScheme = "dark";

          font = {
            package = pkgs.inter;
            name = "Inter";
            size = 12;
          };

          # Only GTK 2/3 inherit this theme. GTK 4 and libadwaita keep their
          # native styling and follow the dark colour-scheme preference.
          theme = {
            package = pkgs.gnome-themes-extra;
            name = "Adwaita-dark";
          };

          iconTheme = {
            package = pkgs.adwaita-icon-theme;
            name = "Adwaita";
          };
        };

        qt = {
          enable = true;
          platformTheme.name = "adwaita";
          style.name = "adwaita-dark";
        };
      };
    };
}
