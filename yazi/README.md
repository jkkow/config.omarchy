# Yazi configuration

This folder contains the user's Yazi file-manager configuration. The intended
installation is a directory symlink from `~/.config/yazi` to this folder.

- `yazi.toml` configures layout, previews, and file-opening rules; text editing
  uses Helix.
- `keymap.toml` contains custom shortcuts; `theme.toml` selects appearance.
- `package.toml` records flavor dependencies, and `flavors/` contains the
  available local flavor files. Check the installed files and Git status
  before changing or reinstalling dependencies.

The Bash configuration in `../bash/.bashrc` defines an optional `yazi`
wrapper that changes the shell to Yazi's last directory on exit; the Yazi
configuration alone does not install that wrapper.

## Setup for an agent

1. Check the installed Yazi version, Git status, and existing
   `~/.config/yazi`. Compare existing settings, including plugins and flavors.
   Preserve the existing folder in a uniquely named backup and ask before
   replacing it. Do not overwrite a backup or discard user changes.
2. If the destination is absent, including as a dangling symlink, run
   `ln -s "$HOME/Documents/config.omarchy/yazi" "$HOME/.config/yazi"`,
   adjusting the source to the actual checkout. If it is already linked
   correctly, leave it in place. Verify with `readlink -f ~/.config/yazi`.
3. Check that Helix and any needed preview tools are installed. Start Yazi
   and test the theme, navigation, previews, and text-file opener. Consult
   the installed Yazi documentation before changing configuration or
   installing missing dependencies; ask the user before network installs.
4. Review any changes to flavors, plugins, or generated files with Git before
   committing. Do not remove user data or replace existing plugins blindly.
