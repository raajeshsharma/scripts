# Proxmox VE (PVE) - Useful Common Commands

This document contains a curated list of essential commands for managing a Proxmox VE environment from the terminal. Use these commands to manage your virtual machines, containers, storage, and cluster directly from the command line.

---

## Table of Contents

1. [System & Updates](#1-system--updates)
2. [Virtual Machines (KVM)](#2-virtual-machines-kvm)
3. [LXC Containers](#3-lxc-containers)
4. [Storage & Templates](#4-storage--templates)
5. [Cluster & Networking](#5-cluster--networking)
6. [Disk & Hardware Information](#6-disk--hardware-information)

---

## 1. System & Updates

### Update System Packages
Always use `dist-upgrade` on Proxmox, never just `upgrade` to ensure dependencies are properly managed.
```bash
apt update && apt dist-upgrade -y
```

### Check Proxmox Version
Display the current Proxmox version and installed package versions.
```bash
pveversion -v
```

---

## 2. Virtual Machines (KVM)

### List Virtual Machines
View all VMs and their current status.
```bash
qm list
```

### Power Management
Start, stop, or restart a specific VM. **Replace `100` with your actual VM ID.**
```bash
qm start 100
qm stop 100
qm shutdown 100
qm reboot 100
```

### Unlock a Stuck VM
Useful if a VM is stuck in a 'locked' state (e.g., due to a failed backup or migration).
```bash
qm unlock 100
```

---

## 3. LXC Containers

### List Containers
View all LXC containers and their current status.
```bash
pct list
```

### Power Management
Start, stop, or restart a specific Container. **Replace `101` with your actual CT ID.**
```bash
pct start 101
pct stop 101
pct shutdown 101
pct reboot 101
```

### Access Container Console
Enter the console of a running container directly from the host.
```bash
pct enter 101
```

### Unlock a Stuck Container
Unlock a container that is stuck in a locked state.
```bash
pct unlock 101
```

---

## 4. Storage & Templates

### View Storage Status
List all configured storage volumes and check their capacity and status.
```bash
pvesm status
```

### Manage LXC Templates
Update the list of available LXC templates from the remote repository and view them.
```bash
pveam update
pveam available
```

---

## 5. Cluster & Networking

### Check Cluster Status
Verify the status of the Corosync cluster and connected nodes.
```bash
pvecm status
```

### Restart Web GUI Services
If the Proxmox web interface becomes unresponsive, restarting these services usually helps.
```bash
systemctl restart pveproxy
systemctl restart pvedaemon
```

### Restart Firewall
Restart the Proxmox firewall service.
```bash
systemctl restart pve-firewall
```

---

## 6. Disk & Hardware Information

### List Block Devices
List all available disks and partitions.
```bash
lsblk
```

### Check SMART Status
Check the health status of a specific disk. **Replace `/dev/sda` with your actual disk identifier.**
```bash
smartctl -a /dev/sda
```
