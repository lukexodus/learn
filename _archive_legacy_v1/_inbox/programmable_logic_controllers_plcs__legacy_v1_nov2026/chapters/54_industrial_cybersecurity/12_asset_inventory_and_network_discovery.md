## Asset Inventory and Network Discovery


### Overview

An **asset inventory** is a structured, continuously maintained record of every device, software component, and communication path in an industrial control system (ICS). **Network discovery** is the set of techniques used to find those assets and learn their attributes. Together they form the foundation of industrial cybersecurity: protection, detection, patching, and recovery all depend on knowing what exists, where it sits, and how it behaves.

The following terms are used throughout this reference.

| Term | Meaning |
| --- | --- |
| Asset | Any component that contributes to the operation or security of the control system: PLCs, I/O modules, HMIs, engineering workstations (EWS), servers, network devices, and software |
| Asset inventory | The authoritative, attribute-rich list of assets |
| Configuration Management Database (CMDB) | A database that stores assets and their relationships; often an IT-owned system that OT inventories may feed |
| Passive discovery | Identifying assets by observing existing traffic, without transmitting to the devices |
| Active discovery | Identifying assets by sending probes or queries to them |
| Fingerprinting | Inferring device type, vendor, model, and firmware from observed or solicited responses |
| Baseline | A recorded known-good state of assets, configurations, and communications |
| Zone and conduit | IEC 62443 constructs: a zone is a group of assets with common security requirements; a conduit is the controlled communication path between zones |
| SPAN / TAP | Methods for copying network traffic to a monitoring sensor: Switched Port Analyzer (a switch mirror port) and Test Access Point (a dedicated hardware tap) |

**Key Points**

- You cannot secure, patch, or recover an asset you do not know about.
- OT networks are fragile: discovery methods must be chosen to avoid disturbing control traffic and legacy devices.
- An inventory is a living process, not a one-time spreadsheet. Stale inventories are a common cause of failed risk assessments and incident responses.
- Discovery should capture **relationships** (who talks to whom, over which protocol) in addition to device lists.

### Why Asset Inventory Matters

| Security function | Dependence on inventory |
| --- | --- |
| Vulnerability management | Matching firmware and software versions to advisories requires accurate version data |
| Network segmentation | Zones and conduits cannot be defined without knowing assets and their traffic flows |
| Monitoring and detection | Anomaly detection needs a baseline of expected devices and communications |
| Incident response | Responders need to scope impact, isolate devices, and prioritize restoration |
| Backup and recovery | Backups require knowing which controllers exist, their program versions, and where backups reside |
| Risk assessment | Criticality and consequence analysis relies on knowing which assets support which processes |
| Compliance | IEC 62443-2-1, NIST SP 800-82, NIST CSF (Identify function, asset management), NERC CIP-002 (BES Cyber System categorization), and NIS2 all expect asset identification |
| Lifecycle management | End-of-life tracking and spare-parts planning need model and firmware data |

### Asset Categories in a PLC-Based Environment

| Category | Examples |
| --- | --- |
| Controllers | PLCs, safety PLCs, PACs, DCS controllers, RTUs |
| Distributed I/O and drives | Remote I/O racks, variable-frequency drives, motion controllers, smart instruments |
| Operator interfaces | HMIs, operator panels, SCADA clients |
| Servers | SCADA servers, historians, OPC servers, MES gateways |
| Engineering and maintenance | Engineering workstations, laptops, programming devices |
| Network infrastructure | Managed and unmanaged switches, routers, firewalls, wireless access points, protocol gateways, serial-to-Ethernet converters |
| Security infrastructure | Sensors, IDS, data diodes, jump hosts, remote access gateways |
| Software | Operating systems, engineering suites, runtimes, drivers, databases, third-party libraries |
| Logical assets | Control programs, configuration files, user accounts, certificates, firewall rules |
| Physical and environmental | Cabinets, power supplies, UPS, serial and fieldbus segments |
| Third-party and temporary | Vendor laptops, OEM skid controllers, contractor equipment |

### Recommended Inventory Attributes

A useful inventory goes beyond IP and MAC addresses. The table groups attributes by purpose.

| Group | Attributes |
| --- | --- |
| Identification | Asset ID or tag, hostname, description, serial number, asset type |
| Hardware | Vendor, model, catalog or order number, hardware revision, installed modules, slot configuration |
| Firmware and software | Firmware version, bootloader version, OS and build, engineering software version, installed applications, patch level |
| Network | IP address, MAC address, VLAN, subnet, switch and port, zone, conduit membership, DNS and NTP settings |
| Services and protocols | Open ports, enabled services (web server, FTP, SNMP, OPC UA), industrial protocols in use |
| Configuration | Program or project name, last-modified timestamp, checksum or hash of logic, mode switch position, access-protection status |
| Security posture | Authentication settings, default credentials status, known vulnerabilities, hardening status |
| Operational context | Process or line supported, criticality, safety function (SIS), redundancy role, physical location |
| Ownership | Asset owner, maintenance contact, vendor support contract |
| Lifecycle | Install date, support status (active, end-of-sale, end-of-life), planned replacement |
| Provenance | Discovery source, first seen, last seen, confidence level |

