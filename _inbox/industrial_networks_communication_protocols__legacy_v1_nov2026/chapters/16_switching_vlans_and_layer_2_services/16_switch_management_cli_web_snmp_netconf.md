## Switch Management: CLI, Web, SNMP, NETCONF


### Introduction and Scope

Switch management is the set of interfaces, protocols, and practices used to **configure, monitor, troubleshoot, and secure** a managed Ethernet switch after it is installed. In industrial networks, the same switch may be touched by a commissioning technician, a controls engineer, an IT/OT network operations team, a SCADA or network-monitoring system, and an automation platform. Each uses a different interface.

This topic covers:

- **Management plane concepts**: in-band versus out-of-band access, management VLANs, and separation of management, control, and data planes.
- **Command-Line Interface (CLI)**: console, SSH, and Telnet, with hardening guidance.
- **Web management (HTTP/HTTPS)**: embedded web servers and their security posture.
- **SNMP**: versions 1, 2c, and 3, the MIB/OID model, polling, traps and informs, and key MIBs for Layer 2 switches.
- **NETCONF and YANG**: a transactional, model-driven configuration protocol, with RESTCONF and gNMI as related interfaces.
- **Supporting services**: syslog, NTP, AAA (RADIUS/TACACS+), LLDP, and configuration backup.
- **Industrial-specific management paths**: PROFINET (DCP, SNMP, LLDP-MIB), EtherNet/IP (CIP), and OPC UA.
- **Security, automation, verification, and troubleshooting.**

Command syntax uses Cisco IOS-style CLI, Net-SNMP tools, and Python with `ncclient`. Available features, defaults, and syntax vary by vendor, platform, and software release, so verify against the documentation for the specific device.

### Industrial Context: Why Management Interfaces Matter

Switches in plant networks are frequently unattended, installed in cabinets, and expected to run for years. Management decisions have operational consequences.

| Concern | Relevance to switch management |
| --- | --- |
| Availability | A bad configuration push or an accidental reload can stop a production line. Transactional and rollback-capable interfaces reduce this risk. |
| Visibility | Operators need port status, link errors, and topology to diagnose faults. SNMP and LLDP feed monitoring and asset-inventory tools. |
| Attack surface | Management interfaces are high-value targets. Default credentials, Telnet, SNMPv1/v2c community strings, and unauthenticated web servers are common weaknesses in OT. |
| Mixed audiences | Controls engineers often prefer web GUIs or vendor engineering tools, while network teams prefer CLI and automation. Both must be reconciled under one change-control process. |
| Lifecycle | Devices are replaced in the field. Zero-touch or tool-assisted provisioning (for example PROFINET DCP name/IP assignment, or configuration templates) reduces errors. |
| Compliance | IEC 62443 requires authentication, authorization, audit logging, and secure communication on management paths. |

### Management Plane Architecture

#### Planes of a Switch

| Plane | Function | Examples |
| --- | --- | --- |
| **Data plane** | Forwards frames at line rate | MAC learning and lookup, VLAN forwarding, queuing |
| **Control plane** | Runs protocols that build forwarding state | Spanning Tree, LACP, LLDP, MRP, IGMP snooping |
| **Management plane** | Lets operators and systems configure and observe the device | SSH, HTTPS, SNMP, NETCONF, syslog, NTP |

Management traffic terminates on the switch CPU, which is far less powerful than the forwarding ASIC. Excessive polling, broadcast storms reaching the CPU, or scans against management services can degrade management responsiveness and, on some platforms, control-plane protocol timing.

#### In-Band and Out-of-Band Management

| Model | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Out-of-band (OOB)** | Dedicated management Ethernet port or serial console on a separate network | Reachable when the production network fails, and isolated from data-plane faults | Extra cabling and switches, and often not present on small industrial switches |
| **In-band** | Management traffic carried over a switch virtual interface (SVI/VLAN interface) on a production or dedicated management VLAN | No extra infrastructure | Management is lost if the data path is down, and exposure to data-plane traffic |

Industrial practice is typically **in-band over a dedicated management VLAN**, with a console cable or a serial-over-IP terminal server as the fallback. Many compact industrial switches have no separate management port.

```mermaid
flowchart LR
    A["Engineer workstation"] -->|SSH, HTTPS| FW["Jump host / firewall"]
    B["NMS / SCADA monitoring"] -->|SNMP, syslog| FW
    C["Automation controller"] -->|NETCONF over SSH| FW
    FW --> MV["Management VLAN 99"]
    MV --> S1["Access switch 1"]
    MV --> S2["Access switch 2"]
    MV --> S3["Distribution switch"]
    T["Terminal server"] -->|Serial console| S1
    MV --> AAA["RADIUS / TACACS+, NTP, syslog server"]
```

#### Management Access Control

Apply layers of control:

1. **Network placement**: dedicated management VLAN and IP subnet, routed only to authorized management stations.
2. **Access lists**: restrict which source IP addresses may reach SSH, HTTPS, SNMP, and NETCONF.
3. **Authentication, Authorization, Accounting (AAA)**: centralized login via RADIUS or TACACS+ with a local fallback account.
4. **Disable unused services**: turn off Telnet, HTTP, SNMPv1/v2c, and any legacy protocols that are not needed.
5. **Logging and alerting**: send all authentication events and configuration changes to a central syslog or SIEM.

### Command-Line Interface (CLI)

#### Access Methods

| Method | Transport | Security | Typical use |
| --- | --- | --- | --- |
| **Console** | Serial (RS-232, USB-serial) at commonly 9600 baud, 8N1, though defaults vary | Physical access only | Initial setup, recovery, password reset |
| **Telnet** | TCP 23 | Cleartext, so credentials and commands are exposed | Avoid. Disable wherever possible. |
| **SSH** | TCP 22 | Encrypted, with host-key and user authentication | Standard remote CLI access |

