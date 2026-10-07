## SNMP Versions, MIBs, and Traps

### Overview

The Simple Network Management Protocol (SNMP) is an application-layer protocol for monitoring and managing network-attached devices — switches, routers, industrial gateways, and increasingly PLCs/RTUs with embedded management agents. In industrial networks, SNMP provides a standardized channel for polling device health (CPU, interface status, temperature) and receiving asynchronous fault notifications, complementing (but not replacing) protocol-specific process data exchanged via Modbus, DNP3, or EtherNet/IP.

### SNMP Architecture

```mermaid
flowchart LR
    M[SNMP Manager / NMS] -->|GET / GETNEXT / GETBULK / SET| A1[SNMP Agent - Switch]
    M -->|GET / GETNEXT / GETBULK / SET| A2[SNMP Agent - Industrial Gateway]
    A1 -->|TRAP / INFORM| M
    A2 -->|TRAP / INFORM| M
    A1 --- MIB1[(MIB Database)]
    A2 --- MIB2[(MIB Database)]
```

- **Manager (NMS)**: The Network Management Station that polls agents and receives notifications (e.g., LibreNMS, SolarWinds, PRTG, or vendor-specific ICS network management tools).
- **Agent**: Software running on the managed device that maintains a local Management Information Base (MIB) and responds to manager requests.
- **Managed Object**: A specific variable within the MIB (e.g., interface operational status) identified by an Object Identifier (OID).
- **NMS Polling vs. Trap Reception**: Polling is manager-initiated (pull model, periodic); traps are agent-initiated (push model, event-driven) — the two are complementary, not substitutes.

### SNMP Versions

**Key Points**

| Version | Year | Authentication | Encryption | Status in ICS |
| --- | --- | --- | --- | --- |
| SNMPv1 | 1988 | Community string (plaintext) | None | Legacy; widely deployed on older ICS devices, high risk |
| SNMPv2c | 1996 | Community string (plaintext) | None | Common default on industrial switches; adds GETBULK, improved error handling |
| SNMPv3 | 2002 (RFC 3411–3418) | User-based (USM): MD5/SHA authentication | DES/AES encryption (privacy) | Recommended; required by IEC 62443 and most hardening guides where supported |

#### SNMPv1

- Introduced the core GET, GETNEXT, SET, and TRAP operations.
- Authentication relies solely on a **community string** transmitted in cleartext — functionally equivalent to a shared password sent unencrypted on every request.
- Limited error-handling granularity and no 64-bit counter support, problematic for high-throughput interface counters that wrap quickly.

#### SNMPv2c

- The "c" denotes **community-based** security — retains SNMPv1's cleartext community-string model (the more complex SNMPv2 "party-based" security model was never widely adopted and v2c became the de facto standard).
- Adds **GETBULK**, which retrieves large tables (e.g., full interface tables) in fewer round trips than repeated GETNEXT calls — significant on bandwidth-constrained industrial links.
- Adds 64-bit counters (Counter64) to handle high-speed interface statistics without frequent wraparound.
- Remains the most commonly deployed version on legacy industrial switches and media converters, despite its lack of encryption or per-user authentication — a frequent finding in ICS security audits.

#### SNMPv3

- Replaces the community-string model with **User-based Security Model (USM)**, providing:
  - **Authentication**: Verifies message integrity and sender identity using HMAC-MD5 or HMAC-SHA (SHA is preferred; MD5 is considered weak).
  - **Privacy (Encryption)**: Encrypts message payloads using DES (deprecated) or AES (recommended, typically AES-128).
- Defines three **security levels**, configured per user:

| Security Level | Authentication | Encryption | Use Case |
| --- | --- | --- | --- |
| noAuthNoPriv | No | No | Equivalent risk profile to v1/v2c; avoid |
| authNoPriv | Yes | No | Integrity verified, payload still readable in transit |
| authPriv | Yes | Yes | Recommended minimum for production ICS monitoring |

