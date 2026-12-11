# OpenCode configuration

This folder holds the user's global OpenCode configuration and custom
integrations. The intended installation is a directory symlink from
`~/.config/opencode` to this folder. Consult the current
[OpenCode configuration documentation](https://opencode.ai/docs/config) and
the installed version before making changes.

## Contents

- `opencode.json` contains global server settings, including the selected
  model, permissions, and an absolute path to `personal-instructions.md`.
- `cli.json` contains CLI settings. `tui.jsonc` and other files may reflect
  existing or legacy integrations; inspect compatibility before changing them.
- `agents/`, `commands/`, `skills/`, and `plugins/` contain custom definitions
  and integrations. Inspect their contents and symlinks rather than assuming
  all dependencies are included in the repository.
- `herdr-tui-session.js` and `herdr-opencode/` support a Herdr integration;
  check the related configuration and installed dependencies before use.
- `service.json` is ignored by the repository and may be machine-specific or
  sensitive. Do not publish, copy blindly, delete, or recreate it without
  understanding the installed OpenCode version and user setup.

## Setup for an agent

1. Inspect the repository status and the existing `~/.config/opencode`,
   including symlinks and ignored files. Compare configuration, credentials,
   plugins, and local changes. Obtain approval and preserve the existing
   directory in a uniquely named backup before replacing it. Do not discard
   user data or overwrite an existing backup.
2. With the destination absent, including as a dangling symlink, run
   `ln -s "$HOME/Documents/config.omarchy/opencode" "$HOME/.config/opencode"`.
   Adjust the source to the actual checkout. If already correctly linked, leave
   it alone. Verify with `readlink -f ~/.config/opencode`.
3. Review absolute paths in `opencode.json` and other files for the new
   username and checkout. Verify referenced instructions, custom skills,
   plugins, models, and external tools exist and are compatible. Provider
   authentication and other machine-local files may need separate setup;
   never commit credentials or request a secret in chat.
4. Check the current OpenCode documentation and configuration diagnostics,
   then test the intended model, instructions, and integrations without
   exposing private data. Report unavailable dependencies or authentication
   instead of silently replacing settings. OpenCode reloads configuration
   changes; use `/reload` if needed, rather than restarting its service.

Review `git status` and `git diff` after changes. Keep ignored runtime data,
credentials, logs, and sensitive configuration out of Git.
