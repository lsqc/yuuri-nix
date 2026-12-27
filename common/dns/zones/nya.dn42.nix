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

  AAAA = [ "${prefixes.dn42.literal}::2" ];

  subdomains = {
    fsn.subdomains = {
      router = host "${prefixes.dn42.literal}::1";
    };

    ns1 = host "${prefixes.dn42.literal}:53::1";
    ns2 = host "${prefixes.dn42.literal}:53::2";
  };
}
