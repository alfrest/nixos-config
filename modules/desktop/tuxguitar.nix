# TuxGuitar opens and plays TuxGuitar and Guitar Pro tablatures. Opt-in per
# host (currently only `lap`), like `musescore`.
{ ... }:

{
  flake.nixosModules.tuxguitar =
    { pkgs, ... }:
    {
      home-manager.users.alfrest = {
        home.packages = with pkgs; [
          tuxguitar
        ];

        # The package registers these types and ships `TuxGuitar.desktop`, so
        # the associations make double-clicking a tab in Nautilus open it.
        xdg.mimeApps = {
          enable = true;
          defaultApplications = {
            "application/x-tuxguitar" = "TuxGuitar.desktop";
            "application/x-gtp" = "TuxGuitar.desktop";
            "application/x-ptb" = "TuxGuitar.desktop";
            "application/x-tef" = "TuxGuitar.desktop";
          };
        };
      };
    };
}
