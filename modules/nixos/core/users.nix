{
  users.mutableUsers = true;
  # users.mutableUsers = false;

  users.groups.aorith = {
    members = [ "aorith" ];
    gid = 1000;
  };
  users.users.aorith = {
    isNormalUser = true;
    uid = 1000;
    group = "aorith";
    description = "aorith";
    extraGroups = [
      "networkmanager"
      "wheel"
      "systemd-journal"
    ];
    linger = true;
    # hashedPasswordFile = config.sops.secrets.aorith-hashedPassword.path;
    openssh.authorizedKeys.keys = [
      "ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBNV1rBXnDg0GHZgsOdW8No9rhsCMHGlMUvev0ODIS14sr17is/3IOSmTP6d2Sr/h7WOnz5EDXH+Gf7IH0C9ed8L72JB1SpcT2BwQAW+YXlB2Vy60U6SsiJKuX1x1OSchcA== aorith@msp"
      # Termux:
      "from=\"10.255.254.0/24,10.255.255.0/24\" ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHNYo2UDjYeGnvf8WhyAIh7AnAEI5NNXchgibAZXcnks u0_a480@localhost"
    ];

  };
  # users.users.root.hashedPasswordFile = config.sops.secrets.root-hashedPassword.path;
}
