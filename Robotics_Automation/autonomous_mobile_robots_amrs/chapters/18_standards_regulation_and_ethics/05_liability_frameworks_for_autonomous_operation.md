## Liability Frameworks for Autonomous Operation


### Overview

An **Autonomous Mobile Robot (AMR)** senses its surroundings, plans its own paths, and decides at run time how to move near people, goods, and infrastructure. When such a machine causes harm, the question "who is legally responsible?" has no single answer. Responsibility can sit with the component supplier, the robot manufacturer, the systems integrator, the facility operator, the maintenance contractor, a remote operator, or a cloud service provider.

A **liability framework** is the combination of legal rules (tort, product liability, contract, statute, criminal and administrative law), technical standards, contractual allocations, and insurance arrangements that determine who bears the legal and financial consequences of harm caused by a system.

> This material is technical education, not legal advice. Liability law varies by jurisdiction, changes frequently, and depends on the facts of each case. Regulatory dates and instruments below reflect the situation as of late September 2026. Verify current text and national transposition status with qualified counsel before relying on any of it.

**Key Points**

- Autonomy does not create a legal vacuum. Existing doctrines (negligence, strict product liability, vicarious liability, contract) apply, and newer instruments are being layered on top.
- Liability attaches to roles in the value chain, not to the robot itself. No major jurisdiction grants robots legal personality.
- Engineering artifacts (safety cases, hazard analyses, logs, test records, change-control history) are also legal evidence. They often decide disputes.
- Standards compliance supports a defense but is rarely an absolute shield.
- Contracts and insurance allocate cost between businesses, but they generally cannot strip an injured natural person of statutory remedies.

---

### Foundational Legal Concepts

#### Forms of Legal Responsibility

| Form | What must be shown | Typical defendants | AMR relevance |
| --- | --- | --- | --- |
| Negligence (fault-based tort) | Duty of care, breach, causation, damage | Any party who acted unreasonably (operator, integrator, maintainer, manufacturer) | Unsafe deployment layout, disabled safety zones, skipped maintenance |
| Strict product liability | Defect, damage, causal link (no fault required) | Manufacturers, component makers, importers, sometimes distributors | Design defects in perception, software bugs, inadequate warnings |
| Vicarious liability | Wrongful act by an employee or agent within the scope of work | Employers | Operator staff overriding safeguards |
| Contractual liability | Breach of a contract term or warranty | Contracting parties | Supply agreements, service-level agreements, integrator contracts |
| Statutory / regulatory liability | Breach of a statutory duty | Duty holders named in the statute | Occupational safety and machinery rules |
| Criminal liability | Offense elements, often recklessness or gross negligence | Individuals and organizations | Severe injuries from knowingly ignored hazards |
| Administrative liability | Non-compliance found by a regulator | Economic operators and employers | Fines, stop-sale orders, recalls |

#### The Negligence Calculus

Negligence asks whether a reasonable party would have taken a precaution. The classic economic formulation, the **Hand formula**, says a precaution is due when its burden $B$ is less than the probability of harm $P$ multiplied by the magnitude of the loss $L$:

$$B < P \cdot L$$

For an AMR, $B$ may be the cost of adding a safety-rated LiDAR or lowering the speed limit in a mixed-traffic aisle. $P$ and $L$ come from the hazard analysis. Courts do not compute this literally, but the structure mirrors the risk-assessment logic in engineering standards, which is why documented risk assessments carry weight.

#### Defect Categories

| Category | Meaning | AMR example |
| --- | --- | --- |
| Manufacturing defect | A unit deviates from its intended design | A mis-calibrated safety scanner leaves a blind zone in one unit |
| Design defect | The design itself is unreasonably dangerous, often judged by risk-utility balancing or a feasible safer alternative | Perception that cannot reliably detect a prone person, when a feasible alternative sensor exists |
| Warning / instruction defect | Inadequate warnings or instructions for foreseeable use | No guidance that reflective floor markings degrade localization |
| Software / data defect | Faulty code, model behavior, training data, or update | A model update degrades detection of small children's carts |
| Cybersecurity defect | Insufficient protection against reasonably foreseeable attack | Unauthenticated fleet API lets an attacker disable safety zones |

---

### Why Autonomy Complicates Liability

