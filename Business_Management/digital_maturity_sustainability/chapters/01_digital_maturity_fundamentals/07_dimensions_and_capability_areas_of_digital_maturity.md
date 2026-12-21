## Dimensions and Capability Areas of Digital Maturity


### Overview

Digital maturity describes how effectively an organization uses digital technologies, data, and practices to deliver value, adapt to change, and sustain operations over time. A **digital maturity model** breaks this broad notion into measurable **dimensions** (high-level themes) and **capability areas** (specific, assessable competencies within each dimension). Assessing maturity at the capability-area level turns a vague aspiration ("become more digital") into a scored, comparable, and actionable baseline.

**Key Points**

- A **dimension** is a top-level axis of organizational capability (e.g., Strategy, Technology, People).
- A **capability area** is a narrower, assessable competency within a dimension (e.g., Data Governance within Data).
- A **maturity level** is a position on an ordinal scale (commonly 1–5) describing how developed a capability is.
- Dimensions are interdependent: advanced technology paired with weak governance or skills yields uneven, fragile maturity.
- No single universal taxonomy exists. Frameworks differ in names, number of dimensions, and scoring. The dimensions below are a synthesis of commonly used themes, not a single standard.

### Terminology

| Term | Definition | Example |
| --- | --- | --- |
| Dimension | Broad thematic axis of the model | Technology & Infrastructure |
| Capability area | Assessable competency inside a dimension | Cloud and hosting strategy |
| Indicator / criterion | Observable evidence used to score a capability | "Backups are tested at least annually" |
| Maturity level | Ordinal rating of capability development | Level 3: Defined |
| Baseline | Initial assessed score set | Score profile from first assessment |
| Target state | Desired score set for a planning horizon | Level 4 in Data, Level 3 in Security |
| Gap | Difference between target and baseline | Target 4 − Baseline 2 = gap of 2 |

### Hierarchy of the Model

```mermaid
flowchart TD
    M[Digital Maturity Model] --> D1[Dimension: Strategy & Leadership]
    M --> D2[Dimension: Technology & Infrastructure]
    M --> D3[Dimension: Data & Information]
    M --> D4[Dimension: People & Culture]
    M --> D5[Dimension: Processes & Operations]
    M --> D6[Dimension: Customer / Citizen Experience]
    M --> D7[Dimension: Security, Risk & Compliance]
    M --> D8[Dimension: Sustainability & Resilience]
    D3 --> C1[Capability: Data Governance]
    D3 --> C2[Capability: Data Quality]
    D3 --> C3[Capability: Analytics Use]
    C1 --> I1[Indicator: Named data owners exist]
    C1 --> I2[Indicator: Data classification policy applied]
```

### Core Dimensions and Their Capability Areas

#### 1. Strategy and Leadership

Concerns whether digital efforts are directed, funded, and sponsored deliberately rather than ad hoc.

| Capability Area | What It Assesses |
| --- | --- |
| Digital vision and roadmap | A documented, communicated direction linked to organizational goals |
| Executive sponsorship | Visible leadership ownership and decision rights |
| Investment and funding model | Whether funding is project-based, product-based, or lifecycle-based |
| Portfolio and benefits management | Tracking of outcomes versus intended value |
| Governance structure | Committees, architecture boards, decision escalation paths |

#### 2. Technology and Infrastructure

Covers the platforms, systems, and architecture that digital services run on.

| Capability Area | What It Assesses |
| --- | --- |
| Enterprise architecture | Coherence and documentation of systems and their relationships |
| Cloud and hosting strategy | Deliberate placement of workloads (on-premises, cloud, hybrid) |
| Integration and interoperability | APIs, standards, and data exchange between systems |
| Application portfolio management | Rationalization of legacy and duplicate systems |
| Engineering practices | Version control, CI/CD, automated testing, infrastructure as code |
| Observability and operations | Monitoring, logging, incident response, backup and recovery |

#### 3. Data and Information

Covers how data is governed, managed, and turned into decisions.

| Capability Area | What It Assesses |
| --- | --- |
| Data governance | Ownership, stewardship, policies, classification |
| Data quality management | Accuracy, completeness, timeliness controls |
| Master and reference data | Single authoritative sources for key entities |
| Records and information management | Lifecycle, retention, and disposition of records |
| Analytics and reporting | Descriptive through predictive use of data in decisions |
| Open data and sharing | Controlled publication and reuse of data |

#### 4. People and Culture

Covers workforce capability and the behaviors that sustain change.