- Adds **View-based Access Control Model (VACM)**, enabling granular per-user restriction of which MIB subtrees can be read/written — supports least-privilege monitoring accounts.
- [Inference] Many legacy PLCs and RTUs in brownfield ICS deployments only support SNMPv1/v2c due to embedded firmware constraints; in these cases, compensating controls (network segmentation, SNMP traffic restricted to a dedicated management VLAN, read-only community strings) are commonly necessary since protocol-level upgrade may not be feasible without hardware replacement.

### Management Information Base (MIB)

**Key Points**

- A MIB is a hierarchical, tree-structured database schema defining the managed objects a device exposes, written in **Structure of Management Information (SMI)**, a subset of ASN.1.
- Each managed object is addressed by a globally unique **Object Identifier (OID)** — a dotted sequence of integers representing a path from the root of the global OID tree.
- **Standard MIBs** (e.g., MIB-II, defined in RFC 1213) provide vendor-neutral objects common to all IP devices: `ifTable` (interface statistics), `sysUpTime`, `sysDescr`.
- **Enterprise/Proprietary MIBs** extend the tree under the `enterprises` branch (1.3.6.1.4.1), allowing vendors to expose device-specific objects — e.g., PLC CPU load, redundancy status, or I/O module health on an industrial switch.

#### OID Tree Structure (Simplified)

```mermaid
flowchart TD
    Root["iso (1)"] --> Org["org (3)"]
    Org --> Dod["dod (6)"]
    Dod --> Internet["internet (1)"]
    Internet --> Mgmt["mgmt (2)"]
    Internet --> Priv["private (4)"]
    Mgmt --> Mib2["mib-2 (1)"]
    Mib2 --> If["interfaces (2)"]
    Mib2 --> Sys["system (1)"]
    Priv --> Ent["enterprises (1)"]
    Ent --> Vendor["Vendor-Specific OID (e.g., 9 = Cisco)"]
```

- Full OID example: `1.3.6.1.2.1.1.3.0` resolves to `iso.org.dod.internet.mgmt.mib-2.system.sysUpTime.0` — the trailing `.0` denotes a scalar (single-instance) object instance.
- **MIB files** (text files in SMI notation) must be compiled/loaded into the NMS to translate numeric OIDs into human-readable names; without the vendor's MIB loaded, the NMS displays raw OID strings for proprietary objects.

**Example**

Querying interface operational status on an industrial switch:



```
snmpget -v2c -c public 192.168.10.5 1.3.6.1.2.1.2.2.1.8.1
```

This requests `ifOperStatus` for interface index `1` — a return value of `1` indicates `up`, `2` indicates `down`, per the `IF-MIB` enumeration defined in RFC 2863.

### SNMP Traps and Informs

**Key Points**

- A **Trap** is an unsolicited, unacknowledged UDP message sent from agent to manager when a defined event occurs (e.g., link-down, power-supply failure, authentication failure). Because traps use UDP and expect no acknowledgment, delivery is not guaranteed — a trap can be lost in transit without the agent being aware.
- An **Inform** (introduced in SNMPv2c, carried forward in v3) is functionally similar but requires manager acknowledgment; the agent retransmits if no acknowledgment is received within a timeout, providing more reliable delivery at the cost of additional manager-side processing and agent memory for pending retransmissions.
- Standard trap types defined in RFC 1215 include: `coldStart`, `warmStart`, `linkDown`, `linkUp`, `authenticationFailure`, `egpNeighborLoss`.
- Vendors extend this with enterprise-specific traps (e.g., a redundant power supply failure on an industrial switch, or a PLC rack fault).

