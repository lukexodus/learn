## Switch Configuration Backup and Templates

### Overview

A **switch configuration backup** is a stored, restorable copy of the settings that define how a managed switch behaves: VLANs, port roles, spanning tree, link aggregation, QoS, security features, management access, and redundancy parameters. A **configuration template** is a reusable, parameterized description of the settings for a class of switch (for example, "cell access switch" or "core distribution switch"). Templates are rendered with device-specific values (hostname, management IP, VLAN IDs, port assignments) to generate the final configuration for each unit.

In industrial networks, these two practices determine how quickly a failed switch can be replaced, how consistently a plant is configured, and how reliably changes can be audited. A switch that fails on a production line is typically replaced by a technician under time pressure. If a current backup and a tested restore procedure exist, a replacement can be configured in minutes. If they do not, the technician must rebuild the configuration from memory or from outdated documentation, which commonly produces VLAN mismatches, wrong spanning tree settings, or missing protections such as BPDU Guard.

**Key Points**

- Backups protect against **device failure, accidental misconfiguration, firmware upgrade problems, and malicious changes**.
- Templates protect against **configuration drift**, where similar switches slowly diverge because of ad hoc manual edits.
- Backups and templates are complementary. A template defines the **intended** configuration. A backup captures the **actual** configuration. Comparing the two reveals drift.
- Configuration formats, storage locations, restore methods, and automation interfaces vary by vendor, model, and firmware version.
- Configuration files often contain **secrets** such as password hashes, SNMP community strings, RADIUS shared secrets, and pre-shared keys. They must be handled as sensitive data.

### What a Switch Configuration Contains

| Category | Typical Content | Restore Consideration |
| --- | --- | --- |
| **Identity and management** | Hostname, management IP, gateway, DNS, NTP, domain name | Must be unique per device |
| **VLANs** | VLAN IDs, names, per-port membership, tagging | Must match the rest of the network |
| **Layer 2 protocols** | Spanning tree mode and priorities, MRP/ring roles, LLDP, LACP | Role (for example ring manager) is device-specific |
| **Port settings** | Speed, duplex, edge port, BPDU Guard, descriptions, PoE | Depends on what is cabled to each port |
| **Security** | Port security, 802.1X, storm control, ACLs, management access control | Includes secrets |
| **QoS** | PCP/DSCP maps, queues, scheduler, rate limits | Usually consistent across a class of switch |
| **Multicast** | IGMP snooping, querier, static groups | Querier role is device-specific |
| **Monitoring** | SNMP, syslog, port mirroring sessions | Mirroring sessions are often temporary |
| **User accounts and AAA** | Local users, RADIUS/TACACS+ servers and keys | Includes secrets |
| **Certificates and keys** | SSH host keys, TLS certificates, private keys | May be excluded from the exported file |
| **Firmware version** | Not part of the configuration file, but affects whether it can be restored | Record separately |

#### Configuration Types

| Type | Description | Typical Behavior |
| --- | --- | --- |
| **Running configuration** | The active configuration in RAM | Lost at reboot unless saved |
| **Startup (saved) configuration** | The configuration in non-volatile storage, loaded at boot | Survives reboot |
| **Factory default** | The built-in default configuration | Used for reset |
| **Candidate configuration** | A staged configuration awaiting commit (on platforms with commit models) | Allows validation and rollback |
| **Exported file** | A text, binary, or archive copy taken for backup | May be text (readable, diffable) or binary (opaque) |

Many industrial switches use a **binary or proprietary archive format**, often bound to the product family and sometimes to the firmware version. Text-based formats are easier to diff and version-control. [Inference: whether an exported file is portable across firmware versions depends on the vendor, so verify restore compatibility during testing.]

### Why Backups Matter in Industrial Networks

| Driver | Explanation |
| --- | --- |
| **Fast replacement** | A failed switch can be replaced and restored without engineering staff on site |
| **Reduced downtime** | Restore time directly affects production loss |
| **Change control** | A known-good baseline supports rollback when a change causes an outage |
| **Compliance and audit** | Standards such as IEC 62443 and many corporate policies expect configuration management and traceability |
| **Security response** | A baseline allows detection of unauthorized modification |
| **Knowledge retention** | Configuration captures decisions that may not be documented elsewhere |
| **Disaster recovery** | Restoration after fire, flood, or ransomware that affects the network |

