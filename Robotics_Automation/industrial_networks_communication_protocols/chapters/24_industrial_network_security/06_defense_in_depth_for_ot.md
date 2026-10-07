## Defense in Depth for OT


### Overview

**Defense in depth** is a security strategy that places multiple, independent, complementary protections between an adversary and a critical asset, so that the failure or bypass of any single control does not lead to compromise. The idea comes from military doctrine. In **operational technology (OT)**, the programmable systems that monitor and control physical processes (PLCs, RTUs, DCS, SCADA servers, HMIs, safety systems), it is not just good practice but a practical necessity:

- Field devices often run for 15–30 years, so many cannot be patched, replaced, or given modern security features.
- Many industrial protocols (for example Modbus/TCP) have no native authentication or encryption.
- Availability and safety constraints rule out many conventional IT techniques, such as aggressive scanning, frequent reboots, and endpoint agents on controllers.
- A successful attack can cause physical consequences: injury, environmental release, equipment damage, or loss of essential services.

Because any single layer in an OT environment will have gaps, the design goal is a stack of layers whose gaps do not line up.

**Key Points**

- Layers must be **independent**: different mechanisms, different failure modes, ideally different administrators and credentials.
- Defense in depth combines **prevention, detection, and response/recovery**; prevention alone is not depth.
- The innermost layer in OT is **engineering and safety design** that does not depend on the network at all (hardwired interlocks, mechanical relief devices).
- Every control must be evaluated for its **operational side effects**. A control that can stop a process is itself a risk.
- Compensating controls are expected, not exceptional, for legacy equipment.

### Core Principles

| Principle | Meaning in OT |
| --- | --- |
| Layered, independent controls | No single control (firewall, antivirus, password) is relied on alone |
| Diversity | Mix vendors, technologies, and control types so one flaw does not defeat several layers |
| Least privilege and least functionality | Accounts, network paths, protocol functions, and device services limited to what the process needs |
| Assume breach | Design so an attacker already inside a zone is slowed, detected, and contained |
| Fail safe and fail secure | Define per-system whether a failure should keep operating, stop, or isolate, in agreement with operations and safety |
| No single point of failure | Redundant paths, devices, backups, and personnel for critical functions |
| Observe | Visibility (asset inventory, traffic baselines, logs) underpins every other layer |
| Safety first | Security measures are validated against safety and availability requirements before deployment |

**Why independence matters (the math).** If a threat must defeat $n$ layers and layer $i$ is bypassed with probability $p_i$, an idealized estimate of the probability of full compromise is:

$$P_{breach} = \prod_{i=1}^{n} p_i$$

Three layers each with $p_i = 0.1$ would give $P_{breach} = 0.001$. This holds only if layers fail independently. **Common-cause failures** invalidate it: a single shared administrator password, a flat network that lets one foothold reach everything, or one vendor remote-access tool trusted by every zone collapses several "layers" into one. Treat the product above as an upper bound on benefit, not a prediction.

### The Layered Model

The layers below are a common synthesis of guidance from NIST SP 800-82, ISA/IEC 62443, and CISA's industrial control system defense-in-depth recommended practices. Names and groupings vary between sources.

| # | Layer | Primary purpose |
| --- | --- | --- |
| 1 | Governance, people, and vendors | Policy, roles, training, third-party management |
| 2 | Physical security | Prevent hands-on access to equipment and ports |
| 3 | Network architecture and segmentation | Limit lateral movement; define zones and conduits |
| 4 | Boundary protection and DMZ | Control and inspect traffic between zones |
| 5 | Host and device hardening | Reduce attack surface of workstations, servers, controllers |
| 6 | Application, protocol, and data protection | Authenticity and integrity of commands, logic, and data |
| 7 | Identity and access management | Strong, accountable, least-privilege access |
| 8 | Monitoring and detection | Find intrusions and anomalies early |
| 9 | Incident response and recovery | Contain, restore, and learn |
| 10 | Process and safety engineering | Physical limits that hold even if every cyber layer fails |