| Capability Area | What It Assesses |
| --- | --- |
| Digital skills and literacy | Baseline and advanced competency across roles |
| Talent acquisition and retention | Ability to hire and keep technical and product talent |
| Change management | Structured approach to adoption and resistance |
| Collaboration and ways of working | Cross-functional, iterative, user-centered practices |
| Learning and innovation culture | Tolerance for experimentation and structured learning |

#### 5. Processes and Operations

Covers how work is designed, executed, and improved.

| Capability Area | What It Assesses |
| --- | --- |
| Process documentation and ownership | Defined, owned, and current process models |
| Process digitization and automation | Degree of paper, manual, and rekeying elimination |
| Service management | Defined service catalogs, service levels, and support processes |
| Continuous improvement | Metrics-driven refinement of processes |
| Vendor and contract management | Managing third-party dependencies and performance |

#### 6. Customer / Citizen Experience

For public-sector and service organizations, the "customer" is often the citizen or internal user.

| Capability Area | What It Assesses |
| --- | --- |
| Channel availability and consistency | Web, mobile, in-person, and assisted channels working coherently |
| User research and design | Evidence-based design involving actual users |
| Accessibility and inclusion | Support for people with disabilities and limited connectivity or literacy |
| Feedback and service measurement | Collection and use of satisfaction and usage data |
| Personalization and proactive service | Anticipating needs rather than waiting for requests |

#### 7. Security, Risk, and Compliance

Covers protection of assets and adherence to obligations.

| Capability Area | What It Assesses |
| --- | --- |
| Information security management | Policies, controls, and security operations |
| Identity and access management | Authentication, authorization, privileged access control |
| Privacy and data protection | Lawful handling of personal data and subject rights |
| Risk management | Identification, assessment, and treatment of digital risks |
| Business continuity and disaster recovery | Tested recovery objectives and plans |
| Regulatory compliance | Mapping of obligations to controls and evidence |

#### 8. Sustainability and Resilience

Covers whether digital capability can be maintained, funded, and operated over the long term, and its environmental footprint.

| Capability Area | What It Assesses |
| --- | --- |
| Long-term financial sustainability | Ongoing operating cost coverage beyond initial project funding |
| Sustainable operations and knowledge continuity | Documentation, succession, and reduced key-person dependence |
| Technology lifecycle and obsolescence management | Planned upgrades, deprecation, and exit strategies |
| Environmental impact of ICT | Energy use, hardware lifecycle, and emissions awareness (often called Green IT) |
| Digital resilience | Ability to absorb disruption and recover service |
| Vendor and open-standards independence | Avoidance of unmanaged lock-in |

### Maturity Levels

Most models use an ordinal scale. A widely used five-level pattern, inspired by the Capability Maturity Model family, is shown below. Exact labels vary by framework.

| Level | Label | Typical Characteristics |
| --- | --- | --- |
| 1 | Initial / Ad hoc | Unplanned, person-dependent, inconsistent results |
| 2 | Repeatable / Developing | Basic practices exist in pockets, not organization-wide |
| 3 | Defined | Documented, standardized, and consistently applied |
| 4 | Managed | Measured, monitored, and controlled using metrics |
| 5 | Optimizing | Continuously improved, innovative, benchmark-setting |

Levels are **ordinal**, not interval: the effort to move from 1 to 2 is not equivalent to the effort from 4 to 5, so arithmetic on scores should be interpreted cautiously.

### Capability Assessment Rubric Example

The following rubric illustrates how one capability area (Data Quality Management) is described at each level.

| Level | Descriptor |
| --- | --- |
| 1 | Data errors are found accidentally and fixed individually |
| 2 | Some teams run manual cleanup; no shared definitions of "quality" |
| 3 | Quality rules are documented; validation is built into key systems |
| 4 | Quality metrics are tracked on dashboards with thresholds and owners |
| 5 | Quality issues are predicted and prevented; root causes are systematically eliminated |

### Scoring and Aggregation

Let $s_{d,c}$ be the score (1–5) of capability area $c$ in dimension $d$, and let $n_d$ be the number of capability areas in dimension $d$. An unweighted dimension score is the arithmetic mean:

$$S_d = \frac{1}{n_d}\sum_{c=1}^{n_d} s_{d,c}$$

When capability areas differ in importance, apply weights $w_{d,c}$ with $\sum_c w_{d,c} = 1$:

$$S_d = \sum_{c=1}^{n_d} w_{d,c}\, s_{d,c}$$

An overall index across $D$ dimensions with dimension weights $W_d$ is:

$$M = \sum_{d=1}^{D} W_d\, S_d$$

The **gap** for a capability area against a target $t_{d,c}$ is:

$$g_{d,c} = t_{d,c} - s_{d,c}$$

