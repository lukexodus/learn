## Digital Operational Resilience Act and NIS2 Directive


### Overview

The **Digital Operational Resilience Act (DORA)**, Regulation (EU) 2022/2554, and the **Network and Information Security Directive 2 (NIS2)**, Directive (EU) 2022/2555, are the two main pillars of EU law on cyber and operational resilience. Both entered into force on 16 January 2023. They share goals: raise cybersecurity and resilience baselines, make senior management accountable, standardize incident reporting, and manage dependence on suppliers. They differ in legal form, audience, and depth.

- **DORA** is a directly applicable *regulation* for the EU financial sector and for the ICT providers that serve it. It is detailed and prescriptive, with supporting technical standards.
- **NIS2** is a *directive* covering many sectors of the economy (energy, transport, health, digital infrastructure, manufacturing, and others). Member States must transpose it into national law, so details vary by country.
- Where both could apply, DORA acts as the sector-specific rule (*lex specialis*) for financial entities, and NIS2's risk-management and reporting duties are generally displaced for them. Confirm the position under the relevant national transposition.

This is a technical-educational summary, not legal advice. Article references, thresholds, and dates should be verified against the official texts on EUR-Lex and current supervisory guidance.

| Dimension | DORA | NIS2 |
| --- | --- | --- |
| Legal instrument | Regulation, directly applicable | Directive, transposed nationally |
| Applies from | 17 January 2025 | Transposition deadline 17 October 2024; national dates vary |
| Audience | Financial entities and their ICT third-party service providers | Essential and important entities in listed sectors, plus certain size-independent categories |
| Core risk requirement | Detailed ICT risk management framework (Articles 5 to 16) and supporting technical standards | Cybersecurity risk-management measures, all-hazards approach (Article 21) |
| Incident reporting | Major ICT-related incidents: initial, intermediate, final reports | Significant incidents: early warning, notification, intermediate, final reports |
| Resilience testing | Annual testing; threat-led penetration testing (TLPT) at least every three years for designated entities | Effectiveness assessment of measures; no mandated TLPT regime |
| Third-party risk | Extensive: register of information, mandatory contract terms, exit strategies, EU oversight of critical providers | Supply-chain security measures, coordinated EU risk assessments of critical supply chains |
| Management accountability | Management body approves and bears ultimate responsibility | Management bodies approve measures, may be held liable, must be trained |
| Supervision | Financial supervisors; ESAs oversee critical ICT providers | National competent authorities and CSIRTs, with EU coordination |
| Penalties | Set nationally; ESAs can impose periodic penalties on critical providers | Maximum administrative fines of at least EUR 10M or 2% of turnover (essential) and EUR 7M or 1.4% (important) |

### Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="760" height="270" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">DORA and NIS2 Key Milestones (svg_diagram)</text>
<line x1="40" y1="140" x2="725" y2="140" stroke="#444444" stroke-width="3" />
<polygon points="725,134 739,140 725,146" fill="#444444" />
<line x1="70" y1="104" x2="70" y2="133" stroke="#888888" />
<circle cx="70" cy="140" r="7" fill="#6a1b9a" />
<text x="70" y="58" text-anchor="middle" font-weight="bold" fill="#222222">16 Jan 2023</text>
<text x="70" y="75" text-anchor="middle" fill="#222222">NIS2 and DORA</text>
<text x="70" y="91" text-anchor="middle" fill="#222222">enter into force</text>
<line x1="170" y1="147" x2="170" y2="176" stroke="#888888" />
<circle cx="170" cy="140" r="7" fill="#1565c0" />
<text x="170" y="193" text-anchor="middle" font-weight="bold" fill="#222222">17 Oct 2024</text>
<text x="170" y="210" text-anchor="middle" fill="#222222">NIS2 transposition</text>
<text x="170" y="226" text-anchor="middle" fill="#222222">deadline</text>
<line x1="270" y1="104" x2="270" y2="133" stroke="#888888" />
<circle cx="270" cy="140" r="7" fill="#2e7d32" />
<text x="270" y="58" text-anchor="middle" font-weight="bold" fill="#222222">17 Jan 2025</text>
<text x="270" y="75" text-anchor="middle" fill="#222222">DORA applies</text>
<line x1="370" y1="147" x2="370" y2="176" stroke="#888888" />
<circle cx="370" cy="140" r="7" fill="#2e7d32" />
<text x="370" y="193" text-anchor="middle" font-weight="bold" fill="#222222">18 Nov 2025</text>
<text x="370" y="210" text-anchor="middle" fill="#222222">First 19 critical ICT</text>
<text x="370" y="226" text-anchor="middle" fill="#222222">providers designated</text>
<line x1="470" y1="104" x2="470" y2="133" stroke="#888888" />
<circle cx="470" cy="140" r="7" fill="#e65100" />
<text x="470" y="58" text-anchor="middle" font-weight="bold" fill="#222222">19 Nov 2025</text>
<text x="470" y="75" text-anchor="middle" fill="#222222">Digital Omnibus</text>
<text x="470" y="91" text-anchor="middle" fill="#222222">package proposed</text>
<line x1="570" y1="147" x2="570" y2="176" stroke="#888888" />
<circle cx="570" cy="140" r="7" fill="#1565c0" />
<text x="570" y="193" text-anchor="middle" font-weight="bold" fill="#222222">20 Jan 2026</text>
<text x="570" y="210" text-anchor="middle" fill="#222222">NIS2 targeted</text>
<text x="570" y="226" text-anchor="middle" fill="#222222">amendments proposed</text>
<line x1="670" y1="104" x2="670" y2="133" stroke="#888888" />
<circle cx="670" cy="140" r="7" fill="#1565c0" />
<text x="670" y="58" text-anchor="middle" font-weight="bold" fill="#222222">8 Jul 2026</text>
<text x="670" y="75" text-anchor="middle" fill="#222222">Four Member States</text>
<text x="670" y="91" text-anchor="middle" fill="#222222">referred to the CJEU</text>
<circle cx="230" cy="255" r="6" fill="#6a1b9a" />
<text x="242" y="259" fill="#222222">Both</text>
<circle cx="300" cy="255" r="6" fill="#1565c0" />
<text x="312" y="259" fill="#222222">NIS2</text>
<circle cx="370" cy="255" r="6" fill="#2e7d32" />
<text x="382" y="259" fill="#222222">DORA</text>
<circle cx="440" cy="255" r="6" fill="#e65100" />
<text x="452" y="259" fill="#222222">Cross-cutting proposal</text>
</svg>

### Applicability and Scope

#### DORA

DORA applies to a broad list of regulated financial entities (Article 2), including:

- Credit institutions, payment institutions, e-money institutions, and account information service providers
- Investment firms and crypto-asset service providers (under the Markets in Crypto-Assets Regulation)
- Central securities depositories, central counterparties, trading venues, and trade repositories
- Managers of alternative investment funds and management companies
- Insurance and reinsurance undertakings and certain insurance intermediaries
- Institutions for occupational retirement provision
- Credit rating agencies, administrators of critical benchmarks, crowdfunding service providers, and securitisation repositories
- ICT third-party service providers, indirectly through contract terms and directly if designated as critical

**Proportionality** (Article 4) requires entities to apply the rules in line with their size, risk profile, and the nature, scale, and complexity of their services. Eligible small and non-interconnected entities and microenterprises may use a **simplified ICT risk management framework** (Article 16).

#### NIS2

NIS2 applies mainly through a **sector test** and a **size test**:

- **Annex I (sectors of high criticality):** energy, transport, banking, financial market infrastructure, health, drinking water, waste water, digital infrastructure, ICT service management (business-to-business), public administration, and space.
- **Annex II (other critical sectors):** postal and courier services, waste management, chemicals, food, manufacturing (medical devices, electronics, electrical equipment, machinery, motor vehicles, other transport equipment), digital providers (online marketplaces, search engines, social networking platforms), and research.
- **Size-cap rule:** in general, medium-sized and large entities in those sectors are in scope. Small and micro entities are excluded unless a special rule applies.
- **Size-independent categories:** for example, providers of DNS services, top-level domain name registries, qualified trust service providers, public electronic communications network providers, and sole providers of a service critical to society.
- **Essential entities:** broadly, large entities in Annex I plus specified categories. They face proactive (*ex ante*) and reactive (*ex post*) supervision.
- **Important entities:** other in-scope medium and large entities. They face reactive (*ex post*) supervision.

The Commission Implementing Regulation (EU) 2024/2690 sets detailed technical and methodological requirements and significant-incident criteria for certain digital entities, such as cloud computing providers, data centre service providers, managed service providers, content delivery networks, DNS providers, and online marketplaces [verify current consolidated text].

**Example: simplified NIS2 category screening (Python)**