| Challenge | Explanation | Consequence |
| --- | --- | --- |
| Opacity | Learned models cannot be inspected like a circuit diagram | Claimants struggle to prove defect and causation, which drives evidence-disclosure rules |
| Non-determinism | Identical inputs may not reproduce identical behavior across versions or hardware | Reconstructing an incident requires exact software, map, and model versions |
| Post-sale change | Over-the-air (OTA) updates and learning alter the product after delivery | The manufacturer's responsibility extends beyond the moment of sale |
| Distributed causation | Sensors, models, maps, networks, human overrides, and environment interact | Several parties share fault, and apportionment becomes evidentiary |
| Human-machine handover | Operators supervise or teleoperate, and attention lapses are predictable | Risk of the **moral crumple zone**: blame shifts to the nearest human despite system design contributions |
| Data as evidence | Logs decide who did what | Logging design becomes a legal risk control |
| Environment dependence | Performance depends on layout, lighting, traffic, floor condition | Deployers share responsibility for operating inside the design envelope |

---

### Actors and Exposure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Liability Paths in the AMR Value Chain (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Liability Paths in the AMR Value Chain (svg_diagram)</text>
<rect x="20" y="70" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#3366cc" />
<text x="90" y="98" text-anchor="middle">Component /</text>
<text x="90" y="116" text-anchor="middle">model supplier</text>
<rect x="195" y="70" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#3366cc" />
<text x="265" y="98" text-anchor="middle">AMR</text>
<text x="265" y="116" text-anchor="middle">manufacturer</text>
<rect x="370" y="70" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#3366cc" />
<text x="440" y="98" text-anchor="middle">Integrator /</text>
<text x="440" y="116" text-anchor="middle">fleet software</text>
<rect x="545" y="70" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#3366cc" />
<text x="615" y="98" text-anchor="middle">Deployer /</text>
<text x="615" y="116" text-anchor="middle">facility operator</text>
<rect x="720" y="70" width="140" height="70" rx="6" fill="#e3f2fd" stroke="#3366cc" />
<text x="790" y="98" text-anchor="middle">Remote ops /</text>
<text x="790" y="116" text-anchor="middle">cloud services</text>
<line x1="160" y1="105" x2="195" y2="105" stroke="#3366cc" stroke-width="2" marker-end="url(#arrBlue)" />
<line x1="335" y1="105" x2="370" y2="105" stroke="#3366cc" stroke-width="2" marker-end="url(#arrBlue)" />
<line x1="510" y1="105" x2="545" y2="105" stroke="#3366cc" stroke-width="2" marker-end="url(#arrBlue)" />
<line x1="685" y1="105" x2="720" y2="105" stroke="#3366cc" stroke-width="2" marker-end="url(#arrBlue)" />
<text x="440" y="55" text-anchor="middle" fill="#3366cc">Supply, contracts, indemnities, and warranties flow along the chain</text>
<rect x="360" y="290" width="180" height="60" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="450" y="316" text-anchor="middle">Injured person</text>
<text x="450" y="334" text-anchor="middle">(worker or bystander)</text>
<line x1="90" y1="140" x2="385" y2="290" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrRed)" />
<line x1="265" y1="140" x2="415" y2="290" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrRed)" />
<line x1="440" y1="140" x2="450" y2="290" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrRed)" />
<line x1="615" y1="140" x2="485" y2="290" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrRed)" />
<line x1="790" y1="140" x2="515" y2="290" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrRed)" />
<text x="180" y="230" fill="#c62828">Direct claims (tort or statute)</text>
<text x="450" y="385" text-anchor="middle" fill="#555">Defendants then pursue contribution and indemnity against each other according to contracts and fault shares</text>
</svg>

#### Role-by-Role Exposure

| Role | Typical duties | Typical exposure |
| --- | --- | --- |
| Component / model supplier | Fit-for-purpose sensors, safety controllers, perception models, documented limits | Component defect claims, contractual warranty and indemnity claims from the OEM |
| AMR manufacturer | Safe design, risk assessment, conformity assessment, warnings, updates, post-market monitoring | Primary strict-liability target, regulatory enforcement, recalls |
| Integrator | Site risk assessment, configuration, zone and speed settings, commissioning tests | Negligent integration, treatment as a manufacturer if the system is substantially modified or assembled as a new machine |
| Fleet software vendor | Traffic management, mission logic, map distribution | Software defect, update-induced defects, cybersecurity failures |
| Deployer / facility operator | Safe workplace, training, maintaining signage and floor conditions, not disabling safeguards, following instructions | Workplace-safety breaches, negligence, vicarious liability for staff, criminal exposure in severe cases |
| Maintenance contractor | Correct maintenance of sensors, brakes, bumpers | Negligent maintenance, contract breach |
| Remote operator / teleoperation provider | Timely, competent intervention, defined handover | Negligence, vicarious liability |
| Cloud / connectivity provider | Availability and integrity of safety-relevant services | Contract claims, possibly treated as part of the product where the robot depends on the service to function |

