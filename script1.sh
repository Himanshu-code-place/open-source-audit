#!/bin/bash
# Script 1: System Identity Report
echo "======================================"
echo "   Open Source Audit - Himanshu"
echo "======================================"
echo "Distribution : $(lsb_release -ds)"
echo "Kernel       : $(uname -r)"
echo "User         : $(whoami)"
echo "Home Dir     : $HOME"
echo "Uptime       : $(uptime -p)"
echo "Date/Time    : $(date)"
echo "--------------------------------------"
echo "Licensed under the GNU GPL."
echo "--------------------------------------"
