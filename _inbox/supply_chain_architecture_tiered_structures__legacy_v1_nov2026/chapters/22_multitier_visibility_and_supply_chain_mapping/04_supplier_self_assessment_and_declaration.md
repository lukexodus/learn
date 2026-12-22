## Supplier Self Assessment and Declaration


A **supplier self-assessment** is a structured set of questions (a Self-Assessment Questionnaire, SAQ) that a supplier answers about its own practices, controls, products, and sub-suppliers. A **supplier declaration** is a formal statement, signed by an authorized representative, that asserts a specific fact or conformity (for example, "these parts contain no listed restricted substances" or "these minerals do not originate from smelters outside an approved list"). Together they are the most scalable data-collection mechanism for **multitier visibility**, the ability of a buyer to see beyond its direct (Tier 1) suppliers into Tier 2, Tier 3, and raw-material origins. They are also the least independently verified, so their value depends on how they are designed, validated, scored, and combined with other evidence.

Behavior, templates, versions, and legal requirements described here are generic and vary by industry scheme, platform, jurisdiction, and release. Regulatory dates and scope change frequently and should be confirmed before use.

### Definitions and Scope

| Term | Definition |
| --- | --- |
| **Self-Assessment Questionnaire (SAQ)** | A questionnaire completed by the supplier about its own policies, systems, and performance, often aligned to a code of conduct or standard. |
| **Supplier declaration** | A signed statement of fact or conformity made by the supplier, usually tied to a legal entity, a scope (site, product, period), and a validity date. |
| **Supplier's Declaration of Conformity (SDoC)** | A declaration that a product or service meets specified requirements. ISO/IEC 17050-1 and 17050-2 define general requirements and supporting documentation for such declarations. |
| **Attestation** | A declaration made under a stronger formal commitment, such as a notarized statement or a contractual representation and warranty. |
| **Certification** | An independent third party's written assurance of conformity (for example, a management-system certificate). |
| **Audit** | A systematic examination by the buyer (second party) or an independent body (third party) to verify practices against criteria. |
| **Material declaration** | Product-composition data disclosed by a supplier, for example through the International Material Data System (IMDS) or the IPC-1752 standard. |
| **Due diligence** | A risk-based process to identify, prevent, mitigate, and account for adverse impacts in the supply chain. |
| **Flow-down** | A contractual obligation that requires a supplier to impose the same requirements on its own suppliers. |
| **Assurance level** | The degree of independent confirmation behind a data point (self-declared, evidenced, verified, certified). |

### Role in Multitier Visibility

Supply chain mapping builds a graph of legal entities (nodes) and supply relationships (edges). Direct contract data covers Tier 1 reliably, but it does not describe the buyer's suppliers' suppliers. Self-declaration fills the gap:

- **Identity and structure:** Suppliers list their own sub-suppliers, sites, ownership, and countries of origin, which are the edges and nodes for Tier 2 and beyond.
- **Practices and controls:** Suppliers describe policies and management systems for labor, environment, ethics, quality, and security.
- **Product and material facts:** Suppliers declare composition, origin, and compliance status for the items they provide.
- **Cascade trigger:** A Tier 1 response that names sub-suppliers becomes the contact list for the next tier of requests.

Self-reported data is cheap and broad but carries known reliability limits: unverified statements, aspirational answers, incomplete knowledge of sub-tiers, and inconsistent interpretation. A mature program treats the SAQ as the first layer of an **assurance ladder**, not as proof.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="100%" role="img" aria-labelledby="al1">
<title id="al1">Assurance Ladder for Supplier Information (svg_diagram)</title>
<rect width="960" height="400" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Assurance Ladder for Supplier Information (svg_diagram)</text>
<rect x="60" y="240" width="200" height="90" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="160" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#7f1d1d">L1 Self-declared</text>
<text x="160" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Statement without evidence</text>
<text x="160" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Lowest cost, lowest credibility</text>
<rect x="280" y="180" width="200" height="150" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="380" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#713f12">L2 Self-declared + evidence</text>
<text x="380" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Policies, permits, records</text>
<text x="380" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Desk review by the buyer</text>
<text x="380" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Moderate cost</text>
<rect x="500" y="120" width="200" height="210" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="600" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#14532d">L3 Second-party verified</text>
<text x="600" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Buyer audit, site visit,</text>
<text x="600" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">worker interviews, data checks</text>
<text x="600" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Higher cost, targeted scope</text>
<rect x="720" y="60" width="200" height="270" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="820" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">L4 Third-party certified</text>
<text x="820" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Independent audit body,</text>
<text x="820" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">accredited certificate</text>
<text x="820" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f2937">Highest cost, highest credibility</text>
<text x="160" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Coverage: all suppliers</text>
<text x="380" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Coverage: most suppliers</text>
<text x="600" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Coverage: risk-selected</text>
<text x="820" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Coverage: critical or high risk</text>
<line x1="60" y1="368" x2="920" y2="368" stroke="#374151" stroke-width="2" marker-end="url(#arrA)" />
<text x="480" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Increasing credibility, cost, and effort per supplier</text>
</svg>

