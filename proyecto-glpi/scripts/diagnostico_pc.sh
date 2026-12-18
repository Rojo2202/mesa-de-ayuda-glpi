#!/usr/bin/env bash
# Diagnóstico rápido de un equipo Linux para adjuntar a un ticket de soporte.
echo "== Equipo =="; hostname; uname -sr
echo "== Uptime =="; uptime -p
echo "== CPU/RAM =="; lscpu | grep 'Model name'; free -h | sed -n '1,2p'
echo "== Disco =="; df -h / | tail -1
echo "== Red =="; ip -4 -br addr
echo "== Conectividad =="; ping -c 2 -W 2 8.8.8.8 >/dev/null && echo "Internet: OK" || echo "Internet: SIN CONEXION"
ping -c 2 -W 2 google.com >/dev/null && echo "DNS: OK" || echo "DNS: FALLA"
