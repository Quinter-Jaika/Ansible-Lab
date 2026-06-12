# Network Device Automation Report

## Device Information
| Field | Value |
|-------|-------|
| **Device Name** | sandbox_nxos |
| **Management IP** | sbx-nxos-mgmt.cisco.com |
| **Platform** | Nexus 9000 |
| **Connection Type** | ansible.netcommon.network_cli |
| **Network OS** | cisco.nxos.nxos |

## Configuration Status
| Item | Status |
|------|--------|
| **Loopback Configuration** | Defined |
| **NTP Servers** | 10.10.0.10, 10.10.0.11 |
| **Syslog Servers** | 10.10.0.50, 10.10.0.51 |
| **Changes Allowed** | False |

## Loopback Configuration Detail
| Interface | IP Address | Mask | Description |
|-----------|------------|------|-------------|
| Loopback150 | 10.255.150.1 | 255.255.255.255 | CNS4107 Ansible lab loopback - Nexus 9000 |

## Generated Configuration

### Loopback Configuration
```cisco
interface Loopback150
 description CNS4107 Ansible lab loopback - Nexus 9000
 ip address 10.255.150.1 255.255.255.255
 no shutdown

### NTP Configuration
ntp server 10.10.0.10
ntp server 10.10.0.11
