# vps-skill

Remote VPS administration via SSH. One bash script, works with any AI coding assistant.

## Setup

1. Clone this repo
2. Set environment variables (or edit `vps.sh` directly):
   ```bash
   export VPS_HOST="root@YOUR_IP"
   export VPS_KEY="$HOME/.ssh/id_ed25519"
   ```
3. Ensure SSH key access is configured (passwordless login)

## Commands

| Function | Description |
|----------|-------------|
| `vps_run "cmd"` | Execute any command on the VPS |
| `vps_update` | `apt update && apt upgrade -y` |
| `vps_status` | Uptime, disk, and memory |
| `vps_reboot` | Reboot the VPS |
| `vps_logs [n]` | Last n journal lines (default 50) |
| `vps_docker_ps` | List running containers |
| `vps_restart_service name` | Restart and check a systemd service |

## Integration per AI Assistant

### Kiro CLI / Kiro IDE

Copy to your skills directory:
```bash
cp -r . ~/.kiro/skills/vps/
# Rename this README to SKILL.md:
cp SKILL.md ~/.kiro/skills/vps/SKILL.md
```

### Claude Code (CLAUDE.md)

Add to your project's `CLAUDE.md`:
```markdown
## VPS Skill
Source `path/to/vps-skill/vps.sh` before running VPS commands.
Available: vps_run, vps_update, vps_status, vps_reboot, vps_logs, vps_docker_ps, vps_restart_service.
```

### Cursor (.cursorrules)

Add to `.cursorrules`:
```
When asked to manage the VPS, source ./vps-skill/vps.sh first.
Functions: vps_run "cmd", vps_update, vps_status, vps_reboot, vps_logs, vps_docker_ps, vps_restart_service.
```

### ChatGPT / Custom GPTs

Use as a code interpreter instruction:
```
To manage the VPS, run: source ./vps.sh && vps_status
Available commands: vps_run, vps_update, vps_status, vps_reboot, vps_logs, vps_docker_ps, vps_restart_service.
```

### Any other AI assistant

The pattern is always the same:
1. `source vps.sh`
2. Call the functions

## Security

- **Never commit your IP or SSH keys.** Use environment variables.
- The default `VPS_HOST` is a placeholder (`root@YOUR_IP`).
- SSH key path defaults to `~/.ssh/id_ed25519`.

## License

MIT
