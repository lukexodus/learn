## Common ICS Vulnerabilities and Attack Vectors


### Overview

Industrial Control Systems accumulate vulnerabilities from a combination of legacy protocol design, long hardware lifecycles, IT/OT convergence, and the operational priority of availability over confidentiality. This document catalogs the recurring vulnerability classes and attack vectors documented across ICS incidents and vulnerability research, connecting each to the specific ICS components and protocols it affects.

### Vulnerability Classes by Layer

#### 1. Protocol-Level Vulnerabilities

**Key Points**

- **Lack of authentication**: Modbus TCP, DNP3 (in its base, non-secure form), and legacy S7comm accept commands from any device that can reach them on the network, with no cryptographic verification of sender identity.
- **Lack of encryption**: Traffic is transmitted in cleartext, allowing passive eavesdropping to reveal process values, tag names, and control logic structure.
- **No integrity checking**: Absence of message authentication codes (MACs) allows man-in-the-middle attackers to alter commands or responses in transit without detection.
- **Replay vulnerability**: Captured legitimate command sequences (e.g., a valid "open valve" command) can be re-sent later to force unintended device states, since many protocols lack sequence numbers, nonces, or timestamps resistant to replay.

#### 2. Engineering and Programming Software Vulnerabilities

- **Insecure project file storage**: PLC program files, HMI configuration files, and stored credentials are frequently stored in weakly protected or reversible formats on engineering workstations.
- **DLL hijacking and local privilege escalation**: Numerous CVEs across major vendor engineering suites (TIA Portal, RSLogix/Studio 5000, Unity Pro) have involved local privilege escalation via insecure DLL loading paths.
- **Memory corruption in parsing routines**: Buffer overflows in project file parsers or protocol stack implementations, often reachable via a maliciously crafted project file or network packet.

#### 3. Firmware and Embedded Device Vulnerabilities

- **Hardcoded or default credentials**: Embedded devices shipped with fixed default passwords that are rarely changed during commissioning.
- **Insecure firmware update mechanisms**: Firmware images lacking cryptographic signature verification allow an attacker with write access to flash malicious firmware.
- **Debug interfaces left enabled**: JTAG, UART console access, or vendor diagnostic protocols left accessible in production hardware.
- **Denial-of-service via malformed packets**: Embedded TCP/IP stacks (sometimes third-party stacks such as those affected by the "Ripple20" and "AMNESIA:33" vulnerability disclosures) can crash or hang when fed malformed input, since embedded stacks are frequently under-resourced for robust input validation. [Unverified] Applicability of any specific named stack vulnerability depends on which underlying TCP/IP stack a given device vendor licensed; verify against the vendor's specific advisory rather than assuming blanket exposure.

#### 4. Network Architecture Vulnerabilities

- **Flat network topology**: Absence of segmentation between IT and OT, or between different criticality zones within OT, allowing lateral movement from a compromised corporate host directly to control-network devices.
- **Unrestricted remote access**: VPN or remote-desktop access configured for vendor support or remote engineering without time-limiting, MFA, or session monitoring.
- **Dual-homed engineering workstations**: A single workstation bridging the corporate network and control network (e.g., for convenience of software updates), creating an unintentional routing path across the intended security boundary.

### Common Attack Vectors

#### Initial Access

| Vector | Description |
| --- | --- |
| Phishing / spear-phishing | Targeting IT staff or engineers with credentials/access to jump hosts or engineering workstations |
| Supply chain compromise | Malicious firmware, compromised vendor update servers, or tampered hardware/software delivered through legitimate channels |
| Remote access exploitation | Exploiting exposed RDP, VPN, or vendor remote-support tools with weak or reused credentials |
| Removable media | USB-based delivery to air-gapped or semi-isolated environments (historically used in the Stuxnet campaign) |
| IT/OT boundary pivoting | Compromising an IT asset first, then pivoting through a poorly segmented boundary into the OT network |

#### Execution and Impact on PLCs