SSH version 2 should be the only version enabled. SSHv1 has known cryptographic weaknesses.

#### CLI Modes (Cisco IOS Model)

```plaintext
Switch>                      User EXEC (limited, read-only commands)
Switch#                      Privileged EXEC (full show/debug, copy, reload)
Switch(config)#              Global configuration
Switch(config-if)#           Interface configuration
Switch(config-line)#         Line (console/vty) configuration
```

Other vendors use similar hierarchies (for example Junos operational and configuration modes with a candidate configuration and `commit`). Concepts such as running configuration, startup configuration, and saving state are common, but the commands differ.

#### Running Versus Startup Configuration

- **Running configuration** lives in RAM and takes effect immediately when edited.
- **Startup configuration** lives in non-volatile storage and is loaded at boot.

A change that is not saved to startup configuration is lost on reload. A change saved incorrectly will survive a reload, including a bad one. On Cisco IOS the commands are:



```
copy running-config startup-config
write memory
```

Some platforms (for example Junos, and IOS-XR) use a **candidate configuration with explicit commit** instead, which allows review and rollback before the change goes live.

#### Baseline Hardening Configuration



```
! Identity and time
hostname PLANT-SW-A12
ip domain-name plant.example.net
clock timezone UTC 0
ntp server 10.0.99.10

! Disable insecure services
no ip http server
no ip source-route
no service pad
service password-encryption

! Local fallback account (use a strong secret from a vault)
username admin privilege 15 algorithm-type scrypt secret <STRONG-SECRET>

! Centralized AAA with local fallback
aaa new-model
tacacs server TAC1
 address ipv4 10.0.99.20
 key <SHARED-KEY>
aaa authentication login default group tacacs+ local
aaa authorization exec default group tacacs+ local
aaa accounting commands 15 default start-stop group tacacs+

! SSH v2 only
crypto key generate rsa modulus 3072
ip ssh version 2
ip ssh time-out 60
ip ssh authentication-retries 3

! Management VLAN interface
interface Vlan99
 description MGMT
 ip address 10.0.99.12 255.255.255.0
 no shutdown
ip default-gateway 10.0.99.1

! Restrict VTY access to management subnets
ip access-list standard MGMT-ONLY
 permit 10.0.99.0 0.0.0.255
 deny any log
line vty 0 15
 access-class MGMT-ONLY in
 transport input ssh
 exec-timeout 10 0
 login authentication default
line con 0
 exec-timeout 10 0
 logging synchronous

! Login banner
banner login ^
Authorized use only. Activity is logged and monitored.
^

! Syslog
logging host 10.0.99.30
logging trap informational
service timestamps log datetime msec
```

Exact command forms, supported hash algorithms (`scrypt`, `sha256`), minimum key sizes, and defaults depend on platform and release.

#### Console Considerations

- Console access bypasses network ACLs, so physical security of the cabinet matters.
- Password recovery procedures typically require console access and reload. Some platforms allow disabling password recovery, which prevents recovery without a factory reset (which also erases the configuration).
- Terminal servers provide remote console access, and they must be secured as management devices in their own right.

#### Strengths and Limitations of CLI

| Strengths | Limitations |
| --- | --- |
| Complete feature coverage and precise control | Human-oriented text output is difficult to parse reliably |
| Works over serial with no IP configuration | Syntax differs by vendor and release |
| Scriptable with tools such as Expect, Netmiko, or Ansible | No built-in transactionality on many platforms |
| Required for recovery and bootstrap | Errors in manual entry are common during large changes |

### Web Management (HTTP/HTTPS)

#### Overview

Most managed industrial switches embed a web server that provides a graphical interface for configuration, port status, diagnostics, firmware upgrades, and topology views. The interface is often the preferred tool of controls engineers and technicians.

| Protocol | Port | Notes |
| --- | --- | --- |
| HTTP | TCP 80 | Cleartext, so credentials and session cookies are exposed. Disable. |
| HTTPS | TCP 443 | TLS-protected. Requires a certificate. |

#### TLS Configuration Practices

- Use **TLS 1.2 or 1.3** only, and disable SSLv3, TLS 1.0, and TLS 1.1 where the device allows it.
- Replace the factory **self-signed certificate** with one issued by an internal certificate authority so that browsers can verify the device, and so that certificate pinning or trust-store validation works.
- Plan **certificate lifecycle**: expiry dates, renewal process, and key length. Long-lived industrial devices are often left with expired certificates, which trains users to click through warnings.
- Enforce session timeouts, lockout after failed logins, and per-user accounts mapped to roles (read-only, operator, administrator).



```
ip http secure-server
ip http authentication aaa
ip http secure-ciphersuite <approved-suites>
ip http timeout-policy idle 600 life 3600 requests 100
no ip http server
```

On Cisco IOS-XE, `ip http secure-server` enables HTTPS, and the cipher and TLS version controls depend on the release. Other vendors configure these through the web GUI or a dedicated CLI section.

#### Web Interface Risks

| Risk | Description | Mitigation |
| --- | --- | --- |
| Default credentials | Many devices ship with well-known default administrator passwords | Change at commissioning. Enforce on first login where supported. |
| Outdated embedded web server | Vulnerabilities in the HTTP daemon or web application | Patch firmware per vendor advisories, and restrict by ACL |
| Cross-site request forgery / session hijacking | Browser-based attacks against an authenticated session | Use HTTPS, short session timeouts, and dedicated management workstations |
| Browser-based management from general-purpose PCs | Malware on the PC can reuse the session | Use a hardened jump host |
| Configuration drift | GUI changes are not recorded in a script or version control | Export configuration regularly and diff it against the approved baseline |

#### Strengths and Limitations of Web Management

| Strengths | Limitations |
| --- | --- |
| Low learning curve, with visual status and topology | Hard to automate and hard to audit at scale |
| Useful for commissioning and quick diagnostics | Feature coverage may be narrower than the CLI |
| Often includes wizards for VLANs, ring protocols, and QoS | Embedded web servers have a history of vulnerabilities |
| Available to non-networking staff | Often disabled by security policy on exposed networks |

