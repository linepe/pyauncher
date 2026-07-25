#!/bin/bash

# Get the absolute path of the project directory
PROJECT_DIR=$(cd "$(dirname "$0")" && pwd)
INSTALL_DIR="$HOME/.local/share/pyauncher"
ICON_PATH="$INSTALL_DIR/interface.png"

# Create installation directory
mkdir -p "$INSTALL_DIR"

# Copy necessary files
cp "$PROJECT_DIR/main.py" "$INSTALL_DIR/"
cp "$PROJECT_DIR/requirements.txt" "$INSTALL_DIR/"
cp "$PROJECT_DIR/pics/interface.png" "$ICON_PATH"

# Create a virtual environment and install dependencies
VENV_DIR="$INSTALL_DIR/venv"
python3 -m venv "$VENV_DIR"
"$VENV_DIR/bin/python" -m pip install -r "$INSTALL_DIR/requirements.txt"

# Create the launch script
cat > "$INSTALL_DIR/launch.sh" << EOL
#!/bin/bash
VENV_PYTHON="$VENV_DIR/bin/python"
MAIN_SCRIPT="$INSTALL_DIR/main.py"
\$VENV_PYTHON \$MAIN_SCRIPT
EOL

# Make the launch script executable
chmod +x "$INSTALL_DIR/launch.sh"

# Create the .desktop file
cat > "$HOME/.local/share/applications/pyauncher.desktop" << EOL
[Desktop Entry]
Name=Pyauncher
Exec=$INSTALL_DIR/launch.sh
Icon=$ICON_PATH

# Create the .desktop file
cat > "$PROJECT_DIR/pyauncher.desktop" << EOL
[Desktop Entry]
Name=Pyauncher
Exec=$PROJECT_DIR/launch.sh
Icon=pyauncher
Type=Application
Categories=Utility;
EOL

echo "Pyauncher has been installed successfully!"
echo "You can now launch it from your application menu."
# Create the icon directory
mkdir -p ~/.local/share/icons/hicolor/48x48/apps/

# Copy the icon
cp "$PROJECT_DIR/pics/interface.png" ~/.local/share/icons/hicolor/48x48/apps/pyauncher.png

# Move the .desktop file
mv "$PROJECT_DIR/pyauncher.desktop" ~/.local/share/applications/

# Make launch.sh executable
chmod +x "$PROJECT_DIR/launch.sh"

echo "Pyauncher has been installed successfully!"
echo "You can now launch it from your application menu."
