#!/bin/bash
Boot(){
    if command -v adb > /dev/null; then
        command adb version
    else 
        echo "adb uninstalled would you like to install it? Y/N";
        read install
        if [[ "$install" == "Y" ]]; then
            command sudo pacman -S android-tools
        else
            echo "bye, have nice time"
        fi
    fi
}
Boot

#finely made the installer install the packages