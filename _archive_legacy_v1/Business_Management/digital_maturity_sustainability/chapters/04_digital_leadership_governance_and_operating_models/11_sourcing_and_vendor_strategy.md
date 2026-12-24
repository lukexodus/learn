## Sourcing and Vendor Strategy


### Overview

**Sourcing strategy** is the set of decisions about which digital capabilities an organization builds and runs itself, which it buys, and which it obtains through partners, and how those decisions are executed and governed over time. **Vendor strategy** is the portfolio-level counterpart. It covers which suppliers the organization works with, how deeply, under what commercial and risk terms, and how the relationships are managed through the full lifecycle, from selection to exit.

Digital sourcing differs from traditional IT outsourcing in several ways:

- Consumption-based cloud, SaaS, and AI services replace long fixed-term contracts and asset ownership.
- Vendors are embedded in delivery and in the organization's data flows, and often in its products.
- Supplier concentration (a few hyperscalers, model providers, or platforms) creates systemic dependency.
- Regulation increasingly treats third-party ICT risk as the customer's responsibility, whatever the contract says.
- Supplier environmental and social performance is part of the organization's own sustainability reporting.

**Why it matters for digital maturity and sustainability**

| Dimension | Contribution of a deliberate sourcing and vendor strategy |
| --- | --- |
| Digital maturity | Directs scarce internal talent to differentiating capabilities and buys commodity capabilities, so delivery capacity is used where it adds most value |
| Financial sustainability | Controls total cost of ownership, avoids duplicate and orphaned contracts, and aligns commercial models with real usage |
| Resilience and risk | Manages concentration, lock-in, and fourth-party dependencies, with tested exit plans |
| Environmental sustainability | Selects and manages suppliers on emissions, energy efficiency, and hardware lifecycle, which feed Scope 3 reporting |
| Organizational sustainability | Preserves in-house knowledge of critical systems and avoids hollowing out capability through over-outsourcing |
| Governance | Gives clear decision rights, risk tiering, and evidence for audit and regulators |

### Core Concepts and Vocabulary

| Term | Meaning |
| --- | --- |
| **Insourcing** | Delivering a capability with internal staff and assets |
| **Outsourcing** | Contracting an external provider to perform a function or service |
| **Co-sourcing** | Shared delivery between internal teams and a provider, with joint accountability |
| **Multisourcing** | Using several providers for different towers or services, coordinated by the customer or an integrator |
| **Offshoring / nearshoring / onshoring** | Delivery from a distant country, a nearby country or time zone, or the same country |
| **Staff augmentation** | Contractors working under the customer's direction and management |
| **Managed service** | Provider takes responsibility for operating a service against defined service levels |
| **SaaS / PaaS / IaaS** | Software, platform, and infrastructure delivered as cloud services |
| **Build-Operate-Transfer (BOT)** | Provider builds and runs a capability, then transfers it to the customer |
| **SIAM** | Service Integration and Management: a model for coordinating multiple service providers |
| **TCO** | Total cost of ownership across the whole lifecycle, including acquisition, integration, run, risk, and exit |
| **Vendor lock-in** | Cost, effort, or risk that makes switching suppliers impractical |
| **Concentration risk** | Excessive dependency on one supplier, or on suppliers sharing a common dependency |
| **Fourth party** | A supplier's own critical subcontractor or dependency |
| **Exit plan** | Documented, tested approach for ending a supplier relationship or moving a service |
| **SLA / SLO / KPI** | Contractual service level, internal service level objective, and performance indicator |
| **Category management** | Managing spend by grouped categories (for example cloud, security, data) with category-specific strategies |
| **VMO** | Vendor Management Office: central function governing supplier relationships and performance |
| **Sovereignty** | Control over where data and operations reside and who may legally access them |

### Sourcing Models and Delivery Options

| Model | Description | Typical fit | Main risks |
| --- | --- | --- | --- |
| **In-house build and run** | Internal teams own the full lifecycle | Differentiating products, core data and AI capabilities | Capacity limits, hiring difficulty, key-person dependency |
| **Buy (packaged software or SaaS)** | Subscribe to or license a vendor product | Commodity and standardized processes (HR, finance, collaboration) | Fit gaps, lock-in, roadmap dependency, data location |
| **Platform and low-code ecosystem** | Build on a vendor platform | Business workflow and rapid application delivery | Platform lock-in, licensing growth, sprawl |
| **Build with partner (system integrator)** | Partner designs and implements, customer owns outcome | Large transformations, scarce skills | Knowledge walks away at project end, cost overruns |
| **Managed services** | Provider runs and improves a service | Infrastructure operations, service desk, security monitoring | Loss of capability, SLA gaming, hard to reverse |
| **Staff augmentation** | Contractors fill team capacity | Peaks, specialist skills | Quality variance, knowledge leakage, control burden |
| **Co-sourcing / joint venture** | Shared teams and accountability | Capability building with a strategic partner | Governance complexity, unclear accountability |
| **BOT** | Provider builds, operates, then transfers | Establishing offshore or captive centers | Transfer terms, retention of transferred staff |
| **Open source with commercial support** | Community software plus vendor support | Platforms where control and portability matter | Skills requirement, support dependency, license compliance |
| **Ecosystem or marketplace** | Procure through a cloud or platform marketplace | Fast procurement of validated offerings | Governance bypass, committed-spend steering |

### Make, Buy, or Partner: Decision Framework

Sourcing choices work best when guided by the **strategic role of the capability**, not by cost alone.

