#!/bin/bash


routes=(
	"10.0.0.0/16" #
	"10.1.0.0/16" 
)
default_gateway="10.0.0.254"
interface="enp4s0"

for address in "${routes[@]}"
do
	sudo ip route add $address via $default_gateway dev $interface
done
