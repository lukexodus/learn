## Threat Modeling for Industrial Networks


### Overview

**Threat modeling** is a structured, repeatable method for identifying what must be protected, who or what could attack it, how an attack could succeed, how severe the consequences would be, and which controls reduce risk to an acceptable level. In industrial networks the "what must be protected" is ultimately a **physical process**, so threat modeling here extends the IT practice with process safety, availability and determinism constraints, long asset lifecycles, and protocols that often lack built-in security.

A threat model is a working analysis artifact. It links the system's architecture (assets, data flows, trust boundaries) to adversary behavior and to prioritized mitigations, and it is revisited whenever the architecture, threat environment, or process changes.

**Key Points**

- Start from **consequences** (injury, environmental release, equipment damage, loss of production) and work back to cyber causes. Starting from vulnerabilities alone produces long lists with no prioritization.
- A usable model needs four inputs: an accurate architecture (data flow diagrams with trust boundaries), an asset and process-criticality view, a realistic adversary profile, and a consistent scoring method.
- **STRIDE** is the most common per-element enumeration method. **Attack trees** and attack graphs quantify and compare paths. **MITRE ATT&CK for ICS** supplies a shared vocabulary of adversary behavior. Used together they complement each other.
- Safety analysis (HAZOP, LOPA, bow-tie) and security analysis must be integrated. A cyber attack can defeat several protection layers at once, which breaks the independence assumption that safety calculations rely on.
- ISA/IEC 62443-3-2 embeds threat and risk assessment into the partitioning of the system into **zones and conduits**, and it sets target security levels per zone.
- Threat modeling is only valuable if its outputs drive decisions: architecture changes, control selection, monitoring use cases, procurement requirements, and test plans.
- Threat models decay. Define change triggers (management of change, new remote access, new vendor, new advisory, incident lessons) and review on a schedule.

### Why Industrial Threat Modeling Differs

| Dimension | Enterprise IT emphasis | Industrial emphasis |
| --- | --- | --- |
| Primary asset | Data | Physical process, safety function, production continuity |
| Worst-case impact | Data breach, fraud | Injury, environmental harm, equipment destruction |
| Priority order | Confidentiality, integrity, availability | Safety and availability first, then integrity, then confidentiality |
| Protocol security | Typically authenticated and encrypted | Often unauthenticated and cleartext, with optional security extensions |
| Asset lifespan | Short, easily replaced | Decades, with patching constrained by outages and vendor validation |
| Testing | Active scanning is routine | Active probing can disrupt controllers, so passive methods and lab replicas are preferred |
| Stakeholders | Security, IT | Operations, process, control, safety, maintenance, IT, vendors |
| Threat actors | Broad | Same plus actors who understand processes (state-linked groups, insiders, contractors) |

**Refresher: Purdue Reference Model.** A layered model that groups industrial assets by function: Level 0 (sensors and actuators), Level 1 (controllers such as PLCs), Level 2 (supervisory control: HMIs and engineering workstations), Level 3 (site operations), Level 3.5 (industrial DMZ), and Levels 4 and 5 (enterprise IT). It provides a convenient vocabulary for placing assets and trust boundaries in a data flow diagram.

**Refresher: zones and conduits.** From ISA/IEC 62443, a *zone* is a grouping of assets that share security requirements, and a *conduit* is the controlled communication path between zones. Zones and conduits are the natural decomposition units for industrial threat models.

**Refresher: safety instrumented system (SIS).** An independent controller layer that detects hazardous process conditions and drives the process to a safe state. Compromise of an SIS removes the last automated barrier before a physical accident.

### Core Concepts and Vocabulary

| Term | Meaning |
| --- | --- |
| Asset | Anything of value: a controller, a logic program, a setpoint, a process, an operator's view of the process |
| Threat | A potential cause of an unwanted event (an actor, an action, or a condition) |
| Threat actor | An entity with intent and capability, such as a state-linked group, criminal group, hacktivist, insider, or careless contractor |
| Vulnerability | A weakness that a threat can exploit (design, implementation, configuration, or procedural) |
| Attack vector and attack path | The route and the sequence of steps an adversary uses to reach a goal |
| Trust boundary | A line across which data or control passes between zones with different trust levels |
| Attack surface | The sum of exposed interfaces, services, accounts, and physical access points |
| Consequence | The effect on safety, environment, production, finances, compliance, or reputation |
| Risk | Combination of likelihood and consequence |
| Residual risk | Risk remaining after controls are applied |
| Security level (SL) | In ISA/IEC 62443, a measure of the strength of protection against a class of attacker (target, capability, and achieved variants) |

### Threat Modeling Process

```mermaid
flowchart TD
    A[1. Scope and Objectives: system under consideration, safety and business goals] --> B[2. Gather Inputs: network diagrams, asset inventory, data flows, process hazards]
    B --> C[3. Decompose: zones, conduits, data flow diagrams, trust boundaries]
    C --> D[4. Profile Adversaries: actors, motivation, capability, access]
    D --> E[5. Enumerate Threats: STRIDE per element, ATT&CK for ICS mapping]
    E --> F[6. Analyze Attack Paths: attack trees and graphs]
    F --> G[7. Assess Risk: likelihood x consequence including safety impact]
    G --> H[8. Select Mitigations: architecture, controls, monitoring, procedures, target security level]
    H --> I[9. Validate: tabletop, lab testing, detection coverage review]
    I --> J{Residual risk acceptable?}
    J -- No --> H
    J -- Yes --> K[10. Document, Approve, and Schedule Review]
    K --> L[Change triggers: MOC, new access, new advisory, incident]
    L --> B
```

