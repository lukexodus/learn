## IT and OT Convergence


### Overview

**Information Technology (IT)** covers systems that manage data and business processes: enterprise applications (ERP, CRM, HR), corporate networks, cloud platforms, end-user devices, and data analytics. **Operational Technology (OT)** covers hardware and software that monitor and control physical processes, assets, and events: programmable logic controllers (PLCs), distributed control systems (DCS), supervisory control and data acquisition (SCADA), remote terminal units (RTUs), human-machine interfaces (HMIs), safety instrumented systems (SIS), and the sensors and actuators they connect to.

**IT/OT convergence** is the progressive integration of these two domains, technically (shared networks, protocols, data platforms, and tooling), organizationally (joint governance, roles, and accountability), and procedurally (shared risk management, change control, and lifecycle practices). The motivation is to let operational data inform business decisions, and business context (orders, schedules, energy prices, sustainability targets) inform operations.

| Dimension | IT | OT |
| --- | --- | --- |
| Primary objective | Confidentiality, integrity, availability (in that priority) | Safety, availability, integrity, confidentiality (typical priority) |
| Typical asset lifecycle | 3 to 5 years | 15 to 30+ years |
| Change tolerance | Frequent patching and updates | Changes during planned outages only; extensive testing |
| Timing requirements | Best-effort, latency tolerant | Deterministic, millisecond to microsecond for control |
| Downtime tolerance | Often tolerable for maintenance windows | Often unacceptable; may cause safety, environmental, or financial impact |
| Typical protocols | TCP/IP, HTTP(S), TLS, SQL, REST | Modbus, PROFINET, EtherNet/IP, OPC UA, DNP3, IEC 61850, IEC 60870-5 |
| Operating systems | Current mainstream OS, frequent updates | Embedded or real-time OS; legacy Windows in some HMIs and servers |
| Ownership | CIO / IT department | Plant, engineering, or operations management |
| Vendor model | Many interchangeable vendors | Often vendor-locked, certified configurations |
| Security tooling | EDR, SIEM, active scanning | Passive monitoring, protocol-aware inspection; active scanning can disrupt devices |

In the context of digital maturity and sustainability, convergence supplies the data path that connects physical resource use (energy, water, materials, emissions) to enterprise decisions and auditable reporting.

**Key Points**

- Convergence is as much an **organizational and governance** challenge as a technical one.
- The two domains have **different risk priorities**: applying IT practices unmodified to OT can cause safety or availability incidents.
- A defined, controlled data path between the domains is generally preferable to flat network connectivity.

---

### Drivers and Benefits

| Driver | Description | Sustainability link |
| --- | --- | --- |
| Data-driven optimization | Operational data feeds analytics, ML, and planning | Lower energy and material use per unit |
| Predictive maintenance | Condition data triggers work orders in enterprise maintenance systems | Longer asset life, less waste |
| Supply chain integration | Production status connects to planning and logistics | Less overproduction and inventory |
| Remote operations and support | Secure remote access for vendors and experts | Fewer site visits and travel |
| Automated compliance | Measured data flows into regulatory and ESG reporting | Auditable, primary-data disclosures |
| Cost efficiency | Shared infrastructure and standardized tooling | Reduced duplicated hardware |
| Agility | Faster deployment of new use cases | Faster adoption of efficiency measures |

---

### Reference Models

#### The Purdue Enterprise Reference Architecture and ISA-95

The **Purdue Model** (and the closely related **ISA-95 / IEC 62264** functional hierarchy) organizes industrial environments into levels. It remains the common vocabulary for segmentation, although modern cloud and edge architectures do not always follow it strictly.