| Question | If yes, leans toward | If no, leans toward |
| --- | --- | --- |
| Does the capability differentiate the organization in its market? | Build or co-develop and retain control | Buy or outsource |
| Is the capability mature and commoditized in the market? | Buy (SaaS or product) | Build or partner |
| Does it handle highly sensitive data or critical regulated processes? | Retain control, or buy with strong assurance and exit | Wider options |
| Is the required skill scarce and hard to hire or retain? | Partner or buy | Build |
| Is demand volatile or hard to forecast? | Consumption-based buy | Fixed-capacity build or commit |
| Can the interface to the provider be clearly specified and measured? | Outsource with SLAs | Keep closer to the organization |
| Is there a credible alternative supplier and a feasible exit? | Higher tolerance for dependency | Reduce dependency or negotiate stronger exit terms |

Two lenses are commonly combined:

- **Core versus context** (Geoffrey Moore): invest internal effort in "core" activities that create competitive advantage and source "context" activities that must be done well but do not differentiate.
- **Evolution mapping** (Wardley Mapping): components in the genesis and custom-built stages often need building or close partnership, while product and commodity components are generally better bought. A component's position evolves over time, so sourcing decisions need periodic review.

```mermaid
flowchart TD
    A["Capability needed"] --> B{"Differentiating for the business?"}
    B -->|"Yes"| C{"Skills and capacity available internally?"}
    C -->|"Yes"| D["Build and run in-house"]
    C -->|"No"| E["Co-develop with partner and plan capability transfer"]
    B -->|"No"| F{"Mature market offering exists?"}
    F -->|"Yes"| G{"Meets security, data and exit requirements?"}
    G -->|"Yes"| H["Buy: SaaS or product"]
    G -->|"No"| I["Negotiate controls, choose alternative, or retain control"]
    F -->|"No"| J{"Specification stable and measurable?"}
    J -->|"Yes"| K["Outsource with SLAs and outcome measures"]
    J -->|"No"| E
```

#### Total Cost of Ownership

A sourcing comparison should capture the whole lifecycle, not only the price on the proposal:

$$TCO = C_{acquire} + C_{implement} + C_{integrate} + C_{operate} + C_{support} + C_{govern} + C_{risk} + C_{exit}$$

Often-missed terms include internal governance effort $C_{govern}$ (vendor management, audits, security reviews), integration with surrounding systems, expected cost of supplier-related incidents $C_{risk}$, and exit or migration cost $C_{exit}$. For multi-year comparisons use net present value of costs:

$$PV_{cost} = \sum_{t=0}^{n} \frac{C_t}{(1+r)^t}$$

where $C_t$ is cost in year $t$ and $r$ is the discount rate.

**Example**

```python
r = 0.08  # illustrative discount rate

def pv_cost(initial, annual, years=5, rate=r):
    return initial + sum(annual / (1 + rate) ** t for t in range(1, years + 1))

build = pv_cost(1_200_000, 300_000)             # custom build + annual run
buy = pv_cost(250_000, 530_000)                 # SaaS: implementation + subscription + admin/integration
exit_cost_pv = 400_000 / (1 + r) ** 5           # migration cost at end of year 5

print(f"Build PV of 5-year cost:        {build:,.0f}")
print(f"Buy PV of 5-year cost:          {buy:,.0f}")
print(f"Difference (build minus buy):   {build - buy:,.0f}")
print(f"Buy PV including exit cost:     {buy + exit_cost_pv:,.0f}")
print(f"Difference incl. exit:          {build - (buy + exit_cost_pv):,.0f}")
```

**Output**



```
Build PV of 5-year cost:        2,397,813
Buy PV of 5-year cost:          2,366,136
Difference (build minus buy):   31,677
Buy PV including exit cost:     2,638,370
Difference incl. exit:          -240,557
```

**Interpretation**: the two options are nearly equal on headline cost, so the decision turns on other factors. Adding a plausible exit cost of $400,000 reverses the ranking. This shows why exit and switching costs, strategic fit, and risk need explicit treatment, and why all input values here are illustrative assumptions that should be stress-tested.

### Vendor Portfolio Strategy

#### Segmentation with the Kraljic Matrix

The **Kraljic matrix** segments categories by **profit impact** (spend, value, business criticality) and **supply risk** (complexity, scarcity, switching difficulty). Each quadrant calls for a different posture.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" width="760" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Kraljic Matrix for Technology Categories (svg_diagram)</title>
<rect width="760" height="500" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Kraljic Matrix for Technology Categories (svg_diagram)</text>
<rect x="110" y="50" width="300" height="180" fill="#d8ecff" stroke="#2a6fb0" />
<rect x="410" y="50" width="300" height="180" fill="#e6dcf7" stroke="#6a45a8" />
<rect x="110" y="230" width="300" height="180" fill="#eeeeee" stroke="#777777" />
<rect x="410" y="230" width="300" height="180" fill="#ffe3c2" stroke="#c9741a" />
<text x="260" y="78" text-anchor="middle" font-weight="bold" fill="#111111">Leverage</text>
<text x="260" y="100" text-anchor="middle" fill="#111111" font-size="12">Exploit competition and scale</text>
<text x="260" y="130" text-anchor="middle" fill="#111111" font-size="12">e.g. end-user hardware, telecom,</text>
<text x="260" y="148" text-anchor="middle" fill="#111111" font-size="12">staff augmentation, commodity IaaS</text>
<text x="560" y="78" text-anchor="middle" font-weight="bold" fill="#111111">Strategic</text>
<text x="560" y="100" text-anchor="middle" fill="#111111" font-size="12">Build partnerships, joint roadmaps</text>
<text x="560" y="130" text-anchor="middle" fill="#111111" font-size="12">e.g. core cloud platform, ERP,</text>
<text x="560" y="148" text-anchor="middle" fill="#111111" font-size="12">core data and AI platform provider</text>
<text x="260" y="258" text-anchor="middle" font-weight="bold" fill="#111111">Non-critical</text>
<text x="260" y="280" text-anchor="middle" fill="#111111" font-size="12">Simplify and automate buying</text>
<text x="260" y="310" text-anchor="middle" fill="#111111" font-size="12">e.g. standard SaaS utilities,</text>
<text x="260" y="328" text-anchor="middle" fill="#111111" font-size="12">licenses, low-risk subscriptions</text>
<text x="560" y="258" text-anchor="middle" font-weight="bold" fill="#111111">Bottleneck</text>
<text x="560" y="280" text-anchor="middle" fill="#111111" font-size="12">Secure supply, reduce dependency</text>
<text x="560" y="310" text-anchor="middle" fill="#111111" font-size="12">e.g. niche specialist software,</text>
<text x="560" y="328" text-anchor="middle" fill="#111111" font-size="12">legacy platform vendors, scarce skills</text>
<text x="410" y="440" text-anchor="middle" fill="#222222">Supply risk and switching difficulty (low to high)</text>
<text x="410" y="462" text-anchor="middle" fill="#444444" font-size="11">Example category placements are illustrative and differ by organization</text>
<text transform="translate(40,230) rotate(-90)" text-anchor="middle" fill="#222222">Profit impact and criticality (low to high)</text>
</svg>

