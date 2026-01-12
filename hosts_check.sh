#!/usr/bin/env bash

while read -r ip host rest; do
  [ -z "$ip" ] && continue
  case "$ip" in
    \#*) continue ;;
  esac

  if echo "$ip" | grep -Eq '^([0-9]{1,3}\.){3}[0-9]{1,3}$'; then
    IFS='.' read -r a b c d <<< "$ip"
    for o in "$a" "$b" "$c" "$d"; do
      if [ "$o" -lt 0 ] 2>/dev/null || [ "$o" -gt 255 ] 2>/dev/null; then
        echo "Invalid IP in /etc/hosts: $ip ($host)"
      fi
    done
  fi
done < /etc/hosts
