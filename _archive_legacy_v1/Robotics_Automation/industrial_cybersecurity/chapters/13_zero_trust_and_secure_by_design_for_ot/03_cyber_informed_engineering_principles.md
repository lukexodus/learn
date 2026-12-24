## Cyber Informed Engineering Principles


Cyber-Informed Engineering (CIE) is a methodology for integrating cybersecurity considerations into the engineering lifecycle of physical systems, from concept and design through construction, operation, maintenance, and decommissioning. Rather than treating cybersecurity as a layer of network controls added to a finished system, CIE treats it as an engineering discipline that can influence design decisions, so that the consequences of cyber-enabled attacks are reduced or eliminated by the physical and functional architecture of the system itself. The framework was developed by the U.S. Department of Energy's Idaho National Laboratory (INL), building on the earlier "Consequence-driven Cyber-informed Engineering" (CCE) work, and is documented in INL's CIE materials and the U.S. National Cyber-Informed Engineering Strategy (published by DOE in 2024). The principle areas and their names below follow the INL framework; consult the current INL publications for authoritative wording, as terminology and groupings can vary between document revisions.

### Motivation: Why Engineering, Not Just Security

Conventional OT security focuses on network-centric controls: firewalls, segmentation, patching, monitoring. These are necessary but have inherent limits:

- **Security controls fail.** Credentials are stolen, zero-day vulnerabilities are exploited, and trusted insiders and suppliers can be compromised. A design that relies on the perfection of digital controls has a single point of failure.
- **Legacy and long lifecycles.** Assets in service for decades cannot always be patched or retrofitted with modern security features.
- **Retrofit is costly and constrained.** Adding security after commissioning competes with availability and safety requirements, and may require revalidation.
- **Consequences are physical.** A cyber-enabled attack on an industrial process can produce equipment damage, environmental release, loss of service, or harm to people. Engineers hold the tools (redundancy, mechanical protection, physical limits, manual operation) that bound those consequences regardless of the state of the digital systems.

CIE's central idea is that engineering decisions can make the worst-case cyber outcome physically impossible, or far less severe, so that security failures degrade into bounded, survivable events.

**Key Points**

- CIE shifts the question from "how do we keep attackers out?" to "if attackers get in, what is the worst they can make the physical system do, and can we engineer that away?"
- It complements, and does not replace, network and host security controls, standards such as ISA/IEC 62443, and functional safety practice.
- The earlier in the lifecycle CIE is applied, the cheaper and more effective the resulting mitigations.

### Relationship to Adjacent Disciplines

| Discipline | Primary Focus | Relationship to CIE |
| --- | --- | --- |
| Functional safety (IEC 61508/61511) | Protect against random and systematic failures | CIE extends the threat model to include intelligent, adversarial manipulation of safety and control functions |
| ISA/IEC 62443 | Zones, conduits, security levels, secure development | CIE informs zone definition and target security levels by identifying high-consequence functions |
| Zero Trust | Identity- and policy-centric access control | CIE bounds the damage when access controls are defeated |
| Defense in depth | Layered controls | CIE adds non-digital and engineered layers (mechanical, procedural, physical) |
| Process hazard analysis (HAZOP, LOPA) | Identify process hazards and protection layers | CIE reuses this work, adding adversarial scenarios that defeat multiple layers at once |
| Consequence-driven Cyber-informed Engineering (CCE) | Identify crown-jewel processes and adversary paths | CCE is a methodology for applying CIE thinking to prioritized, high-consequence targets |

### The CIE Framework: Twelve Principles

The INL framework is commonly presented as twelve principles grouped into design, organizational, and lifecycle themes. The list below reflects the framework as generally published; verify names and groupings against the current INL document.

