#!/bin/bash
# Program 1 - Basic information script

echo "=================================="
echo "     BASIC SYSTEM INFORMATION"
echo "=================================="
echo "Current user     : $(whoami)"
echo "Date and time    : $(date)"
echo "Working directory: $(pwd)"
echo "Hostname         : $(hostname)"
echo "Operating system : $(lsb_release -ds)"
echo "Kernel           : $(uname -sr)"
echo "Architecture     : $(uname -m)"
