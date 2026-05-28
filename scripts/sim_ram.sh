#!/bin/bash

DURACION=300
RAM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
RAM_USAR=$(( RAM_TOTAL * 80 / 100 ))

echo "==============================="
echo " SIMULACION DE RAM ALTA"
echo "==============================="
echo "RAM total detectada: ${RAM_TOTAL}MB"
echo "RAM a consumir (80%): ${RAM_USAR}MB"
sleep 3

echo ""
echo "[+] Consumiendo ${RAM_USAR}MB de RAM..."
stress-ng --vm 1 --vm-bytes ${RAM_USAR}M --timeout ${DURACION}s &
PID=$!

wait $PID

echo ""
echo "[+] Simulacion terminada. RAM liberada."
