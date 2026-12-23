#!/bin/zsh
# Runs once in the throwaway VM: a neutral, quiet macOS desktop in dark mode, with Gatekeeper on.
sudo spctl --global-enable 2>/dev/null || sudo spctl --master-enable; spctl --status
sw_vers -productVersion
for k in ComputerName LocalHostName HostName; do sudo scutil --set $k Mac; done
sudo systemsetup -setusingnetworktime off >/dev/null 2>&1; sudo systemsetup -settimezone Europe/Lisbon >/dev/null 2>&1
sudo pmset -a displaysleep 0 sleep 0; defaults -currentHost write com.apple.screensaver idleTime 0
defaults write -g AppleInterfaceStyle Dark          # dark mode; takes effect after the restart that follows
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock show-recents -bool false
defaults write -g AppleLocale en_GB; defaults write -g AppleLanguages -array en-GB
defaults write -g AppleICUForce24HourTime -bool true
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false
for k in ShowHardDrivesOnDesktop ShowExternalHardDrivesOnDesktop ShowRemovableMediaOnDesktop; do defaults write com.apple.finder $k -bool false; done
defaults write com.apple.finder DesktopViewSettings -dict IconViewSettings '{ arrangeBy=kind; backgroundColorBlue=1; backgroundColorGreen=1; backgroundColorRed=1; backgroundType=0; gridOffsetX=0; gridOffsetY=0; gridSpacing=70; iconSize=76; labelOnBottom=1; showIconPreview=1; showItemInfo=0; textSize=13; viewOptionsVersion=1; }'
defaults write com.apple.controlcenter "NSStatusItem Visible WiFi" -bool false
defaults write -g AppleKeyboardUIMode -int 0   # the image turns keyboard navigation on, which draws a focus ring on buttons
rm -rf ~/Desktop/*(N); tar xzf /tmp/desk.tgz -C ~/Desktop; ls ~/Desktop | wc -l
mkdir -p ~/Documents/Brands; cp ~/demo/northwind-learning.json "$HOME/Documents/Brands/Northwind Learning.json"; cp ~/demo/northwind-learning.svg "$HOME/Documents/Brands/Northwind Learning.svg"
