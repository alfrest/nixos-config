{ ... }:

{
  flake.nixosModules.librechat =
    { config, pkgs, ... }:
    {
      # MongoDB is SSPL-licensed; whitelist only the prebuilt package instead
      # of enabling `allowUnfree` for the host.
      nixpkgs.config.allowUnfreePackages = [ "mongodb-ce" ];

      sops.secrets."librechat-creds-key" = {
        sopsFile = ../../secrets/srv-librechat.yaml;
      };

      sops.secrets."librechat-creds-iv" = {
        sopsFile = ../../secrets/srv-librechat.yaml;
      };

      sops.secrets."librechat-jwt-secret" = {
        sopsFile = ../../secrets/srv-librechat.yaml;
      };

      sops.secrets."librechat-jwt-refresh-secret" = {
        sopsFile = ../../secrets/srv-librechat.yaml;
      };

      sops.secrets."librechat-opencode-api-key" = {
        sopsFile = ../../secrets/srv.yaml;
        key = "opencode-api-key";
      };

      sops.templates."librechat-env" = {
        content = ''
          CREDS_KEY=${config.sops.placeholder."librechat-creds-key"}
          CREDS_IV=${config.sops.placeholder."librechat-creds-iv"}
          JWT_SECRET=${config.sops.placeholder."librechat-jwt-secret"}
          JWT_REFRESH_SECRET=${config.sops.placeholder."librechat-jwt-refresh-secret"}
          OPENCODE_API_KEY=${config.sops.placeholder."librechat-opencode-api-key"}
        '';
        restartUnits = [ "librechat.service" ];
      };

      services.mongodb.package = pkgs.mongodb-ce;

      services.librechat = {
        enable = true;
        enableLocalDB = true;
        credentialsFile = config.sops.templates."librechat-env".path;

        env = {
          HOST = "127.0.0.1";
          DOMAIN_CLIENT = "https://chat2.alfrest.net";
          DOMAIN_SERVER = "https://chat2.alfrest.net";
          # Open until the first account exists; disable after registering.
          ALLOW_REGISTRATION = true;
        };

        settings = {
          version = "1.2.1";
          cache = true;

          endpoints.custom = [
            {
              name = "OpenCode Go";
              apiKey = "\${OPENCODE_API_KEY}";
              baseURL = "https://opencode.ai/zen/go/v1";
              models = {
                default = [
                  "deepseek-v4.1-flash"
                  "gpt-6-luna"
                  "claude-haiku-5-5"
                  "kimi-k3.1-pro"
                  "glm-5.4"
                  "glm-5.3-flash"
                ];
                fetch = true;
              };
              titleConvo = true;
              titleModel = "glm-5.3-flash";
              modelDisplayLabel = "OpenCode Go";
            }
          ];
        };
      };

      systemd.services.librechat.after = [ "mongodb.service" ];
    };
}
