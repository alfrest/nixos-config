# Per-user CLI tools. `nixd` backs the Nix LSP in Doom/Nvim. Attribute gotchas:
# there is no `rust` (use `rustc` + `cargo`) and no `npm` (use `nodejs`).
{ ... }:

{
  flake.nixosModules.cli-tools =
    { pkgs, ... }:
    {
      home-manager.users.alfrest.home.packages = with pkgs; [
        cmake
        fd
        fzf
        nodejs
        nixd
        net-tools
        ripgrep
        rustc
        cargo
        unzip
        uv
        yazi
        zoxide
        opencode
      ];
    };
}