| Quadrant | Posture | Typical actions |
| --- | --- | --- |
| **Leverage** | Exploit buying power | Competitive tendering, volume consolidation, standard terms, frequent re-bids |
| **Strategic** | Partner | Executive sponsorship, joint roadmaps, shared risk and reward, deeper integration, strong exit planning |
| **Bottleneck** | Secure and de-risk | Contingency stock or alternatives, escrow, extended support agreements, gradual substitution |
| **Non-critical** | Simplify | Catalog buying, automated procurement, spend consolidation, minimal governance |

#### Consolidation Versus Diversification

| Strategy | Benefits | Risks | Best suited for |
| --- | --- | --- | --- |
| **Single vendor / consolidated** | Volume discounts, simpler integration, one throat to choke, lower governance cost | Concentration, lock-in, weaker negotiating position over time | Commodity categories with low switching barriers, or when integration value is high |
| **Dual or multi-vendor** | Resilience, competitive tension, flexibility | Integration cost, skills spread, lost volume discounts | Critical services and regulated functions |
| **Best-of-breed** | Optimal capability in each domain | Integration and data consistency burden | Differentiating capability areas |
| **Suite / platform** | Native integration, simpler operations | Lock-in, uneven module quality | Standard enterprise processes |

Concentration across the portfolio can be tracked with a Herfindahl-Hirschman-style index over each vendor's share $s_i$ of spend in a category:

$$HHI = \sum_{i=1}^{n} s_i^2, \quad s_i \in [0,1]$$

An HHI near 1 indicates a single dominant vendor, while a lower value indicates a more distributed supply base. Spend concentration is only a proxy. Concentration of **critical functions**, and of shared underlying dependencies (for example several vendors on the same cloud region), matters more for resilience.

#### Relationship Types

| Relationship | Characteristics | Governance intensity |
| --- | --- | --- |
| **Transactional** | Price-driven, short term, interchangeable | Low |
| **Preferred** | Repeat supplier with agreed terms and service levels | Medium |
| **Strategic partner** | Joint planning, shared investment, long-term commitment | High, with executive involvement |
| **Ecosystem partner** | Part of a broader platform ecosystem (cloud, ERP, security) | Medium to high, with alliance management |

### Sourcing Lifecycle

```mermaid
flowchart LR
    A["1. Strategy and category plan"] --> B["2. Requirements and market sensing"]
    B --> C["3. Sourcing event: RFI, RFP, tender"]
    C --> D["4. Evaluation and due diligence"]
    D --> E["5. Negotiation and contracting"]
    E --> F["6. Transition and onboarding"]
    F --> G["7. Performance and relationship governance"]
    G --> H["8. Renewal, renegotiation or exit"]
    H -->|"Lessons learned"| A
```

| Stage | Key activities | Key outputs |
| --- | --- | --- |
| **1. Strategy and category plan** | Analyze spend, define category strategy, align with architecture and business roadmap | Category strategy, sourcing options |
| **2. Requirements and market sensing** | Define functional, non-functional, security, data, and sustainability requirements; scan market | Requirements, long list |
| **3. Sourcing event** | RFI for discovery, RFP or tender for selection, proof of concept where useful | Proposals, demonstrations |
| **4. Evaluation and due diligence** | Weighted scoring, security, financial, legal, privacy, and sustainability assessments, reference checks | Ranked shortlist, risk assessment |
| **5. Negotiation and contracting** | Commercial terms, service levels, liability, data, exit, change control | Signed contract, schedules |
| **6. Transition and onboarding** | Knowledge transfer, access setup, integration, parallel run, retained organization design | Operational service, onboarding checklist |
| **7. Performance and relationship governance** | SLA reporting, risk monitoring, reviews, continuous improvement | Scorecards, review minutes, improvement plans |
| **8. Renewal, renegotiation, or exit** | Market testing before renewal, value review, exit execution if needed | Renewal decision or completed exit |

### Vendor Evaluation and Selection

A **weighted scoring model** makes trade-offs explicit and auditable. Mandatory requirements act as pass/fail **gates** before scoring.

$$S_v = \sum_{k=1}^{m} w_k \cdot x_{v,k}, \quad \sum_{k=1}^{m} w_k = 1$$

where $w_k$ is the weight of criterion $k$ and $x_{v,k}$ is vendor $v$'s score on that criterion.

**Typical evaluation criteria** (weights are organization-specific):

