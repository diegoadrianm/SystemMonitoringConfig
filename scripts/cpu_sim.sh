#!/bin/bash

DURACION=300
NUCLEOS=$(nproc)

echo "==============================="
echo " SIMULACION DE CPU ALTO"
echo "==============================="


echo ""
echo "[+] Saturando CPU con $NUCLEOS nucleos..."
stress-ng --cpu $NUCLEOS --timeout ${DURACION}s &
PID=$!

wait $PID

echo ""
echo "[+] Simulacion terminada. CPU volviendo a niveles normales."
