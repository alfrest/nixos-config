# Per-user graphical applications: browser, media players and viewers, editor.
# Zen comes from the flake input; its binary is `zen-beta` (the `default`
# package is the beta variant, and there is no `zen`).
#
# `vscode-fhs` is Microsoft's official build (FHS-wrapped for extension
# compatibility), not the community VSCodium (`codium`).
#
# `playerctl` is here rather than in `modules/tools/cli-tools.nix` because its
# only consumer is the niri media-key bindings, which need a running session.
{ ... }:

{
  flake.nixosModules.apps =
    { pkgs, zen-browser, ... }:
    {
      # Spotify, Discord and the official VS Code build are unfree. Named
      # allow-list rather than a predicate so it merges with the predicate
      # other modules (e.g. `nvidia`) set. FHS wrappers also pull the inner
      # derivation: Discord's is `discord-unwrapped`, VS Code's wrapper is
      # `code` around the `vscode` build.
      nixpkgs.config.allowUnfreePackages = [
        "spotify"
        "discord"
        "discord-unwrapped"
        "vscode"
        "code"
      ];

      home-manager.users.alfrest.home.packages = with pkgs; [
        brave
        chromium
        zen-browser
        playerctl
        spotify
        discord
        nautilus
        mpv
        papers
        loupe
        qbittorrent
        vscode-fhs
      ];
    };
}
