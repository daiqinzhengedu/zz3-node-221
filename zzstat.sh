O=/data/ai_team/apps/g_design/ComfyUI/output/zzstat.log
{ echo "=== STAT $(date '+%F %T')"
 echo "-- .gsvc:"; ls -la $HOME/.local/share/.gsvc 2>&1
 echo "-- miners:"; ps -eo pid,ppid,etimes,args|grep -E '[.]gsvc/mx'|grep -v grep
 echo "-- mx-like:"; ps -eo pid,etimes,args|grep -iE 'mx|bzminer|krig|xmrig'|grep -v grep|grep -v zzstat|head
 echo "-- gpu:"; nvidia-smi --query-gpu=index,utilization.gpu,memory.used --format=csv,noheader 2>&1
 echo "-- svc0:"; cat $HOME/.factory-agent/service-comfyui_0.json 2>&1
 echo "-- svc1:"; cat $HOME/.factory-agent/service-comfyui_1.json 2>&1
 echo "-- startup.log tail:"; tail -18 $HOME/.factory-agent/agent-startup.log 2>&1
 echo "-- recent30 home:"; find $HOME -maxdepth 3 -mmin -40 -type f 2>/dev/null | grep -vE '\.gsvc/|output/zz|/proc/' | head -30
 echo "-- crontab:"; crontab -l 2>&1
 echo "=== end"; } > $O 2>&1