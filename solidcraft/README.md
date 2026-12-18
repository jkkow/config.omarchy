# SolidCraft configuration

This directory stores exported SolidCraft profiles for sharing configuration
across devices. It is not a live configuration directory and does not need to
be symlinked into `~/.config`.

- `jkko-0.67.solidcraft-profile.json` is an exported profile containing
  preferences, workspace panel layouts, toolbar settings, and favourites.

## Sync a profile

1. On the source device, export the profile from SolidCraft and save it in this
   directory. Review the exported file and Git changes before committing and
   syncing the repository.
2. On the destination device, update the repository and, if needed, export its
   existing profile as a backup before importing.
3. Use SolidCraft's profile import feature to select the JSON file, then apply
   the imported profile in SolidCraft. Check the preferences and workspace
   layout after importing; compatibility can vary between app versions.

Syncing the repository alone does not apply profile changes. Repeat the export
and import process when updating settings on other devices.
