
#!/bin/bash

VPN_PID_FILE="/tmp/vpn_waybar.pid"
OVPN_FILE="/home/shadoz/repos/htb/vpn/htb.ovpn"  # CAMBIA esta ruta

if [ -f "$VPN_PID_FILE" ]; then
    # VPN está activa, detenerla
    kill "$(cat $VPN_PID_FILE)" && rm "$VPN_PID_FILE"
else
    # VPN no está activa, iniciarla en segundo plano
   # sudo openvpn --config "$OVPN_FILE" --daemon --writepid "$VPN_PID_FILE"
    sudo openvpn --config /home/shadoz/repos/htb/vpn/htb.ovpn --daemon --writepid /tmp/vpn_waybar.pid
	#sudo /usr/bin/openvpn --config /home/shadoz/repos/htb/vpn/htb.ovpn
fi