### Types of Self-Assessment and Declaration

| Domain | Typical Instrument | Primary Content | Notes |
| --- | --- | --- | --- |
| Social and environmental responsibility | Industry SAQs aligned to a code of conduct (for example, the Responsible Business Alliance SAQ), shared-platform questionnaires | Labor, health and safety, environment, ethics, management systems | Often scored; some platforms add document review |
| Climate and environmental disclosure | Supply-chain disclosure programs (for example, CDP Supply Chain) | Emissions, targets, water, forests | Quantitative data requiring methodology checks |
| Conflict and responsible minerals | Reporting templates (Conflict Minerals Reporting Template, CMRT; Extended and Additional Minerals Reporting Templates) from the Responsible Minerals Initiative | Smelter and refiner identification, due-diligence policy | Smelter lists can be cross-checked with assurance-program status |
| Chemical and material compliance | IMDS entries, IPC-1752 declarations, substance declarations for REACH and RoHS, SCIP notifications | Substance content and thresholds per article | Machine-readable formats enable automated checks |
| Product conformity | SDoC under ISO/IEC 17050, EU Declaration of Conformity | Conformity of a product to standards or regulations | Signed by the party responsible for the product |
| Trade and origin | Origin declarations, long-term supplier declarations for preferential origin, forced-labor tracing documents | Country of origin, input origin, supply-chain tracing | Used in customs and import-control contexts |
| Cybersecurity | Shared security questionnaires (for example, SIG, CAIQ), NIST SP 800-171 self-assessment scores, sector schemes such as TISAX | Control implementation and maturity | Some schemes require later third-party assessment |
| Quality and manufacturing | Process self-assessments aligned to quality standards or customer-specific requirements | Process controls, traceability | Often a precursor to a quality audit |
| Business continuity and financial | Continuity plan attestations, financial health self-reports | Recovery capability, ownership, financial exposure | Combined with external data |
| Supply chain structure | Sub-supplier lists, site lists, ownership disclosures | Names, addresses, identifiers, tier relationships | The core data for multitier mapping |

### Anatomy of a Self-Assessment

#### Questionnaire Design Principles

- **Scope first:** Define the responding entity, sites, product families, and reporting period before any question is asked. Answers that mix scopes cannot be compared.
- **Standard taxonomies:** Use recognized standards and controlled vocabularies (country codes, commodity codes, identifiers) so answers can be aggregated.
- **Conditional logic:** Show deeper modules only when a trigger answer requires it, to avoid fatigue for low-risk suppliers.
- **Evidence-linked questions:** For high-impact controls, require a document, record, or identifier, not only a yes or no answer.
- **Unambiguous wording:** Prefer observable, verifiable statements ("a written policy prohibiting recruitment fees exists and is communicated to workers") over broad ones ("we respect workers").
- **Multilingual and accessible:** Provide translations, glossaries, and examples, since interpretation errors in a second language are a common source of misdeclaration.

#### Question Types

| Type | Example | Reliability Concern | Mitigation |
| --- | --- | --- | --- |
| Binary | "Do you hold valid environmental permits?" | Easy to answer optimistically | Require permit number and expiry |
| Maturity scale | "Rate your grievance mechanism from 1 to 5" | Subjective | Use behavior-anchored scale descriptions |
| Quantitative | "Annual Scope 1 emissions" | Boundary and method differences | Specify protocol, boundary, and units |
| List or table | "List your suppliers of raw material X" | Incomplete or outdated | Validate with identifiers; require update dates |
| Free text | "Describe your due-diligence process" | Hard to score | Use sparingly; apply structured review |
| File upload | "Attach your policy" | Mismatched or stale documents | Check issue date, signatory, and language |

#### Example Module

**Example**

| ID | Question | Response Type | Evidence Required | Weight | Critical |
| --- | --- | --- | --- | --- | --- |
| LAB-01 | Written policy prohibits forced, bonded, and involuntary labor | Binary | Policy document | 3 | Yes |
| LAB-02 | Written policy prohibits worker-paid recruitment fees | Binary | Policy document | 2 | No |
| ENV-01 | All required environmental permits are current | Binary | Permit numbers and expiry dates | 2 | Yes |
| ENV-02 | Greenhouse gas emissions are tracked | Maturity scale | Methodology note | 1 | No |
| GOV-01 | A list of sub-suppliers for this product family is provided | List | Entity identifiers | 2 | No |

A question is **critical** (also called a knockout item) when a negative answer triggers escalation regardless of the overall score.