---

### Jurisdictional Landscape

#### European Union

| Instrument | Role in AMR liability | Status notes |
| --- | --- | --- |
| Directive (EU) 2024/2853 (revised Product Liability Directive, PLD) | Strict liability for defective products. Expressly covers software, including AI systems, and digital manufacturing files. | Member States must transpose by 9 December 2026. The regime applies to products placed on the market or put into service after that date. The earlier 1985 Directive continues to govern older products. National transposition is reportedly uneven, so check each Member State. |
| Regulation (EU) 2023/1230 (Machinery Regulation) | Safety and conformity obligations for machinery, including AMRs treated as machinery. Addresses safety components with self-evolving (machine learning) behavior and cybersecurity. | Applies from 20 January 2027, replacing the Machinery Directive 2006/42/EC. |
| Regulation (EU) 2024/1689 (AI Act) | Risk-based obligations for AI systems, documentation, and logging for high-risk systems | The Digital Omnibus on AI (Regulation (EU) 2026/1744) entered into force on 27 July 2026. It postponed high-risk obligations and moved machinery-embedded AI toward sector-specific treatment under the Machinery Regulation, with AI-specific safety requirements to be added by delegated act. Verify current dates and scope. |
| AI Liability Directive (proposal) | Was intended to harmonize fault-based liability for AI | Withdrawn by the Commission in 2025. Fault-based claims remain under national law. |
| Regulation (EU) 2024/2847 (Cyber Resilience Act) | Cybersecurity requirements for products with digital elements | Phased application. Vulnerability-reporting duties began in September 2026 and the main obligations follow later. Verify dates. Non-compliance feeds into PLD defect assessment. |
| National tort and contract law | Fault-based claims, employer liability, B2B contract claims | Varies by Member State |

**Revised PLD features most relevant to AMRs**

- **Broad "product" concept**: Software, including firmware and AI models, is a product. A cloud or connected service can count as a component when the robot depends on it to perform a function and it is integrated with or interconnected to the robot. [Inference] A cloud fleet-management service that the AMR needs in order to navigate safely is a plausible example, but the boundary depends on the facts and on national implementation.
- **Defect assessment factors**: Include the product's self-learning capability, the effect of other products it is reasonably expected to be used with, cybersecurity requirements, and compliance with product safety requirements.
- **Control after sale**: Manufacturers can be liable for defects arising from software updates or upgrades within their control, or from failing to supply updates needed to maintain safety.
- **Evidence tools (Arts. 9–10)**: Courts may order defendants to disclose relevant evidence when a claim is plausible. Defect is presumed where disclosure is refused, where the claimant shows non-compliance with mandatory product safety requirements, or where there was an obvious malfunction in normal use. Causation may be presumed, and courts can ease the burden where technical complexity makes proof excessively difficult.
- **Who can claim**: Natural persons. Compensable damage covers death, personal injury (including medically recognized psychological harm), damage to property not used exclusively for professional purposes, and certain data loss. Therefore damage to a company's warehouse, stock, or production line falls outside the PLD and follows contract and national tort law.
- **Who is liable**: The manufacturer, component manufacturer, authorized representative, importer, and, in defined circumstances, distributors and fulfilment providers. A party that substantially modifies a product can be treated as its manufacturer (Art. 8).
- **No contractual exclusion against the injured person**: Manufacturers cannot contract out of PLD liability toward an injured natural person.
- **Time limits**: A limitation period and a long-stop period apply, with a longer long-stop for latent personal injury. Confirm exact periods in the transposed national law.

#### United States

