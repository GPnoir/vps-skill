---
name: vps
description: Remote VPS administration via SSH. Use for updates, upgrades, service restarts, Docker management, or any remote command execution.
---

# Skill: VPS

Execute remote commands on a VPS via SSH.

## Requirements

- SSH key access configured (passwordless login)
- Environment variables: `VPS_HOST`, `VPS_KEY`

## Usage

```bash
source vps.sh
```

## Functions

| Function | Description |
|----------|-------------|
| `vps_run "cmd"` | Execute any command on the VPS |
| `vps_update` | `apt update && apt upgrade -y` |
| `vps_status` | Uptime, disk, and memory |
| `vps_reboot` | Reboot the VPS |
| `vps_logs [n]` | Last n journal lines (default 50) |
| `vps_docker_ps` | List running containers |
| `vps_restart_service name` | Restart and check a systemd service |
