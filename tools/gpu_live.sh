#!/bin/bash
# gpu_live.sh "hi=50" "tex1=1" ...: GPU time (ms/frame) of each RECOMP_GPU_LIVE setting, in the scene the game is in
# (start the game with RECOMP_GPU_LIVE=<files>/live.txt RECOMP_GPU_FENCE_TRACE=1)
export ANDROID_ADB_SERVER_PORT=${ANDROID_ADB_SERVER_PORT:-5038}; F=/sdcard/Android/data/io.github.belmantegu.spelunkyvita/files
for v; do adb shell "echo '$v' > $F/live.txt; sleep 1.5; tail -n 1500 $F/session.log | grep 'gpu fence mark' | tail -n 200" | python3 -c '
import re,sys,collections
d=collections.defaultdict(float);fr=set();n=collections.Counter()
for l in sys.stdin:
    m=re.search(r"busy ([\d.]+) ms.*\[f(\d+) (?:tgt \S+ fmt \d+ (\S+))?.*?(?:: (\d+) draws)?",l)
    if m: k=m[3] or "present"; d[k]+=float(m[1]); fr.add(m[2])
print("%-28s total %.2f  "%(sys.argv[1],sum(d.values())/len(fr)),{k:round(v/len(fr),2) for k,v in d.items()})' "$v"; done; adb shell "echo rs=1 > $F/live.txt"
