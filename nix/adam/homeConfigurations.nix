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

  "adam@work" = cell.lib.mkHome {
    username = "adamengebretson";
    homeModules = with homeModules; [
      aws
      cli
      iac
      k8s
      helix
      ghostty
      ide-full
      cell.homeModules.thma
      (themes.homeModules.rose-pine {flavor = "moon";})
      {
        # No admin access on the work Mac, and macOS updates strip the Nix
        # hook from /etc/zshrc. Source it from ~/.zshenv instead, so it also
        # reaches non-login shells (zellij panes started straight from Ghostty).
        programs.zsh.envExtra = ''
          if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
            . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
          fi
        '';
        # In login shells, /etc/zprofile's path_helper runs after ~/.zshenv and
        # pushes the Nix paths behind the system ones. Put them back in front.
        programs.zsh.profileExtra = ''
          path=("$HOME/.nix-profile/bin" /nix/var/nix/profiles/default/bin $path)
        '';
      }
    ];
  };
}
