## CISSP and CISM with an OT specialization


### Overview

**CISSP** (Certified Information Systems Security Professional, issued by ISC2) and **CISM** (Certified Information Security Manager, issued by ISACA) are two of the most widely recognized vendor-neutral security credentials. Neither is an operational technology (OT) credential. Neither offers an official "OT track" or concentration, so an **OT specialization** is something you build by combining one or both certifications with OT-specific knowledge:

- **CISSP** supplies broad security engineering and architecture depth across eight domains.
- **CISM** supplies security program management, risk governance and incident management depth across four domains.
- An **OT overlay** (industrial standards, control-system architecture, safety-aware practices, and OT-specific credentials or coursework) supplies the industrial context that both exams treat only lightly.

The combination matters because OT security work requires three capabilities at once: technical fluency with control systems, governance and program skills, and the ability to translate security decisions into terms plant operations and safety engineers accept.

**Key Points**

- CISSP and CISM are IT-oriented, management-level credentials. Any OT coverage in them is a minor subtopic, not a specialization.
- OT priorities differ from enterprise IT priorities: **safety and availability** generally outrank confidentiality, and the "best answer" on an exam may not be the best answer in a plant.
- The strongest profile pairs a general credential with a recognized OT credential and demonstrable hands-on experience.
- Exam details, fees and outlines change. Both credentials have had recent or imminent updates (see below), so confirm every detail with the issuing body before booking.

### Credential Facts

| Attribute | CISSP (ISC2) | CISM (ISACA) |
| --- | --- | --- |
| Orientation | Broad technical and managerial security knowledge | Security management, governance and program leadership |
| Structure | 8 domains | 4 domains |
| Exam format | Computerized adaptive test (CAT); item count varies within a published range, about 3 hours (verify current range) | 150 multiple-choice questions, 4 hours |
| Passing standard | 700 out of 1000 | 450 on a scaled 200-800 scale |
| Experience requirement | 5 years cumulative, full-time, paid experience in at least 2 of the 8 domains; a single 1-year waiver is possible (degree or an approved credential, not combined) | 5 or more years of information security management experience (limited waivers exist; verify current rules) |
| Pass before experience? | Yes: become an **Associate of ISC2**, with 6 years from the exam date to earn the experience | Yes: pass the exam first, then apply with documented experience within the allowed window (5 years from the pass date) |
| Current outline status | CISSP outline effective April 15, 2024 remained current as of mid-2026 | Outline updated **effective November 3, 2026**; exams before that date use the 2022 outline |
| OT concentration | None (ISC2 concentrations are ISSAP, ISSEP, ISSMP, none OT-specific) | None |

**Behavior note:** Fees, item counts, waiver lists (ISC2 revised its approved waiver-credential list on April 1, 2026) and eligibility rules change periodically. Treat the table as a planning snapshot, not a substitute for the official candidate handbooks.

### CISSP Domains Through an OT Lens

The domain weights below reflect the outline effective April 15, 2024. Older study materials show different weights.

| Domain | Weight | OT-relevant emphasis |
| --- | --- | --- |
| 1. Security and Risk Management | 16% | Risk assessment that includes safety and physical consequence; regulatory drivers for critical infrastructure; business continuity for continuous processes |
| 2. Asset Security | 10% | Asset inventory for legacy PLCs, RTUs, HMIs, historians; data classification for process data and recipes |
| 3. Security Architecture and Engineering | 13% | Segmentation and defense in depth; ICS architecture; secure design of embedded and legacy devices (ICS/OT appears as a listed system type in this domain, but confirm in the current outline) |
| 4. Communication and Network Security | 13% | Industrial protocols (Modbus, DNP3, OPC, EtherNet/IP, PROFINET), firewalls between zones, unidirectional gateways, secure remote access |
| 5. Identity and Access Management | 13% | Shared operator accounts, local device authentication, vendor remote access, privileged access to engineering workstations |
| 6. Security Assessment and Testing | 12% | Passive assessment techniques; careful active scanning because fragile devices can fail under probing; test-bed validation before production |
| 7. Security Operations | 13% | OT monitoring, incident response coordinated with operations, patching under maintenance windows, backup and recovery of controller logic |
| 8. Software Development Security | 10% | Secure PLC and firmware development; supplier secure development lifecycle |