#### Scoring Model

Let $s_i\in[0,1]$ be the normalized answer score and $w_i$ the weight of question $i$. The raw score is:

$$S=\frac{\sum_{i}w_i s_i}{\sum_{i}w_i}$$

Because self-reported answers have different levels of support, a credibility factor $c_i$ can discount them by evidence level (for example, no evidence 0.5, document 0.8, verified 1.0). The factors are design choices, not standards [Inference: values should be calibrated against observed verification outcomes]:

$$\tilde{S}=\frac{\sum_{i}w_i s_i c_i}{\sum_{i}w_i}$$

Combining the supplier's inherent risk $R_{inh}\in[0,1]$ (driven by country, commodity, process, spend, and criticality) with the credibility-adjusted control score gives a **residual risk**:

$$R_{res}=R_{inh}\left(1-\tilde{S}\right)$$

An optional age discount, $c(t)=c_0e^{-\lambda t}$, reduces the credibility of a response as it ages, which supports periodic refresh [Inference: the decay form and rate are design choices].

#### Reference Implementation

**Example**

```python
import math
from dataclasses import dataclass

CREDIBILITY = {"none": 0.5, "document": 0.8, "verified": 1.0}

@dataclass
class Question:
    qid: str
    weight: float
    critical: bool = False

QUESTIONS = [
    Question("LAB-01 No forced labor policy", 3.0, True),
    Question("LAB-02 Recruitment fee policy", 2.0),
    Question("ENV-01 Permits current", 2.0, True),
    Question("ENV-02 Emissions tracked", 1.0),
    Question("GOV-01 Sub-supplier list provided", 2.0),
]

# score in [0,1]; evidence level per answer
SUPPLIERS = {
    "Supplier A": {"inherent": 0.30, "answers": {
        "LAB-01 No forced labor policy": (1.0, "verified"),
        "LAB-02 Recruitment fee policy": (1.0, "document"),
        "ENV-01 Permits current": (1.0, "document"),
        "ENV-02 Emissions tracked": (0.5, "none"),
        "GOV-01 Sub-supplier list provided": (1.0, "document")}},
    "Supplier B": {"inherent": 0.60, "answers": {
        "LAB-01 No forced labor policy": (1.0, "none"),
        "LAB-02 Recruitment fee policy": (1.0, "none"),
        "ENV-01 Permits current": (1.0, "none"),
        "ENV-02 Emissions tracked": (1.0, "none"),
        "GOV-01 Sub-supplier list provided": (0.0, "none")}},
    "Supplier C": {"inherent": 0.70, "answers": {
        "LAB-01 No forced labor policy": (0.0, "none"),
        "LAB-02 Recruitment fee policy": (0.5, "document"),
        "ENV-01 Permits current": (1.0, "verified"),
        "ENV-02 Emissions tracked": (0.0, "none"),
        "GOV-01 Sub-supplier list provided": (0.5, "document")}},
}

def assess(name, data):
    total_w = sum(q.weight for q in QUESTIONS)
    raw = adj = 0.0
    flags = []
    for q in QUESTIONS:
        s, ev = data["answers"][q.qid]
        raw += q.weight * s
        adj += q.weight * s * CREDIBILITY[ev]
        if q.critical and s < 0.5:
            flags.append(q.qid.split()[0])
    raw /= total_w
    adj /= total_w
    residual = data["inherent"] * (1 - adj)
    if flags or residual >= 0.35:
        tier = "HIGH"
    elif residual >= 0.15:
        tier = "MEDIUM"
    else:
        tier = "LOW"
    return raw, adj, residual, flags, tier

print(f"{'Supplier':11s} {'Raw':>5s} {'Adj':>5s} {'Inh':>5s} {'Resid':>6s} {'Knockout':10s} Tier")
for n, d in SUPPLIERS.items():
    raw, adj, res, flags, tier = assess(n, d)
    print(f"{n:11s} {raw:5.2f} {adj:5.2f} {d['inherent']:5.2f} {res:6.3f} {','.join(flags) or '-':10s} {tier}")

# Multi-tier cascade sizing
def tier_nodes(n1, b, dedupe, tiers=3):
    out, n = [], n1
    for k in range(1, tiers + 1):
        out.append(round(n))
        n = n * b * dedupe
    return out

print("\nUnique nodes per tier (n1=200, b=8, dedupe=0.6):", tier_nodes(200, 8, 0.6))
rho = 0.8
print("Chain completeness at tier k with rho=0.8:", [round(rho**k, 3) for k in (1, 2, 3)])

# Sample size to detect >=1 misdeclaration
def sample_size(p, conf):
    return math.ceil(math.log(1 - conf) / math.log(1 - p))
for p in (0.10, 0.05, 0.02):
    print(f"p={p:.2f} conf=0.95 -> n={sample_size(p, 0.95)}")
```

