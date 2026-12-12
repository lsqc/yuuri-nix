{
  ...
}:

{

  imports = [
    ./users.nix
    ./prometheus.nix
    ./ssh.nix
    ./networking
  ];

  system.stateVersion = "26.11";

  nix = {
    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 7d";
    };

    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  services.resolved.enable = true;

  # TODO: PQ
  age.identityPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
}
