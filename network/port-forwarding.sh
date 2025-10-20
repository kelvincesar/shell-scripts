#!/bin/bash

if [ "$#" -ne 4 ]; then
  echo "Usage: $0 <source_interface> <destination_interface> <destination_ip> <port>"
  echo "Example: /port_forwarding.sh wlp5s0 enp0s20f0u4 10.1.52.203 4840"
  exit 1
fi

SOURCE_INTERFACE=$1
DESTINATION_INTERFACE=$2
DESTINATION_IP=$3
PORT=$4


# Add iptables rules for port forwarding
echo "Setting up iptables rules..."
sudo iptables -t nat -A PREROUTING -i "$SOURCE_INTERFACE" -p tcp --dport "$PORT" -j DNAT --to-destination "$DESTINATION_IP:$PORT"
sudo iptables -t nat -A POSTROUTING -o "$DESTINATION_INTERFACE" -p tcp --dport "$PORT" -d "$DESTINATION_IP" -j MASQUERADE


echo "Port forwarding setup complete."
