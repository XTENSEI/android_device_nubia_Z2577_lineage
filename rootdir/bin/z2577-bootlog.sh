#!/system/bin/sh
# Copy the logs of a boot that may not reach the home screen

out=/data/local/tmp/z2577-bootlog
mkdir -p "$out"

i=0
while [ "$i" -lt 10 ]; do
    sleep 30
    dmesg > "$out/dmesg.txt" 2>/dev/null
    logcat -b all -d -v threadtime > "$out/logcat.txt" 2>/dev/null
    cp -f /sys/fs/pstore/* "$out/" 2>/dev/null
    chmod 0644 "$out"/* 2>/dev/null
    i=$((i + 1))
done