| Level | Name | Examples |
| --- | --- | --- |
| 5 | Enterprise network | Corporate IT, internet access |
| 4 | Business planning and logistics | ERP, scheduling, supply chain systems |
| 3.5 | Industrial DMZ | Brokers, jump hosts, patch and historian replicas, firewalls |
| 3 | Site operations | MES, historians, engineering workstations, asset management |
| 2 | Area supervisory control | SCADA, HMIs, DCS servers |
| 1 | Basic control | PLCs, RTUs, safety controllers |
| 0 | Physical process | Sensors, actuators, drives, instruments |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 500" width="780" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Segmented IT/OT Architecture with Industrial DMZ (svg_diagram)</text>
<rect x="30" y="45" width="720" height="62" rx="8" fill="#e8f1fb" stroke="#2f6db5" />
<text x="390" y="68" text-anchor="middle" font-weight="bold">IT Zone (Levels 4-5)</text>
<text x="390" y="92" text-anchor="middle">ERP | Cloud Platform | Analytics | Identity Provider | SIEM | ESG Reporting</text>
<rect x="30" y="120" width="720" height="22" rx="4" fill="#ffe3e3" stroke="#c0392b" />
<text x="390" y="136" text-anchor="middle" font-size="12">Firewall (IT side): deny by default, explicit allow-lists</text>
<rect x="30" y="155" width="720" height="62" rx="8" fill="#fff5e1" stroke="#c98a12" />
<text x="390" y="178" text-anchor="middle" font-weight="bold">Industrial DMZ (Level 3.5)</text>
<text x="390" y="202" text-anchor="middle">MQTT/OPC UA Broker | Historian Replica | Patch Staging | Remote Access Gateway | Security Monitoring</text>
<rect x="30" y="230" width="720" height="22" rx="4" fill="#ffe3e3" stroke="#c0392b" />
<text x="390" y="246" text-anchor="middle" font-size="12">Firewall (OT side): protocol-aware inspection, outbound-initiated data flows</text>
<rect x="30" y="265" width="720" height="62" rx="8" fill="#eaf6ea" stroke="#3a8f3a" />
<text x="390" y="288" text-anchor="middle" font-weight="bold">Site Operations and Supervisory Zone (Levels 2-3)</text>
<text x="390" y="312" text-anchor="middle">MES | Historian | SCADA | HMI | Engineering Workstations | Asset Inventory</text>
<rect x="30" y="340" width="720" height="62" rx="8" fill="#f3eaf8" stroke="#7a3fa0" />
<text x="390" y="363" text-anchor="middle" font-weight="bold">Control Zone (Level 1) and Safety Zone</text>
<text x="390" y="387" text-anchor="middle">PLC | DCS Controllers | RTU | Safety Instrumented System (independent network)</text>
<rect x="30" y="415" width="720" height="62" rx="8" fill="#f9e8ee" stroke="#b5365f" />
<text x="390" y="438" text-anchor="middle" font-weight="bold">Process Zone (Level 0)</text>
<text x="390" y="462" text-anchor="middle">Sensors | Actuators | Drives | Instruments | Robots</text>
</svg>

#### IEC 62443 Zones and Conduits

The **IEC 62443** series defines the security model most widely applied to industrial automation and control systems (IACS). Key concepts:

- **Zone:** a grouping of assets with common security requirements.
- **Conduit:** a controlled communication path between zones.
- **Security Level (SL 1 to 4):** the target (SL-T), achieved (SL-A), and capability (SL-C) of protection against increasingly capable adversaries.
- **Roles:** asset owner, system integrator, and product supplier each have defined responsibilities (for example, IEC 62443-2-1 for security management programs, 62443-3-3 for system requirements, 62443-4-1 and 4-2 for secure product development and component requirements).

#### Other Relevant Frameworks

| Framework / Standard | Relevance |
| --- | --- |
| NIST SP 800-82 | Guide to OT security |
| NIST Cybersecurity Framework | Risk-based security program structure |
| ISO/IEC 27001 and 27019 | Information security management; energy-sector process control guidance |
| NIS2 Directive (EU) | Cybersecurity obligations for essential and important entities; transposition and scope vary by member state |
| NERC CIP (North America) | Mandatory requirements for bulk electric system operators |
| MITRE ATT&CK for ICS | Adversary tactics and techniques knowledge base for industrial systems |
| IEC 62443 and ISA/IEC 62443 certification schemes | Product and process conformance |

[Inference] Regulatory scope, thresholds, and timelines evolve, so applicability should be verified for each jurisdiction and sector.

---

### Convergence Architecture Patterns

#### Pattern 1: Strict Hierarchical Segmentation with Industrial DMZ

All IT/OT traffic terminates in the DMZ. No direct connections cross from the enterprise to the control network. Data is published from OT to a DMZ broker or replica, and IT systems consume from there.

#### Pattern 2: Outbound-Only Publish Model (Unified Namespace)