| # | Principle | Core Idea |
| --- | --- | --- |
| 1 | Consequence-focused design | Start from the highest-consequence outcomes and design to prevent or limit them |
| 2 | Engineered controls | Use physical, mechanical, and hardwired protections that do not depend on digital logic |
| 3 | Secure information architecture | Control what data exists, where it flows, and who can read or alter it |
| 4 | Design simplification | Reduce complexity, function, and connectivity to shrink the attack surface |
| 5 | Resilient layered defenses | Combine diverse, independent layers so single failures do not cascade |
| 6 | Active defense | Detect, respond to, and adapt against adversary activity in real time |
| 7 | Interdependency evaluation | Understand dependencies on other systems, infrastructure, and suppliers |
| 8 | Digital asset awareness | Know what digital components exist, their state, and their connections |
| 9 | Cyber-secure supply chain controls | Manage risk from components, software, services, and vendors |
| 10 | Planned resilience with a "cyber-secure" mindset | Prepare to operate through, recover from, and learn from cyber incidents |
| 11 | Engineering information control | Protect design documents, configurations, and other sensitive engineering data |
| 12 | Organizational culture | Build shared responsibility across engineering, operations, and security |

### Detailed Discussion of the Principles

#### 1. Consequence-Focused Design

Begin with the question of what unacceptable outcomes could occur (for example, loss of containment, equipment destruction, extended service outage, injury) and work backward to identify the systems and functions that could produce them. Prioritize protection effort on the smallest set of "crown-jewel" functions where a cyber-enabled event has the greatest impact.

Practical steps:

1. Enumerate high-consequence events using existing hazard analyses, business impact analyses, and mission or service requirements.
2. Identify the digital and physical paths that could cause each event.
3. Rank by severity and by how readily an adversary could realize the event.
4. Direct the strongest engineered mitigations at the top-ranked scenarios.

#### 2. Engineered Controls

Where a consequence is unacceptable, prefer controls that hold regardless of what an attacker does in the digital domain. Examples:

- **Mechanical protection:** Pressure relief valves, rupture discs, mechanical overspeed governors, physical current limiters, and mechanical interlocks.
- **Hardwired and analog protection:** Independent trip circuits, hardwired interlocks, and electromechanical relays that cannot be reprogrammed remotely.
- **Physical limits by design:** Oversized or right-sized equipment so that even a worst-case command cannot exceed safe operating envelopes; limiting actuator authority (for example, a valve that cannot open beyond a mechanically set stop).
- **Manual override capability:** Local, non-networked means for operators to isolate, bypass, or operate critical equipment.
- **Unidirectional hardware:** Data diodes that physically prevent inbound traffic from lower-trust networks.

Engineered controls trade some flexibility and efficiency for assurance, because an attacker cannot defeat a mechanical stop by stealing credentials.

#### 3. Secure Information Architecture

Design what information exists in the system, where it resides, how it flows, and who and what can read, write, or infer it. Considerations:

- Minimize the amount of sensitive control and configuration data exposed over networks.
- Separate control-critical data paths from business and convenience data paths.
- Define authoritative data sources and integrity protection for setpoints, limits, and safety parameters.
- Limit remote write paths into control functions; prefer read-only export for monitoring.

#### 4. Design Simplification

Complexity increases the attack surface and makes verification difficult. Simplification applies to hardware, software, functionality, and connectivity:

- Remove unused services, interfaces, protocols, and features; disable rather than merely ignore them.
- Avoid unnecessary coupling between functions (for example, do not route a protection function through a general-purpose network if a direct signal will do).
- Prefer simple, deterministic logic for critical functions where it can be exhaustively verified.
- Reduce the number of vendors, platforms, and integration points where practical.

#### 5. Resilient Layered Defenses

Combine multiple, independent, diverse layers so that compromising one does not compromise the whole. CIE emphasizes non-digital and cross-domain diversity:

- **Independence:** Layers should not share a single common vulnerability, credential store, or management plane.
- **Diversity:** Use different technologies or vendors for independent layers where the risk warrants it.
- **Graceful degradation:** Ensure the system can fall back to a safe, if reduced, mode when digital layers are lost.
- **Isolation and containment:** Segmentation, zoning, and the ability to separate compromised portions.

#### 6. Active Defense

Assume prevention will sometimes fail and invest in detection, response, and adaptation:

- Continuous monitoring with OT-aware detection of anomalous commands, communication patterns, and configuration changes.
- Prepared and rehearsed response playbooks that account for process state and safety.
- Threat hunting and intelligence-informed defense.
- The ability to isolate segments quickly without endangering the process.