**Output**

```text
Supplier      Raw   Adj   Inh  Resid Knockout   Tier
Supplier A   0.95  0.80  0.30  0.059 -          LOW
Supplier B   0.80  0.40  0.60  0.360 -          HIGH
Supplier C   0.40  0.36  0.70  0.448 LAB-01     HIGH

Unique nodes per tier (n1=200, b=8, dedupe=0.6): [200, 960, 4608]
Chain completeness at tier k with rho=0.8: [0.8, 0.64, 0.512]
p=0.10 conf=0.95 -> n=29
p=0.05 conf=0.95 -> n=59
p=0.02 conf=0.95 -> n=149
```

Reading the scoring results:

- **Supplier A** has a high raw score and mostly documented or verified answers, so the credibility-adjusted score stays high and residual risk is low.
- **Supplier B** reports a raw score of 0.80, yet every answer lacks evidence, so the adjusted score falls to 0.40. Combined with higher inherent risk, the supplier lands in the high tier, and the absent sub-supplier list is itself a visibility gap.
- **Supplier C** triggers a critical-question knockout on LAB-01, which forces a high tier regardless of the numeric score.

### Structure of a Supplier Declaration

A declaration is a statement with legal and operational weight. A well-formed declaration has the following elements.

| Element | Purpose | Example Content |
| --- | --- | --- |
| Declarant identity | Binds the statement to a legal entity | Legal name, registration number, LEI or other identifier, address |
| Scope | Prevents scope ambiguity | Sites, product families or part numbers, time period |
| Statement | The assertion itself | "No intentionally added substance from list X is present above threshold Y" |
| Basis | How the declarant knows | Own testing, supplier declarations received, certificates |
| Reference standard or regulation | Defines the criteria | Standard name and version, regulation and article |
| Supporting evidence | Allows verification | Test reports, certificates, material data records |
| Signatory and authority | Establishes accountability | Name, role, signature, date |
| Validity and change obligation | Controls decay | Valid for 12 months; update on change of source, process, or formulation |
| Flow-down confirmation | Extends the chain | Confirmation that equivalent requirements were passed to sub-suppliers |
| Consequences clause | Deters false statements | Contractual remedies for false or misleading declarations |

#### Declaration Template

**Example**

```text
SUPPLIER DECLARATION

Declarant: [Legal entity name], [registration number], [address]
Declaration reference: [ID]    Version: [n]    Date: [YYYY-MM-DD]
Scope: [sites], [products or part numbers], [period covered]

The undersigned, being authorized to act on behalf of the declarant, declares that:
1. [Statement of fact or conformity, referencing standard or regulation and version].
2. The information is based on [own records / test reports / declarations received from sub-suppliers].
3. Sub-suppliers relevant to the scope are listed in Annex A.
4. The declarant has communicated equivalent requirements to those sub-suppliers.
5. The declarant will notify the buyer within [n] days of any change that affects this declaration.

Supporting evidence: [list of attached documents with identifiers and dates]
Valid until: [YYYY-MM-DD]

Name, title, signature, date
```

#### Machine-Readable Record

Digital declarations are easier to validate, version, and link to the supply chain graph. A minimal record structure:

```json
{
  "declarationId": "DECL-2026-000123",
  "declarant": {
    "legalName": "Example Components Co. Ltd.",
    "identifiers": [{"scheme": "LEI", "value": "EXAMPLE-LEI-0001"}]
  },
  "scope": {
    "sites": ["SITE-A"],
    "items": ["PN-1001", "PN-1002"],
    "periodStart": "2026-01-01",
    "periodEnd": "2026-12-31"
  },
  "statements": [
    {
      "ref": "LAB-01",
      "answer": true,
      "evidenceLevel": "document",
      "evidenceIds": ["DOC-778"]
    }
  ],
  "subSuppliers": [
    {"legalName": "Example Materials Ltd.", "country": "XX", "tier": 2, "item": "PN-1001"}
  ],
  "signatory": {"name": "A. Person", "role": "Compliance Director"},
  "validUntil": "2027-01-01",
  "templateVersion": "SAQ-3.2"
}
```

### Cascading Through Multiple Tiers

#### Cascade Patterns

| Pattern | How It Works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Tier-by-tier (relay) | Each supplier requests information from its own suppliers | Uses existing contractual relationships; scalable | Quality degrades with each hop; the buyer cannot see how requests were handled |
| Direct to all tiers | The buyer contacts Tier 2 and beyond directly through a shared platform | Consistent data and control | Requires the sub-supplier identities and consent; legal and relationship friction |
| Hybrid | Relay by default; direct engagement for high-risk or critical nodes | Balances effort and control | Needs clear escalation rules |
| Industry platform | Suppliers complete one profile shared with many buyers | Reduces questionnaire fatigue | Content may not match a buyer's specific needs |

