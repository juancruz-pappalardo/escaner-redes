#!/bin/bash
# Escáner de red completo con reportes

NETWORK="192.168.1.0/24"
OUTPUT_FILE="network_scan_$(date +%Y%m%d).txt"

echo "=== ESCANEO DE RED ===" > $OUTPUT_FILE
echo "Fecha: $(date)" >> $OUTPUT_FILE
echo "Red: $NETWORK" >> $OUTPUT_FILE
echo "=========================" >> $OUTPUT_FILE

# Escanear hosts activos
echo "🔍 Escaneando hosts activos..." >> $OUTPUT_FILE
nmap -sn $NETWORK | grep "Nmap scan" >> $OUTPUT_FILE

# Escanear puertos comunes
echo "🔍 Escaneando puertos en hosts activos..." >> $OUTPUT_FILE
nmap -p 22,80,443,3306,5432 $NETWORK >> $OUTPUT_FILE

# Servicios y versiones
echo "🔍 Detectando servicios..." >> $OUTPUT_FILE
nmap -sV --version-intensity 2 $NETWORK >> $OUTPUT_FILE

echo "Escaneo completado: $OUTPUT_FILE"
