**WG-Easy**

- **Description**: Lightweight Docker Compose setup for running a WireGuard-based VPN service.

**Prerequisites**
- Docker (Engine) installed
- Docker Compose (or `docker compose`) installed

**Files**
- Compose file: [docker-compose.yml](docker-compose.yml)
- Post-up script: [scripts/wg-post-up.sh](scripts/wg-post-up.sh)
- Post-down script: [scripts/wg-post-down.sh](scripts/wg-post-down.sh)

**Deployment**
1. Make the helper scripts executable:

	`chmod +x scripts/*.sh`

2. Start the service in the background:

	`docker compose up -d`

3. View logs:

	`docker compose logs -f`

4. Stop and remove containers:

	`docker compose down`

**System requirements / Notes**
- If the container relies on host networking or routing, ensure IP forwarding is enabled on the host:

  `sudo sysctl -w net.ipv4.ip_forward=1`

  To persist this setting, add `net.ipv4.ip_forward=1` to `/etc/sysctl.conf`.
- If services bind to privileged ports, run Docker commands with appropriate privileges (e.g., via `sudo`).
- Make sure any firewall rules allow the required ports/protocols used by WireGuard.

**Troubleshooting**
- Check container status: `docker compose ps`
- Execute a shell inside a running service: `docker compose exec <service> sh` or `bash` if available
- Inspect iptables/nftables if traffic forwarding does not work.

**Next steps**
- Review and customize `[docker-compose.yml](docker-compose.yml)` and the scripts in `scripts/` before first run.

If you want, I can: add example environment variables, show how to inspect the running container, or make the scripts executable for you.