| Criterion group | Examples |
| --- | --- |
| **Functional and technical fit** | Capability coverage, architecture compatibility, APIs, extensibility, performance |
| **Security and compliance** | Certifications and attestations (for example ISO/IEC 27001, SOC 2), pen-test evidence, data handling, regulatory alignment |
| **Commercial** | TCO, pricing transparency, flexibility to scale up and down, commitment structure |
| **Delivery and support** | Implementation track record, support model, service levels, references |
| **Financial and organizational stability** | Financial health, ownership, customer concentration, roadmap viability |
| **Sustainability and ethics** | Emissions disclosures, energy sourcing, hardware lifecycle, labor and human-rights practices |
| **Exit and portability** | Data export, open standards, contractual exit support |
| **Innovation and roadmap** | Product direction, investment, partner ecosystem |

**Example**

```python
weights = {"fit": 30, "security": 20, "tco": 20, "delivery": 15, "sustainability": 10, "exit": 5}  # sums to 100

vendors = {
    "Vendor A": {"fit": 4, "security": 5, "tco": 3, "delivery": 4, "sustainability": 3, "exit": 2},
    "Vendor B": {"fit": 5, "security": 3, "tco": 2, "delivery": 3, "sustainability": 4, "exit": 4},
    "Vendor C": {"fit": 3, "security": 4, "tco": 5, "delivery": 3, "sustainability": 2, "exit": 3},
}

MIN_SECURITY = 4  # illustrative gate for workloads with restricted data

rows = []
for name, s in vendors.items():
    total = sum(weights[k] * s[k] for k in weights) / 100
    gate = "PASS" if s["security"] >= MIN_SECURITY else "FAIL"
    rows.append((name, total, gate))

for name, total, gate in sorted(rows, key=lambda r: (r[2] != "PASS", -r[1])):
    print(f"{name:<10}{total:>6.2f}  security gate: {gate}")
```

**Output**



```
Vendor A    3.80  security gate: PASS
Vendor C    3.50  security gate: PASS
Vendor B    3.55  security gate: FAIL
```

**Interpretation**: Vendor B has the second-highest weighted score but fails the mandatory security gate, so it is excluded despite the strongest functional fit. Scores on a 1 to 5 scale, the weights, and the gate threshold are illustrative. Good practice is to fix weights before proposals are opened, use multiple independent evaluators, and run a sensitivity analysis to test whether the ranking holds when weights change.

**Selection practices**

- Separate **technical, commercial, and risk** evaluations to limit bias, then combine.
- Use **scripted demonstrations or proofs of concept** with the organization's own scenarios and data.
- Check **references** that resemble the organization in size, sector, and regulation.
- Document the **rationale** for the decision for audit and challenge.

### Contracting and Commercial Models

#### Commercial Models

| Model | Description | Advantages | Risks |
| --- | --- | --- | --- |
| **Fixed price** | Agreed price for defined scope | Budget certainty | Scope disputes, change-order churn, quality shortcuts |
| **Time and materials** | Payment for effort at rates | Flexibility | Cost uncertainty, weak incentive for efficiency |
| **Managed service fee** | Recurring fee for a service at service levels | Predictable run cost | Hard to reverse, baseline disputes |
| **Subscription (per seat)** | Fee per user per period | Simple, predictable | Shelfware if seats unused, price uplifts at renewal |
| **Consumption-based** | Pay for actual usage | Aligns cost with demand | Bill volatility, needs cost governance |
| **Committed-use** | Discounted rate for committed volume or spend | Lower unit price | Overcommitment, stranded spend |
| **Outcome-based / gainshare** | Fees tied to measured business results | Aligns incentives | Attribution disputes, baseline manipulation |
| **Risk-reward** | Fee adjusted by performance above or below targets | Shared accountability | Complexity, measurement burden |

#### Key Contract Provisions

| Area | Provisions to consider |
| --- | --- |
| **Scope and services** | Clear service descriptions, assumptions, dependencies, responsibility matrix |
| **Service levels** | SLAs with measurement method, reporting, service credits, and escalation; credits are rarely a full remedy for business impact |
| **Data** | Ownership, permitted use (including whether data may train models), location, residency, return and deletion, backup and recovery |
| **Security and privacy** | Control baselines, incident notification times, audit and assurance rights, subprocessor approval, data protection terms |
| **Intellectual property** | Ownership of customizations and deliverables, license scope, IP indemnity |
| **Liability and indemnity** | Caps, carve-outs for data breach or confidentiality, insurance requirements |
| **Change control** | Process for scope, price, and technology changes, price-increase limits at renewal |
| **Exit and transition** | Termination rights (including for convenience and regulatory reasons), exit assistance, transition period, data export in usable formats, escrow where relevant |
| **Resilience** | Business continuity and disaster recovery commitments, testing, subcontractor concentration disclosure |
| **Regulatory** | Audit and access rights for the customer and regulators, compliance with applicable regulation |
| **Sustainability** | Reporting of emissions and energy data, targets, supplier code of conduct, right to audit |
| **AI-specific** | Model and version change notice, training-data use limits, IP and copyright indemnities, transparency about model provenance, output-handling terms |
| **Commercial protections** | Benchmarking rights, most-favored-customer clauses, price caps, true-up rules for commitments |

Negotiating leverage is greatest **before signature** and at **renewal with a credible alternative**. Exit rights and data-portability terms are far easier to obtain at the start than during a dispute.

### Third-Party and Vendor Risk Management

#### Risk Categories