#### Step-by-Step

1. **Define scope and objectives.** Name the *system under consideration* (SUC): which process, which networks, which interfaces. State the questions the model must answer (for example, "can a remote vendor session alter chemical dosing?").
2. **Gather inputs.** Collect network diagrams, asset inventory, protocol and data flow information, remote access arrangements, process hazard analyses, and prior incident or advisory data. Where documentation is incomplete, use passive observation to fill gaps.
3. **Decompose the system.** Draw data flow diagrams (DFDs) with processes, data stores, external entities, data flows, and trust boundaries. Partition assets into candidate zones and conduits.
4. **Profile adversaries.** Define a small set of credible actors with capability and access assumptions. Tie capability to a target security level where using ISA/IEC 62443.
5. **Enumerate threats.** Apply STRIDE to each DFD element, then map to ATT&CK for ICS techniques and to industrial-specific scenarios (loss of view, loss of control, manipulation of control, loss of safety).
6. **Analyze attack paths.** Build attack trees or graphs for the highest-consequence goals and identify the cheapest, likeliest, and least detectable paths.
7. **Assess risk.** Score likelihood and consequence, with consequences expressed in safety, environmental, and production terms.
8. **Select mitigations.** Prefer architectural controls (segmentation, removal of exposure, independence of safety systems) over bolt-on controls, then add authentication, hardening, monitoring, and procedures.
9. **Validate.** Walk through scenarios in a tabletop exercise, test controls in a lab replica, and check that monitoring would detect each key technique.
10. **Document and maintain.** Record assumptions, decisions, and accepted risks with owners and review dates.

### Decomposition: Data Flow Diagrams and Trust Boundaries

A DFD uses four element types plus trust boundaries:

| Element | Industrial examples |
| --- | --- |
| External entity | Remote vendor engineer, corporate user, regulator reporting system, maintenance laptop |
| Process | HMI application, PLC runtime, engineering software, historian service, gateway |
| Data store | Historian database, PLC project file, backup repository, configuration database |
| Data flow | Modbus/TCP read and write, CIP implicit I/O, OPC UA subscription, program download, RDP session |
| Trust boundary | IT/OT boundary, industrial DMZ, remote access entry, SIS isolation, wireless link, removable media interface, cloud connection |

Typical industrial trust boundaries worth drawing explicitly:

- Enterprise IT to the industrial DMZ, and the DMZ to the control network.
- Vendor and third-party remote access entry points.
- Engineering workstations and portable laptops moving between networks.
- The SIS and any logical or physical link to the basic control system.
- Wireless and radio links, including telemetry.
- Cloud, IIoT, and remote analytics connections.
- Removable media and file-transfer paths.
- Physical access boundaries (cabinets, junction boxes, unmanned remote sites).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 910 475" width="910" height="475" role="img" aria-labelledby="dfdt">
<title id="dfdt">Data Flow Diagram with Trust Boundaries for a Water Treatment Dosing System (svg_diagram)</title>
<text x="455" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222">DFD with Trust Boundaries: Dosing System (svg_diagram)</text>
<rect x="15" y="40" width="175" height="280" rx="6" fill="#fef2f2" stroke="#b91c1c" stroke-width="2" stroke-dasharray="7,5" />
<text x="102" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#7f1d1d">Untrusted / Enterprise</text>
<rect x="30" y="80" width="145" height="55" rx="5" fill="#ffffff" stroke="#555" />
<text x="102" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Remote Vendor</text>
<text x="102" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444">(external entity)</text>
<rect x="30" y="170" width="145" height="55" rx="5" fill="#ffffff" stroke="#555" />
<text x="102" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Corporate User</text>
<text x="102" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444">(external entity)</text>
<rect x="225" y="40" width="190" height="280" rx="6" fill="#fffbeb" stroke="#b45309" stroke-width="2" stroke-dasharray="7,5" />
<text x="320" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#78350f">Industrial DMZ</text>
<rect x="240" y="80" width="160" height="55" rx="5" fill="#ffffff" stroke="#555" />
<text x="320" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Jump Host</text>
<text x="320" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444">(process)</text>
<rect x="240" y="170" width="160" height="55" rx="5" fill="#ffffff" stroke="#555" />
<text x="320" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Historian Replica</text>
<text x="320" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444">(data store)</text>
<rect x="450" y="40" width="270" height="280" rx="6" fill="#eff6ff" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="7,5" />
<text x="585" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1e3a8a">Control Zone (Levels 1 and 2)</text>
<rect x="465" y="75" width="110" height="50" rx="5" fill="#ffffff" stroke="#555" />
<text x="520" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Eng. Workstation</text>
<text x="520" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444">(process)</text>
<rect x="595" y="75" width="110" height="50" rx="5" fill="#ffffff" stroke="#555" />
<text x="650" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">HMI</text>
<text x="650" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444">(process)</text>
<rect x="530" y="200" width="120" height="55" rx="5" fill="#ffffff" stroke="#555" />
<text x="590" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">PLC</text>
<text x="590" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444">(process)</text>
<rect x="755" y="40" width="140" height="280" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="2" stroke-dasharray="7,5" />
<text x="825" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#14532d">Field Zone (Level 0)</text>
<rect x="768" y="170" width="115" height="75" rx="5" fill="#ffffff" stroke="#555" />
<text x="825" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Dosing Pump</text>
<text x="825" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">and Sensors</text>
<rect x="450" y="345" width="270" height="105" rx="6" fill="#f5f3ff" stroke="#6d28d9" stroke-width="2" stroke-dasharray="7,5" />
<text x="585" y="363" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#4c1d95">Safety Zone (SIS)</text>
<rect x="530" y="378" width="120" height="50" rx="5" fill="#ffffff" stroke="#555" />
<text x="590" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">SIS Logic Solver</text>
<text x="590" y="416" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444">(process)</text>
<text x="590" y="444" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444">No routable path from control zone</text>
<line x1="175" y1="107" x2="238" y2="107" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<text x="207" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">F1</text>
<line x1="175" y1="197" x2="238" y2="197" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<text x="207" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">F2</text>
<line x1="400" y1="104" x2="463" y2="100" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<text x="432" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">F3</text>
<line x1="530" y1="125" x2="570" y2="198" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<text x="542" y="166" text-anchor="end" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">F4</text>
<line x1="645" y1="125" x2="615" y2="198" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<text x="640" y="166" text-anchor="start" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">F5</text>
<line x1="650" y1="227" x2="766" y2="215" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<text x="708" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">F6</text>
<line x1="530" y1="227" x2="402" y2="205" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<text x="466" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">F7</text>

