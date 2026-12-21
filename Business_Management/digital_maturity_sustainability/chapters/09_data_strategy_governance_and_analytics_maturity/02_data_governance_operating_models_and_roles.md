## Data Governance Operating Models and Roles


**Data governance** is the system of decision rights, accountabilities, policies, and processes that determines who may make which decisions about data, under what rules, and with what evidence. An **operating model** is the concrete organizational design that makes governance work in practice: the structure, roles, forums, decision rights, funding, tooling, and cadences. A **role** is a named set of accountabilities attached to a person or team. In a Digital Maturity & Sustainability context, the operating model decides whether governance is a durable, funded capability or a short-lived project that decays once its sponsor moves on. It also determines whether duplicate data, unowned data sets, and unnecessary retention (all of which add cost, risk, and energy use) are actually controlled.

### Foundations

**Key Points**

- Governance sets the rules and decision rights. **Data management** (quality, metadata, architecture, security, integration) executes against them. Governance without management produces policies nobody applies, and management without governance produces uncoordinated local fixes.
- An operating model has six design elements: **structure**, **roles**, **decision rights**, **forums and cadence**, **policies and standards**, and **funding and tooling**.
- No single model fits every organization. Selection depends on size, regulatory pressure, organizational culture, existing data maturity, and how autonomous business units are.
- Most organizations converge on a **federated** (hybrid) model: central standards and coordination, with domain-level ownership and execution.
- Governance fails more often from unclear accountability and weak executive sponsorship than from missing technology.
- Roles should be **assigned to people with real authority and time**. A role that exists only in a document is not governance.
- The operating model must itself be governed: reviewed, measured, and adjusted as the organization matures.

**Core Terminology**

| Term | Definition |
| --- | --- |
| Decision rights | The explicit assignment of who may decide, who must be consulted, and who is informed for a class of data decisions |
| Data owner | The accountable business executive for a data domain; approves access, accepts risk, and sets quality targets |
| Data steward | The role responsible for day-to-day definition, quality, and policy adherence for a defined set of data |
| Data custodian | The technical role that operates the systems storing and moving data (backup, security controls, performance) |
| Data producer | A person or system that creates or captures data |
| Data consumer | A person or system that uses data for analysis, operations, or decisions |
| Data product owner | The role managing a curated data product's roadmap, consumers, and service levels |
| Data Governance Office (DGO) | A small coordinating team that runs the program, tooling, standards, and reporting |
| Data governance council | A cross-functional decision body that approves policies, priorities, and resolves escalations |
| Critical Data Element (CDE) | A data field with outsized importance to key decisions, regulatory reporting, or core operations |
| RACI | A responsibility matrix: Responsible (does the work), Accountable (single owner of the outcome), Consulted (two-way input), Informed (one-way notification) |
| Policy, standard, procedure | A policy states intent and rules, a standard specifies required measurable conditions, and a procedure describes the steps to comply |

### Governance Layers

Governance is usually organized in layers, each with a different time horizon and type of decision.

