{ pkgs, ... }:

{
  # Enable fingerprint reader
  services.fprintd.enable = true;

  # Restart fprintd before suspending to fix login screen bug
  powerManagement.powerDownCommands = ''
    ${pkgs.systemd}/bin/systemctl stop fprintd.service
  '';

  # Enable fingerprint authentication for sudo
  security.pam.services = {
    sudo.fprintAuth = true;
    login.fprintAuth = false;
    sddm.fprintAuth = false;
  };
}