```python
def nis2_category(annex, employees, turnover_m, balance_m):
    small_or_micro = employees < 50 and (turnover_m <= 10 or balance_m <= 10)
    large = employees >= 250 or (turnover_m > 50 and balance_m > 43)
    if small_or_micro:
        return "out of scope (size-cap rule; special categories excepted)"
    if annex == "I":
        return "essential" if large else "important"
    return "important"


cases = [
    ("Energy grid operator", "I", 300, 80, 70),
    ("Regional rail operator", "I", 120, 30, 25),
    ("Machinery manufacturer", "II", 400, 200, 150),
    ("Small food packager", "II", 20, 4, 3),
]

for name, annex, emp, turnover, balance in cases:
    print(f"{name:<28}-> {nis2_category(annex, emp, turnover, balance)}")
```

**Output**

```text
Energy grid operator        -> essential
Regional rail operator      -> important
Machinery manufacturer      -> important
Small food packager         -> out of scope (size-cap rule; special categories excepted)
```

The function is a teaching simplification. It ignores partner and linked-enterprise aggregation, size-independent categories, national extensions, and the Annex II treatment of specific sub-sectors. Real determinations require legal analysis of the group structure and the exact activities.

```mermaid
flowchart TD
    A["Organization"] --> B{"Financial entity type listed in DORA Article 2?"}
    A --> P{"Provides ICT services to financial entities?"}
    B -->|"Yes"| C["DORA applies. NIS2 risk-management and reporting duties generally displaced, confirm national law"]
    B -->|"No"| D{"In a NIS2 Annex I or II sector, or a special category?"}
    D -->|"No"| E["Outside NIS2 core scope. Check national extensions and customer contracts"]
    D -->|"Yes"| F{"Medium or large, or size-independent category?"}
    F -->|"No"| G["Generally out of scope unless designated nationally"]
    F -->|"Yes"| H{"Annex I and large, or special essential category?"}
    H -->|"Yes"| I["Essential entity: ex ante and ex post supervision"]
    H -->|"No"| J["Important entity: ex post supervision"]
    P -->|"Yes"| L["Contractual DORA obligations flow down. Direct ESA oversight if designated critical. NIS2 may also apply to the provider itself"]
    P -->|"No"| M["No direct DORA link"]
```

### DORA: Five Pillars

#### Pillar 1: ICT Risk Management (Articles 5 to 16)

**Key Points**

- **Governance (Article 5):** the management body defines, approves, oversees, and is ultimately responsible for the ICT risk management framework. Members must maintain sufficient knowledge and skills, including through regular training.
- **Framework (Articles 6 to 8):** a documented ICT risk management framework with strategies, policies, procedures, and tools. It includes an asset inventory of information assets and ICT assets, identification of critical or important functions, dependency mapping, and regular risk assessment. A control function with appropriate independence and a three-lines (or equivalent) internal control model is expected, with internal audit review.
- **Protection and prevention (Article 9):** security policies covering access control, strong authentication, encryption, network security, patching, and change management.
- **Detection (Article 10):** mechanisms to detect anomalous activity, multiple layers of control, and criteria to trigger response.
- **Response and recovery (Article 11):** ICT business continuity policy, response and recovery plans, and tests at least yearly.
- **Backup and restoration (Article 12):** backup policies and restoration procedures, with recovery time and recovery point objectives. Restoration must not endanger network security or data integrity. Redundant ICT capacity may be required for critical functions.
- **Learning and evolving (Article 13):** post-incident reviews, lessons learned, and ICT security awareness and digital resilience training for staff and management.
- **Communication (Article 14):** crisis communication plans and responsible disclosure.
- **Simplified framework (Article 16):** lighter requirements for eligible smaller entities.

Detailed content is specified in the technical standard Commission Delegated Regulation (EU) 2024/1774 [verify].

#### Pillar 2: ICT-Related Incident Management, Classification, and Reporting (Articles 17 to 23)

- Entities need an incident management process covering detection, logging, classification, escalation, response, root-cause analysis, and communication.
- **Classification** uses criteria such as clients and counterparts affected, transactions affected, duration and downtime, geographical spread, data losses, criticality of services affected, and economic impact. Commission Delegated Regulation (EU) 2024/1772 specifies materiality thresholds [verify thresholds].
- **Major ICT-related incidents** must be reported to the competent authority. **Significant cyber threats** may be notified voluntarily.
- Content, templates, and time limits are set in Commission Delegated Regulation (EU) 2025/301 and Implementing Regulation (EU) 2025/302 [verify].

Reporting sequence (as specified in the technical standards):

1. **Initial notification:** within 4 hours of classifying the incident as major, and no later than 24 hours after becoming aware of it.
2. **Intermediate report:** within 72 hours of the initial notification, with updates when the status changes materially.
3. **Final report:** within one month after the latest updated intermediate report, once root-cause analysis is complete.

$$t_{initial} \le \min\left(t_{classified} + 4\,\text{h},\; t_{aware} + 24\,\text{h}\right)$$