```mermaid
sequenceDiagram
    participant Agent as SNMP Agent (Switch)
    participant Mgr as SNMP Manager (NMS)
    Note over Agent: Interface link fails
    Agent->>Mgr: TRAP: linkDown (ifIndex=3)
    Note over Mgr: No acknowledgment required/sent
    Note over Agent: Interface link fails (Inform variant)
    Agent->>Mgr: INFORM: linkDown (ifIndex=3)
    Mgr-->>Agent: Acknowledgment (Response PDU)
```

#### Trap Configuration Considerations for ICS

- **Trap destination and port**: Traditionally UDP port 162 (distinct from the agent's listening port 161 for GET/SET requests); must be explicitly permitted through any firewall separating the OT monitoring VLAN from the NMS.
- **Rate limiting / flood protection**: A cascading failure (e.g., a switch stack losing power) can generate a trap storm; NMS platforms typically implement trap throttling or correlation rules to prevent alert fatigue during a genuine incident.
- **SNMPv3 trap authentication**: Unlike GET/SET operations, v1/v2c traps carry no cryptographic protection at all beyond the (optional, often omitted) community string; SNMPv3 traps can be authenticated and encrypted using the same USM/VACM mechanisms as polling, which is a key reason for migrating trap-generating infrastructure to v3 where feasible.

### Security Hardening for SNMP in ICS Environments

**Key Points**

- Avoid default community strings (`public` for read, `private` for read-write) — these are among the most consistently found weaknesses in ICS network audits, since many industrial switches ship with them pre-configured and unchanged.
- Disable SNMP write access (`SET` operations) entirely unless explicitly required; read-only SNMP (`GET`/`GETBULK`/trap reception) satisfies most monitoring use cases without exposing a configuration-change vector.
- Restrict SNMP traffic to a dedicated management VLAN/subnet, with ACLs permitting only the NMS's IP address(es) to query agents on port 161 and receive traps on port 162.
- Where SNMPv3 is supported, enforce `authPriv` security level with SHA authentication and AES encryption as the minimum production standard.
- Where only SNMPv1/v2c is available on legacy devices, treat SNMP as an unauthenticated, unencrypted protocol in the threat model and apply network-layer compensating controls (segmentation, access control lists, passive monitoring for unexpected SNMP traffic) rather than relying on the community string as a security boundary.

### Worked Example: MIB Walk for Device Discovery

**Example**

An NMS performing initial asset discovery against an unfamiliar industrial Ethernet switch executes an `snmpwalk` against the MIB-II `system` and `interfaces` subtrees:



```
snmpwalk -v3 -u monitor_ro -l authPriv -a SHA -A '<auth-passphrase>' \
         -x AES -X '<priv-passphrase>' 192.168.10.5 1.3.6.1.2.1.1
```

This walks the `system` group, returning `sysDescr` (device model/firmware string), `sysObjectID` (vendor enterprise OID, useful for identifying the device type and loading the correct enterprise MIB), and `sysUpTime` (time since last reboot, useful for detecting unplanned resets). A subsequent walk of `1.3.6.1.2.1.2` enumerates all interfaces and their operational states, forming the basis of an automated asset inventory.

### Conclusion

SNMP remains the dominant standards-based protocol for device-level health monitoring in industrial networks, but its security posture varies dramatically by version: SNMPv1/v2c's cleartext community-string model is a persistent legacy weakness, while SNMPv3's USM/VACM framework brings SNMP in line with modern authentication and encryption expectations. MIBs provide the vendor-neutral and vendor-specific schema that makes polled data meaningful, while traps and informs provide the event-driven complement to periodic polling — together forming the backbone of most ICS network monitoring architectures.

**Next Steps / Related Topics**

- Syslog as a complementary event-logging mechanism alongside SNMP traps
- Passive OT network monitoring and anomaly detection platforms
- Network Time Protocol (NTP) synchronization for accurate trap/log timestamping
- Designing a dedicated OT management VLAN and associated firewall ACLs
- IEC 62443-3-3 requirements for secure remote access and monitoring protocols
- NetFlow/sFlow as a complementary traffic-visibility tool alongside SNMP polling