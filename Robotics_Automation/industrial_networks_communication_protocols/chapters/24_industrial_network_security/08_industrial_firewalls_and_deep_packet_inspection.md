## Industrial Firewalls and Deep Packet Inspection


### Overview

A **firewall** is a network security device that permits or denies traffic between network segments according to a policy. An **industrial firewall** is a firewall designed or configured for **operational technology (OT)** networks, the networks that carry traffic between PLCs (Programmable Logic Controllers), RTUs, HMIs, SCADA servers, and other equipment that monitors and controls physical processes. **Deep packet inspection (DPI)** examines the payload and application-layer content of packets, not just their IP addresses and ports, so that policy can reason about what a message *does* (for example, "write a register" versus "read a register").

The two ideas matter together in OT. Many industrial protocols have no native authentication, so a firewall that only checks addresses and ports will allow any permitted host to send any command. DPI lets the firewall enforce at the command level: a SCADA server may read values, while only an engineering workstation may write them.

**Key Points**

- Industrial firewalls add **ruggedization, protocol awareness, low-latency operation, and OT-friendly deployment modes** (such as transparent, bump-in-the-wire installation) to ordinary firewall functions.
- DPI in OT is mainly **protocol-aware allow-listing**: permitted function codes, services, objects, and address ranges per source and destination.
- DPI has hard limits: it **cannot inspect encrypted payloads**, and it cannot tell a malicious command from a legitimate one issued by a compromised but authorized host.
- Every inline inspection device adds **latency and a failure point**; failure mode, bypass, and redundancy must be designed with operations.
- Firewalls are one layer; they must be paired with segmentation design, monitoring, hardening, and recovery planning.

### Why Enterprise Firewalls Often Fall Short in OT

| Requirement | Enterprise firewall default | Industrial need |
| --- | --- | --- |
| Environment | Climate-controlled rack | Wide temperature range, dust, vibration, DIN-rail mounting, fanless designs |
| Power | Mains, single or dual supply | Low-voltage DC (for example 24 VDC), redundant inputs |
| Certification | Common IT certifications | Sector-specific standards, such as substation and hazardous-area certifications, depending on site |
| Protocols | HTTP, TLS, SMB, email | Modbus, DNP3, EtherNet/IP and CIP, S7, OPC, IEC 60870-5-104, IEC 61850, and others |
| Timing | Latency tolerant | Predictable low latency; some traffic is real-time Layer 2 |
| Lifecycle | Roughly 3–5 years | 10–20 years of support expectation |
| Deployment | Routed edge | Routed or transparent (bridge mode) in existing flat networks without readdressing |
| Operators | Network security teams | Control engineers need simple, understandable policy and diagnostics |
| Failure | Reboot is routine | Must fail in a defined, safe way, with HA or bypass |

### Firewall Generations and Capabilities

| Type | Inspects | Strengths | Limits for OT |
| --- | --- | --- | --- |
| Stateless packet filter (router ACL) | L3/L4 headers per packet | Fast, simple | No session tracking; return traffic needs explicit rules; no application awareness |
| Stateful firewall | L3/L4 plus connection state | Tracks sessions; default-deny is practical | No view into industrial commands |
| Application proxy or gateway | Full application protocol, with the proxy terminating connections | Strongest protocol validation | Adds latency and per-protocol development; limited protocol coverage |
| Next-generation firewall (NGFW) | Stateful plus application identification, IPS, user identity, TLS inspection | Rich enterprise features | OT protocol coverage varies; TLS inspection rarely applicable to controllers |
| Industrial firewall with DPI | Stateful plus OT-protocol parsing and command-level policy | Function-code and object filtering; ruggedized | Coverage depends on vendor and version; encrypted traffic opaque |
| Host-based firewall | Traffic at the host | Per-host control on servers and workstations | Not available on most controllers |

### Stateful Inspection in an OT Context

A stateful firewall keeps a **connection table** recording the source, destination, ports, protocol, and state of each session, and automatically permits return traffic for established sessions. OT-specific behaviors need attention:

- **Long-lived sessions**: some SCADA and engineering connections stay open for hours or days. Idle-timeout settings that suit web traffic can silently drop these sessions; set protocol-appropriate timeouts, and use TCP keepalives where devices support them.
- **UDP and multicast**: implicit I/O messaging and many discovery and time services use UDP and multicast, for which "state" is approximate and multicast routing needs deliberate design.
- **Asymmetric paths**: redundant network designs may send request and reply over different paths; a stateful device that sees only one direction will drop the traffic.
- **Layer 2 industrial protocols**: real-time Ethernet frames that are not IP-based do not cross routed firewalls and cannot be inspected by IP-layer logic.
- **Fragmentation and segment reassembly**: a protocol message can be split across TCP segments, or several messages can share one segment; correct DPI requires stream reassembly.

### Deep Packet Inspection for Industrial Protocols

**What DPI examines.** Shallow inspection checks Layer 3 and 4 headers. DPI goes further:

1. **Protocol identification**: recognizing the application protocol regardless of port.
2. **Protocol conformance (validation)**: checking that messages are well-formed (length fields consistent, protocol identifiers valid, field values in range), which blocks malformed packets that exploit parser bugs.
3. **Command allow-listing**: permitting only specified function codes, services, or object classes per source and destination.
4. **Parameter checking**: restricting address or register ranges, unit IDs, or object identifiers.
5. **Rate and sequence control**: limiting request rates, flagging unexpected sequences (for example, a program download outside a maintenance window).
6. **Signature and rule matching (IPS/IDS)**: detecting known exploit patterns or abnormal content.

**Representative DPI controls by protocol** (verify exact capabilities for each product and version):

| Protocol | Inspectable elements | Typical policy |
| --- | --- | --- |
| Modbus/TCP | Function code, unit ID, register or coil address ranges | Allow read function codes (1, 2, 3, 4) from supervisory hosts; allow write codes (5, 6, 15, 16) only from the engineering workstation; block diagnostics (8) and unassigned codes |
| DNP3 | Function codes, object groups | Block cold restart (13), warm restart (14), and stop-application style functions from unauthorized masters; restrict control operations (select, operate, direct operate) to authorized masters |
| EtherNet/IP and CIP | Encapsulation commands, CIP services, object classes | Permit data access services; restrict reset, stop, and firmware or file-related services to engineering sources |
| Siemens S7 communication | Function types | Allow variable reads from supervisory systems; restrict PLC stop, start, and block download or upload to the engineering station |
| IEC 60870-5-104 | ASDU type identifiers | Allow monitoring data; restrict command types (for example single and double commands, set-point commands) and the reset process command to authorized control centers |
| OPC UA | Service requests (read, write, call, browse) when not encrypted | Restrict write and method-call services; note that encrypted sessions limit visibility |

**Illustrative DPI pipeline**

```mermaid
flowchart TD
    A["Packet arrives"] --> B["Layer 2 to 4 checks: zone, address, port, state"]
    B -->|"No match"| X["Drop and log"]
    B --> C["Stream reassembly and normalization"]
    C --> D["Protocol identification"]
    D --> E["Parse and validate message structure"]
    E -->|"Malformed"| X
    E --> F["Policy: function codes, objects, address ranges"]
    F -->|"Not permitted"| X
    F --> G["Rate limits and sequence checks"]
    G -->|"Exceeded"| Y["Alert or drop"]
    G --> H["IPS signatures"]
    H -->|"Match"| Y
    H --> I["Forward"]
    X --> L["Syslog to SIEM"]
    Y --> L
    I --> L
```

### Deployment Architectures

**Placement options**

