#!/bin/sh
iptables -D FORWARD -i wg0 -d 192.168.0.0/16 -j REJECT;
iptables -D FORWARD -i wg0 -d 192.168.88.109/32 -j ACCEPT;
iptables -D FORWARD -i wg0 -s 10.8.0.2 -d 192.168.0.0/16 -j ACCEPT;
iptables -t nat -D POSTROUTING -o eth0 -j MASQUERADE