| Source | Relevance |
| --- | --- |
| State tort law | Negligence and strict product liability vary by state. |
| Restatement (Third) of Torts: Products Liability | Widely used framework: manufacturing, design, and warning defects. Design defect commonly turns on a reasonable alternative design. |
| Workers' compensation | Injured employees usually receive no-fault benefits from the employer and cannot sue the employer in tort. They can sue third parties such as the manufacturer or integrator. |
| OSHA (General Duty Clause and related rules) | Employers must provide a workplace free of recognized serious hazards. There is no AMR-specific OSHA standard, so consensus standards inform what counts as a recognized hazard. |
| Consensus standards (ANSI/A3 R15.08, ANSI/ITSDF B56.5, UL 3100) | Evidence of the standard of care, not law by themselves |
| Federal and state AI and privacy initiatives | Evolving and fragmented |

#### United Kingdom

The Consumer Protection Act 1987 provides strict product liability, and its application to standalone software has been debated. [Unverified] Check the current position. The Automated Vehicles Act 2024 assigns responsibility to an authorized self-driving entity for road vehicles. It does not govern warehouse AMRs, but it illustrates a model that shifts responsibility from a user to the entity that authorizes and controls the driving system.

#### Philippines

| Source | Relevance |
| --- | --- |
| Civil Code, Art. 2176 (quasi-delict) | Fault-based liability for damage caused by negligence |
| Civil Code, Art. 2180 | Employer responsibility for employees acting within assigned tasks, with a due-diligence defense in selection and supervision |
| Consumer Act (Republic Act No. 7394) | Product and service quality and safety provisions that include liability for defective products. Confirm applicability to industrial equipment. |
| Occupational Safety and Health law (Republic Act No. 11058) | Employer duties for workplace safety, relevant to deployers |
| Revised Penal Code, Art. 365 | Criminal liability for reckless or simple imprudence resulting in injury or death |

Applicability of consumer-protection provisions to business-to-business industrial robots, and the courts' treatment of autonomous systems, should be confirmed with Philippine counsel.

#### Comparison of Doctrinal Approaches

| Feature | EU (revised PLD) | US (typical state law) | Fault-based national law (general) |
| --- | --- | --- | --- |
| Fault required | No, for product defect | No for manufacturing defects. Design and warning defects often resemble negligence analysis. | Yes |
| Software as product | Explicit | Unsettled, with case-dependent treatment [Unverified] | Depends on jurisdiction |
| Evidence relief for claimants | Statutory disclosure and presumptions | Discovery, expert evidence, res ipsa-type inferences | Limited |
| Corporate property damage | Outside the PLD | Available under tort and contract | Available under tort and contract |
| Contractual exclusion against injured party | Not permitted | Limited by public policy | Limited by law |

---

### Standards as Evidence of the Standard of Care

| Standard | Scope | Liability relevance |
| --- | --- | --- |
| ISO 12100 | General principles of risk assessment and risk reduction | Baseline methodology courts and regulators recognize |
| ISO 3691-4 | Safety of driverless industrial trucks and their systems | Core industrial AMR safety standard. Compliance is strong evidence of reasonable design. |
| ANSI/A3 R15.08 (parts 1–3) | Industrial mobile robots in North America | Manufacturer, integrator, and user responsibilities |
| ANSI/ITSDF B56.5 | Driverless industrial vehicles | US industrial vehicle practice |
| UL 3100 | Automated mobile platforms | Product safety evaluation |
| ISO 13849-1 / IEC 62061 / IEC 61508 | Functional safety of control systems | Quantified reliability targets for safety functions |
| ISO 10218-1/-2 | Industrial robots and robot systems | Relevant where the AMR carries a manipulator |
| ISO 13482 | Personal care robots | Relevant for service robots near the public |
| UL 4600 | Safety case for autonomous products | Structured argument for autonomy-specific evidence |
| ISO/IEC TR 5469 | Functional safety and AI systems | Guidance on AI in safety functions |
| ISO/IEC 42001 | AI management system | Governance evidence |
| ISO 31000 | Risk management principles | Organizational risk framing |

**Important limits**

- Under EU law, use of harmonized standards gives a presumption of conformity with the corresponding essential requirements. That does not bar civil claims by injured persons, and the PLD looks at safety requirements and what the public is entitled to expect.
- In US law, compliance with standards is typically relevant but not conclusive evidence.
- Standards written for deterministic controllers may not address learned perception. [Inference] A learned detector that passes a conformance test may still be judged deficient if known failure modes were left unmitigated.