Layers 7–9 cut across the others rather than nest inside them, which the diagram below reflects.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 470" width="640" height="470" role="img">
<title>Defense in Depth Layers for OT (svg_diagram)</title>
<rect x="0" y="0" width="640" height="470" fill="#ffffff" />
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Defense in Depth Layers for OT (svg_diagram)</text>
<rect x="20" y="36" width="600" height="388" rx="14" fill="#e3f2fd" stroke="#2b5d8a" />
<text x="320" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Governance, people, and vendor management</text>
<rect x="48" y="72" width="544" height="316" rx="12" fill="#e8f5e9" stroke="#2e7d32" />
<text x="320" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Physical security</text>
<rect x="76" y="108" width="488" height="244" rx="10" fill="#fff8e1" stroke="#b9770e" />
<text x="320" y="130" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Network segmentation, boundaries, and DMZ</text>
<rect x="104" y="144" width="432" height="172" rx="8" fill="#fce4ec" stroke="#ad1457" />
<text x="320" y="166" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Host, application, and protocol hardening</text>
<rect x="132" y="180" width="376" height="100" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="320" y="214" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Process and safety engineering</text>
<text x="320" y="236" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Hardwired interlocks, relief devices, SIS</text>
<text x="320" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Controllers and field devices</text>
<text x="320" y="448" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Cross-cutting: identity and access, monitoring and detection, response and recovery</text>
</svg>

### Layer 1: Governance, People, and Vendors

- **Policy and roles**: OT-specific security policy, named owners for each zone, and clear authority over safety-critical changes.
- **Cross-functional ownership**: engineering, operations, safety, and IT security jointly decide controls.
- **Training**: operators recognize abnormal behavior; engineers practice secure project-file and removable-media handling.
- **Third-party management**: contractual security requirements for integrators and vendors, supervised and time-limited remote access, and review of vendor-supplied laptops and tools before they touch the process network.
- **Asset inventory and configuration baselines**: the prerequisite for every other layer; you cannot segment or monitor what you have not identified.

### Layer 2: Physical Security

Many OT attacks, and many accidents, begin with physical access.

- Fencing, locked control rooms, locked field cabinets, and key control with access logging.
- Disable or physically block unused switch ports and USB ports on HMIs and engineering workstations.
- Keep PLC mode keys or switches in the **RUN** position during operation where the device supports a RUN/PROGRAM/REMOTE selector, and control who can change it.
- Tamper detection on remote cabinets and substations.
- Controlled removable media: scanned, labeled, and used only through a designated kiosk or sheep-dip station.

### Layer 3: Network Architecture and Segmentation

**Zones and conduits** (terminology from ISA/IEC 62443): a *zone* is a group of assets with common security requirements; a *conduit* is the controlled communication path between zones. The **Purdue-style reference model** is a widely used layering that places enterprise IT at the top, an industrial DMZ beneath it, then site operations, supervisory control, basic control (PLCs), and the physical process at the bottom.

Design practices:

- **No direct IT-to-OT sessions**: traffic terminates in an industrial DMZ.
- **No dual-homed hosts** bridging IT and OT networks.
- **Cell/area zoning** within OT, so a compromised line cannot reach every other line.
- **Separate safety network** for safety instrumented systems.
- **Unidirectional gateways (data diodes)** where data must leave but commands must never enter.
- **Layer 2 hygiene**: port security, BPDU guard, storm control, disabled unused ports, and VLAN pruning.
- **Redundancy-aware design**: industrial ring and redundancy protocols (RSTP, MRP, PRP/HSR) are availability features, so any security addition must be tested against them.

**Example: access-port hardening (Cisco IOS-style; syntax varies by vendor and version)**

```text
interface GigabitEthernet1/0/12
 description PLC-DOSE-01
 switchport mode access
 switchport access vlan 120
 switchport port-security
 switchport port-security maximum 1
 switchport port-security mac-address sticky
 switchport port-security violation restrict
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 1.00
 no cdp enable
!
interface range GigabitEthernet1/0/20-24
 description UNUSED
 switchport access vlan 999
 shutdown
```

`violation restrict` logs and drops offending frames rather than err-disabling the port. For a controller link, err-disabling could itself cause an outage, so choosing the violation mode is an operational decision.