| Layer | Focus | Typical participants | Typical decisions |
| --- | --- | --- | --- |
| Strategic | Direction, funding, risk appetite | Executive sponsor, Chief Data Officer (or equivalent), senior leaders | Data principles, program funding, enterprise policy, cross-domain conflict |
| Tactical | Coordination, standards, domain accountability | Governance office, domain councils, data owners | Standards, glossary approval, classification, quality targets, retention rules |
| Operational | Daily execution | Stewards, custodians, product owners, producers, consumers | Issue triage, definition upkeep, access fulfillment, quality remediation |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 460" width="780" height="460" role="img">
<title>Layered Data Governance Structure (svg_diagram)</title>
<rect width="780" height="460" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Layered Data Governance Structure (svg_diagram)</text>
<rect x="30" y="50" width="540" height="90" rx="10" fill="#e8f1fb" stroke="#2f6fb5" stroke-width="2" />
<text x="300" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1d4a7a">Strategic tier</text>
<rect x="50" y="82" width="240" height="46" rx="6" fill="#ffffff" stroke="#2f6fb5" />
<text x="170" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Executive sponsor / CDO</text>
<rect x="310" y="82" width="240" height="46" rx="6" fill="#ffffff" stroke="#2f6fb5" />
<text x="430" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Data Governance Council</text>
<line x1="200" y1="142" x2="200" y2="173" stroke="#444444" stroke-width="2" marker-end="url(#gv-arrow)" />
<text x="210" y="162" font-family="sans-serif" font-size="11" fill="#444444">policy and priorities</text>
<line x1="400" y1="173" x2="400" y2="142" stroke="#444444" stroke-width="2" marker-end="url(#gv-arrow)" />
<text x="410" y="162" font-family="sans-serif" font-size="11" fill="#444444">escalations and metrics</text>
<rect x="30" y="175" width="540" height="105" rx="10" fill="#eaf7ec" stroke="#2e8b45" stroke-width="2" />
<text x="300" y="195" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1e5e2f">Tactical tier</text>
<rect x="45" y="208" width="160" height="60" rx="6" fill="#ffffff" stroke="#2e8b45" />
<text x="125" y="243" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Data Governance Office</text>
<rect x="225" y="208" width="160" height="60" rx="6" fill="#ffffff" stroke="#2e8b45" />
<text x="305" y="243" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Domain councils</text>
<rect x="405" y="208" width="160" height="60" rx="6" fill="#ffffff" stroke="#2e8b45" />
<text x="485" y="243" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Data owners</text>
<line x1="200" y1="282" x2="200" y2="313" stroke="#444444" stroke-width="2" marker-end="url(#gv-arrow)" />
<text x="210" y="302" font-family="sans-serif" font-size="11" fill="#444444">standards and coaching</text>
<line x1="400" y1="313" x2="400" y2="282" stroke="#444444" stroke-width="2" marker-end="url(#gv-arrow)" />
<text x="410" y="302" font-family="sans-serif" font-size="11" fill="#444444">issues and quality results</text>
<rect x="30" y="315" width="540" height="105" rx="10" fill="#fff4e0" stroke="#c77c0e" stroke-width="2" />
<text x="300" y="335" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#7a4a06">Operational tier</text>
<rect x="42" y="348" width="122" height="60" rx="6" fill="#ffffff" stroke="#c77c0e" />
<text x="103" y="383" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Data stewards</text>
<rect x="172" y="348" width="122" height="60" rx="6" fill="#ffffff" stroke="#c77c0e" />
<text x="233" y="383" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Custodians</text>
<rect x="302" y="348" width="122" height="60" rx="6" fill="#ffffff" stroke="#c77c0e" />
<text x="363" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Data product</text>
<text x="363" y="394" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">owners</text>
<rect x="432" y="348" width="122" height="60" rx="6" fill="#ffffff" stroke="#c77c0e" />
<text x="493" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Producers and</text>
<text x="493" y="394" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">consumers</text>
<rect x="600" y="50" width="160" height="370" rx="10" fill="#f6f0fb" stroke="#7a4aa8" stroke-width="2" stroke-dasharray="6 4" />
<text x="680" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#4d2b73">Advisory functions</text>
<rect x="612" y="86" width="136" height="48" rx="6" fill="#ffffff" stroke="#7a4aa8" />
<text x="680" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Privacy / DPO</text>
<rect x="612" y="146" width="136" height="48" rx="6" fill="#ffffff" stroke="#7a4aa8" />
<text x="680" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Security</text>
<rect x="612" y="206" width="136" height="48" rx="6" fill="#ffffff" stroke="#7a4aa8" />
<text x="680" y="226" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Enterprise</text>
<text x="680" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">architecture</text>
<rect x="612" y="266" width="136" height="48" rx="6" fill="#ffffff" stroke="#7a4aa8" />
<text x="680" y="295" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Legal and records</text>
<rect x="612" y="326" width="136" height="48" rx="6" fill="#ffffff" stroke="#7a4aa8" />
<text x="680" y="346" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Ethics and AI</text>
<text x="680" y="362" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">review</text>
<line x1="572" y1="230" x2="598" y2="230" stroke="#7a4aa8" stroke-width="2" stroke-dasharray="4 3" />
<text x="390" y="446" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Advisory functions inform every tier but do not replace business accountability</text>
</svg>

### Operating Model Archetypes

| Model | Description | Strengths | Weaknesses | Best fit |
| --- | --- | --- | --- | --- |
| Centralized | One central team makes most data decisions and often performs stewardship | Consistency, clear authority, fast standard-setting | Bottleneck, distance from business context, weak ownership in departments | Small organizations, early maturity, heavy regulation of a narrow data estate |
| Decentralized | Each unit governs its own data with little central coordination | Speed, local relevance, low central overhead | Inconsistent definitions, duplicated effort, difficult cross-unit analytics | Highly autonomous units with minimal data sharing |
| Federated (hybrid) | The center sets policy, standards, and tooling. Domains own data and execute stewardship | Balances consistency and context, scalable | Needs strong coordination, clear boundaries, and capable domain staff | Large, multi-department organizations |
| Hub-and-spoke | A governance hub supports embedded stewards ("spokes") in each unit | Reuses central expertise, builds local capacity | Hub may become a bottleneck if under-resourced | Organizations moving from centralized to federated |
| Domain-oriented (mesh-style) | Domains own and publish data products under federated computational governance, with policy enforced through platform automation | Scales ownership, embeds governance in engineering | Demands mature engineering practices and a self-serve platform | Mature, engineering-led organizations |
| Council-led (committee) | Governance primarily runs through a decision council with part-time members | Broad buy-in, low cost to start | Slow decisions, dependent on volunteer time | Initial stage or smaller programs |

