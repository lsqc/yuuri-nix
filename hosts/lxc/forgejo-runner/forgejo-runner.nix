{
  inputs,
  config,
  pkgs,
  ...
}:

{

  services.forgejo-runner = {
    package = pkgs.forgejo-runner;
    instances.default = {
      enable = true;
      runtimes.host = true;
      hostPackages = with pkgs; [
        bash
        git
        nix
        nodejs
      ];
      settings = {
        runner.labels = [
          "native:host"
        ];

        server.connections.forgejo = {
          url = inputs.self.nixosConfigurations.forgejo.config.services.forgejo.settings.server.ROOT_URL;
          uuid = "3e640d76-dce0-440d-8575-de60648d2b71";
        };
      };
      secrets.server.connections.forgejo.token_url = config.age.secrets.forgejo-runner-token.path;
    };
  };

  age.secrets = {
    forgejo-runner-token = {
      file = ../../../secrets/forgejo-runner-token.age;
      owner = "forgejo";
      mode = "0400";
    };
  };
}