**Key Points**

- Averages can hide critical weaknesses. Report the **minimum** score per dimension alongside the mean to expose bottlenecks.
- Weights are a judgment call. Document the rationale and keep them stable across assessment cycles so trends remain comparable.
- [Inference] A dimension with a very low score (for example, Security at Level 1) may constrain the practical value of high scores elsewhere, which is why some models apply a "weakest-link" rule.

### Worked Example

A municipal document management initiative is assessed on the Data dimension with four capability areas, equally weighted, against a target of Level 4.

| Capability Area | Baseline $s$ | Target $t$ | Gap $g$ |
| --- | --- | --- | --- |
| Data governance | 2 | 4 | 2 |
| Data quality management | 2 | 4 | 2 |
| Records and information management | 3 | 4 | 1 |
| Analytics and reporting | 1 | 3 | 2 |

Dimension score:

$$S_{\text{Data}} = \frac{2 + 2 + 3 + 1}{4} = 2.0$$

Target mean:

$$\frac{4 + 4 + 4 + 3}{4} = 3.75$$

Interpretation: the largest absolute gaps cluster in governance, quality, and analytics, while records management is comparatively closer to target. A sensible prioritization would sequence governance first, since ownership and policies are prerequisites for sustained quality and analytics improvements. [Inference] This sequencing reflects common dependency patterns, but the right order depends on local constraints.

### Computing Scores in Code

```python
from dataclasses import dataclass

@dataclass
class Capability:
    name: str
    score: int          # 1-5
    target: int         # 1-5
    weight: float = 1.0 # relative weight within dimension

def dimension_score(caps: list[Capability]) -> float:
    total_w = sum(c.weight for c in caps)
    return sum(c.score * c.weight for c in caps) / total_w

def gaps(caps: list[Capability]) -> dict[str, int]:
    return {c.name: c.target - c.score for c in caps}

def weakest(caps: list[Capability]) -> Capability:
    return min(caps, key=lambda c: c.score)

data_dimension = [
    Capability("Data governance", 2, 4),
    Capability("Data quality management", 2, 4),
    Capability("Records and information management", 3, 4),
    Capability("Analytics and reporting", 1, 3),
]

print(f"Mean: {dimension_score(data_dimension):.2f}")
print(f"Weakest: {weakest(data_dimension).name}")
print(f"Gaps: {gaps(data_dimension)}")
```

**Output**



```
Mean: 2.00
Weakest: Analytics and reporting
Gaps: {'Data governance': 2, 'Data quality management': 2, 'Records and information management': 1, 'Analytics and reporting': 2}
```

### Visualizing a Maturity Profile

A radar chart is the conventional way to compare dimension scores against a target. The SVG below shows a simplified five-axis profile.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400" width="400" height="400" role="img">
<title>Digital Maturity Radar (svg_diagram)</title>
<text x="200" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Digital Maturity Radar (svg_diagram)</text>
<g fill="none" stroke="#bbbbbb" stroke-width="1">
<polygon points="200,80 295,149 259,261 141,261 105,149" />
<polygon points="200,110 266,158 241,236 159,236 134,158" />
<polygon points="200,140 237,167 223,211 177,211 163,167" />
</g>
<g stroke="#bbbbbb" stroke-width="1">
<line x1="200" y1="200" x2="200" y2="80" />
<line x1="200" y1="200" x2="295" y2="149" />
<line x1="200" y1="200" x2="259" y2="261" />
<line x1="200" y1="200" x2="141" y2="261" />
<line x1="200" y1="200" x2="105" y2="149" />
</g>
<polygon points="200,140 266,158 241,236 177,211 134,158" fill="rgba(30,120,200,0.35)" stroke="#1e78c8" stroke-width="2" />
<polygon points="200,95 280,153 250,249 150,249 120,153" fill="none" stroke="#d9534f" stroke-width="2" stroke-dasharray="6,4" />
<g font-family="sans-serif" font-size="12" text-anchor="middle">
<text x="200" y="68">Strategy</text>
<text x="325" y="150">Technology</text>
<text x="275" y="285">Data</text>
<text x="125" y="285">People</text>
<text x="75" y="150">Security</text>
</g>
<g font-family="sans-serif" font-size="12">
<rect x="110" y="340" width="14" height="14" fill="rgba(30,120,200,0.35)" stroke="#1e78c8" />
<text x="130" y="352">Baseline</text>
<line x1="210" y1="347" x2="234" y2="347" stroke="#d9534f" stroke-width="2" stroke-dasharray="6,4" />
<text x="240" y="352">Target</text>
</g>
</svg>

### Relationship Between Dimensions

