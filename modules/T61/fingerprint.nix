{
  services.fprintd.enable = true;

  security.pam.services = {
    sudo.fprintAuth = true;
    login.fprintAuth = false;
    lightdm.fprintAuth = false;
  };
}
