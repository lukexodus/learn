## Deception Technology and OT Honeypots


### Overview

**Deception technology** is a defensive discipline that places believable but fictitious assets, services, credentials, and data inside (or alongside) a production environment so that any interaction with them reveals adversary presence. Because legitimate users and processes have no reason to touch a decoy, interaction with it is a high-fidelity signal with a very low false-positive rate.

In Operational Technology (OT) environments, deception is attractive for three reasons:

1. **Passive-monitoring gaps**: Field devices produce little native telemetry, and signature-based detection struggles against novel or living-off-the-land activity. A decoy PLC that logs every packet gives detection where none existed.
2. **Safety constraints on active defense**: Automated blocking on a live control network can cause unsafe process states. Decoys let defenders observe and alert without touching real control traffic.
3. **Low baseline noise**: Industrial networks are highly deterministic. Any unsolicited connection to a fake controller stands out sharply against stable, repetitive process traffic.

**Key Points**

- A **honeypot** is a decoy system designed to be probed, attacked, or compromised so that the interaction can be observed. A **honeytoken** is a decoy data object (credential, file, database record, tag, or API key) whose use signals compromise. **Deception technology** is the broader family that includes honeypots, honeytokens, decoy networks, and orchestration platforms.
- Deception is a **detection and intelligence** control, not a preventive control. It complements segmentation, monitoring, and hardening rather than replacing them.
- OT deception must be designed so that it can never disrupt, mislead operators of, or provide an attack path into the real process.

### Deception Terminology

| Term | Definition |
| --- | --- |
| **Honeypot** | A decoy system or service that has no legitimate production function and exists to attract and record adversary activity |
| **Honeynet** | A network of multiple honeypots, often emulating a plant segment or an entire zone |
| **Honeytoken / canary token** | A fake credential, file, tag name, database row, or URL that triggers an alert when accessed or used |
| **Honeyfile / honeydoc** | A decoy document (for example, a fake network diagram or PLC project file) that alerts when opened or exfiltrated |
| **Decoy** | Any fake asset placed in production address space to blend in with real assets |
| **Breadcrumb / lure** | A planted artifact (cached credential, mapped drive, bookmark, config entry) that leads an adversary toward a decoy |
| **Sandbox / detonation environment** | An isolated environment for executing and analyzing samples; distinct from a honeypot, though often used alongside one |
| **Tarpit** | A service that deliberately slows the adversary's connection to waste their time |
| **Fidelity** | The degree of realism and interactivity of a decoy |
| **Attractiveness vs. detectability** | The trade-off between how enticing a decoy is and how easily an adversary can recognize it as fake |

### Interaction-Level Taxonomy

Honeypots are classified by how much of the real system they emulate, which determines both the intelligence gained and the risk incurred.

| Level | Description | Typical OT Example | Intelligence Value | Risk |
| --- | --- | --- | --- | --- |
| **Low interaction** | Emulates services and banners; responds to a limited set of requests; no real operating system exposed | Modbus/TCP or S7comm service emulator answering read requests | Scanning, enumeration, and opportunistic activity | Low |
| **Medium interaction** | Emulates a richer protocol stack and application logic, sometimes with simulated process state | Virtual PLC with a scripted ladder-logic behavior and an HMI web page | Tool usage, command sequences, credential attempts | Low to medium |
| **High interaction** | Uses real or near-real software and often real hardware, with actual operating systems and applications | Physical PLC connected to a simulated process, or a full virtualized control system | Deep TTP and post-exploitation behavior, malware capture | Medium to high; requires strict containment |
| **Hybrid** | Front-end low-interaction sensors that redirect selected sessions to high-interaction back ends | Emulated fleet of devices that hand off interesting sessions to a contained real-device lab | Balanced coverage and depth | Depends on design |

**Key Points**

- Low-interaction honeypots scale well and are safe to deploy widely, but sophisticated adversaries may identify them by unusual protocol behavior.
- High-interaction honeypots capture richer behavior but introduce the risk that the decoy itself becomes a pivot point. Strong isolation is mandatory.
- Physical-device honeypots (real PLCs on a bench or test rack) offer the most convincing behavior for adversaries who fingerprint hardware, but they carry cost and maintenance overhead.

### Deployment Roles: Research vs. Production Deception