**Example**

A single inventory record expressed as JSON:

```json
{
  "asset_id": "PLC-LINE2-01",
  "type": "plc",
  "vendor": "ExampleVendor",
  "model": "EV-CPU-1500",
  "firmware": "3.2.1",
  "serial": "SN-0012345",
  "network": {
    "ip": "10.20.40.11",
    "mac": "00:1B:1B:AA:BB:CC",
    "vlan": 240,
    "zone": "Line2-Control",
    "switch_port": "SW-L2-01/Gi1/0/7"
  },
  "services": [
    {"port": 102, "proto": "tcp", "name": "s7comm"},
    {"port": 443, "proto": "tcp", "name": "https"}
  ],
  "criticality": "high",
  "safety_related": false,
  "logic_hash": "sha256:9f2c4a7e1d...b81a",
  "owner": "controls-engineering",
  "support_status": "active",
  "discovery_source": "passive-sensor-01",
  "first_seen": "2026-03-14T08:21:00Z",
  "last_seen": "2026-11-18T06:02:00Z"
}
```

(The vendor, model, serial, and addresses above are placeholders.)

### Purdue Model Context

The Purdue Enterprise Reference Architecture (as used in ISA-95 and IEC 62443 discussions) organizes assets by function and helps place discovery sensors and decide which methods are safe at each level.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Purdue Levels and Discovery Sensor Placement (svg_diagram)</title>
<rect width="760" height="430" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Purdue Levels and Discovery Sensor Placement (svg_diagram)</text>
<rect x="30" y="40" width="420" height="52" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="240" y="62" text-anchor="middle" font-weight="bold" fill="#111111">Levels 4-5: Enterprise / Business</text>
<text x="240" y="80" text-anchor="middle" fill="#111111">ERP, IT CMDB, email</text>
<rect x="30" y="106" width="420" height="52" rx="6" fill="#fff4e0" stroke="#aa7722" />
<text x="240" y="128" text-anchor="middle" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ</text>
<text x="240" y="146" text-anchor="middle" fill="#111111">Inventory platform, patch staging, jump host</text>
<rect x="30" y="172" width="420" height="52" rx="6" fill="#e6f4ea" stroke="#2f7d4a" />
<text x="240" y="194" text-anchor="middle" font-weight="bold" fill="#111111">Level 3: Site Operations</text>
<text x="240" y="212" text-anchor="middle" fill="#111111">SCADA servers, historian, EWS</text>
<rect x="30" y="238" width="420" height="52" rx="6" fill="#fce8e6" stroke="#b3382c" />
<text x="240" y="260" text-anchor="middle" font-weight="bold" fill="#111111">Level 2: Area Supervisory</text>
<text x="240" y="278" text-anchor="middle" fill="#111111">HMIs, supervisory network switches</text>
<rect x="30" y="304" width="420" height="52" rx="6" fill="#fce8e6" stroke="#b3382c" />
<text x="240" y="326" text-anchor="middle" font-weight="bold" fill="#111111">Level 1: Basic Control</text>
<text x="240" y="344" text-anchor="middle" fill="#111111">PLCs, safety controllers, drives</text>
<rect x="30" y="370" width="420" height="40" rx="6" fill="#f2f2f2" stroke="#666666" />
<text x="240" y="395" text-anchor="middle" font-weight="bold" fill="#111111">Level 0: Sensors and Actuators</text>
<rect x="520" y="172" width="210" height="52" rx="6" fill="#f3e8fd" stroke="#7a3fa0" />
<text x="625" y="194" text-anchor="middle" font-weight="bold" fill="#111111">Passive Sensor</text>
<text x="625" y="212" text-anchor="middle" fill="#111111">via SPAN or TAP</text>
<rect x="520" y="304" width="210" height="52" rx="6" fill="#f3e8fd" stroke="#7a3fa0" />
<text x="625" y="326" text-anchor="middle" font-weight="bold" fill="#111111">Passive Sensor</text>
<text x="625" y="344" text-anchor="middle" fill="#111111">via TAP on control network</text>
<rect x="520" y="106" width="210" height="52" rx="6" fill="#f3e8fd" stroke="#7a3fa0" />
<text x="625" y="128" text-anchor="middle" font-weight="bold" fill="#111111">Central Console</text>
<text x="625" y="146" text-anchor="middle" fill="#111111">Aggregates, correlates, exports</text>
<line x1="520" y1="198" x2="450" y2="198" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="520" y1="330" x2="450" y2="330" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="625" y1="172" x2="625" y2="158" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="625" y="290" text-anchor="middle" fill="#333333">Sensors copy traffic only;</text>
<text x="625" y="306" text-anchor="middle" fill="#333333"> no packets sent to controllers</text>
</svg>

