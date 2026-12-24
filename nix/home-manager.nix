{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;
  sshKey = ".ssh/id_ed25519";
  gitPrompt = "${config.programs.git.package}/share/git/contrib/completion/git-prompt.sh";
in
{
  imports = [ ./files.nix ];

  home.packages = lib.mkAfter [
    pkgs.btop
    pkgs.cmake
    pkgs.fastfetch
    pkgs.nixd
  ];

  programs.delta = lib.mkIf (!isDarwin) {
    enable = true;
    enableGitIntegration = true;
    options.navigate = true;
  };

  programs.git = {
    enable = true;
    settings.core.pager = lib.mkIf (!isDarwin) (lib.getExe config.programs.delta.package);

    signing = {
      format = "ssh";
      key = "~/${sshKey}.pub";
      signByDefault = true;
    };
  };

  # Initialize this machine's key before Git reads its public half.
  home.activation.generateSSHKey =
    lib.hm.dag.entryBetween [ "gitAllowedSigners" ] [ "writeBoundary" ]
      ''
        (
          key="$HOME/${sshKey}"
          if [[ ! -e "$key" && ! -L "$key" && ! -e "$key.pub" && ! -L "$key.pub" ]]; then
            umask 077
            run mkdir -p "$HOME/.ssh"
            run ${pkgs.openssh}/bin/ssh-keygen -q -t ed25519 -N "" -f "$key" </dev/null
          elif [[ ! -f "$key" || ! -f "$key.pub" ]]; then
            echo "Incomplete SSH keypair at $key. Leaving existing files untouched." >&2
          fi
        )
      '';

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
