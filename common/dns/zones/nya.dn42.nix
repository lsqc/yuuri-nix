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

  subdomains = {
    ns1 = host "${prefixes.dn42.literal}:53::1";

    ns2 = host "${prefixes.dn42.literal}:53::2";
  };
}