### Simple Network Management Protocol (SNMP)

#### Architecture

SNMP uses a **manager/agent** model. The agent runs on the switch and exposes management data organized in a **Management Information Base (MIB)**. A **Network Management Station (NMS)** polls the agent or receives unsolicited notifications.

| Component | Role |
| --- | --- |
| **Manager (NMS)** | Sends requests (GET, GETNEXT, GETBULK, SET) and receives responses and notifications |
| **Agent** | Runs on the switch and answers requests. Sends traps or informs. |
| **MIB** | Hierarchical, tree-structured definition of manageable objects |
| **OID (Object Identifier)** | Dotted-number path identifying one object in the tree, for example `1.3.6.1.2.1.1.5.0` is `sysName.0` |
| **SMI** | Structure of Management Information, the language used to define MIB objects |

SNMP uses UDP port **161** for requests to the agent and UDP port **162** for traps and informs received by the manager.

#### Protocol Operations

| Operation | Direction | Purpose |
| --- | --- | --- |
| `GetRequest` | Manager → agent | Read specific OIDs |
| `GetNextRequest` | Manager → agent | Walk the MIB tree one object at a time |
| `GetBulkRequest` | Manager → agent | Efficient retrieval of many objects (v2c and v3) |
| `SetRequest` | Manager → agent | Modify a writable object |
| `Response` | Agent → manager | Reply to any request |
| `Trap` | Agent → manager | Unacknowledged notification of an event |
| `InformRequest` | Agent → manager | Acknowledged notification (v2c and v3), retried if no reply |

#### Versions

| Version | Authentication | Encryption | Notes |
| --- | --- | --- | --- |
| **SNMPv1** | Community string (cleartext) | None | Legacy. 32-bit counters only. |
| **SNMPv2c** | Community string (cleartext) | None | Adds GETBULK, informs, and 64-bit counters. Widely deployed in industrial networks but weak security. |
| **SNMPv3** | User-based Security Model (USM): per-user keys | Optional (authPriv) | Adds authentication, integrity, and privacy. View-based Access Control Model (VACM) restricts objects per user. |

SNMPv3 security levels:

| Level | Authentication | Privacy (encryption) |
| --- | --- | --- |
| `noAuthNoPriv` | Username only | No |
| `authNoPriv` | Yes (for example HMAC-SHA) | No |
| `authPriv` | Yes | Yes (for example AES-128) |

Use **`authPriv`** with SHA-2 family authentication and AES privacy where the device supports them. Older devices may only support MD5, SHA-1, DES, or AES-128. Treat MD5 and DES as weak, and use them only when no alternative exists, with compensating network controls.

**Community string risk.** SNMPv1 and v2c community strings are sent in cleartext. The widespread defaults `public` (read-only) and `private` (read-write) are routinely tried by scanners. A write-enabled community on a switch allows reconfiguration of the device, including shutting down ports, on platforms that support `SET` for those objects.

#### The MIB Tree



```
iso(1).org(3).dod(6).internet(1)
 ├── mgmt(2).mib-2(1)
 │     ├── system(1)          sysDescr, sysUpTime, sysName, sysLocation
 │     ├── interfaces(2)      ifTable (legacy 32-bit counters)
 │     ├── ip(4), icmp(5), tcp(6), udp(7)
 │     ├── snmp(11)
 │     ├── dot1dBridge(17)    BRIDGE-MIB, Q-BRIDGE-MIB
 │     └── ifMIB(31)          ifXTable (64-bit counters, ifHighSpeed)
 └── private(4).enterprises(1)
       └── vendor-specific subtrees (for example 9 = Cisco)
```

#### Key MIBs for Layer 2 Switches

| MIB | Description | Representative objects |
| --- | --- | --- |
| **SNMPv2-MIB** | System information | `sysDescr`, `sysObjectID`, `sysUpTime`, `sysName` |
| **IF-MIB** | Interface status and counters | `ifOperStatus`, `ifInOctets`, `ifHCInOctets`, `ifInErrors`, `ifOutDiscards` |
| **BRIDGE-MIB (RFC 4188)** | Spanning Tree and MAC forwarding | `dot1dBaseBridgeAddress`, `dot1dTpFdbTable` |
| **Q-BRIDGE-MIB (RFC 4363)** | VLAN information | `dot1qVlanStaticTable`, `dot1qPvid`, `dot1qTpFdbTable` |
| **LLDP-MIB (IEEE 802.1AB)** | Neighbor discovery | `lldpRemTable`, `lldpLocPortTable` |
| **ENTITY-MIB / ENTITY-SENSOR-MIB** | Inventory and sensors | Serial numbers, temperature, power supplies |
| **POWER-ETHERNET-MIB** | PoE status | Per-port power draw |
| **PN-TOPOLOGY-MIB / LLDP-EXT-PNO-MIB** | PROFINET topology and port information | Device and neighbor information for PROFINET, where implemented |
| **Vendor enterprise MIBs** | CPU, memory, ring protocol state, vendor features | Platform-specific |

#### Counters and Rate Calculation

Interface counters are cumulative and wrap at their maximum value:

- 32-bit counters (for example `ifInOctets`) wrap at $2^{32}$ (about 4.29 billion).
- 64-bit counters (for example `ifHCInOctets`) wrap at $2^{64}$.

At 1 Gbps (125 MB/s), a 32-bit octet counter wraps in:

$$t = \frac{2^{32}\ \text{bytes}}{1.25 \times 10^{8}\ \text{bytes/s}} \approx 34.4\ \text{seconds}$$

An NMS that polls a 1 Gbps link every 5 minutes using 32-bit counters would miss multiple wraps. Use the 64-bit `ifHC*` counters on any link at or above 100 Mbps.