In general:

- **Levels 0–1** are the most fragile. Prefer passive observation, configuration-file analysis, and vendor tools.
- **Levels 2–3** contain Windows and Linux hosts where authenticated, agent-based, or carefully scoped active methods are typically acceptable after testing.
- **Level 3.5 and above** use conventional IT discovery with usual precautions.

### Discovery Methods

#### Method Comparison

| Method | Description | Strengths | Limitations | Risk to controllers |
| --- | --- | --- | --- | --- |
| Passive network monitoring | Sensor analyzes mirrored traffic with deep packet inspection (DPI) | Safe, continuous, reveals communication relationships | Sees only devices that transmit on the monitored segment; silent devices are missed; limited detail for devices that do not broadcast firmware data | None |
| Safe active querying (native protocol) | Sends vendor-protocol read requests (for example, device identification or module information reads) | Rich, authoritative detail (model, firmware, modules) | Requires protocol knowledge and credentials in some cases; load on device | Low when throttled and tested; varies by device |
| Generic active scanning (ICMP, TCP, UDP port scans) | Nmap or similar | Finds anything that responds | Can crash fragile network stacks; noisy; limited OT-specific detail | Moderate to high on legacy devices |
| Configuration and project file parsing | Reads PLC project backups, exported configs, switch configs | No network impact; shows logic and module data | Only as current as the file; requires file access | None |
| Switch and infrastructure queries | SNMP, LLDP/CDP, MAC and ARP tables, LLDP-MED | Maps topology and the switch port of each device | Needs read access to switches; SNMPv3 recommended | Low |
| Host-based agents or authenticated scans | Software on Windows and Linux hosts reports software and patches | Deep software data | Agent support limited on legacy and embedded systems; must be vendor-qualified | Low to moderate on hosts |
| Vendor asset management tools | Vendor platforms read versions from their own controllers | Accurate for that vendor's ecosystem | Vendor-specific; incomplete in multi-vendor sites | Low |
| Physical walkdown | Manual audit with barcode or nameplate reading | Finds isolated and serial-connected devices | Labor-intensive; point-in-time | None |
| Wireless and RF survey | Detects rogue access points and wireless field devices | Finds unmanaged wireless | Needs specialized equipment | None |

**Key Points**

- A mature program **combines** methods. Passive monitoring supplies continuous coverage, while configuration parsing, switch queries, and walkdowns fill the gaps.
- Treat any active technique against Level 0–1 devices as a change that requires lab validation, vendor consultation, and an approved window. Device behavior varies by model and firmware.

#### Passive Discovery in Detail

Passive discovery relies on a sensor connected to a SPAN port or network TAP. The sensor decodes industrial protocols and extracts device attributes.

**What passive sensors can learn**

| Protocol or source | Typical information extracted |
| --- | --- |
| ARP, DHCP, broadcast traffic | IP-to-MAC mapping, hostnames, vendor via MAC OUI |
| LLDP, CDP | Neighbor identity, switch port, device capabilities |
| Siemens S7comm / S7comm-plus | Module type, firmware, rack and slot, CPU mode (depends on message types observed) |
| EtherNet/IP and CIP | Identity object: vendor ID, product type, product code, revision, serial number |
| Modbus/TCP | Unit IDs, function codes, register ranges accessed |
| PROFINET DCP and PROFINET-IO | Station name, device role, vendor and device ID |
| OPC UA, OPC Classic | Server and client relationships, endpoints |
| DNP3, IEC 60870-5-104, IEC 61850 (MMS, GOOSE) | Outstation addresses, point lists, publisher and subscriber relationships |
| BACnet | Device instances, object lists from I-Am messages |
| SNMP, Syslog | Device descriptions and event sources |
| HTTP/HTTPS, SMB, RDP, SSH | Software banners and user-agent strings of Windows and Linux hosts |

**Passive sensor placement guidance**

1. Mirror uplinks and inter-zone links first. This captures north-south and conduit traffic.
2. Add sensors on key control-network aggregation switches to see east-west traffic within a zone.
3. Prefer a TAP on critical links, because a SPAN port can drop packets under load and may alter switch behavior; use hardware TAPs where loss must be avoided.
4. Plan sensor capacity: aggregate mirrored traffic must not exceed the sensor's inspection throughput.
5. In ring topologies (for example, Media Redundancy Protocol or Device Level Ring), confirm that mirrored sessions do not interfere with redundancy.