| Category | Examples |
| --- | --- |
| **Information security** | Breaches at the vendor, weak access controls, insecure development |
| **Operational and resilience** | Outages, capacity limits, poor recovery capability |
| **Concentration and systemic** | Overreliance on one provider or on a common underlying platform |
| **Fourth-party** | Critical subcontractors and open-source components inside the vendor's service |
| **Financial and viability** | Vendor insolvency, acquisition, product discontinuation |
| **Compliance and legal** | Regulatory breaches, cross-border data transfer, sanctions |
| **Geopolitical and sovereignty** | Foreign legal access to data, export controls, supply disruption |
| **Strategic and lock-in** | Roadmap divergence, inability to exit economically |
| **Reputational and ethical** | Labor practices, environmental violations, association with controversial actors |
| **Software supply chain** | Vulnerable or malicious dependencies, lack of software bill of materials |

#### Tiering and Proportionate Due Diligence

Risk tiering decides how deeply to assess and monitor each vendor. An illustrative scoring approach:

$$\text{Inherent risk} = Criticality \times DataSensitivity \times Substitutability^{-1}$$

Here each factor is rated on a small ordinal scale, and low substitutability (hard to replace) raises risk. Control strength then adjusts the assessment:

$$\text{Residual risk} = \text{Inherent risk} \times (1 - E_c), \quad E_c \in [0,1)$$

where $E_c$ is assessed control effectiveness. These formulas are illustrative conventions, not a standard, and should be aligned with the organization's enterprise risk methodology.

| Tier | Typical profile | Due diligence | Monitoring |
| --- | --- | --- | --- |
| **Tier 1: Critical** | Supports critical or regulated functions, or processes highly sensitive data | Full security, resilience, financial, legal, privacy, and sustainability assessment; on-site or evidence-based audit; exit plan tested | Continuous monitoring, quarterly executive reviews |
| **Tier 2: Important** | Significant but substitutable service | Standard questionnaire and attestation review, targeted deep dives | Semiannual review, event-triggered checks |
| **Tier 3: Standard** | Limited data and impact | Lightweight self-assessment, certification check | Annual or at renewal |
| **Tier 4: Low** | Minimal data or business impact | Automated checks, standard terms | Event-driven |

#### Regulatory and Standards Landscape

Requirements vary by sector and jurisdiction, and they change, so confirm current text with legal and compliance teams.

| Instrument | Relevance to sourcing |
| --- | --- |
| **EU Digital Operational Resilience Act (DORA)** | Applies to many EU financial entities from January 2025. Requires an ICT third-party risk strategy, a register of information on contractual arrangements, mandatory contract provisions, concentration risk assessment, and exit strategies for critical services |
| **EBA Guidelines on outsourcing arrangements** | Governance, risk assessment, documentation, and exit requirements for outsourcing in EU financial institutions |
| **EU Data Act (cloud switching provisions)** | Introduces rights and obligations to ease switching between data processing services. [Unverified] The application date and the phase-out schedule for switching charges should be confirmed in the current text |
| **NIS2 Directive** | Supply chain security obligations for entities in scope within the EU |
| **GDPR and similar privacy laws** | Controller and processor responsibilities, international data transfer rules |
| **NIST SP 800-161** | Cyber supply chain risk management practices |
| **ISO/IEC 27036** | Information security in supplier relationships |
| **ISO 37500** | Guidance on outsourcing lifecycle |
| **ISO 44001** | Collaborative business relationship management |
| **ISO 20400** | Sustainable procurement guidance |
| **SOC 2 and ISO/IEC 27001 attestations** | Common evidence for vendor security assessments, scope and period must be checked |

### Lock-in, Portability, and Exit Strategy

**Lock-in sources** include proprietary APIs and data formats, deep integration, specialized skills, contractual terms (long commitments, termination penalties), data gravity (cost and time to move large datasets), and ecosystem bundling.

Switching cost can be approximated as:

$$C_{switch} = C_{migrate} + C_{dual\text{-}run} + C_{retrain} + C_{contract} + C_{disruption}$$

Lock-in is not inherently wrong. Deep integration with a platform can deliver value, so the aim is to take on dependency **deliberately**, with its cost understood and mitigations in place.

| Mitigation lever | Description |
| --- | --- |
| **Open standards and portable formats** | Prefer standard APIs, containers, open data formats |
| **Abstraction layers** | Isolate vendor-specific features behind internal interfaces or gateways, accepting some loss of native feature use |
| **Data portability** | Regular exports in usable formats, tested restoration elsewhere |
| **Multi-cloud or multi-vendor for critical workloads** | Selective, not blanket, as it increases complexity and cost |
| **Contractual protections** | Exit assistance, transition periods, price caps, escrow |
| **Retained knowledge** | Keep architects and product owners in-house who understand the service well enough to switch |
| **Commitment management** | Stagger contract terms, avoid single large commitments covering all spend |

**Exit planning**

| Exit type | Trigger | Planning needs |
| --- | --- | --- |
| **Stressed exit** | Vendor failure, severe breach, sanction, sudden regulatory change | Rapid alternative, data recovery, emergency contractual rights |
| **Non-stressed exit** | Strategic change, renewal decision, better alternative | Planned migration, parallel run, knowledge transfer |
| **Partial exit** | Moving some workloads or modules | Interoperability, data segmentation |

An exit plan should name the alternative provider or in-house option, define data and service transition steps, estimate time and cost, identify dependencies (including fourth parties), and be **tested** at a level proportionate to criticality.

### Cloud, SaaS, and AI Sourcing

#### Cloud and SaaS