<text x="15" y="345" font-family="Arial, sans-serif" font-size="11" fill="#222">F1 VPN session | F2 HTTPS report access | F3 RDP to engineering station</text>

<text x="15" y="362" font-family="Arial, sans-serif" font-size="11" fill="#222">F4 Logic download to PLC | F5 HMI read/write (Modbus/TCP or CIP)</text>

<text x="15" y="379" font-family="Arial, sans-serif" font-size="11" fill="#222">F6 Field I/O to pump and sensors | F7 OPC UA publish to historian replica</text>

<text x="15" y="402" font-family="Arial, sans-serif" font-size="11" fill="#555">Dashed outlines are trust boundaries. Every flow that crosses one is a priority for threat enumeration.</text>

<text x="15" y="419" font-family="Arial, sans-serif" font-size="11" fill="#555">Flow numbering is for reference in the threat register.</text>

</svg>

### Threat Enumeration Methods

| Method | Core idea | Strengths | Limitations in OT |
| --- | --- | --- | --- |
| STRIDE (and STRIDE per element) | Apply six threat categories to each DFD element | Systematic, easy to teach, good coverage of design flaws | Does not capture safety or process consequences natively, so it must be extended |
| Attack trees and attack graphs | Decompose an attacker goal into AND/OR sub-goals | Quantifiable, reveals cheapest and likeliest paths | Labor intensive, probabilities are estimates |
| MITRE ATT&CK for ICS | Catalog of adversary tactics and techniques observed against industrial systems | Shared vocabulary, ties to detection and testing | Describes behavior, not your architecture, so it needs a system model to be useful |
| ICS Cyber Kill Chain | Two-stage model: IT intrusion, then ICS attack | Highlights that Stage 2 needs process knowledge | Coarse for per-component analysis |
| PASTA (Process for Attack Simulation and Threat Analysis) | Seven-stage risk-centric process combining business objectives, attack simulation, and analysis | Strong business and risk linkage | Heavyweight |
| STPA-Sec | Extension of Systems-Theoretic Process Analysis to security, analyzing unsafe control actions | Natural fit for control systems and safety-security integration | Requires training, less common in IT-centric teams |
| HAZOP and cyber-HAZOP | Guide-word review of process deviations, extended with cyber causes | Familiar to process engineers | Not designed for adversarial reasoning by default |
| Bow-tie analysis | Visualizes causes, a top event, barriers, and consequences | Communicates well with operations and safety staff | Barrier independence must be questioned under attack |
| OCTAVE and Trike | Organizational risk and requirements-driven models | Governance oriented | Less common in industrial practice |
| MITRE EMB3D | Threat model for embedded devices, mapping device properties to threats and mitigations | Useful for component-level analysis of controllers and gateways | Newer, so check current coverage |

[Inference: most mature industrial programs combine STRIDE for design review, attack trees for the top-priority goals, ATT&CK for ICS for detection and testing alignment, and a safety method for consequence analysis, though the exact mix varies by organization.]

### STRIDE for Industrial Systems

| Letter | Threat | Violated property | Industrial interpretation |
| --- | --- | --- | --- |
| S | Spoofing | Authenticity | Forged controller or HMI identity, rogue engineering station, spoofed device name or address, forged GOOSE or protocol messages |
| T | Tampering | Integrity | Modified setpoints, logic, firmware, configuration, or in-flight commands |
| R | Repudiation | Non-repudiation | Operator or vendor actions that cannot be attributed because of shared accounts or missing logs |
| I | Information disclosure | Confidentiality | Exposure of process recipes, network diagrams, credentials, project files, or protocol traffic |
| D | Denial of service | Availability | Flooding a controller, exhausting connection tables, ring disruption, jamming wireless, ransomware on HMIs |
| E | Elevation of privilege | Authorization | Moving from read access to write or program access, from operator to engineer, or from IT into OT |

