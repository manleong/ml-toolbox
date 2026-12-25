#!/system/bin/sh
# Runs only if KernelSU boot stages work. Otherwise use the Action button.
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 5; done
sleep 60
sh /data/adb/modules/rpmh-fix/action.sh