| Aspect | Research Honeypot | Production (Defensive) Deception |
| --- | --- | --- |
| **Goal** | Learn about attacker behavior, tools, and trends | Detect intrusion in the organization's own network |
| **Placement** | Internet-facing, isolated from the enterprise | Inside enterprise, DMZ, and OT network segments |
| **Realism target** | Attract broad, opportunistic traffic | Blend with real asset naming, addressing, and behavior |
| **Alert handling** | Data collected for later analysis | Real-time alerts routed to the SOC |
| **Risk posture** | Assume the honeypot will be compromised; fully sacrificial | Must never affect production; strict segmentation |
| **Legal sensitivity** | Higher, because it interacts with third parties | Lower, since only unauthorized internal activity is recorded |

### Where Deception Fits in the Purdue Model

Placement is guided by the adversary's likely path from IT toward the process. Decoys are most valuable at points where an adversary must perform reconnaissance or lateral movement.

```mermaid
flowchart TD
    subgraph L5["Levels 4-5: Enterprise"]
        E1["Decoy file share<br/>(fake OT documentation)"]
        E2["Honeytoken credentials<br/>in cached logons"]
    end
    subgraph L35["Level 3.5: Industrial DMZ"]
        D1["Decoy jump host"]
        D2["Decoy historian mirror"]
    end
    subgraph L3["Level 3: Site Operations"]
        S1["Decoy engineering workstation"]
        S2["Decoy OPC server"]
    end
    subgraph L2["Level 2: Supervisory"]
        H1["Decoy HMI web panel"]
        H2["Decoy SCADA server"]
    end
    subgraph L1["Level 1: Control"]
        P1["Emulated PLC / RTU<br/>(Modbus, S7comm, CIP, DNP3)"]
    end
    ATK["Adversary"] --> E1
    ATK --> E2
    E2 -- "lured toward" --> D1
    D1 --> S1
    S1 --> H1
    H1 --> P1
    E1 -. "alerts" .-> SOC["SOC / SIEM"]
    D1 -. "alerts" .-> SOC
    S1 -. "alerts" .-> SOC
    H1 -. "alerts" .-> SOC
    P1 -. "alerts" .-> SOC
```

#### Placement guidance

- **Enterprise (Levels 4-5)**: Decoy file shares containing fake OT network diagrams, spreadsheets, and vendor documentation attract adversaries performing reconnaissance for industrial targets. Honeytoken credentials for fake OT jump accounts can be seeded in enterprise systems.
- **Industrial DMZ (Level 3.5)**: Decoy jump hosts, remote access portals, and data replication servers sit where adversaries must pass to reach the OT network.
- **Site operations (Level 3)**: Decoy engineering workstations and OPC servers exploit the adversary's need to find tools that can talk to controllers.
- **Supervisory and control (Levels 1-2)**: Emulated PLCs, RTUs, and HMIs on the same VLANs as real devices catch internal reconnaissance and unauthorized protocol interaction.
- **Level 0**: Physical process devices are generally not suitable for decoys. Deception at this level is typically limited to analysis of process data integrity and is outside the scope of standard honeypot technology.

### Types of OT Deception Assets

#### 1. Network-service decoys (low/medium interaction)

Emulate industrial protocol services and device identity.

| Protocol | Default Port(s) | Typical Decoy Behavior |
| --- | --- | --- |
| Modbus/TCP | 502 | Respond to read coils/registers; log write attempts |
| Siemens S7comm | 102 | Return CPU identification (SZL), respond to read/write requests |
| EtherNet/IP (CIP) | 44818 (TCP/UDP), 2222 | Respond to List Identity, expose vendor and product codes |
| DNP3 | 20000 | Respond to integrity polls, accept control relay operations in log-only mode |
| IEC 60870-5-104 | 2404 | Answer general interrogation, log commands |
| BACnet/IP | 47808 (UDP) | Respond to Who-Is/I-Am, expose object lists |
| OPC UA | 4840 | Present endpoints, security policies, and a simulated address space |
| HTTP/HTTPS (HMI/web) | 80/443 | Serve a fake vendor web interface |
| SNMP | 161 (UDP) | Return device-appropriate MIB data |
| Telnet/SSH | 23/22 | Present a vendor-style login prompt |

#### 2. Full device decoys