Archetype names are not standardized across the industry, and the boundaries between them overlap in practice. Treat them as design patterns to combine rather than mutually exclusive categories.

**Governance Approach Styles**

| Style | Philosophy | Typical rollout |
| --- | --- | --- |
| Command-and-control | New roles, mandates, and compliance checks imposed from the top | Formal launch, policy first, enforcement through audit |
| Traditional / structured | Formal program with charter, council, and defined roles, driven mainly by a project plan | Phased rollout by domain |
| Non-invasive | Formalize accountabilities people already hold in practice (the person who already defines or fixes a data set becomes its recognized steward), minimizing new bureaucracy | Identify existing de facto owners, document, then improve |

The non-invasive style, popularized by Robert Seiner, lowers resistance because it recognizes existing responsibility. It can still require formal authority and funding to enforce cross-domain standards. [Inference]

### Selecting an Operating Model

Choose the model by scoring candidates against weighted criteria. Let $w_k$ be the weight of criterion $k$ with $\sum_k w_k = 1$, and let $s_{m,k}$ be the fit score (for example, 1 to 5) of model $m$ on criterion $k$:

$$S_m = \sum_{k} w_k \, s_{m,k}$$

**Example criteria:** regulatory intensity, number of business domains, degree of domain autonomy, existing steward capacity, enterprise data sharing needs, budget stability, and engineering maturity.

**Example (illustrative):** A municipal government with several departments scores two candidate models.

| Criterion | Weight $w_k$ | Centralized $s$ | Federated $s$ |
| --- | --- | --- | --- |
| Regulatory and privacy intensity | 0.25 | 4 | 4 |
| Cross-department data sharing need | 0.25 | 3 | 5 |
| Steward capacity in departments | 0.20 | 2 | 3 |
| Speed of initial rollout | 0.15 | 5 | 3 |
| Sustainability of ownership | 0.15 | 2 | 5 |

$$S_{central} = 0.25(4) + 0.25(3) + 0.20(2) + 0.15(5) + 0.15(2) = 3.20$$



$$S_{federated} = 0.25(4) + 0.25(5) + 0.20(3) + 0.15(3) + 0.15(5) = 4.05$$

The scoring is a structured discussion aid, not an objective answer. The weights encode judgment and should be agreed by leadership before scoring. A common path is to begin centralized or council-led for speed, then evolve toward federated as domain capacity grows.

### Governance Roles in Detail

#### Executive Sponsor and Chief Data Officer

- Owns the data strategy, secures funding, and removes organizational obstacles.
- Chairs or sponsors the governance council and arbitrates disputes the council cannot resolve.
- Reports data risk and value to senior leadership or the governing body.
- The title varies (Chief Data Officer, Chief Digital Officer, Head of Data, an existing executive with added scope). What matters is real authority and budget.

#### Data Governance Council

- Cross-functional body of senior representatives from business domains, IT, privacy, security, legal, and risk.
- Approves enterprise data policies, standards, classification schemes, and priorities.
- Resolves cross-domain conflicts and approves policy exceptions.
- Reviews governance metrics and the health of the program.

#### Data Governance Office (Program Lead and Team)

- Runs the program: agenda, tooling, metrics, communication, training, and coordination.
- Maintains the policy library, the decision register, and the role registry.
- Coaches stewards and owners. Does **not** replace business accountability.
- Small teams are common, and size scales with organization and program breadth. [Inference]

#### Data Owner (Domain Executive)

- Accountable for a data domain (for example, civil registry data, property data, financial data).
- Approves access to restricted data, sets quality targets, and accepts residual risk.
- Appoints stewards and ensures they have time and authority.
- Is a business role. Assigning ownership to IT because "IT runs the database" is a common failure.

#### Data Steward

Stewards translate policy into daily practice. Several steward types appear in practice, and frameworks name them differently.

| Steward type | Primary focus | Typical activities |
| --- | --- | --- |
| Business / domain steward | Meaning and fitness for purpose | Maintains definitions, approves glossary terms, sets and reviews quality rules, triages issues |
| Technical steward | Implementation of rules in systems | Implements quality checks, documents schemas and lineage, supports remediation in pipelines |
| Operational steward | Data entry and process-level quality | Corrects records, feeds issues back to process owners, ensures procedures are followed |
| Coordinating (lead) steward | Cross-domain alignment | Chairs steward community of practice, harmonizes shared terms across domains |

