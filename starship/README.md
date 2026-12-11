# Starship prompt configuration

`starship.toml` defines the user's Starship prompt, including a Tokyo Night
palette, Git and language modules, and symbols that require a compatible
icon font. The intended installation is a file symlink at
`~/.config/starship.toml`.

## Setup for an agent

1. Confirm Starship is installed and inspect the current
   `~/.config/starship.toml` and repository status. Compare any existing
   settings; obtain approval and preserve the existing file in a uniquely
   named backup before replacing it.
2. With the destination absent, including as a dangling symlink, link it:
   `ln -s "$HOME/Documents/config.omarchy/starship/starship.toml" "$HOME/.config/starship.toml"`.
   Adjust the source path to the actual checkout. If already correctly linked,
   leave it alone. Verify with `readlink -f ~/.config/starship.toml`.
3. Confirm the user's shell initializes Starship; the TOML file alone does
   not activate the prompt. Omarchy may provide that initialization, so inspect
   existing shell setup before adding another initialization. Test in a new
   interactive shell and inspect `starship explain` if needed.
4. Use the installed Starship documentation when editing modules and check
   font support if symbols display incorrectly. Do not store secrets in the
   prompt configuration; review changes before committing.