- **Virtual PLC/RTU**: A software emulator (for example, using OpenPLC or vendor simulators) running control logic against a simulated process.
- **Physical PLC honeypot**: A real controller connected to an isolated simulated plant or I/O simulator.
- **Decoy HMI/SCADA**: A real or emulated SCADA package showing a plausible, but fictional, process graphic.

#### 3. Decoy engineering and IT assets

- Decoy engineering workstations with plausible project files, vendor software installers, and browser history.
- Decoy historian servers with realistic tag names and synthetic time-series data.
- Decoy jump hosts and remote-access gateways.

#### 4. Honeytokens and lures

| Honeytoken | Trigger |
| --- | --- |
| Fake domain account (e.g., `svc_scada_hist`) | Any authentication attempt or Kerberos ticket request |
| Fake PLC project file (`.ap16`, `.acd`, `.zap`) | Opening, copying, or exfiltrating the file (via embedded beacon or file-access auditing) |
| Fake tag or point in the historian | Any query for that tag |
| Fake VPN or vendor-portal credential | Login attempt against the remote access system |
| Fake network diagram or IP schedule document | Document open (canary token) |
| Fake registry key, cached RDP entry, or saved connection | Connection attempt to the referenced decoy |
| Fake SSH key or configuration snippet | Use of the key against any host |
| Fake API key or cloud credential | Use against the provider (canary token services) |

### Architecture of an OT Deception Deployment

A production deployment has four logical components.

1. **Decoy layer**: the deployed fake assets (emulated devices, honeytokens, and lures).
2. **Sensor and telemetry layer**: packet capture, protocol logging, and host auditing on the decoys.
3. **Management and orchestration layer**: central control for deploying, updating, and rotating decoys and lures.
4. **Detection and response layer**: integration with SIEM, SOAR, and OT monitoring for alert triage and response.

```mermaid
flowchart LR
    subgraph PROD["Production OT Network"]
        RP["Real PLC / HMI / EWS"]
        DC1["Decoy PLC (emulated)"]
        DC2["Decoy EWS"]
    end
    subgraph MGT["Deception Management (isolated mgmt VLAN)"]
        ORCH["Orchestrator<br/>deploy, rotate, tune"]
        LOG["Decoy log collector"]
    end
    subgraph SEC["Security Operations"]
        SIEM["SIEM"]
        SOAR["SOAR / playbooks"]
        OTM["OT network monitor"]
    end
    ADV["Adversary"] -- "probes / connects" --> DC1
    ADV -- "logs in / copies files" --> DC2
    DC1 --> LOG
    DC2 --> LOG
    LOG -- "TLS syslog / API" --> SIEM
    SIEM --> SOAR
    OTM -- "correlates asset context" --> SIEM
    ORCH -- "config push (one-way, authenticated)" --> DC1
    ORCH -- "config push" --> DC2
    RP -. "no route from decoys" .- DC1
```

**Key Points**

- The management plane should be on an isolated VLAN, and decoys should have no route to real control assets other than what the deception design intentionally exposes.
- Decoys should never share credentials, certificates, or service accounts with production systems.
- Egress from high-interaction decoys must be tightly controlled so a compromised decoy cannot attack third parties or the production process.

### Designing Believable OT Decoys

Adversaries who specialize in ICS often fingerprint devices. A decoy that is too generic, too perfect, or inconsistent will be ignored or, worse, will alert the adversary that the environment is monitored.

#### Realism checklist

- **Naming conventions**: Match site standards (for example, `PLC-BLR-03`, `HMI-UTL-01`), not obviously fake names such as `honeypot-plc`.
- **Addressing**: Place decoys in the same subnets and IP ranges as real devices, using unused addresses that fit the existing allocation pattern.
- **Device identity**: Present valid MAC OUIs for the emulated vendor, plausible firmware versions, and appropriate protocol identification strings (for example, S7 module identification and CIP identity objects).
- **Protocol fidelity**: Respond correctly to common function codes and handle error conditions the way real devices do.
- **Process realism**: For medium or high interaction, provide values that change plausibly over time (temperatures, pressures, flows with realistic noise and daily patterns).
- **Consistency**: Ensure the banner, open ports, HTTP server headers, TCP/IP stack characteristics (TTL, window size), and response latency are consistent with the claimed device.
- **Ecosystem integration**: Register decoys in inventories the adversary might read (DNS, ARP tables, engineering project files, historian tag lists, and network diagrams), consistent with the fake environment.
- **Life-like activity**: Optionally generate light background traffic (heartbeat polls, HMI refresh) so the decoy is not conspicuously silent.

