#!/usr/bin/env bash
docker ps --format '{{.Names}}|{{.Status}}' 2>/dev/null | while IFS='|' read -r cname cstatus; do
  label=$(echo "$cstatus" | awk '{print $1}')
  if [ "$label" = "Up" ]; then
    printf '${color1}[UP]${color}  %-22s${alignr}${color2}%s${color}\n' "$cname" "$label"
  else
    printf '${color5}[DOWN]${color}  %-22s${alignr}${color}%s${color}\n' "$cname" "$label"
  fi
done