Stewardship workload is real. A realistic steward time allocation must be funded in role descriptions and performance expectations. One way to estimate required stewards:

$$N_{stewards} = \left\lceil \frac{\sum_{i} h_i}{H_{avail}} \right\rceil$$

where $h_i$ is the monthly stewardship effort (hours) for domain $i$ and $H_{avail}$ is the monthly hours a steward can realistically dedicate. There is no universally valid ratio of stewards to data assets, so base estimates on measured effort in the organization. [Inference]

#### Data Custodian / Platform Team

- Operates storage, pipelines, backup, encryption, and access mechanisms.
- Implements controls that owners and stewards decide. Does not decide business access or meaning.
- Provides technical evidence (access logs, lineage extracts, backup verification) for audits.

#### Data Product Owner

- Treats a curated dataset or service as a product with consumers, a roadmap, and service levels (freshness, availability, quality thresholds).
- Maintains the contract, versioning, and deprecation policy.
- Works with stewards for definitions and with custodians for delivery.

#### Privacy, Security, Legal, and Records Roles

| Role | Governance contribution |
| --- | --- |
| Data protection / privacy officer | Advises on lawful basis, purpose limitation, impact assessments, and subject rights. Many privacy laws require designating such a role for certain organizations, including public authorities, so verify the applicable law |
| Information security officer | Defines security controls, classification handling rules, incident response |
| Legal counsel | Interprets obligations, contracts, data sharing agreements |
| Records manager | Maintains retention schedules and disposal procedures |
| Enterprise / data architect | Ensures standards align with the target architecture and integration patterns |

#### Data Producers and Consumers

- **Producers** are accountable for accurate capture at the source, following entry standards.
- **Consumers** are accountable for using data within allowed purposes, reporting defects, and respecting classification.
- Governance that ignores these two groups remains theoretical, because most quality defects originate at capture and most misuse occurs at consumption.

#### AI and Analytics Model Roles

When analytics and machine learning rely on governed data, additional roles are common:

- **Model owner:** accountable for a model's purpose, performance, and retirement.
- **Model risk or AI review function:** assesses bias, explainability, human oversight, and appeal mechanisms for decisions affecting people.
- **Feature or training-data steward:** ensures training data provenance, consent basis, and quality.

### Organizational Structure Diagram

```mermaid
flowchart TD
    EX["Executive sponsor / CDO"] --> GC["Data Governance Council"]
    GC --> GO["Data Governance Office"]
    GC --> DC1["Domain council: Civil registry"]
    GC --> DC2["Domain council: Property and tax"]
    GC --> DC3["Domain council: Permits and licensing"]
    DC1 --> OW1["Data owner"]
    DC2 --> OW2["Data owner"]
    DC3 --> OW3["Data owner"]
    OW1 --> ST1["Domain steward"]
    OW2 --> ST2["Domain steward"]
    OW3 --> ST3["Domain steward"]
    GO -.->|"standards, tooling, coaching"| ST1
    GO -.->|"standards, tooling, coaching"| ST2
    GO -.->|"standards, tooling, coaching"| ST3
    PR["Privacy / DPO"] -.->|"advice"| GC
    SEC["Security"] -.->|"advice"| GC
    CU["Custodians / platform team"] -.->|"implements controls"| ST1
    CU -.->|"implements controls"| ST2
    CU -.->|"implements controls"| ST3
```

### Decision Rights

An operating model is largely a map of decision rights. A widely cited framing from Khatri and Brown (2010) groups data governance into five decision domains.

| Decision domain | Core question | Typical decider | Typical input providers |
| --- | --- | --- | --- |
| Data principles | What is the role of data in the business and what rules guide its use? | Council / executive sponsor | Owners, privacy, legal |
| Data quality | What quality is required for each use? | Data owner | Stewards, consumers, analysts |
| Metadata | What do data elements mean and how are they documented? | Steward (domain), council for enterprise terms | Architects, consumers |
| Data access | Who may see or use which data, and for what purpose? | Data owner | Steward, privacy, security |
| Data lifecycle | How long is data kept, archived, and disposed of? | Owner with legal and records approval | Records manager, custodian |

**Decision Rights Escalation Flow**