#### 7. Interdependency Evaluation

Systems depend on external services and infrastructure: electric power, communications, cloud services, time sources, remote support, and other facilities. Evaluate:

- Which dependencies, if manipulated or lost, could produce a high-consequence event or block recovery.
- Cross-domain and cascading effects (for example, a cyber event on a communications provider affecting remote operation of many sites).
- Single points of failure in shared services such as identity, DNS, and time.
- Whether the system can operate autonomously or in a local mode when dependencies fail.

#### 8. Digital Asset Awareness

You cannot protect or reason about what you do not know exists. Maintain an accurate, current understanding of:

- All digital components, including embedded devices, firmware versions, and interfaces.
- Network connections, remote access paths, and undocumented links (for example, cellular modems, wireless bridges).
- Data flows and dependencies between components.
- Baseline configurations and logic for critical devices.

This is typically supported by passive discovery, configuration management, and periodic physical and logical verification.

#### 9. Cyber-Secure Supply Chain Controls

Components, firmware, software, and services can introduce vulnerabilities or malicious functionality before they reach the site:

- Apply security requirements in procurement and contracts (secure development practices, vulnerability disclosure, software bills of materials where available).
- Verify authenticity and integrity of hardware, firmware, and software (signatures, hashes, trusted sources).
- Inspect and test critical components on receipt where risk warrants.
- Manage vendor and integrator access, and control the tools and laptops they bring.
- Track component provenance and the end-of-support status of products.

#### 10. Planned Resilience

Prepare to operate through and recover from a cyber event as an engineering requirement:

- Define minimum viable operation and manual or local operating modes.
- Maintain tested offline backups of configurations, logic, and images, plus spare parts and pre-staged recovery tools.
- Design for rapid restoration of critical functions, and rehearse it.
- Plan communications and decision-making for incidents affecting safety and continuity.
- Capture lessons learned and feed them back into design.

#### 11. Engineering Information Control

Design documents, network diagrams, configuration files, logic backups, and vendor materials are valuable to adversaries planning an attack. Control:

- Classification and need-to-know access to sensitive engineering data.
- Secure storage and transmission of drawings, project files, and credentials.
- Sanitization of documents shared with third parties, and monitoring of engineering repositories.
- Integrity protection so that authoritative design and baseline data cannot be silently altered.

#### 12. Organizational Culture

Technical measures fail without shared understanding and accountability:

- Establish joint ownership among engineering, operations, IT, and security.
- Include cybersecurity competency in engineering roles and training.
- Provide clear authority, escalation paths, and incentives to raise concerns.
- Foster a culture where safety-style rigor (checklists, reviews, lessons learned) is applied to cyber risk.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 540" width="900" height="540" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Cyber-Informed Engineering Across the System Lifecycle (svg_diagram)</title>
<rect width="900" height="540" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Cyber-Informed Engineering Across the System Lifecycle (svg_diagram)</text>
<rect x="20" y="45" width="860" height="70" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="30" y="65" font-weight="bold">Organizational Culture and Governance (spans all phases)</text>
<text x="450" y="95" text-anchor="middle" font-size="12">Joint engineering / operations / IT / security ownership, training, escalation, lessons learned</text>
<rect x="20" y="135" width="160" height="60" fill="#fef3c7" stroke="#b45309" />
<text x="100" y="160" text-anchor="middle" font-weight="bold">Concept</text>
<text x="100" y="180" text-anchor="middle" font-size="11">Consequence analysis</text>
<rect x="200" y="135" width="160" height="60" fill="#fef3c7" stroke="#b45309" />
<text x="280" y="160" text-anchor="middle" font-weight="bold">Design</text>
<text x="280" y="180" text-anchor="middle" font-size="11">Engineered controls</text>
<rect x="380" y="135" width="160" height="60" fill="#fef3c7" stroke="#b45309" />
<text x="460" y="160" text-anchor="middle" font-weight="bold">Procure and Build</text>
<text x="460" y="180" text-anchor="middle" font-size="11">Supply chain controls</text>
<rect x="560" y="135" width="160" height="60" fill="#fef3c7" stroke="#b45309" />
<text x="640" y="160" text-anchor="middle" font-weight="bold">Operate</text>
<text x="640" y="180" text-anchor="middle" font-size="11">Active defense, awareness</text>
<rect x="740" y="135" width="140" height="60" fill="#fef3c7" stroke="#b45309" />
<text x="810" y="160" text-anchor="middle" font-weight="bold">Decommission</text>
<text x="810" y="180" text-anchor="middle" font-size="11">Data and asset control</text>
<line x1="180" y1="165" x2="200" y2="165" stroke="#111" stroke-width="2" />
<line x1="360" y1="165" x2="380" y2="165" stroke="#111" stroke-width="2" />
<line x1="540" y1="165" x2="560" y2="165" stroke="#111" stroke-width="2" />
<line x1="720" y1="165" x2="740" y2="165" stroke="#111" stroke-width="2" />
<rect x="20" y="215" width="860" height="310" fill="#f0fdf4" stroke="#15803d" stroke-width="1.5" />
<text x="30" y="235" font-weight="bold">Layered Protection Model: engineered layers outermost in consequence, digital layers inside</text>
<rect x="60" y="255" width="780" height="255" fill="#ffffff" stroke="#374151" />
<text x="450" y="275" text-anchor="middle" font-weight="bold">Layer 5: Planned Resilience (manual modes, backups, recovery)</text>
<rect x="100" y="285" width="700" height="210" fill="#fff7ed" stroke="#374151" />
<text x="450" y="305" text-anchor="middle" font-weight="bold">Layer 4: Active Defense (monitoring, detection, response)</text>
<rect x="140" y="315" width="620" height="165" fill="#fef2f2" stroke="#374151" />
<text x="450" y="335" text-anchor="middle" font-weight="bold">Layer 3: Digital Security (segmentation, zero trust, hardening)</text>
<rect x="180" y="345" width="540" height="120" fill="#ecfdf5" stroke="#374151" />
<text x="450" y="365" text-anchor="middle" font-weight="bold">Layer 2: Simplified, Secure Information Architecture</text>
<rect x="220" y="375" width="460" height="75" fill="#dbeafe" stroke="#b91c1c" stroke-width="2" />
<text x="450" y="400" text-anchor="middle" font-weight="bold">Layer 1: Engineered Controls (mechanical, hardwired, physical limits)</text>
<text x="450" y="425" text-anchor="middle" font-size="11">Hold regardless of digital compromise; bound the worst-case physical consequence</text>
</svg>

### Consequence-Driven Cyber-Informed Engineering (CCE) Methodology

CCE is INL's four-phase methodology for applying CIE thinking to the most critical functions of an organization. The phase names below reflect the commonly published methodology; confirm details against current INL guidance.

| Phase | Purpose | Typical Outputs |
| --- | --- | --- |
| 1. Consequence Prioritization | Identify high-consequence events the organization must prevent | Ranked list of unacceptable consequences and the critical functions behind them |
| 2. System-of-Systems Analysis | Map the systems, dependencies, and data flows that enable those functions | Architecture and dependency maps, including cross-domain links |
| 3. Consequence-Based Targeting | Analyze how an adversary could achieve the consequence, with realistic attack paths | Attack path analyses through people, process, and technology |
| 4. Mitigations and Protections | Define engineered and organizational mitigations to break or de-risk the attack paths | Prioritized mitigation portfolio with emphasis on engineered controls |

```mermaid
flowchart TD
    A[Phase 1: Consequence Prioritization<br/>Define unacceptable high-consequence events] --> B[Phase 2: System-of-Systems Analysis<br/>Map systems, dependencies, data flows]
    B --> C[Phase 3: Consequence-Based Targeting<br/>Model realistic adversary attack paths]
    C --> D[Phase 4: Mitigations and Protections<br/>Engineered controls, simplification, resilience]
    D --> E{Residual consequence<br/>acceptable?}
    E -- No --> B
    E -- Yes --> F[Implement, verify, and monitor]
    F --> G[Feed lessons learned into design and operations]
    G -.-> A
```