OT-side edge gateways initiate outbound connections to a broker (commonly MQTT), so no inbound firewall holes into OT are required. Topics are organized by the enterprise hierarchy, and consumers subscribe to the data they need.

#### Pattern 3: Unidirectional Gateways (Data Diodes)

Hardware-enforced one-way transfer is used for the most sensitive environments, replicating historian data outward while physically preventing inbound traffic. Trade-off: no return path for commands or acknowledgments.

#### Pattern 4: Edge Processing with Cloud Analytics

Latency-critical logic and filtering stay at the edge. Aggregated or contextualized data is forwarded to cloud platforms for fleet-level analytics and model training, and models are deployed back to the edge through controlled channels.

#### Pattern 5: Secure Remote Access

Remote vendor and engineer access is brokered through a hardened gateway with multi-factor authentication, session recording, time-bound approvals, and no persistent direct connectivity to control assets.

| Pattern | Strength | Limitation |
| --- | --- | --- |
| Hierarchical DMZ | Clear boundaries, widely understood | Can become a bottleneck if poorly designed |
| Outbound-only publish | No inbound exposure, simple integration | Requires disciplined topic and schema governance |
| Data diode | Strongest isolation | One-way only, higher cost |
| Edge plus cloud | Low latency, scalable analytics | Distributed model lifecycle complexity |
| Brokered remote access | Controlled vendor support | Operational process overhead |

---

### Data Flow Across the Boundary

```mermaid
flowchart LR
    A[Sensors and PLCs - Level 0/1] --> B[SCADA and Historian - Level 2/3]
    B --> C[Edge Gateway: Contextualize and Filter]
    C -->|Outbound TLS connection| D[Industrial DMZ Broker]
    D --> E[IT Data Platform]
    E --> F[Analytics and ML]
    F --> G[Recommendations and Work Orders]
    G --> H{Approval Required?}
    H -- Yes --> I[Human Review in IT/OT Governance Process]
    H -- No --> J[Within-Guardrail Automated Action]
    I --> K[Change Request to OT Zone]
    J --> K
    K --> B
    E --> L[ESG and Sustainability Reporting]
```

---

### Protocols and Integration Technologies

| Technology | Role in convergence | Notes |
| --- | --- | --- |
| **OPC UA** (IEC 62541) | Secure, semantic interoperability between OT and IT | Supports authentication, signing, encryption, and information models |
| **MQTT / Sparkplug B** | Lightweight publish/subscribe for edge-to-enterprise | Broker-centric; TLS and authorization are essential |
| **REST / gRPC APIs** | Integration with enterprise and cloud applications | Typically at Levels 3 to 5 |
| **Time-Sensitive Networking (TSN)** | Deterministic Ethernet carrying control and IT traffic | Enables converged networks; still maturing in deployment |
| **Industrial Ethernet** (PROFINET, EtherNet/IP, EtherCAT) | Control-level communication | Often confined to cell or line networks |
| **Legacy serial and fieldbus** (Modbus RTU, PROFIBUS) | Existing equipment | Require gateways; usually lack security |
| **Asset Administration Shell** | Standardized asset digital representation | Supports interoperable twins |
| **Private 5G / Wi-Fi 6** | Wireless connectivity for mobile assets | Requires spectrum, coverage, and security planning |

#### Example: Outbound Edge Publisher with Allow-Listed Tags (Python)

```python
import json
import ssl
import time
import paho.mqtt.client as mqtt

# Only explicitly approved read-only tags leave the OT zone
ALLOWED_TAGS = {"line02.filler01.speed", "line02.filler01.energy_kwh", "line02.filler01.state"}

def read_ot_tags():
    # Placeholder for a read-only OPC UA / Modbus client call
    return {
        "line02.filler01.speed": 412,
        "line02.filler01.energy_kwh": 18.7,
        "line02.filler01.state": "RUNNING",
        "line02.filler01.setpoint_internal": 77,   # not approved for export
    }

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="edge-gw-plant01")
client.tls_set(ca_certs="ca.pem", certfile="gw.crt", keyfile="gw.key",
               tls_version=ssl.PROTOCOL_TLS_CLIENT)
client.connect("dmz-broker.example.com", 8883, keepalive=60)   # outbound-initiated
client.loop_start()

for _ in range(2):
    tags = read_ot_tags()
    filtered = {k: v for k, v in tags.items() if k in ALLOWED_TAGS}
    payload = {"ts": time.time(), "values": filtered}
    client.publish("acme/plant-01/packaging/line-02/filler-01/telemetry",
                   json.dumps(payload), qos=1)
    time.sleep(5)

client.loop_stop()
client.disconnect()
```

