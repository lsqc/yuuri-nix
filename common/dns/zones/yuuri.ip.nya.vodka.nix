{ hosts }:

{
  SOA = {
    nameServer = "ns1";
    adminEmail = "dns@nya.vodka";
    serial = 1;
  };

  useOrigin = false;

  NS = [
    "ns1.yuuri.ip.nya.vodka."
    "ns2.yuuri.ip.nya.vodka."
  ];

  subdomains = builtins.mapAttrs (_name: host: { AAAA = [ host.ip ]; }) (
    hosts.other // hosts.lxc // hosts.vm
  );
}
