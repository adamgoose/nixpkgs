{
  inputs,
  cell,
}: let
  inherit (inputs.cells) themes;
  inherit (inputs.cells.home-manager) homeModules;
  inherit (inputs.cells.nixos) nixosModules;
in {
  totoro = cell.lib.mkNixosSystem {
    name = "totoro";
    username = "adam";
    stateVersion = "23.11";
    homeModules = with homeModules; [
      aws
      cli
      k8s
      rex
      charm
      helix
      wezterm
      ide-full
      (themes.homeModules.catppuccin {flavor = "macchiato";})
    ];
    nixosModules = with nixosModules; [
      k3s
      nfs
      ssh
      sops
      starr
      podman
      radicle
      r53-ddns
      buildkite
      hyprland
      syncthing
      tailscale
      teslamate
      typesense
      soft-serve
      pangolin-newt
      cell.hardwareProfiles.totoro
    ];
  };
}
