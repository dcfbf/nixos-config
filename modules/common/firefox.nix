{
  programs.firefox = {
    enable = true;

    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
    };

    preferences = {
      "widget.use-xdg-desktop-portal.file-picker" = 1;
    };
  };
}