#### Quantifying Safety Targets

Functional safety standards express tolerable failure rates for safety functions. Under ISO 13849-1, the **Performance Level (PL)** maps to an average probability of dangerous failure per hour, $PFH_D$:

| PL | $PFH_D$ (per hour) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

Personnel-detection safety functions on industrial AMRs are commonly specified at PL d. [Unverified] Confirm the exact requirement and category in the current edition of the applicable standard.

Fleet exposure scales with operating hours. For $n$ robots operating $h$ hours per day for $d$ days per year, with a dangerous failure rate $\lambda$ per robot-hour, the expected number of dangerous failures per year is:

$$N = n \cdot h \cdot d \cdot \lambda$$

**Example**

A fleet of $n = 200$ AMRs operates $h = 20$ hours per day for $d = 350$ days per year, with $\lambda = 10^{-7}$ per hour for a safety function:

$$N = 200 \times 20 \times 350 \times 10^{-7} = 0.14$$

**Output**

About 0.14 dangerous failures of that safety function per year across the fleet, roughly one every seven years. A dangerous failure does not necessarily cause injury, since it requires a hazardous situation to coincide with the failure. The calculation shows why rare per-hour failure rates still matter at fleet scale, and why regulators and courts expect quantified evidence.

---

### Allocating Fault Among Parties

When several parties contribute to harm, jurisdictions differ on how the claimant recovers.

- **Several (proportionate) liability**: Each party pays only its share.
- **Joint and several liability**: The claimant may recover the full amount from any liable party, which then seeks contribution from the others.

With fault shares $s_i$ satisfying $\sum_i s_i = 1$, each party's proportionate share of total damages $D$ is:

$$D_i = s_i \cdot D$$

**Example**

Total damages $D = 100{,}000$ USD. A tribunal assigns shares: manufacturer $s_1 = 0.50$ (perception design limitation), integrator $s_2 = 0.30$ (incorrect speed-zone configuration), operator $s_3 = 0.20$ (staff blocked a safety scanner).

**Output**

| Party | Share | Proportionate amount (USD) |
| --- | --- | --- |
| Manufacturer | 50% | 50,000 |
| Integrator | 30% | 30,000 |
| Operator | 20% | 20,000 |

Under joint and several liability, the claimant could collect 100,000 USD from any one of them. That party would then pursue contribution for the remainder. Contracts, indemnity clauses, and insurance determine who ultimately bears each share. Comparative fault can also reduce recovery where the injured person contributed to the harm.

---

### Liability Analysis Flow

```mermaid
flowchart TD
    A[Incident with harm] --> B{Injured party type}
    B -- Natural person worker or bystander --> C[Statutory product liability and tort claims]
    B -- Business with property or production loss --> D[Contract claims and negligence]
    C --> E{Defect shown or presumed}
    E -- Yes --> F[Manufacturer and component makers exposed]
    E -- No --> G{Fault by operator or integrator}
    G -- Yes --> H[Negligence claims against deployer, integrator, maintainer]
    G -- No --> I[Claim may fail or turn on contested evidence]
    D --> J[Indemnities and liability caps apply]
    F --> K[Contribution and indemnity among parties]
    H --> K
    J --> K
    K --> L[Insurance response]
```

---

### Scenario Analysis

The outcomes below are illustrative. [Inference] Real outcomes depend on jurisdiction, contract wording, evidence, and expert findings.

| Scenario | Likely focus of the analysis | Parties most exposed | Key evidence |
| --- | --- | --- | --- |
| AMR strikes a worker at a blind corner | Was the speed and field-of-view design reasonable? Was the aisle layout within the documented operating envelope? | Manufacturer (design), integrator (layout and zone settings), deployer (layout changes) | Risk assessment, site acceptance tests, speed-zone configuration, incident logs |
| OTA update degrades obstacle detection | Was the update validated and regression-tested? Was the fleet change-controlled? | Software or fleet vendor and manufacturer | Release records, test reports, rollout logs, rollback capability |
| Operator bypasses a safety scanner to increase throughput | Was the bypass foreseeable, and was it technically prevented? | Deployer (primary), manufacturer if bypass was easy and warnings inadequate | Training records, configuration audit, bypass logs |
| Wrong map or geofence pushes an AMR into a pedestrian zone | Map data quality and distribution process, site change management | Integrator, fleet vendor, deployer | Map version history, change tickets, validation checks |
| Teleoperator intervenes late during a handover | Handover design, latency, role clarity, staffing | Remote-operations provider, employer, manufacturer if the interface was deficient | Command logs, video and telemetry, handover timestamps |
| Attacker disables safety zones through the fleet API | Was security reasonable for foreseeable attack? | Manufacturer or fleet vendor (cybersecurity defect), deployer (network hygiene) | Penetration-test reports, patch history, access logs |
| Worn brake pads cause a collision | Maintenance schedule compliance and instructions | Maintenance contractor, deployer | Maintenance records, parts traceability |

