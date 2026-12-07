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
    let
      # `xdg.mimeApps` has no wildcard support, so every type is listed.
      forDesktop = desktop: mimeTypes:
        builtins.listToAttrs (
          map (mime: {
            name = mime;
            value = desktop;
          }) mimeTypes
        );
    in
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

      home-manager.users.alfrest = {
        home.packages = with pkgs; [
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

        # Desktop-entry ids match what each package ships (see
        # `share/applications`); Zen's is `zen-beta.desktop`, and Brave is
        # deliberately not listed so links and HTML open in Zen.
        xdg.mimeApps = {
          enable = true;
          defaultApplications =
            forDesktop "zen-beta.desktop" [
              "text/html"
              "application/xhtml+xml"
              "x-scheme-handler/http"
              "x-scheme-handler/https"
              "x-scheme-handler/about"
              "x-scheme-handler/chrome"
            ]
            // forDesktop "org.gnome.Loupe.desktop" [
              "image/apng"
              "image/avif"
              "image/bmp"
              "image/gif"
              "image/heic"
              "image/jp2"
              "image/jpeg"
              "image/jxl"
              "image/png"
              "image/qoi"
              "image/svg+xml"
              "image/svg+xml-compressed"
              "image/tiff"
              "image/vnd.microsoft.icon"
              "image/webp"
              "image/x-dds"
              "image/x-exr"
              "image/x-jp2-codestream"
              "image/x-portable-anymap"
              "image/x-portable-bitmap"
              "image/x-portable-graymap"
              "image/x-portable-pixmap"
              "image/x-qoi"
              "image/x-tga"
              "image/x-win-bitmap"
              "image/x-xbitmap"
              "image/x-xpixmap"
            ]
            // forDesktop "org.gnome.Papers.desktop" [
              "application/illustrator"
              "application/pdf"
              "application/vnd.comicbook+zip"
              "application/vnd.comicbook-rar"
              "application/x-bzpdf"
              "application/x-cb7"
              "application/x-cbr"
              "application/x-cbt"
              "application/x-cbz"
              "application/x-ext-cb7"
              "application/x-ext-cbr"
              "application/x-ext-cbt"
              "application/x-ext-cbz"
              "application/x-ext-djv"
              "application/x-ext-djvu"
              "application/x-ext-pdf"
              "application/x-gzpdf"
              "application/x-xzpdf"
              "image/vnd.djvu"
              "image/vnd.djvu+multipage"
            ]
            // forDesktop "org.gnome.Nautilus.desktop" [
              "inode/directory"
            ]
            // forDesktop "mpv.desktop" [
              "audio/flac"
              "audio/mp4"
              "audio/mpeg"
              "audio/ogg"
              "audio/opus"
              "audio/wav"
              "audio/webm"
              "audio/x-wav"
              "video/3gpp"
              "video/mp2t"
              "video/mp4"
              "video/mpeg"
              "video/ogg"
              "video/quicktime"
              "video/webm"
              "video/x-matroska"
              "video/x-msvideo"
            ]
            // forDesktop "org.qbittorrent.qBittorrent.desktop" [
              "application/x-bittorrent"
              "x-scheme-handler/magnet"
            ];
        };

        home.sessionVariables.BROWSER = "zen-beta";
      };
    };
}
