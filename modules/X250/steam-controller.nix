{ pkgs, ... }:

let
  scController = pkgs.sc-controller.overrideAttrs (old: {
    postInstall = (old.postInstall or "") + ''
      substituteInPlace "$out"/lib/python*/site-packages/scc/device_monitor.py \
        --replace-fail \
          'btlib_name = find_library("bluetooth")' \
          'btlib_name = "${pkgs.bluez}/lib/libbluetooth.so"'
    '';
  });
in
{
  hardware.uinput.enable = true;
  users.users.dcfbf.extraGroups = [ "uinput" ];

  environment.systemPackages = [
    scController
  ];

  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "steam-controller-bluetooth";
      destination = "/etc/udev/rules.d/60-steam-controller-bluetooth.rules";
      text = ''
        KERNEL=="hidraw*", KERNELS=="0005:28DE:1106.*", TAG+="uaccess", TAG+="systemd", ENV{SYSTEMD_USER_WANTS}+="sc-controller@%k.service"
      '';
    })
  ];
  
  systemd.user.services."sc-controller@" = {
    description = "Steam Controller daemon";

    bindsTo = [ "dev-%i.device" ];
    after = [ "dev-%i.device" ];

    unitConfig.ConditionUser = "dcfbf";

    serviceConfig = {
      Type = "simple";
      ExecStart = "${scController}/bin/scc-daemon --foreground start";
      Restart = "on-failure";
      RestartSec = 2;
    };
  };
}