$$t_{intermediate} \le t_{initial\ submitted} + 72\,\text{h}$$

Where a major incident affects the financial interests of clients, entities must also inform clients without undue delay and share mitigation measures.

#### Pillar 3: Digital Operational Resilience Testing (Articles 24 to 27)

- A risk-based **testing program** forms part of the risk management framework. Tests of ICT tools and systems supporting critical or important functions must be performed at least yearly.
- Article 25 lists test types: vulnerability assessments and scans, open-source analyses, network security assessments, gap analyses, physical security reviews, questionnaires and scanning software, source code reviews where feasible, scenario-based tests, compatibility testing, performance testing, end-to-end testing, and penetration testing.
- **Threat-Led Penetration Testing (TLPT)** (Article 26) is required at least every three years for entities identified by authorities as significant. It follows an intelligence-led red team approach modeled on the TIBER-EU framework, with live production systems, a defined scope of critical functions, and external testers. Commission Delegated Regulation (EU) 2025/1190 specifies the methodology [verify].
- Article 27 sets requirements for testers (suitability, certification, professional indemnity, confidentiality, and rules on independence).
- Where ICT third-party providers are in scope of a TLPT, the entity must ensure their participation, and pooled testing arrangements can be used.

#### Pillar 4: ICT Third-Party Risk Management (Articles 28 to 44)

**Principles (Article 28)**

- Financial entities remain fully responsible for compliance, even when functions are outsourced.
- They maintain a **strategy** on ICT third-party risk, a **policy** on the use of ICT services supporting critical or important functions, and a **register of information** covering all contractual arrangements.
- They assess concentration risk before entering contracts (Article 29), perform due diligence, and monitor providers throughout the contract life.
- They define **exit strategies** and transition plans for critical or important functions, and need termination rights in defined circumstances (for example, material breach or impediments to oversight).

**Register of information:** standard templates are set in Implementing Regulation (EU) 2024/2956 [verify]. The register links the entity, its functions, the ICT services, the providers, and subcontractors. Competent authorities use it to supervise concentration and to feed the designation of critical providers.

**Key contractual provisions (Article 30)**

| Applies to | Provisions |
| --- | --- |
| All ICT contracts | Clear description of services and locations of processing and storage; data protection and availability, integrity, confidentiality terms; access, recovery, and return of data upon insolvency or termination; service level descriptions; assistance in incidents at no extra cost or at a pre-agreed cost; cooperation with authorities; termination rights; participation in security awareness and resilience training |
| Contracts for critical or important functions (in addition) | Precise quantitative and qualitative performance targets in service levels; notice periods and reporting obligations; business contingency plans and testing; ICT security measures; participation in the entity's TLPT; unrestricted rights of access, inspection, and audit; exit strategies with mandatory adequate transition periods |

Subcontracting conditions are detailed in Commission Delegated Regulation (EU) 2025/532 [verify].

**Oversight of critical ICT third-party providers (Articles 31 to 44)**

- The European Supervisory Authorities (ESAs: EBA, EIOPA, ESMA) designate critical ICT third-party providers (CTPPs) based on systemic impact, importance of dependent entities, reliance on the provider for critical functions, and degree of substitutability.
- Each CTPP has a **Lead Overseer** who assesses the provider's risk management, can request information, conduct investigations and inspections, and issue recommendations. A Joint Oversight Forum coordinates. Oversight fees apply.
- CTPPs face periodic penalty payments for non-compliance with Lead Overseer measures (up to 1 percent of average daily worldwide turnover per day for a defined period) [verify details].
- Designation does not reduce a financial entity's own accountability.

#### Pillar 5: Information Sharing (Article 45)

Financial entities may exchange cyber threat information and intelligence, including indicators of compromise, tactics, techniques, and procedures, within trusted communities and subject to data protection, competition, and confidentiality rules. They must notify competent authorities when they participate.

#### Supervision and Penalties

Competent authorities (national financial supervisors, with the ECB for significant banks under the single supervisory mechanism) have powers to access documents, conduct inspections, and require corrective measures. Member States set administrative penalties and remedial measures, which may include public statements and, in some jurisdictions, criminal penalties.

**Example: ICT third-party register entry (YAML sketch)**

