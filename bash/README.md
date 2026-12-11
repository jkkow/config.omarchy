# Bash configuration

This directory stores the user's Omarchy Bash configuration. The intended
installation is a file symlink from `~/.bashrc` to `bash/.bashrc` in this
repository. The file loads Omarchy's Bash bootstrap and interactive defaults,
so check compatibility with the installed Omarchy version before using it
elsewhere.

## Configuration

`.bashrc` contains editor aliases and environment variables, a Yazi wrapper
that changes to the last visited directory, vi-style command-line editing,
history preferences, and optional `eza`, `fzf`, and Cargo integration. It
references Helix, Yazi, `fd`, and other tools; inspect the file for current
dependencies and check their availability on a new machine.

## Setup and maintenance

1. Review the repository's changes and existing `~/.bashrc`, including whether
   it is a symlink. Compare local customizations; preserve the existing file
   in a uniquely named backup and obtain approval before replacing it. Do not
   overwrite a backup or discard user changes.
2. If `~/.bashrc` is absent, including as a dangling symlink, link the file:
   `ln -s "$HOME/Documents/config.omarchy/bash/.bashrc" "$HOME/.bashrc"`.
   Adjust the source to the actual checkout. Do not link the whole folder.
3. Verify with `readlink -f ~/.bashrc` and `bash -n ~/.bashrc`; test in a new
   interactive Bash session without closing the existing shell. Check that
   Omarchy's bootstrap and requested tools work.
4. Keep private tokens and machine-specific secrets out of the repository.
   Review changes with Git before committing or pushing.

For desktop-wide environment variables, use Omarchy's UWSM environment
configuration rather than assuming interactive Bash exports apply to GUI apps.
