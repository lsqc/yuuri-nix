{
  lib,
  hostName,
  type,
  hosts,
  ...
}:

let
  dn42-nameservers = [
    "fd42:d42:d42:54::1"
    "fd42:d42:d42:53::1"
  ];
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

    networks = {
      "10-eth" = {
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

      "20-dn42" = lib.mkIf (hosts.${type}.${hostName} ? dn42-ip) {
        matchConfig.Name = "dn42";
        linkConfig.RequiredForOnline = "routable";

        address = [ hosts.${type}.${hostName}.dn42-ip ];

        routes = [
          {
            Destination = "${prefixes.dn42.cidr}";
            Gateway = "${prefixes.dn42.literal}::1";
            Metric = 100;
            GatewayOnLink = true;
          }
          {
            Destination = "fd00::/8";
            Gateway = "${prefixes.dn42.literal}::1";
            Metric = 100;
            GatewayOnLink = true;
          }
        ];

        dns = [
          "${prefixes.dn42.literal}::1"
        ]
        ++ dn42-nameservers;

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
  };
}
