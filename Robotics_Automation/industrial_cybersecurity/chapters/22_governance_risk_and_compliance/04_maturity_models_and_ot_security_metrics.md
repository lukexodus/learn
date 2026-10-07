## Maturity Models and OT Security Metrics


### Overview

Maturity models and security metrics give industrial organizations a repeatable way to answer three governance questions: where the OT security program stands today, where it should be, and whether investments are moving it in the right direction. A **maturity model** describes progressive levels of capability across defined domains. A **metric** is a quantified, repeatable measurement that supports a decision. Used together, the model provides the structure and target state, and the metrics provide the evidence.

**Key Points**

- Maturity models assess capability of processes and practices. Security levels (for example, IEC 62443 Security Levels) describe the strength of technical protection. The two are related but not interchangeable.
- Metrics must be tied to decisions and risk. A metric that no one acts on is reporting overhead.
- OT metrics must respect operational constraints: passive collection, safety and availability priorities, limited asset visibility, and long asset lifecycles.
- Maturity scores are self-reported or assessor-judged and carry subjectivity. Evidence-backed scoring reduces that bias.

### Maturity Models vs. Security Levels vs. Compliance

| Concept | Question Answered | Typical Output | Example |
| --- | --- | --- | --- |
| Maturity model | How capable and consistent are our practices? | Level per domain (for example, 0 to 3 or 1 to 5) | C2M2, CMMI-style scales |
| Security Level (SL) | How strong is the technical protection of a zone or component? | SL-T, SL-A, SL-C per zone | IEC 62443-3-3 |
| Compliance audit | Do we meet specific stated requirements? | Pass/fail or gap list | NERC CIP audit |
| Risk assessment | What is the likelihood and consequence of loss? | Risk register, ratings | IEC 62443-3-2 |

**Key Points**

- A site can be compliant yet immature (checklist compliance without consistent practice), or mature yet non-compliant with a specific clause.
- Maturity models are best used for program direction. Compliance audits are used for assurance. Risk assessments prioritize investment.

### Common Maturity Models for Industrial Environments

#### C2M2 (Cybersecurity Capability Maturity Model)

Developed by the US Department of Energy with industry. It evaluates practices across domains and rates each on Maturity Indicator Levels (MIL). Version 2.x uses MIL1 to MIL3. The domains include asset, change, and configuration management; threat and vulnerability management; risk management; identity and access management; situational awareness; event and incident response; third-party risk management; workforce management; cybersecurity architecture; and cybersecurity program management. It is applicable to both IT and OT and is designed for self-evaluation.

#### NIST Cybersecurity Framework Tiers and Profiles

The NIST CSF 2.0 defines Implementation Tiers (Partial, Risk Informed, Repeatable, Adaptive) and uses Current and Target Profiles to express gaps. Tiers describe how rigorous risk governance is, rather than a strict maturity ladder. NIST publishes OT-relevant profiles and guidance, and NIST SP 800-82 provides ICS-specific control tailoring.

#### IEC 62443-based Assessments

IEC 62443 is not a maturity model in the strict sense, but IEC 62443-2-1 (security program) and IEC 62443-4-1 (secure development lifecycle) use maturity levels, with descriptions of Initial, Managed, Defined, Improving (Practiced/Managed/Defined/Improving in some formulations). IEC 62443-3-3 defines system requirements mapped to Security Levels 1 to 4. Certification schemes (for example, IECEE CB scheme) assess conformance to these parts.

#### Other Models

- **CMMI-style generic scales**: Level 1 Initial, 2 Managed, 3 Defined, 4 Quantitatively Managed, 5 Optimizing.
- **SANS ICS and vendor maturity models**: practical, often condensed into 4 to 5 levels focused on visibility, segmentation, monitoring, and response.
- **TSA and sector guidance**: pipeline and rail directives include performance-based requirements that organizations often map to their own maturity scale. [Unverified] Directive requirements are revised periodically, so confirm current text.
- **ISA Global Cybersecurity Alliance and similar programs**: provide assessment schemes and readiness checklists based on IEC 62443.

**Key Points**

