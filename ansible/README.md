# CNS 4107 Network Automation Lab
## Ansible Network Automation with Cisco Nexus 9000 & DevNet Sandbox

**Student:** [Your Name]
**Date:** June 2026
**Course:** CNS 4107 - Network Automation
**Instructor:** Mr. Martin W. Wafula

---

## 📋 Lab Overview

This project demonstrates network automation using Ansible to manage a Cisco Nexus 9000 device in the Cisco DevNet sandbox. The automation includes:

- **Read-only operations**: Gathering device facts, running show commands, backing up configurations
- **Configuration templating**: Using Jinja2 templates with structured YAML data
- **Safe automation practices**: Check mode (`--check`) and diff mode (`--diff`) for dry-runs
- **Documentation generation**: Creating Markdown reports from automation data

---

## 🏗️ Project Structure
├── README.md # This file
├── ansible.cfg # Ansible configuration
├── inventories/
│ └── devnet.yml # Device inventory with credentials
├── group_vars/
│ └── nxos.yml # Group-level variables (archived - moved to inventory)
├── playbooks/
│ ├── 00_preflight.yml # Initial connectivity test
│ ├── 01_show_commands.yml # Read-only show commands
│ ├── 02_gather_facts.yml # Collect device facts as JSON
│ ├── 03_backup_running_config.yml # Backup configuration
│ ├── 04_render_config_locally.yml # Jinja2 template rendering
│ ├── 05_check_mode_diff.yml # Dry-run with check/diff mode
│ ├── 06_apply_loopback_reserved.yml # Apply config (reserved lab only)
│ ├── 07_resource_rendered_offline.yml # Resource module demo
│ ├── 08_resource_gathered_readonly.yml # Gather interface state
│ ├── 08b_resource_idempotent_check.yml # Idempotency testing
│ ├── 08c_config_from_file.yml # Config from rendered file
│ ├── 08d_gather_interfaces_working.yml # Working interface gather
│ └── 09_generate_report.yml # Generate Markdown reports
├── templates/
│ ├── loopbacks.j2 # Loopback configuration template
│ ├── management_services.j2 # NTP/Syslog template
│ ├── resource_style_interfaces.j2 # Resource-style template
│ └── device_report.md.j2 # Markdown report template
├── backups/ # Configuration backups
├── outputs/ # Gathered facts and interface data
├── rendered/ # Rendered configuration files
└── reports/ # Generated documentation


---

## 🔧 Prerequisites & Setup

### Environment
- **Control Node**: Kali Linux (or Ubuntu on WSL)
- **Ansible Version**: 2.20.3+
- **Target Device**: Cisco Nexus 9000v (DevNet Sandbox)
- **Collections Installed**:
  - `ansible.netcommon`
  - `cisco.nxos`

### Installation Commands
```bash
# Install Ansible collections
ansible-galaxy collection install ansible.netcommon
ansible-galaxy collection install cisco.nxos
```
# Verify installation
ansible-galaxy collection list | grep -E "cisco.nxos|ansible.netcommon"


## 📦 Requirements Files

### Python Requirements (`requirements.txt`)
```bash
# Install Python dependencies
pip install -r requirements.txt
```