STRIDE-per-element limits the categories to those that apply to each element type:

| Element type | Applicable STRIDE categories |
| --- | --- |
| External entity | S, R |
| Process | S, T, R, I, D, E |
| Data store | T, I, D (and R if the store holds logs) |
| Data flow | T, I, D |

**Extending STRIDE with consequence.** For each enumerated threat, add columns for process consequence class (loss of view, loss of control, manipulation of control, loss of safety, loss of availability), safety severity, and detectability. This extension turns a security checklist into an engineering risk input.

**Example**

A short script that enumerates candidate STRIDE threats per element for a small model:

```python
APPLICABLE = {
    "external_entity": "SR",
    "process": "STRIDE",
    "data_store": "TID",
    "data_flow": "TID",
}

elements = [
    ("Engineer",          "external_entity"),
    ("HMI",               "process"),
    ("PLC",               "process"),
    ("Historian",         "data_store"),
    ("F1 HMI->PLC",       "data_flow"),
    ("F2 PLC->Historian", "data_flow"),
    ("F3 Engineer->PLC",  "data_flow"),
]

total = 0
for name, etype in elements:
    letters = list(APPLICABLE[etype])
    total += len(letters)
    print(f"{name:<20}{etype:<17}{', '.join(letters)}")
print(f"Total candidate threats: {total}")
```

**Output**

```text
Engineer            external_entity  S, R
HMI                 process          S, T, R, I, D, E
PLC                 process          S, T, R, I, D, E
Historian           data_store       T, I, D
F1 HMI->PLC         data_flow        T, I, D
F2 PLC->Historian   data_flow        T, I, D
F3 Engineer->PLC    data_flow        T, I, D
Total candidate threats: 26
```

Each candidate is then screened. Some are not credible in context, some are already mitigated, and the rest enter the threat register.

#### Protocol-Level STRIDE Considerations

| Protocol | Native security posture | Typical STRIDE concerns | Notes |
| --- | --- | --- | --- |
| Modbus/TCP | No authentication or encryption | S, T, I, D, E: any host that can reach the port can read and write | Mitigate with segmentation, protocol-aware allow-listing, and monitoring |
| EtherNet/IP and CIP | Optional CIP Security (TLS and DTLS based profiles) | S, T where CIP Security is not enabled | Verify product support and enablement |
| OPC UA | Security policies and modes (None, Sign, SignAndEncrypt) with certificates | Misconfiguration to "None", certificate trust errors, weak policy selection | Secure by configuration, not by default selection |
| PROFINET | Layer 2 real-time traffic and DCP discovery and naming | S, T via DCP name or address changes, D via Layer 2 flooding | Security features for PROFINET are defined by PI. [Unverified: product support and maturity vary, so check current specifications] |
| DNP3 | Optional Secure Authentication | S, T when Secure Authentication is not used | Often deployed over serial or WAN links with limited protection |
| IEC 61850 GOOSE and MMS | Layer 2 multicast, with IEC 62351 defining security profiles | S, T, D via forged or flooded multicast | Real-time constraints limit encryption options |
| Engineering protocols (vendor-specific) | Varies widely, often weak | T, E: logic download and firmware update capability | Protect engineering stations and keep controller programming modes restricted |
| RDP, SSH, VNC (remote access) | Depends on configuration | S, E via stolen credentials, R via shared accounts | Broker through a jump host with multi-factor authentication and session recording |

### Adversary Profiling

Define a small set of realistic actors, each with explicit assumptions.

| Actor | Motivation | Access assumption | Capability | Typical goal |
| --- | --- | --- | --- | --- |
| Opportunistic attacker | Indiscriminate gain | Internet-facing services only | Low, uses scanners and default credentials | Defacement, access resale |
| Ransomware operator | Financial | Phishing, remote access, edge devices, IT foothold | Medium to high intrusion skill, little process knowledge | Encrypt and extort, with OT impact as side effect or precaution |
| Hacktivist | Ideological | Exposed devices | Low to medium | Visible tampering |
| Malicious insider | Grievance, gain | Legitimate credentials, physical access | Variable, strong process knowledge | Sabotage, theft |
| Careless insider or contractor | None | Legitimate access, portable media | Not applicable | Accidental malware or misconfiguration |
| Supply chain adversary | Access at scale | Trojanized software or compromised service provider | Medium to high | Foothold across many sites |
| State-linked adversary | Strategic | Long-term, stealthy, may target vendors and IT first | High, process-aware, willing to build custom tooling | Disruption, pre-positioning, damage |

In ISA/IEC 62443 terms, the **security levels** describe the strength of protection against increasingly capable attackers. SL 1 addresses casual or coincidental violation. SL 2 addresses intentional violation using simple means, low resources, generic skills, and low motivation. SL 3 addresses sophisticated means, moderate resources, IACS-specific skills, and moderate motivation. SL 4 addresses sophisticated means, extended resources, IACS-specific skills, and high motivation. The standard distinguishes the **target** security level (SL-T, required by the risk assessment), the **capability** security level (SL-C, what a component or system can provide), and the **achieved** security level (SL-A, what the deployed system delivers).