- **Unauthorized logic upload**: Replacing or modifying ladder logic, structured text, or function block logic to alter process behavior while potentially masking the change from the HMI (as demonstrated conceptually by the Stuxnet campaign's manipulation of centrifuge PLCs).
- **Parameter/setpoint manipulation**: Adjusting operational thresholds (temperature, pressure, flow) beyond safe limits without triggering an alarm, if alarm logic is also altered or bypassed.
- **I/O forcing abuse**: Forcing digital/analog I/O points to fixed values to mask a dangerous physical state from the operator's HMI display, a technique associated with attacks such as the Ukraine power grid incidents.
- **Safety system tampering**: Directly targeting Safety Instrumented Systems to disable protective functions, as documented in the TRITON/TRISIS malware framework targeting Schneider Electric Triconex safety controllers.
- **Denial of view / denial of control**: Disrupting HMI-to-PLC communication so operators lose visibility or control ability, whether or not the underlying process is directly manipulated.

### Notable Historical Incidents (Illustrative Reference)

| Incident | Primary Vector | Impact |
| --- | --- | --- |
| Stuxnet (2010) | USB removable media, zero-day exploits, PLC logic manipulation | Physical damage to uranium enrichment centrifuges via manipulated Siemens S7-300 logic |
| Ukraine power grid (2015) | Spear-phishing, remote access tool abuse, HMI manipulation | Multi-region power outage; operators locked out of SCADA control |
| TRITON/TRISIS (2017) | Engineering workstation compromise, safety controller reprogramming | Attempted manipulation of Schneider Electric Triconex safety instrumented system |
| Colonial Pipeline (2021) | IT-side ransomware (VPN credential compromise) | Precautionary OT shutdown due to IT/OT interdependency, not direct OT compromise |

[Unverified] Technical root-cause details for these incidents are drawn from public post-incident analyses; specific exploit chains and exact vulnerability identifiers should be cross-referenced against the original vendor/CERT advisories and incident reports for precise technical citations.

### Attack Chain Diagram

```mermaid
flowchart TD
    A["Initial Access: Phishing / Remote Access / Supply Chain"] --> B["IT Network Foothold"]
    B --> C{"IT/OT Segmentation Present?"}
    C -- Weak/Flat --> D["Lateral Movement into OT Network"]
    C -- Strong --> E["Blocked at DMZ / Firewall"]
    D --> F["Engineering Workstation or HMI Compromise"]
    F --> G["Unauthorized PLC Program Upload / Parameter Change"]
    G --> H["Physical Process Impact"]
    F --> I["Safety System Tampering"]
    I --> H
```

### Vulnerability Discovery and Disclosure Channels

- **CISA ICS-CERT advisories**: Primary US government clearinghouse for ICS-specific vulnerability disclosures, including PLC-specific CVEs.
- **Vendor PSIRT bulletins**: Siemens ProductCERT, Rockwell Automation PSIRT, Schneider Electric CPCERT publish product-specific advisories.
- **CVSS for ICS (CVSS v3.1 with ICS-specific scoring guidance)**: Vulnerability severity scoring adapted to account for availability and safety impact weighting relevant to OT.

### Common Mitigation Mapping

**Key Points**

- Protocol-level authentication gaps → network segmentation, protocol-aware firewalls/IPS, CIP Security or equivalent secure protocol variants where supported.
- Engineering software vulnerabilities → workstation hardening, least-privilege accounts, endpoint protection tuned for ICS environments, patch management.
- Firmware vulnerabilities → signed firmware verification, disabling unused debug interfaces, firmware/patch management lifecycle.
- Network architecture weaknesses → Purdue-model segmentation, DMZ architecture, restricted and monitored remote access (aligned with IEC 62443 zone/conduit design).
- Safety system tampering → independent safety network segmentation, distinct safety application passwords, and physical/logical isolation of SIS logic per IEC 61511 practice.

### Related Topics

- Access Control and Authentication for PLCs
- Firmware and Patch Management
- IEC 62443 Overview
- Industrial Network Segmentation and the Purdue Model
- Safety Instrumented Systems and IEC 61511
- ICS Incident Response Planning
- Protocol-Aware Intrusion Detection Systems for OT