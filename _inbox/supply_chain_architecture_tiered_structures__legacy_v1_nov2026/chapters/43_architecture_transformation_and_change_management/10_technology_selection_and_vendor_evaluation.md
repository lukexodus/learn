## Technology Selection and Vendor Evaluation


### Overview and Scope

A **tiered supply chain structure** organizes a network around a *focal firm* (the OEM or brand owner). Upstream are **Tier 1 suppliers** (direct contractual suppliers), **Tier 2 suppliers** (suppliers to Tier 1), and **Tier 3+** (sub-suppliers down to raw materials). Downstream are distributors, retailers, and end customers. **Supply chain architecture** is the structural design of nodes, flows (material, information, financial), systems, data standards, and governance across those tiers.

An **architecture transformation** is a deliberate redesign of that structure. Examples include migrating from point-to-point EDI to API and event-driven integration, introducing a multi-tier visibility platform or control tower, consolidating ERP instances, and adopting a shared product-data standard.

**Technology selection** is the disciplined process of choosing platforms, products, and services that realize the target architecture. **Vendor evaluation** is the structured assessment of the commercial, technical, financial, security, and relational qualities of the organizations supplying those technologies. Together they determine what the architecture is built from, how much it costs over its life, and how hard it is to change later.

**Key Points**

- Selection should be driven by *capabilities and architecture principles*, not by product features or vendor marketing.
- In a multi-tier network, the technology must work for partners the focal firm does not control. Supplier-side adoption cost and usability are first-class evaluation criteria.
- A defensible decision combines gating (must-have) criteria, weighted scoring, total cost of ownership, risk assessment, and evidence from a proof of concept.
- Vendor capabilities, pricing, and regulations change frequently. Verify current claims and obligations at evaluation time, and expect outcomes to vary by industry, supplier mix, and region.

### Why Selection Differs in a Tiered Network

| Factor | Single-Enterprise Selection | Tiered-Network Selection |
| --- | --- | --- |
| Users | Employees under common policy | Employees plus suppliers, carriers, customers with varying maturity |
| Adoption lever | Internal mandate | Contract leverage (Tier 1), indirect flow-down (Tier 2+), incentives |
| Cost allocation | Mostly buyer-borne | Split across focal firm and partners; often asymmetric |
| Data sensitivity | Internal classification | Competitive sensitivity of sub-tier identities, capacities, and costs |
| Interoperability | Internal standards | Must interoperate with heterogeneous partner systems and external standards |
| Vendor leverage | Buyer is the customer | Platform may have its own network effects; vendor may already hold relationships with your suppliers |
| Exit complexity | Internal migration | Re-onboarding hundreds of partners onto a replacement |