- **IT/OT and DMZ boundary**: typically an enterprise-class or industrial firewall pair separating corporate IT, the industrial DMZ, and the operations network.
- **Zone and cell boundaries (routed mode)**: industrial firewalls between operations and production cells, enforcing conduit policy.
- **Transparent (bridge-mode) "bump-in-the-wire" firewalls**: inserted in front of a cell or a single critical controller without changing IP addressing, which suits brownfield networks. The device must pass spanning-tree frames, VLAN tags, and (where required) multicast correctly, and a bypass or fail behavior must be defined.
- **Remote-site firewalls**: small DIN-rail devices with VPN capability protecting substations, pump stations, and cellular-connected sites.
- **Virtual firewalls**: for virtualized SCADA and HMI environments, controlling traffic between virtual machines.
- **Passive sensors**: IDS appliances fed by TAPs or SPAN ports detect but do not block; useful where inline risk is unacceptable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<title>Industrial Firewall Placement Patterns (svg_diagram)</title>
<rect x="0" y="0" width="700" height="360" fill="#ffffff" />
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Industrial Firewall Placement Patterns (svg_diagram)</text>
<text x="40" y="52" font-family="sans-serif" font-size="12" fill="#1a1a1a">Routed zone firewall between operations and a cell</text>
<rect x="40" y="62" width="190" height="60" fill="#e8f5e9" stroke="#2e7d32" />
<text x="135" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Site operations</text>
<text x="135" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">SCADA, historian</text>
<line x1="230" y1="92" x2="290" y2="92" stroke="#555555" stroke-width="2" />
<rect x="290" y="72" width="120" height="40" fill="#fdecea" stroke="#c0392b" />
<text x="350" y="90" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Industrial firewall</text>
<text x="350" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">stateful + DPI</text>
<line x1="410" y1="92" x2="470" y2="92" stroke="#555555" stroke-width="2" />
<rect x="470" y="62" width="190" height="60" fill="#e8f5e9" stroke="#2e7d32" />
<text x="565" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Cell zone</text>
<text x="565" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">PLCs, HMIs</text>
<text x="40" y="172" font-family="sans-serif" font-size="12" fill="#1a1a1a">Transparent (bump-in-the-wire) firewall protecting one critical controller</text>
<rect x="40" y="186" width="150" height="50" fill="#e8f5e9" stroke="#2e7d32" />
<text x="115" y="216" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Cell switch</text>
<line x1="190" y1="211" x2="250" y2="211" stroke="#555555" stroke-width="2" />
<rect x="250" y="191" width="120" height="40" fill="#fdecea" stroke="#c0392b" />
<text x="310" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Inline firewall</text>
<text x="310" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">bridge mode</text>
<line x1="370" y1="211" x2="430" y2="211" stroke="#555555" stroke-width="2" />
<rect x="430" y="186" width="130" height="50" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="495" y="216" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Critical PLC</text>
<rect x="40" y="270" width="190" height="44" fill="#fff8e1" stroke="#b9770e" />
<text x="135" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Passive IDS sensor</text>
<text x="135" y="305" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">TAP or SPAN, alert only</text>
<line x1="115" y1="236" x2="115" y2="270" stroke="#555555" stroke-width="2" stroke-dasharray="5,3" />
<rect x="290" y="270" width="270" height="44" fill="#e3f2fd" stroke="#2b5d8a" />
<text x="425" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Out-of-band management and logging</text>
<text x="425" y="305" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">syslog to SIEM, configuration backup</text>
<line x1="310" y1="231" x2="310" y2="270" stroke="#555555" stroke-width="2" stroke-dasharray="5,3" />
<text x="40" y="344" font-family="sans-serif" font-size="11" fill="#1a1a1a">Solid line: production traffic. Dashed line: monitoring or management traffic.</text>
</svg>

**Inline versus passive**

| Aspect | Inline (IPS/firewall) | Passive (IDS) |
| --- | --- | --- |
| Can block | Yes | No (alert only) |
| Operational risk | Latency, failure, false-positive drops | Minimal impact on the process |
| Visibility | Only traffic crossing the device | Wherever TAPs or SPAN ports are placed |
| Typical use | Zone boundaries and critical controllers | Broad monitoring and baselining |

[Inference] Many sites begin with passive monitoring to learn traffic and tune rules, then enforce inline at the most valuable boundaries.

### Policy Design

