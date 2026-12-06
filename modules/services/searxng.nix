{ ... }:

{
  flake.nixosModules.searxng =
    { config, ... }:
    {
      sops.secrets."searxng-secret-key" = {
        sopsFile = ../../secrets/srv.yaml;
      };

      # envsubst renders the secret into /run/searx/settings.yml when
      # searx-init runs, so only the variable name enters the Nix store.
      sops.templates."searxng-env" = {
        content = "SEARXNG_SECRET=${config.sops.placeholder."searxng-secret-key"}\n";
        restartUnits = [
          "searx-init.service"
          "searx.service"
        ];
      };

      services.searx = {
        enable = true;
        environmentFile = config.sops.templates."searxng-env".path;

        settings = {
          general = {
            enable_metrics = true;
          };

          search = {
            safe_search = 0;
            default_lang = "auto";
            formats = [
              "html"
              "json"
            ];
          };

          server = {
            bind_address = "127.0.0.1";
            port = 8888;
            secret_key = "$SEARXNG_SECRET";
            limiter = false;
            public_instance = false;
          };

          outgoing = {
            request_timeout = 4.0;
            max_request_timeout = 8.0;
          };

          # Brave's cloaked result URLs are broken (upstream issue #6967), and
          # DuckDuckGo and Wikidata failed every local probe. Disabled engines
          # remain available through bangs; tune this mix with /stats/errors.
          engines = [
            {
              name = "bing";
              disabled = false;
            }
            {
              name = "yahoo";
              disabled = false;
            }
            {
              name = "brave";
              disabled = true;
            }
            {
              name = "duckduckgo";
              disabled = true;
            }
            {
              name = "wikidata";
              disabled = true;
            }
          ];
        };
      };

      systemd.services.open-webui.after = [ "searx.service" ];
    };
}
