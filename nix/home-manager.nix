{
  config,
  lib,
  pkgs,
  ...
}:
let
  gitPrompt = "${config.programs.git.package}/share/git/contrib/completion/git-prompt.sh";
in
{
  imports = [ ./files.nix ];

  home.packages = lib.mkAfter [
    pkgs.btop
    pkgs.cmake
    pkgs.fastfetch
  ];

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