The approximate cost of an unprepared replacement can be expressed as the production loss over the recovery time:

$$C_{outage} = R_{loss} \times T_{recovery}$$

where $R_{loss}$ is the cost of downtime per unit time and $T_{recovery}$ is the time to restore service. Backups and templates mainly reduce $T_{recovery}$.

### Backup Methods

| Method | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Manual export via web interface** | Administrator downloads the file | Simple, no tooling | Inconsistent, easily forgotten |
| **Manual CLI copy** | `copy running-config` or similar to a server | Scriptable | Requires per-device effort |
| **TFTP** | Switch pushes or pulls file over UDP 69 | Widely supported, simple | **No authentication or encryption**, so config and secrets travel in clear text |
| **FTP** | File transfer over TCP 21 | Widely supported | Credentials and data in clear text |
| **SFTP / SCP** | File transfer over SSH | Encrypted and authenticated | Not available on all industrial switches |
| **HTTPS** | Download or upload via web management | Encrypted | Often manual, certificate handling |
| **SNMP-based** | Trigger a configuration upload through a vendor MIB | Automatable | Vendor-specific, SNMPv3 recommended |
| **Vendor management platform** | Central engineering or network management tool | Integrated, scheduled | Vendor lock-in, licensing |
| **Network automation (Ansible, Netmiko, NAPALM, vendor APIs)** | Scripts or playbooks retrieve configuration | Flexible, multi-vendor, version-controllable | Requires skills and credential management |
| **Model-driven interfaces (NETCONF, RESTCONF, gNMI)** | Structured retrieval using YANG models | Structured data, standard | Rare on low-end industrial switches |
| **Removable media or auto-configuration adapter** | USB stick, SD card, or configuration plug that stores the configuration | Enables **zero-touch replacement** without a laptop | Vendor-specific, physical security |
| **Commit archive** | Platform automatically archives configuration on each save | Built-in history | Limited retention on the device |

**Key Points**

- Prefer **encrypted transports** (SFTP, SCP, HTTPS, SSH) for transferring configuration files. If TFTP is the only option, confine it to an isolated management VLAN and a dedicated, hardened server.
- Some industrial vendors provide a **removable configuration memory** (such as a plug-in storage module) that applies the stored configuration automatically to a replacement unit. This is often the fastest recovery method for plants without central tooling.
- Keep backups **off the device**. A backup stored only on the failed switch is lost with it.

### Backup Strategy

#### What to Back Up

| Item | Reason |
| --- | --- |
| Configuration file | Core recovery artifact |
| Firmware image version and file | Replacement switch may ship with a different version |
| Device inventory record | Model, serial number, MAC address, location, role, firmware, IP |
| Port-to-device map | Documents cabling that the configuration references |
| Certificates and keys (securely) | If not included in the export and needed for management |
| License or feature keys | Required to restore licensed features |
| Topology and redundancy role | For example ring manager, root bridge, querier |

#### When to Back Up

| Trigger | Practice |
| --- | --- |
| **After every approved change** | Back up immediately and tag with the change record |
| **Scheduled** | Daily or weekly automated collection, catching unrecorded changes |
| **Before firmware upgrades** | Required rollback point |
| **After commissioning** | Establishes the baseline |
| **After a configuration-change alert** | Some platforms send a syslog or trap on save, which can trigger a backup |

#### The 3-2-1 Principle

A common guideline is to keep **three** copies of the backup, on **two** different media or systems, with **one** copy stored off-site or offline. In a plant, this might mean a copy on the network management server, a copy on a secured file share in the IT environment, and an offline copy (for example, an encrypted USB drive in a locked cabinet or a configuration memory module).

#### Retention

Keep multiple historical versions, not only the latest. If a misconfiguration is saved and then backed up, a single-copy strategy overwrites the last good configuration with the bad one.

| Retention Tier | Example |
| --- | --- |
| Last 30 daily versions | Short-term rollback |
| Last 12 monthly versions | Medium-term audit |
| Every version tied to a change record | Traceability |
| Commissioning baseline | Retained indefinitely |

### Backup Workflow

```mermaid
flowchart TD
    A[Trigger: schedule, change, or alert] --> B[Backup server connects over encrypted channel]
    B --> C[Retrieve configuration from switch]
    C --> D{Retrieval succeeded?}
    D -- No --> E[Alert operator and retry]
    D -- Yes --> F[Normalize: strip timestamps and volatile lines]
    F --> G[Compare with previous version]
    G --> H{Changed?}
    H -- No --> I[Record successful check]
    H -- Yes --> J[Commit new version to repository]
    J --> K[Notify: diff to change owner]
    K --> L[Replicate to secondary and offline storage]
```