Utilization over a polling interval $\Delta t$ is computed from two samples, handling wrap-around:

$$\text{utilization} = \frac{(C_2 - C_1) \times 8}{\Delta t \times \text{ifHighSpeed} \times 10^{6}} \times 100\%$$

where $C_1$ and $C_2$ are successive counter readings in octets, $\Delta t$ is in seconds, and `ifHighSpeed` is in Mbps. If $C_2 < C_1$, add the counter modulus ($2^{32}$ or $2^{64}$) to $C_2 - C_1$.

**Example**

A 100 Mbps port reports `ifHCInOctets` of 1,000,000,000 and, 60 seconds later, 1,375,000,000:

$$\frac{(1{,}375{,}000{,}000 - 1{,}000{,}000{,}000) \times 8}{60 \times 100 \times 10^{6}} \times 100\% = \frac{3 \times 10^{9}}{6 \times 10^{9}} \times 100\% = 50\%$$

#### Net-SNMP Command Examples

```bash
# SNMPv2c (legacy, avoid where possible)
snmpget  -v2c -c public 10.0.99.12 1.3.6.1.2.1.1.5.0
snmpwalk -v2c -c public 10.0.99.12 ifOperStatus

# SNMPv3 authPriv
snmpget -v3 -l authPriv -u monitor \
        -a SHA -A '<AUTH-PASS>' \
        -x AES -X '<PRIV-PASS>' \
        10.0.99.12 sysName.0

# Bulk retrieval of 64-bit interface counters
snmpbulkwalk -v3 -l authPriv -u monitor -a SHA -A '<AUTH-PASS>' \
             -x AES -X '<PRIV-PASS>' 10.0.99.12 ifHCInOctets
```

**Output**



```
SNMPv2-MIB::sysName.0 = STRING: PLANT-SW-A12
IF-MIB::ifOperStatus.1 = INTEGER: up(1)
IF-MIB::ifOperStatus.2 = INTEGER: up(1)
IF-MIB::ifOperStatus.3 = INTEGER: down(2)
```

#### Switch-Side SNMPv3 Configuration (Cisco-Style)



```
! Restrict readable objects with a view
snmp-server view MONITOR-VIEW iso included

! Group requiring authentication and privacy, read-only
snmp-server group MONITOR-GRP v3 priv read MONITOR-VIEW access SNMP-MGR

! User with SHA authentication and AES-128 privacy
snmp-server user monitor MONITOR-GRP v3 auth sha <AUTH-PASS> priv aes 128 <PRIV-PASS>

! Allow only the NMS to query
ip access-list standard SNMP-MGR
 permit host 10.0.99.40
 deny any log

! Traps/informs to the NMS using SNMPv3
snmp-server host 10.0.99.40 informs version 3 priv monitor
snmp-server enable traps snmp linkdown linkup coldstart warmstart
snmp-server enable traps config
snmp-server enable traps mac-notification
snmp-server enable traps stpx
```

Keywords, available trap categories, and password storage behavior vary by platform.

#### Traps and Informs

Common events to alert on:

| Event | Trap / notification | Operational meaning |
| --- | --- | --- |
| Link state changes | `linkDown` / `linkUp` | Cable fault, device power cycle, or port shutdown |
| Reboot | `coldStart` / `warmStart` | Unplanned restart of the switch |
| Authentication failure | `authenticationFailure` | Wrong community or credentials, possible scanning |
| Topology change | STP `topologyChange`, ring state changes | Ring break or recovery |
| Configuration change | `ciscoConfigManEvent` or vendor equivalent | Audit trail for configuration changes |
| Power or fan fault | Vendor and ENTITY-MIB notifications | Environmental and hardware failures |
| Port security violation | Vendor MIB | Unexpected MAC on a secured port |

Traps are unacknowledged UDP, so they can be lost silently. Use **informs** where the NMS supports them, and combine trap-driven alerting with periodic polling so that missed notifications do not hide a fault.

#### SNMP Polling Design

- Poll intervals of 30 to 300 seconds are typical for interface counters. Shorter intervals increase CPU load on the switch.
- Use `GETBULK` and request only the objects needed.
- Distribute polling load, and avoid many managers walking large tables (such as the MAC forwarding table) at the same time.
- Monitor the `snmp` MIB counters and the device CPU for signs of excessive polling.
- Treat `SET` as high-risk. Use read-only access for monitoring accounts.

#### Strengths and Limitations of SNMP

| Strengths | Limitations |
| --- | --- |
| Universally supported by NMS and SCADA monitoring tools | Primarily designed for monitoring. Configuration via SET is inconsistent across vendors. |
| Lightweight, with standard MIBs for interoperability | v1/v2c offer no real security |
| Good for time-series polling and event notification | No transactions, so a multi-object SET can leave the device partially configured |
| Supported on nearly all industrial switches | MIB tables are awkward to walk at scale. Vendor MIBs vary widely. |

### NETCONF and YANG

#### Why a Model-Driven Approach

CLI output is text meant for humans, and SNMP is awkward for configuration. **NETCONF (Network Configuration Protocol, RFC 6241)** was designed for programmatic configuration with transactions. Data structures are described by **YANG (RFC 7950)** data models, so the manager knows the exact structure, types, and constraints before sending anything.

| Aspect | Detail |
| --- | --- |
| Transport | SSH (subsystem `netconf`), default TCP 830 (RFC 6242). NETCONF over TLS is also defined (RFC 7589). |
| Encoding | XML |
| Operations | RPC-based, with `<rpc>` and `<rpc-reply>` messages |
| Data stores | `running`, `candidate` (optional), `startup` (optional) |
| Models | YANG modules, either IETF standard, OpenConfig, or vendor-native |

#### Session Structure

