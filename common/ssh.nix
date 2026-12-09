{ ... }:

{
  services.openssh = {
    enable = true;

    generateHostKeys = true;
    hostKeys = [
      {
        type = "mldsa44-ed25519";
        path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
      }
    ];

    settings = {
      UseDns = true;
      PasswordAuthentication = false;
      PermitRootLogin = "prohibit-password";
      KexAlgorithms = [
        "mlkem768x25519-sha256"
        "sntrup761x25519-sha512"
        "sntrup761x25519-sha512@openssh.com"
      ];
    };
  };
}
