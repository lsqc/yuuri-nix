{
  lib,
  hostName,
  type,
  hosts,
  ...
}:

let
  prefixes = import ./prefixes.nix;
  hostList = h: lib.mapAttrs' (host: hostConfig: lib.nameValuePair hostConfig.ip [ host ]) h;
in
{

  networking = {
    firewall = {
      enable = true;
      allowedTCPPorts = [ 22 ];
    };
    hosts = hostList hosts.lxc // hostList hosts.vm // hostList hosts.other;
  };

  systemd.network = {

    enable = true;

    networks."10-eth" = {
      matchConfig.Name = "eth0";
      linkConfig.RequiredForOnline = "routable";

      address = [ hosts.${type}.${hostName}.ip ];

      routes = [
        {
          Destination = "${prefixes.nat64.cidr}";
          Gateway = "${prefixes.services.literal}::10";
          Metric = 100;
        }
      ];

      dns = [
        hosts.other.resolver.ip
        "2620:fe::fe"
      ];

      networkConfig = {
        DHCP = "no";
        LinkLocalAddressing = "ipv6";
        IPv6AcceptRA = true;
      };
      ipv6AcceptRAConfig = {
        UseAutonomousPrefix = false;
      };
    };
  };
}