---

### Contractual Risk Allocation

Contracts allocate cost between businesses. They do not remove statutory rights of injured natural persons, and courts may refuse to enforce caps for death, personal injury, or gross negligence.

#### Clause Checklist

| Clause | Purpose | Drafting points |
| --- | --- | --- |
| Responsibility matrix | Assigns safety tasks (risk assessment, commissioning, training, maintenance, updates) | Name an accountable party per task, and state who approves layout changes |
| Indemnities | Shift defined losses between parties | Tie to fault or defect categories, and define procedures for claims handling |
| Limitation of liability | Cap exposure | Carve out death, personal injury, fraud, and gross negligence where the law requires |
| Warranties and disclaimers | Define performance and fitness promises | State the operating design domain (floor type, lighting, speed, payload) |
| Change control for OTA updates | Govern who may update and under what validation | Require notice periods, staged rollout, and rollback rights |
| Data and log access | Preserve evidence for both sides | Specify retention, format, time synchronization, and sharing after incidents |
| Cooperation in investigations | Speed root-cause analysis | Include access to engineers, code versions, and site |
| Insurance requirements | Ensure funds exist | Specify coverage types, minimum limits, additional-insured status |
| Audit rights | Verify compliance | Include security and safety audit access |
| Recall and corrective action | Define who bears field-action costs | Set triggers and cost sharing |
| Source escrow / continuity | Protect safety maintenance if a vendor fails | Ensure security and safety patches remain possible |

#### Insurance Lines

| Line | Covers | AMR note |
| --- | --- | --- |
| Product liability | Injury or damage caused by the product | Manufacturer and integrator |
| General / commercial liability | Operations-related third-party harm | Deployer |
| Workers' compensation / employer's liability | Employee injury | Deployer |
| Cyber | Breach response, business interruption from cyber events | Coverage of physical injury from cyber events varies by policy [Unverified] |
| Technology errors and omissions | Professional failure in software and services | Fleet and software vendors |
| Property and business interruption | Loss of equipment and downtime | Deployer |
| Product recall | Cost of field corrective action | Manufacturer |

Insurers often ask for evidence such as safety-standard certification, incident histories, and change-control practice. Expected loss for a risk portfolio can be expressed as:

$$E[L] = \sum_i p_i \, c_i$$

where $p_i$ is the annual probability and $c_i$ the cost of loss scenario $i$. This underpins premium setting and deductible decisions.

---

### Engineering for Defensibility

#### Safety Case

A **safety case** is a structured, evidence-backed argument that a system is acceptably safe for a defined context. Typical structure (often expressed in Goal Structuring Notation):

1. **Claim**: The AMR is acceptably safe in the defined operating domain.
2. **Argument**: Hazards are identified, risks are reduced so far as reasonably practicable, residual risk is accepted.
3. **Evidence**: Hazard analysis, requirements traceability, test and simulation results, field data, conformity assessment records, and a monitoring plan.
4. **Assumptions and limits**: Operating design domain, maintenance assumptions, and operator obligations.

The safety case should be versioned with the software. A claim that was valid for one release may not hold for the next.

#### Event Data Recording

Logs reconstruct what the robot sensed, decided, and did, and they record human commands. Minimum considerations:

- Record software, model, map, and configuration versions with every mission.
- Record safety-function state (scanner fields, speed limits, protective stops), operator and teleoperator commands, and overrides.
- Synchronize clocks across components so event ordering is defensible.
- Protect integrity with tamper-evident structures and restricted write access.
- Define retention to support the limitation and long-stop periods of relevant claims, and support legal holds after incidents.
- Reconcile logging with privacy duties: minimize personal data, redact imagery, and restrict access.

**Example**

