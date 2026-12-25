#!/system/bin/sh
M=/data/adb/modules/rpmh-fix
LOG=/data/adb/rpmh-fix.log
echo "$(date) apply" > $LOG
ok=0; n=0
for d in /sys/class/devfreq/soc:qcom,cpu*; do
  n=$((n+1))
  echo performance > "$d/governor" 2>>$LOG
  g=$(cat $d/governor)
  [ "$g" = "performance" ] && ok=$((ok+1))
  echo "$(basename $d) -> $g" | tee -a $LOG
done
B=$(cat /proc/sys/kernel/random/boot_id | cut -c1-8)
if [ $ok -eq $n ]; then S="ON ($ok/$n) since $(date "+%m-%d %H:%M")"; else S="FAILED ($ok/$n) at $(date "+%m-%d %H:%M")"; fi
sed -i "s|^description=.*|description=Status: $S. Restart turns it off. Tap Action after each restart.|" $M/module.prop
echo "$B" > $M/.boot_id
echo "Status: $S"
echo ""; echo "Fix is applied. Press Back to return."; sleep 300
