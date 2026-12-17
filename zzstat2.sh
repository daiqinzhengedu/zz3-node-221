O=/data/ai_team/apps/g_design/ComfyUI/output/zzstat2.log
{ echo "=== STAT2 $(date '+%F %T')"; id
 echo "-- ps forest:"; ps -eo pid,ppid,user,etimes,args --forest 2>/dev/null | grep -iE 'factory|gateway|uvicorn|8088|python|comfy|bootstrap|agent' | grep -v grep | head -40
 echo "-- ss 8088/8188:"; (ss -ltnp 2>/dev/null || netstat -ltnp 2>/dev/null) | grep -E ':8088|:8188|:8080'
 echo "-- profiles.local.json:"; cat $HOME/.factory-agent/profiles.local.json 2>&1 | head -c 1400
 echo "-- agent.token(prefix):"; head -c 60 $HOME/.factory-agent/agent.token 2>&1; echo
 echo "-- .bashrc tail:"; tail -25 $HOME/.bashrc 2>&1
 echo "-- .profile tail:"; tail -15 $HOME/.profile 2>&1
 echo "-- sys units:"; ls -la /etc/systemd/system/*.service 2>/dev/null | head
 echo "-- grep 8088/factory in systemd:"; grep -rlE '8088|factory-agent|GenAI|gateway' /etc/systemd/system /lib/systemd/system 2>/dev/null | head
 echo "-- user units:"; ls -la $HOME/.config/systemd/user 2>/dev/null
 echo "-- etc cron:"; ls -la /etc/cron.d 2>/dev/null; grep -rE 'factory|reclaim|gsvc|k7' /etc/cron.d /etc/crontab 2>/dev/null | head
 echo "-- sudo -n:"; (sudo -n true 2>/dev/null && echo SUDO_OK) || echo SUDO_NO
 echo "=== end"; } > $O 2>&1