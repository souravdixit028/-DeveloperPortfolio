#!/bin/bash
# Author: Sourav Dixit
# Roll Number: 2601010107
# Purpose: Generate system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Sourav Dixit"
echo "Roll Number: 2601010107"
echo "Date: $(date)"
echo "------------------------------------------"

echo "CPU INFORMATION:"
powershell.exe -NoProfile -Command '
$p = Get-CimInstance Win32_Processor | Select-Object -First 1
"CPU Model: $($p.Name)"
"Number of Cores: $($p.NumberOfCores)"
'

echo "------------------------------------------"
echo "MEMORY INFORMATION:"
powershell.exe -NoProfile -Command '
$m = Get-CimInstance Win32_OperatingSystem
"Total Memory: $([math]::Round($m.TotalVisibleMemorySize/1MB,2)) GB"
"Available Memory: $([math]::Round($m.FreePhysicalMemory/1MB,2)) GB"
'

echo "------------------------------------------"
echo "TOP 3 PROCESSES BY CPU USAGE:"
powershell.exe -NoProfile -Command '
Get-Process |
Sort-Object CPU -Descending |
Select-Object -First 3 ProcessName, Id, CPU |
Format-Table -AutoSize
'

echo "------------------------------------------"
echo "Report generated successfully."
echo "=========================================="
