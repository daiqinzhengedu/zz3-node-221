O=/data/ai_team/apps/g_design/ComfyUI/output/zzsrc3.log
D=$HOME/Game_AI_Factory_v0_2_3
{ echo "=== SRC3 $(date '+%F %T')"
 echo "-- sudotrue:"; (sudo -n true 2>&1 && echo SUDO_OK || echo SUDO_NO)
 echo "-- sudol:"; sudo -n -l 2>&1 | head -8
 echo "-- docker:"; (docker ps --format '{{.Names}}|{{.Image}}|{{.Status}}' 2>&1 | head -12)
 echo "-- running svcs:"; systemctl list-units --type=service --state=running --no-pager 2>&1 | grep -iE 'factory|agent|reset|provision|comfy|gpu|docker' | head
 echo "=== lifecycle.py ==="; cat "$D/agent/lifecycle.py" 2>&1 | head -c 3000
 echo "=== factory/app.py keys ==="; grep -nE "terminate|/v1/gpu|kill|reclaim|foreign|unexpected|signal|def |restart|reset" "$D/factory/app.py" 2>&1 | head -70
 echo "=== end"; } > $O 2>&1