### Version Control for Configurations

Treating configuration as text under **version control** (for example Git) provides history, diff, attribution, and rollback.

| Benefit | Description |
| --- | --- |
| **History** | Every version is retained with a timestamp and author |
| **Diff** | A line-level comparison shows exactly what changed |
| **Blame** | Identifies when a particular line was introduced |
| **Branching and review** | Changes can be reviewed before deployment |
| **Rollback** | An earlier version can be restored |
| **Integrity** | Commit hashes detect tampering with history |

#### Handling Secrets in Repositories

Configuration files often include password hashes, community strings, and keys.

| Practice | Description |
| --- | --- |
| **Separate secrets from templates** | Keep secrets in a vault and inject at deployment time |
| **Encrypt the repository or specific files** | Tools such as `git-crypt`, `sops`, or `ansible-vault` |
| **Restrict repository access** | Role-based access, audit logging |
| **Redact before sharing** | Remove secrets when sending configuration to support teams |
| **Rotate if exposed** | Treat any leaked secret as compromised |

### Configuration Templates

#### Concept

A template separates the **invariant** parts of a configuration (the standard) from the **variable** parts (per-device values). The template is combined with a data set (variables) to produce a device configuration.

$$\text{Configuration}_{device} = \text{Template}(\text{Role}) \oplus \text{Variables}_{device}$$

Here $\oplus$ denotes rendering the template with the device-specific variable set.

#### Template Levels

| Level | Example Content |
| --- | --- |
| **Global baseline** | NTP, syslog, SNMPv3, banner, management access restrictions, logging, AAA |
| **Role template** | Core, distribution, cell access, ring node, DMZ switch |
| **Port-profile template** | Device port (PLC), uplink, trunk, spare port, service port, camera port |
| **Site and cell variables** | Hostname, management IP, VLAN IDs, ring identifiers, priorities |

#### Port Profiles

Port profiles are among the most valuable templates in an industrial network, because the same handful of port types repeat across hundreds of switches.

| Profile | Typical Settings |
| --- | --- |
| **Device access port** | Access VLAN, edge port, BPDU Guard, storm control, port security maximum 1, 802.1X or MAB |
| **Uplink / trunk port** | Trunk with allowed VLAN list, no edge, Loop Guard, LACP if aggregated |
| **Ring port** | Redundancy protocol role (for example MRP), edge disabled, spanning tree disabled or tuned |
| **Service / engineering port** | Isolated VLAN, rate limit, Restrict or Shutdown action |
| **Spare port** | Administratively disabled, parking VLAN |
| **Multicast producer port** | Higher multicast limit, IGMP settings |
| **Mirror destination** | Monitor-only, no spanning tree, documented session |

#### Example Template (Jinja2 Style)

```jinja
{# role: cell-access.j2 #}
hostname {{ hostname }}
!
ntp server {{ ntp_server }}
logging host {{ syslog_server }}
!
{% for vlan in vlans %}
vlan {{ vlan.id }}
 name {{ vlan.name }}
{% endfor %}
!
spanning-tree mode rapid-pvst
spanning-tree vlan {{ vlans | map(attribute='id') | join(',') }} priority 61440
!
{% for port in device_ports %}
interface {{ port.name }}
 description {{ port.description }}
 switchport mode access
 switchport access vlan {{ port.vlan }}
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level {{ port.bcast_level | default(2.00) }}
 switchport port-security maximum 1
 switchport port-security violation restrict
{% endfor %}
!
{% for port in uplinks %}
interface {{ port.name }}
 description UPLINK-{{ port.peer }}
 switchport mode trunk
 switchport trunk allowed vlan {{ port.allowed_vlans }}
{% endfor %}
!
{% for port in spare_ports %}
interface {{ port.name }}
 description SPARE
 shutdown
{% endfor %}
```

#### Example Variable File (YAML)