```mermaid
flowchart TD
    OEM["Brand owner or OEM: sets requirements and risk segments"] --> T1["Tier 1 suppliers: SAQ plus declaration"]
    T1 -->|"Flow-down clause and sub-supplier list"| T2["Tier 2 suppliers: SAQ plus declaration"]
    T2 -->|"Flow-down clause and sub-supplier list"| T3["Tier 3 and beyond: lite declaration or origin data"]
    OEM -.->|"Direct request via shared platform for high-risk nodes"| T2
    OEM -.->|"Direct request for high-risk raw material nodes"| T3
    T1 --> VAL["Validation: automated checks, analytics, sampling"]
    T2 --> VAL
    T3 --> VAL
    VAL --> MAP["Supply chain map: nodes, edges, evidence level"]
    MAP -->|"Gaps and risks"| OEM
```

#### Why Prioritization Is Required

Starting with $n_1$ Tier 1 suppliers, each with an average of $b$ sub-suppliers, and a deduplication factor $\delta$ (the fraction of sub-suppliers that are unique rather than shared across suppliers), the number of unique nodes at tier $k$ is approximately:

$$N_k=n_1\left(b\delta\right)^{k-1}$$

**Example**

With $n_1=200$, $b=8$, and $\delta=0.6$, the program faces about 200 Tier 1, 960 Tier 2, and 4,608 Tier 3 entities (matching the computed output). Requesting a full SAQ from every node is neither feasible nor useful. The request depth must scale with risk and criticality.

#### Attenuation Across the Chain

If each tier returns a complete, usable declaration with probability $\rho$, and responses are independent, the probability that a given Tier $k$ node has an unbroken chain of complete declarations back to the buyer is:

$$P_k=\rho^{k}$$

With $\rho=0.8$, this is 0.80, 0.64, and 0.512 for Tiers 1, 2, and 3. This is a simplified model (real responses are correlated by region, industry, and relationship strength), but it shows why Tier 3 visibility through pure relay is structurally weak, and why high-risk nodes warrant direct engagement.

#### Coverage Metrics

Define the mapped-and-declared coverage at tier $k$:

$$V_k=\frac{M_k}{N_k}$$

where $M_k$ is the number of nodes at tier $k$ with a valid declaration and $N_k$ is the estimated number of nodes at that tier. A spend-weighted or risk-weighted version replaces node counts with the sum of spend or risk exposure. Because $N_k$ is itself an estimate, report it with its basis (for example, declared sub-supplier lists, trade data, or modeled estimates).

### Risk-Based Segmentation

| Segment | Selection Criteria | Instrument | Frequency | Verification |
| --- | --- | --- | --- | --- |
| Critical or high risk | Single-source, high-risk country or commodity, regulated material, high spend, prior findings | Full SAQ with required evidence plus declaration | Annual and on trigger events | Audit or document review; third-party certification where available |
| Medium | Moderate risk or importance | Standard SAQ plus declaration | Every 12 to 24 months | Sampled desk review and analytic checks |
| Low | Low risk, commodity items | Short attestation and code-of-conduct acknowledgment | Every 24 to 36 months | Automated checks; random sampling |
| Unknown or new | No data or new relationship | Onboarding screening questionnaire | At onboarding | Identity and sanctions screening |

Trigger events for an out-of-cycle assessment include ownership change, new site or sourcing country, reported incident, a regulatory change, a failed audit, or a significant shift in volume.

### Data Model and System Architecture

```mermaid
erDiagram
    LEGAL_ENTITY ||--o{ SITE : operates
    LEGAL_ENTITY ||--o{ SUPPLY_RELATIONSHIP : supplies
    LEGAL_ENTITY ||--o{ SUPPLY_RELATIONSHIP : buys
    SUPPLY_RELATIONSHIP }o--o{ ITEM : covers
    LEGAL_ENTITY ||--o{ DECLARATION : submits
    QUESTIONNAIRE_TEMPLATE ||--o{ QUESTION : contains
    DECLARATION }o--|| QUESTIONNAIRE_TEMPLATE : "uses version"
    DECLARATION ||--o{ RESPONSE : contains
    RESPONSE }o--|| QUESTION : answers
    RESPONSE ||--o{ EVIDENCE : "supported by"
    DECLARATION ||--o{ REVIEW : "reviewed in"
    REVIEW ||--o{ FINDING : raises
    FINDING ||--o| CORRECTIVE_ACTION : "leads to"
```

#### Core Entities

