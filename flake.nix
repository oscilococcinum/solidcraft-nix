{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    appimage-file = {
      url = "https://github.com/tangency-labs/solidcraft/releases/download/v0.53.0/solidcraft-0.53.0-linux-x86_64.AppImage";
      flake = false;
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    {
      packages = builtins.listToAttrs (
        map (system: {
          name = system;
          value =
            with import nixpkgs {
              inherit system;
              config.allowUnfree = true;
            }; rec {
              solidcraft-appimage = pkgs.callPackage (import ./package/appimage-default.nix) {
                src = inputs.appimage-file;
                pname = "solidcraft";
                version = "0.53.0";
              };
              default = solidcraft-appimage;
            };
        }) [ "x86_64-linux" ]
      );
    };
}