### Worked Example: Overpressure Scenario in a Process Unit

Consider a process vessel whose pressure is controlled by a Basic Process Control System (BPCS), with an independent Safety Instrumented System (SIS) providing a high-pressure trip. The hazard analysis already assumes random failures of individual layers.

**Cyber-informed question:** What if an adversary compromises both the BPCS and the SIS engineering path and manipulates setpoints, disables the trip, and commands the feed valve open at once?

**Traditional response:** Strengthen network segmentation, harden the SIS engineering workstation, add MFA and monitoring. These reduce likelihood but do not eliminate the consequence if defeated.

**CIE response** layers engineered controls that hold regardless of digital state:

| Mitigation | Type | Effect if All Digital Layers Are Compromised |
| --- | --- | --- |
| Properly sized pressure relief valve (mechanical) | Engineered control | Vents overpressure with no digital dependency |
| Rupture disc as secondary relief | Engineered control | Independent mechanical backup |
| Mechanical stop limiting feed valve travel | Engineered control | Caps maximum inflow rate below relief capacity |
| Hardwired high-pressure switch cutting power to feed pump | Engineered control (analog/hardwired) | Independent of programmable logic |
| Read-only, unidirectional export of process data | Information architecture | Removes inbound write path from higher-trust network |
| Local manual isolation valve and procedure | Planned resilience | Operators can isolate the unit without networked systems |
| Logic and setpoint baseline comparison with alerting | Active defense | Detects unauthorized change even if it cannot prevent it |

**Analysis (conceptual):** The mechanical relief and hardwired trip bound the worst-case outcome to a controlled release or shutdown rather than a vessel failure. Cybersecurity controls still matter, but the physical consequence no longer depends on their perfection.

**Key Points**

- The mitigation list is selected by asking what the *worst achievable outcome* is when digital layers fail, not by asking which network control to add.
- Engineered controls should be independently verified and periodically proof-tested like other protection layers.
- Simple sizing calculations confirm the mechanical layer is adequate. For example, relief capacity $W_{relief}$ must be at least the maximum credible inflow $W_{in,max}$ (bounded by the valve stop):

$$W_{relief} \geq W_{in,max}$$

The valve travel stop sets $W_{in,max}$ independently of software commands, which is what makes the relationship robust to cyber manipulation. Actual sizing must follow applicable codes and be performed by qualified engineers.

### Integrating CIE into the Engineering Lifecycle

| Lifecycle Phase | CIE Activities | Example Deliverables |
| --- | --- | --- |
| Concept and requirements | Define consequences to avoid; set cyber requirements alongside safety and performance requirements | Consequence register; cyber requirements in the design basis |
| Preliminary and detailed design | Select engineered controls; simplify; define zones, conduits, and data architecture | Design reviews with cyber scenarios; architecture drawings with security annotations |
| Procurement and construction | Apply supply chain requirements; verify integrity of components | Security clauses in contracts; receipt inspection records |
| Commissioning and acceptance | Verify controls work, including failure and degraded modes; capture baselines | Factory and site acceptance tests including cyber scenarios; golden baselines |
| Operation | Active defense, asset awareness, change control, access governance | Monitoring dashboards; access recertification; configuration audits |
| Maintenance and modification | Apply management of change with a cyber impact assessment | MOC records including cyber review |
| Decommissioning | Sanitize data and devices; revoke access; preserve lessons learned | Data destruction records; asset disposal logs |

#### Cyber Review in Management of Change

Add cyber questions to existing MOC and design review checklists. Example additions:

```text
CYBER-INFORMED MOC CHECKLIST (excerpt)

[ ] Does the change add, remove, or alter any network connection, remote access path, or data flow?
[ ] Does it introduce new digital components, firmware, or software? Source and integrity verified?
[ ] Could the change alter a protection layer's independence or a safety function's dependencies?
[ ] Does it create a new remote write path to a control or safety function?
[ ] Are engineered controls (mechanical/hardwired) still adequate against the worst-case scenario?
[ ] Are baselines (logic, configuration, network) updated and stored offline?
[ ] Are detection rules and response playbooks updated for the change?
[ ] Have interdependencies (power, comms, time, vendor access) been re-evaluated?
[ ] Has residual risk been documented and approved by engineering, operations, and security?
```