Dimensions influence one another. The diagram below shows common dependency patterns; the specific arrows are a generalization and vary by organization.

```mermaid
flowchart LR
    S[Strategy & Leadership] --> P[People & Culture]
    S --> T[Technology & Infrastructure]
    S --> G[Security, Risk & Compliance]
    P --> PR[Processes & Operations]
    T --> D[Data & Information]
    G --> D
    D --> X[Customer / Citizen Experience]
    PR --> X
    T --> SU[Sustainability & Resilience]
    P --> SU
    G --> SU
    X -.feedback.-> S
```

### Conducting an Assessment

A typical assessment cycle follows these steps:

1. **Scope**: Choose the organizational unit and the dimensions in scope.
2. **Select or tailor a model**: Adopt a recognized framework or adapt dimensions to local context.
3. **Define indicators**: Write observable, evidence-based criteria for each capability area and level.
4. **Collect evidence**: Use surveys, interviews, document review, and system inspection; avoid relying on self-reported opinion alone.
5. **Score and moderate**: Score independently, then reconcile differences in a calibration session.
6. **Analyze gaps**: Compare baseline with target; identify bottlenecks and dependencies.
7. **Prioritize and plan**: Convert gaps into a sequenced roadmap with owners and measures.
8. **Reassess**: Repeat on a fixed cadence (commonly annually) to track trend.

**Example**

A minimal indicator checklist for the capability area *Business continuity and disaster recovery*:

| Level | Evidence Required |
| --- | --- |
| 1 | No written recovery plan |
| 2 | Plan exists but untested; backups are not verified |
| 3 | Plan approved; backups restored successfully at least once a year |
| 4 | Recovery time and recovery point objectives are defined, measured, and reviewed |
| 5 | Recovery is exercised regularly with results feeding automated improvements |

### Common Frameworks and Sources of Dimensions

Different frameworks group dimensions differently. The examples below are illustrative, and exact dimension names and counts should be verified against each framework's current documentation.

| Framework / Family | Notable Characteristics |
| --- | --- |
| Capability Maturity Model (CMM / CMMI) | Five-level scale; process-focused origin in software engineering |
| TM Forum Digital Maturity Model | Telecom-oriented; uses multiple dimensions with a five-level scale |
| Deloitte / MIT CISR-style models | Commonly emphasize strategy, leadership, culture, and capabilities |
| European Commission digital public-sector maturity approaches | Emphasize interoperability, user-centricity, and transparency |
| ISO/IEC 33000 series | Standards for process assessment underpinning capability measurement |

[Unverified] Specific dimension counts and level labels attributed to individual commercial or vendor frameworks change between versions and should be confirmed against the source before citing.

### Design Considerations for Sustainability-Focused Assessment

Because the context is sustainability, the assessment should deliberately test whether maturity gains can be *kept*:

- **Operating cost coverage**: Are recurring costs (licenses, hosting, staff, support) funded after the initial project ends?
- **Key-person risk**: Does critical knowledge reside in one or two individuals?
- **Open standards and exit options**: Can data and services be migrated if a vendor or platform is retired?
- **Skills pipeline**: Is there a plan to train and replace staff as turnover occurs?
- **Environmental footprint**: Are hardware lifecycle, energy use, and hosting choices considered?

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating maturity as technology adoption only | Ignores people, governance, and process gaps | Assess all dimensions with balanced weighting |
| Chasing Level 5 everywhere | Wasted effort where low maturity is sufficient | Set target levels per capability by business need |
| Self-assessment without evidence | Inflated, unreliable scores | Require documented evidence and independent moderation |
| One-time assessment | No trend, no accountability | Reassess on a fixed schedule |
| Over-reliance on averages | Hides weakest links | Report minimums and distributions |
| Inconsistent weights across cycles | Non-comparable results | Freeze and version the weighting scheme |

### Conclusion

Dimensions provide the structure and capability areas provide the resolution needed to assess digital maturity meaningfully. Scoring each capability against evidence-based indicators, aggregating with documented weights, and examining gaps against context-specific targets yields a defensible baseline for planning. Including a dedicated Sustainability and Resilience dimension ensures that improvements are durable rather than temporary.

### Related Topics

- Digital maturity model frameworks and selection criteria
- Maturity level definitions and assessment rubrics
- Designing indicators and evidence collection methods
- Gap analysis and roadmap prioritization
- Benchmarking and peer comparison
- Digital governance and decision rights
- Data governance and stewardship operating models
- Technology lifecycle and obsolescence management
- Green IT and ICT environmental impact measurement
- Digital resilience and business continuity planning
- Change management and digital skills development