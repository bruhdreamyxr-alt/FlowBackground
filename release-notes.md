# Flow Background v1.0.97

## What's new

The panel now matches your After Effects interface theme automatically,
including dark, medium, and light Appearance settings. It also updates the
accent color when the AE system highlight changes.

Developer reload was redesigned for workspace-linked testing, and narrow panels
now keep controls readable when resized.

The background engine now avoids redundant CSS updates, polls less frequently,
and skips hidden-panel scans to reduce movement stutter.

## Current features

- Animated and still backgrounds, updated live from your pictures folder.
- Controls for picture fit, veil, glass, and Flow panel colours.
- Custom looks that you can save, apply, rename, and delete. There are no
  built-in starter looks; **Default look** restores the default settings.
- One-time engine installation into Flow, plus removal and diagnostics.
- Manual update checks and a quiet check when the panel starts.

## Signing certificate change

This version uses a new signing certificate because the previous private
certificate was exposed in the public Git history. ZXP Installer may not allow
this version to replace the older-signed extension in place. If installation
fails, uninstall the old Flow Background extension, then install this version.

For installation, usage, and testing instructions, see [README.md](./README.md).