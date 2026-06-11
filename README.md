# nmap_port_list_scanner.sh

**Author:** Amine Hanafi (Gh0s1h)

**Purpose:** Efficiently enrich Rustscan results with Nmap service versioning while minimizing network noise.

---
## Quick Start
```bash
# 1. Clone 
git clone https://github.com/ah9bf3/nmap_port_list_scanner.git
cd nmap_port_list_scanner
chmod +x nmap_port_list_scanner.sh

# 2. Create IP list
nmap -sn <subnet> >> IP_list.txt

# 3. Create open ports list  
rustscan -a IP_list.txt -g -- -Pn > rust_result.txt

# 4. Run script
./nmap_port_list_scanner.sh
```

---
## The Problem
Scanning large subnets (e.g., /16) with Nmap often triggers alerts, causes network congestion, or leads to device downtime due to the sheer volume of packets. Even using -T2 can take an eternity on large networks.

## The Solution: A Three-Step Optimization
This script implements a targeted reconnaissance strategy to reuse network bandwidth efficiently:

1- Discovery: Identify live hosts quickly.

2- Enumeration: Rapidly find only the open ports using Rustscan.

3- Enrichment: Run Nmap only on those specific open ports to get service versions, avoiding unnecessary traffic on closed/filtered ports.

## Workflow

First, run a ping scan or, a stealth scan (a little bit noisier but no choice if ICMP is blocked). 
```bash
nmap -sn <subnet> >> IP_list.txt
# or
nmap -sS -Pn <subnet> >> IP_list.txt
```

Secondly, use Rustscan to grab only open ports in seconds. The -g flag ensures output is formatted for this script.
```bash
rustscan -a IP_list.txt -g -- -Pn > rust_result.txt
```


Finally, run this script (make sure to match/edit the INPUT_FILE in it)
```bash
./nmap_port_list_scanner.sh
```

---

*Note: This script was born out of necessity during a live pentest to handle a massive subnet efficiently. While it solves the immediate problem of reducing noise and traffic, there is plenty of room for improvement.*

*If you have ideas for optimization, bug fixes, or new features, please share your comments, issues, or pull requests!*