| Entity | Role |
| --- | --- |
| Legal entity and site | Nodes of the supply chain graph, resolved to unique identifiers |
| Supply relationship | Edge with tier, item or commodity, spend, and validity dates |
| Questionnaire template and question | Versioned content; version is stored with each response so scores stay interpretable |
| Declaration and response | The submitted data, with timestamps, submitter, and signatory |
| Evidence | Files or references with type, issue date, expiry, and review status |
| Review and finding | Validation outcome and issues discovered |
| Corrective action | Remediation plan with owner, due date, and closure evidence |

#### Identity and Entity Resolution

Self-declared names are inconsistent (abbreviations, translations, legal-form variants). Resolve them to stable identifiers before they are added to the graph:

- Legal entity identifiers such as the Legal Entity Identifier (LEI, ISO 17442), commercial registry numbers, tax identifiers, and proprietary business identifiers.
- Location identifiers such as Global Location Numbers (GLN) or geocoded addresses for sites.
- Fuzzy matching with human review for ambiguous matches, and a golden record maintained in the vendor master.

#### Integration Points

- **ERP and vendor master:** Source of Tier 1 identity, spend, and items.
- **PLM and bill of materials:** Link declarations to parts and materials for composition and origin questions.
- **Procurement and sourcing:** Gate onboarding and award decisions on declaration status.
- **Risk and compliance platforms:** Combine declarations with external risk data.
- **Supplier portal:** Collect responses, evidence, and signatures with audit trails.
- **Digital product records:** Some regulatory and industry initiatives use digital product passports and verifiable credentials to carry signed claims in machine-readable form [Inference: adoption and formats are still evolving].

### Validation and Verification

Self-reported data needs layers of control before it is used for decisions.

| Layer | Method | Examples |
| --- | --- | --- |
| Automated completeness and format | Rules engine | Required fields, identifier formats, valid date ranges, file types |
| Logical consistency | Cross-field checks | Claimed zero sub-suppliers but listed purchased materials; certificate scope does not match the declared site |
| Plausibility analytics | Statistics and benchmarks | Emissions intensity far from sector norms; identical free-text answers across unrelated suppliers; unusually fast completion |
| External corroboration | Third-party data | Corporate registries, sanctions and watch lists, certification databases, trade and customs records, adverse media, geospatial data |
| Evidence review | Human or assisted review | Check policy dates, signatory, coverage, translation accuracy |
| Verification | Audit, site visit, interviews, test sampling | Second-party audits, third-party audits, laboratory testing |
| Closed-loop learning | Outcome tracking | Compare declared scores with audit findings; recalibrate credibility factors |

#### Sampling Declarations for Verification

To check whether a population of declarations contains misstatements, a simple benchmark is the sample size needed to detect at least one misdeclaration with confidence $C$ if the true misdeclaration rate is at least $p$ (assuming random selection from a large population):

$$n=\left\lceil\frac{\ln(1-C)}{\ln(1-p)}\right\rceil$$