A tamper-evident event log using a hash chain, where each record commits to its predecessor:

```python
import hashlib
import json
import time


class EventLog:
    GENESIS = "0" * 64

    def __init__(self):
        self.entries = []
        self._prev = self.GENESIS

    @staticmethod
    def _digest(body: dict) -> str:
        payload = json.dumps(body, sort_keys=True, separators=(",", ":")).encode()
        return hashlib.sha256(payload).hexdigest()

    def append(self, event: dict) -> dict:
        body = {
            "seq": len(self.entries),
            "ts_ns": time.time_ns(),
            "event": event,
            "prev": self._prev,
        }
        record = {**body, "hash": self._digest(body)}
        self._prev = record["hash"]
        self.entries.append(record)
        return record

    def verify(self) -> bool:
        prev = self.GENESIS
        for i, rec in enumerate(self.entries):
            body = {k: rec[k] for k in ("seq", "ts_ns", "event", "prev")}
            if rec["seq"] != i or rec["prev"] != prev:
                return False
            if self._digest(body) != rec["hash"]:
                return False
            prev = rec["hash"]
        return True


log = EventLog()
log.append({"type": "mission_start", "sw": "nav-4.2.1", "map": "site-A-v17"})
log.append({"type": "zone_entry", "zone": "aisle-7", "speed_mps": 1.2})
log.append({"type": "protective_stop", "source": "safety_lidar_front"})

print(log.verify())

log.entries[1]["event"]["speed_mps"] = 0.2  # simulated tampering
print(log.verify())
```

**Output**

```plaintext
True
False
```

The first check passes on the untouched chain. After the recorded speed is altered, verification fails because the stored hash no longer matches the record content.

**Limitations**

- An attacker with full write access can recompute the entire chain. Anchor checkpoints externally, for example with signatures from a hardware security module or timestamping by a separate system.
- Integrity does not prove accuracy. A faulty sensor can produce faithful logs of wrong measurements.
- Logs are also discoverable evidence. Decide retention and review practices with legal advice.

#### Change Management for Updates

Because post-sale software change is a central liability driver:

1. Classify each update by safety impact (safety-relevant, non-safety).
2. Require regression testing against a fixed scenario library for safety-relevant changes.
3. Stage rollouts (simulation, test site, limited fleet, full fleet) with automated rollback triggers.
4. Record who approved each release and what evidence supported it.
5. Re-evaluate the safety case and the conformity documentation when a change could be a substantial modification, since that can shift manufacturer responsibility to whoever made it.

#### Design Decisions to Surface

| Decision question | Recommendation |
| --- | --- |
| Should operators be able to disable or shrink safety-rated protective fields at the facility level? | No. Restrict changes to authorized integrator roles with logged approval, and keep safety-rated limits outside operator-editable settings. |
| Should the robot silently continue if a perception module degrades? | No. Define a degraded-mode state machine with reduced speed or protective stop, and log the transition. |
| Should OTA updates deploy automatically fleet-wide? | No for safety-relevant changes. Use staged rollout with explicit sign-off, and allow the deployer to schedule windows. |
| Who is the accountable party during teleoperation handover? | Define one responsible party at all times, with explicit handover acknowledgment in the log. |
| How long should incident-relevant logs be retained? | Set retention by the longest applicable claim period and regulatory duty, and support legal holds. Redact personal data where feasible. |
| Should perception confidence thresholds be tuned for throughput? | Only within the validated safety envelope. Treat threshold changes as controlled changes with regression evidence. |

---

### Incident Response and Post-Market Duties

1. **Make safe**: Stop affected units, isolate the area, and give first aid.
2. **Preserve evidence**: Freeze logs, software and model versions, maps, configuration, and physical components. Apply legal holds and document chain of custody.
3. **Notify**: Inform insurers, contractual counterparties, and regulators as required. Notification duties and deadlines depend on jurisdiction and instrument.
4. **Investigate**: Perform root-cause analysis across hardware, software, model, configuration, site, and human factors. Avoid premature attribution.
5. **Correct**: Issue field safety notices, updates, or recalls. Under product safety regimes, economic operators generally must act when they learn a product is unsafe.
6. **Learn**: Feed results into the hazard analysis, safety case, test scenario library, and training.

Post-market monitoring (field data, near-miss reports, complaints) is both a regulatory expectation and a defense, because it shows the manufacturer acted on information reasonably available to it.