- Choose one primary model, map others to it, and avoid assessing the same practice against five scales.
- Level definitions differ between models. A "3" in one model is not equivalent to a "3" in another.

### Generic Five-Level Maturity Scale

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Initial | Ad hoc, reactive, dependent on individuals, little documentation |
| 2 | Managed | Practices documented and performed at some sites, inconsistent coverage |
| 3 | Defined | Standardized organization-wide processes, roles, and training |
| 4 | Quantitatively Managed | Metrics collected, targets set, performance measured and reviewed |
| 5 | Optimizing | Continuous improvement driven by metrics, incidents, and threat intelligence |

Not every practice needs Level 5. Target levels should be set per domain according to risk. For example, incident response on safety-critical processes may warrant a higher target than lower-consequence utilities.

### Assessment Domains

Typical OT maturity assessment domains and sample evidence:

| Domain | Sample Practices Assessed | Sample Evidence |
| --- | --- | --- |
| Asset management | Inventory coverage, criticality tagging, firmware tracking | Asset database extracts, passive discovery reports |
| Network architecture | Zones and conduits, DMZ, remote access design | Network diagrams, firewall rule reviews |
| Access control | Account lifecycle, privileged access, MFA on remote paths | Access reviews, session logs |
| Vulnerability and patch management | Advisory intake, risk-based prioritization, compensating controls | Tracking register, exception records |
| Monitoring and detection | OT network monitoring, log collection, alert triage | Coverage maps, alert statistics |
| Incident response | OT-specific plans, roles, exercises | Playbooks, exercise reports |
| Backup and recovery | Offline backups, tested restores | Restore test logs |
| Third-party risk | Vendor access control, contract requirements | Vendor assessments, session approvals |
| Governance and workforce | Policies, roles, training, funding | Policy documents, training records |
| Secure change management | Change approval, configuration baselines | Change tickets, baseline comparisons |

### Conducting a Maturity Assessment

1. **Define scope**: sites, plants, or process units, and the assessment model.
2. **Select method**: self-assessment, facilitated workshop, or independent third-party assessment. Independent assessments reduce optimism bias but cost more.
3. **Collect evidence**: documents, configuration samples, interviews with operators and engineers, and sampled records.
4. **Score each practice** against level definitions, requiring evidence for any level above 1.
5. **Calibrate** scores across sites so that assessors apply criteria consistently.
6. **Set target levels** per domain from the risk assessment and regulatory drivers.
7. **Build a gap-closure roadmap** with owners, cost, and timeline.
8. **Reassess** on a fixed cadence, commonly annually, and after major changes.

**Example**

Domain: Backup and recovery at three plants.

| Plant | Backups Exist | Offline Copy | Restore Tested | Assessed Level |
| --- | --- | --- | --- | --- |
| A | Yes | Yes | Yes, within 12 months | 3 |
| B | Yes | No | No | 2 |
| C | Partial | No | No | 1 |

Corporate score is not reported as an average alone. The report shows the distribution and the weakest site, since risk concentrates at the lowest-scoring location.

### Scoring and Aggregation

A simple weighted maturity score across $n$ domains is:

$$M = \frac{\sum_{i=1}^{n} w_i \, L_i}{\sum_{i=1}^{n} w_i}$$

where $L_i$ is the assessed level of domain $i$ and $w_i$ is a weight reflecting its risk importance. The gap to target for a domain is:

$$G_i = T_i - L_i$$

where $T_i$ is the target level. Prioritize domains by weighted gap $w_i \, G_i$.

**Key Points**

- Averages hide weak links. Always show the minimum and the per-domain profile alongside any aggregate.
- Weights are a judgment. [Inference] Deriving them from scenario-based risk assessment is more defensible than assigning them uniformly.
- Do not compare aggregate scores across organizations unless the same model and scoring rules were used.

### OT Security Metrics

#### Metric Design Principles

A good metric is often described with SMART-like properties: specific, measurable, attainable, relevant, and time-bound. For OT, add:

- **Passively obtainable**: does not require active scanning of fragile devices.
- **Safe to collect**: collection does not risk process disturbance.
- **Actionable**: a threshold or trend leads to a defined response.
- **Normalized**: expressed as rates or percentages so that sites of different size can be compared.
- **Owned**: a named role is accountable for the number and its improvement.

#### Metric Categories

| Category | Purpose | Example Metrics |
| --- | --- | --- |
| Coverage | How much of the environment is under a control | Asset inventory coverage, monitoring coverage, backup coverage |
| Exposure | How much attack surface exists | Internet-exposed OT services, unmanaged remote access paths, end-of-life assets |
| Hygiene | Routine control performance | Patch or mitigation currency, account review completion, baseline drift |
| Detection and response | Speed and quality of reaction | Mean time to detect, mean time to respond, alert triage rate |
| Resilience | Ability to recover | Restore test success rate, recovery time versus objective |
| Governance and people | Program health | Training completion, exercise frequency, exception aging |
| Outcome | Actual impact | Incidents by severity, security-related downtime |

#### Example Metrics with Definitions

**Asset inventory coverage**

$$C_{asset} = \frac{N_{inventoried}}{N_{estimated}} \times 100\%$$

where $N_{estimated}$ comes from an independent source such as network flow observations or physical walkdowns. [Inference] Because the denominator is an estimate, the metric is more reliable as a trend than as an absolute number.

**Vulnerability mitigation currency**

$$V_{mit} = \frac{N_{mitigated\ or\ patched}}{N_{applicable\ high\text{-}risk}} \times 100\%$$

In OT, "mitigated" includes documented compensating controls (segmentation, virtual patching, disabled services) when patching is not feasible during operation windows.

**Mean time to detect and respond**

$$MTTD = \frac{1}{n}\sum_{k=1}^{n} (t_{detect,k} - t_{start,k}) \qquad MTTR = \frac{1}{n}\sum_{k=1}^{n} (t_{resolve,k} - t_{detect,k})$$

The start time of an intrusion is often only known after investigation, so MTTD is frequently computed retrospectively and from a small sample. Report the median and sample size alongside the mean.

**Restore test success rate**

$$R_{restore} = \frac{N_{successful\ restores}}{N_{restore\ tests}} \times 100\%$$

Compare measured restore time against the recovery time objective (RTO) defined for each process.

**Remote access control ratio**

$$A_{remote} = \frac{N_{paths\ via\ approved\ gateway\ with\ MFA}}{N_{total\ remote\ paths}} \times 100\%$$

**Zone and conduit conformance**

$$Z_{conf} = \frac{N_{conduits\ matching\ approved\ rules}}{N_{conduits\ total}} \times 100\%$$

#### Leading vs. Lagging Indicators

| Type | Definition | Examples |
| --- | --- | --- |
| Leading | Predicts future risk or performance | Patch and mitigation currency, exercise frequency, unmanaged asset count |
| Lagging | Reports past outcomes | Incident count, downtime, cost of incidents |

**Key Points**

- Lagging indicators alone show damage after the fact, and low incident counts may indicate poor detection rather than good security.
- Combine both types, and interpret them together.

### Sample Metrics Catalog

| Metric | Formula or Method | Frequency | Data Source | Owner | Example Target |
| --- | --- | --- | --- | --- | --- |
| Asset inventory coverage | Inventoried / estimated assets | Monthly | Passive discovery, CMDB | OT asset owner | 95% or higher for critical zones |
| Monitoring coverage | Zones with network monitoring / total zones | Quarterly | Monitoring platform | OT SOC lead | 100% of critical zones |
| End-of-life asset share | EOL assets / total assets | Quarterly | Inventory | Engineering manager | Downward trend, with exceptions documented |
| High-risk vulnerability mitigation currency | See formula above | Monthly | Vulnerability register | OT security manager | Set by policy timelines |
| Unauthorized remote path count | Count of unapproved paths | Monthly | Firewall and remote access logs | Network owner | 0 |
| Privileged account review completion | Reviewed / due | Quarterly | IAM records | Access owner | 100% |
| Restore test success rate | See formula above | Semi-annual | Test records | Operations manager | 100% for critical systems |
| Exercise participation | Attended / invited | Per exercise | Attendance | Program manager | 90% or higher |
| Security-related unplanned downtime | Hours per period | Monthly | Operations logs | Plant manager | Downward trend |

