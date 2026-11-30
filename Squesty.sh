#!/bin/bash

#uptime finna need to wait because i cant find a prop for it yet
#bugs(code breaking when device isnt connected)
deviceconnected(){
    connection=$(adb get-state)
    if [[ "$connection" == '' ]]; then
        clear
        echo "No Headsets connected"
        echo "Please connect your headset"
        exit
    else
        echo "Headset connected"
    fi
}
Testingforthefuckingloveofgod(){
    tempimg="0000000000000000000000000";
    tempfill="                          ";
    device=$(adb shell getprop ro.hardware);
    devicenick=$(adb shell settings get global device_name);
    model=$(adb shell getprop ro.product.model);
    brand=$(adb shell getprop ro.product.brand);
    locale=$(adb shell getprop persist.sys.locale);
    incremental=$(adb shell getprop ro.build.version.incremental);
    becurityPatch=$(adb shell getprop ro.build.version.security_patch);
    branch=$(adb shell getprop ro.build.branch);
    serial=$(adb shell getprop ro.boot.serialno);
    persist=$(adb shell getprop persist.sys.usb.config);
}
Gui(){
    clear
    echo "$tempimg      $device@$devicenick"
    echo "$tempimg      -----------"
    echo "$tempimg      Device: $device"
    echo "$tempimg      Model: $model"
    echo "$tempimg      Brand: $brand"
    echo "$tempimg      Serial: $serial"
    echo "$tempimg      Incremental: $incremental"
    echo "$tempimg      Security: $securityPatch"
    echo "$tempimg      Branch: $branch"
    echo "$tempimg      Locale: $locale"
    echo "$tempfill     Persist: $persist"
}

Shell(){
    read burber
    echo "$burber"
}
Functionf#cker3000(){
    deviceconnected
    Testingforthefuckingloveofgod
    clear
    Gui
    Shell
}

Boot(){
    if command -v adb > /dev/null; then
    Functionf#cker3000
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