# Scala toolchain for the alfrest user. Metals is the LSP and coursier the
# launcher.
{ ... }:

{
  flake.nixosModules.scala =
    { pkgs, ... }:
    {
      home-manager.users.alfrest.home.packages = with pkgs; [
        scala
        metals
        coursier
      ];
    };
}
