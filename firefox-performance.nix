# Home Manager: select the Radeon for Firefox without a global package overlay.
{ pkgs, ... }:
{
  programs.firefox = {
    enable = true;
    package = pkgs.firefox.overrideAttrs (old: {
        makeWrapperArgs = (old.makeWrapperArgs or [ ]) ++ [
          "--set" "DRI_PRIME" "1"
        ];
    });
  };
}