### Attack Trees and Quantitative Path Analysis

An **attack tree** places the attacker's goal at the root and decomposes it into sub-goals joined by **OR** nodes (any child suffices) and **AND** nodes (all children required). Leaf nodes carry attributes such as success probability, attacker cost, required skill, and detectability.

For leaf probabilities $p_i$ that are assumed independent:

$$P_{AND} = \prod_{i} p_i \qquad P_{OR} = 1 - \prod_{i} (1 - p_i)$$

For attacker cost, an AND node sums child costs and an OR node takes the minimum:

$$C_{AND} = \sum_{i} c_i \qquad C_{OR} = \min_i c_i$$

The independence assumption is often unrealistic, because a single weakness (for example a shared credential store) can affect several leaves. Treat computed probabilities as relative rankings that guide attention, not as measured frequencies. [Inference: relative ordering of paths is usually more reliable than absolute probability values.]

**Example**

Goal: alter a chemical dosing setpoint. Three AND paths, each a list of (success probability, attacker cost) steps:

```python
from math import prod

def p_and(ps):
    return prod(ps)

def p_or(ps):
    return 1 - prod(1 - p for p in ps)

paths = {
    "P1 remote access credential": [(0.30, 2), (0.60, 1), (0.90, 1)],
    "P2 exposed HMI default creds": [(0.10, 1), (0.20, 1), (0.95, 1)],
    "P3 engineering workstation":  [(0.25, 3), (0.50, 4)],
}

results = {}
for name, steps in paths.items():
    p = p_and(s[0] for s in steps)
    c = sum(s[1] for s in steps)
    results[name] = (p, c)
    print(f"{name:<30} p={p:.3f} cost={c}")

goal_p = p_or(p for p, _ in results.values())
print(f"Goal probability (independent OR) = {goal_p:.3f}")
print("Cheapest path:", min(results, key=lambda k: results[k][1]))
print("Most likely path:", max(results, key=lambda k: results[k][0]))
```

**Output**

```text
P1 remote access credential    p=0.162 cost=4
P2 exposed HMI default creds   p=0.019 cost=3
P3 engineering workstation     p=0.125 cost=7
Goal probability (independent OR) = 0.281
Cheapest path: P2 exposed HMI default creds
Most likely path: P1 remote access credential
```

**Interpretation.** The cheapest path (P2) is not the likeliest (P1). Removing internet exposure and default credentials eliminates the cheapest route, but the biggest risk reduction comes from hardening remote access (for example, requiring multi-factor authentication drops the credential step probability sharply). Re-running the model with revised leaf values shows the effect of each candidate control. For instance, if multi-factor authentication reduces the first step of P1 from 0.30 to 0.05, then $P_{P1} = 0.05 \times 0.60 \times 0.90 = 0.027$, and the goal probability falls to about $1 - (1-0.027)(1-0.019)(1-0.125) \approx 0.165$.

### Safety and Security Integration

Process safety analysis assumes **independent protection layers** (IPLs). A basic LOPA (Layer of Protection Analysis) estimate of the mitigated event frequency is:

$$f_{mitigated} = f_{init} \times \prod_{i=1}^{n} PFD_i$$

where $f_{init}$ is the initiating event frequency and $PFD_i$ is the probability of failure on demand of protection layer $i$.

A cyber attack violates the independence assumption. If a single adversary can disable several layers using the same access path, the layers fail together.

**Example**

An overpressure scenario has $f_{init} = 0.1$ per year, a basic control alarm with $PFD = 0.1$, and an SIS function with $PFD = 0.01$:

$$f_{mitigated} = 0.1 \times 0.1 \times 0.01 = 1 \times 10^{-4}\ \text{per year}$$

If an attacker who already controls the engineering workstation can both suppress the alarm and bypass the SIS (setting both effective $PFD$ values to 1), the effective frequency becomes:

$$f_{attack} = 0.1 \times 1 \times 1 = 0.1\ \text{per year}$$

which is a factor of 1,000 higher than the assumed value. Threat modeling should therefore ask, for each protection layer, whether it shares networks, credentials, software, or engineering tools with the layers it is supposed to be independent of.

| Integration practice | Description |
| --- | --- |
| Cyber causes in HAZOP | Add malicious or erroneous command, loss of data integrity, and loss of communication as guide-word causes for each deviation |
| Common-cause review of barriers | Check shared credentials, shared engineering software, shared network segments, and shared firmware between control and safety layers |
| SIS isolation | Keep the SIS on a separate network or fully isolated, with controlled and documented interfaces, and avoid leaving programming mode enabled |
| Fail-safe verification | Confirm that loss of communications, forced values, and a corrupted logic download result in a safe state |
| Joint workshops | Include process safety engineers, control engineers, and security staff together so consequence judgments are credible |
| Shared register | Link each security threat to the hazard scenario it could trigger |

### Risk Assessment and Prioritization

#### Likelihood and Consequence

A common formulation:

$$R = L \times I$$