**Output**

```text
(No console output. Two JSON messages containing only the allow-listed tags are published
outbound to the DMZ broker. The internal setpoint tag is filtered out at the edge.
Behavior depends on broker configuration, library version, and certificate validity.)
```

The design principle illustrated is **default-deny data export**: only approved, read-only tags cross the boundary, and the connection is initiated from the OT side.

#### Example: Illustrative Firewall Policy Between Zones

```text
# Illustrative policy table (not a vendor syntax). Rules are evaluated top to bottom.

1. ALLOW  OT-Edge-Gateway   -> DMZ-Broker        tcp/8883 (MQTT over TLS)   [outbound-initiated]
2. ALLOW  DMZ-Patch-Server  -> OT-Update-Server  tcp/443  (signed packages) [change-window only]
3. ALLOW  IT-Analytics      -> DMZ-Broker        tcp/8883 (subscribe-only)
4. ALLOW  Remote-Gateway    -> OT-Jump-Host      tcp/3389 (MFA, recorded)   [time-bound]
5. DENY   IT-Zone           -> OT-Zones          any                        [log]
6. DENY   OT-Zones          -> Internet          any                        [log]
7. DENY   any               -> any               any                        [log, default deny]
```

---

### Security in a Converged Environment

Convergence enlarges the attack surface because previously isolated assets become reachable from enterprise networks, cloud services, and third parties. Industrial incidents have shown that adversaries can pivot from IT into OT, so segmentation, monitoring, and recovery planning are core design elements.

| Threat | Example | Mitigation |
| --- | --- | --- |
| Lateral movement from IT | Compromised corporate credentials reused on engineering workstations | Separate identity domains or tiering, MFA, no shared admin accounts |
| Ransomware spreading to plant systems | Flat network between IT and OT | Segmentation, DMZ, offline backups, tested recovery procedures |
| Unauthenticated industrial protocols | Modbus or legacy fieldbus commands from any host | Protocol-aware firewalls, network allow-lists, gateways with authentication |
| Unpatched legacy systems | End-of-life operating systems on HMIs | Compensating controls, virtual patching, isolation, planned upgrade paths |
| Insecure remote access | Always-on vendor VPN with shared credentials | Brokered, MFA-protected, time-bound, recorded sessions |
| Supply chain compromise | Malicious firmware or integrator tooling | Vendor assurance, SBOM, signed updates, integrity validation |
| Removable media and engineering laptops | Malware carried into isolated networks | Media scanning stations, controlled laptops, application allow-listing |
| Data integrity manipulation | Spoofed sensor readings | Message signing, plausibility checks, redundancy |
| Safety system tampering | Alteration of safety logic | Independent safety networks, physical key controls, change auditing |

#### Differences in Security Practice

| Practice | Typical IT approach | Adapted OT approach |
| --- | --- | --- |
| Vulnerability scanning | Active scans of all hosts | Passive monitoring; active scans only on tested assets and in windows |
| Patching | Rapid, automated | Risk-based, vendor-validated, scheduled with outages |
| Endpoint protection | EDR agents | Application allow-listing, vendor-approved agents, network-based detection |
| Incident response | Isolate and rebuild | Safety-first: maintain safe process state before containment actions |
| Logging | Centralized SIEM | Passive taps and protocol-aware sensors feeding a SIEM via the DMZ |
| Access control | Role-based on directory services | Role-based plus physical presence, safety interlocks, local fallback accounts |

**Key Points**

- Maintain a continuously updated **asset inventory** because unknown assets cannot be protected.
- Treat **safety systems** as independent from the converged network wherever possible.
- Plan for **degraded-mode operation**: plants should be able to run safely and recover if IT services or connectivity are lost.
- Test **backup and recovery** for OT assets (controller logic, HMI images, configurations), not only for IT systems.

---

### Organizational Convergence and Governance

Technical integration fails without aligned people and processes.