```yaml
# host_vars/cell3-sw01.yml
hostname: CELL3-SW01
ntp_server: 10.10.0.10
syslog_server: 10.10.0.20
vlans:
  - { id: 10, name: CELL3-CONTROL }
  - { id: 20, name: CELL3-IO }
device_ports:
  - { name: GigabitEthernet1/0/1, description: PLC-C3-01, vlan: 10 }
  - { name: GigabitEthernet1/0/2, description: DRIVE-C3-01, vlan: 20 }
uplinks:
  - { name: GigabitEthernet1/0/24, peer: DIST-SW01, allowed_vlans: "10,20" }
spare_ports:
  - { name: GigabitEthernet1/0/3 }
  - { name: GigabitEthernet1/0/4 }
```

#### Rendering a Template

```python
from jinja2 import Environment, FileSystemLoader, StrictUndefined
import yaml

env = Environment(
    loader=FileSystemLoader("templates"),
    undefined=StrictUndefined,   # fail on missing variables
    trim_blocks=True,
    lstrip_blocks=True,
)

with open("host_vars/cell3-sw01.yml") as f:
    variables = yaml.safe_load(f)

template = env.get_template("cell-access.j2")
config_text = template.render(**variables)

with open("rendered/CELL3-SW01.cfg", "w") as f:
    f.write(config_text)
```

**Key Points**

- Use a strict undefined-variable policy so that a missing value stops rendering instead of producing a silently incomplete configuration.
- Keep the template, variable files, and rendered output in version control, and treat the rendered output as an artifact that can be regenerated.

### Drift Detection and Compliance

**Configuration drift** is the divergence between the intended configuration (template output or approved baseline) and the running configuration.

| Cause | Example |
| --- | --- |
| Emergency manual change | A technician changes a VLAN to restore service and does not record it |
| Failed rollout | A subset of switches received an update |
| Firmware migration | Defaults change and alter behavior |
| Unauthorized change | A malicious or careless modification |

#### Detection Methods

| Method | Description |
| --- | --- |
| **Scheduled diff** | Compare each backup against the template-rendered configuration or the previous version |
| **Compliance rules** | Check that required lines exist and forbidden lines do not (for example, "every access port has BPDU Guard") |
| **Change notifications** | Syslog or SNMP traps on configuration save trigger a check |
| **Hash comparison** | Compare a checksum of the normalized configuration against the approved one |

A simple drift measure is the fraction of devices whose normalized configuration differs from the approved baseline:

$$D = \frac{N_{drifted}}{N_{total}} \times 100\%$$

A rising $D$ indicates a weak change process.

#### Normalization Before Comparison

Raw exports contain lines that change on every export and cause false differences.

| Volatile Item | Handling |
| --- | --- |
| Timestamps and "last configuration change" comments | Remove |
| Uptime and counters | Remove |
| Randomized password hash salts | Compare presence, not value |
| Ordering differences | Sort sections where order does not matter |
| Learned entries (sticky MAC addresses, dynamic data) | Exclude or compare separately |

#### Simple Diff Example

```bash
# Compare two backed-up configurations ignoring comment and timestamp lines
diff -u \
  <(grep -v -E '^!|^#|Last configuration change|NVRAM config last updated' backup_2026-11-01.cfg) \
  <(grep -v -E '^!|^#|Last configuration change|NVRAM config last updated' backup_2026-11-08.cfg)
```

### Automation Examples

#### Cisco-Style CLI Illustration

```text
! Save the running configuration to the startup configuration
copy running-config startup-config

! Copy the startup configuration to a secure server
copy startup-config scp://backup@10.10.0.30/switches/CELL3-SW01.cfg

! Archive configuration automatically on each save (platform-specific)
archive
 path flash:archive/CELL3-SW01-
 write-memory
 time-period 1440

! Compare running and startup configuration
show archive config differences nvram:startup-config system:running-config

! Roll back to an archived configuration
configure replace flash:archive/CELL3-SW01-3 list
```

```text
! Alert when configuration changes (syslog on change)
archive
 log config
  logging enable
  notify syslog
```

#### Python with Netmiko (Retrieve and Store)

```python
from netmiko import ConnectHandler
from datetime import datetime
from pathlib import Path

device = {
    "device_type": "cisco_ios",        # choose the type matching the platform
    "host": "10.10.0.101",
    "username": "backup",
    "use_keys": True,
    "key_file": "/etc/backup/id_ed25519",
}

with ConnectHandler(**device) as conn:
    config = conn.send_command("show running-config")

stamp = datetime.utcnow().strftime("%Y-%m-%dT%H-%M-%SZ")
out = Path("backups/CELL3-SW01") / f"{stamp}.cfg"
out.parent.mkdir(parents=True, exist_ok=True)
out.write_text(config)
```