- **Default-deny**: begin from "block everything," then add explicit allows per conduit.
- **Describe each rule fully**: source, destination, service, DPI profile, action, logging, owner, and business justification.
- **Use role-based objects**: groups such as `SCADA_SERVERS`, `ENG_WORKSTATIONS`, `PLCS_CELL_A` keep policy readable as devices change.
- **Separate read and write profiles**: apply a read-only profile by default; permit writes from only a small, named set of sources.
- **Time-bound exceptions**: maintenance and vendor access rules carry an expiry date.
- **Learning mode with review**: auto-learned rules reflect what the network *did*, including any malicious or accidental traffic present during learning, so review them before enforcing.
- **Logging strategy**: log denies and security-relevant allows (writes, restarts, program downloads); avoid logging every routine poll to prevent log floods.
- **Rule hygiene**: remove shadowed and unused rules; review on a defined schedule.

**Example: vendor-neutral rule table for a cell conduit**

| # | Source | Destination | Service and DPI profile | Action | Log |
| --- | --- | --- | --- | --- | --- |
| 1 | SCADA_SERVERS | PLCS_CELL_A | Modbus/TCP, read-only (FC 1, 2, 3, 4) | Allow | No |
| 2 | ENG_WORKSTATIONS | PLCS_CELL_A | Modbus/TCP, read plus write (FC 5, 6, 15, 16) | Allow | Yes |
| 3 | PLCS_CELL_A | NTP_SERVER | NTP | Allow | No |
| 4 | Any | PLCS_CELL_A | Modbus/TCP, diagnostics and unlisted function codes | Deny | Yes |
| 5 | Any | Any | Any | Deny | Yes |

**Example: Suricata IDS/IPS rules for command-level detection**

```text
alert dnp3 !$DNP3_MASTERS any -> $OUTSTATIONS any (msg:"DNP3 cold restart from unauthorized master"; dnp3_func:13; flow:established,to_server; classtype:attempted-admin; sid:9100001; rev:1;)
alert dnp3 !$DNP3_MASTERS any -> $OUTSTATIONS any (msg:"DNP3 warm restart from unauthorized master"; dnp3_func:14; flow:established,to_server; classtype:attempted-admin; sid:9100002; rev:1;)
alert modbus !$ENG_WS any -> $PLC_NET any (msg:"Modbus diagnostics function from non-engineering source"; modbus: function 8; flow:established,to_server; classtype:policy-violation; sid:9100003; rev:1;)
```

These rules require the DNP3 and Modbus application-layer parsers to be enabled and the address variables to be defined. Keyword availability and syntax vary by Suricata version, and enabling `drop` actions in inline mode should follow lab and staged testing.

**Example: minimal Modbus/TCP function-code filter (illustrative, not production DPI)**

The Modbus/TCP application data unit begins with a 7-byte header (transaction ID, protocol ID, length, unit ID) followed by a function code. This function checks structure and function-code policy for a single complete frame.

```python
import struct

READ_FCS = {1, 2, 3, 4}
WRITE_FCS = {5, 6, 15, 16}

def inspect_modbus(frame: bytes, allow_write: bool):
    if len(frame) < 8:
        return "drop", "short frame"
    tid, pid, length, unit, fc = struct.unpack(">HHHBB", frame[:8])
    if pid != 0:
        return "drop", "non-zero protocol id"
    if length != len(frame) - 6:
        return "drop", "length mismatch"
    if fc in READ_FCS:
        return "allow", f"read fc={fc}"
    if fc in WRITE_FCS:
        if allow_write:
            return "allow", f"write fc={fc}"
        return "drop", f"write fc={fc} not permitted"
    return "drop", f"fc={fc} not in allow-list"

read  = bytes.fromhex("00010000000601030000000A")  # read 10 holding registers
write = bytes.fromhex("00020000000601060064002A")  # write register 100 = 42
diag  = bytes.fromhex("000300000006010800010000")  # diagnostics

for name, frame, aw in [("read", read, False),
                        ("write from SCADA", write, False),
                        ("write from EWS", write, True),
                        ("diagnostics", diag, True)]:
    print(name, inspect_modbus(frame, aw))
```

