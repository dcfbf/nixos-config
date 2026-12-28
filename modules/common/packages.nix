{ pkgs, ... }:

{
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    # Tools
    wget
    git
    curl
    fastfetch
    btop
    tree
    ripgrep
    fd
    fzf
    bat
    ncdu
    tmux
    file
    unzip
    man-pages
    # System report
    usbutils
    pciutils
    smartmontools
    lm_sensors
    powertop
    dmidecode
    inxi
    ethtool
    stress-ng
    # Applications
    thunderbird
    typst
    freeoffice
    filezilla 
  ];
}