where $L$ is likelihood and $I$ is impact, each on a defined ordinal scale. A fuller form separates threat, vulnerability, and consequence:

$$R = T \times V \times C$$

with $T$ the threat (actor intent and capability), $V$ the vulnerability (exposure and weakness), and $C$ the consequence.

An illustrative 5-point scale for industrial consequences:

| Score | Safety | Environment | Production |
| --- | --- | --- | --- |
| 1 | No injury | None | Negligible loss |
| 2 | First aid | Minor, contained | Hours of reduced output |
| 3 | Medical treatment | Reportable release | Up to a day of lost output |
| 4 | Serious injury | Significant release | Multi-day outage |
| 5 | Fatality or multiple serious injuries | Major off-site impact | Extended outage or lasting equipment damage |

Take the **maximum** across the safety, environment, and production dimensions as the consequence score $I$, so a low production impact does not mask a high safety impact. Define rating bands consistently, for example $R \ge 15$ as high, $8 \le R \le 14$ as medium, and $R < 8$ as low. These thresholds are illustrative and must be set by the organization's risk criteria.

#### Scoring Aids and Their Limits

- **DREAD** (Damage, Reproducibility, Exploitability, Affected users, Discoverability) is widely criticized for inconsistent, subjective scoring and is generally not recommended as a primary method.
- **CVSS** scores a specific vulnerability, not a threat scenario against your process. The v4.0 specification includes a Safety supplemental metric, and environmental metrics let you reflect local asset criticality. Treat the base score as an input, not as the risk.
- **SSVC** (Stakeholder-Specific Vulnerability Categorization) supports triage decisions such as track, attend, or act, using exploitation status and mission impact.
- **Exploit and exposure data** such as whether a vulnerable service is internet-reachable, or whether an advisory lists known exploitation, adjusts likelihood.

#### Residual Risk

A simplified model of control effectiveness $E$ (between 0 and 1) gives:

$$R_{residual} = R_{inherent} \times (1 - E)$$

**Example**

A threat with inherent risk $L \times I = 4 \times 5 = 20$ is addressed by a control judged to cut the effective likelihood by 70 percent:

$$R_{residual} = 20 \times (1 - 0.7) = 6$$

which moves the item from the high band to the low band in the illustrative scale. [Inference: effectiveness values are judgments, and layered controls rarely combine multiplicatively because they share assumptions and failure modes, so document the rationale for each value.]

### Worked Example: Water Treatment Dosing System

Using the DFD above, the team builds a threat register.

| ID | Element or flow | STRIDE | Threat | ATT&CK for ICS technique (example) | Consequence | L | I | R | Mitigations |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| T01 | F1 VPN session | S, E | Stolen vendor credential used to open a remote session | Valid Accounts (T0859), Remote Services (T0886) | Access to engineering station | 4 | 4 | 16 | Multi-factor authentication, time-limited access approval, session recording, per-vendor accounts |
| T02 | F3 RDP to engineering station | E, T | Attacker pivots from the jump host to the engineering workstation | Remote Services (T0886) | Path to logic modification | 3 | 5 | 15 | Restrict jump host to named targets, application allow-listing, no direct internet from the control zone |
| T03 | F4 logic download | T | Malicious logic or parameter change loaded into the PLC | Program Download (T0843), Modify Program (T0889) | Unsafe dosing | 3 | 5 | 15 | Controller mode switch in run, change detection on logic hash, offline verified backups, engineering station hardening |
| T04 | F5 HMI to PLC | T, S | Unauthorized write command changes a setpoint | Unauthorized Command Message (T0855) | Over- or under-dosing | 3 | 5 | 15 | Protocol-aware allow-list of function codes and addresses, setpoint range limits in PLC logic, alarms on out-of-band changes |
| T05 | HMI process | T | Operator view manipulated or frozen while the process is altered | Manipulation of View (T0832) | Loss of situational awareness | 2 | 5 | 10 | Independent measurement and alarm path, periodic manual verification, anomaly detection |
| T06 | PLC (internet-exposed service) | S, E | Exposed management service reachable with default credentials | Internet Accessible Device (T0883) | Direct control | 2 | 5 | 10 | Remove exposure, change defaults, disable unused services, firewall deny by default |
| T07 | F7 OPC UA publish | T, D | Compromised historian replica used to send crafted traffic back toward the control zone | Network traffic manipulation (technique varies) | Possible pivot | 2 | 3 | 6 | One-way or tightly filtered conduit, deny inbound from the DMZ, strict endpoint certificates |
| T08 | Safety zone | T | Safety logic modified through a shared engineering workstation | Loss of Safety (T0880) | Barrier defeated | 1 | 5 | 5 | Separate engineering tooling, physical keyswitch, independent network, strict logging |
| T09 | Corporate network | D | Ransomware encrypts historian and HMI hosts | Denial of View (T0815) and related | Production stop or precautionary shutdown | 4 | 3 | 12 | Segmentation, offline backups, tested restoration, manual operation procedure |

[Unverified: ATT&CK for ICS technique identifiers and names change between framework versions, so confirm against the current release before using them in formal documents.]

The risk scores here follow $R = L \times I$ on the illustrative 5-point scales. The ranking drives the order of implementation, and the top three items (T01, T02, T03 and T04 at 15 and above) cluster around the remote access path into the engineering and control assets, which is also the path an attacker would follow in the attack tree analysis.

