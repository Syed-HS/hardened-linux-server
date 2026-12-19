# Hardened Linux Server

A reproducible baseline Linux server hardening and operational observability setup built and validated on Ubuntu (WSL2). The project covers user/SSH hardening, host firewall configuration, background service and scheduled job automation, and live system diagnostics.

## Architecture & Controls
- **Non-Root Sudo User:** Provisioned `opsadmin` with `sudo` privileges and disabled direct root login (`PermitRootLogin no`).
- **SSH Key-Only Authentication:** Configured `/etc/ssh/sshd_config.d/99-hardening.conf` with `PubkeyAuthentication yes` and `PasswordAuthentication no`, validated via `sshd -t`.
- **Host Firewall (`ufw`):** Applied a default-deny incoming policy, default-allow outgoing policy, and explicit `OpenSSH` rule before enabling the firewall.
- **Health Monitoring Script & `systemd` Service:** Created `/usr/local/bin/server-monitor.sh` to log timestamped hostname, load average, and root disk utilization, managed continuously by `server-monitor.service` with automatic restart on failure.
- **Scheduled `cron` Job:** Configured a 15-minute `cron` schedule (`*/15 * * * *`) appending health checks to `/var/log/server-cron-monitor.log`.
- **System Diagnostics:** Inspected service and boot logs (`journalctl`), CPU/memory/process snapshots (`top`), filesystem capacity (`df -hT`), and listening sockets (`ss -tulnp`).

## Repository Structure
- `README.md` — Project overview, architecture, and verification steps
- `config/99-hardening.conf` — SSH daemon hardening drop-in configuration
- `scripts/server-monitor.sh` — Health check script reporting timestamp, host, load average, and root usage
- `systemd/server-monitor.service` — `systemd` unit file running the monitoring loop as `opsadmin`
- `.gitignore` — Excludes logs, private keys, environment files, and virtual environments

## Verification Commands
```bash
sudo sshd -t
sudo ufw status verbose
systemctl is-active server-monitor.service
sudo journalctl -u server-monitor.service -n 20 --no-pager
top -bn1 | head -n 15
df -hT
sudo ss -tulnp