### Layer 4: Boundary Protection and the Industrial DMZ

- **Default-deny firewalls** at every zone boundary with explicit source, destination, port, and direction allow-lists.
- **Industrial DMZ** hosting historian replicas, patch and antivirus staging, file-transfer brokers, and the remote-access gateway. Data is pulled or pushed through the DMZ and sessions are broken there.
- **Protocol-aware inspection** where supported, to restrict not only ports but industrial function codes (for example allowing Modbus reads from SCADA but writes only from the engineering workstation).
- **Rule hygiene**: periodic review, ticket-linked changes, removal of any-any rules, and documented business justification per conduit.

**Example: Suricata rule flagging Modbus writes from non-engineering hosts**

```text
alert modbus !$ENG_WS any -> $PLC_NET any (msg:"OT Modbus write from non-engineering source"; modbus: access write; flow:established,to_server; classtype:policy-violation; sid:9000001; rev:1;)
```

This requires the Modbus application-layer parser to be enabled in the sensor configuration and the `ENG_WS` and `PLC_NET` variables to be defined. Keyword support and behavior vary by Suricata version. In inline IPS mode the `alert` action can be changed to `drop`, but test it in a lab first, because dropping legitimate control traffic is an operational hazard.

### Layer 5: Host and Device Hardening

- **Application allow-listing** on HMIs, engineering workstations, and servers. It suits static OT hosts better than signature-based antivirus alone.
- **Remove or disable** unused services, accounts, and software; turn off embedded web servers and other services on controllers that are not needed.
- **Patching with discipline**: vendor-qualified patches, tested on staging hardware or a simulator, applied in planned outage windows. Where patching is infeasible, apply compensating controls (segmentation, monitoring, virtual patching through a protocol-aware firewall).
- **Secure configuration baselines** and drift detection for Windows/Linux hosts and network devices.
- **Legacy and unsupported systems**: isolate in tightly controlled zones, restrict to required peers only, and monitor intensively.
- **Backups**: offline, versioned copies of controller logic, HMI projects, and device configurations, plus golden images for rebuilds.

### Layer 6: Application, Protocol, and Data Protection

- Prefer protocols and modes with authentication and integrity: **OPC UA** with signing and encryption, **DNP3 Secure Authentication**, **IEC 62351** for power-system protocols, or TLS-protected variants where available.
- For protocols that lack security (Modbus/TCP and many legacy serial-over-IP links), compensate through segmentation, allow-listed peers, function-code filtering, and encrypted tunnels at zone boundaries where latency allows.
- **Controller protections**: password or access-control settings on PLCs, restricted download rights, and integrity checking of logic and firmware (signed firmware where the vendor supports it).
- **Project and logic integrity**: compare running logic against a trusted baseline on a schedule.
- **Data flow control**: only the process data that consumers need leaves the OT network.

### Layer 7: Identity and Access Management

- **Unique, attributable accounts** wherever the platform allows; where shared operator accounts are unavoidable, wrap them with physical control, session logging, and rotation.
- **Role-based access** matching operator, engineer, and maintainer duties.
- **Multifactor authentication** for remote access and at the DMZ/jump host, since field devices often cannot host MFA.
- **Separate identity domains**: avoid trusting corporate IT credentials inside OT; where a directory is used in OT, host it within OT and limit trusts.
- **Privileged access management**: vaulted credentials, time-boxed approval for vendor accounts, and automatic revocation.
- **Break-glass access** that works during an incident or IT outage and does not block emergency operator action, with strict logging and after-the-fact review.

### Layer 8: Monitoring and Detection

- **Passive asset discovery and traffic monitoring** through TAPs or SPAN ports; avoid active probing of sensitive devices.
- **Baselining** of normal communication pairs, protocols, and function codes; alert on new talkers, new commands, firmware downloads, and mode changes.
- **Industrial-protocol-aware IDS** plus conventional host and network logging.
- **Centralized logging** with accurate time synchronization (NTP or PTP as appropriate), forwarded through the DMZ to a SIEM.
- **Integrated triage**: alerts reviewed jointly by security and operations so that a detection can be tied to process context.
- **Deception and canaries** (for example decoy HMIs) are optional additions in mature programs.