Two consequences follow. First, **total network cost** (not just the focal firm's license cost) must be estimated. Second, **switching cost** is magnified because every partner integration is an asset that must be rebuilt if the platform is replaced.

### Selection Lifecycle

The process is a funnel. Each stage applies progressively more expensive evidence-gathering to progressively fewer candidates.

(svg_diagram) The following diagram shows the stage-gated selection funnel with illustrative candidate counts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="100%" role="img" aria-label="Stage-gated technology selection funnel from long list to preferred vendor">
<title>Technology Selection Funnel (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="17" font-weight="bold" fill="#111827">Technology Selection Funnel (svg_diagram)</text>
<rect x="70" y="50" width="760" height="56" rx="8" fill="#1e3a8a" />
<text x="450" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">1. Market Scan and Long List (about 15 to 25 candidates)</text>
<text x="450" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#dbeafe">Gate: capability fit, deployment model, regional presence</text>
<rect x="130" y="116" width="640" height="56" rx="8" fill="#1d4ed8" />
<text x="450" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">2. RFI and Must-Have Screening (about 8 to 12)</text>
<text x="450" y="160" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#dbeafe">Gate: pass/fail on security, standards, data residency, viability</text>
<rect x="190" y="182" width="520" height="56" rx="8" fill="#3b82f6" />
<text x="450" y="206" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">3. RFP and Scripted Demos (3 to 5)</text>
<text x="450" y="226" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#eff6ff">Gate: weighted technical score before price is opened</text>
<rect x="250" y="248" width="400" height="56" rx="8" fill="#93c5fd" />
<text x="450" y="272" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">4. Proof of Concept and References (2 to 3)</text>
<text x="450" y="292" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1e293b">Gate: measured success criteria, supplier feedback</text>
<rect x="310" y="314" width="280" height="56" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="450" y="338" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">5. Negotiation and Selection</text>
<text x="450" y="358" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1e293b">Preferred vendor plus fallback</text>

<text x="450" y="400" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#6b7280`">Counts are illustrative; actual funnel size depends on market maturity and program risk</text>

</svg>

**Stage activities**

| Stage | Key Activities | Typical Outputs |
| --- | --- | --- |
| Strategy and capability definition | Link the transformation vision to a capability map; set architecture principles and constraints | Capability model, principles, scope boundary |
| Requirements | Elicit functional, non-functional, tier-specific, and compliance requirements; prioritize | Requirements baseline (MoSCoW), quality attribute scenarios |
| Sourcing strategy | Decide build, buy, or partner; define evaluation governance | Sourcing decision record, evaluation plan |
| Market scan | Use analyst research, peer references, consortium recommendations, and vendor directories | Long list with rationale |
| RFI | Collect structured vendor information; screen on must-haves | Short list candidates |
| RFP and demos | Issue detailed requirements and scripted scenarios; score independently | Scored proposals |
| PoC and references | Test against real data and real suppliers; verify claims | Measured results, reference reports |
| Due diligence | Financial, security, legal, and operational checks | Risk register |
| Negotiation | Price, terms, SLAs, exit provisions, roadmap commitments | Contract package |
| Decision and handover | Record rationale; plan implementation and partner onboarding | Decision record, implementation plan |

### Technology Landscape and Capability Mapping

Start from capabilities, then map them to product categories. Categories overlap, and vendors often span several.

| Capability Domain | Typical Product Category | Key Selection Questions |
| --- | --- | --- |
| Transaction backbone | ERP | How are multi-entity and multi-region structures supported? What extension model is offered? |
| Planning and optimization | Advanced planning (APS), integrated business planning | Can planning consume upstream supplier signals? How are constraints modeled? |
| Execution | WMS, TMS, MES | How do interfaces expose events? Are carrier and 3PL connectors included? |
| Supplier collaboration | SRM, supplier portals, onboarding tools | Can low-maturity suppliers participate without integration projects? |
| Multi-tier visibility | Control towers, supply chain visibility, sub-tier mapping | How is sub-tier identity resolved? What confidentiality controls exist? |
| Integration | iPaaS, EDI/B2B gateways, API management, event streaming | Which protocols and message standards are supported? How is versioning handled? |
| Data foundation | MDM, data platform, canonical data model tooling | How is supplier and item master data governed? Lineage? |
| Risk and compliance | Supply risk monitoring, ESG and due-diligence tools | What are the data sources and update frequency? Is evidence auditable? |
| Traceability | Serialization and event repositories | Is the product aligned with traceability standards such as GS1 EPCIS? |
| Network design and simulation | Network optimization, digital twin | How is model data kept current? |

### Requirements Engineering

**Requirement classes**

- **Functional:** what the system must do (for example, ingest supplier inventory files, map Tier 2 relationships, generate disruption alerts).
- **Non-functional (quality attributes):** performance, availability, scalability, security, interoperability, usability, maintainability, auditability.
- **Tier-specific:** supplier onboarding effort, multi-language support, low-bandwidth operation, role-based visibility per tier, data-sharing agreement support.
- **Regulatory and compliance:** data residency, privacy, export controls, due-diligence reporting.
- **Transition:** migration tooling, parallel-run support, legacy interface coexistence.
- **Commercial and operational:** support hours, implementation partners, training, pricing model.

**Prioritization with MoSCoW:** *Must have* (gating), *Should have*, *Could have*, *Won't have (this time)*. Must-haves become pass/fail gates, and the remaining requirements feed weighted scoring.

**Example requirements**

| ID | Requirement | Class | Priority | Verification |
| --- | --- | --- | --- | --- |
| R-01 | Accept supplier data via file upload without requiring an API integration | Tier-specific | Must | Demo and PoC with low-maturity supplier |
| R-02 | Support role-based visibility so a Tier 1 supplier cannot see another supplier's data | Security | Must | Security review, PoC test cases |
| R-03 | Expose published REST APIs and event streams with versioned schemas | Interoperability | Must | Documentation review, sandbox test |
| R-04 | Support EDIFACT and X12 messages via a managed gateway | Interoperability | Should | Vendor demonstration, reference check |
| R-05 | Resolve supplier identities using multiple identifiers and flag duplicates | Data | Should | PoC with sample master data |
| R-06 | Provide audit logs for all data-sharing and access events | Compliance | Must | Documentation and test |
| R-07 | Provide data export in open formats on contract exit | Commercial | Must | Contract review |
| R-08 | Offer UI localization for the main supplier languages | Usability | Could | Demo |

**Quality attribute scenarios (ATAM-style)**

A quality attribute scenario makes a non-functional requirement testable by specifying stimulus, environment, response, and a measurable response.

| Attribute | Stimulus | Environment | Expected Response | Response Measure |
| --- | --- | --- | --- | --- |
| Scalability | 10x increase in suppliers and daily messages | Peak month-end load | Platform scales without redesign | Ingestion latency stays within agreed threshold (for example, 95th percentile under a defined limit) |
| Availability | Vendor region outage | Production | Failover to secondary region | Recovery time and recovery point objectives met |
| Interoperability | New supplier with a nonstandard file format | Onboarding | Mapping configured without vendor code change | Configuration effort in person-days |
| Security | Supplier user attempts to access another supplier's records | Production | Access denied and event logged | Zero cross-tenant disclosures in penetration test |
| Modifiability | New alert type required | Operations | Business team configures rule | Time to deploy without vendor professional services |

### Build, Buy, or Partner

| Option | Advantages | Disadvantages | Fits When |
| --- | --- | --- | --- |
| **Buy (packaged or SaaS)** | Faster time to value; vendor-maintained roadmap; shared cost | Less control; lock-in; product constraints | Capability is non-differentiating and market has mature offerings |
| **Build** | Full control; tailored fit; potential differentiation | Higher cost, time, and talent dependence; maintenance burden | Capability is strategically differentiating or no product fits |
| **Partner / join consortium platform** | Neutral standard for sub-tier firms; shared network effect | Governance dependence; slower evolution | Many buyers share the same suppliers and a sector standard exists |
| **Hybrid (buy core, build extensions)** | Balances speed and fit | Integration complexity; version coupling | Core is commodity, extensions are differentiating |

**Decision heuristic [Inference: a practitioner guideline, not a standardized rule]:** buy where the capability is a commodity, build where it creates differentiation, and prefer neutral or industry platforms where suppliers would otherwise face a different proprietary tool from every buyer.

### Architecture Fit Evaluation

Evaluate how a candidate fits the target architecture, not only what it does.

```mermaid
flowchart LR
    subgraph Partners["Network Partners"]
        T1A["Tier 1: ERP-native connector"]
        T1B["Tier 1: EDI via AS2"]
        T2["Tier 2: Portal or file upload"]
        LSP["3PL and carriers: API or events"]
    end
    subgraph Integration["Integration Layer"]
        GW["API Gateway"]
        B2B["B2B and EDI Gateway"]
        BUS["Event Streaming Backbone"]
        PORTAL["Supplier Portal"]
    end
    subgraph Core["Candidate Platforms"]
        CDM["Canonical Data Model and MDM"]
        VIS["Visibility and Control Tower"]
        PLAN["Planning and Optimization"]
        RISK["Risk Monitoring"]
    end
    subgraph Enterprise["Focal Firm Systems"]
        ERP["ERP"]
        EXEC["WMS and TMS"]
        BI["Analytics and Reporting"]
    end
    T1A --> GW
    T1B --> B2B
    T2 --> PORTAL
    LSP --> BUS
    GW --> CDM
    B2B --> CDM
    PORTAL --> CDM
    BUS --> CDM
    CDM --> VIS
    CDM --> PLAN
    CDM --> RISK
    VIS --> ERP
    PLAN --> ERP
    PLAN --> EXEC
    VIS --> BI
    RISK --> BI
```

**Integration architecture assessment**

- **API quality:** completeness, documentation, versioning policy, pagination, rate limits, idempotency, and error semantics. Prefer machine-readable specifications such as OpenAPI (request/response APIs) and AsyncAPI (event-driven APIs).
- **Event support:** webhooks, message brokers, or streaming interfaces, with a common envelope such as CloudEvents where applicable.
- **Standards alignment:** EDIFACT and X12 for EDI, AS2 for secure transport, GS1 identifiers and EPCIS for traceability, and OAuth 2.0, OpenID Connect, and SCIM for identity and provisioning.
- **Data model openness:** whether the vendor's schema is documented, extensible, and mappable to the focal firm's canonical model.
- **Deployment and tenancy:** SaaS multi-tenant, single-tenant, private cloud, or on-premises, with data residency options.
- **Observability:** logs, metrics, tracing, and message replay for diagnosing partner issues.

**Why an integration layer matters (interface count)**

With $n$ systems connected point-to-point, the number of potential interfaces is:

$$I_{p2p} = \frac{n(n-1)}{2}$$

With a hub or canonical layer, each system connects once:

$$I_{hub} = n$$

For $n = 10$, point-to-point yields $45$ interfaces versus $10$ for a hub. For $n = 30$, it yields $435$ versus $30$. Evaluate whether a candidate reduces or increases the interface burden.

**Standards and interoperability reference**

| Area | Common Standard or Pattern | What to Verify |
| --- | --- | --- |
| B2B messaging | EDIFACT, ANSI X12, AS2 | Supported message types, certification, managed service availability |
| APIs | REST with OpenAPI, GraphQL, gRPC | Spec availability, backward-compatibility policy |
| Events | Webhooks, message brokers, CloudEvents, AsyncAPI | Delivery guarantees, replay, ordering |
| Identity | SAML, OIDC, OAuth 2.0, SCIM | Supplier user federation and provisioning |
| Product and location identity | GS1 GTIN, GLN, SSCC | Native support for identifiers |
| Traceability events | GS1 EPCIS | Event capture and query support |
| Entity identity | LEI (ISO 17442), vendor-proprietary company identifiers | Mapping and de-duplication support |
| Sector data spaces | Industry initiatives (for example, automotive data-space efforts) | Whether the vendor participates and how connectors are certified |

Standards, versions, and regulatory profiles evolve, so verify current versions and vendor certification status during evaluation.

### Evaluation Criteria and Scoring Model

**Criteria hierarchy**

| Dimension | Example Sub-Criteria | Evidence Sources |
| --- | --- | --- |
| Functional fit | Multi-tier mapping, alerting, planning integration, workflow | Scripted demo, PoC, documentation |
| Architecture and integration fit | API quality, standards, extensibility, data model openness | Technical deep-dive, sandbox |
| Supplier onboarding experience | Time to onboard, low-tech track, language support, support model | PoC with real suppliers, reference suppliers |
| Security and compliance | Certifications, access control, encryption, audit logs, residency | Security questionnaire, audit reports, penetration test summaries |
| Vendor viability and roadmap | Financials, customer base, release cadence, product investment | Financial statements, analyst reports, references |
| Cost | TCO, pricing model, predictability | Priced proposals, TCO model |
| Implementation and support | Partner ecosystem, methodology, SLAs, hypercare | References, proposal |
| Strategic and ethical alignment | Sustainability commitments, data-use ethics, neutrality | Policies, contract terms |

**Scoring rubric (anchored scale)**

Anchors reduce subjectivity. Every criterion should have a written definition for each score level.

| Score | Meaning | Evidence Standard |
| --- | --- | --- |
| 5 | Fully meets and exceeds requirement | Demonstrated in PoC or verified with references |
| 4 | Fully meets requirement | Demonstrated in scripted demo or documented |
| 3 | Partially meets; workaround or configuration needed | Documented with minor gaps |
| 2 | Significant gap; custom development or roadmap dependent | Claimed only |
| 1 | Does not meet | No evidence or explicit gap |
| 0 | Not applicable or unanswered | Excluded or penalized per plan |

**Weighted sum model**

For vendor $v$, criterion $j$ with weight $w_j$ and score $s_{vj}$:

$$S_v = \sum_{j=1}^{m} w_j \, s_{vj}, \qquad \sum_{j=1}^{m} w_j = 1$$

**Normalizing heterogeneous criteria** (when criteria use different units): for benefit criteria (higher is better),

$$x'_{vj} = \frac{x_{vj} - x_{j}^{min}}{x_{j}^{max} - x_{j}^{min}}$$

and for cost criteria (lower is better),

$$x'_{vj} = \frac{x_{j}^{max} - x_{vj}}{x_{j}^{max} - x_{j}^{min}}$$

A simple alternative for cost scoring on a 1-to-5 scale uses the lowest-cost bid as a reference [Inference: a common procurement convention, not a universal standard]:

$$s_{v,cost} = 5 \cdot \frac{TCO_{min}}{TCO_v}$$

For example, if the lowest present-value TCO is $3.2M and vendor $v$ bids $4.0M, then $s_{v,cost} = 5 \times 3.2 / 4.0 = 4.0$.

**Deriving weights with the Analytic Hierarchy Process (AHP)**

AHP derives weights from pairwise comparisons on Saaty's 1-to-9 scale. Weights are the normalized principal eigenvector of the comparison matrix, and the consistency of the judgments is checked with:

$$CI = \frac{\lambda_{max} - n}{n - 1}, \qquad CR = \frac{CI}{RI}$$

A consistency ratio $CR < 0.10$ is conventionally considered acceptable. Saaty's random index $RI$ is approximately $0.58$ for $n=3$, $0.90$ for $n=4$, $1.12$ for $n=5$, and $1.24$ for $n=6$.

**Example (illustrative).** Compare three criteria (functional fit, integration fit, onboarding experience):

|  | Functional | Integration | Onboarding |
| --- | --- | --- | --- |
| Functional | 1 | 2 | 1/2 |
| Integration | 1/2 | 1 | 1/3 |
| Onboarding | 2 | 3 | 1 |

Using geometric means of the rows (1.000, 0.550, 1.817) normalized to sum to 1 gives approximate weights of 0.297, 0.163, and 0.540. The estimated $\lambda_{max} \approx 3.009$, so $CI \approx 0.005$ and $CR \approx 0.008$, which is well below the $0.10$ threshold. In this hypothetical judgment, supplier onboarding experience dominates because the network is dominated by low-maturity suppliers.

**Alternative methods.** TOPSIS (closeness to an ideal solution), outranking methods (ELECTRE, PROMETHEE), and best-worst method are used for multi-criteria decisions. A weighted sum with anchored rubrics is usually sufficient and the easiest to audit.

**Bias and quality controls**

- Score **independently** first, then hold calibration sessions to resolve spreads greater than one point.
- Evaluate **technical and commercial** envelopes separately, opening price only after technical scores are locked.
- Use **scripted scenarios** with identical data across vendors so demos are comparable.
- Record **evidence** with each score (demo timestamp, document reference, PoC result).
- Run **sensitivity analysis** on weights to test whether the ranking is stable.
- Declare and manage **conflicts of interest** on the evaluation panel.

**Example: weighted scoring with gating and sensitivity (Python)**

```python
WEIGHTS_BASE = {
    "functional": 0.25, "integration": 0.20, "onboarding": 0.20,
    "security": 0.10, "viability": 0.10, "cost": 0.15,
}
WEIGHTS_ONBOARDING_HEAVY = {
    "functional": 0.15, "integration": 0.20, "onboarding": 0.30,
    "security": 0.10, "viability": 0.10, "cost": 0.15,
}

SCORES = {
    "Vendor A": {"functional": 4, "integration": 3, "onboarding": 5,
                 "security": 4, "viability": 3, "cost": 3},
    "Vendor B": {"functional": 5, "integration": 4, "onboarding": 3,
                 "security": 5, "viability": 4, "cost": 2},
    "Vendor C": {"functional": 3, "integration": 5, "onboarding": 4,
                 "security": 3, "viability": 5, "cost": 4},
}
MUST_HAVES_PASSED = {"Vendor A": True, "Vendor B": True, "Vendor C": True}

def total(weights, scores):
    assert abs(sum(weights.values()) - 1.0) < 1e-9, "weights must sum to 1"
    return sum(weights[c] * scores[c] for c in weights)

def rank(weights):
    rows = [(v, total(weights, s)) for v, s in SCORES.items() if MUST_HAVES_PASSED[v]]
    return sorted(rows, key=lambda r: (-r[1], r[0]))

for label, w in [("Base weights", WEIGHTS_BASE),
                 ("Onboarding-heavy weights", WEIGHTS_ONBOARDING_HEAVY)]:
    print(label)
    for vendor, score in rank(w):
        print(f"  {vendor:<10} {score:.2f}")
```

**Output**



```
Base weights
  Vendor C   3.95
  Vendor B   3.85
  Vendor A   3.75
Onboarding-heavy weights
  Vendor C   4.05
  Vendor A   3.85
  Vendor B   3.65
```

Vendor C ranks first under both weightings, but Vendors A and B swap places when onboarding is weighted more heavily. Margins of about 0.10 on a 5-point scale are small [Inference: such differences are often within scoring noise], so PoC results and the risk review should act as tie-breakers.

### Total Cost of Ownership

TCO should capture every cost over the expected life, including costs borne by the network.

| Cost Category | Examples |
| --- | --- |
| Acquisition | Licenses or subscription, implementation services, hardware or cloud infrastructure |
| Integration | Interface development, middleware, canonical model mapping, testing |
| Data | Migration, cleansing, master data governance tooling |
| Change and training | Training, change champions, communications |
| Operations | Support, monitoring, upgrades, internal run team |
| Network enablement | Supplier onboarding support, co-funding, help desk, translation |
| Compliance | Audits, certifications, legal review |
| Exit | Data export, re-integration, parallel run, partner re-onboarding |
| Risk-adjusted | Expected cost of downtime, security incidents, vendor failure |

**Present value of cost** over a horizon of $T$ periods at discount rate $r$:

$$TCO_{PV} = \sum_{t=0}^{T} \frac{C_t}{(1+r)^t}$$

**Example (illustrative).** Implementation and integration cost of $1,200K at $t=0$ and recurring cost of $500K per year for 5 years, discounted at 8%. The annuity factor is:

$$\frac{1 - 1.08^{-5}}{0.08} \approx 3.9927$$

so recurring cost has a present value of $500 \times 3.9927 \approx 1{,}996$ (in $K), and:

$$TCO_{PV} \approx 1{,}200 + 1{,}996 = 3{,}196 \text{ (\$K)} \approx \$3.2\text{M}$$

**Network-wide cost.** Include partner-side effort that the focal firm bears directly (co-funding) or indirectly (supplier attrition, slower adoption):

$$TCO_{network} = TCO_{focal} + \sum_{i=1}^{N} c_i$$

where $c_i$ is the onboarding and operating cost for partner $i$.

**Example (illustrative onboarding effort by track).**

| Track | Suppliers | Per-Supplier Cost | Subtotal |
| --- | --- | --- | --- |
| Portal or file upload | 300 | $400 | $120,000 |
| API or events | 80 | $6,000 | $480,000 |
| ERP-native or managed connector | 20 | $25,000 | $500,000 |
| **Total** | **400** |  | **$1,100,000** |

A platform that forces most suppliers onto the API track would multiply this figure, even if its license price is lower.

**Pricing models to compare**

| Model | Typical Drivers | Watch For |
| --- | --- | --- |
| Per user | Named or concurrent users | Supplier users inflating cost |
| Per supplier or node | Number of connected partners | Cost penalizing network expansion |
| Per transaction or message | Volume | Unpredictable peaks |
| Platform tier or enterprise license | Modules and capacity | Overbuying, renewal uplifts |
| Supplier-pays | Fees charged to suppliers | Adoption resistance, fairness concerns |
| Hybrid | Combination | Complexity in forecasting |

### Supplier-Side Adoption Evaluation

Because partner adoption determines value, evaluate supplier-facing characteristics explicitly.

- **Network coverage:** how many of your Tier 1 and critical Tier 2 suppliers already use the platform or its network? Pre-existing coverage lowers onboarding cost, but verify the claim with named references.
- **Onboarding tracks:** support for portal, EDI, API, and ERP-connector paths so that low-maturity suppliers are not excluded.
- **Time and effort to onboard:** measured in the PoC, not accepted from vendor claims.
- **Supplier economics:** whether suppliers pay, whether a free tier exists, and whether a supplier serving many buyers can reuse one connection.
- **Neutrality and reuse:** whether the supplier's investment is portable across buyers (standards-based) or locked to one buyer's proprietary format.
- **Confidentiality design:** tiered visibility, aggregation, and confidentiality controls that make suppliers willing to disclose sub-tier relationships.
- **Support model:** language coverage, time-zone coverage, help desk, training content, and sandbox.
- **Supplier experience feedback:** structured survey of PoC suppliers on effort, clarity, and perceived value.

**Supplier onboarding experience score [Inference: example heuristic]**

$$S_{onb} = w_1 \cdot Q_{time} + w_2 \cdot Q_{effort} + w_3 \cdot Q_{sat} + w_4 \cdot Q_{support}$$

Each component is normalized to a 1-to-5 scale from PoC measurements: median onboarding time, person-days of supplier effort, supplier satisfaction, and support ticket resolution.

### Vendor Due Diligence and Risk

| Risk Area | Questions | Evidence |
| --- | --- | --- |
| Financial viability | Is the vendor profitable or well funded? What is customer concentration? | Financial statements, funding history, credit reports |
| Product and roadmap | Is the product strategic to the vendor? How often are releases shipped? | Roadmap sessions, release notes, reference customers |
| Operational resilience | What are uptime history, incident handling, and disaster recovery? | SLA history, status page records, DR test results |
| Security | How are access, encryption, vulnerability management, and sub-processors handled? | Audit reports, questionnaires, penetration test summaries |
| Compliance | Does it meet privacy, export, and sector obligations? | Certifications, legal review |
| Geopolitical and concentration | Where are data centers and support teams? Is there dependence on a single cloud region or provider? | Architecture documentation |
| Change of control | What happens if the vendor is acquired or discontinues the product? | Contract clauses, escrow options |
| Lock-in | How hard is it to leave? | Data export tests, API openness |
| Implementation capacity | Does the vendor or partner have staff and references at the needed scale? | References, partner assessments |
| Reputation and ethics | Litigation, sanctions, labor and sustainability practices | Public records, screening tools |

**Availability arithmetic.** Annual allowed downtime for availability $A$ is:

$$D = (1 - A) \times 8760 \text{ hours}$$

An availability of 99.5% allows about 43.8 hours, 99.9% allows about 8.76 hours, and 99.95% allows about 4.38 hours per year. For components in series, availability multiplies:

$$A_{system} = \prod_{i} A_i$$

Three serial components at 99.9% each yield $0.999^3 \approx 0.9970$, or about 26.3 hours of downtime per year. SLA percentages quoted by a vendor typically cover only the vendor's own service, so model the end-to-end dependency chain, including your integration layer and partners.

**Switching cost estimate**

$$S_{switch} = C_{migrate} + C_{reintegrate} + C_{retrain} + C_{parallel} + \sum_{i=1}^{N} c_{re\text{-}onboard,i}$$

Estimating $S_{switch}$ at selection time exposes lock-in risk and informs negotiation of exit terms.

### Security, Privacy, and Compliance Evaluation

| Domain | What to Evaluate | Typical Evidence (verify applicability and currency) |
| --- | --- | --- |
| Information security management | Controls, policies, independent audits | ISO/IEC 27001 certificate, SOC 2 Type II report |
| Cloud security | Cloud-specific controls, shared responsibility | ISO/IEC 27017 and 27018 attestations, CSA STAR |
| Sector assessments | Industry-specific requirements | Sector schemes such as TISAX in automotive |
| Identity and access | SSO, MFA, role-based and attribute-based access, tenant isolation | Architecture review, penetration test |
| Data protection | Encryption in transit and at rest, key management, retention, deletion | Documentation, test |
| Privacy | Roles (controller or processor), data processing agreements, cross-border transfer mechanisms | Legal review |
| Data residency | Region options, support access from other regions | Contract and architecture |
| Resilience | Backup, disaster recovery, business continuity | ISO 22301 alignment, DR test evidence |
| Supply chain security of the vendor | Software supply chain controls, sub-processor list, vulnerability disclosure | Questionnaire, SBOM where available |
| Auditability | Logs, evidence export, regulator access | Test |

Data-sharing among competing suppliers introduces antitrust and confidentiality considerations. Evaluate whether the platform supports data classification, clean-team patterns, and aggregation, and have legal counsel review them.

### Proof of Concept and Pilot Design

A PoC replaces claims with measurements. Keep it bounded, representative, and tied to pre-agreed success criteria.

**Design principles**

- Use **real or realistically masked data** and a **mix of suppliers** (high and low maturity, Tier 1 and a critical Tier 2 node).
- Run **identical scenarios** for every vendor.
- Fix the **time box and scope**, and agree who pays for PoC effort.
- Define **success criteria and thresholds** before starting.
- Include **negative tests**: bad data, duplicate suppliers, outage simulation, unauthorized access attempts.
- Capture **supplier and user feedback** and **support effort** in addition to technical results.

**Example: PoC plan (YAML)**

```yaml
poc:
  name: multi-tier-visibility-platform-poc
  duration_weeks: 8
  vendors: [vendor-a, vendor-b, vendor-c]
  participants:
    tier1_suppliers: 6          # mix of maturity levels
    tier2_critical_nodes: 2     # introduced via sponsoring Tier 1
    internal_users: 15
  scenarios:
    - id: S1
      name: ingest-supplier-inventory-via-file-upload
      success: "95 percent of required fields valid on first upload"
    - id: S2
      name: api-order-status-exchange
      success: "event latency within agreed 95th percentile threshold"
    - id: S3
      name: tier2-relationship-mapping-with-confidentiality-controls
      success: "no cross-supplier disclosure in access tests"
    - id: S4
      name: disruption-alert-to-planner-workflow
      success: "alert generated and routed within agreed time window"
    - id: S5
      name: negative-and-failure-tests
      success: "graceful handling of malformed files, duplicate entities, outage"
  measures:
    - supplier_onboarding_time_median_days
    - supplier_effort_person_days
    - supplier_satisfaction_score      # 1-5 pulse survey
    - data_quality_completeness_timeliness_accuracy
    - vendor_support_response_time
    - integration_effort_person_days
  exit_decision:
    must_pass: [S2, S3]
    scoring_feeds: weighted_model_v1
```

### Commercial and Contractual Terms

| Term | What to Secure | Rationale |
| --- | --- | --- |
| Service levels | Availability, support response and resolution targets, service credits | Operational protection |
| Data ownership | Customer owns all data; vendor use limited to service delivery | Protects data and prevents unwanted reuse |
| Data portability and exit | Export in open formats, assistance period, deletion certification | Reduces lock-in |
| Pricing protections | Caps on renewal uplift, volume tiers, transparent unit pricing | Cost predictability |
| Roadmap commitments | Contractual commitments for critical features where possible | Mitigates roadmap risk |
| Change of control and continuity | Notice, termination rights, escrow or continuity arrangements | Vendor-failure protection |
| Security and incident obligations | Breach notification timelines, audit rights, sub-processor approval | Compliance |
| Partner and supplier terms | Supplier-facing terms, fees, or free-tier commitments | Supports adoption |
| Liability and indemnity | Caps, carve-outs for data breach and IP infringement | Risk allocation |
| Subscription flexibility | Ramp schedules, right to reduce scope | Aligns spend with adoption |
| AI and data-use terms | Whether customer data may be used to train models, and how outputs are governed | Emerging risk area |

### Emerging Capabilities

Some current offerings include machine-learning and generative-AI features (demand sensing, risk prediction, natural-language assistants), distributed-ledger traceability, and data-space connectivity. When evaluating these:

- **Require demonstration on your data.** Claims about prediction accuracy or automation rates should be validated in the PoC rather than accepted from marketing material.
- **Check data-use terms.** Confirm how supplier and company data are used, whether they are used for model training, and where they are processed.
- **Assess explainability and human oversight** for decisions that trigger supplier actions.
- **Question necessity for distributed ledgers.** A shared database with access controls may meet the traceability need at lower complexity [Inference: depends on trust model and governance of the specific consortium].
- **Track regulatory data requirements** (for example, supply chain due-diligence and digital product passport initiatives). They are evolving, so verify current obligations, timelines, and data formats per jurisdiction.

### Governance and Decision Documentation

**Evaluation roles (RACI)** (R = Responsible, A = Accountable, C = Consulted, I = Informed)

| Activity | Sponsor | Selection Lead | Architecture Board | Business Owners | IT and Security | Procurement | Legal | Supplier Panel |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Define requirements and weights | C | A/R | R | R | C | C | C | C |
| Issue RFI and RFP | I | A | C | C | C | R | C | I |
| Score proposals | I | A | R | R | R | C | C | I |
| Run PoC | I | A | C | R | R | C | I | R |
| Security and risk assessment | I | C | C | I | A/R | C | R | I |
| Commercial negotiation | C | C | I | I | C | A/R | R | I |
| Final decision | A | R | R | C | C | C | C | I |

**Decision record template (ADR-style)**

```text
Title:           Selection of multi-tier visibility platform
Status:          Accepted
Context:         Transformation goals, constraints, requirements baseline
Options:         Vendor A, Vendor B, Vendor C, build, status quo
Decision:        Vendor C preferred, Vendor A fallback
Rationale:       Weighted score, sensitivity analysis, PoC results, risk review
Consequences:    Implementation plan, supplier onboarding approach,
                 known gaps, contract commitments
Review trigger:  Contract renewal, major roadmap change, vendor change of control
```

### Worked Example

**Scenario (hypothetical).** An automotive OEM must replace spreadsheet-based sub-tier tracking and point-to-point EDI with a multi-tier visibility platform. The network has about 400 in-scope Tier 1 suppliers (a few strategic ones cover most spend, the rest form a long tail) plus several critical Tier 2 nodes. Requirements R-01 to R-08 (listed above) were agreed, and R-01, R-02, R-03, R-06, and R-07 are must-haves.

1. **Long list and RFI.** Fifteen candidates are screened. Seven fail a must-have (for example, no file-based onboarding path or no data-export commitment), leaving eight. After analyst input and references, four are invited to the RFP, and three advance after technical scoring.
2. **Scored evaluation.** Vendors A, B, and C score as in the weighted model above, producing 3.75, 3.85, and 3.95 under the base weights. Sensitivity analysis shows that Vendor C leads under both weight sets, while A and B swap second place.
3. **PoC.** Six Tier 1 suppliers of mixed maturity and two critical Tier 2 nodes participate. Vendor C's low-maturity supplier onboarding is slower than its demo suggested, but its API and event interfaces integrate with minimal effort and its tenant isolation tests pass. Vendor A's portal is the easiest for suppliers but its API documentation is thin.
4. **Cost and risk.** TCO includes network enablement. Vendor A's per-node pricing penalizes the planned expansion of Tier 2 coverage. Vendor C's financial and roadmap indicators are strongest. Vendor B has the best functional depth but the highest cost and weakest supplier onboarding.
5. **Decision.** Vendor C is the preferred vendor, with a negotiated commitment to improve the low-maturity onboarding flow and a contractual data-export and exit clause. Vendor A is retained as a fallback for portal-centric onboarding if Vendor C's improvements are not delivered by an agreed date.
6. **Record.** The decision, rationale, weights, sensitivity results, and review triggers are logged.

**Conclusion of the example.** The decision rests on triangulated evidence (scores, PoC measurements, TCO, risk review) rather than on a single weighted number, and it preserves a credible fallback.

### Risks and Anti-patterns

| Risk or Anti-pattern | Early Indicator | Mitigation |
| --- | --- | --- |
| Feature-list selection with no architecture fit test | Strong demo but poor API and data model openness | Architecture deep-dive and sandbox test |
| Ignoring supplier-side cost | TCO shows only focal firm license | Estimate $TCO_{network}$ and test onboarding in PoC |
| Demo-driven decisions | Different scenarios shown to different evaluators | Scripted scenarios, independent scoring |
| Weight manipulation | Weights changed after scores are known | Lock weights before opening proposals |
| Price opened too early | Technical evaluators aware of pricing | Two-envelope process |
| Vendor lock-in | Proprietary formats, no export | Open-format export, exit clauses, switching cost estimate |
| Single-supplier dependency | One vendor holds core data and integrations | Abstraction layers, canonical model, fallback vendor |
| Overbuying | Licensing for unused modules | Ramped subscription, phased scope |
| PoC without success criteria | Subjective "looks good" outcome | Pre-agreed thresholds |
| Compliance as an afterthought | Security review after selection | Security gates at RFI stage |
| Unvalidated AI claims | Marketing-only accuracy figures | PoC on your data, data-use terms |
| Selection by hierarchy | Preferred vendor chosen before evaluation | Transparent governance and decision record |

### Practitioner Checklist

- [ ] Capability map and architecture principles defined
- [ ] Requirements prioritized with must-haves as gates
- [ ] Quality attribute scenarios written with measurable responses
- [ ] Build, buy, or partner decision recorded
- [ ] Evaluation panel, roles, and conflict-of-interest declarations set
- [ ] Weights and rubric locked before proposals are scored
- [ ] Technical and commercial evaluation separated
- [ ] TCO includes integration, change, exit, and network enablement costs
- [ ] Supplier onboarding tracks and supplier-side costs evaluated
- [ ] Security, privacy, and data residency reviewed
- [ ] Vendor financial, operational, and lock-in risks assessed
- [ ] PoC executed with real suppliers and predefined criteria
- [ ] Sensitivity analysis performed on weights
- [ ] Contract includes SLAs, data ownership, exit, and pricing protections
- [ ] Decision record and review triggers documented

**Conclusion**

Technology selection and vendor evaluation determine what a supply chain architecture is built from and how adaptable it remains. In a tiered network, the best technical product is not necessarily the best choice: the platform must be adoptable by partners with unequal capability, affordable across the whole network, interoperable with standards, and exit-ready. A rigorous process combines capability-driven requirements, must-have gating, anchored weighted scoring with sensitivity analysis, network-wide TCO, structured vendor due diligence, evidence from proofs of concept, and strong contractual protections. Vendor offerings, standards, and regulations change, so results should be verified at evaluation time and re-examined at contract renewal or major roadmap changes.

**Related Topics**

- Enterprise architecture governance and architecture decision records
- Build-versus-buy economics and sourcing strategy
- Supplier segmentation and the Kraljic matrix
- Canonical data models and master data governance
- EDI-to-API modernization and event-driven integration
- Multi-tier visibility and sub-tier mapping platforms
- Total cost of ownership and benefits realization modeling
- Vendor risk management and third-party risk frameworks
- Data-sharing agreements and competition-law considerations
- Cloud, multi-cloud, and data-residency strategy
- Proof-of-concept design and pilot governance
- Contract negotiation, SLAs, and exit planning