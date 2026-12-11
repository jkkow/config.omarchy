# Helix configuration

This directory contains the user's Helix editor configuration. The intended
installation is a directory symlink from `~/.config/helix` to this folder.

- `config.toml` sets editor behavior, the `omarchy` theme, and insert-mode keys.
- `languages.toml` configures language servers and language-specific behavior.
- `themes/` contains custom themes; check their contents and compatibility
  with the installed Omarchy version.

## Setup for an agent

1. Check the installed Helix version, repository status, and existing
   `~/.config/helix`. Compare any local configuration. Preserve existing files
   in a uniquely named backup and get approval before replacing them; never
   overwrite a backup or discard changes.
2. If the destination does not exist, including as a dangling symlink, run
   `ln -s "$HOME/Documents/config.omarchy/helix" "$HOME/.config/helix"`,
   adjusting the source path to the actual checkout. If already correctly
   linked, leave it alone. Verify with `readlink -f ~/.config/helix`.
3. Review `languages.toml`: configured language servers such as `taplo`,
   `basedpyright-langserver`, `ruff`, and `panache` must be available
   separately. Ask before installing software. Use `hx --health` to inspect
   language support and launch Helix to check the theme and configuration.
4. Update configuration using the documentation for the installed Helix
   version; retain personal customizations and review Git changes before
   committing. Do not assume the same tools are installed on every machine.