**Example**

Cisco-style SPAN configuration that mirrors an uplink to a sensor port (syntax varies by platform and software release):

```text
monitor session 1 source interface GigabitEthernet1/0/1 both
monitor session 1 destination interface GigabitEthernet1/0/24
```

Quick passive capture on a mirror interface to verify visibility of industrial protocols:

```bash
sudo tcpdump -i eth1 -nn -c 200 'tcp port 102 or tcp port 502 or tcp port 44818 or udp port 2222'
```

**Output**

```text
10:15:02.114 IP 10.20.30.10.51022 > 10.20.40.11.102: Flags [P.], length 71
10:15:02.116 IP 10.20.40.11.102 > 10.20.30.10.51022: Flags [P.], length 85
10:15:02.350 IP 10.20.40.21.50210 > 10.20.40.11.44818: Flags [P.], length 54
...
```

This confirms that S7comm-style (TCP 102) and EtherNet/IP (TCP 44818) sessions are visible to the sensor.

**Limitations of passive discovery**

- Devices that are idle, standby, or on unmonitored segments will not appear.
- Firmware detail depends on whether the protocol exchange carries it; some devices reveal only vendor and type.
- Encrypted protocols (for example, TLS-secured OPC UA or newer secured vendor protocols) limit payload inspection; metadata and certificates may still be available.
- Devices behind serial gateways may be visible only as a single converter address.

#### Active Discovery in Detail

Active discovery should be gradual and conservative.

```mermaid
flowchart TD
    A["Define scope and zones"] --> B["Review vendor guidance for target devices"]
    B --> C["Test in lab on identical hardware and firmware"]
    C -->|Device faults or load too high| D["Do not run on production; use passive and file-based methods"]
    C -->|Safe at tested rate| E["Obtain change approval and maintenance window"]
    E --> F["Run native-protocol queries with throttling"]
    F --> G["Monitor controller diagnostics and process during scan"]
    G -->|Anomaly| H["Stop immediately and review"]
    G -->|Normal| I["Merge results into inventory"]
```

Safe active techniques include:

- **Native read-only identification requests** (for example, EtherNet/IP ListIdentity, PROFINET DCP Identify, S7 SZL reads, BACnet Who-Is), rate-limited. These are designed for device discovery and are generally the least intrusive active option, though behavior may differ across firmware.
- **SNMPv3 queries** to switches and managed devices.
- **Authenticated host queries** such as WMI or SSH-based inventory on HMIs and servers, using read-only service accounts.

Techniques to avoid on production control networks unless validated:

- Full-range TCP SYN or UDP port sweeps
- OS fingerprinting probes against embedded controllers
- Vulnerability scanners with intrusive plugins
- High-rate ICMP sweeps

**Example**

A conservative Nmap sweep for use only in a lab, or in production only after validation. It is limited to specific ports, uses slow timing, and avoids OS fingerprinting:

```bash
nmap -sT -Pn -T1 --max-rate 5 --max-retries 1 -p 102,502,44818,4840,80,443 10.20.40.0/24 -oA plc_zone_scan
```

Targeted, protocol-aware discovery using Nmap NSE scripts (script availability and behavior depend on the Nmap version; test in a lab first):

```bash
nmap -sT -Pn -T1 -p 44818 --script enip-info 10.20.40.11
nmap -sT -Pn -T1 -p 102 --script s7-info 10.20.40.11
nmap -sT -Pn -T1 -p 502 --script modbus-discover 10.20.40.11
```

**Output**

```text
PORT      STATE SERVICE
44818/tcp open  EtherNet-IP-2
| enip-info:
|   Vendor: ExampleVendor (1)
|   Product Name: EV-CPU-1500
|   Serial Number: 0x00A1B2C3
|   Device Type: Programmable Logic Controller (14)
|   Product Code: 62
|   Revision: 3.2
|_  Device IP: 10.20.40.11
```

(Values are illustrative.)

#### Safe Native-Protocol Query Script

The following Python script performs a read-only EtherNet/IP `ListIdentity` request over UDP to a single host and decodes the identity response. It is intended for use with a test device or after approval; the response layout follows the publicly documented ODVA encapsulation format, and field handling may vary by device.