| Topic | Considerations |
| --- | --- |
| **Provider strategy** | Single provider, primary plus secondary, or multi-cloud by workload. Choose on risk, skills, and portability needs, not by default ideology |
| **Shared responsibility** | Clear division of security and operational duties between provider and customer; the customer retains accountability for its data and compliance |
| **Commitments** | Committed-spend agreements trade discount for flexibility; layer commitments and monitor utilization |
| **Marketplace procurement** | Can speed buying and draw down commitments, but requires governance to avoid bypassing review |
| **SaaS portfolio** | Rationalize overlapping tools, link to identity, track licenses and renewals centrally |
| **Sovereignty** | Assess data residency, operator control, and foreign legal access, and consider sovereign or regional offerings where required |
| **Interoperability** | Evaluate integration cost and API stability, not only features |

#### AI and Model Provider Sourcing

| Topic | Considerations |
| --- | --- |
| **Build, fine-tune, or consume** | Use hosted foundation-model APIs, open-weight models run by the organization, or specialized vendors, based on data sensitivity, cost, performance, and control |
| **Data use terms** | Whether prompts and outputs are retained or used for training, with enterprise data-protection commitments |
| **Model change risk** | Version deprecation and behavior changes can break products. Seek notice periods and evaluate regression before upgrades |
| **Evaluation** | Independent testing for accuracy, bias, safety, and cost per task before and during contract |
| **Portability** | Use a gateway or abstraction layer, maintain evaluation suites that make model swapping feasible |
| **Compute dependency** | GPU capacity and pricing volatility, long-term capacity commitments |
| **Legal exposure** | IP and copyright indemnities, transparency obligations, applicable AI regulation (for example EU AI Act obligations for providers and deployers) and standards such as ISO/IEC 42001 |
| **Concentration** | Many AI products depend on the same few underlying models or clouds, which creates hidden fourth-party concentration |

Vendor offerings, pricing models, and regulations in AI are evolving quickly, so validate current terms and capabilities during each sourcing event.

### Governance and Operating Model

#### Roles

| Role | Responsibilities |
| --- | --- |
| **Executive sponsor (CIO, CTO, CDO, COO)** | Set sourcing strategy, resolve escalations, own strategic relationships |
| **Procurement / category managers** | Run sourcing events, negotiate, manage commercial lifecycle |
| **Vendor Management Office (VMO)** | Maintain vendor register, performance and risk governance, renewal calendar |
| **Business and service owners** | Accountable for outcomes and value from the vendor service |
| **Enterprise architecture** | Technology standards, integration patterns, portfolio fit |
| **Security, privacy, and risk** | Due diligence, control requirements, monitoring, incident handling |
| **Legal and compliance** | Contract terms, regulatory alignment, audit rights |
| **Finance and FinOps** | Budget, TCO, commitment and consumption management |
| **Sustainability lead** | Supplier ESG criteria, emissions data, reporting |
| **Retained organization** | Internal capability to direct, challenge, and, if needed, replace the provider |

A **RACI** example:

| Activity | Business owner | Procurement | Security | Legal | VMO | Architecture |
| --- | --- | --- | --- | --- | --- | --- |
| Define requirements | A | C | C | I | I | R |
| Run sourcing event | C | A/R | C | C | I | C |
| Risk tiering | C | C | A/R | C | R | C |
| Contract negotiation | C | R | C | A/R | I | I |
| Performance reviews | A | C | C | I | R | C |
| Exit plan | A | C | R | R | R | R |

(R = Responsible, A = Accountable, C = Consulted, I = Informed.)

#### Multi-Tier Relationship Governance

| Level | Forum | Cadence | Focus |
| --- | --- | --- | --- |
| **Strategic** | Executive steering committee | Semiannual or annual | Strategy alignment, major risks, commercial reset, innovation |
| **Tactical** | Service or contract review | Monthly or quarterly | Performance against SLAs, roadmap, risk, change requests, financials |
| **Operational** | Service delivery meetings | Weekly or daily | Incidents, requests, capacity, delivery coordination |

#### Retained Organization

Heavy outsourcing requires a strong **retained capability** that covers strategy and architecture, vendor and commercial management, security and risk oversight, and service integration. A commonly cited failure mode is cutting this function to save cost, which leaves the organization unable to evaluate or direct the provider. [Inference] The right size depends on the sourcing model and criticality, and there is no universal ratio.

#### Multi-Vendor Service Integration (SIAM)

When many suppliers contribute to one end-to-end service, the customer needs an integration function (internal or external) to manage cross-supplier processes, shared incident handling, data and tooling, and accountability boundaries. Common risks include blame between suppliers, gaps at the seams, and an integrator that favors its own affiliates.

### Performance Management

#### Scorecard Dimensions

| Dimension | Example measures |
| --- | --- |
| **Service quality** | Availability, incident response and resolution times, defect rates |
| **Delivery** | On-time delivery, milestone adherence, velocity or throughput |
| **Commercial** | Spend versus budget, invoice accuracy, utilization of commitments |
| **Risk and compliance** | Audit findings, security incidents, open remediation items |
| **Relationship and innovation** | Responsiveness, proactive improvement, joint initiatives |
| **Sustainability** | Reported emissions trend, energy sourcing, supplier code adherence |
| **Value** | Business outcome metrics linked to the service |

A composite performance score can be tracked over time:

$$P_v = \sum_{d} w_d \cdot m_{v,d}$$

where $m_{v,d}$ is the normalized measure for dimension $d$. Measure what the business cares about, not only what is easy to report. SLA compliance can look healthy while user experience is poor ("watermelon" reporting: green outside, red inside), so combine technical SLAs with outcome and satisfaction measures.

**Practices that support performance**

- Agree a **baseline** and measurement method at contract start.
- Use service credits as a signal but not as the main lever. Joint improvement plans work better for sustained quality.
- Share **forward demand forecasts** with strategic vendors so they can plan capacity.
- Run **market benchmarking** at intervals to test price and service competitiveness.
- Keep a **renewal calendar** with decision dates well ahead of notice periods and auto-renewal deadlines.

