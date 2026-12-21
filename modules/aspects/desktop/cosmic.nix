{ den, ... }:
{
  den.aspects.cosmic = {
    nixos = {
      services.desktopManager.cosmic.enable = true;
      services.displayManager.cosmic-greeter.enable = true;

      # COSMIC 1.12.0 launches apps as transient systemd services that only
      # see the systemd user environment, so HM session variables (NH_FLAKE,
      # EDITOR, ...) never reach terminals opened from the dock or app library.
      # Remove once nixpkgs ships a COSMIC release with
      # https://github.com/pop-os/libcosmic/pull/1541 (cosmic-applets,
      # cosmic-app-library, cosmic-launcher > 1.12.0).
      home-manager.sharedModules = [
        (
          { config, lib, ... }:
          {
            # Search-path variables (Qt paths) are left to the HM modules that
            # already export them to systemd.
            systemd.user.sessionVariables = removeAttrs config.home.sessionVariables (
              lib.attrNames config.home.sessionSearchVariables
            );
          }
        )
      ];
    };

  };
}