**Emphasis for OT candidates:** Domains 3, 4, 5 and 7 carry the most direct OT overlap. Together they contribute about 52% of the exam weight, which lets you study the general material and the OT application in the same sessions.

### CISM Domains Through an OT Lens

CISM keeps four domains through the November 2026 update but shifts weights slightly and adds **enterprise architecture** and **information security architecture** content areas, with more emphasis on strategy and program development.

| Domain | Weight (outline through Nov 2, 2026) | Weight (outline from Nov 3, 2026) | OT-relevant emphasis |
| --- | --- | --- | --- |
| 1. Information Security Governance | 17% | 18% | Aligning security strategy with plant safety and production goals; steering committees that include operations and engineering |
| 2. Information Security Risk Management | 20% | 20% | Quantifying consequence in safety, environmental, and downtime terms; risk acceptance for unpatchable systems |
| 3. Information Security Program | 33% | 33% | Building an OT security program: asset inventory, control frameworks, supplier requirements, metrics |
| 4. Incident Management | 30% | 29% | Joint IT/OT incident response, safe-state decisions, regulator notification, recovery of process operations |

Weights come from published summaries of the ISACA outlines. Verify against ISACA's exam content outline for your exam date. The new architecture content areas are relevant to OT because a security manager is expected to understand technologies in scope, which for OT includes control-system architecture.

### The OT Overlay

Both certifications treat OT lightly, so add the following knowledge layers.

#### Architecture Reference: The Purdue Model

The **Purdue Enterprise Reference Architecture** organizes industrial systems into hierarchical levels:

| Level | Function |
| --- | --- |
| 0 | Physical process: sensors, actuators |
| 1 | Basic control: PLCs, RTUs, safety controllers |
| 2 | Area supervisory control: HMIs, local SCADA |
| 3 | Site operations: historians, engineering workstations, manufacturing operations management |
| 3.5 | Industrial DMZ between IT and OT (commonly added) |
| 4-5 | Enterprise business and IT networks |

Segmentation between levels, especially at the industrial DMZ, is the foundation of most OT network security designs.

#### Standards and Frameworks

| Standard or framework | Role in an OT specialization |
| --- | --- |
| **ISA/IEC 62443** | Series for IACS security: program requirements, risk assessment, zones and conduits, system and component security requirements, secure development lifecycle |
| **NIST SP 800-82 (Rev. 3)** | Guide to OT security, covering OT architectures, risks and recommended safeguards |
| **NIST Cybersecurity Framework** | Governance-level structure that maps well to CISM domains |
| **NERC CIP** | Mandatory reliability standards for the North American bulk electric system (jurisdiction-specific) |
| **IEC 61511 / IEC 61508** | Functional safety standards that influence how security and safety interact |

A refresher on **zones and conduits**: a *zone* groups assets with common security requirements, and a *conduit* is a defined communication path between zones. Security level targets are assigned per zone or conduit.

#### OT-Specific Credentials to Pair With CISSP or CISM

| Credential | Focus | Fit |
| --- | --- | --- |
| ISA/IEC 62443 Cybersecurity Certificate Program (Fundamentals, Risk Assessment, Design, Maintenance, Expert) | Applying 62443 across the IACS lifecycle | Directly maps to standards-driven OT work |
| GIAC GICSP | Foundational ICS security spanning IT, engineering and cybersecurity | Cross-disciplinary entry credential |
| GIAC GRID | Industrial incident response and defense | Complements CISM Domain 4 |
| GIAC GCIP | Critical infrastructure protection, focused on NERC CIP | Relevant mainly to the North American power sector |
| Vendor or product training (e.g., control system vendors) | Platform-specific configuration | Depth for hands-on roles |

Course titles, availability and prerequisites vary. Verify current details with each issuer.

