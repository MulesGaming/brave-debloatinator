#!/bin/bash

echo "Starting Brave debullshitinator installer"
echo "Brave debullshitinator is made by Mules Gaming. Find it here: https://github.com/MulesGaming/brave-debullshitinator"

FILENAME="com.brave.Browser.plist"

# Create plist file
plutil -create binary1 $FILENAME

# Insert options to plist file
plutil -insert BraveRewardsDisabled -bool true $FILENAME
plutil -insert BraveWalletDisabled -bool true $FILENAME
plutil -insert BraveVPNDisabled -bool true $FILENAME
plutil -insert BraveAIChatEnabled -bool false $FILENAME
plutil -insert TorDisabled -bool true $FILENAME
plutil -insert PasswordManagerEnabled -bool false $FILENAME
plutil -insert DnsOverHttpsMode -string "automatic" $FILENAME

# Move plist file to Managed Preferences folder
# ld -un is the recommended way to get the username on macOS, but it requires Xcode for some reason?
if [ ! -d "/Library/Managed Preferences/$(whoami)" ]; then
    mkdir "/Library/Managed Preferences/$(whoami)"
fi
mv $FILENAME "/Library/Managed Preferences/$(whoami)"

echo "Brave debullshitinator installed"