{ ... }:

{
  flake.nixosModules.immich =
    { ... }:
    {
      services.immich = {
        enable = true;
        host = "127.0.0.1";
      };
    };
}
