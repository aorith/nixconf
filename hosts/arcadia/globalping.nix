{ config, lib, ... }:
{
  virtualisation.oci-containers.containers = {
    globalping-probe = {
      image = "docker.io/globalping/globalping-probe:latest";
      autoStart = true;
      pull = "newer";
      extraOptions = [
        "--cap-drop=ALL"
        "--cap-add=NET_RAW"
        "--security-opt=no-new-privileges"
        "--pids-limit=256"
        "--memory=512m"
      ];
      environmentFiles = [ "/etc/globalping.env" ];
    };
  };

  systemd.services.${config.virtualisation.oci-containers.containers.globalping-probe.serviceName}.serviceConfig.Restart =
    lib.mkForce "always";
}
