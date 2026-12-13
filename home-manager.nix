{ config, lib, ... }:
let
  dotfiles = "${config.home.homeDirectory}/.dotfiles";
in
{
  home.file =
    lib.genAttrs
      [
        ".aerospace.toml"
        ".bash_prompt"
        ".tmux.conf"
        ".zsh_prompt"
        ".config/Code/User/keybindings.json"
        ".config/Code/User/settings.json"
        ".config/Cursor/User/keybindings.json"
        ".config/Cursor/User/settings.json"
        ".config/btop/btop.conf"
        ".config/ghostty/config"
        ".config/hypr/autostart.conf"
        ".config/hypr/bindings.conf"
        ".config/hypr/hyprbuntu-binds.conf"
        ".config/hypr/hypridle.conf"
        ".config/hypr/hyprland.conf"
        ".config/hypr/hyprlock.conf"
        ".config/hypr/hyprpaper.conf"
        ".config/hypr/hyprsunset.conf"
        ".config/hypr/input.conf"
        ".config/hypr/looknfeel.conf"
        ".config/hypr/monitors.conf"
        ".config/hypr/xdph.conf"
        ".config/linearmouse/linearmouse.json"
        ".config/walker/config.toml"
        ".config/waybar/config.jsonc"
        ".config/waybar/style.css"
      ]
      (path: {
        source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}";
      });
}