#### Decoy anti-patterns

- Default honeypot banners or well-known signatures of open-source honeypot projects, which scanners can fingerprint.
- Unrealistically permissive devices (all ports open, no authentication) in an environment where real devices are locked down.
- Decoys whose vendor, firmware, and protocol combination does not exist in reality.
- Time or clock inconsistencies (for example, a device answering with a clock years off).
- Identical response latency and payloads across many decoys.

### Safe Implementation of OT Honeypots

Because the target environment is safety-critical, decoy deployment requires stricter change management than typical IT deception.

#### Safety and engineering principles

1. **Do no harm**: Decoys must not interfere with real device communication, address allocation, or multicast/broadcast domains in ways that could destabilize the control network.
2. **Coordinate with operations**: Control engineers must approve placement, addressing, and naming. Operators must be told which addresses are decoys so that they do not treat them as real equipment or trigger a false incident response.
3. **Prevent operator confusion**: Never expose decoy tags or screens in operator-facing HMIs or alarm systems in a way that could be mistaken for real process data.
4. **Never write to real devices**: A decoy must have no credentials, project files, or network access that would allow it to issue commands to production controllers.
5. **Isolation for high interaction**: Run high-interaction decoys in segmented enclaves with default-deny egress and strict monitoring.
6. **Broadcast and discovery impact**: Some industrial protocols use broadcast or multicast discovery (for example, EtherNet/IP List Identity, PROFINET DCP, BACnet Who-Is). Decoys that answer these will appear in engineering tool discovery lists, which is the intent for deception but may confuse engineers unless communicated.
7. **Test before production**: Validate behavior in a lab or staging environment first, since some legacy engineering tools and controllers react unpredictably to unexpected devices on the network [Inference: behavior varies by vendor and version].

#### Network controls

| Control | Purpose |
| --- | --- |
| Dedicated VLAN or address block for decoys where feasible | Simplifies filtering and analysis |
| Firewall rules blocking decoy-to-production initiation | Prevents pivot from compromised decoy |
| Default-deny egress with explicit allow to log collector only | Contains a compromised decoy |
| Port mirroring (SPAN/TAP) of decoy traffic to the sensor | Full packet capture for analysis |
| Rate limits and resource quotas on decoy hosts | Prevents resource abuse |
| Out-of-band management network | Keeps orchestration separate from decoy-facing traffic |

### Open-Source and Commercial Tooling

Tool capabilities, maintenance status, and versions change over time, so each project's current documentation and repository should be consulted before adoption [Inference: descriptions below reflect general, widely known capabilities and may not match the latest releases].

#### Open-source ICS/OT honeypot projects

| Project | Approach | Notes |
| --- | --- | --- |
| **Conpot** | Low/medium-interaction ICS honeypot with configurable templates (Modbus, S7comm, BACnet, HTTP, SNMP, and others) | Widely used baseline; default templates may be fingerprinted, so customization is needed |
| **T-Pot** | Multi-honeypot platform bundling many honeypots (including Conpot) with an Elastic-based dashboard | Good for research deployments; heavy for embedding in production |
| **HoneyPLC** | Research honeypot emulating PLC behavior (notably Siemens S7-based devices) with attention to fingerprint resistance | Academic origin; verify current maintenance |
| **CryPLH** | Research project for a high-interaction-style Siemens-oriented honeypot | Academic origin; verify current maintenance |
| **OpenPLC** | Open-source PLC runtime that can act as the logic engine of a medium-interaction decoy | Not a honeypot by itself; used as a building block |
| **GasPot / other simulators** | Simulated tank gauge devices for research | Niche, research-oriented |
| **Snap7 / python-snap7 based emulators** | Libraries for building custom S7 server emulation | Useful for custom decoys |
| **pymodbus, cpppo, opendnp3, open62541** | Protocol libraries for building custom Modbus, CIP, DNP3, and OPC UA services | Building blocks for tailored decoys |

#### Commercial and platform-based deception