```mermaid
sequenceDiagram
    participant M as Manager
    participant S as Switch
    M->>S: SSH connect, netconf subsystem (TCP 830)
    S-->>M: hello with capabilities
    M->>S: hello with capabilities
    M->>S: get-config running
    S-->>M: rpc-reply with configuration
    M->>S: lock candidate
    M->>S: edit-config candidate
    M->>S: validate candidate
    M->>S: commit
    S-->>M: ok
    M->>S: unlock candidate
    M->>S: close-session
```

The `hello` exchange declares **capabilities**, such as `:candidate`, `:validate`, `:confirmed-commit`, `:rollback-on-error`, `:startup`, and the list of supported YANG modules. A manager must check capabilities before relying on a feature.

#### Core Operations

| Operation | Purpose |
| --- | --- |
| `<get>` | Retrieve running configuration and operational state |
| `<get-config>` | Retrieve configuration from a named datastore only |
| `<edit-config>` | Modify a datastore, with an operation attribute (`merge`, `replace`, `create`, `delete`, `remove`) |
| `<copy-config>` | Copy one datastore to another |
| `<delete-config>` | Delete a datastore (not `running`) |
| `<lock>` / `<unlock>` | Prevent concurrent changes |
| `<commit>` | Apply the candidate datastore to running |
| `<discard-changes>` | Revert the candidate to match running |
| `<validate>` | Check a datastore for syntax and semantic errors |
| `<close-session>` / `<kill-session>` | End a session gracefully, or forcibly end another |

Features such as `:candidate`, `:validate`, and `:confirmed-commit` are optional, and many industrial switches support only the `running` datastore.

#### Key NETCONF Benefits

- **Atomic changes**: with `:rollback-on-error`, or the candidate datastore plus `commit`, a multi-part change either applies fully or not at all.
- **Confirmed commit**: a change is applied with a timeout and reverts automatically if the manager does not confirm. This protects against lockouts from a mistaken management-interface change.
- **Separation of configuration and operational state**: the model distinguishes `config true` data from state data.
- **Machine-readable errors**: structured `<rpc-error>` elements with type, tag, severity, and path.
- **Locking and concurrency control**, which reduces conflicting edits.

#### YANG Basics

YANG describes data as a tree of nodes.

| Construct | Meaning |
| --- | --- |
| `module` | A named, versioned collection of definitions |
| `container` | A grouping node with no value |
| `list` | A sequence of entries identified by one or more `key` leaves |
| `leaf` / `leaf-list` | A single value, or an array of values |
| `typedef` | A reusable type with constraints |
| `rpc` / `action` | An operation definition |
| `notification` | An event definition |
| `config false` | Marks operational (read-only) state |

A simplified example of a YANG fragment for a switch interface description:



```
module example-switch-port {
  yang-version 1.1;
  namespace "urn:example:switch-port";
  prefix esp;

  container ports {
    list port {
      key "name";
      leaf name { type string; }
      leaf description { type string { length "0..64"; } }
      leaf enabled { type boolean; default true; }
      leaf pvid { type uint16 { range "1..4094"; } }
      leaf oper-status { type enumeration { enum up; enum down; } config false; }
    }
  }
}
```

#### Model Families

| Model family | Source | Use |
| --- | --- | --- |
| **IETF models** | IETF (for example `ietf-interfaces` RFC 8343, `ietf-ip`) | Vendor-neutral baseline for interfaces and system data |
| **IEEE models** | IEEE 802.1 (for example `ieee802-dot1q-bridge`, `ieee802-dot1q-sched` for TSN) | Bridge, VLAN, and TSN scheduling configuration |
| **OpenConfig** | OpenConfig working group | Vendor-neutral operational models, strong in data-center and service-provider settings |
| **Native vendor models** | Equipment vendors | Complete feature coverage, but not portable |

Support for IEEE 802.1Q YANG models, which are the basis for TSN configuration through the IEEE 802.1Qcc user/network configuration model, is expanding in industrial switches. Model coverage varies, so check the capabilities each device advertises.

#### NETCONF Example Using Python and ncclient

```python
from ncclient import manager

HOST = "10.0.99.12"

config_xml = """
<config xmlns="urn:ietf:params:xml:ns:netconf:base:1.0">
  <interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces">
    <interface>
      <name>GigabitEthernet1/0/5</name>
      <description>PLC-CELL1</description>
      <enabled>true</enabled>
    </interface>
  </interfaces>
</config>
"""

with manager.connect(
    host=HOST, port=830,
    username="netconf-user", password="<SECRET>",
    hostkey_verify=True,
    allow_agent=False, look_for_keys=False,
    timeout=30,
) as m:
    caps = m.server_capabilities
    has_candidate = any(":candidate" in c for c in caps)

    if has_candidate:
        with m.locked("candidate"):
            m.edit_config(target="candidate", config=config_xml,
                          default_operation="merge")
            m.validate(source="candidate")
            m.commit()
    else:
        with m.locked("running"):
            m.edit_config(target="running", config=config_xml,
                          default_operation="merge")

    reply = m.get_config(source="running",
                         filter=("subtree",
                                 "<interfaces xmlns='urn:ietf:params:xml:ns:yang:ietf-interfaces'/>"))
    print(reply.xml)
```

**Output**



```
<rpc-reply message-id="102" xmlns="urn:ietf:params:xml:ns:netconf:base:1.0">
  <data>
    <interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces">
      <interface>
        <name>GigabitEthernet1/0/5</name>
        <description>PLC-CELL1</description>
        <enabled>true</enabled>
      </interface>
    </interfaces>
  </data>
</rpc-reply>
```

The output is illustrative. Namespaces, node names, and replies depend on the device's supported YANG modules.

#### Switch-Side Enablement (Cisco IOS-XE Style)



```
aaa new-model
aaa authentication login default local
aaa authorization exec default local
username netconf-user privilege 15 secret <STRONG-SECRET>

netconf-yang
netconf-yang ssh port 830
```

