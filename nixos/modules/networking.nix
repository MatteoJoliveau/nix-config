{ lib, ... }:

let
  divinityOriginalSin2Ports = [
    {
      from = 23243;
      to = 23252;
    }
    {
      from = 23253;
      to = 23262;
    }
  ];
in
with lib;
{
  networking = {
    networkmanager.enable = mkDefault true;
    useDHCP = mkDefault true;
    enableIPv6 = true;
    search = [ ];

    firewall = {
      allowedTCPPorts = [
        4173
        5173
      ];

      allowedTCPPortRanges = divinityOriginalSin2Ports;
      allowedUDPPortRanges = divinityOriginalSin2Ports;

      extraCommands = "
        iptables -I nixos-fw 1 -i br+ -j ACCEPT
      ";

      extraStopCommands = "
        iptables -D nixos-fw -i br+ -j ACCEPT
      ";
    };

    hosts = {
      "127.0.0.1" = [ "host.docker.internal" ];
    };
  };

  # Avahi/mDNS
  services.avahi = {
    enable = true;
    settings = {
      publish = {
        disable-publishing = false;
        publish-addresses = true;
      };
    };
  };
}
