# Disable Super+1..9 app switching (to free those shortcuts)
for i in {1..9}; do
  gsettings set org.gnome.shell.keybindings switch-to-application-$i "[]"
done

# Set Super+1..8 to switch workspaces
# Set Shift+Super+1..8 to move windows between workspaces
for i in {1..8}; do
  gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-$i "['<Super>$i']"
  gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-$i "['<Shift><Super>$i']"
done

# Fix workspace count to 8 (disable dynamic)
gsettings set org.gnome.mutter dynamic-workspaces false
gsettings set org.gnome.desktop.wm.preferences num-workspaces 8

echo "✅ Workspace shortcuts set:"
echo "   Super+1..8 → Switch workspace"
echo "   Shift+Super+1..8 → Move window to workspace"
echo "   Disabled Super+1..9 app shortcuts"