Enabling NETCONF is platform-specific. Some vendors use `set system services netconf ssh` (Junos) or a configuration page in the web GUI. On devices with NETCONF, restrict reachability to the automation host by ACL.

#### RESTCONF and gNMI

| Protocol | Standard | Transport and encoding | Notes |
| --- | --- | --- | --- |
| **RESTCONF** | RFC 8040 | HTTPS, JSON or XML | Applies YANG models through REST operations (`GET`, `PUT`, `POST`, `PATCH`, `DELETE`). Simpler for web developers, but with fewer transaction features than NETCONF. |
| **gNMI** | OpenConfig specification | gRPC over HTTP/2 with TLS, Protocol Buffers/JSON | Optimized for streaming telemetry (subscribe) and fast retrieval. Common in data-center gear and appearing in some industrial platforms. |

Example RESTCONF request:

```bash
curl -s -k -u netconf-user:'<SECRET>' \
  -H "Accept: application/yang-data+json" \
  "https://10.0.99.12/restconf/data/ietf-interfaces:interfaces/interface=GigabitEthernet1%2F0%2F5"
```

Use `-k` (skip certificate validation) only in a lab. In production, validate the device certificate against the internal CA.

#### Strengths and Limitations of NETCONF

| Strengths | Limitations |
| --- | --- |
| Transactional configuration, validation, and rollback | Support is far from universal on low-end industrial switches |
| Structured, model-driven data with schema validation | XML is verbose, and YANG models have a learning curve |
| Well suited to automation and infrastructure-as-code | Vendor-native models are not portable between vendors |
| Secure transport (SSH or TLS) by design | Optional capabilities differ from device to device |

### Comparing the Interfaces

| Attribute | CLI (SSH) | Web (HTTPS) | SNMP | NETCONF / RESTCONF |
| --- | --- | --- | --- | --- |
| Primary purpose | Interactive config and troubleshooting | GUI config and status | Monitoring, notifications | Automated configuration and state |
| Typical user | Network engineer | Controls technician, engineer | NMS, SCADA monitoring | Automation platform |
| Data format | Text | HTML | BER-encoded OIDs | XML (NETCONF), JSON/XML (RESTCONF) |
| Transaction support | Platform-dependent | Platform-dependent | None | Yes (candidate, commit, rollback) |
| Automation friendliness | Moderate (screen scraping or parsing) | Low | Moderate (monitoring), poor (config) | High |
| Security (recommended mode) | SSHv2 | HTTPS with TLS 1.2+ | SNMPv3 authPriv | SSH or TLS with certificate validation |
| Typical port | TCP 22 | TCP 443 | UDP 161/162 | TCP 830 (NETCONF), TCP 443 (RESTCONF) |
| Works with no IP configuration | Console only | No | No | No |

### Supporting Management Services

#### Time Synchronization (NTP / PTP)

Accurate time makes logs and alarms correlate across devices. NTP (UDP 123) is sufficient for general management. Authenticated NTP (symmetric keys or NTS) prevents spoofed time. PTP (IEEE 1588 or 802.1AS) serves deterministic applications such as TSN and is not a replacement for log timestamping, though devices may use the same clock.



```
ntp authentication-key 1 hmac-sha2-256 <KEY>
ntp authenticate
ntp trusted-key 1
ntp server 10.0.99.10 key 1
```

#### Syslog

Syslog (UDP/TCP 514, or TLS-protected on 6514) transports event messages with severity levels 0 (Emergency) to 7 (Debug).

| Severity | Name | Example |
| --- | --- | --- |
| 0 | Emergency | System unusable |
| 1 | Alert | Immediate action required |
| 2 | Critical | Hardware failure |
| 3 | Error | Interface error |
| 4 | Warning | Port security violation |
| 5 | Notice | Interface up or down |
| 6 | Informational | Configuration saved |
| 7 | Debug | Debug output |

Forward at least severity 6 and below to a central collector. Local buffers are lost on reload, so central storage matters for post-incident review.

#### AAA: RADIUS and TACACS+

| Feature | RADIUS | TACACS+ |
| --- | --- | --- |
| Transport | UDP (1812/1813), RADIUS over TLS also defined | TCP 49 |
| Encryption | Password attribute only (in classic RADIUS) | Whole packet body |
| Authorization | Combined with authentication | Separate, supporting per-command authorization |
| Typical use | Network access (802.1X), also device login | Device administration with command accounting |

Per-command authorization and accounting through TACACS+ gives an audit trail of what each administrator did. Always keep a **local fallback account** so that the AAA server being unreachable does not lock everyone out.

#### LLDP

LLDP (IEEE 802.1AB) advertises device identity and port information to directly attached neighbors. NMS tools use `LLDP-MIB` data to draw topology maps. Disable or limit LLDP on ports facing untrusted endpoints, because it exposes device model, software version, and management addresses. In PROFINET networks LLDP is required for topology detection, so apply it selectively.

#### Configuration Backup and Archive

- Store configurations in a version-controlled repository, with change tickets linked to commits.
- Back up on a schedule and after every approved change, and compare against the approved baseline to detect drift.
- Protect backups, since configurations may contain hashed or reversible secrets, SNMP credentials, and network topology.
- Test restoration procedures, including replacing a failed switch with a spare.

### Industrial-Specific Management Paths