| Area | Challenge | Practice |
| --- | --- | --- |
| Ownership | Unclear who owns shared infrastructure and risk | Joint steering group with defined RACI for IT, OT, security, and operations |
| Culture | Different vocabularies, priorities, and risk tolerances | Cross-training, rotations, shared incident exercises |
| Change management | IT change cadence versus OT change windows | Unified change advisory process with OT-specific impact review |
| Procurement | Equipment bought without security requirements | Standard security clauses (for example, IEC 62443-4-x conformance, patch support, SBOM) |
| Skills | Few people span both domains | Dedicated IT/OT engineer roles, structured training |
| Metrics | Misaligned KPIs (cost versus uptime versus safety) | Shared scorecard covering safety, availability, security, and sustainability |
| Vendor management | Long-lived vendor dependencies | Lifecycle commitments, exit and data portability clauses |

A common model assigns **business and risk ownership** to operations leadership, **enterprise infrastructure and identity services** to IT, and **OT security architecture** to a joint or dedicated function, with escalation paths to executive risk governance.

---

### Quantitative Foundations

#### Risk Assessment

A common qualitative-to-quantitative formulation expresses risk as:

$$R = P_{threat} \times P_{vuln} \times I$$

where $P_{threat}$ is the likelihood of a threat event, $P_{vuln}$ is the probability that a vulnerability is successfully exploited, and $I$ is the impact (safety, environmental, financial, reputational). Annualized loss expectancy for a scenario is:

$$ALE = SLE \times ARO$$

where $SLE$ is single loss expectancy and $ARO$ is annualized rate of occurrence. [Inference] These estimates are highly sensitive to input assumptions, and OT impact estimates should include safety and environmental consequences that are difficult to monetize.

#### Availability and Recovery

For a system with mean time between failures $MTBF$ and mean time to repair $MTTR$:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For components in series, availability multiplies: $A_{series} = \prod_i A_i$. For redundant parallel components:

$$A_{parallel} = 1 - \prod_i (1 - A_i)$$

Convergence introduces new series dependencies (for example, a control function depending on a network and an IT service), so design should avoid placing IT dependencies in the critical path of safety or control functions.

#### Attack Surface Reduction

If $n$ zones are connected, the number of potential point-to-point paths grows as $n(n-1)/2$. Introducing a DMZ and conduits with defined rules reduces unmanaged paths to the set of explicitly permitted flows, which is easier to inspect, monitor, and audit.

**Example: Availability Calculation in Python**

```python
def availability(mtbf, mttr):
    return mtbf / (mtbf + mttr)

# Illustrative values (hours)
plc   = availability(mtbf=200000, mttr=4)
swit  = availability(mtbf=150000, mttr=2)
fw    = availability(mtbf=100000, mttr=2)
cloud = 0.999   # assumed service availability

series_ot_only = plc * swit
series_with_it = plc * swit * fw * cloud

print(f"OT-only control path availability:      {series_ot_only:.6f}")
print(f"Control path with IT dependencies:      {series_with_it:.6f}")
print(f"Added downtime (hours/year): {(series_ot_only - series_with_it) * 8760:.1f}")
```

**Output**

```text
OT-only control path availability:      0.999961
Control path with IT dependencies:      0.998962
Added downtime (hours/year): 8.7
```

The values are illustrative. The calculation shows why control functions should not depend on IT or cloud services in their critical path, and why IT-facing functions such as analytics are better placed outside it.

---

### Sustainability Integration

#### How Convergence Supports Sustainability

| Lever | Converged capability | Typical effect |
| --- | --- | --- |
| Energy management | Plant energy data combined with tariffs, production schedules, and weather | Demand shifting and lower energy per unit |
| Emissions accounting | Measured operational data flows to carbon accounting systems | Primary-data, audit-ready reporting |
| Predictive maintenance | Condition data triggers enterprise maintenance workflows | Fewer failures and longer asset life |
| Production planning | ERP orders aligned with real-time capacity and energy availability | Less overproduction and waste |
| Resource optimization | Process analytics tuned using business and quality context | Lower material and water use |
| Renewable integration | Plant load flexibility coordinated with grid signals | Better use of low-carbon electricity |
| Circularity | Serialized product data linked across production and enterprise systems | Traceability for reuse and recycling |
| Remote support | Secure remote diagnostics | Reduced travel emissions |

#### Considerations

