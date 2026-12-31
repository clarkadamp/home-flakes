{ inputs, ... }:
{
  flake.modules.nixos.systemBasic =
    { pkgs, ... }:
    {
      nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
      environment.systemPackages = with pkgs; [
        (writeShellApplication {
          name = "nx-switch";
          text = ''nixos-rebuild switch --sudo --flake ~/system-flakes "''${@}"'';
        })
        (writeShellApplication {
          name = "update-flake";
          text = builtins.readFile ../../../nix/update-flake.sh;
          runtimeInputs = with pkgs; [
            curl
            gnused
            jq
          ];
        })
        parted
        pciutils
        systemctl-tui
      ];
    };

  flake.modules.darwin.systemBasic = {
  };

  flake.modules.homeManager.systemBasic =
    { pkgs, ... }:
    {
      nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
      home.packages = with pkgs; [
        git
        jq
        lsof
        vim
      ];

    };
}
