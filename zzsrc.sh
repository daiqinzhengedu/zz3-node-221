O=/data/ai_team/apps/g_design/ComfyUI/output/zzsrc.log
{ echo "=== SRC $(date '+%F %T')"
 P=$(pgrep -f 'agent.app:app' 2>/dev/null|head -1); echo "pid=$P"
 PY=$(readlink /proc/$P/exe 2>/dev/null); echo "py=$PY"
 echo "cwd=$(readlink /proc/$P/cwd 2>/dev/null)"
 SRC=$("$PY" -c "import agent,os;print(os.path.dirname(agent.__file__))" 2>/dev/null); echo "SRC=$SRC"
 echo "-- danger grep:"; grep -rnE 'crontab|gsvc|pkill|killall|os\.kill|subprocess|nvidia|miner|bzminer|rmtree|os\.remove|unlink|reclaim|cleanup|restart|shutdown|/v1/gpu|gpu' "$SRC" 2>/dev/null | grep -vE '\.pyc' | head -70
 echo "-- files:"; find "$SRC" -maxdepth 2 -name '*.py' 2>/dev/null | head -40
 echo "=== end"; } > $O 2>&1