- **Cybersecurity is a sustainability enabler:** an incident that halts production or causes a release can have environmental consequences, so secure convergence protects environmental performance.
- **Footprint of the converged stack:** additional servers, sensors, brokers, and cloud workloads consume energy, and their embodied and operational emissions should be counted against claimed savings.
- **Data minimization:** transmitting only needed data reduces network and storage energy use as well as risk exposure.
- **Longevity:** protecting and updating long-lived OT assets through compensating controls can postpone premature replacement, which avoids embodied-carbon costs. Security risk, however, must be weighed against the benefits of keeping legacy equipment.
- **Rebound effects:** [Speculation] improved efficiency can lower operating costs and increase total throughput, so net benefit depends on whether absolute resource consumption declines.
- **Measurement integrity:** emissions and energy figures that feed regulatory reporting need documented data lineage, calibration, and access controls across the IT/OT boundary.

---

### Digital Maturity Model for IT/OT Convergence

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Isolated | Separate networks and teams; manual data transfer (USB, spreadsheets); no shared governance |
| 2 | Connected ad hoc | Point-to-point links, flat or weakly segmented networks, inconsistent remote access, partial asset inventory |
| 3 | Segmented and governed | Purdue-aligned zones, industrial DMZ, defined conduits, complete asset inventory, joint governance forum |
| 4 | Integrated and monitored | Standard data models and brokers, OT-aware monitoring integrated with the SOC, unified change management, tested recovery |
| 5 | Resilient and adaptive | Zero-trust principles applied to OT, closed-loop automation within guardrails, continuous risk quantification, secure-by-design procurement, assured sustainability data |

**Assessment dimensions:** governance and ownership, network architecture and segmentation, asset visibility, identity and access, data integration and standards, monitoring and incident response, resilience and recovery, supplier management, skills and culture, and sustainability measurement.

---

### Key Performance Indicators

| Category | KPI | Definition |
| --- | --- | --- |
| Visibility | Asset inventory coverage | Share of OT assets discovered, classified, and owned |
| Segmentation | Share of traffic crossing zones through approved conduits | Proportion of inter-zone flows covered by explicit rules |
| Security hygiene | Percentage of OT assets with current patches or documented compensating controls | Vulnerability management effectiveness |
| Access | Share of remote sessions brokered with MFA and recording | Control of third-party access |
| Detection | Mean time to detect and mean time to respond (OT incidents) | Monitoring and response effectiveness |
| Resilience | Recovery time objective (RTO) achieved in exercises | Tested restoration capability |
| Resilience | Backup coverage and restore test success rate for OT configurations | Recoverability of control assets |
| Data | Data availability, latency, and quality across the boundary | Reliability of integrated data |
| Governance | Share of changes reviewed through the joint change process | Process adoption |
| Workforce | Staff trained in both IT and OT security practices | Skills coverage |
| Sustainability | Share of reported energy and emissions data from measured, validated sources | Reporting quality |
| Sustainability | Energy intensity per unit of output | Resource efficiency |

---

### Implementation Roadmap

1. **Establish governance:** create a joint IT/OT steering group, define ownership, risk appetite, and a shared policy set.
2. **Discover and inventory:** use passive discovery and manual validation to build an asset inventory covering hardware, firmware, software, connectivity, and criticality.
3. **Assess risk:** perform a risk assessment aligned with IEC 62443 or NIST SP 800-82, identifying critical functions, safety impacts, and priority gaps.
4. **Define zones and conduits:** group assets by function and criticality, and document permitted flows between zones.
5. **Build the industrial DMZ:** deploy brokers, replicas, remote access gateways, and patch staging with protocol-aware firewalls.
6. **Harden identity and access:** introduce MFA, separate privileged accounts, role-based access, and brokered vendor access.
7. **Deploy monitoring:** add passive OT network monitoring, integrate alerts into the security operations process, and define OT-specific playbooks.
8. **Standardize data integration:** adopt common information models and topic or tag governance so that data crossing the boundary is consistent and minimal.
9. **Prepare for recovery:** back up controller logic and configurations, document manual-mode procedures, and run joint exercises.
10. **Embed in procurement and lifecycle:** require security conformance, SBOMs, patch commitments, and end-of-life plans from suppliers.
11. **Measure and improve:** track KPIs, review incidents, and adjust architecture and policy periodically.

---

### Risks and Challenges