```mermaid
flowchart TD
    A["Issue or request raised"] --> B{"Within steward authority?"}
    B -->|"Yes"| C["Steward resolves and logs decision"]
    B -->|"No"| D["Data owner decides"]
    D --> E{"Cross-domain impact or policy exception?"}
    E -->|"No"| F["Owner decision logged"]
    E -->|"Yes"| G["Governance council decides"]
    G --> H["Decision recorded in register"]
    C --> I["Update catalog, glossary, quality rules"]
    F --> I
    H --> I
    I --> J["Notify affected consumers"]
```

Escalation should be a defined path with response-time expectations at each level, not an informal appeal to whoever is most senior.

### RACI Design

A RACI matrix removes ambiguity. The central rule is that **every activity has exactly one Accountable role** and at least one Responsible role.

| Activity | Council | Governance Office | Owner | Steward | Custodian | Privacy | Consumer |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Approve enterprise data policy | A | R | C | C | C | C | I |
| Approve business glossary term | I | C | A | R | I | I | C |
| Set quality threshold for a CDE | I | C | A | R | C | I | C |
| Approve access to restricted data | I | I | A | R | C | C | I |
| Provision approved access | I | I | I | C | A/R | I | I |
| Define retention rule | I | C | A | R | C | C | I |
| Execute retention disposal | I | I | I | C | A/R | I | I |
| Report a data defect | I | I | I | R | C | I | R |
| Approve a policy exception | A | C | C | C | C | C | I |

*(R = Responsible, A = Accountable, C = Consulted, I = Informed)*

**Example: validating a RACI matrix automatically (Python)**

```python
from collections import defaultdict

# (activity, role, code)
RACI = [
    ("approve_glossary_term", "owner", "A"),
    ("approve_glossary_term", "steward", "R"),
    ("approve_glossary_term", "consumer", "C"),
    ("approve_restricted_access", "owner", "A"),
    ("approve_restricted_access", "steward", "R"),
    ("approve_restricted_access", "privacy", "C"),
    ("provision_access", "custodian", "A"),
    ("provision_access", "custodian", "R"),
    ("define_retention_rule", "owner", "A"),
    ("define_retention_rule", "steward", "R"),
    ("define_retention_rule", "council", "A"),   # deliberate defect: second Accountable
    ("report_defect", "consumer", "C"),          # deliberate defect: no Responsible
]

def validate(entries):
    by_activity = defaultdict(lambda: defaultdict(set))
    for activity, role, code in entries:
        for c in code.split("/"):
            by_activity[activity][c].add(role)
    problems = []
    for activity, codes in by_activity.items():
        accountable = codes.get("A", set())
        responsible = codes.get("R", set())
        if len(accountable) != 1:
            problems.append(f"{activity}: expected exactly 1 Accountable, found {len(accountable)} {sorted(accountable)}")
        if not responsible:
            problems.append(f"{activity}: no Responsible role assigned")
    return problems

if __name__ == "__main__":
    for p in validate(RACI):
        print("RACI ISSUE:", p)
```

**Output**

```text
RACI ISSUE: define_retention_rule: expected exactly 1 Accountable, found 2 ['council', 'owner']
RACI ISSUE: report_defect: no Responsible role assigned
```

The same pattern can run in a repository or CI job that stores the role registry as code, so ambiguity is caught when the model changes.

### Forums and Cadence

| Forum | Purpose | Participants | Typical cadence |
| --- | --- | --- | --- |
| Executive steering | Funding, risk, and strategic alignment | Executive sponsor, senior leaders | Quarterly |
| Data Governance Council | Policy approval, escalations, KPI review | Council members, governance office | Monthly or bi-monthly |
| Domain council / domain working group | Domain priorities, glossary, quality targets | Owner, stewards, key consumers | Monthly |
| Steward community of practice | Harmonize practice, share techniques, resolve shared-term conflicts | All stewards, governance office | Bi-weekly or monthly |
| Issue triage | Prioritize and assign open data issues | Stewards, custodians | Weekly |
| Policy and standards review | Retire, revise, or approve policies | Governance office, owners, legal | Annual (plus on trigger) |

Meetings alone are not governance. Each forum needs a written purpose, a decision log, and an attendance expectation, and unproductive forums should be merged or ended. Cadences above are common starting points and should be tuned to the organization. [Inference]

### Policy, Standard, and Procedure Hierarchy

| Layer | Question answered | Example | Approver |
| --- | --- | --- | --- |
| Principle | What do we believe? | "Data is managed as a shared enterprise asset." | Council / executive |
| Policy | What must we do? | "Every data set containing personal data has a named owner and a recorded purpose." | Council |
| Standard | What measurable condition applies? | "Restricted data must be encrypted at rest and in transit." | Council / security / architecture |
| Procedure | How do we comply? | Step-by-step access request and review process | Owner / governance office |
| Guideline | What is recommended? | Naming conventions for derived data sets | Governance office |

