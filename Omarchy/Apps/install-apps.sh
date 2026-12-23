#!/usr/bin/env bash
# Extra Omarchy apps from README.md (Installed apps). Sudo for Typora, Qutebrowser, GNOME Podcasts, WeasyPrint, and MEGA.
set -euo pipefail

# Omarchy package installs
omarchy install terminal ghostty
omarchy install browser brave-origin

# Qutebrowser
omarchy pkg add qutebrowser

omarchy install editor zed

# GNOME Podcasts
omarchy pkg add gnome-podcasts

# WeasyPrint
omarchy pkg add python-weasyprint

# Typora
omarchy pkg add typora
xdg-mime default typora.desktop text/markdown text/x-markdown

# Omarchy plugin installs
# (pattern: try update, try install when update fails)
omarchy plugin update omamail || \
  omarchy plugin add https://github.com/huacnlee/omamail.git --enable --yes

# Workspace Layout
omarchy plugin update bjarneo.workspace-layout || \
  omarchy plugin add https://github.com/bjarneo/omarchy-workspace-layout --enable --yes

# MEGA Desktop & CMD (AUR)
omarchy pkg aur add megasync megacmd
