{ ... }:

{
  SOA = {
    nameServer = "ns1.nya.dn42.";
    adminEmail = "dn42-dns@nya.vodka";
    serial = 0;
  };

  useOrigin = false;

  NS = [
    "ns1.nya.dn42"
    "ns2.nya.dn42"
  ];

  subdomains = {
    "1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.1.1.0.0".PTR = [ "edge.fsn.nya.dn42." ];
    "1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0".PTR = [ "router.fsn.nya.dn42." ];
    "1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.3.5.0.0".PTR = [ "ns1.nya.dn42." ];
    "2.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.3.5.0.0".PTR = [ "ns2.nya.dn42." ];
    "2.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0".PTR = [ "caddy.nya.dn42." ];
  };
}