Targets above are illustrative. Organizations set targets from risk appetite, regulatory requirements, and baseline performance.

### Metric Governance and Reporting

#### Linking Metrics to Governance

```mermaid
flowchart TD
    A[Business and safety objectives] --> B[Risk assessment]
    B --> C[Target maturity levels per domain]
    C --> D[Controls and roadmap]
    D --> E[Metrics collection]
    E --> F[Dashboards and reports]
    F --> G{Targets met?}
    G -- No --> H[Corrective actions and funding decisions]
    G -- Yes --> I[Maintain and raise targets]
    H --> D
    I --> B
```

#### Audience-Specific Reporting

| Audience | Needs | Presentation |
| --- | --- | --- |
| Board and executives | Risk posture, trends, investment justification | 5 to 10 headline indicators, maturity heatmap, plain language |
| Plant management | Site performance, operational impact | Site scorecards, downtime, open risks |
| OT security and engineering | Operational detail | Detailed dashboards, drill-down lists |
| Auditors and regulators | Evidence of conformance | Traceable records, policies, test results |

**Key Points**

- Report trends and context, not isolated numbers.
- Use consistent definitions and document any change in calculation method, otherwise trends become meaningless.
- Present uncertainty where data is estimated.

### Maturity Heatmap

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" role="img" aria-label="Maturity heatmap">
<title>Maturity Heatmap by Site and Domain (svg_diagram)</title>
<rect width="640" height="260" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Maturity Heatmap by Site and Domain (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#1a1a1a" text-anchor="middle">
<text x="215" y="55">Assets</text>
<text x="305" y="55">Network</text>
<text x="395" y="55">Detection</text>
<text x="485" y="55">Response</text>
<text x="575" y="55">Recovery</text>
</g>
<g font-family="sans-serif" font-size="12" fill="#1a1a1a" text-anchor="end">
<text x="150" y="90">Plant A</text>
<text x="150" y="140">Plant B</text>
<text x="150" y="190">Plant C</text>
</g>
<g font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a" text-anchor="middle">
<rect x="175" y="65" width="80" height="40" fill="#86efac" /><text x="215" y="90">3</text>
<rect x="265" y="65" width="80" height="40" fill="#86efac" /><text x="305" y="90">3</text>
<rect x="355" y="65" width="80" height="40" fill="#fde68a" /><text x="395" y="90">2</text>
<rect x="445" y="65" width="80" height="40" fill="#fde68a" /><text x="485" y="90">2</text>
<rect x="535" y="65" width="80" height="40" fill="#86efac" /><text x="575" y="90">3</text>



```
<rect x="175" y="115" width="80" height="40" fill="#fde68a" /><text x="215" y="140">2</text>
<rect x="265" y="115" width="80" height="40" fill="#fde68a" /><text x="305" y="140">2</text>
<rect x="355" y="115" width="80" height="40" fill="#fca5a5" /><text x="395" y="140">1</text>
<rect x="445" y="115" width="80" height="40" fill="#fde68a" /><text x="485" y="140">2</text>
<rect x="535" y="115" width="80" height="40" fill="#fde68a" /><text x="575" y="140">2</text>

<rect x="175" y="165" width="80" height="40" fill="#fca5a5" /><text x="215" y="190">1</text>
<rect x="265" y="165" width="80" height="40" fill="#fde68a" /><text x="305" y="190">2</text>
<rect x="355" y="165" width="80" height="40" fill="#fca5a5" /><text x="395" y="190">1</text>
<rect x="445" y="165" width="80" height="40" fill="#fca5a5" /><text x="485" y="190">1</text>
<rect x="535" y="165" width="80" height="40" fill="#fca5a5" /><text x="575" y="190">1</text>
```

</g>
<text x="320" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Illustrative data. Red = level 1, yellow = level 2, green = level 3.</text>
</svg>

### Data Collection in OT Environments

| Method | Benefit | Caution |
| --- | --- | --- |
| Passive network monitoring | Asset discovery, traffic baselines, no process impact | Requires span ports or taps and coverage planning |
| Log aggregation from HMIs, servers, firewalls | Detection and audit evidence | Legacy devices may lack logging |
| Configuration and backup tools | Baseline drift and backup status | Vendor-specific integrations |
| Manual walkdowns and interviews | Covers unconnected or legacy assets | Labor intensive, point-in-time |
| Ticketing and CMMS records | Change, patch, and incident data | Data quality depends on discipline |
| Active scanning | Detailed vulnerability data | Can disrupt fragile devices. Use only with vendor guidance, tested methods, and approved windows |

**Key Points**

- Prefer passive and record-based collection. Active techniques require engineering approval and testing on non-production equipment first.
- Automate collection where possible to prevent metrics from becoming a manual reporting burden.
- Behavior of collection tools may vary by device model, firmware version, and network design.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Vanity metrics (for example, number of alerts, training hours) | False assurance | Choose metrics that link to risk reduction |
| Gaming of metrics | Numbers improve, security does not | Combine metrics, audit samples, avoid punitive targets |
| Over-reliance on self-assessment | Optimistic scores | Independent validation of a sample |
| Too many metrics | Dashboard fatigue | Limit executive view to a handful of indicators |
| Comparing sites without normalization | Misleading conclusions | Use rates, and account for site size and criticality |
| Treating maturity as the goal | Effort spent on scoring rather than risk | Use maturity as a tool to close risk-driven gaps |
| Ignoring safety and availability | Metrics that encourage unsafe actions (for example, aggressive patching) | Include operations and safety in metric design |
| Unstable definitions | Broken trends | Version-control metric definitions |

### Practical Implementation Roadmap

1. **Select the maturity model** aligned with regulatory drivers and sector norms.
2. **Establish baseline** with an initial assessment at a pilot site.
3. **Set target levels** by domain from the risk assessment.
4. **Define a small metric set** (roughly 10 to 15) covering coverage, exposure, hygiene, response, resilience, and governance.
5. **Document each metric**: definition, formula, source, frequency, owner, threshold, and action on breach.
6. **Automate collection** through monitoring, logging, and inventory tools where feasible.
7. **Publish scorecards** on a regular cadence and review them in a governance forum that includes operations and safety.
8. **Reassess and refine**: retire unused metrics, adjust targets, and update definitions with change control.

### Metric Definition Template

```plaintext
Metric Name:        Unauthorized remote access paths
Objective:          Reduce unmanaged entry points into OT zones
Definition:         Count of remote access paths not routed through the approved gateway with MFA
Formula:            Total remote paths discovered - approved paths
Data Source:        Firewall rules, remote access gateway logs, network monitoring
Collection Method:  Monthly rule review plus passive traffic analysis
Frequency:          Monthly
Owner:              OT network owner
Threshold:          Any value above 0 triggers investigation within 5 business days
Reporting:          Site scorecard, quarterly executive summary
Limitations:        Undiscovered paths are not counted; coverage depends on monitoring reach
Version:            1.0
```

### Conclusion

Maturity models supply a structured, risk-aligned view of program capability, and metrics supply the evidence that capability is improving. Effective OT programs choose a single primary model, assess with evidence, set domain-level targets from risk, and track a compact set of leading and lagging metrics collected safely and passively wherever possible. Results are reported by audience, interpreted with awareness of their limitations, and fed back into governance decisions on funding and priorities. The goal is reduced operational and safety risk, and the scores and dashboards are only instruments toward that goal.

**Related Topics**

- C2M2 domain-by-domain practice guide
- IEC 62443-2-1 security management system requirements
- IEC 62443-3-2 risk assessment and zone/conduit partitioning
- NIST CSF 2.0 Profiles for industrial environments
- Key risk indicators (KRIs) and risk appetite statements for OT
- Passive OT asset discovery and inventory methods
- Security operations center metrics for OT monitoring
- Third-party assurance and independent OT security assessments
- Cyber risk quantification for industrial operations
- Board-level cyber risk reporting for asset owners