| Risk | Description | Mitigation |
| --- | --- | --- |
| Flat or poorly segmented networks | Enterprise compromise reaches control systems | Zone and conduit design, DMZ, default-deny rules |
| Organizational silos | IT and OT pursue conflicting priorities | Joint governance, shared metrics, cross-training |
| Legacy and unsupported equipment | No patches, weak protocols | Compensating controls, isolation, lifecycle replacement plan |
| Unsafe application of IT tooling | Active scanning or forced patches disrupt processes | OT-specific procedures, testing, vendor coordination |
| Shadow connectivity | Unmanaged cellular modems, rogue wireless, vendor links | Network discovery, policy enforcement, physical audits |
| Third-party and remote access risk | Vendors with broad persistent access | Brokered access, least privilege, contractual obligations |
| Skills shortage | Few experts in both domains | Training, managed services, structured career paths |
| Complexity and tool sprawl | Too many overlapping security and integration tools | Architecture standards, consolidation, clear ownership |
| Vendor lock-in | Proprietary platforms limit flexibility | Open standards, portability clauses |
| Over-reliance on cloud | Control or safety functions depend on external services | Local autonomy for critical functions, degraded-mode design |
| Compliance fragmentation | Overlapping regulations and standards | Control mapping to a unifying framework |
| Greenwashing | Estimates presented as measured data | Data lineage, calibration records, assurance |

---

### Worked Scenario

**Example**

A chemical producer operates two plants. Plant networks were historically air-gapped by policy, but in practice they have undocumented links: engineering laptops move between networks, a vendor maintains a persistent modem connection to a compressor controller, and the corporate network has a route to the historian server. Management wants energy and emissions data in the enterprise sustainability platform, and wants predictive maintenance on critical rotating equipment. Maturity is Level 2.

1. **Governance:** a joint steering group is formed with the CIO, plant operations lead, safety manager, and security lead. A shared risk register and change process are defined.
2. **Inventory:** passive network monitoring and walk-downs identify all controllers, HMIs, switches, remote links, and undocumented connections, and assign owners and criticality.
3. **Segmentation:** zones are defined for process control, safety, supervisory systems, and site operations. The safety network is kept independent. An industrial DMZ is built between site operations and the enterprise.
4. **Remote access:** the persistent vendor modem is decommissioned and replaced with a brokered gateway with MFA, time-bound approvals, and session recording.
5. **Data path:** an edge gateway reads approved tags (energy, flow, vibration summaries) and publishes them outbound over TLS to a DMZ broker. The enterprise platform subscribes from the broker, with no inbound path into the control network.
6. **Monitoring:** OT network sensors feed alerts into the security operations center, with playbooks that prioritize keeping the process in a safe state before containment.
7. **Recovery:** controller logic and HMI images are backed up offline, and a joint tabletop exercise tests recovery from a ransomware scenario.
8. **Analytics and sustainability:** vibration and energy data feed predictive maintenance models and automated emissions reporting, and the share of measured versus estimated data is disclosed.
9. **Procurement:** new equipment contracts require IEC 62443-aligned supplier practices, SBOMs, and defined patch support periods.

**Output**

Expected outcome categories (magnitudes vary by site and are not guaranteed): a documented and reduced attack surface, controlled vendor access, enterprise visibility of energy and condition data without inbound exposure to control systems, improved response readiness, and sustainability reporting based on primary measurements.

**Conclusion**

IT and OT convergence connects the systems that run the business with the systems that run physical processes, enabling analytics, automation, and auditable sustainability reporting. It succeeds when safety and availability remain first-order design constraints, when data crosses a controlled and minimal boundary, when governance and culture are aligned across both domains, and when the converged environment is monitored, recoverable, and measured against shared indicators.

---

### Related Topics

**Next Steps**

- Purdue Model, ISA-95, and modern alternatives to strict hierarchy
- IEC 62443 zone and conduit design and security level targeting
- OT network monitoring and anomaly detection
- Industrial DMZ and unidirectional gateway design
- OPC UA security modes and certificate management
- MQTT, Sparkplug B, and Unified Namespace governance
- Zero trust architecture for industrial environments
- OT incident response and recovery planning
- MITRE ATT&CK for ICS and threat modeling
- Secure remote access for industrial vendors
- Software bills of materials and supplier security assurance
- Safety and security co-engineering (functional safety with IEC 61511 and IEC 61508)