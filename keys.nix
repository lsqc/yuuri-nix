{
  userKeys = {
    sk.lsqc = [
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIPqzM8AW9w03e+QbLdETos87bPjmra6gfDWRMV5IO+ALAAAABHNzaDo= lsqc+yubi1@nya.vodka"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIEfLNdknUbIToHXLePfIOuxz/T6MqcRIbPnuUVCy9mBlAAAABHNzaDo= lsqc+yubi3@nya.vodka"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIPATs/UPyn1+xlbskmD96ds9qo1jEhWi7AqdvEeLTF8wAAAABHNzaDo= lsqc+yubi2@nya.vodka"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIAQSNcI36GGaDfL+QJZtyzrU9SoXEsHUA8mn9C8AvDaWAAAABHNzaDo= lsqc@mossad.party"
    ];
    regular.lsqc = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMe1eur6B43u8IZWoSeW0dEqC1+3vX8lMkmRxm5yFCuG lsqc@nya.vodka"
    ];
  };

  hostKeys = {
    kanidm = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFzkGcErpXNzmQU76bjErIZfteEBiWqtg3Kmibo3R/yY" ];
    forgejo = [ ];
    monitoring = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHTAvxql5h8K9RPnXK9zXIu7KV/0/8/Kh5Ijf4Q/e2li" ];
    forgejo-runner = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFb8GTrKE1pHf1JiLfUCcng21FhYKchmMOYrC9HV+IpU"
    ];
  };
}
