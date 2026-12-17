#!/system/bin/sh
# Capture the boot log into metadata, which outlives the guest userdata

out=/metadata/z2577-bootlog
mkdir -p "$out" 2>/dev/null

i=0
while [ "$i" -lt 12 ]; do
    dmesg > "$out/dmesg.txt" 2>/dev/null
    ps -A > "$out/ps.txt" 2>/dev/null
    getprop > "$out/props.txt" 2>/dev/null
    logcat -b all -d -v threadtime > "$out/logcat.txt" 2>/dev/null
    cp -f /sys/fs/pstore/* "$out/" 2>/dev/null
    chmod 0644 "$out"/* 2>/dev/null
    sleep 15
    i=$((i + 1))
done