#### Ansible Playbook (Backup)

```yaml
---
- name: Back up switch configurations
  hosts: switches
  gather_facts: false
  connection: ansible.netcommon.network_cli
  tasks:
    - name: Retrieve running configuration
      cisco.ios.ios_config:
        backup: true
        backup_options:
          dir_path: "./backups/{{ inventory_hostname }}"
          filename: "{{ inventory_hostname }}-{{ lookup('pipe', 'date +%F') }}.cfg"
```

The module names and parameters depend on the platform collection and version in use. Use the collection that matches the switch vendor.

#### Ansible Playbook (Deploy from a Template)

```yaml
---
- name: Render and push switch configuration
  hosts: switches
  gather_facts: false
  connection: ansible.netcommon.network_cli
  tasks:
    - name: Render configuration from template
      ansible.builtin.template:
        src: templates/cell-access.j2
        dest: "rendered/{{ inventory_hostname }}.cfg"
      delegate_to: localhost

    - name: Push configuration (check mode first)
      cisco.ios.ios_config:
        src: "rendered/{{ inventory_hostname }}.cfg"
      check_mode: true
      diff: true
```

Run in **check mode** first and review the diff before applying to production devices.

#### Linux Bridge Equivalent: Saving and Restoring

```bash
# Save the current Linux bridge, VLAN, and addressing state (iproute2 netlink dump)
ip -d link show > /backup/links.txt
bridge vlan show > /backup/bridge-vlan.txt
bridge fdb show > /backup/bridge-fdb.txt
nft list ruleset > /backup/nftables.rules

# Persist configuration managed by systemd-networkd or NetworkManager by copying its files
sudo tar czf /backup/netconf-$(date +%F).tar.gz /etc/systemd/network /etc/nftables.conf
```

#### Generic Industrial Switch Procedure

```text
1. Export configuration via web interface or CLI to the management server (encrypted transport).
2. Record firmware version, serial number, MAC address, and role in the inventory.
3. Store the file with a name that includes hostname and timestamp.
4. Verify the file by importing it into a lab or spare switch of the same model and firmware.
5. Store a copy on the removable configuration memory (if the model supports it).
```

### Restore and Replacement Procedure

#### Replacement Workflow

```mermaid
sequenceDiagram
    participant T as Technician
    participant N as New Switch
    participant S as Backup Server
    participant P as Production Network
    T->>N: Verify model and firmware match inventory
    T->>N: Reset to factory defaults and set temporary management IP
    T->>S: Retrieve latest approved configuration
    T->>N: Import configuration over encrypted channel
    T->>N: Reboot and verify startup configuration loaded
    T->>N: Verify VLANs, STP role, port states, redundancy role
    T->>P: Connect uplinks in documented order
    T->>P: Confirm traffic, ring state, and device connectivity
    T->>S: Record replacement in inventory and change log
```

#### Restore Considerations

| Consideration | Guidance |
| --- | --- |
| **Same model and firmware** | Restore is most reliable on an identical model with the same firmware. Different firmware may reject or reinterpret the file |
| **Firmware first** | Install the recorded firmware version before importing the configuration, when versions differ |
| **Hardware-bound items** | MAC addresses, serial numbers, and licenses may differ. Update records and licenses |
| **Port count and numbering** | A different model may number ports differently, so a direct restore can map settings to wrong ports |
| **Management IP conflicts** | Disconnect the failed unit and avoid connecting two switches with the same IP and role at once |
| **Redundancy role conflicts** | A duplicated spanning tree root, ring manager, or IGMP querier can disrupt the network |
| **Connect uplinks last** | Verify the restored configuration offline before connecting it to the production network |
| **Device identity for PROFINET** | Some environments identify devices by name or topology. Verify that neighbor detection and device naming match |
| **Secrets** | Verify that password hashes, keys, and certificates came through, because some are excluded from exports |
| **Post-restore validation** | Check logs, port states, spanning tree, and redundancy status before declaring the device ready |

**Key Points**

- Never restore a configuration onto a replacement switch while it is connected to the live network. A device that briefly boots with a default or wrong configuration can introduce a loop, a rogue root bridge, or an address conflict.
- Test the restore procedure **before** a failure occurs. An untested backup is an unverified assumption.

