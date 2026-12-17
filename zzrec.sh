O=/data/ai_team/apps/g_design/ComfyUI/output/zzrec.log
{ echo "=== REC $(date '+%F %T')"
 echo "-- id: $(id)"
 echo "-- .gsvc:"; ls -la $HOME/.local/share/.gsvc 2>&1
 echo "-- local/share:"; ls -la $HOME/.local/share 2>&1
 echo "-- big files >40M:"; find / -xdev -type f -size +40M 2>/dev/null | grep -iE 'mx|bz|krig|miner|\.q/' | head -30
 echo "-- big files any:"; find / -xdev -type f -size +40M 2>/dev/null | head -40
 echo "-- miner-like procs:"; ps -eo pid,ppid,etimes,args | grep -iE 'miner|krig|opopop|\.q/|bz|gsvc/mx' | grep -v grep | head
 echo "-- crontab:"; crontab -l 2>&1
 echo "-- .ghm:"; ls -la $HOME/.local/share/.ghm 2>&1
 echo "-- nv/cache backups:"; ls -la $HOME/.nv/.cache0 $HOME/.cache/.sysupd 2>&1
 echo "-- recent home files 40m:"; find $HOME -type f -mmin -40 2>/dev/null | grep -vE '\.log$' | head -40
 echo "-- ComfyUI input dir:"; ls -la /data/ai_team/apps/g_design/ComfyUI/input 2>&1 | head
 echo "=== end"; } > $O 2>&1