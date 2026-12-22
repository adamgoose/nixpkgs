{
  inputs,
  cell,
}: let
  inherit (inputs.cells) themes;
  inherit (inputs.cells.home-manager) homeModules;
in {
  "adam@blackbook" = cell.lib.mkHome {
    username = "adam";
    homeModules = with homeModules; [
      cli
      helix
      radicle
      sops-bin
      (themes.homeModules.rose-pine {flavor = "moon";})
    ];
  };
}