```python
#!/usr/bin/env python3
"""Read-only EtherNet/IP ListIdentity query for a single device."""
import socket
import struct
import sys

ENIP_PORT = 44818
LIST_IDENTITY = 0x0063


def query(ip, timeout=3.0):
    # 24-byte encapsulation header: command, length, session, status, context(8), options
    header = struct.pack("<HHII8sI", LIST_IDENTITY, 0, 0, 0, b"\x00" * 8, 0)
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.settimeout(timeout)
    try:
        s.sendto(header, (ip, ENIP_PORT))
        data, _ = s.recvfrom(4096)
    finally:
        s.close()
    return data


def parse(data):
    # Skip 24-byte header; then item count (2), item type (2), item length (2)
    off = 24
    count, = struct.unpack_from("<H", data, off); off += 2
    if count < 1:
        return None
    item_type, item_len = struct.unpack_from("<HH", data, off); off += 4
    # Identity item: encap version(2), sockaddr(16), vendor(2), type(2), code(2),
    # rev major(1), rev minor(1), status(2), serial(4), name len(1), name, state(1)
    off += 2 + 16
    vendor, dev_type, code, rmaj, rmin, status, serial = struct.unpack_from("<HHHBBHI", data, off)
    off += 14
    nlen = data[off]; off += 1
    name = data[off:off + nlen].decode(errors="replace")
    return {
        "vendor_id": vendor, "device_type": dev_type, "product_code": code,
        "revision": f"{rmaj}.{rmin}", "serial": f"0x{serial:08X}", "product_name": name,
    }


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: enip_identity.py <ip>")
    try:
        info = parse(query(sys.argv[1]))
    except (socket.timeout, struct.error) as exc:
        sys.exit(f"no valid response: {exc}")
    for k, v in (info or {}).items():
        print(f"{k:14}: {v}")
```

**Output**

```text
vendor_id     : 1
device_type   : 14
product_code  : 62
revision      : 3.2
serial        : 0x00A1B2C3
product_name  : EV-CPU-1500
```

(Values are illustrative.)

### Infrastructure-Based Topology Discovery

Switch data reveals where devices physically connect, which is essential for isolating a compromised asset quickly.

| Source | Data obtained |
| --- | --- |
| MAC address (forwarding) table | Which switch port each MAC address was learned on |
| ARP table (on routers and L3 switches) | IP-to-MAC mappings per VLAN |
| LLDP / CDP neighbors | Switch-to-switch and switch-to-device links |
| SNMP interface and VLAN MIBs | Port status, VLAN membership, link speed |
| Spanning-tree and ring-protocol state | Topology and redundancy status |
| Flow records (NetFlow, IPFIX, sFlow) | Observed conversations and volumes |

**Example**

SNMPv3 query of a switch's LLDP neighbor table using Net-SNMP (credentials are placeholders):

```bash
snmpwalk -v3 -l authPriv -u ot_readonly -a SHA -A 'AuthPass' -x AES -X 'PrivPass' 10.20.1.2 1.0.8802.1.1.2.1.4.1.1
```

Use SNMPv3 with authentication and encryption, read-only accounts, and an allow-list of management stations.

### Software and Logical Asset Inventory

#### Windows and Linux Hosts

Collect, at minimum: operating system and build, installed applications and versions, installed patches, running services, local accounts, open ports, and USB or removable media policy state.

**Example**

PowerShell query of installed software and hotfixes on a Windows HMI (run with a read-only, vendor-approved account):

```powershell
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, BuildNumber
Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* |
  Select-Object DisplayName, DisplayVersion, Publisher |
  Sort-Object DisplayName
Get-HotFix | Select-Object HotFixID, InstalledOn | Sort-Object InstalledOn -Descending
```

Linux equivalent:

```bash
cat /etc/os-release
dpkg -l 2>/dev/null | head -50    # Debian-based
rpm -qa 2>/dev/null | head -50    # RPM-based
ss -tulpn
```

#### PLC Program and Configuration Inventory

The control logic and configuration are assets in their own right. Track:

- Program name, version, and last-modified timestamp
- A cryptographic hash of the exported project, used to detect unauthorized changes
- Hardware configuration (module list and slot assignments)
- Access-protection and communication settings
- Where the authoritative backup is stored and when it was last verified

**Example**

Hashing a set of exported project backups to create a baseline manifest:

```bash
find /backups/plc -type f \( -name "*.zap" -o -name "*.acd" -o -name "*.project" \) \
  -exec sha256sum {} \; > plc_baseline_$(date +%Y%m%d).sha256
```

Later verification against the baseline:

```bash
sha256sum -c plc_baseline_20261118.sha256
```

**Output**

```text
/backups/plc/line2_plc01.zap: OK
/backups/plc/line2_plc02.zap: FAILED
sha256sum: WARNING: 1 computed checksum did NOT match
```

A mismatch triggers investigation: it may be a legitimate, documented change, or it may indicate unauthorized modification.

#### Software Bill of Materials (SBOM)

Where suppliers provide SBOMs (SPDX or CycloneDX), ingest them so that component-level vulnerabilities (for example, an embedded TCP/IP stack or a bundled Java runtime) can be matched to deployed devices. Associate each SBOM with the specific product and firmware version in the inventory.

