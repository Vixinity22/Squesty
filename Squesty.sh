#!/bin/bash

#this organisation sucks so bad il give it to later me instead.
Deviceconnected(){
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
Deviceconnected

tempimg="0000000000000000000000000";
tempfill="                          ";
device=$(adb shell getprop ro.hardware);
devicenick=$(adb shell settings get global device_name);
model=$(adb shell getprop ro.product.model);
brand=$(adb shell getprop ro.product.brand);
locale=$(adb shell getprop persist.sys.locale);
incremental=$(adb shell getprop ro.build.version.incremental);
securityPatch=$(adb shell getprop ro.build.version.security_patch);
branch=$(adb shell getprop ro.build.branch);
serial=$(adb shell getprop ro.boot.serialno);
persist=$(adb shell getprop persist.sys.usb.config);
user=$(adb shell dumpsys trust | grep User | sed 's/^.*"\([^"]*\)".*$/\1/')

battery=$(adb shell dumpsys battery | grep level: | sed  's/ //g' );
battery2="${battery//level:/}%"

root(){
    rootcheck=$(grep $incremental incrementals.json)
    if [[ "$rootcheck" == '' ]]; then
        rootable="False"
    else
        rootable="True"
    fi 
}
sandbox(){
    echo temp
}

Gui(){
    gputemp=$(adb shell cat /sys/class/kgsl/kgsl-3d0/temp)
    gputemp2="$((gputemp/1000)) degres"
    echo "Loading..."
    #you might think this is dumb why i would do this....
    #and you would be right
    #found out this takes so long to filter thru, but you know what... this isn't my problem anymore
    uptime=$(adb shell dumpsys DumpsysProxy | grep "Uptime")
    uptime2="${uptime//Uptime: /}"
    IP=$(adb shell dumpsys CompanionService | grep "Wifi IP address:")
    IP2="${IP//Wifi IP address: /}"
    echo "Loaded"
    clear

    echo "$tempimg      $user@$device"
    echo "$tempimg      -----------"
    echo "$tempimg      Device: $device, Model: $model"
    echo "$tempimg      Serial: $serial"
    echo "$tempimg      Incremental: $incremental, Rootable: $rootable"
    echo "$tempimg      Security: $securityPatch"
    echo "$tempimg      Branch: $branch"
    echo "$tempimg      Uptime: $uptime2"
    echo "$tempimg      Battery: $battery2"
    echo "$tempimg      Gpu temp: $gputemp2"
    echo "$tempimg      Locale: $locale"
    echo "$tempfill     Persist: $persist"
    echo "$tempfill     IP Address: $IP2"
    echo "Welcome to Squesty..."

    echo "WARNING! Please know what you are doing in some incident's u may brick you're headset"
    echo "WARNING! DO NOT WRITE TO /abl or /xbl, or then you would have a HARD BRICKED Headset"
    echo ""
}

Shell(){
    read command
    shopt -s nocasematch
    case $command in
        exit) exit;;
        clear) clear;;
        test) sandbox;;
        fastfetch) Gui;;
        Home) Gui;;
        *) command adb $command;;
    esac
    Shell
}
States(){
    root
    clear
    Gui
    Shell
}

Boot(){
    if command -v adb > /dev/null; then
    States
    else 
        echo "This program requires \"ADB\" to be installed would you like to install it Y/N";
        read install
        shopt -s nocasematch
        if [[ "$install" == "Y" ]]; then
            command sudo pacman -S android-tools
        else
            echo "bye, have nice time"
        fi
    fi
}
Boot