### Mapping Threats to Controls

ISA/IEC 62443-3-3 organizes system security requirements into seven **foundational requirements**. Mapping mitigations to them keeps coverage visible.

| Foundational requirement | Focus | Example mitigations from the register |
| --- | --- | --- |
| FR 1: Identification and authentication control | Know and authenticate users, devices, and software | Multi-factor authentication, unique vendor accounts, certificate-based device identity |
| FR 2: Use control | Enforce least privilege and authorization | Role-based access, restricted engineering rights, function-code allow-listing |
| FR 3: System integrity | Protect software, logic, and data from unauthorized change | Logic hash monitoring, signed firmware, mode switch discipline, application allow-listing |
| FR 4: Data confidentiality | Protect information in transit and at rest | Encrypted remote sessions, protected project files and credentials |
| FR 5: Restricted data flow | Segment and control communication paths | Zones and conduits, DMZ, deny-by-default firewall rules, unidirectional gateways where appropriate |
| FR 6: Timely response to events | Detect, log, and respond | Passive network monitoring, centralized logging, incident response and manual operation plans |
| FR 7: Resource availability | Maintain service under attack | Redundancy, rate limiting, backups, tested recovery, manual fallback |

Prefer controls in this order: **eliminate** the exposure (remove the path), **isolate** (segmentation and independence), **harden and authenticate**, **detect**, and **respond and recover**. Controls that assume the attacker will be stopped at a single layer should be paired with detection and recovery.

**Refresher: ISA/IEC 62443-3-2 zone and conduit requirements.** This part of the standard describes a risk assessment workflow that identifies the system under consideration, performs an initial risk assessment, partitions assets into zones and conduits, compares risk to tolerable risk, performs a detailed assessment where needed, documents security requirements per zone and conduit, and obtains asset owner approval. Treat this as the compliance-oriented wrapper around the technical threat modeling activities. [Unverified: the exact requirement numbering depends on the edition.]

### Linking the Model to Detection and Testing

A threat model should generate monitoring use cases and test cases directly.

| Threat model output | Downstream use |
| --- | --- |
| Unauthorized command message scenario | Alert on write function codes from hosts not on the allow-list |
| New engineering station on the control network | Alert on a new MAC or IP using engineering protocols |
| Logic or firmware change | Alert on change-detection events and compare to approved change tickets |
| Remote access abuse | Alert on sessions outside approved windows and on unusual target hosts |
| Top attack paths | Tabletop scenarios and purple-team exercises in a lab replica |
| Safety barrier common-cause analysis | Targeted functional tests of independence and failure behavior |

A simple metric for monitoring coverage is:

$$\text{Detection coverage} = \frac{N_{techniques\ with\ tested\ detection}}{N_{techniques\ applicable\ to\ the\ SUC}} \times 100\%$$

where the numerator counts applicable ATT&CK for ICS techniques for which a detection has been implemented and validated, and the denominator counts all techniques judged applicable to the system. Track the trend and investigate gaps, because applicability judgments are subjective. Do not treat the percentage as a guarantee of detection.

**Example**

```yaml
detection_use_case:
  id: DET-014
  linked_threat: T04
  technique: "Unauthorized Command Message"
  data_source: "Passive OT network monitor, Modbus/TCP function code inspection"
  logic: "Write function codes (5, 6, 15, 16) from any source not in HMI_ALLOWLIST to PLC zone"
  severity: high
  response: "Notify control room supervisor and OT security on-call, verify setpoint, review session logs"
  test:
    method: "Lab replay of a write command from an unlisted host"
    last_tested: 2026-09-10
    result: PASS
```

### Participants, Workshops, and Facilitation

A credible industrial threat model needs multiple viewpoints.

| Role | Contribution |
| --- | --- |
| Process or operations engineer | Defines what a harmful process state looks like and what operators can verify |
| Control and automation engineer | Explains controller logic, network behavior, and engineering workflows |
| Process safety engineer | Provides hazard scenarios, SIS design, and barrier independence |
| Network engineer | Provides topology, segmentation, and remote access detail |
| OT or IT security architect | Leads threat enumeration, ATT&CK mapping, and control design |
| Maintenance and vendor representative | Describes real-world access and update practices |
| Asset owner or risk owner | Accepts or rejects residual risk |

Facilitation tips:

- Start from a "what could hurt people or stop production" question, then trace backward.
- Walk the DFD in the direction of data flow and ask "who could be on the other end, and what could they do" at every boundary crossing.
- Capture assumptions explicitly (for example "vendor laptops are managed") and verify them, because unverified assumptions are the most common source of model failure.
- Timebox sessions and split large systems by zone to keep discussions focused. [Inference: workshops of a few hours per zone are common, but duration depends on system complexity.]
- Record dissent and unresolved questions as action items instead of forcing consensus.

### Lifecycle Integration and Change Triggers

| Lifecycle stage | Threat modeling activity |
| --- | --- |
| Concept and requirements | Initial model that informs required security levels and architecture choices |
| Design and procurement | Evaluate vendor architectures, require security capabilities in specifications |
| Factory and site acceptance | Verify that mitigations in the model exist and function |
| Operation | Periodic review, update after incidents and advisories, feed monitoring |
| Modification (management of change) | Update the model for each change that affects architecture, access, or data flows |
| Decommissioning | Remove access paths, accounts, and data, and update documentation |

