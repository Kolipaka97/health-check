# health-check

#  System Health Check Script

A simple **Bash script** to monitor and log your system’s health information — including uptime, CPU load, memory usage, disk usage, and top resource-consuming processes.  
It can also check the status of specific system services if provided as command-line arguments.

---

## Features

-  Logs current **date and time**  
-  Displays **system uptime**  
-  Shows **CPU load averages**  
-  Reports **memory usage (in MB)**  
-  Lists **disk usage** for all mounted partitions  
-  Displays **top 5 memory-consuming processes**  
-  Optionally checks the **status of specified services**  
-  Appends all results to a log file (`healthlog.txt`)

---

## How It Works

When you run the script, it:
1. Creates or updates a log file named `healthlog.txt`.
2. Records the current date and time.
3. Collects system statistics using common Linux utilities (`uptime`, `free`, `df`, `ps`).
4. Optionally checks the status of services you specify.

---

## Requirements

- Linux or macOS (with Bash)
- Commands available: `uptime`, `free`, `df`, `ps`, `awk`, `systemctl`
- For service checking, the system must use **systemd** (`systemctl` command)

---

## Usage

### Make the script executable
```bash
chmod +x health.sh

Run the script
./health.sh

all files are appended to 
healthlog.txt

Time Zone note
export TZ="Asia/Kolkata"