| Ecosystem | Management mechanism | Notes |
| --- | --- | --- |
| **PROFINET** | DCP (Discovery and Configuration Protocol, Layer 2, EtherType `0x8892`) assigns device names and IP addresses. SNMP and LLDP provide topology and diagnostics. | The engineering tool (for example TIA Portal) typically reads the topology. Device names assigned through DCP are used to address devices. DCP is a Layer 2 protocol with limited authentication, so restrict who can reach the device's network segment. |
| **EtherNet/IP** | CIP objects (for example the TCP/IP Interface Object and Ethernet Link Object) expose configuration and diagnostics over EtherNet/IP explicit messaging. Many switches also present a CIP interface to the PLC. | Switch status can appear as controller tags, which allows operators to see port state in the HMI. CIP Security provides optional authentication and encryption in supporting devices. |
| **Modbus/TCP** | Some switches expose status registers over Modbus/TCP. | Modbus has no authentication, so treat this as read-only and restricted. |
| **OPC UA** | Some devices expose diagnostics through an OPC UA server, using the standard's security modes (sign, sign and encrypt). | Useful for IT/OT integration with a single secure protocol. |
| **Vendor engineering tools** | Proprietary discovery, firmware update, and configuration-file download tools | Often use a Layer 2 or UDP broadcast mechanism. Verify the security of the discovery protocol and limit it to the management VLAN. |

Industrial switch families commonly expose a **PLC-style status interface** (PROFINET device, EtherNet/IP adapter, or Modbus) so that the control system can monitor the network alongside process data. This is a deliberate integration choice, and should be authenticated and scoped like any other management path.

### Security Hardening Checklist

| Area | Practice |
| --- | --- |
| Credentials | Change all default accounts and passwords at commissioning. Use unique per-device or vault-managed credentials. |
| Authentication | Central AAA with MFA on the jump host, plus a protected local fallback account |
| Protocols | Disable Telnet, HTTP, SNMPv1/v2c (or restrict to read-only with ACLs if unavoidable). Prefer SSHv2, HTTPS, SNMPv3 authPriv, NETCONF over SSH. |
| Network | Dedicated management VLAN, with ACLs permitting only known management hosts, and no routing from the internet or the general IT network |
| Unused services | Disable unused ports, protocols (for example CDP, LLDP on untrusted ports, DHCP server, BOOTP), and HTTP servers |
| Firmware | Track vendor security advisories, and apply signed firmware from the vendor through a controlled process |
| Logging | Forward syslog and SNMP traps to a central system. Log all login attempts and configuration changes. |
| Time | Authenticated NTP so that logs correlate |
| Physical | Lock cabinets, and disable or protect unused USB and console ports where the platform allows |
| Change control | Record every change, using automation or versioned configuration |
| Segmentation | Align with IEC 62443 zones and conduits, and place management systems in a defined management zone |
| Banner | Display an authorized-use banner before login |

### Automation Pattern: Configuration Backup and Drift Detection

The following script uses the `netmiko` library over SSH to back up running configurations and report differences from a stored baseline. It is a pattern sketch. Handle credentials through a secrets manager in production.

```python
import difflib
import pathlib
import datetime
from netmiko import ConnectHandler

DEVICES = ["10.0.99.12", "10.0.99.13"]
BASELINE_DIR = pathlib.Path("baseline")
BACKUP_DIR = pathlib.Path("backup")
BACKUP_DIR.mkdir(exist_ok=True)

def fetch_config(host: str, user: str, password: str) -> str:
    conn = ConnectHandler(
        device_type="cisco_ios",
        host=host, username=user, password=password,
        use_keys=False, allow_agent=False,
    )
    try:
        return conn.send_command("show running-config")
    finally:
        conn.disconnect()

def normalize(cfg: str) -> list[str]:
    ignore = ("Building configuration", "Current configuration",
              "! Last configuration change", "! NVRAM config last updated")
    return [l for l in cfg.splitlines() if not l.startswith(ignore)]

def main(user: str, password: str):
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    for host in DEVICES:
        current = fetch_config(host, user, password)
        (BACKUP_DIR / f"{host}-{stamp}.cfg").write_text(current)

        base_file = BASELINE_DIR / f"{host}.cfg"
        if not base_file.exists():
            print(f"{host}: no baseline, skipping diff")
            continue

        diff = list(difflib.unified_diff(
            normalize(base_file.read_text()), normalize(current),
            fromfile="baseline", tofile="current", lineterm=""))
        print(f"{host}: {'DRIFT DETECTED' if diff else 'matches baseline'}")
        if diff:
            print("\n".join(diff))

if __name__ == "__main__":
    import getpass
    main(input("User: "), getpass.getpass("Password: "))
```

**Output**



```
10.0.99.12: matches baseline
10.0.99.13: DRIFT DETECTED
--- baseline
+++ current
@@ -42,3 +42,4 @@
 interface GigabitEthernet1/0/7
- shutdown
+ no shutdown
```

### Verification and Monitoring



```
! Management reachability and services
show ip interface brief
show ip ssh
show ip http server status
show snmp
show snmp user
show snmp group
show netconf-yang status
show users
show logging
show ntp status
show aaa servers
```

**Output**



```
Switch# show ip ssh
SSH Enabled - version 2.0
Authentication methods:publickey,keyboard-interactive,password
Authentication timeout: 60 secs; Authentication retries: 3

Switch# show snmp user
User name: monitor
Engine ID: 800000090300001122334455
storage-type: nonvolatile        active
Authentication Protocol: SHA
Privacy Protocol: AES128
Group-name: MONITOR-GRP
```

Output formats vary by platform and release.

External verification from the management station:

```bash
# Confirm only the intended management ports are reachable
nmap -sT -p 22,23,80,443,830 10.0.99.12
nmap -sU -p 161 10.0.99.12
```

