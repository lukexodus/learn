## Access Control and Authentication for PLCs


### Overview

Programmable Logic Controllers (PLCs) traditionally shipped with minimal or no authentication, relying on physical isolation ("air gaps") and obscurity of proprietary protocols for security. Modern Industrial Control System (ICS) environments increasingly connect PLCs to corporate networks, historian databases, and remote access services, which exposes weak or absent access control as a primary attack surface. This document covers authentication mechanisms, authorization models, engineering-station access control, network-layer restrictions, and the protocol-level weaknesses that persist in fielded PLC deployments.

### Threat Model for PLC Access

**Key Points**

- **Unauthorized program upload/download**: An attacker who can write logic to a PLC can alter physical process behavior (e.g., Stuxnet-style manipulation).
- **Unauthorized online changes**: Forcing I/O points, modifying timers/counters, or changing setpoints without changing the underlying program.
- **Firmware manipulation**: Replacing or downgrading firmware to introduce backdoors or disable safety logic.
- **Replay and command injection**: Since many legacy fieldbus/Ethernet protocols (Modbus TCP, early EtherNet/IP, S7comm) lack authentication, an attacker on the network segment can inject valid-looking commands.
- **Engineering workstation compromise**: PLC programming software (e.g., TIA Portal, RSLogix/Studio 5000, Unity Pro) often stores or caches credentials and project files locally, making the workstation a high-value pivot point.

### Authentication Mechanisms in Modern PLCs

#### 1. Password Protection (Legacy Model)

The oldest form of access control on PLCs is a single shared password protecting program upload/download, often configurable per project:

- Stored in the project file, sometimes weakly hashed or in cleartext depending on vendor and firmware version.
- Typically offers only 2-3 access tiers: view-only, read/write, and full (including password change).
- [Unverified] Some legacy PLC families (older Modbus-only or proprietary fieldbus devices from the 1990s-2000s) support no password protection at all and rely entirely on physical/network isolation.

#### 2. Role-Based Access Control (RBAC)

Contemporary platforms (Siemens TIA Portal with S7-1500, Rockwell Studio 5000 with FactoryTalk Security, Schneider EcoStruxure Control Expert) implement RBAC tied to the engineering software rather than the PLC firmware alone:

| Role | Typical Permissions |
| --- | --- |
| Viewer | Read-only monitoring, no program access |
| Operator | HMI-level setpoint changes within predefined bounds |
| Engineer | Program upload/download, online edits, I/O forcing |
| Administrator | User/role management, security policy configuration, firmware updates |

RBAC enforcement point matters: if enforcement occurs only in the engineering software (client-side) and the PLC itself accepts any properly formatted command over the network, an attacker bypassing the client entirely (e.g., crafting raw protocol packets) circumvents RBAC completely.

#### 3. Certificate-Based / PKI Authentication

Newer controller generations increasingly support X.509 certificate-based mutual authentication:

- Siemens S7-1500 (from firmware V2.9+) supports TLS-secured communication with certificate-based authentication for PG/PC and HMI communication.
- [Unverified] Exact TLS cipher suite support and minimum firmware version requirements vary by CPU model and order number; consult vendor security manuals for a specific hardware revision.
- Certificates are typically managed through the engineering software's built-in certificate manager or an external PKI/CA integrated via the project security settings.

#### 4. Integration with Centralized Identity Providers

For engineering-station-side access (not native PLC firmware authentication), vendors provide integration with centralized directory services:

- FactoryTalk Security (Rockwell) can bind to Microsoft Active Directory for centralized user/group management across engineering tools, HMIs, and historian access.
- This centralizes *who can open the engineering project and issue commands through it*, but does not necessarily mean the PLC's native protocol enforces this—segmentation of concerns is critical to understand.

### Authorization: Controlling *What* an Authenticated User Can Do

Beyond authentication (proving identity), authorization determines granular permissions:

- **Program protection levels**: Read-protect (encrypt) vs. write-protect (prevent modification) vs. copy-protect (bind to specific CPU serial number).
- **Know-how protection**: Encrypting specific function blocks so their logic is hidden even from users with legitimate program access—common for protecting proprietary control algorithms in OEM machine builds.
- **I/O forcing restrictions**: Separate permission tier from general online-edit rights, since forcing physical outputs directly can be safety-critical.
- **Safety program lock**: On safety-rated PLCs (e.g., Siemens F-CPUs, Rockwell GuardLogix), the safety application typically has an independent password/signature separate from the standard application, per IEC 61508/61511 practice.

### Network-Layer Access Control (Compensating Controls)

Because many PLC protocols were not designed with authentication in mind, network segmentation remains a primary compensating control:

**Key Points**