```yaml
- contractual_arrangement_id: "ARR-2026-0173"
  financial_entity: "Example Bank AG"
  ict_service_provider: "Example Cloud Services B.V."
  service_type: "IaaS and managed database hosting"
  functions_supported:
    - id: "F-PAY-01"
      name: "Retail payment processing"
      critical_or_important: true
  data_location: ["EU-West", "EU-Central"]
  subcontractors:
    - name: "Example Colocation GmbH"
      service: "Data centre facilities"
      supports_critical_function: true
  contract:
    start: "2025-03-01"
    notice_period_days: 180
    audit_rights: true
    tlpt_participation_clause: true
    exit_plan_documented: true
    exit_plan_last_tested: "2026-05-14"
    termination_rights: [material_breach, regulatory_instruction, impediment_to_oversight]
  substitutability: "difficult"
  concentration_assessment: "reviewed 2026-06-30, medium"
  designated_ctpp: true
```

The field names are an illustrative paraphrase and not the official register template. Use the templates in the implementing technical standard for supervisory submission.

### NIS2: Core Obligations

**Governance and accountability (Article 20)**

- Management bodies must approve the cybersecurity risk-management measures and oversee their implementation.
- They can be held liable for infringements, and must follow training to gain sufficient knowledge to assess cyber risk. Entities are encouraged to offer similar training to employees.
- For essential entities, authorities can in some cases temporarily prohibit individuals at chief executive level or legal representative level from exercising managerial functions in cases of repeated non-compliance, as provided in national law.

**Risk-management measures (Article 21)**

Entities must take appropriate and proportionate technical, operational, and organizational measures, based on an **all-hazards approach**, covering at least:

| Article 21(2) | Measure | Typical implementation evidence |
| --- | --- | --- |
| (a) | Policies on risk analysis and information system security | Risk assessment methodology, security policy suite |
| (b) | Incident handling | Incident response plan, playbooks, logs, exercise records |
| (c) | Business continuity (backup management, disaster recovery) and crisis management | Continuity plans, restoration test reports, crisis roles |
| (d) | Supply chain security, including relationships with direct suppliers and service providers | Supplier risk assessments, contract security clauses, supplier monitoring |
| (e) | Security in acquisition, development, and maintenance of network and information systems, including vulnerability handling and disclosure | Secure development lifecycle, vulnerability management metrics, coordinated disclosure policy |
| (f) | Policies and procedures to assess the effectiveness of risk-management measures | Control testing, audits, security metrics |
| (g) | Basic cyber hygiene practices and cybersecurity training | Awareness program, completion and effectiveness data |
| (h) | Policies on cryptography and, where appropriate, encryption | Cryptographic standard, key management procedures |
| (i) | Human resources security, access control policies, and asset management | Joiner-mover-leaver process, privileged access reviews, asset inventory |
| (j) | Multi-factor or continuous authentication, secured voice, video, and text communications, and secured emergency communication systems where appropriate | MFA coverage, secure communication tooling |

Entities must also take into account the vulnerabilities specific to each direct supplier, the overall quality of suppliers' products and cybersecurity practices, and results of coordinated risk assessments of critical supply chains (Article 22).

**Incident reporting (Article 23)**

A **significant incident** is, broadly, one that has caused or can cause severe operational disruption or financial loss for the entity, or that has affected or can affect others by causing considerable material or non-material damage. Notification goes to the national CSIRT or competent authority, and in some cases to service recipients.

1. **Early warning:** without undue delay and within 24 hours of becoming aware, indicating whether an unlawful or malicious act is suspected and whether there is cross-border impact.
2. **Incident notification:** within 72 hours of becoming aware, updating the early warning with an initial assessment, including severity, impact, and indicators of compromise where available.
3. **Intermediate report:** on request of the authority or CSIRT.
4. **Final report:** within one month of the incident notification, with a detailed description, root cause, mitigation, and cross-border impact.
5. **Progress report and later final report** if the incident is still ongoing at the one-month point.

$$t_{early\ warning} \le t_{aware} + 24\,\text{h}, \qquad t_{notification} \le t_{aware} + 72\,\text{h}$$

**Supervision and enforcement (Articles 32 to 36)**

- Authorities can conduct on-site inspections, off-site supervision, security audits, security scans, and information requests, and can issue binding instructions and warnings.
- **Maximum administrative fines** (Article 34): at least EUR 10 million or 2% of total worldwide annual turnover of the preceding financial year, whichever is higher, for essential entities, and at least EUR 7 million or 1.4% for important entities. Member States may set higher ceilings.

$$F_{max}^{essential} = \max(10\,\text{M EUR},\; 0.02 \times T), \qquad F_{max}^{important} = \max(7\,\text{M EUR},\; 0.014 \times T)$$

where $T$ is the undertaking's total worldwide annual turnover for the preceding financial year.

**Other elements**

