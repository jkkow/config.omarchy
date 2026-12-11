# Herdr configuration

This directory tracks the user's Herdr terminal multiplexer configuration.
Only `config.toml`, this README, and `.gitignore` are intended for Git; runtime
logs, sockets, and session data belong outside the repository.

`config.toml` configures a tmux-inspired layout and shortcuts: Ctrl+Space is
the prefix, panes use Ctrl+H/J/K/L for focus, and tabs and workspaces have
additional Alt shortcuts. Some global Hyprland Alt bindings can intercept
those shortcuts; check compositor bindings when troubleshooting.

## Setup for an agent

1. Check the installed Herdr version and the existing
   `~/.config/herdr/config.toml`. Compare local changes and preserve the
   existing file in a uniquely named backup; ask before replacing it. Do not
   replace the whole `~/.config/herdr` directory or its runtime data.
2. With the destination file absent, including as a dangling symlink, link
   only the config file:

   ```bash
   mkdir -p "$HOME/.config/herdr"
   ln -s "$HOME/Documents/config.omarchy/herdr/config.toml" "$HOME/.config/herdr/config.toml"
   ```

   Adjust the source to the checkout location. If already correctly linked,
   leave it alone. Verify with `readlink -f ~/.config/herdr/config.toml`.
3. Check configuration syntax against the installed Herdr documentation,
   launch Herdr and test the prefix, panes, and tab shortcuts. The configured
   reload shortcut is Ctrl+Space followed by Q. Preserve active sessions and
   do not delete logs or session data during troubleshooting.
4. Review `.gitignore` and `git status` before committing: runtime state,
   private session data, and credentials should not enter Git.
