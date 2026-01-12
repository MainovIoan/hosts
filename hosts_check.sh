#!/usr/bin/env bash

check_host_ip() {
  host="$1"
  ip="$2"
  dns="$3"

  resolved="$(nslookup "$host" "$dns" 2>/dev/null | awk '/^Address: / {print $2}' | tail -n 1)"

  if [ -n "$resolved" ] && [ "$resolved" != "$ip" ]; then
    echo "Bogus IP for $host in /etc/hosts!"
  fi
}

DNS_SERVER="${1:-8.8.8.8}"

while read -r ip host rest; do
  [ -z "$ip" ] && continue
  case "$ip" in
    \#*) continue ;;
  esac

  if echo "$ip" | grep -Eq '^([0-9]{1,3}\.){3}[0-9]{1,3}$' && [ -n "$host" ]; then
    check_host_ip "$host" "$ip" "$DNS_SERVER"
  fi
done < /etc/hosts

