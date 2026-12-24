{
  description = "Carter's Home Manager modules and nix-darwin system";

  inputs = {
    aerospace = {
      url = "github:nikitabobko/homebrew-tap";
      flake = false;
    };

    nominal = {
      # TODO: Replace the temporary 1db10e4 pin with main after Nominal PR #493 merges.
      url = "git+ssh://git@github.com/nominal-io/nominal-nixpkgs?ref=cc/init";
      flake = false;
    };

    nvim = {
      url = "git+https://github.com/cartercanedy/nvim.git";
      flake = false;
    };
  };

  outputs =
    {
      self,
      aerospace,
      nominal,
      nvim,
      ...
    }:
    let
      # Evaluate Nominal with its own lockfile so private dependencies stay out of this one.
      nominalUrl = (import ./flake.nix).inputs.nominal.url;
      base = builtins.getFlake "${nominalUrl}&rev=${nominal.rev}";

      inherit (import "${nominal}/nixos/configurations/user-configurations/carter-canedy.nix") hostName;
    in
    {
      darwinConfigurations.${hostName} = base.darwinConfigurations.${hostName}.extendModules {
        modules = [
          self.darwinModules.default
          ({ user, ... }: {
            nmnl.homebrew = {
              brews = self.lib.homebrewBrews;
              casks = self.lib.homebrewCasks;
            };

            home-manager.users.${user} = {
              imports = [ self.homeManagerModules.default ];

              nmnl.browsers.atlas.enable = false;
              nmnl.browsers.comet.enable = false;
              nmnl.browsers.firefox.enable = false;
              nmnl.coding.intellij.enable = false;
              nmnl.coding.vscode.enable = false;
              nmnl.entertainment.spotify.enable = false;
              nmnl.productivity.microsoft.edge.enable = false;
            };
          })
        ];
      };

      homeManagerModules.default = {
        imports = [
          ./home-manager.nix
          "${nvim}/home-manager.nix"
        ];
      };

      darwinModules.default = {
        imports = [ ./darwin.nix ];
        nix-homebrew.taps."nikitabobko/homebrew-tap" = aerospace;
      };

      lib.homebrewBrews = [ "git-delta" ];
      lib.homebrewCasks = [
        "dotnet-sdk"
        "ghostty"
        "nikitabobko/tap/aerospace"
        "scroll-reverser"
      ];
    };
}