### Identifiers and Normalization

Normalization allows asset records to be matched against external data sources.

| Identifier | Purpose |
| --- | --- |
| MAC OUI (first three octets) | Identifies the network interface manufacturer; not necessarily the device vendor |
| CPE 2.3 name | Standard naming for products and versions, used by NVD |
| Package URL (purl) | Identifies software components in SBOMs |
| Vendor part and catalog numbers | Exact hardware matching for advisories and spares |
| Serial number | Unique identification for warranty, lifecycle, and chain of custody |
| Asset tag or barcode | Physical correlation |

**Example**

A CPE 2.3 name for a controller firmware (placeholder components):

```text
cpe:2.3:o:examplevendor:ev-cpu-1500_firmware:3.2.1:*:*:*:*:*:*:*
```

### Reconciling Multiple Sources

Different discovery sources describe the same asset with different fields and levels of confidence. A reconciliation process merges them into a single record.

```mermaid
flowchart LR
    P["Passive sensor"] --> R["Reconciliation engine"]
    A["Safe active queries"] --> R
    C["Config and project files"] --> R
    S["Switch MAC, ARP, LLDP data"] --> R
    H["Host agents or authenticated scans"] --> R
    M["Manual walkdown and CMDB import"] --> R
    R --> D["Deduplicate by MAC, serial, hostname"]
    D --> N["Normalize to CPE and purl"]
    N --> E["Enrich: criticality, zone, owner"]
    E --> I["Authoritative asset inventory"]
    I --> V["Vulnerability management"]
    I --> T["Monitoring and baselines"]
    I --> X["Incident response and recovery"]
```

**Reconciliation rules (example)**

| Conflict | Suggested handling |
| --- | --- |
| Same MAC, different IPs over time | Treat as one asset with IP history (DHCP or re-addressing) |
| Same IP, different MACs | Flag for review: possible device replacement, IP conflict, or spoofing |
| Firmware reported differently by two sources | Prefer the source with higher confidence (native query over inference) and record the discrepancy |
| Asset in inventory but not seen for N days | Mark stale; investigate whether it is offline, decommissioned, or moved |
| New device appears | Raise an alert and require classification and owner assignment |

### Building the Inventory: A Phased Approach

**Phase 1: Scope and plan**

1. Define the boundary: sites, lines, zones, and system types.
2. Identify stakeholders: operations, controls engineering, maintenance, IT, safety, and vendors.
3. Gather existing documentation: network drawings, I/O lists, project backups, spare-parts lists, and maintenance records.
4. Choose a tool strategy and agree on acceptable discovery methods per Purdue level.

**Phase 2: Collect**

1. Deploy passive sensors at conduits and aggregation points.
2. Pull configuration data from switches and firewalls.
3. Parse PLC and HMI project backups.
4. Run approved host-based collection on Windows and Linux systems.
5. Conduct walkdowns for serial, isolated, and unmanaged devices.

**Phase 3: Normalize and enrich**

1. Reconcile duplicates, apply identifiers (CPE, purl), and resolve conflicts.
2. Add business context: process, criticality, safety role, owner, and zone.
3. Map communication relationships.

**Phase 4: Validate**

1. Cross-check against drawings and field verification for a sample of assets.
2. Confirm that every network segment has at least one discovery source.
3. Record coverage metrics and known blind spots.

**Phase 5: Operate**

1. Keep passive monitoring running and alert on new or changed assets.
2. Tie the inventory into change management so approved changes update records.
3. Review on a fixed schedule and after major projects or outages.

### Network Mapping and Communication Baselines

An inventory is more useful when paired with a **communication map**: a record of which assets communicate, over which protocols, ports, and function codes, and how often. This supports segmentation design and anomaly detection.

**Example**

A communication matrix (excerpt):

| Source | Destination | Protocol / Port | Function | Direction | Frequency | Allowed |
| --- | --- | --- | --- | --- | --- | --- |
| EWS-01 (10.20.30.10) | PLC-LINE2-01 (10.20.40.11) | S7comm, TCP 102 | Program upload/download | EWS to PLC | On demand | Yes (maintenance) |
| HMI-LINE2-01 (10.20.30.21) | PLC-LINE2-01 (10.20.40.11) | S7comm, TCP 102 | Tag read/write | HMI to PLC | Cyclic, 500 ms | Yes |
| Historian (10.20.20.5) | PLC-LINE2-01 (10.20.40.11) | OPC UA, TCP 4840 | Data collection | Historian to PLC | Cyclic, 1 s | Yes |
| Unknown host (10.20.30.99) | PLC-LINE2-01 (10.20.40.11) | S7comm, TCP 102 | Write | Unknown to PLC | Once | No: investigate |

