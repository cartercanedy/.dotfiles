{
  description = "Carter's Home Manager and nix-darwin modules";

  inputs = {
    aerospace = {
      url = "github:nikitabobko/homebrew-tap";
      flake = false;
    };

    nvim = {
      url = "git+https://github.com/cartercanedy/nvim.git";
      flake = false;
    };
  };

  outputs =
    { aerospace, nvim, ... }:
    {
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

      # Let the host merge these with its other Homebrew contributions.
      lib.homebrewCasks = [
        "dotnet-sdk"
        "ghostty"
        "nikitabobko/tap/aerospace"
        "scroll-reverser"
      ];
    };
}
