{
  # Enable TRIM
  services.fstrim.enable = true;

  # Enable firmware update management
  services.fwupd.enable = true;

  #Enable Automatic store optimization
  nix = {
    optimise = {
      automatic = true;
      dates = [ "weekly" ];
    };

    gc.automatic = false;
  };
}