Deriving a baseline from a packet capture with `tshark` (conversation summary):

```bash
tshark -r line2_capture.pcapng -q -z conv,tcp | head -30
```

**Output**

```text
================================================================================
TCP Conversations
Filter:<No Filter>
|       <-      | |       ->      | |     Total     |
10.20.30.21:50510 <-> 10.20.40.11:102     1204 ... 1198 ... 2402 ...
10.20.30.10:51022 <-> 10.20.40.11:102       71 ...   85 ...  156 ...
```

### Tooling Landscape

The categories below describe typical tool types. Product names are examples only; capabilities and licensing change, so verify current documentation.

| Category | Examples | Notes |
| --- | --- | --- |
| Passive OT monitoring platforms | Claroty, Nozomi Networks, Dragos, Armis, Forescout, Microsoft Defender for IoT, Tenable OT Security (passive and optional active) | DPI of industrial protocols, asset profiling, vulnerability matching |
| Open-source network analysis | Wireshark / tshark, Zeek (with ICS protocol parsers), Suricata, Malcolm (CISA-developed, built on Zeek and Suricata) | Flexible and low cost; require engineering effort |
| Open-source scanners | Nmap with ICS NSE scripts | Use only with extreme care on OT |
| Vendor asset management | Vendor-supplied asset and version management utilities | Accurate within a single vendor's ecosystem |
| CMDB / IT asset management | ServiceNow, others | Business context, ownership, and integration with IT processes |
| Switch and network management | SNMP-based NMS, vendor network managers | Topology and port data |
| Vulnerability platforms | OT-aware vulnerability managers | Correlate inventory to CVE, KEV, and EPSS data |
| Configuration and backup management | Version-control platforms for PLC logic and configs | Change detection and recovery |

**Example**

Using Zeek to log industrial protocol metadata from a capture (requires the relevant protocol analyzer packages to be installed; analyzer availability varies):

```bash
zeek -C -r line2_capture.pcapng
cat conn.log | zeek-cut id.orig_h id.resp_h id.resp_p proto service | sort | uniq -c | sort -nr | head
```

**Output**

```text
   1198 10.20.30.21  10.20.40.11  102    tcp  -
    604 10.20.40.21  10.20.40.11  44818  tcp  -
     12 10.20.30.10  10.20.40.11  102    tcp  -
```

### Open-Source Pipeline Example: Passive Inventory from a Capture

The following script builds a minimal device list from a packet capture by combining ARP data with IP addresses seen on known industrial ports. It requires the `scapy` library. It is a teaching example and does not replace a purpose-built OT monitoring platform.

```python
#!/usr/bin/env python3
"""Build a minimal passive asset list from a pcap using ARP and ICS port heuristics."""
import csv
import sys
from collections import defaultdict

from scapy.all import ARP, IP, TCP, UDP, rdpcap

ICS_PORTS = {
    102: "s7comm", 502: "modbus", 44818: "enip", 2222: "enip-io",
    4840: "opcua", 20000: "dnp3", 2404: "iec104", 47808: "bacnet",
}


def main(pcap_path, out_csv):
    ip_mac = {}
    services = defaultdict(set)
    peers = defaultdict(set)

    for pkt in rdpcap(pcap_path):
        if ARP in pkt:
            ip_mac[pkt[ARP].psrc] = pkt[ARP].hwsrc
        if IP in pkt:
            src, dst = pkt[IP].src, pkt[IP].dst
            layer = TCP if TCP in pkt else UDP if UDP in pkt else None
            if layer:
                dport = pkt[layer].dport
                if dport in ICS_PORTS:
                    services[dst].add(ICS_PORTS[dport])  # the responder offers the service
                    peers[dst].add(src)

    with open(out_csv, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["ip", "mac", "services", "peer_count"])
        for ip in sorted(set(services) | set(ip_mac)):
            w.writerow([ip, ip_mac.get(ip, ""), ";".join(sorted(services.get(ip, []))),
                        len(peers.get(ip, []))])


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("usage: passive_inventory.py capture.pcapng assets.csv")
    main(sys.argv[1], sys.argv[2])
```

**Output**

```text
ip,mac,services,peer_count
10.20.30.21,00:1b:1b:11:22:33,,0
10.20.40.11,00:1b:1b:aa:bb:cc,enip;s7comm,3
10.20.40.21,00:1b:1b:44:55:66,enip,1
```

Heuristics based on port numbers can misclassify traffic, because ports can be reconfigured, so treat the output as a starting point for verification.

### Coverage and Quality Measurement

