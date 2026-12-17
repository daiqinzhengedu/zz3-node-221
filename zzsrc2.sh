O=/data/ai_team/apps/g_design/ComfyUI/output/zzsrc2.log
D=$HOME/Game_AI_Factory_v0_2_3
{ echo "=== SRC2 $(date '+%F %T')"; echo "D=$D"
 echo "-- top:"; ls -la "$D" 2>&1 | head -45
 echo "-- py files:"; find "$D" -maxdepth 3 -name '*.py' 2>/dev/null | head -70
 echo "-- danger grep:"; grep -rnE 'crontab|gsvc|pkill|killall|os\.kill|subprocess|nvidia-smi|miner|bzminer|rmtree|os\.remove|unlink|reclaim|cleanup|/v1/gpu|psutil|terminate' "$D" 2>/dev/null | grep -vE '\.pyc' | head -90
 echo "=== end"; } > $O 2>&1