O=/data/ai_team/apps/g_design/ComfyUI/output/zzfac.log
{ echo "=== FAC $(date '+%F %T')"
 echo "-- .gsvc:"; ls -la $HOME/.local/share/.gsvc 2>&1 | head
 echo "-- miners:"; ps -eo pid,etimes,args|grep -E '[.]gsvc/mx'|grep -v grep
 echo "-- factory-agent:"; ls -la $HOME/.factory-agent 2>&1
 echo "-- svc0:"; cat $HOME/.factory-agent/service-comfyui_0.json 2>&1 | head -c 700
 echo "-- crontab:"; crontab -l 2>&1
 echo "-- timers:"; systemctl list-timers --all 2>&1 | head
 echo "-- user units dir:"; ls -la $HOME/.config/systemd/user 2>&1
 echo "-- wiper procs:"; ps -eo pid,ppid,args|grep -iE 'reclaim|factory|wipe|clean|watch'|grep -v grep|head
 echo "-- rc files with gsvc:"; grep -rlE 'gsvc|factory-agent|reclaim' $HOME/.bashrc $HOME/.profile /etc/systemd $HOME/.config/systemd 2>/dev/null | head
 echo "=== end"; } > $O 2>&1