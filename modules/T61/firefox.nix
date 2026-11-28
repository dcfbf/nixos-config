{
  programs.firefox.preferences = {
    # Memory management
    "dom.ipc.processPrelaunch.enabled" = false;
    "browser.tabs.unloadOnLowMemory" = true;

    # Reduce animations
    "general.smoothScroll" = false;
    "ui.prefersReducedMotion" = 1;
    "browser.tabs.hoverPreview.enabled" = false;

    # Reduce speculative network activity
    "network.dns.disablePrefetch" = true;
    "network.prefetch-next" = false;
    "network.predictor.enabled" = false;
    "network.http.speculative-parallel-limit" = 0;
    "browser.urlbar.speculativeConnect.enabled" = false;

    # Simplify the new tab page
    "browser.newtabpage.enabled" = false;

    # Prevent expensive media playback
    "media.av1.enabled" = false;
    "media.autoplay.default" = 5;
  };
}
