# GVfs daemons. Nautilus needs them for remote locations such as `smb://`;
# gvfs mounts them on demand for the logged-in user, so nothing is mounted at
# boot and nothing has to be configured per share.
{ ... }:

{
  flake.nixosModules.gvfs =
    { ... }:
    {
      services.gvfs.enable = true;
    };
}