Keep policies short, enforceable, and traceable to a risk or objective. Policies that cannot be monitored will not be followed.

### Governance Charter

A charter formalizes the operating model's mandate. Here is a template as structured data.

**Example: governance charter (YAML)**

```yaml
governance_charter:
  version: 1.0
  purpose: >
    Ensure data is managed as a trusted, secure, and value-generating asset
    aligned with organizational objectives.
  scope:
    included: [all structured and unstructured data created, received, or held by the organization]
    excluded: [personal data of staff held solely in personal devices]
  authority:
    sponsor: chief-data-officer
    reports_to: executive-leadership-team
  bodies:
    - name: data-governance-council
      chair: chief-data-officer
      members: [domain-owners, privacy-officer, security-officer, enterprise-architect, legal-counsel]
      quorum: 60%
      meets: monthly
      decides: [enterprise-policy, classification-scheme, cross-domain-disputes, policy-exceptions]
    - name: data-governance-office
      lead: governance-program-lead
      responsibilities: [program-management, metrics, tooling, training, policy-library]
  roles:
    data_owner:
      appointed_by: data-governance-council
      accountable_for: [access-approval, quality-targets, risk-acceptance, retention-rules]
    data_steward:
      appointed_by: data_owner
      time_allocation_expectation: documented-in-job-description
      responsible_for: [definitions, quality-rules, issue-triage]
    data_custodian:
      appointed_by: it-leadership
      responsible_for: [storage-security, backup, access-provisioning]
  escalation:
    levels: [steward, data_owner, data-governance-council, executive-leadership-team]
    response_targets_business_days: {steward: 5, data_owner: 10, council: 30}
  review_cycle_months: 12
```

Treat this as a template. Field names, thresholds, and response targets must be adapted to the organization.

### Role Description Template

A role description makes accountability concrete and supports performance management.

| Section | Content to define |
| --- | --- |
| Purpose | Why the role exists |
| Accountabilities | Decisions and outcomes the role owns |
| Authority | What the role may approve without escalation |
| Inputs and outputs | What the role receives and produces (for example, approved definitions, quality reports) |
| Time expectation | Estimated recurring effort, formally recognized |
| Required skills | Domain knowledge, data literacy, facilitation |
| Success measures | Observable indicators (see metrics below) |
| Backup | Named deputy to avoid single points of failure |

### Governance Workflow Example: Access to Restricted Data

```mermaid
sequenceDiagram
    participant C as Consumer
    participant S as Steward
    participant O as Data owner
    participant P as Privacy officer
    participant K as Custodian
    C->>S: Submit access request (purpose, scope, duration)
    S->>S: Check classification and purpose against policy
    S->>P: Request privacy review (if personal data)
    P-->>S: Recommendation
    S->>O: Present request and recommendation
    O-->>S: Approve, approve with conditions, or deny
    S->>K: Provisioning ticket (if approved)
    K->>K: Apply least-privilege access and logging
    K-->>C: Access granted with expiry
    S->>S: Record decision in the register
```

**Example: role-based access aligned to governance roles (SQL)**

```sql
-- Roles aligned to governance responsibilities
CREATE ROLE analyst_restricted_read;
CREATE ROLE steward_domain_registry;
CREATE ROLE custodian_admin;

-- Consumers read only a masked view of restricted data
GRANT SELECT ON registry.residents_masked TO analyst_restricted_read;

-- Stewards may read full data and update quality reference tables, but not drop objects
GRANT SELECT ON registry.residents TO steward_domain_registry;
GRANT SELECT, INSERT, UPDATE ON registry.quality_rules TO steward_domain_registry;

-- Custodians manage structures; access to row-level content is granted separately and audited
GRANT USAGE ON SCHEMA registry TO custodian_admin;
```

The principle of separating who **decides** access (owner) from who **implements** it (custodian) is more important than the exact syntax. SQL privilege syntax varies by database engine, so adapt to the target system.

### Metrics for the Operating Model

| Category | Example metric | What it indicates |
| --- | --- | --- |
| Role coverage | CDEs and critical assets with named owner and steward | Whether accountability exists |
| Decision effectiveness | Median time from request to decision, by level | Whether decision rights work |
| Escalation health | Percentage of issues resolved at steward level | Whether authority is placed correctly |
| Participation | Council and steward forum attendance, steward time actually spent | Whether roles are resourced |
| Policy adoption | Percentage of systems/assets compliant with each policy | Whether policies are enforceable |
| Issue management | Open data issues by age, mean time to resolve | Operational responsiveness |
| Knowledge | Percentage of stewards trained and certified in internal standards | Capability |
| Business outcome | Reduction in reconciliation effort, improved reporting trust | Value of governance |
| Sustainability | Reduction in duplicate data sets and unowned (orphaned) data volume | Lifecycle discipline |

