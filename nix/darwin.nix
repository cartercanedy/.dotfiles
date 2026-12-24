{
  config,
  lib,
  pkgs,
  ...
}:
let
  user = config.system.primaryUser;
  delta = "${config.homebrew.prefix}/bin/delta";
  loginShell = "/run/current-system/sw${pkgs.bashInteractive.shellPath}";
in
{
  system.defaults.CustomUserPreferences = {
    NSGlobalDomain."com.apple.mouse.linear" = true;
    "com.pilotmoon.scroll-reverser".InvertScrollingOn = true;
  };

  home-manager.users.${user}.programs.git.settings = {
    core.pager = lib.mkForce delta;
    interactive.diffFilter = lib.mkForce "${delta} --color-only";
    delta.navigate = true;
  };

  environment.shells = [ pkgs.bashInteractive ];
  users.users.${user}.shell = pkgs.bashInteractive;

  # nix-darwin only updates accounts in knownUsers. Keep the existing
  # macOS admin account outside that list and manage just UserShell.
  system.activationScripts.postActivation.text = lib.mkAfter ''
    current_shell=$(/usr/bin/dscl . -read /Users/${user} UserShell)
    if [[ "$current_shell" != "UserShell: ${loginShell}" ]]; then
      /usr/bin/dscl . -change /Users/${user} UserShell "''${current_shell#UserShell: }" "${loginShell}"
    fi
  '';
}