### Prioritizing Where to Apply CIE

Applying maximum rigor everywhere is impractical. A consequence-based prioritization concentrates effort. A simple scoring approach (illustrative, not a standard) can rank functions:

$$\text{Priority Score} = S \times E \times R$$

where $S$ is consequence severity, $E$ is exposure or ease of adversary access, and $R$ is recovery difficulty or duration, each rated on an agreed scale (for example, 1 to 5). Functions with the highest scores receive the strongest engineered mitigations first. Organizations may substitute formal methods such as LOPA-style consequence categorization or IEC 62443-3-2 risk assessment; the scoring above is a screening aid only.

Example scoring table:

| Function | S | E | R | Score | Suggested Focus |
| --- | --- | --- | --- | --- | --- |
| Emergency shutdown of reactor feed | 5 | 2 | 4 | 40 | Hardwired trip, mechanical relief, physical key-switch |
| Site-wide power distribution control | 5 | 3 | 5 | 75 | Engineered isolation, manual operation, resilient recovery |
| Historian and reporting | 2 | 4 | 2 | 16 | Standard security controls; unidirectional export |
| Vendor remote diagnostics | 3 | 5 | 3 | 45 | Brokered JIT access; strict conduit; supply chain controls |

### Relationship to Zero Trust and Secure by Design

- **Zero Trust** minimizes who and what can act. **CIE** bounds what happens if unauthorized action occurs anyway. The two are complementary: Zero Trust reduces likelihood; CIE reduces consequence.
- **Secure by Design** (for products and systems) emphasizes building security into components and architectures from the start. CIE applies that philosophy at the level of the physical system and its engineering process, including the decision to use non-digital solutions.
- Where Zero Trust reaches its limits (for example, safety-critical trip paths that cannot depend on policy engines or centralized identity), CIE supplies the engineered alternatives: hardwired signals, mechanical protection, physical controls, and manual modes.

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Risk | Corrective Practice |
| --- | --- | --- |
| Treating cyber as a late-stage add-on | Costly retrofits; unfixable design flaws | Include cyber requirements at concept and design stages |
| Relying solely on network controls to prevent consequences | Single point of failure if controls are bypassed | Add engineered and non-digital protection layers |
| Over-digitalizing protection functions for convenience | Common-cause vulnerability across layers | Preserve independence and hardwired options for critical functions |
| Identifying threats without consequence analysis | Effort spread across low-impact risks | Prioritize by consequence and adversary paths |
| Ignoring supply chain and vendor access | Trusted-path compromise | Apply procurement controls and brokered vendor access |
| Poor asset awareness | Unknown paths and devices | Passive discovery, configuration management, physical verification |
| Uncontrolled engineering documents | Provides attacker reconnaissance | Classify, restrict, and monitor engineering information |
| No rehearsed manual or degraded operation | Inability to operate or recover | Define, train, and test manual and recovery modes |
| Siloed teams | Gaps between safety, engineering, and security | Joint governance and cross-training |
| Assuming engineered controls are immune | Mechanical or hardwired layers can be tampered with or defeated physically | Include physical security, proof testing, and change control for engineered layers |

### Limitations and Considerations

- **Not a replacement for security controls.** CIE reduces consequence for prioritized scenarios but does not remove the need for segmentation, monitoring, patching, and access control across the wider environment.
- **Cost and flexibility trade-offs.** Engineered controls can add capital cost, reduce operational flexibility, or lower efficiency. The trade-off should be evaluated against consequence severity.
- **Scope and coverage.** It is impractical to apply the most stringent measures to every asset; prioritization is essential and may leave lower-consequence functions with conventional protections.
- **Engineered layers require lifecycle care.** Mechanical and hardwired protections must be maintained, proof-tested, and protected against physical tampering, or they degrade.
- **Adversary adaptation.** Analyses reflect known and assumed adversary capabilities; they should be revisited as threats and system configurations evolve [Inference: CIE analyses are only as complete as the scenarios considered].
- **Framework evolution.** Principle names, groupings, and methodology details have evolved across INL and DOE publications; consult current official sources for authoritative definitions.