- National cybersecurity strategies, competent authorities, single points of contact, CSIRTs, and national crisis management frameworks (Articles 7 to 10).
- EU-level cooperation: the Cooperation Group, the CSIRTs network, and the European cyber crisis liaison organisation network (EU-CyCLONe).
- A **registry of entities** operated by ENISA for certain digital entities, and a database of domain name registration data.
- Jurisdiction (Article 26) generally follows the Member State of establishment, with exceptions for certain digital infrastructure and digital service providers (main establishment) and for providers offering services in several Member States.

**Example: incident deadlines and fine ceilings (Python)**

```python
from datetime import datetime, timedelta, timezone

UTC = timezone.utc


def dora_initial_deadline(aware, classified):
    return min(classified + timedelta(hours=4), aware + timedelta(hours=24))


def nis2_fine_ceiling(turnover_eur, essential=True):
    floor, pct = (10_000_000, 0.02) if essential else (7_000_000, 0.014)
    return max(floor, pct * turnover_eur)


aware = datetime(2026, 10, 5, 2, 0, tzinfo=UTC)
classified = datetime(2026, 10, 5, 15, 0, tzinfo=UTC)
initial_submitted = datetime(2026, 10, 5, 18, 30, tzinfo=UTC)

rows = [
    ("DORA initial notification due", dora_initial_deadline(aware, classified)),
    ("DORA intermediate report due", initial_submitted + timedelta(hours=72)),
    ("NIS2 early warning due", aware + timedelta(hours=24)),
    ("NIS2 incident notification due", aware + timedelta(hours=72)),
]
for label, due in rows:
    print(f"{label:<31}: {due:%Y-%m-%d %H:%M} UTC")

print()
print("Maximum fine ceilings (EUR millions)")
print(f"{'Turnover':>10}{'Essential':>12}{'Important':>12}")
for t in (200e6, 800e6, 2000e6):
    e = nis2_fine_ceiling(t, True) / 1e6
    i = nis2_fine_ceiling(t, False) / 1e6
    print(f"{t / 1e6:>10,.0f}{e:>12,.1f}{i:>12,.1f}")
```

**Output**

```text
DORA initial notification due  : 2026-10-05 19:00 UTC
DORA intermediate report due   : 2026-10-08 18:30 UTC
NIS2 early warning due         : 2026-10-06 02:00 UTC
NIS2 incident notification due : 2026-10-08 02:00 UTC

Maximum fine ceilings (EUR millions)
  Turnover   Essential   Important
       200        10.0         7.0
       800        16.0        11.2
     2,000        40.0        28.0
```

The incident scenario is illustrative, and an entity would normally fall under only one of the two regimes. The fine figures are statutory *ceilings*, not expected penalties. Actual fines depend on proportionality, national law, and the circumstances.

### Convergence Mapping

Organizations subject to one regime, or operating across both (for example, a financial group with non-financial subsidiaries, or a cloud provider serving banks), benefit from a single control framework mapped to both texts.

| Capability | DORA | NIS2 | Common control basis (example) |
| --- | --- | --- | --- |
| Management accountability and training | Art. 5 | Art. 20 | Board-approved policy, annual training, documented oversight |
| Risk assessment and asset inventory | Arts. 6 to 8 | Art. 21(2)(a), (i) | ISO/IEC 27001 risk process; configuration management database |
| Protection controls and access management | Art. 9 | Art. 21(2)(e), (h), (i), (j) | Least privilege, MFA, encryption, patching |
| Detection and monitoring | Art. 10 | Art. 21(2)(b) | Security monitoring, threat intelligence |
| Incident management and reporting | Arts. 17 to 20 | Art. 21(2)(b), Art. 23 | One incident process with parallel regulatory report templates and clocks |
| Continuity, backup, recovery | Arts. 11, 12 | Art. 21(2)(c) | Business impact analysis, tested recovery against objectives |
| Testing and effectiveness assessment | Arts. 24 to 27 | Art. 21(2)(f) | Vulnerability scanning, penetration tests, exercises, audits |
| Third-party and supply chain | Arts. 28 to 44 | Art. 21(2)(d), Art. 22 | Supplier tiering, contract clauses, exit plans, monitoring |
| Training and awareness | Art. 13(6) | Art. 21(2)(g) | Role-based training program |
| Information sharing | Art. 45 | Art. 29 | Participation in sector information-sharing communities |

### Implementation Roadmap

```mermaid
flowchart LR
    S1["1. Scope and applicability analysis"] --> S2["2. Gap assessment against obligations"]
    S2 --> S3["3. Governance and accountability set-up"]
    S3 --> S4["4. Remediate controls, incident process, third-party contracts"]
    S4 --> S5["5. Test: recovery, red team or TLPT, exercises"]
    S5 --> S6["6. Evidence, registers, reporting readiness"]
    S6 --> S7["7. Monitor, review, improve"]
    S7 --> S2
```