| Metric | Definition |
| --- | --- |
| Discovery coverage | Share of network segments monitored by at least one discovery source |
| Attribute completeness | Share of assets with all mandatory fields populated |
| Firmware-known rate | Share of controllers with a verified firmware version |
| Freshness | Share of assets seen or verified within the defined interval |
| Unknown or unclassified assets | Count of devices without owner or criticality |
| Reconciliation conflicts open | Count of unresolved conflicts between sources |

$$\text{Coverage} = \frac{N_{\text{assets with} \geq 1 \text{ source}}}{N_{\text{known assets}}} \times 100\%$$



$$\text{Completeness} = \frac{\sum_{i=1}^{n} f_i}{n \cdot m} \times 100\%$$

where $n$ is the number of assets, $m$ is the number of mandatory attributes, and $f_i$ is the count of populated mandatory attributes for asset $i$.

Because the denominator in Coverage depends on assets already known, it can overstate real coverage; validate with independent sources such as drawings, I/O lists, and walkdowns.

### Governance and Processes

- **Ownership.** Assign an inventory owner (typically OT engineering or OT security) and a named owner for each asset.
- **Change integration.** Link the management-of-change process to the inventory so updates occur at the time of the change.
- **Rogue and unauthorized device handling.** Define response steps when an unknown device appears: verify, classify, quarantine if needed, and record the outcome.
- **Third-party and temporary devices.** Require registration of vendor laptops and OEM equipment before connection.
- **Data protection.** The inventory is sensitive: it reveals network layout, firmware versions, and exposed services. Restrict access and protect it like other security documentation.
- **Retention and audit trail.** Keep history of changes (who, what, when) to support investigations and compliance.
- **Review cadence.** Reconcile on a schedule, for example continuous passive updates plus quarterly validation, adjusted to site risk [Inference: cadence is organization-specific, not standardized].

### Challenges and Mitigations

| Challenge | Mitigation |
| --- | --- |
| Legacy and serial devices invisible to Ethernet sensors | Walkdowns, protocol-converter logs, and serial-line monitoring where feasible |
| Fragile devices that crash under active scans | Passive-first approach, lab testing, vendor guidance, strict throttling |
| Limited visibility due to unmanaged switches | Replace critical unmanaged switches with managed ones, or use inline TAPs |
| Encrypted industrial protocols | Use metadata, certificates, and endpoint-side data; ensure sensors can still see flow records |
| Siloed ownership between IT and OT | Joint governance and shared CMDB integration with clear field ownership |
| Rapidly changing temporary devices | Registration process, NAC (network access control) where appropriate, and alerting on new MACs |
| NAT, VLAN, and remote sites obscure addresses | Deploy sensors per site, and use MAC and serial-based identity in addition to IP |
| Inventory drift | Automated continuous discovery, change-management hooks, and scheduled validation |
| Mixed vendor data quality | Normalization, confidence scoring, and reconciliation rules |

### Common Pitfalls and Best Practices

**Pitfalls**

- Running a general-purpose vulnerability or port scanner against production PLCs without testing
- Maintaining the inventory only in a static spreadsheet that goes stale
- Recording only IP and MAC addresses and omitting firmware, modules, and zone
- Ignoring switches, serial gateways, wireless devices, and remote-access points
- Missing logical assets such as PLC programs, accounts, and firewall rules
- Placing sensors only at the perimeter and missing internal zone traffic
- Not assigning owners or criticality, which blocks prioritization
- Treating the SPAN port as lossless and trusting incomplete captures

**Best Practices**

- Start passive; add safe native-protocol queries only after lab validation
- Combine at least three source types (network, configuration, and manual)
- Capture relationships and communication baselines, not just a device list
- Use standard identifiers (CPE, purl) so inventory data feeds vulnerability management
- Alert on new, changed, and missing assets
- Tie inventory updates to management of change
- Protect the inventory as sensitive data
- Measure coverage and completeness, and report blind spots openly

**Conclusion**

Asset inventory and network discovery supply the visibility that every other industrial cybersecurity activity depends on. A reliable approach blends passive monitoring, careful and validated active queries, configuration and project parsing, infrastructure data, and physical verification, then reconciles the results into a normalized, enriched, and continuously updated record. Because OT environments are sensitive to disruption, method selection must respect each device's fragility and the Purdue level, and procedures should be validated against vendor documentation and lab results before use in production.

**Related Topics**

- Network Segmentation with IEC 62443 Zones and Conduits
- Passive OT Network Monitoring and Anomaly Detection
- Patch and Vulnerability Management
- PLC Hardening and Access Protection
- Backup, Recovery, and PLC Program Version Control
- SBOM, VEX, and CSAF Adoption for Asset Owners
- Network Access Control and Rogue Device Detection
- Industrial Protocol Security (Modbus, EtherNet/IP, PROFINET, S7comm, OPC UA)
- Risk Assessment and Criticality Analysis
- Industrial Incident Response Planning