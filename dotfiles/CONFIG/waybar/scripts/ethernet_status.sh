#!/bin/sh
 
#echo /usr/bin/ip addr show wlan0 | grep "inet "

#ip -4 addr show wlan0 | grep -oP '(?<=inet\s)\d+(\.\d+){3}'

curl -s icanhazip.com