### Zero-Touch and Auto-Configuration Mechanisms

| Mechanism | Description | Notes |
| --- | --- | --- |
| **DHCP with options (for example Option 66/67 or vendor options)** | Switch obtains an address and the location of a configuration file | Requires a DHCP and file server in the management network |
| **Removable configuration memory** | The replacement switch reads the stored configuration from a plug-in module | Fastest replacement for many industrial products |
| **PROFINET device naming (DCP)** | Controller assigns names and IP addresses to devices based on topology | Applies to PROFINET switch management features, where supported |
| **Vendor provisioning services** | Cloud or on-premises servers push configuration | Check security and data-residency requirements |
| **Staging area** | Switches are pre-configured on a bench before installation | Reduces on-site time, adds logistics |

Auto-configuration expands the **attack surface** if unauthenticated devices can obtain a configuration or trigger one. Restrict DHCP and file servers to the management network, and require authentication or approved hardware identifiers where supported.

### Security of Backups

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Secrets in files** | Hashes, communities, keys | Use strong hashing, SNMPv3, vault storage, and encrypted repositories |
| **Backup server compromise** | A central store holds the whole plant's configuration | Harden and isolate the server, apply least privilege, monitor access |
| **Interception in transit** | TFTP, FTP, and SNMPv1/v2c expose data | Use SFTP, SCP, HTTPS, SSH, or SNMPv3 |
| **Tampering** | Altered backups restore malicious settings | Hash or sign files, use version control with protected history |
| **Unauthorized restore** | Someone loads an old or malicious file | Role-based access, change approvals, logging |
| **Credential sprawl** | Automation uses shared accounts | Per-system service accounts with limited privileges, SSH keys, rotation |
| **Retention of obsolete secrets** | Old backups contain secrets since rotated | Define retention, re-encrypt, or remove outdated versions |
| **Offline media loss** | A USB drive or module is lost | Encrypt media, track custody |

#### Integrity Verification

```bash
# Create and verify checksums for a backup set
cd /backups/switches
sha256sum *.cfg > SHA256SUMS
sha256sum -c SHA256SUMS

# Sign the checksum file (GPG)
gpg --detach-sign --armor SHA256SUMS
gpg --verify SHA256SUMS.asc SHA256SUMS
```

### Change Management Integration

| Practice | Description |
| --- | --- |
| **Change request** | Every configuration change references an approved change record |
| **Pre-change backup** | Automatically capture the configuration before the change |
| **Peer review** | Review the diff or the rendered template before deployment |
| **Staged rollout** | Apply to a test switch, then one cell, then the rest |
| **Rollback plan** | Document how to return to the prior version and who decides |
| **Post-change validation** | Verify connectivity, redundancy, and key protocol behavior |
| **Maintenance windows** | Schedule disruptive changes during planned stops |
| **Post-change backup** | Capture and tag the new baseline |
| **Documentation update** | Update topology diagrams, port maps, and inventory |

On platforms with a **commit confirmed** or **configure replace with timeout** feature, a change automatically reverts if not confirmed within a time limit. This protects against a change that cuts off management access. Availability depends on the platform.

### Industrial Considerations

| Consideration | Guidance |
| --- | --- |
| **Heterogeneous vendors** | A plant often has several switch vendors. Maintain a per-vendor backup method and a common inventory |
| **Unmanaged to managed mix** | Unmanaged switches have nothing to back up, so document them in the inventory and topology |
| **Limited automation support** | Some industrial switches lack SSH, SCP, or APIs. Use vendor tools, removable media, or SNMP-based mechanisms |
| **Maintenance windows** | Production may allow changes only during planned stops, so schedule backups and changes accordingly |
| **Air-gapped or segmented networks** | The backup server may need to sit inside the OT network, with controlled replication to IT |
| **Safety-related networks** | Apply stricter change control and validation. Document any safety-related network functions |
| **Redundant pairs** | Back up both members, and record which holds which role |
| **PLC and drive configurations** | Switch backups are separate from controller and drive project backups, so manage both in a coordinated asset backup plan |
| **Documentation as a deliverable** | At project handover, include the baseline configurations, templates, and restore procedures |
| **Spare parts** | Keep spare switches of each model, pre-loaded with the current firmware, and record which configuration applies |

### Verification and Testing