Typical triggers for revisiting the model:

- New or changed remote access, vendor connection, or cloud integration.
- New zone, conduit, protocol, or device class.
- Major firmware or software upgrade.
- Relevant vulnerability advisories or active exploitation reports.
- Security incident or near miss at the site or at a peer.
- Process change that alters hazard scenarios.
- Organizational change in ownership or service providers.
- Scheduled review interval set by policy.

### Tools and Artifacts

| Category | Examples | Notes |
| --- | --- | --- |
| Diagramming | draw.io (diagrams.net), Visio, CAD-based network drawings | Maintain DFDs with trust boundaries under version control |
| Threat modeling tools | Microsoft Threat Modeling Tool, OWASP Threat Dragon, commercial platforms | Check industrial protocol and ICS threat library support, since many default libraries are IT oriented |
| Threat modeling as code | Python-based frameworks such as OWASP pytm, custom scripts | Enables diffable, reviewable models in repositories |
| Technique catalogs | MITRE ATT&CK for ICS, MITRE ATT&CK Navigator, CAPEC, MITRE EMB3D | Shared vocabulary and heat-map style coverage views |
| Assessment aids | CISA CSET (Cyber Security Evaluation Tool), IEC 62443 gap assessment templates | Structured questionnaires linked to standards |
| Monitoring and discovery | Passive OT monitoring platforms | Provide the observed flows and assets that validate the DFD |
| Risk registers | Spreadsheet, GRC platform, ticketing system | Link each threat to owners, due dates, and evidence |

Core deliverables:

- System description and scope statement.
- Asset inventory and criticality ranking.
- DFDs with trust boundaries, zones, and conduits.
- Adversary profile and assumptions.
- Threat register with consequence, risk score, and mitigation status.
- Attack trees for top-consequence goals.
- Mitigation plan with owners, timelines, and target security levels.
- Detection and test plan derived from the model.
- Review log with approval and next review date.

### Common Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Modeling from outdated diagrams | Hidden paths and devices are missed | Validate with passive discovery and field walkdowns |
| Security-only workshop without process input | Consequences are guessed, priorities are wrong | Include process and safety engineers |
| Treating the model as a one-time document | Model decays after the first change | Define triggers and owners, tie to management of change |
| Ignoring safety barrier independence | Overstated protection | Perform common-cause review of barriers |
| Long threat lists without prioritization | Teams cannot act | Use consistent scoring and focus on top risks |
| Overreliance on CVSS | Vulnerability severity is confused with process risk | Use scenario-based risk with local consequence |
| Assuming the air gap holds | Unmodeled USB, laptop, and vendor paths | Model removable media, portable assets, and vendor access explicitly |
| Active scanning to build the model | Disruption of fragile devices | Use passive observation and lab replicas |
| Unvalidated mitigations | Controls are assumed effective | Test controls and detections |
| No ownership of accepted risk | Risks linger without decisions | Record named risk owners and review dates |
| Excess detail early | Analysis stalls | Model in layers, starting at zone level and drilling into high-risk areas |

### Limitations and Uncertainty

- Probabilities and effectiveness values are expert judgments with wide uncertainty, so use them for ranking and communicating trade-offs rather than as measured quantities.
- Public incident data is biased toward detected and disclosed events, which makes calibration of likelihood difficult.
- Models describe the system as understood at one time. Undocumented connections and unknown assets are the main residual blind spot.
- Novel attack techniques (including unknown vulnerabilities) will not appear in any catalog, so architecture-level resilience, detection of anomalies, and recovery capability remain necessary.
- Behavior of specific products and protocol implementations varies with firmware and configuration, so verify protocol security claims against the deployed versions.

**Conclusion**

Threat modeling for industrial networks turns an architecture diagram into a prioritized, defensible set of security decisions. It works best when it starts from physical consequences, decomposes the system into zones, conduits, and trust boundaries, enumerates threats systematically (STRIDE) with adversary behavior mapped to a common catalog (ATT&CK for ICS), quantifies the leading attack paths (attack trees), and integrates safety analysis so that protection layers are not assumed to be independent when a single attacker can defeat them together. The outputs, namely a risk-ranked threat register, target security levels, mitigation plans, and detection and test use cases, are only valuable when they are reviewed, owned, and updated through change management over the long life of the plant.

**Related Topics**

- ISA/IEC 62443 Zones, Conduits, and Security Levels
- Purdue Reference Model and Industrial DMZ Design
- MITRE ATT&CK for ICS Technique Analysis
- Industrial Cyber Risk Assessment Methods
- Attack Trees and Attack Graph Analysis
- Process Hazard Analysis, HAZOP, and LOPA
- Safety Instrumented System Cybersecurity
- STPA-Sec and Systems-Theoretic Security Analysis
- Industrial Protocol Security (Modbus/TCP, DNP3, OPC UA, CIP Security)
- Passive OT Network Monitoring and Detection Engineering
- Secure Remote Access for OT and Vendor Connections
- Security Testing and Purple Teaming for Industrial Environments