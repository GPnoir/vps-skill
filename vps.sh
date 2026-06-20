#!/usr/bin/env bash
# vps-skill — Remote VPS administration via SSH
# Works with any AI coding assistant that can execute bash.

# ── Configuration (edit these) ──────────────────────────────────────
VPS_HOST="${VPS_HOST:-root@YOUR_IP}"
VPS_KEY="${VPS_KEY:-$HOME/.ssh/id_ed25519}"
SSH_OPTS="-i $VPS_KEY -o ConnectTimeout=10 -o StrictHostKeyChecking=accept-new"

# ── Core ────────────────────────────────────────────────────────────
vps_run() {
  ssh $SSH_OPTS "$VPS_HOST" "$1"
}

# ── Commands ────────────────────────────────────────────────────────
vps_update() {
  vps_run "apt update && apt upgrade -y"
}

vps_status() {
  vps_run "uptime; echo '---'; df -h /; echo '---'; free -h"
}

vps_reboot() {
  vps_run "reboot"
}

vps_logs() {
  vps_run "journalctl --no-pager -n ${1:-50}"
}

vps_docker_ps() {
  vps_run "docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'"
}

vps_restart_service() {
  vps_run "systemctl restart $1 && systemctl status $1 --no-pager"
}
