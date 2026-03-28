#!/bin/bash

#Colors for pretty output
RED='\033[0;31m' #\033[is an escape code that tells the terminal to change text color
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' #no color - resets back to normal

clear # clears the terminal screen before showing the dashboard, so it looks clean every time you run it

echo -e "${BLUE}====================================${NC}" #-e flag enables the color escape codes to work
echo -e "${BLUE}       SYSTEM HEALTH MONITOR        ${NC}" #runs the date command and formats it as  date | time
echo -e "${BLUE} $(date '+%A %d %B %Y | %H:%M:%S')  ${NC}" # A, full day name, d, day number, B - month name
echo -e "${BLUE}====================================${NC}"


# ---- CPU USAGE ----
echo -e "\n${YELLOW} CPU USAGE:${NC}"
top -bn1 | grep "Cpu(s)" | awk '{print " Used: " $2 "% | Idle: " $8 "%"}' 
#top -bn1 runs the top command once in batch mode 
#grep "cpu(s) filters only the cpu line from top's output"
# awk'{print...} extracts and formats the CPU % values $2 = used%, $8= idle%


# ---- RAM USAGE ----
echo -e "\n${YELLOW} MEMORY(RAM) USAGE: ${NC}"
free -h | awk 'NR==2 {print "  Total: "$2 " | Used: " $3 " | Free: " $4}'
#free -h shows RAM usage in human readable format (GB/MB)
#awk 'NR==2, NR means row number, so nr==2, means only process the 2nd row which is the ram row'
#$2, $3, $ 4 = total, used, free columns

# ---- DISK USAGE ---
echo -e "\n${YELLOW} DISK USAGE:${NC}"
df -h | grep -E '^/dev/' | awk '{print " "$1 " -> Used: "$3 " / "$2 " ("$5 " full)"}'
#grep  upto dev filters only real disk partitions(ignores tmpfs, loop devices etc. ^ means starts with)


# ---- CPU TEMPERATURE ----
echo -e "\n${YELLOW} CPU TEMPERATURE: ${NC}"
if command -v sensors &> /dev/null; then
    sensors | grep -E 'Core|temp' | awk '{print " " $1 " " $2 " " $3}'
else
    echo " Install 'lm-sensors' to see the temperature: sudo apt install lm-sensors"

fi

#command -v sensors checks if the sensors program is instlled
# &>/dev/null throws away any output from the check, we don't want to see it
#if else fi checjs if sensors are insalled to shw temps otherwise show instructions to isntall

# ---- TOP 5 PROCESSES ----
echo -e "\n${YELLOW} TOP 5 CPU-HUNGRY PROCESSES: ${NC}"
ps aux --sort=-%cpu | awk 'NR==1 || NR<=6 {printf " %-10s %-6s %s\n", $1, $2, $3, $11}' | head -6
# ps aux lists all running processes
#sort  sorts by cpu usage, highest firs(- means descending)
#awk 'NR==1 ||| NR<=6' shows the header row plus top 5 processes
#printf formats the output in neat columns.%-10s means left align in 10 characters wide

# ---- NETWORK INFO ----
echo -e "\n${YELLOW} NETWORK: ${NC}"
ip addr show | grep 'inet ' | awk '{print " Interface: " $NF " -> IP: " $2}'
#ip addr show, shows all network interfaces and their IP addresses
#grep inet filters only ipv4 addresses and ignores the ipv6
#nf is number of fields


# ---- UPTIME ----
echo -e "\n${YELLOW} SYSTEM UPTIME: ${NC}"
uptime -p | awk '{print " "  $0}'

#uptime -p shows how long the system has been running in readable format lik up 2 hrs, 10 mins
#$0 in awk means the entire line

echo -e "\n${BLUE}====================================${NC}" #-e flag enables the color escape codes to work
echo -e "${GREEN}       HEALTH CHECK COMPLETE!        ${NC}" 
echo -e "${BLUE}======================================${NC}"




