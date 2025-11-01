{ inputs, pkgs, ... }:
{
  imports = [
    "${inputs.nixpkgs}/nixos/modules/installer/cd-dvd/iso-image.nix"
  ];

  networking.hostName = "kiosk";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Berlin";

  i18n.defaultLocale = "de_DE.UTF-8";
  console = {
    earlySetup = true;
    font = "Lat2-Terminus16";
    useXkbConfig = true; # use xkb.options in tty.
  };

  services.libinput.enable = true;

  users.users.kiosk = {
    isNormalUser = true;
  };

  systemd.services.cage-tty1.environment.XKB_DEFAULT_LAYOUT = "de";

  services.cage = {
    enable = true;
    user = "kiosk";
    program = "${pkgs.firefox}/bin/firefox -kiosk -private-window https://tu.berlin";
  };

  programs.firefox = {
    enable = true;
    languagePacks = [ "de" ];
    policies = {
      DisableTelemetry = true;
      DisablePocket = true;
      DisableFirefoxAccounts = true;
      DisableFirefoxScreenshots = true;
    };
  };

  environment.systemPackages = with pkgs; [
    nano
    wget
    curl
    pkgs.firefox
  ];

  system.stateVersion = "25.05";

  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
  };
}
