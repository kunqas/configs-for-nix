{ pkgs, ... }:

{
  networking.firewall.allowedTCPPorts = [ 25565 ];
  networking.firewall.allowedUDPPorts = [ 25565 ];

  environment.systemPackages = [
    pkgs.jdk21
  ];

  users.users.minecraft = {
    isSystemUser = true;
    group = "minecraft";
    home = "/var/lib/neoforge";
    createHome = true;
    homeMode = "755";
  };
  users.groups.minecraft = { };

  systemd.services.neoforge-server = {
    description = "NeoForge 1.21.1 Minecraft Server";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];
    path = [
      pkgs.jdk21
      pkgs.bash
      pkgs.coreutils
    ];
    environment = {
      JAVA_HOME = "${pkgs.jdk21}";
    };
    serviceConfig = {
      User = "minecraft";
      Group = "minecraft";
      WorkingDirectory = "/var/lib/neoforge";
      ExecStart = "${pkgs.bash}/bin/bash -c 'PATH=${pkgs.jdk21}/bin:$PATH /var/lib/neoforge/run.sh nogui'";
      Restart = "always";
      RestartSec = "10s";
    };
  };
}