1. **Scope:** determine which regime applies to each legal entity and activity, including national transposition details and group structures.
2. **Gap assessment:** map current controls to each obligation, rate maturity, and record gaps with owners.
3. **Governance:** assign a management-level owner, define reporting lines, schedule management training, and establish a regulatory change process.
4. **Remediation:** close priority gaps in the ICT risk framework, backup and recovery, incident classification and reporting, vulnerability management, and supplier contracts.
5. **Testing:** run recovery tests against defined objectives, scenario exercises with senior management, and (where required) TLPT or equivalent adversarial testing.
6. **Evidence and registers:** build the third-party register, keep audit-ready evidence, and rehearse regulatory notifications with templates and contact details.
7. **Continuous improvement:** track metrics, learn from incidents and tests, and adapt to regulatory change.

### Governance and Operating Model

| Role | Responsibilities |
| --- | --- |
| Management body | Approves framework and risk appetite, oversees implementation, completes training, accepts or rejects residual risk |
| Chief Information Security Officer or ICT risk function | Designs and maintains the framework, monitors compliance, reports to the management body |
| Compliance and legal | Interprets requirements, tracks national law, manages regulator contact |
| IT and security operations | Operate controls, detect and respond, test recovery |
| Procurement and vendor management | Tier suppliers, enforce contract terms, maintain the register |
| Business and service owners | Define critical functions, impact tolerances, and recovery objectives |
| Internal audit | Independent assurance of framework and controls |
| Communications | Crisis and customer communication |

### Metrics and Evidence

| Area | Example indicator |
| --- | --- |
| Incident reporting | Share of reportable incidents notified within regulatory time limits; time from detection to classification |
| Recovery | Share of critical functions with a recovery test passed in the last 12 months; actual versus target recovery time and recovery point |
| Testing | Open findings from penetration tests and exercises by age and severity; TLPT remediation closure rate |
| Vulnerability management | Critical vulnerabilities open beyond target remediation time |
| Third parties | Register completeness; share of critical contracts with all required clauses; share with a tested exit plan; concentration indicators |
| Governance | Management training completion; framework review date; policy exceptions |
| Awareness | Training coverage and measured behavior (such as phishing report rates) |
| Assurance | Audit findings closed on time |

### Recent Developments

This area is evolving, and the following points should be re-verified before relying on them.