Commercial deception platforms typically offer centrally managed decoy deployment, automated realistic decoy generation, honeytoken distribution, and SIEM/SOAR integration. Some OT security vendors include deception or "decoy asset" features within their monitoring platforms. Specific product names and capabilities should be validated against current vendor documentation.

#### Canary tokens

Services and open-source projects (for example, Thinkst Canary and the canarytokens.org tooling) generate tokens such as document beacons, DNS tokens, AWS keys, and web bugs that alert on use. They are quick to deploy and require no infrastructure inside the OT network for many token types.

### Example: Low-Interaction Modbus Decoy in Python

The following sketch demonstrates the core idea of a low-interaction decoy: accept connections, respond plausibly to read requests, and log every interaction including write attempts. It uses only the standard library and is intended for a lab or isolated decoy segment, not as a production-grade sensor.

**Example**

```python
#!/usr/bin/env python3
"""
Minimal low-interaction Modbus/TCP decoy (illustrative).
Logs every request as JSON lines. Never forwards or executes writes.
"""
import json
import random
import socket
import struct
import threading
import time
from datetime import datetime, timezone

LISTEN_HOST = "0.0.0.0"
LISTEN_PORT = 502          # Requires elevated privileges or port redirect
LOG_PATH = "/var/log/decoy/modbus_decoy.jsonl"
UNIT_ID_ACCEPTED = {1}

# Plausible holding-register values (e.g., temperature x10, pressure x100)
REGISTERS = {0: 452, 1: 1013, 2: 3, 3: 780}


def log_event(event: dict) -> None:
    event["ts"] = datetime.now(timezone.utc).isoformat()
    with open(LOG_PATH, "a") as fh:
        fh.write(json.dumps(event) + "\n")


def drift_registers() -> None:
    """Add small noise so values look alive."""
    while True:
        for addr in REGISTERS:
            REGISTERS[addr] = max(0, REGISTERS[addr] + random.randint(-2, 2))
        time.sleep(2)


def handle(conn: socket.socket, addr) -> None:
    src_ip, src_port = addr
    log_event({"event": "connect", "src_ip": src_ip, "src_port": src_port})
    try:
        while True:
            header = conn.recv(7)               # MBAP header
            if len(header) < 7:
                break
            tid, pid, length, unit = struct.unpack(">HHHB", header)
            pdu = conn.recv(length - 1)
            if not pdu:
                break
            func = pdu[0]

            log_event({
                "event": "request", "src_ip": src_ip, "unit": unit,
                "function": func, "pdu_hex": pdu.hex(),
                "severity": "high" if func in (5, 6, 15, 16, 22, 23) else "info",
            })

            if unit not in UNIT_ID_ACCEPTED:
                # Gateway target device failed to respond (exception 0x0B)
                resp = bytes([func | 0x80, 0x0B])
            elif func == 3:                     # Read Holding Registers
                start, qty = struct.unpack(">HH", pdu[1:5])
                data = b"".join(struct.pack(">H", REGISTERS.get(start + i, 0))
                                for i in range(qty))
                resp = bytes([func, len(data)]) + data
            elif func in (6, 16):               # Write single/multiple: acknowledge but do NOT store
                resp = pdu[:5]
            else:
                resp = bytes([func | 0x80, 0x01])  # Illegal function

            mbap = struct.pack(">HHHB", tid, pid, len(resp) + 1, unit)
            conn.sendall(mbap + resp)
    except Exception as exc:
        log_event({"event": "error", "src_ip": src_ip, "detail": str(exc)})
    finally:
        log_event({"event": "disconnect", "src_ip": src_ip})
        conn.close()


def main() -> None:
    threading.Thread(target=drift_registers, daemon=True).start()
    srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind((LISTEN_HOST, LISTEN_PORT))
    srv.listen(50)
    while True:
        conn, addr = srv.accept()
        threading.Thread(target=handle, args=(conn, addr), daemon=True).start()


if __name__ == "__main__":
    main()
```

**Output**

Sample log lines produced when a scanner reads registers and then attempts a write:

```text
{"event": "connect", "src_ip": "10.30.5.9", "src_port": 51244, "ts": "2025-01-15T03:01:10.221+00:00"}
{"event": "request", "src_ip": "10.30.5.9", "unit": 1, "function": 3, "pdu_hex": "030000000a", "severity": "info", "ts": "2025-01-15T03:01:10.240+00:00"}
{"event": "request", "src_ip": "10.30.5.9", "unit": 1, "function": 16, "pdu_hex": "10000a0001020064", "severity": "high", "ts": "2025-01-15T03:01:12.518+00:00"}
{"event": "disconnect", "src_ip": "10.30.5.9", "ts": "2025-01-15T03:01:12.602+00:00"}
```

**Limitations of this sketch**

- It handles only a handful of function codes and a single unit ID, so a capable adversary may recognize it as an emulator.
- It lacks TCP/IP stack tuning, vendor-specific identification objects (Modbus function 43 device identification), and realistic timing.
- It is single-purpose. Production decoys should use mature protocol libraries and be tested for stability.

### Example: Honeytoken Alerting with Windows Auditing

A decoy service account can be created so that any authentication activity involving it produces a high-confidence alert.

**Example**

```powershell
# Create a decoy account with an attractive name (run in a lab/test OU first)
New-ADUser -Name "svc_scada_hist" `
    -SamAccountName "svc_scada_hist" `
    -Description "SCADA historian service account" `
    -AccountPassword (ConvertTo-SecureString -AsPlainText "<LongRandomPassword>" -Force) `
    -Enabled $true `
    -PasswordNeverExpires $true `
    -Path "OU=OT-Service,DC=example,DC=local"

# Deny interactive logon rights via GPO (configured separately) so the account
# is unusable for real work; any attempt still generates events.
```

Detections then rely on standard Windows security events tied to the decoy identity:

| Event ID | Meaning | Detection Use |
| --- | --- | --- |
| 4624 / 4625 | Successful / failed logon | Any occurrence for the decoy account |
| 4768 | Kerberos TGT requested | Password guessing or ticket theft attempts |
| 4769 | Kerberos service ticket requested | Kerberoasting attempts if an SPN is assigned |
| 4776 | NTLM credential validation | Legacy authentication attempts |

**Example** (Sigma-style rule)

```yaml
title: Honeytoken Account Activity in OT Domain
id: 4d2b9a70-1c3e-4f6a-9b15-0e7a2c8d5f33
status: experimental
description: Any authentication event involving the decoy service account indicates credential misuse
logsource:
  product: windows
  service: security
detection:
  selection:
    EventID:
      - 4624
      - 4625
      - 4768
      - 4769
      - 4776
    TargetUserName: 'svc_scada_hist'
  condition: selection
falsepositives:
  - Misconfigured inventory scanner enumerating accounts (verify and exclude by source)
level: critical
tags:
  - attack.credential_access
  - attack.t1078
```

### Example: Decoy Historian Tag as a Honeytoken

A fake tag in a historian that no legitimate process, dashboard, or report ever queries turns any read access into a signal.

**Example**

```text
Historian tag configuration (conceptual):

Tag name:        BLR03.FEEDWATER.BYPASS_SP_SPARE
Description:     Spare bypass setpoint (unused)
Data source:     Synthetic value generator (no real I/O)
Access control:  Read-enabled for all analysts (to appear ordinary)
Audit policy:    Log every query, subscription, and export involving this tag
Alert:           Any access -> critical alert to SOC (legitimate reports are
                 configured with explicit tag lists that exclude this tag)
```

Because whether a specific historian product provides per-tag access auditing depends on the vendor and version, teams should confirm the available audit features before relying on this technique [Inference].

### Integrating Deception Alerts with Security Operations

#### Alert pipeline

1. **Sensor event**: The decoy logs the interaction.
2. **Normalization**: The event is mapped to the SIEM schema (asset, source IP, protocol, function code, severity).
3. **Enrichment**: The source IP is correlated with the asset inventory, the authentication logs, and the network monitoring data to determine who and what the source is.
4. **Triage**: An analyst (with OT engineering support if a control protocol is involved) determines whether the source is a legitimate scanner, misconfigured system, or adversary.
5. **Response**: Containment steps are chosen in coordination with OT operations (see the safety considerations under response).
6. **Feedback**: Confirmed adversary behavior is turned into new detections and decoy adjustments.

#### Alert severity model