### Sustainability Dimension

Sourcing decisions shape environmental, social, and organizational sustainability, because a large share of an organization's digital footprint sits with suppliers.

| Level | How sourcing and vendor strategy contribute |
| --- | --- |
| **Environmental** | Select providers with transparent emissions data, efficient data centers, renewable energy procurement, and long hardware lifecycles. Use right-sized, consumption-based services to avoid idle capacity. Include emissions requirements in tenders and contracts |
| **Social and ethical** | Assess labor conditions, modern slavery and human-rights due diligence, health and safety, diversity, and accessibility in supplier selection. Maintain a supplier code of conduct |
| **Economic** | Support fair payment terms, local and small-business suppliers where appropriate, and long-term partnership that avoids wasteful switching |
| **Organizational** | Retain and build internal skills, document supplier-delivered knowledge, and avoid dependency that endangers continuity |
| **Governance** | Apply recognized guidance such as ISO 20400 for sustainable procurement and align with sustainability reporting regimes that cover value-chain emissions |

**Emissions estimation for purchased technology**

Supplier emissions fall mainly under Scope 3 (for example purchased goods and services, capital goods, upstream transportation, and use of sold products, depending on the business). A coarse **spend-based** estimate is:

$$E_{spend} = \sum_{i} S_i \times EF_i$$

where $S_i$ is spend in category $i$ and $EF_i$ is an emission factor per unit of currency. Spend-based factors are coarse and can mislead, so prefer **supplier-specific or activity-based data** (energy used, instance hours, device counts) when available. For software services, the Software Carbon Intensity specification offers a rate per functional unit:

$$SCI = \left( (E \times I) + M \right) \; \text{per} \; R$$

where $E$ is energy consumed, $I$ is carbon intensity of that energy, $M$ is embodied emissions of hardware, and $R$ is the functional unit.

**Sustainability practices in sourcing**

| Stage | Practice |
| --- | --- |
| **Requirements** | Set minimum sustainability criteria and reporting expectations |
| **Evaluation** | Assign a transparent weight to sustainability and score on evidence, not claims. Check for credible third-party verification, because self-declared targets can overstate progress |
| **Contracting** | Include emissions reporting, improvement commitments, and audit rights |
| **Governance** | Review supplier emissions and ESG performance in regular business reviews |
| **Lifecycle** | Plan hardware refresh, reuse, secure disposal, and take-back arrangements |
| **Consumption** | Track cost and carbon together, use autoscaling and scheduling in cloud contracts |

[Inference] Cost reduction and emissions reduction often move together because waste affects both, but they can diverge (for example a cheaper region with a more carbon-intensive grid), so decisions should consider both signals.

### Metrics and KPIs

| Category | Example metrics |
| --- | --- |
| **Spend visibility** | Share of technology spend under management, spend by category and vendor, contracts in central register |
| **Commercial performance** | Savings versus baseline (verified and reinvested), price variance at renewal, commitment utilization, benchmark position |
| **Portfolio health** | Vendor count by category, concentration index, share of critical services with tested exit plans |
| **Risk** | Tier 1 and Tier 2 vendors with current assessments, open high-risk findings, fourth-party visibility, incidents attributable to vendors |
| **Performance** | SLA attainment, outcome measures, user satisfaction, escalations |
| **Governance** | On-time renewal decisions, contracts with required clauses, audit findings related to third parties |
| **Value and innovation** | Business outcomes linked to vendor services, joint innovation delivered |
| **Sustainability** | Percentage of strategic suppliers reporting emissions, supplier emissions trend, share of contracts with sustainability terms |

Interpret metrics as signals for inquiry. "Savings" claims are only meaningful when verified against actual budget change, since negotiated price reductions can be offset by scope growth or consumption increases.

### Adoption Roadmap

| Phase | Activities | Outputs |
| --- | --- | --- |
| **1. Baseline** | Build a vendor and contract inventory, map spend by category, identify critical services and dependencies | Vendor register, spend baseline, criticality map |
| **2. Strategy** | Define sourcing principles (make, buy, partner), risk appetite, and category strategies | Sourcing strategy, Kraljic segmentation |
| **3. Risk and compliance foundation** | Establish tiering, due diligence standards, contract clause library, regulatory mapping | Third-party risk framework, standard contract schedules |
| **4. Governance** | Create VMO, define roles and forums, scorecards, renewal calendar | Operating model, RACI, governance calendar |
| **5. Optimize** | Consolidate where leverage exists, rebid, manage commitments, rationalize SaaS | Realized savings, simplified portfolio |
| **6. Resilience** | Develop and test exit plans for critical vendors, address concentration | Exit plans, test results, mitigation plans |
| **7. Sustainability and innovation** | Add ESG criteria, emissions data, innovation forums with strategic partners | Supplier ESG program, joint roadmaps |
| **8. Continuous improvement** | Review market and regulatory change, update strategy and playbooks | Adaptive sourcing strategy |

**Illustrative maturity ladder** (not an official standard):

| Level | Characteristics |
| --- | --- |
| **1. Ad hoc** | Decentralized buying, no central register, contracts managed by individual owners |
| **2. Transactional** | Procurement-led, price focus, basic contract repository, limited risk review |
| **3. Managed** | Category strategies, risk tiering, scorecards, VMO in place |
| **4. Strategic** | Portfolio steered by business and architecture strategy, strong partnerships, tested exit plans, integrated cost and risk view |
| **5. Adaptive** | Continuous market sensing, automated monitoring of vendor risk and spend, outcome-based commercial models, integrated sustainability and AI vendor governance |

### Common Anti-Patterns