Scan only devices you are authorized to test, and schedule scans carefully on fragile industrial gear.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Cannot reach the switch by SSH | No IP on the management SVI, VLAN not on trunks, ACL blocking, or SSH not enabled | Use console. Check the SVI, VLAN trunking, `access-class`, and `show ip ssh`. |
| SSH connects but login fails | AAA server unreachable, wrong method list, or the account lacks privilege | Check `show aaa servers`, use the local fallback account, and review the TACACS+ policy |
| SSH client reports a key-exchange or cipher error | Old switch firmware with legacy algorithms, or a modern client rejecting weak algorithms | Update firmware, or enable the specific algorithm temporarily on the client. Do not downgrade security without risk review. |
| Browser warns about the certificate | Self-signed or expired certificate | Install a certificate from the internal CA |
| SNMP polls time out | Wrong community or v3 credentials, ACL blocking, wrong engine ID, UDP 161 filtered | Test with `snmpget`, verify credentials, view and ACL |
| SNMP v3 reports "authorizationError" or "unknown user" | User not mapped to a group, or view too restrictive | Check `snmp-server group` and `view` configuration |
| Traffic graphs show negative or huge spikes | 32-bit counter wrap | Use 64-bit `ifHC*` counters and handle wraps |
| High switch CPU during polling | Walking large tables (for example the MAC table) too frequently | Reduce poll rate and scope, and use GETBULK |
| Traps never arrive | UDP loss, wrong destination or trap community, ACL, or NMS not listening on UDP 162 | Verify with a packet capture, and switch to informs |
| NETCONF session refused | NETCONF not enabled, wrong port, firewall, or AAA privilege too low | Check `show netconf-yang status` and reachability to TCP 830 |
| `edit-config` rejected | Invalid XML for the YANG model, wrong namespace, or datastore locked by another session | Read `<rpc-error>`, validate against the model, and check locks |
| Lost management after a change | A change to the management VLAN, SVI, or ACL | Use confirmed commit or a scheduled reload (`reload in 10`) when changing management paths, and cancel it after success |
| Configuration lost after power cycle | Running configuration not saved | Save to startup configuration. Add the save step to change procedures. |
| Switch unreachable by DCP or vendor tool | Different VLAN, a Layer 2 filter, or discovery disabled | Use the management VLAN and tool settings that match the discovery protocol |

### Limitations

- Management protocols reveal and alter device state. Their security depends on correct configuration, patching, and network placement. Vendor defaults are often permissive.
- Feature availability (SSH algorithms, SNMPv3 ciphers, NETCONF capabilities, YANG model coverage, TLS versions) differs significantly across industrial switch families and firmware releases. [Unverified] for any specific model not checked against its documentation.
- SNMP `SET` support, and the scope of writable objects, is highly vendor-specific.
- NETCONF datastore support (`candidate`, `startup`, confirmed commit) is optional, so scripts must check capabilities rather than assume them.
- Polling intervals and CPU impact depend on hardware. [Inference] Conservative intervals are safer on low-end industrial switches, but the actual limit should be measured on the specific device.
- Management-plane controls do not protect the data plane, and the reverse is also true.
- Behavior may vary by vendor, platform, and software version.

### Lab Validation Plan

Test in an isolated lab with authorized equipment only.

1. Configure a management VLAN, SVI, and ACL, and confirm that SSH works from the authorized host but not from another address.
2. Attempt Telnet and HTTP connections and confirm they are refused after hardening.
3. Poll the switch with SNMPv3 `authPriv` and confirm that wrong credentials fail. Capture traffic and verify that payloads are encrypted.
4. Capture SNMPv2c traffic in the lab and observe the cleartext community string, to demonstrate the risk.
5. Walk `ifHCInOctets` under load and verify that utilization calculations handle counter wrap.
6. Trigger a link-down event and confirm the trap or inform reaches the NMS and the syslog server.
7. Use NETCONF to apply a change with `candidate` and `commit`, then deliberately send an invalid change and confirm the device rejects it without partial application.
8. Test confirmed commit by applying a change that cuts management access, and confirm automatic rollback.
9. Take a configuration backup, change the device, run drift detection, then restore from backup.
10. Disable the AAA server and confirm that the local fallback account works.

**Key Points**

- Management access is a privileged path to the network. Place it on a dedicated VLAN, restrict it by ACL, and authenticate it centrally with a local fallback.
- Prefer encrypted, authenticated protocols: SSHv2, HTTPS with TLS 1.2 or later, SNMPv3 `authPriv`, and NETCONF over SSH or TLS. Disable Telnet, HTTP, and SNMPv1/v2c wherever possible.
- CLI offers complete control and is the recovery path. Web is convenient but hard to audit at scale. SNMP is the standard for monitoring and notifications. NETCONF with YANG is the transactional, automation-ready option.
- Use 64-bit counters (`ifHC*`) for links at 100 Mbps and above to avoid counter-wrap errors.
- SNMP traps are unacknowledged. Combine informs with periodic polling for reliable alerting.
- NETCONF capabilities are optional. Check the `hello` message and design scripts accordingly.
- Protect against self-inflicted outages with confirmed commits, scheduled reloads, saved configurations, and tested backup and restore.
- Industrial integration paths (PROFINET DCP, CIP objects, Modbus status registers) are management interfaces and should be secured and scoped like any other.

**Conclusion**

CLI, web, SNMP, and NETCONF each serve a different part of the switch management lifecycle. CLI and web interfaces support commissioning and troubleshooting by people. SNMP feeds monitoring systems and alerting, and NETCONF with YANG enables repeatable, transactional automation. In industrial networks the priorities are availability and security: management traffic belongs on a controlled management VLAN, uses encrypted and centrally authenticated protocols, is logged and time-synchronized, and changes go through version-controlled processes with tested rollback. Matching each task to the interface designed for it, and hardening all of them consistently, gives operators visibility and control without creating a new attack path into the control system.

**Related Topics**

- Management VLANs and Control-Plane Protection
- AAA with RADIUS and TACACS+ for Network Devices
- Syslog, NTP, and Log Correlation for OT Networks
- SNMPv3 Security Model and MIB Design
- YANG Data Modeling and IEEE 802.1Q YANG Models
- RESTCONF and gNMI Streaming Telemetry
- Network Configuration Automation with Ansible, Netmiko, and NAPALM
- LLDP and Topology Discovery
- PROFINET DCP and Device Naming
- CIP Security and OPC UA Security for Device Management
- IEC 62443 Secure Device Management Requirements
- Firmware Lifecycle and Vulnerability Management for Industrial Switches