| Interaction | Suggested Severity | Rationale |
| --- | --- | --- |
| Ping/ARP/port scan of decoy | Low to Medium | Could be an approved scanner or misconfiguration |
| Protocol read from decoy by unknown host | Medium | Reconnaissance or asset-discovery software |
| Login attempt with honeytoken credential | High to Critical | No legitimate use exists |
| Write or program-download attempt on decoy PLC | Critical | Direct evidence of adversary tooling or manual intrusion |
| Decoy document or file exfiltration beacon | High | Data theft or reconnaissance |
| Repeated interaction from a real production asset | Critical | Probable compromise of that asset |

#### Example: SIEM correlation of decoy hits with production activity

**Example** (SPL-style pseudocode)

```text
index=decoy_events severity IN ("high","critical")
| stats earliest(_time) AS first_decoy_hit values(function) AS decoy_functions by src_ip
| join type=left src_ip [
    search index=ot_sensor OR index=firewall
| stats count AS prod_flows dc(dest_ip) AS prod_targets by src_ip
  ]
| eval priority=if(prod_targets > 5, "escalate-lateral-movement", "investigate")
| table src_ip first_decoy_hit decoy_functions prod_flows prod_targets priority
```

**Output**

```text
src_ip      first_decoy_hit       decoy_functions  prod_flows  prod_targets  priority
10.30.5.9   2025-01-15 03:01:12   3,16             212         14            escalate-lateral-movement
```

#### Response considerations specific to OT

- **Do not automatically isolate production assets** based solely on a decoy hit without OT operations review, since an abrupt disconnection could disrupt the process.
- **Preserve evidence**: Capture packet data, decoy logs, and host artifacts before any remediation.
- **Prefer monitored containment**: In some cases, allowing a limited, watched interaction with the decoy while preparing coordinated containment yields better intelligence and lower operational risk.
- **Check for insider or approved-activity explanations** (vendor scans, commissioning tools, asset-discovery software) using change and maintenance records.

### Mapping Deception to MITRE ATT&CK for ICS and MITRE Engage

Two MITRE resources are relevant to deception planning.

- **MITRE ATT&CK for ICS** describes adversary techniques that decoys can detect. Examples include Network Connection Enumeration, Remote System Discovery, Program Download, Change Operating Mode, Unauthorized Command Message, and Valid Accounts. Technique names and identifiers should be verified against the current matrix.
- **MITRE Engage** is a framework for adversary engagement, deception, and denial activities. It organizes goals (such as expose, affect, and elicit) and activities (such as decoy artifacts, lures, and pocket litter) that can be used to structure a deception program [Inference: the current Engage taxonomy may have been updated since this description was written].

| Adversary Behavior (ICS) | Deception Asset That Detects It |
| --- | --- |
| Network scanning for controllers | Emulated PLC/RTU on real subnets |
| Credential harvesting and reuse | Honeytoken accounts, cached decoy credentials |
| Searching for engineering project files | Decoy project files and EWS |
| Historian and data reconnaissance | Decoy tags and historian mirrors |
| Remote access abuse | Decoy VPN/jump host credentials |
| Controller logic modification attempts | Medium/high-interaction decoy PLC logging program downloads |
| Data exfiltration of diagrams or documents | Canary documents |

### Legal, Ethical, and Operational Considerations

- **Entrapment**: Deception that only records activity already initiated by an intruder is generally not regarded as entrapment in a defensive, non-law-enforcement context, but legal treatment varies by jurisdiction. Legal counsel should review the program.
- **Privacy and data collection**: Decoys that log user activity may capture personal data (usernames, keystrokes). Retention and handling should follow applicable privacy and employment law.
- **Liability**: A compromised research honeypot on internet-facing address space could be used to attack third parties. Strong egress control and monitoring are required.
- **Attribution and counter-action**: Deception is for detection and intelligence. Active "hack-back" measures are legally risky and are not part of legitimate deception practice.
- **Insider and employee awareness**: Policy should define which staff know about decoys and under what conditions they may interact with them for testing.
- **Regulatory context**: Sector regulations (for example, NERC CIP, NIS2 obligations, or sector-specific requirements) may affect monitoring, logging, and change control for any added network devices.
- **Safety management of change**: Adding devices to a control network typically triggers Management of Change (MOC) procedures. Decoys should go through the same review as any other network change.