| Anti-pattern | Description | Remedy |
| --- | --- | --- |
| **Cost-only sourcing** | Choosing the lowest price without lifecycle, risk, and quality considerations | Use TCO, weighted criteria, and gates |
| **Outsourcing the problem** | Handing over a poorly understood process in expectation of improvement | Fix or define the process first, and set measurable outcomes |
| **Hollowing out** | Cutting the retained organization and losing the ability to steer or replace the vendor | Maintain strategy, architecture, commercial, and risk capabilities |
| **Unplanned lock-in** | Deep proprietary dependency taken without understanding switching cost | Evaluate exit cost up front, apply portability levers selectively |
| **Paper exit plans** | Exit plans that exist but are never tested or are unrealistic | Test proportionate to criticality, update after major change |
| **One-time due diligence** | Assessment at onboarding with no ongoing monitoring | Continuous monitoring and event-triggered reassessment |
| **Shelfware and auto-renewal** | Unused licenses renewed because nobody tracked the notice date | Central renewal calendar, utilization review before each renewal |
| **Marketplace bypass** | Buying through marketplaces or cards, circumventing governance | Integrate marketplace buying with approval and register |
| **SLA-only management** | Reliance on technical SLAs, ignoring outcomes and relationships | Combine SLAs with business outcome and experience measures |
| **Adversarial relationships** | Treating strategic partners like transactional suppliers, or vice versa | Match relationship type to category and invest in joint planning for strategic partners |
| **Concentration blindness** | Counting vendors without seeing shared dependencies | Map fourth parties and common infrastructure |
| **Greenwashing acceptance** | Accepting unverified supplier sustainability claims | Require evidence, third-party verification, and reporting data |
| **Over-engineered portability** | Multi-cloud or abstraction everywhere, paying complexity for theoretical benefit | Apply portability where criticality and risk justify it |
| **AI vendor shortcut** | Adopting AI services outside normal sourcing and risk review | Extend sourcing, privacy, and security process to AI providers |

### Practical Checklist

- [ ] A sourcing strategy defines which capabilities are built, bought, and partnered, with rationale.
- [ ] A central vendor and contract register exists, with owners, renewal dates, and notice periods.
- [ ] Categories are segmented (for example with a Kraljic-style approach) and each has a strategy.
- [ ] Vendors are risk-tiered, and due diligence depth matches the tier.
- [ ] Evaluations use weighted criteria with mandatory gates, set before proposals are opened.
- [ ] Business cases use TCO including integration, governance, risk, and exit cost.
- [ ] Contracts include data, security, resilience, audit, change control, exit, and sustainability clauses as relevant.
- [ ] Critical services have documented and tested exit plans, and fourth-party dependencies are mapped.
- [ ] Concentration risk is measured at the level of critical functions as well as spend.
- [ ] Performance is governed through scorecards at strategic, tactical, and operational levels.
- [ ] A retained organization exists with enough capability to direct and challenge suppliers.
- [ ] Supplier emissions and ESG data are collected and reviewed, and verified where possible.
- [ ] AI and model providers are covered by the same sourcing, privacy, and security processes.
- [ ] Renewal decisions are made ahead of notice deadlines, with market testing for significant contracts.
- [ ] Regulatory obligations for third-party risk (for example DORA, NIS2, privacy law) are mapped and evidenced.

**Key Points**

- Sourcing decisions should follow the strategic role of the capability: build or co-develop what differentiates, buy what is commodity, and partner where skills or speed are scarce.
- Lifecycle TCO, including integration, governance, risk, and exit cost, can change the ranking between options that look equal on price.
- Portfolio segmentation (Kraljic matrix) and relationship types set how much governance and partnership each vendor warrants.
- Evaluation works best with pre-agreed weights, mandatory gates, independent evaluators, and sensitivity analysis.
- Contracts carry much of the risk management: data terms, resilience, audit rights, change control, and exit assistance are easiest to secure before signature.
- Third-party risk is proportionate and continuous: tier vendors, monitor over time, map fourth parties, and address concentration of critical functions.
- Lock-in should be accepted deliberately and mitigated selectively, with exit plans tested for critical services.
- Cloud, SaaS, and AI sourcing add consumption-based pricing, shared responsibility, model change risk, and hidden concentration.
- A retained organization and multi-tier governance keep the customer able to steer, measure, and replace suppliers.
- Supplier sustainability performance feeds the organization's own emissions and social footprint, so it belongs in selection, contracts, and review, backed by evidence instead of claims.

**Conclusion**

Sourcing and vendor strategy determines how an organization converts limited internal capacity and a vast supplier market into reliable, cost-effective, and responsible digital capability. Organizations that decide deliberately what to build, buy, and partner, evaluate suppliers on lifecycle value and risk, contract for resilience and portability, govern relationships through the full lifecycle, and include environmental and social criteria are better placed to adapt as technology and regulation change. Models, thresholds, weights, and legal requirements vary by organization, sector, and jurisdiction, so validate them with procurement, legal, risk, finance, and sustainability stakeholders.

**Related Topics**

- Category management and Kraljic portfolio analysis
- Third-party risk management and vendor due diligence
- Digital operational resilience regulation (DORA, NIS2) and exit planning
- Cloud strategy, multi-cloud, and cloud concentration risk
- FinOps, commitment management, and technology financial management
- Service integration and management (SIAM) and multisourcing governance
- Software supply chain security and software bills of materials
- AI vendor governance, ISO/IEC 42001, and the EU AI Act
- Sustainable procurement (ISO 20400) and Scope 3 emissions accounting
- Contract negotiation, SLAs, and outcome-based commercial models
- Data sovereignty, residency, and sovereign cloud options
- Retained organization design and digital leadership operating models