### Layer 9: Incident Response and Recovery

- **OT-specific playbooks** with decision authority, safe-shutdown criteria, and a manual-operations fallback.
- **Containment options** designed in advance: pre-approved firewall rules to sever the IT/OT conduit, ability to isolate a single zone, and criteria for when to do it.
- **Recovery assets**: offline backups, spare controllers and network gear, documented restoration order, and tested rebuild procedures.
- **Exercises**: tabletop and, where safe, technical drills involving operators, engineers, and IT.
- **Evidence handling** that coexists with the urgency of restoring production.

### Layer 10: Process and Safety Engineering

The last layer does not depend on software behaving correctly:

- **Hardwired interlocks**, mechanical relief valves, rupture discs, physical limit switches, and overspeed trips.
- **Safety instrumented systems (SIS)**: independent controllers that drive the process to a safe state. Keep them on a separate network, keep engineering access to them tightly controlled, and do not assume that independence equals cyber-immunity; malware has targeted safety controllers in the past.
- **Cyber-informed engineering**: consider cyber failure modes at design time and reduce reliance on digital controls for the highest-consequence hazards.
- **Manual operability**: operators can run or safely stop the process if automation or networks are lost.

### Mapping Layers to ISA/IEC 62443 Foundational Requirements

ISA/IEC 62443 defines seven foundational requirements (FRs) and four security levels (SL 1–4) used to specify the strength of protection per zone.

| Foundational requirement | Layers most involved |
| --- | --- |
| FR1 Identification and authentication control | 7, 6 |
| FR2 Use control | 7, 5, 6 |
| FR3 System integrity | 5, 6, 2 |
| FR4 Data confidentiality | 6, 3 |
| FR5 Restricted data flow | 3, 4 |
| FR6 Timely response to events | 8, 9 |
| FR7 Resource availability | 3, 5, 9, 10 |

### Attack-Path View

Defense in depth is easiest to evaluate by walking a plausible attack chain and checking that every hop meets at least one preventive and one detective control.

```mermaid
flowchart TD
    A["Phishing of corporate user"] -->|"Email filtering, awareness training"| B["Foothold on IT workstation"]
    B -->|"IT to DMZ firewall allow-list, MFA"| C["Pivot toward industrial DMZ"]
    C -->|"DMZ to OT firewall, jump host controls"| D["Reach engineering workstation"]
    D -->|"Application allow-listing, PAM, logging"| E["Attempt PLC logic change"]
    E -->|"Key switch in RUN, logic integrity checks"| F["Process manipulation attempt"]
    F -->|"Interlocks, relief devices, SIS"| G["Safe state maintained"]
    B -.-> M["Detection: IDS, SIEM, honeypots"]
    C -.-> M
    D -.-> M
    E -.-> M
    M --> R["Response: isolate conduit, switch to manual"]
```

**Example: control coverage per hop**

| Attack step | Preventive layers | Detective layers |
| --- | --- | --- |
| Phishing to IT foothold | Governance (training), host hardening on IT | Email and endpoint telemetry |
| Pivot to DMZ | Boundary firewall allow-list, MFA | Firewall deny logs, IDS |
| Reach engineering workstation | DMZ/OT firewall, jump host, least privilege | Session recording, new-talker alerts |
| Modify PLC logic | Allow-listing, controller access settings, RUN key position | Logic-integrity comparison, engineering-protocol alerts |
| Manipulate the process | Interlocks, SIS, operating limits | Process anomaly alarms, operator vigilance |

### Constraints and Compensating Controls

| Constraint | Typical compensating approach |
| --- | --- |
| Unpatchable PLC firmware | Isolate in its own zone; allow-list peers; filter function codes; monitor passively |
| Unsupported operating system on HMI | Dedicated zone, application allow-listing, no internet or email, tight USB control |
| Vendor-managed black-box device | Contractual security terms, brokered remote access, traffic monitoring |
| Device without authentication | Network-level identity (allow-listed sources), physical access control, encrypted tunnels at boundaries |
| Wireless links | Strong encryption and authentication, dedicated segment, rogue-device detection |
| Real-time latency limits | Out-of-band or passive controls rather than inline inspection on time-critical links |
| Shared operator accounts | Physical access control, session logging, rotation, role-limited functions |