---

### Emerging Debates

- **Legal personality for robots**: The European Parliament discussed "electronic personhood" in 2017, but no major jurisdiction has adopted it, and the prevailing approach attributes liability to humans and organizations.
- **Operator-based strict liability**: The European Parliament proposed in 2020 strict liability for operators of high-risk AI systems. That approach was not adopted in the final EU framework.
- **Mandatory insurance and compensation funds**: Proposed in various forums for high-risk autonomy. [Speculation] Adoption for industrial AMRs is uncertain.
- **Development-risk defenses for learning systems**: Whether unforeseeable emergent behavior qualifies as a state-of-the-art defense is contested, and the answer will depend on future case law. [Speculation]
- **Duty to update**: Growing consensus that manufacturers must maintain safety and security over a reasonable product lifetime, with open questions about duration and cost allocation.

---

### Common Pitfalls

- Assuming "the robot decided" shifts responsibility away from people and companies.
- Treating standards compliance as a complete defense.
- Ignoring that EU statutory product liability protects natural persons, not corporate property, so business losses follow contracts.
- Failing to document the operating design domain, then deploying outside it.
- Letting configuration or OTA changes bypass safety change control.
- Discovering after an incident that logs are missing, unsynchronized, or overwritten.
- Drafting indemnities and liability caps without aligning them with insurance coverage.
- Neglecting cybersecurity, which is increasingly treated as part of product safety.
- Allowing informal safeguards bypasses on the shop floor, which create foreseeable-misuse arguments against manufacturer and operator alike.
- Relying on outdated legal assumptions when instruments (PLD, Machinery Regulation, AI Act timelines) are in transition.

---

### Design and Compliance Checklist

1. Identify every role in the value chain and assign written safety and update responsibilities.
2. Define the operating design domain and state it in instructions and contracts.
3. Perform and version a risk assessment (ISO 12100 method) and keep it current with each change.
4. Determine applicable laws, standards, and conformity routes for each target market, including transition dates.
5. Build and maintain a safety case tied to software and configuration versions.
6. Implement tamper-evident, time-synchronized event logging with defined retention and legal-hold procedures.
7. Control updates with staged rollout, regression evidence, approvals, and rollback.
8. Secure the fleet stack (authentication, authorization, patching) and keep evidence of testing.
9. Align contracts (indemnities, caps, data access, change control) with insurance.
10. Prepare an incident-response and recall plan and rehearse it.
11. Monitor field performance and feed results back into design and the safety case.
12. Re-review legal exposure whenever laws, markets, or system capabilities change.

---

**Key Points**

- Liability follows roles and control: who designed, configured, updated, operated, and maintained the system.
- The revised EU Product Liability Directive brings software and AI explicitly into strict liability. It adds evidence disclosure and presumptions that reduce the claimant's burden, and it reaches post-sale updates.
- The AI Liability Directive proposal was withdrawn, so fault-based claims continue under national law.
- Machinery-specific rules are the primary EU safety route for AMRs, with AI-specific requirements to be added within that regime.
- Standards provide benchmarks for reasonable care, but evidence of actual conformity, testing, and monitoring is what wins or loses disputes.
- Quantified safety targets, safety cases, and forensic-grade logging convert engineering rigor into legal defensibility.

**Conclusion**

Liability for autonomous operation is not a single rule but a layered system: statutory product liability for defects, negligence for unreasonable conduct, contracts for business-to-business allocation, workplace-safety law for deployers, and insurance for financial resilience. AMR developers and deployers reduce legal risk most effectively by treating liability as a design input. That means defining the operating envelope, engineering quantified safety functions, controlling software change, preserving trustworthy evidence, and allocating responsibility clearly in contracts.

**Related Topics**

- Hazard analysis and risk assessment methods (HAZOP, FMEA, STPA)
- Functional safety of AMR control systems (ISO 13849-1, IEC 61508)
- Safety case construction and Goal Structuring Notation
- Conformity assessment under the EU Machinery Regulation
- AI Act obligations and delegated acts for machinery-embedded AI
- Cybersecurity obligations and the Cyber Resilience Act
- Data protection and logging trade-offs in robot sensing
- Human-robot interaction, teleoperation handover, and human factors
- Insurance underwriting for robotic fleets
- Incident investigation, evidence preservation, and recall procedures