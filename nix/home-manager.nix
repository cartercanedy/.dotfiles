{
  config,
  lib,
  pkgs,
  ...
}:
let
  delta = lib.getExe config.programs.delta.package;
  gitPrompt = "${config.programs.git.package}/share/git/contrib/completion/git-prompt.sh";
in
{
  imports = [ ./files.nix ];

  home.packages = lib.mkAfter [
    pkgs.btop
    pkgs.cmake
    pkgs.fastfetch
  ];

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options.navigate = true;
  };

  # Use the Nix binary even when Homebrew comes first on PATH.
  programs.git.settings = {
    core.pager = lib.mkForce delta;
    interactive.diffFilter = lib.mkForce "${delta} --color-only";
  };

  programs.git.signing = {
    format = lib.mkForce "openpgp";
    key = lib.mkForce "E7BD3F578035A332F12055295C8D9BD66B6E5043";
    signer = lib.mkForce "gpg";
    signByDefault = true;
  };

  # The prompt sets PROMPT_COMMAND. Load it before tools add their hooks.
  programs.bash.initExtra = lib.mkBefore ''
    if [[ -r "$HOME/.bash_prompt" ]]; then
      source "${gitPrompt}"
      source "$HOME/.bash_prompt"
    fi
  '';

  # The shared macOS configuration sets PS1 at order 2000.
  programs.zsh.initContent = lib.mkOrder 2001 ''
    if [[ -r "$HOME/.zsh_prompt" ]]; then
      source "${gitPrompt}"
      source "$HOME/.zsh_prompt"
    fi
  '';

  programs.mise.enable = true;
}
