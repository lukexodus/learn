## IT versus OT Priorities and Culture


### Overview

Information Technology (IT) and Operational Technology (OT) networks increasingly share infrastructure, vendors, data, and attack surface, but they evolved under different mandates. IT exists to protect and process information. OT exists to run physical processes safely, continuously, and predictably. Convergence efforts in Industry 4.0 and cyber-physical systems fail more often from mismatched priorities, vocabulary, incentives, and decision rights than from technology gaps.

Terms used throughout:

- **OT (Operational Technology)**: hardware and software that monitors or controls physical equipment and processes, including PLCs, DCS, SCADA, safety systems, drives, and instrumentation.
- **IT (Information Technology)**: enterprise computing and networking, such as ERP, e-mail, identity services, data centers, and cloud services.
- **CIA triad**: confidentiality, integrity, and availability, the classic IT security priorities.
- **MOC (Management of Change)**: a formal, documented review and approval process for modifications to a process or its control systems.
- **Purdue model**: a reference hierarchy that places systems in levels from the physical process (Level 0) up to enterprise systems (Levels 4 and 5), with controls at the boundaries between them.
- **SIS (Safety Instrumented System)**: an independent control system that takes a process to a safe state when hazardous conditions occur.

### Priority Models

IT security traditionally orders its objectives as confidentiality, integrity, availability. OT security commonly reverses the emphasis and adds safety as the first concern: safety and availability, then integrity, then confidentiality. This is a generalization. Pharmaceutical manufacturing under GxP rules weights data integrity and validated state heavily, and some IT services, such as payment processing or emergency communications, weight availability above confidentiality.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img">
<title>Typical IT and OT priority order (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Typical IT and OT Priority Order (svg_diagram)</text>
<text x="40" y="62" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Typical IT order</text>
<text x="430" y="62" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Typical OT order</text>
<rect x="40" y="80" width="300" height="40" fill="#1d4ed8" />
<rect x="40" y="132" width="240" height="40" fill="#2563eb" />
<rect x="40" y="184" width="180" height="40" fill="#3b82f6" />
<rect x="430" y="80" width="300" height="40" fill="#166534" />
<rect x="430" y="132" width="255" height="40" fill="#15803d" />
<rect x="430" y="184" width="210" height="40" fill="#0f766e" />
<rect x="430" y="236" width="165" height="40" fill="#0e7490" />
<g font-family="sans-serif" font-size="13" fill="#ffffff">
<text x="52" y="105">1 Confidentiality</text>
<text x="52" y="157">2 Integrity</text>
<text x="52" y="209">3 Availability</text>
<text x="442" y="105">1 Safety</text>
<text x="442" y="157">2 Availability</text>
<text x="442" y="209">3 Integrity</text>
<text x="442" y="261">4 Confidentiality</text>
</g>
<text x="400" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">Illustrative generalization. Bar length shows rank, not measured weight. Actual order varies by sector and system.</text>
</svg>

A neutral way to express the difference is a weighted impact score. For asset $i$ with impact ratings $s_{i,d}$ for domains $d \in \{C, I, A, S\}$ (confidentiality, integrity, availability, safety) and weights $w_d$ that sum to 1, the criticality and the risk with likelihood $L_i$ are:

$$K_i = \sum_{d \in \{C,I,A,S\}} w_d \, s_{i,d}, \qquad R_i = L_i \cdot K_i$$

IT weights typically put $w_S = 0$ and a large $w_C$. OT weights put substantial weight on $w_S$ and $w_A$ and a small $w_C$. The same asset inventory therefore ranks differently under each lens (see the worked example below).

### Technical and Operational Contrast

| Dimension | Typical IT environment | Typical OT environment |
| --- | --- | --- |
| Primary mission | Protect and process information | Run a physical process safely and continuously |
| Consequence of failure | Data loss, financial loss, downtime | Injury, environmental release, equipment damage, product loss, plus the IT consequences |
| Availability expectation | Planned reboots and maintenance windows are normal | Continuous operation, with downtime only in planned shutdowns or turnarounds |
| Performance emphasis | Throughput and average response | Deterministic timing, bounded latency and jitter in control layers |
| Asset lifetime | Roughly 3 to 5 years | Often 15 to 30 years or longer |
| Platforms | Commodity operating systems, frequent upgrades | Mix of modern servers, legacy operating systems, embedded real-time devices, proprietary firmware |
| Patching | Frequent and automated | Vendor-qualified, scheduled around outages, sometimes unavailable for legacy products |
| Security tools | Agents, active scanning, automatic updates | Allowlisting, passive monitoring, vendor-approved software, careful testing before any active tool |
| Authentication | Individual accounts, lockouts, expiry | Shared operator stations, rapid shift handover, emergency access needs |
| Protocols | TCP/IP, web, cloud APIs | Fieldbus and industrial Ethernet protocols, some with no built-in authentication |
| Change control | Change advisory board, ticket-based, often rapid | MOC, hazard review, factory and site acceptance testing, operator sign-off |
| Support model | Generic vendor and internal helpdesk | OEM, system integrator, and plant maintenance, with contractual and warranty constraints |
| Staffing | Business-hours teams plus on-call | Shift-based, 24/7 operations with local plant authority |
| Recovery approach | Restore from backup, rebuild | Bring the process to a known-safe state, restore controller programs and process data, then restart in sequence |

#### The Asset Spectrum

Not every OT-network asset behaves like a controller. In Purdue terms, enterprise systems (Levels 4 and 5) are plainly IT. The Industrial DMZ (Level 3.5) and site operations servers (Level 3) are IT-like platforms with OT constraints. Supervisory systems (Level 2) run commodity operating systems but are tied to process operation. Controllers and field devices (Levels 1 and 0) are OT-specific.

| Asset class | Practical stance |
| --- | --- |
| Enterprise and DMZ servers | Apply IT practices (patching, endpoint protection, logging) with a defined cadence |
| Site operations servers | Hardened IT practices adjusted for vendor qualification and outage windows |
| HMI and SCADA stations | Application allowlisting, restricted removable media, vendor-qualified patches |
| Controllers and safety systems | Segmentation, access control, configuration backup, change integrity monitoring, minimal active interaction |
| Field devices | Physical security, network isolation, controlled maintenance access |

### Lifecycle, Change, and Patching

OT patching is gated by vendor qualification, MOC, testing, and the availability of an outage. If vulnerability disclosure is random relative to a fixed outage cycle of length $T_{outage}$, and a patch is applied at the first outage after qualification time $t_{qual}$, the expected exposure window is approximately:

$$E[W_{patch}] \approx t_{qual} + \frac{T_{outage}}{2}$$

[Inference: this simplified model assumes qualification completes before the next outage and that outages are evenly spaced.] For an IT server with a 14-day test-and-deploy cycle, $E[W] \approx 14$ days. For an OT system with 30 days of vendor qualification and an annual outage, $E[W] \approx 212.5$ days. With quarterly outages, it falls to about 75 days. This gap is why compensating controls (segmentation, allowlisting, monitoring, virtual patching at network devices) are a core OT practice and not an optional extra. IEC TR 62443-2-3 addresses patch management in the industrial automation and control system environment.

Availability and downtime are expressed through:

$$A = \frac{MTBF}{MTBF + MTTR}, \qquad T_{down} = (1 - A) \cdot 8760 \ \text{h/year}$$

| Availability | Downtime per year |
| --- | --- |
| 99% | 87.6 h |
| 99.9% | 8.76 h |
| 99.99% | 52.6 min |
| 99.999% | 5.3 min |

Production-oriented metrics fold availability into overall equipment effectiveness, with performance $P$ and quality $Q$, and downtime cost for loss rate $\lambda_{loss}$ (currency per hour) over duration $t_{down}$:

$$OEE = A \times P \times Q, \qquad C_{down} = \lambda_{loss} \cdot t_{down}$$

OT leaders speak naturally in terms of OEE and cost of lost production. IT security leaders can gain credibility by expressing risk in the same units.

### Safety and Security Interplay

Functional safety standards define how a safety function reduces process risk. IEC 61508 is the generic standard and IEC 61511 applies it to the process industry. A safety function has a Safety Integrity Level (SIL) that corresponds to a range of average probability of failure on demand (low-demand mode):

| SIL | $PFD_{avg}$ range |
| --- | --- |
| 1 | $10^{-2}$ to $10^{-1}$ |
| 2 | $10^{-3}$ to $10^{-2}$ |
| 3 | $10^{-4}$ to $10^{-3}$ |
| 4 | $10^{-5}$ to $10^{-4}$ |

Key points where safety and security meet:

- **Independence**: safety systems are designed to be independent of the basic process control system. Security controls must preserve that independence and must not add shared failure modes.
- **Security as a safety enabler**: a compromised controller or engineering workstation can defeat safety layers. ISA-TR84.00.09 addresses cybersecurity within the safety lifecycle. [Unverified: confirm the current edition.]
- **Fail-safe versus fail-closed**: the process-defined safe state is not always "off" or "blocked". A security device that denies all traffic on failure can remove supervisory visibility at the moment it is needed. Failure behavior of security controls needs process-owner input.
- **Change control**: any change to safety system logic, configuration, or its network connections follows the safety lifecycle, not the general IT change process.

### Culture, Roles, and Vocabulary

#### Culture Differences

- **Risk perception**: IT security often reasons about the probability and cost of a breach. Process safety reasons about credible hazard scenarios and the independent layers that prevent them, using methods such as HAZOP and LOPA.
- **Time horizon**: IT expects continuous refresh. OT values stability and proven configurations, with "if it works, do not touch it" as a rational response to the cost of a trip or a bad batch.
- **Authority**: in a plant, operations has authority over the process, and operators can stop work for safety. Decisions that affect the process usually require operations approval.
- **Knowledge location**: much OT knowledge is tacit and held by experienced engineers and operators. Documentation may be piping and instrumentation diagrams, loop sheets, and logic printouts, not wikis.
- **Safety culture**: plants have strict site rules (training, PPE, permit-to-work, lockout and tagout). IT staff must follow them before touching any equipment.
- **Failure culture**: OT often has a just-culture reporting model for near misses. A security program that punishes honest mistakes will lose reports, so alignment with that culture matters.
- **Tool culture**: IT uses ticketing, configuration management databases, and cloud tooling. OT uses computerized maintenance management systems, historians, and vendor engineering tools.

#### Vocabulary Mapping

| IT term | Common OT equivalent | Why the difference matters |
| --- | --- | --- |
| Change request | Management of change | MOC includes hazard review and may require re-validation |
| Maintenance window | Shutdown, turnaround, or outage | Occurs rarely and is planned months ahead |
| Asset inventory | Equipment list, instrument index, P&IDs | Must be linked to process function and criticality |
| Risk assessment | Process hazard analysis, HAZOP, LOPA | Different methods and consequence categories |
| Testing in staging | FAT and SAT | Test environments may be partial or vendor-owned |
| Deployment | Commissioning | Involves physical verification and operator acceptance |
| Incident | Process upset, trip, near miss | Security incidents may present as process anomalies |
| Disaster recovery | Business continuity and manual operations | Includes safe manual fallback |
| Vendor | OEM or system integrator | Contracts may restrict changes and define support configurations |

#### Roles in a Converged Model

| Role | Typical concerns |
| --- | --- |
| CIO and CISO | Enterprise risk, compliance, shared infrastructure, identity |
| OT or ICS security lead | Control system risk, zone design, OT monitoring, vendor security |
| Plant or operations manager | Safe, reliable production, authority over process changes |
| Controls and automation engineer | Control logic, controller and HMI configuration, backups, commissioning |
| Process safety engineer | Hazard analysis, safety instrumented functions, safety lifecycle |
| Maintenance | Field devices, spare parts, repair work |
| System integrator and OEM | Vendor support, qualified configurations, remote service |
| Procurement and legal | Security requirements in contracts, supply chain risk |

An illustrative RACI (R = responsible, A = accountable, C = consulted, I = informed):

| Activity | IT security | OT engineering | Plant operations | Process safety |
| --- | --- | --- | --- | --- |
| Asset inventory maintenance | C | R, A | C | I |
| Zone-boundary firewall change | R | A | C | C |
| Patch decision for control components | C | R | A | C |
| Security incident declaration | R | C | A | C |
| Remote vendor access approval | R | C | A | I |
| Backup and restore testing | C | R | A | I |
| Change touching safety systems | C | R | C | A |

### Common Control Conflicts and Adapted Practices

| IT control | OT concern | Adapted approach |
| --- | --- | --- |
| Account lockout after failed logins | An operator locked out during an upset is an availability and safety risk | Authenticate at the jump host or workstation login, alert on repeated failures, and use controlled break-glass access with review |
| Individual accounts and password rotation | Shared operator stations and shift handovers | Role-based access, badge or token login for rapid switching, strong physical access control, logging at the application level |
| Automatic patching and reboots | Unplanned restart can stop the process | Vendor-qualified patches, staging, outage scheduling, compensating controls |
| Active vulnerability scanning | Fragile devices can crash or misbehave | Passive discovery first, scoped active checks in test or planned windows, vendor guidance |
| Endpoint agents | CPU load, unsupported platforms, vendor restrictions | Application allowlisting, vendor-approved agents, network-based monitoring |
| Cloud connectivity by default | Direct paths bypass segmentation | Brokered data paths through a DMZ, one-way transfer where appropriate |
| Verbose logging | Constrained devices and storage | Log at gateways and servers, mirror traffic for passive monitoring |
| Certificate and key rotation | Expired certificates can cause outages | Inventory certificates, track expiry, plan renewals in outage windows |
| Remote work and remote support | Vendors and engineers need access to controllers | Brokered remote access with MFA, time-limited approval, session recording |
| Isolating an infected host immediately | Isolation may cut process visibility or control | Pre-agreed containment levels with operations sign-off |

### Incident Response Differences

IT incident response often starts with containment: isolate hosts, disable accounts, shut down services. In OT, containment actions can change process behavior, so decisions are made jointly, with operations holding authority over process state. A joint playbook defines containment tiers (monitor, restrict, isolate segment, island plant) and who may invoke each.

```mermaid
sequenceDiagram
    participant M as OT monitoring or SOC
    participant S as IT security
    participant O as Plant operations
    participant E as OT engineering
    participant P as Process safety
    M->>S: Alert on suspicious engineering workstation activity
    S->>O: Notify shift supervisor with initial facts
    O->>E: Request process impact assessment
    E-->>O: Impact options and manual fallback status
    O->>P: Confirm safe state options
    P-->>O: Safe state constraints
    O->>S: Authorize containment level
    S->>E: Apply approved isolation steps
    E-->>O: Process stable and monitoring continues
    O->>S: Approve staged recovery
```

Practical requirements for joint response:

- Pre-approved containment actions per zone, with the process impact of each documented in advance.
- Known manual fallback procedures and their staffing needs.
- Offline copies of controller programs, HMI projects, and configuration, with verified restore procedures.
- Joint tabletop exercises that include operators and process safety.
- Shared contact lists and on-call coverage for both disciplines, including vendors.

### Governance and Organization Models

| Model | Description | Strengths | Risks |
| --- | --- | --- | --- |
| Separate | IT and OT security operate independently | Clear local ownership | Gaps, duplicated tooling, conflicting controls |
| Coordinated (federated) | Separate teams with a joint steering group and shared standards | Preserves plant authority, builds common policy | Depends on relationships and agreed escalation |
| Integrated under the CISO | OT security reports into the central security function | Consistent policy and tooling | Risk of IT-centric decisions if OT expertise is thin |
| Hub and spoke | Central OT security center of excellence with site security champions | Scales expertise, keeps local knowledge | Needs clear authority between hub and sites |

Common governance artifacts:

- A joint charter that names shared objectives (safety, reliability, security) and decision rights.
- A joint risk register that expresses cyber risk in process and business terms.
- A shared asset inventory with criticality tied to process function.
- Security requirements in procurement (for example IEC 62443-4-1 and 62443-4-2 for components, IEC 62443-2-4 for service providers, and software bill of materials expectations).
- An integrated change process in which cyber review is a step inside MOC.

```mermaid
flowchart TD
    A["Vulnerability or advisory received"] --> B["Map to inventory: affected assets, zones, exposure"]
    B --> C{"Safety or availability critical asset?"}
    C -->|"yes"| D["OT engineering and process safety review"]
    C -->|"no"| E["Standard OT or IT patch process"]
    D --> F{"Vendor-qualified patch available?"}
    E --> F
    F -->|"yes"| G["Test in staging environment"]
    F -->|"no"| H["Compensating controls: segmentation, allowlisting, monitoring"]
    G --> I["Management of change approval"]
    H --> I
    I --> J["Schedule in outage window with rollback plan"]
    J --> K["Deploy and verify process behavior"]
    K --> L["Update inventory, risk register, and metrics"]
```

### Standards and Regulatory Drivers

| Instrument | Relevance |
| --- | --- |
| IEC 62443 series | Security program (62443-2-1), service providers (62443-2-4), system requirements and security levels (62443-3-3), product lifecycle and components (62443-4-1 and 62443-4-2) |
| NIST SP 800-82 Rev. 3 | Guidance for OT security, including architecture, risk, and organizational practices |
| NIST Cybersecurity Framework 2.0 | Adds a Govern function alongside Identify, Protect, Detect, Respond, and Recover |
| ISO/IEC 27001 and 27019 | Information security management, with 27019 targeting energy-utility process control |
| NERC CIP | Mandatory requirements for the North American bulk electric system |
| EU NIS2 Directive | Risk-management and reporting obligations for essential and important entities, including industrial sectors |
| EU Cyber Resilience Act | Cybersecurity requirements for products with digital elements. [Unverified: obligations phase in over several dates, so confirm current timing.] |
| IEC 61508 and IEC 61511 | Functional safety lifecycles that cyber changes must respect |

Regulation tends to push IT and OT toward shared accountability, since it assigns responsibility to the organization and its leadership, not to a technology domain.

### Shared Metrics

Metrics should be meaningful to both cultures and avoid rewarding behavior that harms either mission.

| Metric | Purpose |
| --- | --- |
| Percentage of OT assets inventoried and classified by criticality | Visibility |
| Patch or mitigation latency by criticality tier | Exposure management (measure mitigation, not only patching) |
| Percentage of zones with documented conduits and enforced policy | Segmentation maturity |
| Mean time to detect and to contain, with process impact recorded | Response effectiveness |
| Unplanned downtime attributable to security events or security changes | Alignment with operations |
| Safety incidents and near misses related to cyber changes | Safety alignment |
| Backup coverage and tested restores for controllers and HMIs | Recoverability |
| Remote access sessions approved, recorded, and time-limited | Third-party risk |
| Cross-training and joint exercise participation | Cultural integration |

Avoid metrics that incentivize unsafe shortcuts, such as raw patch counts without regard to qualification, or scan coverage that ignores device fragility.

### Convergence Trends and Cultural Pressure

- **Cloud and analytics**: data flows upward for optimization and predictive maintenance, increasing demand for secure data paths and shared data governance.
- **DevOps and OT change velocity**: software-defined control, containers, and virtual PLCs bring continuous delivery ideas into environments governed by MOC and validation. The reconciliation is usually a pipeline with automated testing, simulation, signed artifacts, and gated approval, not an abandonment of either discipline.
- **Remote operations and vendor service**: expand access paths and increase the importance of identity, brokered access, and logging.
- **Wireless, edge, and IIoT**: introduce devices that may sit outside traditional ownership. A shared inventory and onboarding process prevent shadow connections.
- **Skills shortage**: few professionals cover both networks and process control. Cross-training and structured rotation programs are common mitigations.

### Roadmap for Cultural Alignment

1. **Sponsor and charter.** Secure executive sponsorship from both IT and operations leadership, and write down shared goals and decision rights.
2. **Build visibility.** Create a joint asset inventory with process criticality, using passive discovery and plant walkdowns.
3. **Integrate procedures.** Embed cyber review in MOC, add process-impact fields to security change requests, and define containment tiers.
4. **Build a safe test capability.** Provide a staging or simulation environment for qualifying patches, rules, and tools before production.
5. **Cross-train.** IT staff complete site safety training and process overviews. OT staff learn network and security fundamentals.
6. **Practice together.** Run tabletop exercises with operators, controls engineers, process safety, IT security, and vendors.
7. **Measure and adapt.** Review shared metrics and lessons learned on a regular schedule, and adjust policy accordingly.

### Practical Example

**Example**

The script scores five assets under an IT-weighted and an OT-weighted lens, compares criticality rankings with likelihood-weighted risk rankings, and computes expected patch exposure windows and downtime budgets. Ratings, weights, and likelihoods are illustrative.

```python
WEIGHTS = {
    "IT": {"C": 0.40, "I": 0.30, "A": 0.30, "S": 0.00},
    "OT": {"C": 0.10, "I": 0.25, "A": 0.30, "S": 0.35},
}

# L = likelihood (0..1); C, I, A, S = impact ratings from 1 (low) to 5 (high)
ASSETS = {
    "ERP database":         {"L": 0.30, "C": 5, "I": 4, "A": 3, "S": 1},
    "Corporate file share": {"L": 0.40, "C": 4, "I": 3, "A": 1, "S": 1},
    "Historian":            {"L": 0.25, "C": 3, "I": 4, "A": 3, "S": 2},
    "Line 1 PLC":           {"L": 0.15, "C": 2, "I": 4, "A": 5, "S": 4},
    "Boiler SIS":           {"L": 0.05, "C": 1, "I": 5, "A": 4, "S": 5},
}


def scores(lens):
    w = WEIGHTS[lens]
    crit = {n: sum(w[d] * a[d] for d in w) for n, a in ASSETS.items()}
    risk = {n: ASSETS[n]["L"] * crit[n] for n in ASSETS}
    return crit, risk


def ranks(values):
    order = sorted(values, key=values.get, reverse=True)
    return {n: i + 1 for i, n in enumerate(order)}


def exposure_days(t_qualify, outage_interval_days=0.0):
    return t_qualify + outage_interval_days / 2


def downtime_minutes_per_year(availability):
    return (1 - availability) * 8760 * 60


if __name__ == "__main__":
    it_c, it_r = scores("IT")
    ot_c, ot_r = scores("OT")
    rk = {k: ranks(v) for k, v in (("itc", it_c), ("otc", ot_c), ("itr", it_r), ("otr", ot_r))}
    print(f"{'asset':<21} {'IT crit':>10} {'OT crit':>10} {'IT risk':>10} {'OT risk':>10}")
    for n in ASSETS:
        print(
            f"{n:<21} {it_c[n]:>6.2f} #{rk['itc'][n]} {ot_c[n]:>6.2f} #{rk['otc'][n]} "
            f"{it_r[n]:>6.2f} #{rk['itr'][n]} {ot_r[n]:>6.2f} #{rk['otr'][n]}"
        )
    print()
    print("expected patch exposure window (days):")
    print(f"  IT servers, 14 days test and deploy        : {exposure_days(14):.1f}")
    print(f"  OT, 30 days qualify, outage every 365 days : {exposure_days(30, 365):.1f}")
    print(f"  OT, 30 days qualify, outage every 90 days  : {exposure_days(30, 90):.1f}")
    print()
    print("downtime budget per year:")
    for a in (0.99, 0.999, 0.9999, 0.99999):
        m = downtime_minutes_per_year(a)
        print(f"  {a:.5f} -> {m:9.1f} min ({m / 60:7.2f} h)")
    print()
    mtbf, mttr = 4000.0, 8.0
    a = mtbf / (mtbf + mttr)
    oee = a * 0.95 * 0.98
    print(f"availability = {a:.4f}, OEE = {oee:.4f}")
    print(f"downtime cost for 8 h at 20000 units/h = {20000 * 8} units")
```

**Output**

```text
asset                    IT crit    OT crit    IT risk    OT risk
ERP database            4.10 #1   2.75 #4   1.23 #1   0.82 #1
Corporate file share    2.80 #5   1.80 #5   1.12 #2   0.72 #3
Historian               3.30 #3   2.90 #3   0.82 #3   0.72 #2
Line 1 PLC              3.50 #2   4.10 #2   0.53 #4   0.61 #4
Boiler SIS              3.10 #4   4.30 #1   0.16 #5   0.21 #5

expected patch exposure window (days):
  IT servers, 14 days test and deploy        : 14.0
  OT, 30 days qualify, outage every 365 days : 212.5
  OT, 30 days qualify, outage every 90 days  : 75.0

downtime budget per year:
  0.99000 -> 5256.0 min (  87.60 h)
  0.99900 ->  525.6 min (   8.76 h)
  0.99990 ->   52.6 min (   0.88 h)
  0.99999 ->    5.3 min (   0.09 h)

availability = 0.9980, OEE = 0.9291
downtime cost for 8 h at 20000 units/h = 160000 units
```

Interpretation:

- **Criticality flips with the lens.** The ERP database ranks first under IT weights but fourth under OT weights, while the boiler safety system moves from fourth to first. The same inventory yields different priorities because the weights encode different missions.
- **Likelihood-weighted risk buries rare, severe events.** In both lenses the safety system ranks last on risk because its likelihood is low, even though its consequence is the highest in the plant. This is why process safety uses consequence-based criteria and independent protection layers, and why security programs for OT should apply minimum protection levels to high-consequence assets regardless of the likelihood estimate. (Values are rounded to two decimals, so near-ties such as 0.72 can display with different ranks.)
- **Exposure windows differ by an order of magnitude.** An IT-style 14-day patch SLA is not achievable for qualified OT components when outages are annual, so compensating controls and a realistic mitigation SLA are required.
- **Downtime budgets are small relative to maintenance habits.** At 99.9% availability, a single 8-hour restart consumes the full annual budget, which explains OT sensitivity to reboots and untested changes.

### Pitfalls

- **Imposing IT policy unmodified on OT**: lockouts, forced reboots, and scans applied without testing create the outages security is supposed to prevent.
- **Dismissing IT as irrelevant to OT**: ignoring identity, logging, vulnerability intelligence, and hardening practice leaves OT exposed to routine threats.
- **Unclear decision rights**: when nobody owns the process-impact decision, containment and patching stall or happen unsafely.
- **Vocabulary assumptions**: "maintenance window" and "critical" mean different things to each group. Agree on definitions.
- **One-time projects instead of ongoing practice**: cultural alignment decays without shared meetings, metrics, and exercises.
- **Shadow connections**: unmanaged cellular routers, vendor laptops, and cloud-connected devices bypass governance if onboarding is difficult.
- **Metrics that reward the wrong behavior**: patch counts or scan coverage can encourage risky actions in fragile environments.
- **Neglecting people**: aging OT expertise and scarce hybrid skills are risks as real as any vulnerability.

**Key Points**

- IT typically prioritizes confidentiality, integrity, then availability. OT typically prioritizes safety and availability, then integrity, then confidentiality, with sector variation.
- OT systems have long lifecycles, vendor-qualified patching, and deterministic timing needs, so IT controls often need adaptation and compensating controls.
- The same asset inventory ranks differently under IT and OT weights, and likelihood-only risk scoring can hide high-consequence assets.
- Safety lifecycles (IEC 61508, IEC 61511) and MOC govern changes to control and safety systems, and security work must fit inside them.
- Culture differences include risk perception, authority, time horizons, documentation habits, and failure reporting. Shared vocabulary and joint exercises reduce friction.
- Incident response in OT is a joint decision with operations holding authority over process state, using pre-approved containment tiers.
- Governance models range from separate to integrated. Hub-and-spoke and federated models are common ways to combine central expertise with local knowledge.
- Regulation (IEC 62443, NIS2, NERC CIP, and others) increasingly assigns accountability to the organization, pushing shared ownership.

**Conclusion**

IT and OT are not opposing camps. Both seek reliable, trustworthy operation, but they reach it through different risk models, lifecycles, and authority structures. Converged architectures succeed when organizations make those differences explicit, build shared vocabulary and metrics, integrate cyber review into existing safety and change processes, and assign clear decision rights for actions that touch the process. Treat the figures and models in this reference as illustrative, and calibrate weights, windows, and policies to the facility's own hazard analyses, regulatory obligations, and vendor requirements.

**Related Topics**

- Purdue model, Industrial DMZ, and zone and conduit design
- IEC 62443 security program requirements and security levels
- Management of change and cyber review integration
- Functional safety lifecycle (IEC 61508, IEC 61511) and security-informed safety
- OT patch management, virtual patching, and compensating controls
- OT incident response planning, tabletop exercises, and recovery engineering
- OT asset discovery, passive monitoring, and criticality classification
- Third-party and remote vendor access governance
- Security requirements in procurement and supply chain risk (SBOM, component certification)
- DevOps and continuous delivery for OT software and virtual PLCs
- Workforce development and cross-training for converged teams
- NIS2, NERC CIP, and EU Cyber Resilience Act compliance for industrial operators