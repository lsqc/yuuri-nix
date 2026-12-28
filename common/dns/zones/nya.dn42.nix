{ hosts, ... }:

let
  prefixes = import ../../networking/prefixes.nix;
  host = ip: { AAAA = [ ip ]; };
in
{

  SOA = {
    nameServer = "ns1";
    adminEmail = "dn42-dns@nya.vodka";
    serial = 0;
  };

  useOrigin = false;

  NS = [
    "ns1.nya.dn42"
    "ns2.nya.dn42"
  ];

  AAAA = [ "${hosts.lxc.caddy.dn42-ip}" ];

  subdomains = {
    fsn.subdomains = {
      router = host "${prefixes.dn42.literal}::1";
    };

    ns1 = host hosts.lxc.ns1.dn42-ip;
    ns2 = host hosts.lxc.ns2.dn42-ip;

    caddy = host hosts.lxc.caddy.dn42-ip;
  };
}
