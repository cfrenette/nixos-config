{ inputs, ... }:
{
  flake-file.inputs.openbnet = {
    url = "github:cfrenette/openbnet/package-with-nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  den.aspects.gaming = {
    nixos =
      { pkgs, ... }:
      {
        programs.steam = {
          enable = true;
          extraCompatPackages = [ pkgs.proton-ge-bin ];
        };
        programs.gamemode.enable = true;

        # Proton 10+ prefers ntsync over esync/fsync when /dev/ntsync exists.
        boot.kernelModules = [ "ntsync" ];

        environment.systemPackages = with pkgs; [
          r2modman
          inputs.openbnet.packages.${pkgs.stdenv.hostPlatform.system}.openbnet-full
        ];
      };
  };
}
