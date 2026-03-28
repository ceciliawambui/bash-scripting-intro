#!/bin/bash

# Echo prints text on the terminal
echo "============================"
echo "    DISK CLEANER STARTING   "
echo "============================"

echo ""
echo "Disk usage BEFORE cleaning:"

df -h / #shows disk usage of your root partition. -h means "human readable in GB/MB"

echo ""
echo "Step 1: Clearing APT cache..."

sudo apt-get clean -y #sudo runs the command as administrator
sudo apt-get autoclean -y # ubuntu saves the installer files and these commands delete them since they are no longer needed


echo "Step 2: Removing unused packages..."
sudo apt-get autoremove -y  # removes packages that were installed as dependencies but no longer needed by anything


echo "Step 3: Clearing sytem logs older than 7 days..."
sudo journalctl --vacuum-time=7d # Ubuntu keeps system logs forevre by default, this command deleted logs older than 7 days

echo "Step 4: Emptying the Trash..."
rm -rf ~/.local/share/Trash/files/* # forcefuly deletes files and folders, this empties the trash bin
rm -rf ~/.local/share/Trash/info/*

echo "Step 5: Clearing temp files..."
rm -rf /temp/* # ubuntu uses this for temporary files, safe to delete as it refills on its own

echo ""
echo "Disk usage AFTER cleaning:"
df -h /


echo ""
echo "Cleanup complete!"




