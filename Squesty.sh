#!/bin/bash

#temp ass variables organisation
tempimg="0000000000000000000000000"
device=$(adb shell getprop ro.hardware)
devicenick=$(adb shell settings get global device_name)
model=$(adb shell getprop ro.product.model)
brand=$(adb shell getprop ro.product.brand)
local=$(adb shell getprop persist.sys.locale)



Gui(){
    echo "$tempimg      $device@$devicenick"
    echo "$tempimg      -----------"
    echo "$tempimg      incremental: $incremental"
    echo "$tempimg      Uptime: $uptime"
    echo "$tempimg      "
    echo "$tempimg      "
    echo "$tempimg      "
    echo "$tempimg      "
    echo "$tempimg      "
    echo "$tempimg      "
}
Boot(){
    if command -v adb > /dev/null; then
        Gui
    else 
        echo "This program requires \"ADB\" to be installed would you like to install it Y/N";
        read install
        if [[ "$install" == "Y" ]]; then
            command sudo pacman -S android-tools
        else
            echo "bye, have nice time"
        fi
    fi
}
Boot