$$\text{Role coverage} = \frac{\text{Assets with named owner and steward}}{\text{Total in-scope assets}} \times 100\%$$



$$\text{First-level resolution rate} = \frac{\text{Issues resolved by stewards}}{\text{Total issues raised}} \times 100\%$$

A very low first-level resolution rate suggests stewards lack authority or skills, while a rate near 100% on contentious items may indicate that cross-domain issues are not being surfaced. [Inference]

### Maturity Progression of the Operating Model

Frameworks define maturity stages differently. The staged view below is a generic synthesis and is not any single published model.

| Stage | Structure | Roles | Decision rights | Typical risk |
| --- | --- | --- | --- | --- |
| Initial | No formal structure | Individuals act informally | Implicit and inconsistent | Heroics, silos |
| Emerging | Sponsor and informal council | Owners named for key data, few stewards | Partly documented | Roles on paper only |
| Defined | Charter, council, governance office | Owners and stewards across main domains | Documented RACI and escalation | Overhead, uneven participation |
| Managed | Federated with domain councils | Roles in job descriptions and performance goals | Measured, decisions logged | Policy fatigue |
| Optimized | Governance embedded in platforms and delivery pipelines | Product owners and stewards integral to delivery | Automated enforcement with human oversight for exceptions | Complacency, drift from changing business needs |

### Embedding Governance in Delivery

As maturity increases, governance moves from meetings to workflow and automation, sometimes called computational or policy-as-code governance:

- Ownership and classification are mandatory fields at data ingestion.
- Pipelines fail when required quality checks or contracts are violated.
- Access requests flow through a ticketed workflow that records the owner's decision.
- Catalog and lineage are updated automatically from pipeline metadata.
- Retention rules trigger automated archival and deletion with steward approval of exceptions.

Automation reduces manual effort but does not remove accountability, because someone must own each rule, review its results, and handle exceptions. Automated enforcement can also embed errors at scale, so rules need testing and review. [Inference]

### Sustainability Considerations

- **Lifecycle accountability.** Data without an owner is rarely deleted. Assigning owners and retention decisions reduces stored volume, cost, and energy use.
- **Duplicate control.** Governance decision rights over "authoritative sources" reduce uncontrolled copies and redundant pipelines.
- **Sustainable staffing.** Governance fails when it depends on a few overextended people. Fund stewardship time, define backups, and rotate responsibilities where practical.
- **Proportionate overhead.** Heavy review processes for low-risk data create delay and workarounds. Tier controls by data classification and criticality so effort concentrates where risk and value are highest.
- **Resilience.** Documented roles, charters, and decision logs preserve institutional knowledge through staff turnover and leadership changes.
- **Environmental impact.** Include data volume growth, storage tiering, and compute-heavy analytics in council metrics so environmental cost is a visible governance concern.

### Common Anti-Patterns

| Anti-pattern | Why it fails | Remedy |
| --- | --- | --- |
| IT-owned data | IT cannot decide business meaning, risk, or access | Assign business owners; keep IT as custodian |
| Roles without time or authority | Stewardship becomes an unrewarded extra duty | Document time allocation and include it in performance goals |
| Council with no decision power | Becomes a status meeting | Define decisions it owns and record outcomes |
| Multiple Accountable parties | Everyone and no one is responsible | Enforce exactly one Accountable per activity |
| Governance as policing only | Drives workarounds and shadow data | Pair controls with enablement, tooling, and quick service |
| Over-centralization | Bottleneck and low domain buy-in | Federate execution while keeping central standards |
| Over-decentralization | Conflicting definitions and incompatible data | Establish minimum enterprise standards and shared glossary |
| Launching everywhere at once | Exhausts capacity | Start with high-value domains and critical data elements |
| No sponsor renewal | Program decays when sponsor changes | Embed in charter and executive reporting |
| Static model | Does not adapt as maturity grows | Review the operating model annually |
| Single point of failure | One steward or lead leaves and knowledge is lost | Name deputies and document decisions |

### Implementation Roadmap

