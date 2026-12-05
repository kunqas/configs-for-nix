{ pkgs, ... }:

{
  security.sudo.enable = false;

  security.doas = {
    enable = true;
    extraRules = [
      {
        users = [ "nixos" ];
        persist = true;
        setEnv = [
          "PATH"
          "HOME"
          "XDG_CONFIG_HOME"
          "TERM"
          "EDITOR"
          "VISUAL"
        ];
      }
    ];
  };
}
