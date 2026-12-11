# Omarchy Hyprland configuration

This directory contains the user's Hyprland configuration for Omarchy. It is
intended to be used as `~/.config/hypr`, linked to the `hypr` directory in the
`config.omarchy` repository. The Lua configuration loads Omarchy's defaults
first, then applies the user's overrides. It depends on Omarchy's bootstrap and
Lua helpers, so it is not a standalone Hyprland configuration.

## Files

  | File              | Purpose                                                              |
  | ---               | ---                                                                  |
  | `hyprland.lua`    | Loads Omarchy and user configuration; defines Obsidian window rules. |
  | `bindings.lua`    | Personal shortcuts and window behavior.                              |
  | `input.lua`       | Keyboard, mouse, and touchpad settings.                              |
  | `monitors.lua`    | Optional monitor configuration beyond the Omarchy monitor panel.     |
  | `looknfeel.lua`   | Hyprland appearance overrides.                                       |
  | `autostart.lua`   | User startup applications.                                           |
  | `hyprsunset.conf` | Night-light configuration.                                           |
  | `xdph.conf`       | Hyprland desktop-portal configuration.                               |
  | `.luarc.json`     | Lua editor settings for Hyprland's globals and stubs.                |

## Setup on a new system

Instructions for the user or an agent:

1. Confirm that this is an Omarchy installation with compatible Lua-based
   Hyprland configuration and Omarchy helpers. Check the installed defaults
   under `/usr/share/omarchy/default/hypr/` and the current Omarchy/Hyprland
   documentation before applying it to a different version.

2. Clone or locate `config.omarchy` and confirm that its `hypr` directory
   contains these files. Review the repository and its Git status. Do not
   overwrite local changes.

3. Inspect `~/.config/hypr`, including whether it is already a symlink. If it
   exists, compare its contents with the repository and discuss differences with
   the user. Preserve it in a uniquely named backup before replacing it; never
   delete it or overwrite an existing backup. If it already points to this
   repository, leave it in place.

4. Once the user approves the replacement, link the repository directory:

   ```bash
   ln -s "$HOME/Documents/config.omarchy/hypr" "$HOME/.config/hypr"
   ```

   Adjust the source path to the actual checkout. Run this only when
   `~/.config/hypr` does not exist, including as a dangling symlink. Verify the
   result with `readlink -f ~/.config/hypr`.

5. Review `input.lua`, `monitors.lua`, and `autostart.lua` for the new machine's
   hardware and installed applications before activating the configuration. The
   timestamp and date shortcuts in `bindings.lua` use `wtype`.

6. In a running Hyprland session, run `hyprctl reload` and then
   `hyprctl configerrors`. Resolve any reported errors and test important
   shortcuts. If validation fails, restore the preserved configuration and
   reload it; report any unresolved issue. Outside a running session, report
   that runtime validation still needs to be done.

Omarchy's monitor panel stores choices separately in
`~/.local/state/omarchy/monitors/settings`; they are not backed up by this
directory and normally override matching settings in `monitors.lua`. Configure
monitors for the new machine rather than assuming those settings were copied.

## Maintenance and safety

- Edit files in this repository or through `~/.config/hypr`; they are the same
  files when linked. Never edit packaged defaults in `/usr/share/omarchy/`.
- Check current bindings before changing them. Use `o.bind` for additions and
  `o.rebind` when replacing an existing binding; tell the user about conflicts.
- Consult the current official Hyprland window-rule documentation before adding
  or changing window rules; syntax can change between releases.
- After changes to Hyprland Lua files, reload and check configuration errors.
  `hyprsunset.conf` and `xdph.conf` are handled by separate processes, not
  validated by `hyprctl`.
- Omarchy updates and migrations can modify user configuration. Commit intended
  changes before an update, then review `git status` and `git diff` afterward;
  do not blindly revert migration changes. Confirm with the user before using
  any Omarchy refresh or reset command.
- Review files for secrets and machine-specific information before committing or
  pushing. A symlink alone is not a backup: commit and push the repository, and
  keep an independent backup when appropriate.