### Measuring Deception Effectiveness

| Metric | Description |
| --- | --- |
| **Mean time to detect (MTTD) from first adversary interaction** | Time between initial decoy contact and analyst awareness |
| **True positive rate of decoy alerts** | Proportion of alerts that represent genuine unauthorized activity |
| **Coverage** | Percentage of network segments or zones with at least one decoy or lure |
| **Adversary dwell time before decoy contact** | Indicator of how early in the kill chain deception fires |
| **Decoy engagement depth** | Number of commands, sessions, and artifacts retrieved by an adversary from a decoy |
| **Detection-content yield** | Number of new detections, IOCs, or TTP entries derived from decoy data |
| **Fingerprint-resistance testing outcome** | Results of red-team or scanner tests attempting to identify decoys |

Purple-team exercises are an effective way to validate deception. The red team is asked to move through the environment without knowing where decoys are, and the blue team measures which decoys triggered and how quickly the alert was handled.

### Common Pitfalls

- **Detectable decoys**: Default open-source honeypot templates and banners are trivial for scanners to fingerprint. Customize identity, timing, and behavior.
- **No alert ownership**: Decoy alerts that are not routed to a staffed queue defeat the purpose. Assign clear triage responsibility.
- **Inadequate isolation**: A high-interaction decoy with a route to production assets becomes a liability.
- **Operator confusion**: Failing to inform operations about decoy addresses can cause false alarms or wasted troubleshooting.
- **Static decoys**: Decoys that never change eventually become stale and recognizable. Rotate values, lures, and artifacts.
- **Over-reliance**: Treating deception as a substitute for segmentation, monitoring, and hardening.
- **Ignoring approved scanners**: Vulnerability scanners and asset-discovery tools will touch decoys. Maintain an allowlist with change-control links to reduce noise.
- **Inconsistent story**: Decoy details contradicting the rest of the environment (for example, a vendor not used on site) may alert a careful adversary.
- **Skipping legal and safety review**: Deploying without MOC, legal, or operations approval risks both operational impact and organizational liability.

### Implementation Roadmap

**Phase 1: Foundation**

- Complete the asset inventory and network architecture documentation.
- Define objectives (early detection, intelligence gathering, or both) and the risk appetite.
- Obtain approvals from operations, safety, legal, and IT security.

**Phase 2: Lab validation**

- Build a test environment with representative devices and engineering tools.
- Deploy candidate decoys, test for stability and interaction with discovery tools, and tune realism.
- Validate log and alert flow into the SIEM.

**Phase 3: Limited production pilot**

- Start with honeytokens and low-interaction decoys in the enterprise and DMZ, where risk is lowest.
- Add decoys in one OT segment under MOC control, with operations informed.
- Monitor for unintended impact and false positives.

**Phase 4: Expansion and integration**

- Extend coverage across zones and sites.
- Integrate with SOAR playbooks and OT incident response procedures.
- Establish rotation schedules and periodic realism reviews.

**Phase 5: Continuous improvement**

- Run purple-team exercises against the deception layer.
- Feed observed TTPs into detection engineering and threat intelligence.
- Track the metrics above and report value to leadership.

### Conclusion

Deception technology gives OT defenders a high-fidelity detection layer that works even where devices cannot log, agents cannot be installed, and active blocking is unsafe. Its strength lies in the deterministic nature of industrial networks: a decoy PLC, a fake historian tag, or a honeytoken credential has no legitimate users, so any interaction is meaningful. Success depends on realistic and consistent decoys, strict isolation and safety review, integration with SIEM and OT-aware response processes, and ongoing validation through purple-team testing. Deception should be positioned as a complement to segmentation, passive monitoring, and hardening, and it should feed the same detection-engineering and threat-intelligence loop that drives the rest of the OT security program.

**Related Topics**

- Passive OT network monitoring and anomaly detection
- Threat hunting in ICS environments
- MITRE ATT&CK for ICS and MITRE Engage
- OT-aware SOAR playbooks and safe containment
- Purple-team exercises for industrial environments
- Canary tokens and honeytoken lifecycle management
- Protocol fingerprinting and honeypot detection resistance
- Management of Change (MOC) for OT security tooling
- Building ICS test beds and cyber ranges
- Legal frameworks for defensive deception