#!/bin/bash

# Remove the installation directory
rm -rf ~/.local/share/pyauncher

# Remove the .desktop file
rm -f ~/.local/share/applications/pyauncher.desktop

# Remove the icon
rm -f ~/.local/share/icons/hicolor/48x48/apps/pyauncher.png

echo "Pyauncher has been uninstalled successfully."