For $C=0.95$: $p=0.10$ requires 29 samples, $p=0.05$ requires 59, and $p=0.02$ requires 149 (matching the computed output). Risk-based sampling should oversample high-risk segments rather than draw uniformly [Inference: the appropriate design depends on the program's risk appetite and the population structure].

### Integrity and Misdeclaration Risks

| Cause | Description | Control |
| --- | --- | --- |
| Misunderstanding | Question misread, especially across languages or regulatory vocabularies | Plain wording, glossaries, examples, pilot testing |
| Aspirational answers | Supplier reports intended rather than actual practice | Behavior-anchored wording, evidence requirements |
| Limited sub-tier knowledge | Supplier genuinely lacks information about its suppliers | Allow "unknown" with a plan; support capability building |
| Questionnaire fatigue | Repeated, redundant questionnaires lead to copy-paste answers | Reuse shared profiles; crosswalk standards; shorter risk-based forms |
| Intentional misstatement | Deliberate concealment of non-compliance | Verification, consequences clause, whistleblower channels, analytics |
| Weak accountability | Form completed by junior staff without authority | Signatory with authority; internal sign-off requirement |
| Gaming of scores | Answers tuned to reach a threshold | Knockout questions, evidence checks, unannounced sampling |

Red flags include perfect scores with no evidence, answers inconsistent with public information, copy-pasted text across suppliers, refusal to disclose sub-suppliers, repeated late submissions, and unexplained changes between assessment cycles.

### Lifecycle of a Self-Assessment Program

1. **Define objectives and scope:** Decide which risks and regulations the program addresses and which tiers and segments it covers.
2. **Select or design the instrument:** Prefer recognized industry standards where available; add buyer-specific modules only when necessary.
3. **Prepare data and communication:** Clean the vendor master, resolve identities, and brief suppliers on purpose, effort, and consequences.
4. **Issue and collect:** Deploy through a portal with reminders, support channels, and deadlines.
5. **Validate:** Apply automated checks, analytics, and evidence review.
6. **Score and segment:** Calculate raw, adjusted, and residual scores; apply knockout rules.
7. **Verify selectively:** Audit or test a risk-based sample.
8. **Remediate:** Agree corrective action plans, track closure, and escalate non-performance.
9. **Update the map:** Add newly declared nodes and edges, and trigger requests to the next tier.
10. **Re-assess and improve:** Refresh on schedule and on trigger events; review question quality and credibility factors.

#### Corrective Action Planning

A corrective action plan (CAP) should contain the finding, root cause, correction, preventive action, owner, due date, evidence of closure, and verification method. Escalation steps typically progress from reminders and support, to formal notices, to restrictions on new business, to termination for repeated or severe non-compliance. Capacity-building support is often more effective than penalties for small suppliers with limited resources.

### Regulatory and Standards Context

Self-assessments and declarations operate within a changing legal landscape. The following frameworks commonly shape requirements. Dates and scope are accurate as of the sources consulted and should be reconfirmed.

| Framework | Relevance to Self-Assessment and Declaration | Status Note |
| --- | --- | --- |
| EU Corporate Sustainability Due Diligence Directive (CSDDD) | Requires risk-based due diligence across value chains for in-scope companies; information requests to business partners are a common tool | See details below |
| EU Deforestation Regulation (EUDR) | Operators submit due diligence statements supported by origin and geolocation data from suppliers | See details below |
| EU Conflict Minerals Regulation (2017/821) | Union importers of tin, tantalum, tungsten, and gold perform supply-chain due diligence | Confirm current thresholds and guidance |
| US Dodd-Frank Section 1502 | Public companies disclose conflict mineral use and due diligence, driving smelter-level reporting templates | Confirm current SEC practice |
| US Uyghur Forced Labor Prevention Act | Rebuttable presumption on goods with links to the Xinjiang region; importers need traceable documentation | Self-declaration alone is generally insufficient evidence [Inference] |
| German Supply Chain Due Diligence Act (LkSG) | Risk analysis and supplier engagement obligations for in-scope companies | [Unverified: confirm current scope and any reform] |
| EU Forced Labour Regulation | Product ban linked to forced labor evidence | [Unverified: confirm application date] |
| US defense contractor cybersecurity requirements | Self-assessment scores submitted for NIST SP 800-171 and phased certification programs | [Unverified: confirm current phase-in and which assessments may be self-conducted] |

**EU CSDDD:** The EU published the Omnibus I amending Directive (EU) 2026/470 on 26 February 2026. It came into force on 18 March 2026 and was designed to narrow the CSDDD's scope while limiting the burden passed down to SMEs and smaller business partners in value chains. Companies in scope have to comply by 26 July 2029, a single date replacing the original staggered phases. The Member State transposition deadline is 26 July 2028. The reduced scope covers EU companies and groups with more than 5,000 employees and net turnover above EUR 1.5 billion. Because questionnaires remain a common due-diligence input, programs should design requests that are proportionate for smaller suppliers. [What You Need to Know +4](https://conventuslaw.com/report/eu-sustainability-reporting-revamp-key-updates-to-the-csrd-and-the-cs3d-from-the-omnibus-i-directive/)

**EUDR:** The Commission's May 2026 simplification package confirmed the 30 December 2026 application date for large and medium-sized companies, with micro and small operators outside the timber sector following on 30 June 2027. Under the revised approach, only the first operators placing products on the market file due-diligence statements, and small operators receive a one-time simplified declaration. Suppliers upstream still provide origin and geolocation data that supports these statements, so declaration templates for relevant commodities need plot-level or batch-level fields. [hlc](https://hlc.com/en/publications/eu-deforestation-regulation-commission-publishes-simplification-package-ahead-of-december-2026)[fibre2fashion](https://www.fibre2fashion.com/news/sustainability-news/eu-leaders-agree-to-delay-simplify-deforestation-free-rules-306948-newsdetails.htm)

General guidance from international due-diligence frameworks, such as the OECD guidance for responsible business conduct, treats questionnaires as one input rather than as proof of conformity. Many regulators expect the buying company to apply risk-based verification and follow-up [Inference: expectations differ by jurisdiction and sector].

### Privacy, Confidentiality, and Competition Considerations

- **Personal data:** Signatory names, worker-related data, and grievance details may fall under data-protection law; collect only what is required and define retention periods.
- **Confidentiality:** Sub-supplier identities are often commercially sensitive. Use confidentiality terms and clear data-use limits, and restrict access by role.
- **Shared platforms:** Where multiple competitors use a common platform, governance should prevent exchange of competitively sensitive information such as prices or volumes. Consult legal counsel on competition-law exposure.
- **Data sovereignty:** Hosting location and cross-border transfer rules can affect platform choice.
- **Auditability:** Keep immutable logs of who submitted, reviewed, and changed each response and when.

### Metrics

| Metric | Definition | Purpose |
| --- | --- | --- |
| Response rate | Responses received divided by requests issued | Reach and engagement |
| Completion rate | Fully completed responses divided by responses received | Form quality and supplier capability |
| Time to respond | Days from request to submission | Process efficiency |
| First-pass acceptance | Responses accepted without rework divided by responses reviewed | Question clarity and supplier understanding |
| Evidence attachment rate | Evidence-required answers with valid evidence divided by evidence-required answers | Assurance depth |
| Verification discrepancy rate | Verified declarations with material discrepancy divided by declarations verified | Reliability of self-reported data |
| Coverage by tier ($V_k$) | Declared and mapped nodes divided by estimated nodes at tier $k$ | Multitier visibility |
| Spend or risk coverage | Share of spend or risk exposure covered by valid declarations | Prioritization effectiveness |
| Corrective action closure rate | CAPs closed on time divided by CAPs due | Remediation effectiveness |
| Declaration freshness | Share of declarations within validity period | Data currency |
| Reuse rate | Responses satisfied by a shared or previous profile divided by total responses | Fatigue reduction |

### Common Failure Modes

- **One-size-fits-all questionnaires:** The same long form sent to every supplier overwhelms low-risk suppliers and yields low-quality answers.
- **Treating scores as truth:** Decisions based on unverified scores lead to false assurance.
- **No sub-tier data model:** Answers are stored as documents, not as nodes and edges, so the supply chain map does not improve.
- **Ignoring versioning:** Template changes make scores from different years incomparable.
- **No follow-up:** Findings without corrective action plans damage credibility with suppliers and auditors.
- **Poor identity resolution:** Duplicate or mismatched entities fragment the graph and inflate or hide risk.
- **Language and context gaps:** Questions designed for one region misfire in another.
- **Punitive-only posture:** Suppliers that fear loss of business conceal problems rather than disclose them.
- **Stale declarations:** Validity periods lapse without refresh or trigger-based updates.
- **Fatigue from duplication:** Multiple customers send overlapping forms, and quality declines.

### Implementation Checklist

1. Define the risk universe and regulatory obligations the program must support.
2. Build or clean the vendor master and assign stable entity identifiers.
3. Segment suppliers by inherent risk and criticality; set request depth per segment.
4. Choose recognized questionnaires and templates; add only necessary custom modules.
5. Define scoring rules, critical questions, evidence requirements, and credibility factors.
6. Draft declaration templates with scope, signatory, validity, change-notification, and flow-down clauses.
7. Embed requirements in contracts, including flow-down and consequences for false statements.
8. Configure the portal, data model, versioning, and audit trails.
9. Pilot with a small supplier group in multiple languages and refine the questions.
10. Launch with supplier communication, support channels, and deadlines.
11. Run automated validation, analytics, and risk-based sampling for verification.
12. Convert declared sub-suppliers into nodes and edges, and issue next-tier requests according to risk.
13. Track metrics, close corrective actions, and recalibrate credibility factors using verification results.
14. Review regulatory changes at a defined cadence and update templates.

**Key Points**

- Supplier self-assessments and declarations are the primary scalable data source for Tier 2 and deeper visibility, but they provide low-assurance data by default.
- An assurance ladder (self-declared, evidenced, second-party verified, third-party certified) lets programs match verification effort to risk.
- A good declaration binds a legal entity to a defined scope, statement, basis, signatory, validity period, and flow-down obligation.
- Scoring should combine weighted answers, evidence-based credibility factors, inherent risk, and critical-question knockouts to produce residual risk.
- Node counts grow geometrically with tier depth, and chain completeness decays multiplicatively, so risk-based prioritization and direct engagement of high-risk nodes are required.
- Validation layers (automated, analytic, external corroboration, evidence review, verification) and statistically informed sampling turn self-reports into usable data.
- Data models should store declarations as versioned, structured records linked to resolved legal entities, sites, items, and evidence so the supply chain map updates continuously.
- Regulation such as the EU CSDDD and EUDR is evolving; programs need proportionate requests and periodic review of scope and dates.
- Collaboration, shared profiles, supplier support, and constructive remediation improve data quality more than penalties alone.

**Related Topics**

- Supplier Onboarding and Master Data Management
- Sub-Tier Supplier Discovery and Entity Resolution
- Supply Chain Mapping Methods and Graph Data Models
- Supplier Audits and Third-Party Assurance Programs
- Responsible Minerals Due Diligence and Smelter Reporting
- Material Compliance and Product Composition Data
- Traceability, Chain of Custody, and Digital Product Passports
- Supply Chain Risk Scoring and Continuous Monitoring
- Contractual Flow-Down Clauses and Supplier Codes of Conduct
- Collaborative Supplier Platforms and Shared Assessment Reuse
- Supplier Capability Building and Corrective Action Management