O=/data/ai_team/apps/g_design/ComfyUI/output/zzstat3.log
{ echo "=== STAT3 $(date '+%F %T')"; P=1482773
 echo "cwd=$(readlink /proc/$P/cwd 2>&1)"; echo "exe=$(readlink /proc/$P/exe 2>&1)"; echo "cmd=$(tr '\0' ' ' </proc/$P/cmdline 2>&1)"
 grep -E 'PPid|^Uid' /proc/$P/status 2>&1
 PY=$(readlink /proc/$P/exe 2>/dev/null)
 echo "-- pkg:"; "$PY" -c "import agent,os;print(os.path.dirname(agent.__file__))" 2>&1 | head -3
 SRC=$("$PY" -c "import agent,os;print(os.path.dirname(agent.__file__))" 2>/dev/null)
 echo "-- source grep:"; grep -rnE 'crontab|gsvc|pkill|killall|kill |-9|reclaim|nvidia|rmtree|os\.system|subprocess|miner|bzminer' "$SRC" 2>/dev/null | grep -vE '\.pyc' | head -50
 echo "-- files:"; ls -la "$SRC" 2>&1 | head -20
 echo "-- user systemd:"; ls -la $HOME/.config/systemd/user 2>&1
 echo "-- linger:"; loginctl show-user maximizeradmin 2>/dev/null | grep -i linger
 echo "-- systemctl user svc:"; systemctl --user list-units --type=service --all 2>&1 | head
 echo "-- shortlived:"; for p in 1170902 1170906 1171167 1171175; do echo "$p cwd=$(readlink /proc/$p/cwd 2>/dev/null) cmd=$(tr '\0' ' ' </proc/$p/cmdline 2>/dev/null)"; done
 echo "-- who refs 8810/agent.app:"; grep -rlnE '8810|agent\.app' $HOME /data/ai_team/apps/g_design 2>/dev/null | grep -vE '\.log|\.pyc' | head
 echo "=== end"; } > $O 2>&1