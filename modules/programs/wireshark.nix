{ self, ... }:
let
  home-manager = {
    sharedModules = with self.modules.homeManager; [
      wireshark
    ];
  };
in
{
  flake.modules.nixos.wireshark =
    { pkgs, ... }:
    {
      inherit home-manager;
      environment.systemPackages = with pkgs; [
      ];
    };

  flake.modules.darwin.wireshark =
    { pkgs, ... }:
    {
      inherit home-manager;
      environment.systemPackages = with pkgs; [
      ];
    };

  flake.modules.homeManager.wireshark =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        wireshark
        tcpdump
      ];
      programs = {
      };
    };
}
# vim: ts=2 sts=2 sw=2 et
