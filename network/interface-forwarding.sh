#!/bin/bash

#iptables -A FORWARD -i enp4s0 -o wg0 -j ACCEPT;iptables -t nat -A POSTROUTING -o enp4s0 -j MASQUERADE
#iptables -D FORWARD -i enp4s0 -o wg0 -j ACCEPT;iptables -t nat -D POSTROUTING -o enp4s0 -j MASQUERADE
#iptables -S para verificar as regras existentes

LAN_INTERFACE=$2
WLAN_INTERFACE="wlp0s20f3"

echo "- roteamento de $LAN_INTERFACE para $WLAN_INTERFACE"
if [ "$1" == "up" ]; then
	echo "Necessário habilitar manualmente: (sysctl net.ipv4.ip_forwarding)"
	echo "* Habilitando forwarding de rede entre as interfaces"
	iptables -A FORWARD -i $LAN_INTERFACE -o $WLAN_INTERFACE -j ACCEPT

	echo "* Habilitando NAT"
	iptables -t nat -A POSTROUTING -o $WLAN_INTERFACE -j MASQUERADE
elif [ "$1" == "down" ]; then
	echo "* Desabilitando forwarding de rede entre as interfaces"
	iptables -D FORWARD -i $LAN_INTERFACE -o $WLAN_INTERFACE -j ACCEPT

	echo "* Desabilitando NAT"
	iptables -t nat -D POSTROUTING -o $WLAN_INTERFACE -j MASQUERADE
else
	echo "Argumento inválido. Uso: $0 [up|down]"
	exit 1
fi
