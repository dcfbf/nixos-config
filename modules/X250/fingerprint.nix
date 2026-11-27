{
  # Enable fingerprint reader
  services.fprintd.enable = true;

  # Enable fingerprint authentication for sudo
  security.pam.services = {
    sudo.fprintAuth = true;
    login.fprintAuth = false;
    sddm.fprintAuth = false;
  };
}