1. **Secure sponsorship and mandate.** Confirm an executive sponsor, scope, and the business outcomes governance must serve.
2. **Assess current state.** Identify who already makes data decisions (de facto owners and stewards), map existing forums, and baseline pain points.
3. **Choose the operating model.** Score archetypes against agreed criteria and select a model with a planned evolution path.
4. **Draft the charter.** Define purpose, scope, authority, bodies, escalation levels, and review cycle.
5. **Define roles and RACI.** Write role descriptions, assign names, and validate that each activity has one Accountable role.
6. **Prioritize domains and CDEs.** Start with a few domains tied to strategic outcomes.
7. **Stand up forums.** Launch the council, governance office, and steward community with agendas and decision logs.
8. **Establish core policies.** Begin with classification, ownership, quality, access, and retention.
9. **Enable the roles.** Train owners and stewards, provide catalog and glossary tooling, and publish quick-reference guides.
10. **Measure and report.** Track role coverage, decision times, and issue resolution. Report to the council and executives.
11. **Expand and automate.** Extend to more domains and embed controls in pipelines and workflows.
12. **Review and evolve.** Reassess the model annually and adjust structure, forums, and roles as maturity grows.

### Worked Example: Municipal Federated Operating Model

**Scenario:** A mid-sized local government operates permits, civil registry, property tax, and social services systems built independently. Definitions conflict, nobody can authorize data sharing quickly, and reports are reconciled manually. Leadership wants faster, safer data sharing across departments.

**Step 1: Choose the model.** Using weighted scoring, leadership selects a federated model with a small governance office, because departments are autonomous but need shared resident and parcel data.

**Step 2: Establish the strategic tier.** The city administrator acts as executive sponsor. A Data Governance Council is formed with department heads, the information technology head, the data protection officer, the records officer, and legal counsel.

**Step 3: Appoint owners and stewards.**

| Domain | Data owner | Domain steward | Key data (CDEs) |
| --- | --- | --- | --- |
| Civil registry | City civil registrar | Registry records supervisor | Resident identifier, name, birth date |
| Property and tax | City assessor | Assessment records analyst | Parcel identifier, owner of record |
| Permits and licensing | Permits office head | Permit systems analyst | Application status, parcel reference |
| Social services | Social welfare officer | Case records coordinator | Household identifier, eligibility status |

**Step 4: Define decision rights.** Owners approve access to their domain's data. Shared definitions (for example, "resident" and the standard address format) go to the council. Policy exceptions need council approval and are recorded in the decision register.

**Step 5: Set cadence.** The council meets monthly, domain working groups meet monthly, stewards meet bi-weekly, and issue triage runs weekly.

**Step 6: Run the first decisions.** The council approves a data classification scheme and a data-sharing request procedure. The registry domain publishes a single definition of "resident," and the glossary records it.

**Step 7: Measure.**

**Output** (illustrative)

| Metric | Baseline | After two quarters |
| --- | --- | --- |
| CDEs with named owner and steward | 0 of 8 | 8 of 8 |
| Median days to decide an inter-department data access request | 45 | 9 |
| Issues resolved at steward level | 20% | 68% |
| Monthly report preparation (staff hours) | 120 | 45 |
| Open data issues older than 60 days | 31 | 9 |

These figures are hypothetical and illustrate the shape of improvement. Actual results depend on starting conditions, resourcing, and adoption. In this scenario the model works because the sponsor has real authority, owners are business executives, stewards have recognized time, and the escalation path is short and logged.

**Conclusion**

A data governance operating model turns a set of intentions into reliable decision-making. The essentials are:

- Separate governance (decision rights and rules) from management (execution), and design for both.
- Choose an operating model by weighted fit to the organization, and plan its evolution rather than treating it as permanent.
- Assign business ownership with real authority, fund stewardship time, and keep custodians in the technical role.
- Define decision rights explicitly through a charter, RACI with exactly one Accountable role per activity, and a short escalation path.
- Run purposeful forums with decision logs, and measure role coverage, decision speed, and issue resolution.
- Tier controls by data criticality so governance is proportionate and sustainable.
- Embed governance into pipelines and workflows as maturity grows, while keeping human accountability for rules and exceptions.
- Review the operating model regularly so it adapts to changing strategy, regulation, and capacity.

Organizations that get the operating model right gain faster and safer data sharing, clearer accountability, lower compliance risk, and a durable base for analytics and AI.

**Related Topics**

- Data governance frameworks (DAMA-DMBOK, DCAM, and other reference models)
- Data stewardship programs and steward community building
- Chief Data Officer role design and executive sponsorship
- Federated and computational governance in data mesh
- Data ownership and accountability models
- RACI design and decision-rights frameworks
- Data governance charters and policy libraries
- Data classification, access governance, and approval workflows
- Data privacy governance and the data protection officer role
- Master data and reference data governance
- Data quality governance and issue management
- Metadata governance, business glossaries, and data catalogs
- Data lifecycle and retention governance
- AI and model governance roles and review boards
- Governance metrics, maturity assessment, and change management