#!/bin/bash
clear
echo -e "\e[1;36m====================================================="
echo -e " \e[1;33mBYPASS Pai Modz V1"
echo -e "\e[1;36m=====================================================\e[0m"

IPTables_detection() {
  IPTABLES=""
  for path in /system/bin/iptables /sbin/iptables /system/xbin/iptables; do
    [ -x "$path" ] && IPTABLES="$path" && break
  done
  [ -z "$IPTABLES" ] && echo -e "\e[1;31m✗ iptables not found!\e[0m" && exit 1
}

echo -e "\e[1;33mBypass Menu:\e[0m"
echo -e "\e[1;32m1. Activate Bypass\e[0m"
echo -e "\e[1;32m2. Deactivate Bypass\e[0m"
read -p "PILIH menu bypass: " opcion

case $opcion in
  1) 
    IPTables_detection
    Apply_rules() {
      echo -e "\e[1;33mApplying Bypass...\e[0m"
      su -c "$IPTABLES -F OUTPUT >/dev/null 2>&1"
      su -c "$IPTABLES -A OUTPUT -p tcp --dport 80 -j DROP >/dev/null 2>&1"
      su -c "$IPTABLES -A OUTPUT -d 34.0.0.0/8 -j DROP > /dev/null 2>&1"
      su -c "$IPTABLES -A OUTPUT -d 35.0.0.0/8 -j DROP > /dev/null 2>&1" 
      su -c "$IPTABLES -A OUTPUT -j ACCEPT >/dev/null 2>&1"
      su -c "$IPTABLES -F INPUT >/dev/null 2>&1"
      su -c "$IPTABLES -A INPUT -p tcp --dport 80 -j DROP >/dev/null 2>&1"
      su -c "$IPTABLES -A INPUT -d 34.0.0.0/8 -j DROP > /dev/null 2>&1"
      su -c "$IPTABLES -A INPUT -d 35.0.0.0/8 -j DROP > /dev/null 2>&1" 
      su -c "$IPTABLES -A INPUT -j ACCEPT >/dev/null 2>&1"
      echo -e "\e[1;32m✓ Bypass ACTIVATE sukses!\e[0m"
    }
    Apply_rules
    ;;
  2) 
    IPTables_detection
    echo -e "\e[1;33mDeactivate Bypass...\e[0m"
    su -c "$IPTABLES -F OUTPUT >/dev/null 2>&1"
    echo -e "\e[1;32m✓ Bypass deactivate sukses!\e[0m"
    ;;
  *) 
    echo -e "\e[1;31mInvalid option!\e[0m"
    sleep 1
    clear
    ;;
esac