### Standards and Framework Alignment

- **INL Cyber-Informed Engineering framework and CCE methodology:** Primary source for the principles and phases above.
- **U.S. National Cyber-Informed Engineering (CIE) Strategy (DOE):** Policy-level strategy promoting adoption of CIE across critical infrastructure.
- **ISA/IEC 62443 series:** Zones and conduits, security levels, and secure product and system development requirements; CIE informs consequence-based target security levels (IEC 62443-3-2).
- **IEC 61511 and IEC 61508:** Functional safety lifecycles; IEC 61511 requires a security risk assessment for safety instrumented systems, an entry point for CIE thinking.
- **ISA-TR84.00.09:** Cybersecurity considerations across the safety lifecycle.
- **NIST SP 800-82 Rev. 3 and NIST SP 800-160 (systems security engineering):** OT security guidance and engineering-based approaches to trustworthy systems.
- **NIST SP 800-207:** Zero Trust Architecture, complementary to CIE.
- **MITRE ATT&CK for ICS:** Adversary techniques useful in constructing consequence-based attack paths.

Specific clause numbers, principle wording, and control mappings differ across revisions; consult the currently published editions for compliance, certification, or formal program use.

### Implementation Checklist

1. Secure executive sponsorship and establish joint engineering, operations, IT, and security governance.
2. Identify and rank high-consequence events and the critical functions behind them.
3. Build a system-of-systems view: components, data flows, dependencies, and interdependencies with external services.
4. Model realistic adversary paths (including insider and supply chain routes) to each high-consequence event.
5. For each top-ranked scenario, evaluate engineered controls first (mechanical, hardwired, physical limits, manual operation), then digital and organizational controls.
6. Simplify designs: remove unnecessary functions, interfaces, and connectivity; preserve independence between layers.
7. Establish secure information architecture and control access to sensitive engineering data.
8. Apply supply chain controls in procurement and verify integrity of critical components.
9. Maintain digital asset awareness using passive discovery, baselines, and configuration management.
10. Deploy active defense: OT-aware monitoring, detection of unauthorized logic and command changes, and rehearsed response playbooks.
11. Define and test degraded, manual, and recovery operating modes; maintain offline backups and spares.
12. Add cyber review to management of change and design review processes.
13. Verify engineered controls through testing and proof-testing, including scenarios where digital layers are assumed compromised.
14. Track lessons learned and revisit analyses as systems, threats, and dependencies change.

### Conclusion

Cyber-Informed Engineering reframes industrial cybersecurity as an engineering responsibility: identify the consequences that must never occur, understand how an adversary could realize them, and use engineering decisions (mechanical and hardwired protection, physical limits, simplification, independence, manual operation, and planned resilience) to prevent or bound them regardless of digital compromise. It complements Zero Trust, ISA/IEC 62443, and functional safety by supplying protections that do not depend on the correctness of software or the integrity of credentials, and it extends across the full lifecycle from concept to decommissioning. Applied with disciplined prioritization, joint governance, and lifecycle care for the engineered layers, it turns potentially catastrophic cyber-physical scenarios into bounded, survivable events.

**Related Topics**

- Consequence-driven Cyber-informed Engineering (CCE) phased methodology in depth
- ISA/IEC 62443-3-2 zone and conduit risk assessment and target Security Levels
- Secure by Design principles and secure development lifecycle for OT products
- Zero Trust principles applied to OT and their limits for safety-critical functions
- Unidirectional gateways and hardware-enforced isolation
- Engineered protection layers: relief devices, mechanical interlocks, and hardwired trips
- Supply chain risk management and software bills of materials (SBOM) for OT
- Management of Change with cybersecurity impact assessment
- Resilient operations: manual modes, backup strategies, and recovery planning
- Adversary emulation and attack path analysis using MITRE ATT&CK for ICS