**Output**

```text
read ('allow', 'read fc=3')
write from SCADA ('drop', 'write fc=6 not permitted')
write from EWS ('allow', 'write fc=6')
diagnostics ('drop', 'fc=8 not in allow-list')
```

A real DPI engine must also reassemble TCP streams, handle multiple frames in one segment or one frame across several segments, validate lengths per function code, and track state; this sketch shows only the decision logic.

### Performance and Latency

Each inline device adds delay. A first-order estimate per direction is:

$$\Delta = T_{ser} + T_{proc}, \qquad T_{ser} = \frac{8L}{R}$$

where $L$ is the frame size in bytes, $R$ the link rate in bits per second, and $T_{proc}$ the device's processing time (which depends on the product and the enabled inspection features). For a 128-byte frame on a 100 Mbit/s link, $T_{ser} = \frac{8 \times 128}{10^8} = 10.24\ \mu s$. If $T_{proc}$ were an assumed 100 µs, $\Delta \approx 110\ \mu s$ per direction. The key requirement is that the control loop remain within its allowed time, including worst-case jitter:

$$T_{loop} + \Delta_{total} \le T_{limit}$$

Practical points:

- OT traffic is dominated by **small packets at high rates**, so check throughput in packets per second with the actual DPI profile enabled, not only the headline Mbit/s figure.
- Ask for **latency and jitter** measurements under realistic load rather than relying on datasheet averages.
- Time-critical real-time Ethernet traffic may not be suitable for inline inspection; protect it with segmentation and physical or Layer 2 controls instead.

### Encrypted Traffic and the Limits of DPI

- **Encrypted protocols** (TLS-based services, OPC UA in sign-and-encrypt mode, CIP Security, IPsec tunnels) hide payloads from the firewall, so command-level policy is not possible on those flows.
- **Options**: enforce on endpoint identity and certificates; use protocol modes that sign but do not encrypt where confidentiality is not required and inspection is valuable (a trade-off with eavesdropping risk); terminate and inspect at a trusted gateway or proxy where the architecture allows; or fall back to flow-metadata monitoring.
- **TLS interception** is common in enterprise IT but rarely applicable to controllers, and may be unsupported by the devices themselves.
- **Evasion**: attackers can use fragmentation, unusual segmentation, or protocol quirks; normalization and stream reassembly in the firewall reduce this risk but vary in quality between products.
- **Authorized-but-malicious activity**: DPI cannot distinguish a valid write from a malicious one if both come from an authorized engineering workstation with permitted function codes; this is why host hardening, identity controls, and monitoring remain necessary.

### Operational Management

- **Change control**: all rule changes tied to tickets, reviewed by both OT and security staff, with a tested rollback.
- **Configuration backup** and version history for every firewall, stored off-device.
- **Staged enforcement**: alert-only, then drop for the highest-confidence rules, then broaden.
- **Testing**: use a lab or digital replica and replay captured traffic (for example with packet-replay tools) to verify that rules allow legitimate flows and block unwanted ones.
- **High availability**: redundant pairs with state synchronization, or hardware bypass relays, with the fail-open versus fail-closed behavior decided per boundary together with operations and safety.
- **Management plane security**: dedicated out-of-band management network, role-based access, MFA where supported, encrypted management protocols, and no default credentials.
- **Patching the firewall itself**: firewalls are software and have vulnerabilities; track vendor advisories and plan patch windows.
- **Monitoring**: forward logs by syslog to a SIEM, synchronize time, and route alerts to staff who understand the process.

### Selection Checklist

