#!/bin/bash
# Reads the Bambu printer serial number from its TLS certificate and copies it to the clipboard.

DEFAULT_IP="192.168.1.74"

read -r -p "Printer IP [$DEFAULT_IP]: " IP
IP="${IP:-$DEFAULT_IP}"

SN=$(echo | openssl s_client -connect "$IP:8883" 2>/dev/null \
  | openssl x509 -noout -subject 2>/dev/null \
  | sed -n 's/.*CN *= *//p' | tr -d '[:space:]')

if [ -z "$SN" ]; then
  echo
  echo "Could not read the serial from $IP. Check that the printer is on, LAN Only is enabled, and the IP is right."
else
  printf "%s" "$SN" | pbcopy
  echo
  echo "Serial number: $SN"
  echo "Copied to clipboard. Paste it into Orca with Cmd+V."
fi

echo
read -r -n 1 -p "Press any key to close..."