### Implementation Roadmap

A practical sequencing, which is a common approach rather than a fixed standard:

1. **Visibility**: inventory assets and map communication flows passively; identify remote-access paths and IT/OT interconnects.
2. **Quick risk reduction**: remove unnecessary internet exposure, change default credentials, close unused ports, enforce MFA on remote access, and secure removable media handling.
3. **Segmentation**: deploy the industrial DMZ and boundary firewalls with default-deny, then subdivide OT into zones.
4. **Hardening and protection**: application allow-listing, configuration baselines, secure protocol options, and backups of all logic and configurations.
5. **Monitoring**: passive IDS, log forwarding, baselines, and joint operations/security triage.
6. **Response and resilience**: playbooks, exercises, spares, and tested recovery.
7. **Continuous improvement**: periodic rule reviews, risk reassessment after changes, and measurement.

### Measuring Effectiveness

Representative metrics:

- **Asset coverage**: $C = \frac{N_{inventoried}}{N_{total\ estimated}}$, the share of OT assets in the inventory.
- Percentage of remote sessions going through the jump host with MFA.
- Number of any-any or undocumented firewall rules.
- Percentage of critical devices with a verified, restorable offline backup.
- Mean time to detect and mean time to contain simulated or real incidents.
- Count of unmanaged connections between IT and OT found during reviews.

**Example: sensitivity of layered defenses**

This script uses illustrative, assumed bypass probabilities and the independence assumption from the product formula above to show how much each layer contributes.

```python
from math import prod

# Illustrative bypass probabilities (assumed, not measured)
layers = {
    "boundary_firewall": 0.30,
    "zone_segmentation": 0.20,
    "host_allowlisting": 0.25,
    "credential_controls": 0.40,
}

full = prod(layers.values())
print(f"all layers: {full:.4f}")

for name in layers:
    p = prod(v for k, v in layers.items() if k != name)
    print(f"without {name}: {p:.4f} ({p / full:.1f}x)")
```

**Output**

```text
all layers: 0.0060
without boundary_firewall: 0.0200 (3.3x)
without zone_segmentation: 0.0300 (5.0x)
without host_allowlisting: 0.0240 (4.0x)
without credential_controls: 0.0150 (2.5x)
```

[Inference] Real layers are rarely independent, so actual risk reduction is smaller than this idealized model suggests; the exercise is useful for comparing the relative value of layers, not for forecasting breach probability.

### Common Pitfalls

- Counting several controls that share one failure mode (one credential store, one management network, one vendor) as separate layers.
- Deploying inline security tools that add latency or become a single point of failure on time-critical control paths.
- Building a perimeter and ignoring detection and recovery, leaving no way to notice or survive a breach.
- Leaving permanent vendor or modem access paths that bypass the DMZ.
- Treating the safety system as outside the cyber scope.
- Applying IT lockout, auto-patch, or scanning policies to OT hosts without operational testing.
- Documenting zones and rules once and never revalidating them as the plant changes.
- Neglecting physical security of remote sites and cabinets.

**Conclusion**

Defense in depth for OT stacks policy, physical, network, host, protocol, identity, monitoring, response, and process-engineering protections so that no single failure exposes the process. Its value depends on genuine independence between layers, on compensating controls where devices cannot protect themselves, and on a safety-engineering core that remains sound even when every cyber layer fails. Implementation should be incremental, validated against operational and safety requirements, and measured over time.

**Related Topics**

- Network segmentation, zones, and conduits in ISA/IEC 62443
- Industrial DMZ design patterns
- Unidirectional gateways and data diodes
- Industrial protocol security (OPC UA, DNP3 Secure Authentication, IEC 62351)
- Passive OT network monitoring and anomaly detection
- Secure remote access and privileged access management for OT
- Application allow-listing and OT host hardening
- OT incident response and recovery planning
- Safety instrumented systems and cyber-informed engineering
- Asset inventory and configuration management for OT