| Area | Questions to ask |
| --- | --- |
| Environment | Temperature, mounting, power, hazardous-area or sector certifications needed? |
| Protocol coverage | Which protocols and which commands per protocol can be parsed and filtered? Is custom protocol support possible? |
| Performance | Throughput in packets per second with DPI on; latency and jitter under load? |
| Deployment modes | Routed, transparent, VLAN-aware, multicast handling, spanning-tree pass-through? |
| Resilience | HA options, bypass relays, fail-open or fail-closed configuration, hitless failover? |
| Management | Central management, role-based access, configuration versioning, offline editing, learning mode? |
| Logging and integration | Syslog and SIEM formats, SNMP, API access? |
| Secure development | Evidence of a secure development lifecycle and component-level security assessment (ISA/IEC 62443-4-1 and 62443-4-2 are relevant references)? |
| Lifecycle | Support period, patch cadence, vulnerability disclosure process, spare-part availability? |
| Usability | Can control engineers read and troubleshoot the policy? |

### Standards and Guidance

- **NIST SP 800-82 Rev. 3** covers firewalls, DMZ design, and boundary protection for OT.
- **NIST SP 800-41 Rev. 1** provides general guidance on firewalls and firewall policy.
- **NIST SP 800-53 Rev. 5** boundary protection (SC-7) and information flow enforcement (AC-4) controls underpin firewall policy.
- **ISA/IEC 62443-3-3** includes zone boundary protection requirements; **62443-4-2** defines component security requirements relevant to device selection.

### Worked Example: Pumping Station Cell

**Scenario.** A cell of three PLCs controls pumps. A SCADA server polls the PLCs, an engineering workstation downloads logic, and a time server provides NTP. An existing flat network cannot be readdressed.

**Design decisions**

1. Insert a **transparent industrial firewall** between the cell switch and the uplink so no IP changes are needed.
2. Apply the rule table shown earlier: read-only profile for SCADA, write profile only for the engineering workstation, deny everything else.
3. Deploy **passive IDS** on a SPAN port first for two weeks to baseline traffic, then enable enforcement for high-confidence rules.
4. Configure **bypass relay** behavior as fail-open for this low-hazard cell, with a monitored alarm on bypass activation. [Inference] A higher-consequence cell might choose differently, which is why this is a documented decision per boundary.
5. Forward logs to a SIEM, with writes and denies logged.

**Output**

| Event | Result |
| --- | --- |
| SCADA polls with read function codes | Allowed, not logged |
| Engineering write from the approved workstation | Allowed, logged |
| Write attempt from the SCADA server | Dropped, logged and alerted |
| Diagnostic function code from an unknown host | Dropped, logged and alerted |
| Firewall failure | Bypass activates, alarm raised to operations |

### Common Pitfalls

- Enabling blocking DPI before baselining, which drops legitimate traffic and halts processes.
- Accepting auto-learned policy without review and permanently allowing rogue traffic observed during learning.
- Session idle timeouts that silently drop long-lived control connections.
- Inline devices with no defined failure mode, no bypass, and no redundancy.
- Assuming DPI covers a protocol or version because the datasheet lists it; verify with the actual devices.
- Ignoring encrypted flows, so the firewall gives a false sense of command-level control.
- Leaving the firewall management interface reachable from user networks or with default credentials.
- Over-logging routine polling, burying the security-relevant events.
- Stateful devices on redundant, asymmetric paths without state synchronization.
- Treating the firewall as the entire security design.

**Conclusion**

Industrial firewalls with deep packet inspection let OT defenders enforce policy at the level of industrial commands, turning protocols that trust every sender into conduits with explicit read/write boundaries. Their effectiveness depends on correct placement, careful baselining, protocol coverage that matches the actual devices, realistic performance validation, and a deliberately chosen failure mode. DPI is strongest as one layer within segmentation, host hardening, identity control, monitoring, and tested recovery.

**Related Topics**

- Network segmentation, zones, and conduits
- Industrial intrusion detection systems and passive monitoring
- OT protocol security (Modbus, DNP3, CIP, OPC UA, IEC 60870-5-104, IEC 61850)
- Unidirectional gateways and data diodes
- Industrial DMZ architecture
- Secure remote access for OT
- ISA/IEC 62443-4-2 component security requirements
- Firewall high availability and bypass design
- Encrypted industrial protocols and CIP Security
- Firewall rule lifecycle management and auditing