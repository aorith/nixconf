{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    virt-manager
    spice-gtk
    cloud-utils
  ];

  users.users.aorith.extraGroups = [
    "docker"
    "libvirtd"
  ];

  virtualisation = {
    spiceUSBRedirection.enable = true;
    libvirtd = {
      enable = true;
      onShutdown = "shutdown";
      onBoot = "ignore";
      allowedBridges = [
        "br0"
        "virbr0"
      ];
    };

    docker = {
      enable = true;
      autoPrune = {
        dates = "daily";
        flags = [
          "--all"
          "--volumes"
        ];
      };
    };

    podman = {
      enable = true;
      autoPrune.enable = true;
    };
  };
}