- **Industrial DMZ (Purdue Model)**: Segregating Level 3 (site operations) from Level 2/1/0 (control, safety, process) via a demilitarized zone, per the ISA-95/Purdue reference architecture.
- **Firewall rules restricting engineering protocols**: Blocking or tightly whitelisting ports such as TCP 102 (S7comm), TCP 44818/UDP 2222 (EtherNet/IP-CIP), and TCP 502 (Modbus TCP) to only known engineering workstation IPs.
- **VLAN segmentation**: Isolating PLC/controller VLANs from general IT VLANs, with routing only through inspected firewall paths.
- **Unidirectional gateways (data diodes)**: For historian/reporting data flowing out of the control network, preventing any inbound path.
- **Network Access Control (NAC) / port security**: Restricting which MAC addresses can connect to switch ports feeding PLC racks, mitigating rogue device insertion.

### Protocol-Level Weaknesses

#### Modbus TCP

- No native authentication, encryption, or session management—any device that can route packets to the PLC can issue read/write function codes if not filtered upstream.
- Function codes 05/06/15/16 (write coil/register) are the primary risk; restricting these at a firewall or protocol-aware IDS is a common compensating control.

#### S7comm / S7comm-plus

- Original S7comm (used by older S7-300/400) has no authentication.
- S7comm-plus (S7-1200/1500) introduced session-based communication and, in later firmware, integrity protection, but [Unverified] the exact cryptographic guarantees differ across firmware versions—some earlier S7comm-plus implementations were shown by researchers to be vulnerable to replay under specific conditions.

#### EtherNet/IP (CIP)

- CIP Security (an add-on specification) introduces TLS/DTLS-based authentication and integrity for EtherNet/IP, but adoption requires both PLC and switch/infrastructure support—many fielded devices predate this specification.

### Example: Configuring Access Control on a Siemens S7-1500 (TIA Portal)

```plaintext
1. Open the CPU's "Protection & Security" properties in TIA Portal.
2. Select "Connection mechanisms" → enable "Permit access only with PUT/GET communication from remote partner" 
   (disable to block anonymous S7 communication read/write requests from HMIs/SCADA not explicitly authorized).
3. Under "Protection level," choose one of:
   - No protection
   - Write protection (password required for changes)
   - Read/write protection (password required for both read and write)
   - Complete protection (only HMI-visible tags accessible without password)
4. Assign distinct passwords per role (Full access, HMI access) rather than a single shared credential.
5. If firmware supports TLS (V2.9+), enable "Only communicate via encrypted connection" and configure 
   certificate exchange in the Security settings.
```

**Example**: A Modbus TCP write-restriction firewall rule (pseudo-syntax for an industrial firewall/IPS):

```plaintext
DENY tcp any -> 192.168.10.0/24 port 502 
  IF modbus.function_code IN (5, 6, 15, 16) 
  AND src_ip NOT IN [engineering_workstation_whitelist]
ALLOW tcp any -> 192.168.10.0/24 port 502
  IF modbus.function_code IN (1, 2, 3, 4)   // read-only function codes
```

### Access Control Architecture Diagram

```mermaid
flowchart TD
    subgraph L3["Level 3 - Site Operations"]
        ENG["Engineering Workstation"]
        HIST["Historian"]
    end
    subgraph DMZ["Industrial DMZ"]
        JUMP["Jump Host / Bastion"]
        FW1["Firewall - Protocol Filtering"]
    end
    subgraph L1["Level 1/0 - Control Network"]
        PLC["PLC - RBAC + Password Protection"]
        HMI["HMI - Operator Role"]
    end

    ENG -->|"Authenticated via PKI/AD"| JUMP
    JUMP --> FW1
    FW1 -->|"Whitelisted engineering protocol only"| PLC
    HMI -->|"Restricted write function codes"| PLC
    HIST -->|"Read-only, unidirectional"| FW1
```

### Common Weaknesses Checklist

- **Key Points**
  - Default or unset passwords left from commissioning.
  - Single shared credential used across an entire plant's PLC fleet (no per-device or per-role separation).
  - Password protection enabled only on program *download*, not on online monitoring/forcing operations.
  - Engineering software configured to "remember" or auto-fill credentials, exposing them if the workstation is compromised.
  - No logging/audit trail of who issued program changes or forced I/O.
  - Firmware not updated to versions that support certificate-based authentication, leaving the device permanently limited to password-only or no-auth modes.

### Related Topics

- Industrial DMZ Design and the Purdue Reference Model
- CIP Security and EtherNet/IP Hardening
- Safety Instrumented System (SIS) Access Control (IEC 61511)
- PLC Firmware Integrity and Secure Boot
- ICS Network Intrusion Detection (Protocol-Aware IDS)
- Engineering Workstation Hardening and Credential Management
- Logging and Audit Trails for Industrial Control Changes