- **Critical provider designation under DORA.** On 18 November 2025 the ESAs published a list of 19 critical ICT third-party providers, including major cloud providers, data centre operators, telecom providers, and specialist financial technology firms. The designations drew on registers of information submitted by financial entities, and providers assessed as critical were notified and could respond with a reasoned statement. The list is to be updated and republished annually, and providers not on it can request designation voluntarily. Oversight by joint examination teams of ESA and national authority staff includes annual risk analyses, reporting duties, and on-site inspections. Financial entities remain responsible for their own compliance whether or not a provider is designated. [EU regulators designate critical ICT third-party providers under DORA +3](https://www.tlt.com/insights-and-events/insight/eu-regulators-designate-critical-ict-third-party-providers-under-dora)
- **NIS2 transposition is uneven.** The Commission sent letters of formal notice to 23 Member States on 28 November 2024, and as of May 2026 one tracker counted 22 of 27 Member States with adopted transposing legislation. Counts differ between trackers and over time. On 8 July 2026 the Commission referred Ireland, Spain, France, and the Netherlands to the Court of Justice of the EU for not notifying full transposition and asked the Court for financial sanctions. France had still not completed its principal legislative transposition as of 6 August 2026. Compliance duties, registration deadlines, and supervisory maturity therefore differ by country. [NIS2 Transposition in 2026: Where Every EU Member State Stands (and What It Means for Cross-Border Business) +2](https://viktoria-compliance.eu/en/blog/nis2-transposition-status-eu-2026)
- **Proposed targeted amendments to NIS2.** On 20 January 2026 the Commission proposed targeted NIS2 amendments to simplify jurisdictional rules, streamline the collection of ransomware data, and support supervision of cross-border entities through a stronger coordinating role for ENISA. The proposal also introduces a "small mid-cap" category to lower compliance costs. It would extend scope to digital and business wallet providers, submarine infrastructure operators, and dual-use infrastructure regardless of size. Member States' national cybersecurity strategies would also have to include policies for migration to post-quantum cryptography. The proposal is moving through the ordinary legislative procedure, with a draft 12-month transposition period that may change during negotiations. [proposal directive regards simplification measures and alignment cybersecurity act +4](https://digital-strategy.ec.europa.eu/en/library/proposal-directive-regards-simplification-measures-and-alignment-cybersecurity-act)
- **Single entry point for incident reporting.** The Digital Omnibus package proposes a single reporting point operated by ENISA for incidents notified under NIS2, GDPR, and DORA, among other instruments. If adopted, organizations would be able to submit once and meet multiple notification duties, which makes a unified incident-data model more valuable. [matheson](https://www.matheson.com/insights/new-cybersecurity-package-proposed-by-european-commission/)
- **Related instruments to watch:** the Cyber Resilience Act (security of products with digital elements), the revised Cybersecurity Act proposal, the Critical Entities Resilience Directive (physical resilience), and the EU AI Act, which interact with the above in practice.

### Sustainability Considerations

- **Right-size resilience.** DORA and NIS2 require continuity and recovery proportionate to criticality, so reserve high-redundancy designs (active-active, hot standby) for critical or important functions and use lighter patterns elsewhere. This limits idle compute, storage, and energy use.
- **Concentration versus efficiency.** Large shared platforms are often more energy-efficient per workload, while regulators warn about concentration and lock-in. Treat this as an explicit trade-off in third-party strategy, and prefer portable architectures and tested exit plans so that provider changes do not force premature hardware replacement or large data transfers [Inference: the net environmental effect depends on the specific providers and architectures].
- **Efficient testing and evidence.** Automate evidence collection and recovery verification, tear down test environments promptly, and avoid duplicate registers and spreadsheets. Align retention of logs and evidence with legal need to avoid unnecessary storage.
- **Climate and physical risk.** Heat, flooding, and grid instability affect data centres and network paths, so include them in all-hazards risk assessments and continuity scenarios.
- **Supplier transparency.** Contract terms and due diligence can request energy, emissions, and hardware lifecycle information alongside security evidence, and sustainability reporting regimes may require entities to consider the financial effect of cyber and resilience risks.
- **People sustainability.** Overlapping reporting regimes and manual evidence work create fatigue. A single control framework and a unified incident process reduce the burden on security and compliance teams.

### Common Pitfalls

- Assuming NIS2 is uniform across the EU instead of checking national transposition, registration deadlines, and competent authorities.
- Treating DORA as an IT project, when it requires board accountability and business-owned definitions of critical functions.
- Incomplete or inaccurate third-party registers, especially missing subcontractors and fourth-party dependencies.
- Contracts with critical providers that lack audit, exit, TLPT participation, or termination terms.
- Untested exit strategies and recovery plans that exist only as documents.
- Slow or inconsistent incident classification, causing missed reporting clocks. Without pre-agreed criteria and a decision owner, the first hours are lost.
- Separate incident processes for security, privacy, and operational events, leading to duplicate or contradictory notifications.
- Confusing certification with compliance: ISO/IEC 27001 certification helps but does not by itself satisfy DORA or NIS2.
- Ignoring group structure: different legal entities may fall under different regimes.
- Over-reliance on a provider's designation or certification as evidence of the financial entity's own compliance.

**Conclusion**

DORA and NIS2 turn cyber resilience from good practice into a legal obligation with management accountability, regulated incident timelines, supply-chain scrutiny, and meaningful sanctions. DORA gives the financial sector a detailed, uniform rulebook backed by EU-level oversight of critical technology providers. NIS2 sets a broad, risk-based baseline for many sectors, implemented through national law that is still maturing and under active simplification at EU level. The efficient strategy for most organizations is a single, evidence-based control framework mapped to both texts, a unified incident and reporting process, a disciplined third-party program with tested exit plans, and regular testing of recovery and detection. Applied with proportionality and attention to environmental footprint, these requirements support the digital maturity and sustainability goals of a resilient organization.

**Related Topics**

- ICT third-party risk management, concentration risk, and exit planning
- Threat-led penetration testing and the TIBER-EU framework
- Incident classification, regulatory reporting automation, and single reporting points
- Business continuity, disaster recovery, and impact tolerances
- ISO/IEC 27001 and its mapping to DORA and NIS2
- Cyber Resilience Act, Cybersecurity Act revision, and Cyber Solidarity Act
- Critical Entities Resilience Directive and physical resilience
- GDPR breach notification and its interaction with cyber incident reporting
- Management body cyber governance and board training
- Supply-chain security and software bills of materials
- Regulatory change management and national transposition tracking
- Sustainable resilience: efficient redundancy and carbon-aware recovery design