1. **Verify file integrity** after each backup (non-empty, expected size, expected header, checksum recorded).
2. **Perform a periodic restore test** on a spare or lab switch of the same model and firmware, and confirm that the restored device behaves identically.
3. **Test a replacement drill** end to end, including firmware check, restore, validation, and reconnection, and record the elapsed time $T_{recovery}$.
4. **Test drift detection** by making a deliberate change and confirming that the alert fires.
5. **Test the backup server failure case** by restoring from the secondary or offline copy.
6. **Test credential rotation** by confirming that automation continues to work after secrets change.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Backup job fails for one switch | Credentials changed, management ACL, SSH key mismatch, device unreachable | Check connectivity, credentials, and host key |
| Backup file is empty or truncated | Session timed out, output paging not disabled, or insufficient privilege | Disable paging, increase timeout, and verify the privilege level |
| Constant diffs with no real change | Timestamps and volatile lines in the export | Normalize before comparison |
| Restore rejected | Firmware mismatch, wrong model, or corrupted or edited file | Match firmware and model, verify checksum, and do not edit binary exports |
| Restore succeeds but ports behave wrongly | Port numbering differs between models, or hardware-bound settings | Review per-port mapping, adjust, and re-validate |
| Management access lost after restore | Management VLAN or IP in the restored file differs from the lab or temporary setup | Use console access, and verify the management settings in the file first |
| Network instability after replacement | Duplicate redundancy role, wrong spanning tree priority, or a loop during boot | Connect uplinks last, and verify roles before connecting |
| Missing secrets after restore | Export excluded passwords or keys | Re-enter secrets from the vault, and update the procedure |
| Template rendering error | Missing variable or wrong data type | Use strict undefined handling and validate variable files |
| Template output differs from the running configuration | Drift, or platform normalization of commands (the device rewrites syntax) | Compare against normalized output and review the actual changes |
| Automation pushes wrong configuration to many switches | Incorrect inventory group or variable | Use check mode, limit the target set, and require review |
| Old backups consuming storage | No retention policy | Define and enforce retention tiers |

### Best Practices

1. **Automate backups.** Do not rely on manual exports. Schedule collection and trigger backups on change events.
2. **Use encrypted transport** and authenticated access for retrieval, and avoid TFTP and FTP where possible.
3. **Store backups off the device, in version control,** with history, diff, and access control.
4. **Protect secrets** with vaulting, encryption, least privilege, and rotation.
5. **Keep an inventory** that records model, serial, firmware, role, location, and the matching configuration version.
6. **Define templates** at global, role, and port-profile levels, and generate configurations from templates and variable files.
7. **Detect drift** by regular comparison against the baseline or template output, and investigate every unexplained difference.
8. **Practice restores.** Test on spare hardware and rehearse a full replacement.
9. **Connect replacements last** and validate redundancy roles before the switch joins the production network.
10. **Integrate with change management,** with pre-change and post-change backups tied to change records.
11. **Maintain spares and offline copies** so recovery does not depend on a single server or network path.
12. **Document recovery procedures** in a form that on-call staff can follow without engineering support.
13. **Validate on actual hardware and firmware,** because configuration formats, export behavior, and restore compatibility differ across vendors, models, and versions.

**Conclusion**

Configuration backup and templating turn switch configuration from an undocumented, device-by-device artifact into a managed asset. Automated, encrypted, versioned backups shorten recovery after hardware failure or a bad change, while templates and port profiles keep similar switches consistent and make drift visible. In industrial networks, where downtime has a direct production cost and replacements are often performed under pressure, the most valuable practices are a tested replacement procedure, spare hardware with known firmware, protection of secrets, awareness of redundancy roles, and integration with change management. Because export formats, restore compatibility, automation interfaces, and zero-touch features vary by vendor, model, and firmware version, validate the entire backup and restore chain on representative hardware before relying on it.

**Related Topics**

- Network automation with Ansible, Netmiko, NAPALM, and vendor APIs
- Infrastructure as code and Git workflows for network configuration
- NETCONF, RESTCONF, YANG models, and gNMI
- Firmware lifecycle management and upgrade procedures
- Secrets management and vault integration
- Network inventory, asset management, and CMDB for OT
- Change management and maintenance window planning
- IEC 62443 configuration management and secure lifecycle requirements
- Syslog and SNMP monitoring of configuration change events
- Disaster recovery planning for OT network infrastructure