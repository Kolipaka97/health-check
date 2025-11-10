#!/bin/bash

echo "===== SYSTEM HEALTH CHECK ====="
echo "Date: $(date)"
echo "================================"
echo ""

# 🕒 System Uptime (Windows compatible)
echo "[+] System Uptime:"
net stats workstation | grep "since"
echo ""

# 💾 Memory Usage (Windows compatible)
echo "[+] Memory Usage:"
wmic OS get FreePhysicalMemory,TotalVisibleMemorySize /Format:List
echo ""

# 🧠 CPU Info
echo "[+] CPU Info:"
wmic cpu get name,NumberOfCores,NumberOfLogicalProcessors
echo ""

# 🔍 Top Processes by Memory
echo "[+] Top 5 Memory-Consuming Processes:"
tasklist /FO CSV | head -n 6 | column -t -s,
echo ""

# 💽 Disk Usage
echo "[+] Disk Usage:"
wmic logicaldisk get size,freespace,caption
echo ""

echo "===== HEALTH CHECK COMPLETE ====="