### Layering Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-labelledby="t">
<title id="t">Layered OT security credential model (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Layered OT Security Credential Model (svg_diagram)</text>
<rect x="60" y="45" width="520" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="320" y="72" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Governance layer: CISM</text>
<text x="320" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1e3a8a">Program, risk, incident management, safety-aligned strategy</text>
<rect x="60" y="115" width="520" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="320" y="142" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#14532d">Engineering layer: CISSP</text>
<text x="320" y="162" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#14532d">Architecture, networks, IAM, operations across eight domains</text>
<rect x="60" y="185" width="520" height="60" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="320" y="212" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#78350f">OT layer: ISA/IEC 62443, GICSP, GRID, vendor training</text>
<text x="320" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#78350f">Purdue model, industrial protocols, zones and conduits, safety context</text>
<text x="320" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Hands-on lab and plant experience underpins every layer</text>
</svg>

### Certification Pathways

```mermaid
flowchart TD
    S[Starting point] --> Q{Experience level}
    Q -->|Student or early career| A[Build OT foundations<br/>Purdue model, IEC 62443 basics, home lab]
    Q -->|3-5 years security| B[Choose focus]
    Q -->|5+ years, leading programs| C[CISM plus OT overlay]
    A --> A1[ISA/IEC 62443 Fundamentals or GICSP]
    A1 --> A2[CISSP exam as Associate of ISC2<br/>or CISM exam before experience is complete]
    B -->|Technical or architecture path| D[CISSP plus 62443 Design or Risk Assessment]
    B -->|Management path| C
    D --> E[Add incident response credential such as GRID]
    C --> F[Add 62443 Risk Assessment and Maintenance]
    A2 --> G[Convert to full certification<br/>as experience accrues]
    E --> H[OT security architect or lead]
    F --> I[OT security manager or CISO track]
    G --> H
```

### Worked Example: Exam Logic Versus Plant Reality

**Scenario:** A vulnerability scan report identifies a critical remote-code-execution flaw in the firmware of a PLC that controls a chlorine dosing process at a water treatment plant. The vendor has released a patch, but applying it requires a controller restart and a re-validation of control logic.

**Exam-style reasoning (both CISSP and CISM)**

1. Identify the risk: assess likelihood (network reachability, exploit availability) and consequence (safety, environmental and service impact).
2. Follow the governance process: consult the asset owner, operations and change management. Do not act unilaterally.
3. Choose the risk treatment that is best aligned with business and safety objectives: mitigate, transfer, accept or avoid.
4. Prefer the **best** answer, which is usually the one that involves management approval and a documented process.

**OT-informed reasoning**

1. Confirm reachability. If the PLC sits in a properly segmented zone behind an industrial firewall with no inbound routes from untrusted networks, the *effective* likelihood may be far lower than the scanner's severity score suggests.
2. Apply **compensating controls** immediately: tighten firewall rules to the zone, disable unnecessary services, restrict engineering workstation access, and add passive monitoring for exploitation attempts.
3. Schedule the patch for the next planned outage after **testing on a non-production or staging controller**, with a rollback plan and operator involvement.
4. Document the temporary risk acceptance with an expiry date and an accountable owner.

The combined answer satisfies the exam's process-oriented logic while respecting plant realities. The two approaches agree on *who decides and how*, and the OT overlay determines *what controls are feasible*.

**Formal risk expression**

$$Risk = Likelihood \times Consequence$$

In OT contexts, consequence weighting is often dominated by safety and environmental terms, so a moderate likelihood can still yield unacceptable risk. Conversely, strong segmentation reduces likelihood without touching the controller.

### Study Planning

A simple way to allocate study hours proportionally to exam weights is:

$$h_i = H \times \frac{w_i}{\sum_{j} w_j}$$

where $H$ is total study hours and $w_i$ is the weight of domain $i$. The script below applies it to the CISSP outline and then lets you add extra hours for OT-heavy domains.

```python
CISSP_WEIGHTS = {
    "1 Security and Risk Management": 16,
    "2 Asset Security": 10,
    "3 Security Architecture and Engineering": 13,
    "4 Communication and Network Security": 13,
    "5 Identity and Access Management": 13,
    "6 Security Assessment and Testing": 12,
    "7 Security Operations": 13,
    "8 Software Development Security": 10,
}

OT_BONUS_HOURS = {  # extra hours for OT overlay reading and labs
    "3 Security Architecture and Engineering": 8,
    "4 Communication and Network Security": 8,
    "5 Identity and Access Management": 4,
    "7 Security Operations": 8,
}

def plan(total_hours, weights, bonus):
    total_w = sum(weights.values())
    rows = []
    for domain, w in weights.items():
        base = total_hours * w / total_w
        extra = bonus.get(domain, 0)
        rows.append((domain, base, extra, base + extra))
    return rows

for domain, base, extra, total in plan(160, CISSP_WEIGHTS, OT_BONUS_HOURS):
    print(f"{domain:<42} base={base:5.1f}  OT={extra:>2}  total={total:5.1f}")
```

**Output**

```text
1 Security and Risk Management             base= 25.6  OT= 0  total= 25.6
2 Asset Security                           base= 16.0  OT= 0  total= 16.0
3 Security Architecture and Engineering    base= 20.8  OT= 8  total= 28.8
4 Communication and Network Security       base= 20.8  OT= 8  total= 28.8
5 Identity and Access Management           base= 20.8  OT= 4  total= 24.8
6 Security Assessment and Testing          base= 19.2  OT= 0  total= 19.2
7 Security Operations                      base= 20.8  OT= 8  total= 28.8
8 Software Development Security            base= 16.0  OT= 0  total= 16.0
```

The 160-hour total and the OT bonus hours are illustrative planning values, not recommendations from either certifying body. Adjust them to your background.

**Preparation guidance**

- **Pick the exam date first, then match materials to the outline in force on that date.** This matters especially for CISM, where the outline changes on November 3, 2026.
- **Learn the exam mindset.** Both exams reward risk-based, management-aligned answers ("what should a security manager do first?"). Keep that separate from what an engineer might do at 2 a.m. in a plant.
- **Build an OT lab.** A soft PLC, an HMI, a historian and a virtual firewall let you rehearse segmentation, monitoring and change control.
- **Practice translating.** Rewrite an IT-style finding (for example, "unpatched critical CVE") as an OT-style risk statement with safety, availability and compensating controls.

### Maintenance and Continuing Education

Both credentials require ongoing continuing professional education (CPE) and annual maintenance fees. The commonly cited pattern is a three-year cycle with a total CPE target and a minimum per year, but exact hours, fees and reporting rules change, so verify them with ISC2 and ISACA. OT activities that plausibly qualify for CPE credit (subject to each body's rules) include ICS-focused training, conference attendance, published research and mentoring.

### Choosing Between CISSP, CISM, or Both

| If your goal is... | Lean toward | Reasoning |
| --- | --- | --- |
| OT security architect or engineer | CISSP plus 62443 and/or GICSP | Technical breadth plus industrial specificity |
| OT security program manager or CISO | CISM plus 62443 risk and maintenance certificates | Governance and program depth plus standards fluency |
| Consultant covering technical and managerial engagements | Both, sequenced by experience | Broad credibility across audiences |
| Early career with limited experience | An OT foundation credential first, then whichever exam route fits | Both exams allow passing before experience is complete, but the credential is only conferred after the requirement is met |

### Common Pitfalls

- Assuming CISSP or CISM alone signals OT competence to hiring managers in industrial sectors.
- Applying IT patching and scanning norms to OT devices without considering fragility and process safety.
- Studying with outdated materials after an outline change.
- Treating "best answer" exam logic as a rulebook for plant operations, or the reverse.
- Underestimating experience requirements, especially CISM's management-focused experience, and the record-keeping needed to document it.
- Overlooking jurisdiction-specific requirements: NERC CIP, for example, applies to specific North American entities and not universally.

**Conclusion**

CISSP and CISM each contribute a distinct layer to an OT security career: CISSP for engineering breadth and CISM for management and governance. Neither carries OT specialization itself, so the specialization comes from pairing them with industrial standards (ISA/IEC 62443, NIST SP 800-82), OT-specific credentials and practical lab or plant experience. The exams reward risk-aligned, process-oriented reasoning, and your OT knowledge tells you which controls are feasible in a live process. Plan around the outline dates, confirm current requirements with ISC2 and ISACA, and choose the sequence that fits your experience level and target role.

**Related Topics**

- ISA/IEC 62443 Cybersecurity Certificate Program
- GIAC GICSP, GRID and GCIP credentials
- Purdue model and industrial DMZ design
- NIST SP 800-82 Rev. 3 OT security guidance
- Zones, conduits and security level targets
- OT incident response and safe-state decision making
- Building a home OT security lab
- Mapping CISM governance to IEC 62443-2-1 security programs
- NERC CIP compliance fundamentals
- ISC2 Associate pathway and ISACA experience documentation