## Supplier Qualification and Selection


### Overview

**Supplier qualification** is the structured process of verifying that a prospective supplier can reliably meet a buyer's technical, quality, capacity, financial, compliance, and risk requirements. **Supplier selection** is the decision that follows: choosing which qualified suppliers receive business, in what share, and on what commercial terms. Qualification answers "*Can* this supplier perform?" Selection answers "*Which* qualified supplier(s) should we use, and how much should each receive?"

Together they determine the composition of the **supplier base**, the set of firms a buyer depends on. Decisions made here are hard to reverse. Tooling investments, validation cycles, contracts, and learning curves create switching costs that lock in the consequences of a weak qualification.

### Context: Tiered Supply Structures

A **tiered supply structure** organizes suppliers by their distance from the buying organization (the OEM or brand owner):

- **Tier-1** suppliers sell directly to the OEM (for example, a seat-assembly maker supplying a car manufacturer).
- **Tier-2** suppliers sell to Tier-1 suppliers (for example, a foam or fabric maker).
- **Tier-3 and below** supply raw materials, sub-components, and processing services further upstream.

Qualification effort concentrates on Tier-1 because that is where the contract exists. Most disruptions, quality escapes, and compliance violations originate in lower tiers, where the buyer has no direct contract or visibility. A mature qualification process therefore evaluates how a candidate manages its own sub-tier suppliers, in addition to the candidate itself. In some industries the OEM also *nominates* (directs) specific Tier-2 suppliers to its Tier-1s.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Pre-qualification | Low-cost screening against pass/fail criteria (legal status, sanctions, minimum capability) before investing in deeper evaluation |
| Qualification | Evidence-based verification of capability through questionnaires, audits, samples, and capability studies |
| Selection / award | The sourcing decision that allocates volume to one or more qualified suppliers |
| Approved Supplier List (ASL) / Approved Vendor List (AVL) | The controlled register of suppliers authorized to receive purchase orders for defined categories or parts |
| Conditional approval | Limited authorization (for example, a pilot or capped volume) pending closure of identified gaps |
| Knock-out (gate) criterion | A mandatory requirement where failure disqualifies a supplier regardless of other strengths |
| Requalification | Periodic or event-driven re-verification of an already approved supplier |
| Nominated / directed supplier | A supplier chosen by a higher-tier buyer and mandated for use by a lower-tier supplier |
| Single / dual / multi-sourcing | Allocating a part or category to one, two, or several suppliers |
| Total Cost of Ownership (TCO) | The full lifecycle cost of buying from a supplier, beyond unit price |

### Lifecycle Overview

The process is a funnel with successive gates. Each gate increases evaluation cost per supplier, so cheap, decisive filters come first.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 400" width="940" height="400" role="img">
<title>Supplier Qualification Funnel (svg_diagram)</title>
<rect x="0" y="0" width="940" height="400" rx="8" fill="#ffffff" stroke="#cbd5e1" />
<text x="470" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Supplier Qualification Funnel (svg_diagram)</text>
<rect x="30" y="60" width="600" height="50" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="330" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">Long list: ~100 candidates</text>
<rect x="90" y="118" width="480" height="50" fill="#93c5fd" stroke="#1e3a8a" />
<text x="330" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">Pre-qualified: ~40 suppliers</text>
<rect x="150" y="176" width="360" height="50" fill="#60a5fa" stroke="#1e3a8a" />
<text x="330" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#0f172a">Qualified: ~15 suppliers</text>
<rect x="210" y="234" width="240" height="50" fill="#3b82f6" stroke="#1e3a8a" />
<text x="330" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#ffffff">Shortlist: ~6 suppliers</text>
<rect x="260" y="292" width="140" height="50" fill="#1d4ed8" stroke="#1e3a8a" />
<text x="330" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#ffffff">Awarded: 2-3</text>
<line x1="30" y1="114" x2="640" y2="114" stroke="#475569" stroke-dasharray="4 3" />
<line x1="30" y1="172" x2="640" y2="172" stroke="#475569" stroke-dasharray="4 3" />
<line x1="30" y1="230" x2="640" y2="230" stroke="#475569" stroke-dasharray="4 3" />
<line x1="30" y1="288" x2="640" y2="288" stroke="#475569" stroke-dasharray="4 3" />
<text x="650" y="118" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Gate 1: Pre-qualification screen</text>
<text x="650" y="176" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Gate 2: Detailed qualification and audit</text>
<text x="650" y="234" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Gate 3: Commercial and technical scoring</text>
<text x="650" y="292" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Gate 4: Negotiation, contract, pilot</text>
<text x="470" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#334155">Counts are illustrative; actual attrition varies by category and risk tier.</text>
</svg>

```mermaid
flowchart TD
    A[Define requirements and category strategy] --> B[Identify candidate suppliers - RFI]
    B --> C{Gate 1: Pre-qualification screen}
    C -- Fail --> X[Reject and record reason]
    C -- Pass --> D[Detailed qualification: audits, samples, financials]
    D --> E{Gate 2: Qualification result}
    E -- Fail --> X
    E -- Conditional --> F[Corrective action plan]
    F --> D
    E -- Pass --> G[Sourcing event - RFQ or RFP]
    G --> H[Weighted scoring and TCO analysis]
    H --> I{Gate 3: Award decision}
    I -- Not selected --> J[Retain as backup or reject]
    I -- Selected --> K[Negotiate and sign contracts]
    K --> L[Pilot, first article, ramp-up]
    L --> M[Add to ASL and activate in ERP]
    M --> N[Ongoing monitoring and requalification]
    N -- Trigger event --> D
```

### Phase 1: Requirements and Strategy Definition

Qualification is only meaningful against explicit requirements. Before approaching suppliers, define:

- **Technical requirements:** specifications, drawings, tolerances, materials, test methods, and regulatory constraints.
- **Volume and demand profile:** annual volume, variability, ramp schedule, and product lifecycle.
- **Service requirements:** lead time, delivery frequency, packaging, and responsiveness.
- **Commercial scope:** the TCO elements that matter for the category (see Phase 5).
- **Risk appetite:** tolerance for single-source dependency, geographic concentration, and financial fragility.

The **Kraljic portfolio matrix** classifies categories on two axes, profit impact and supply risk, and sets the depth of qualification effort:

| Quadrant | Profit impact | Supply risk | Typical sourcing stance | Qualification depth |
| --- | --- | --- | --- | --- |
| Non-critical (routine) | Low | Low | Simplify, automate, consolidate | Light: documents and self-assessment |
| Leverage | High | Low | Competitive bidding, volume leverage | Standard: questionnaire, references, sample checks |
| Bottleneck | Low | High | Secure supply, build inventory, dual-qualify | Standard to deep: capacity and continuity focus |
| Strategic | High | High | Long-term partnership, joint development | Deep: on-site audit, financial deep dive, sub-tier mapping |

**Key Points**

- Qualification effort should scale with category risk and spend. Applying the deepest audit to every supplier wastes capacity and slows sourcing.
- Requirements must be written before candidates are evaluated, so scoring criteria are not reverse-engineered to favor a preferred supplier.

### Phase 2: Supplier Identification

Candidates come from several channels:

- Existing ASL entries and incumbent suppliers in adjacent categories
- Industry directories, trade associations, and trade shows
- Referrals from Tier-1 or Tier-2 partners and from customers
- Supplier databases and market-intelligence platforms
- Sub-tier mapping that reveals upstream firms with direct-supply potential
- Diversity, regional, or local-content programs where applicable

A **Request for Information (RFI)** collects standardized data at low cost. Typical RFI content includes:

1. Company profile: ownership, locations, headcount, years in business
2. Product and process capabilities relevant to the category
3. Certifications held (quality, environmental, safety, security)
4. Capacity and current utilization
5. Key customers and reference contacts
6. Sub-tier supply base disclosure for critical inputs
7. Financial summary or willingness to provide statements

### Phase 3: Pre-Qualification Screening

Pre-qualification applies **pass/fail knock-out gates** that are cheap to verify. A failure ends the evaluation, which protects scarce audit resources.

| Gate | What is checked | Typical evidence |
| --- | --- | --- |
| Legal existence | Registered entity, good standing, ownership structure | Registry extracts, beneficial-ownership declaration |
| Sanctions and denied parties | Entity, owners, and key principals screened against applicable lists (for example, OFAC SDN, EU consolidated list, UN lists) | Screening tool output with audit trail |
| Adverse media and litigation | Fraud, corruption, labor, or safety scandals | Media and legal database searches |
| Minimum financial viability | Not insolvent, no going-concern warning | Statements, credit report |
| Mandatory certifications | Required standards held and valid | Certificates verified with issuing body |
| Capability fit | Process and product scope match the requirement | RFI responses, site capability list |
| Conflict of interest | No undisclosed relationships with buying staff | Declaration forms |
| Insurance and legal terms | Willingness to accept baseline terms and carry required insurance | Certificates of insurance, term acknowledgment |

**Example:** A candidate for a precision-machined component passes legal and sanctions checks but has no valid quality-system certificate. Under a rule that the certificate is mandatory for the category, it is rejected at Gate 1 and the reason is recorded for audit and possible future reconsideration.

### Phase 4: Detailed Qualification

#### Evaluation Dimensions

| Dimension | What is assessed | Typical evidence and standards |
| --- | --- | --- |
| Quality management | Documented system, process control, nonconformance handling, traceability | ISO 9001; IATF 16949 (automotive); AS9100 (aerospace); ISO 13485 (medical devices); GMP and ICH Q7 (pharmaceutical ingredients); GFSI-recognized schemes (food) |
| Technical capability | Engineering support, process know-how, equipment, tooling, test capability | Capability audits, sample parts, ISO/IEC 17025 for testing labs |
| Capacity and delivery | Installed capacity, utilization, flexibility, lead-time performance | Capacity plans, OTIF history |
| Financial health | Liquidity, leverage, profitability, trend | Statements, credit scores, Altman-type models |
| Compliance and ESG | Labor, safety, environment, anti-corruption, trade compliance | RBA Code of Conduct audits, SA8000, ISO 14001, ISO 45001, ISO 37001, EcoVadis-style ratings |
| Information security | Protection of IP, data, and connected systems | ISO/IEC 27001, SOC 2 reports, NIST SP 800-171 (US defense contracts) |
| Business continuity and resilience | Single points of failure, backup sites, recovery plans | ISO 22301, BCP documents, site risk assessments |
| Supply chain security | Physical security, cargo integrity | C-TPAT, AEO status, ISO 28000 |
| Sub-tier management | How the supplier qualifies and monitors its own suppliers | Sub-tier lists, flow-down evidence |
| Cultural and relationship fit | Transparency, responsiveness, improvement mindset | Reference calls, site visit observations |

#### Product and Process Qualification

For manufactured parts, qualification extends from the supplier's *system* to the supplier's *product and process*:

- **APQP (Advanced Product Quality Planning):** a structured five-phase framework (planning, product design and development, process design and development, product and process validation, feedback and corrective action).
- **PPAP (Production Part Approval Process):** documented evidence that the supplier's production process can consistently produce conforming parts at the quoted rate. PPAP defines five submission levels; Level 3 (warrant with samples and full supporting data) is commonly the default, though customer requirements govern.
- **First Article Inspection (FAI):** full dimensional and material verification of an initial part, such as AS9102 in aerospace.
- **Process capability studies:** statistical evidence that the process is centered and stable relative to tolerances.

Process capability indices:

$$C_p = \frac{USL - LSL}{6\sigma}$$



$$C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are the upper and lower specification limits, $\mu$ is the process mean, and $\sigma$ is the process standard deviation. $C_p$ measures potential capability if perfectly centered; $C_{pk}$ penalizes off-center processes.

**Example:** A bore diameter has $LSL = 9.90$ mm and $USL = 10.10$ mm. The supplier's study gives $\mu = 10.02$ mm and $\sigma = 0.03$ mm.

- $C_p = \frac{0.20}{0.18} = 1.11$
- $C_{pk} = \min(0.89,\ 1.33) = 0.89$

**Output**

The process is poorly centered. $C_{pk} = 0.89$ is below commonly used acceptance thresholds (many customers require 1.33 or higher for ongoing production, and 1.67 for initial studies, though thresholds are customer-specific). The supplier is conditionally held pending re-centering and a repeat study.

#### Financial Assessment

Typical analyses include liquidity ratios, leverage, interest coverage, margin trends, cash conversion, customer concentration, and dependence on a single large customer. The **Altman Z-score** (original model for publicly traded manufacturers) combines five ratios:

$$Z = 1.2X_1 + 1.4X_2 + 3.3X_3 + 0.6X_4 + 1.0X_5$$

where $X_1$ = working capital / total assets, $X_2$ = retained earnings / total assets, $X_3$ = EBIT / total assets, $X_4$ = market value of equity / total liabilities, and $X_5$ = sales / total assets. Commonly cited zones for the original model are above 2.99 (safe), 1.81 to 2.99 (grey), and below 1.81 (distress). Variants exist for private companies and non-manufacturers, and the model is a screening heuristic rather than a prediction of failure.

**Example:** $X_1 = 0.15$, $X_2 = 0.20$, $X_3 = 0.10$, $X_4 = 0.80$, $X_5 = 1.10$.

$$Z = 0.18 + 0.28 + 0.33 + 0.48 + 1.10 = 2.37$$

**Output**

$Z = 2.37$ falls in the grey zone. The supplier receives enhanced monitoring, and the buyer considers payment-term safeguards or a backup source rather than rejecting outright.

#### Capacity and Delivery Reliability

Utilization after the planned award:

$$U = \frac{D_{existing} + D_{new}}{C_{effective}}$$

where $D$ is demand on the supplier's relevant resource and $C_{effective}$ is realistically available capacity (after downtime, changeovers, and yield loss). Many buyers prefer headroom rather than near-full utilization, since high utilization leaves little room for surges. The exact threshold varies by industry.

Delivery variability flows into the buyer's inventory. A standard safety stock formula shows why lead-time *variability* matters as much as average lead time:

$$SS = z\sqrt{LT\,\sigma_d^2 + d^2\sigma_{LT}^2}$$

where $z$ is the service-level factor, $LT$ is mean lead time, $d$ is mean daily demand, $\sigma_d$ is the standard deviation of daily demand, and $\sigma_{LT}$ is the standard deviation of lead time.

**Example:** $z = 1.65$ (about 95% cycle service), $d = 100$ units/day, $\sigma_d = 20$, $LT = 10$ days.

| Supplier | $\sigma_{LT}$ (days) | Safety stock |
| --- | --- | --- |
| Reliable | 0.5 | $1.65\sqrt{4000 + 2500} \approx 133$ units |
| Erratic | 2.0 | $1.65\sqrt{4000 + 40000} \approx 346$ units |

**Output**

The erratic supplier requires about 2.6 times the safety stock, a hidden cost that belongs in the TCO.

#### Supplier Risk Scoring

A common approach scores each risk on likelihood and impact:

$$R = L \times I$$

with $L$ and $I$ each rated on a 1 to 5 scale (so $R$ ranges from 1 to 25). Risk categories to score include financial, operational, geographic or geopolitical, natural hazard, cyber, compliance, labor, and sub-tier concentration. Define bands (for example, low, medium, high, critical) with required mitigations at each band. The bands are organization-specific policy choices.

#### Cybersecurity and Information Security

Assessment depth depends on the access and data involved. A supplier that only ships commodity parts needs a light review. One that hosts the buyer's data, connects to its networks, or holds controlled technical data needs deeper evidence, such as independent audit reports, penetration-test summaries, incident-response capability, and contractual breach-notification terms. Regulated sectors may impose specific frameworks (for example, NIST SP 800-171 and related maturity models for US defense supply chains).

#### Compliance and ESG Due Diligence

Regulation increasingly makes buyers responsible for conditions deep in their supply chains. Examples include:

- Conflict-minerals disclosure rules in the United States (tin, tantalum, tungsten, gold)
- The US Uyghur Forced Labor Prevention Act, which creates a rebuttable presumption against goods linked to certain regions
- Germany's Supply Chain Due Diligence Act
- The EU Corporate Sustainability Due Diligence Directive and EU forced-labour import rules, whose scope and application timelines have been subject to amendment, so current status should be verified
- Anti-corruption laws such as the US Foreign Corrupt Practices Act and the UK Bribery Act

Qualification should collect evidence of supplier policies, audit results, remediation history, and origin traceability for high-risk inputs. Third-party audits and ratings are useful inputs but do not replace the buyer's own risk-based judgment.

#### Sub-Tier Visibility

For strategic and bottleneck categories, request:

- A list of the supplier's critical Tier-2 (and where feasible Tier-3) sources, with locations
- Evidence that the supplier qualifies and audits its own critical suppliers
- Contractual **flow-down** of quality, compliance, and traceability requirements
- Identification of **shared sub-tier dependencies**, where several of the buyer's Tier-1s rely on the same upstream source, creating hidden concentration

#### Audits

| Audit type | Scope | When used |
| --- | --- | --- |
| Desk (document) audit | Review of certificates, procedures, and records | Pre-qualification and low-risk categories |
| System audit | Conformance of management system to a standard | Standard to high-risk suppliers |
| Process audit | Specific process steps, controls, and records | New processes, launch readiness |
| Product audit | Inspection of finished product against specification | Ongoing verification |
| Social and ESG audit | Labor, safety, environmental conditions | High-risk geographies and sectors |
| Remote audit | Video and document-based assessment | Travel constraints, lower-risk sites (limits: reduced observation of actual conditions) |

Audit findings are classified (for example, major, minor, observation), each with required corrective actions, owners, and closure dates. Unresolved majors typically block approval.

**Key Points**

- Qualification evidence should be verifiable. Certificates should be checked with the issuer, and claims should be tested by sample or site observation where risk warrants.
- System-level certification does not guarantee product-level or process-level capability, so both are assessed for critical parts.
- Self-reported data is a starting point, with verification scaled to risk.

### Phase 5: Sourcing Event and Selection

#### Sourcing Instruments

| Instrument | Purpose | Best for |
| --- | --- | --- |
| RFI | Gather information and market options | Early exploration |
| RFQ (Request for Quotation) | Obtain prices for well-defined specifications | Standardized, spec-driven items |
| RFP (Request for Proposal) | Obtain solutions, approaches, and pricing | Complex or service-heavy categories |
| Reverse auction | Competitive dynamic price discovery | Commodity-like items with qualified bidders |

Only qualified (or conditionally qualified) suppliers should be invited to the sourcing event. Inviting unqualified bidders risks awarding on price to a supplier that cannot perform.

#### Total Cost of Ownership

Unit price rarely reflects the full cost of a supplier relationship:

$$TCO = P + L + H + Q + A + K + T - V$$

where $P$ = purchase price, $L$ = logistics, duties, and insurance, $H$ = inventory holding cost (including safety stock), $Q$ = cost of quality (inspection, rework, returns, warranty), $A$ = administrative and transaction cost, $K$ = expected risk cost (probability-weighted disruption), $T$ = tooling and set-up cost amortized per unit, and $V$ = value offsets such as rebates or residual value.

**Example (illustrative per-unit figures):**

| Cost element | Supplier A (nearshore) | Supplier B (offshore) |
| --- | --- | --- |
| Purchase price | $11.20 | $9.40 |
| Logistics and duties | $0.30 | $1.35 |
| Inventory holding | $0.25 | $0.90 |
| Cost of quality | $0.15 | $0.45 |
| Administration | $0.10 | $0.25 |
| Expected risk cost | $0.20 | $0.65 |
| **TCO per unit** | **$12.20** | **$13.00** |

**Output**

Supplier B has a 16% lower unit price but a 6.6% higher TCO. Real comparisons depend on measured data for each term, and the figures above are illustrative.

#### Weighted Scoring Model

A multi-criteria model converts diverse evidence into a comparable score:

$$S_i = \sum_{j=1}^{n} w_j \, s_{ij}, \qquad \sum_{j=1}^{n} w_j = 1$$

where $S_i$ is supplier $i$'s total score, $w_j$ is the weight of criterion $j$, and $s_{ij}$ is the normalized score. For price, a common normalization is:

$$s_{i,price} = 100 \times \frac{P_{min}}{P_i}$$

so the lowest bidder receives 100 and others are scored proportionally. Best practice combines:

1. **Gates first:** knock-out criteria exclude suppliers before scoring, so a high price score cannot compensate for a failed gate such as sanctions status.
2. **Minimum thresholds** on critical criteria (for example, quality at least 3 out of 5).
3. **Weights fixed before bids are opened**, agreed by a cross-functional team.
4. **Independent scoring** by several evaluators, followed by calibration.
5. **Sensitivity analysis** to test whether the ranking survives plausible changes in weights.

**Example (scores on a 1 to 5 scale):**

| Criterion | Weight | Supplier A | Supplier B | Supplier C |
| --- | --- | --- | --- | --- |
| Quality | 0.25 | 4 | 5 | 3 |
| Cost (TCO) | 0.25 | 3 | 2 | 5 |
| Delivery and capacity | 0.15 | 4 | 3 | 4 |
| Technical capability | 0.15 | 5 | 4 | 3 |
| Financial health | 0.10 | 4 | 5 | 3 |
| Risk and resilience | 0.05 | 3 | 4 | 2 |
| ESG and compliance | 0.05 | 4 | 5 | 3 |
| **Weighted score** | 1.00 | **3.85** | **3.75** | **3.60** |

Supplier A: $0.25(4) + 0.25(3) + 0.15(4) + 0.15(5) + 0.10(4) + 0.05(3) + 0.05(4) = 3.85$

**Sensitivity test:** Shift weight from quality to cost (quality 0.15, cost 0.35).

| Supplier | Base score | Revised score |
| --- | --- | --- |
| A | 3.85 | 3.75 |
| B | 3.75 | 3.45 |
| C | 3.60 | 3.80 |

**Output**

The winner changes from A to C under the revised weights. The ranking is therefore sensitive to the quality-versus-cost trade-off, and the weighting decision must be made deliberately and documented before bids are evaluated.

#### Award Strategy

The score does not by itself decide the sourcing configuration:

- **Single source:** simplest, strongest leverage for partnership and volume discounts, but highest dependency risk.
- **Dual source:** commonly a primary and secondary split (for example, 70/30 or 80/20), balancing cost and resilience while keeping the second supplier actively producing.
- **Multi-source:** maximizes competitive tension and flexibility, but raises administrative burden and fragments volume.
- **Geographic diversification:** place suppliers in different regions to reduce correlated risk.

Supplier concentration can be measured with the **Herfindahl-Hirschman Index** applied to spend shares:

$$HHI = \sum_{i=1}^{m} s_i^2$$

where $s_i$ is supplier $i$'s share of category spend in percent. With shares of 60%, 30%, and 10%, $HHI = 3600 + 900 + 100 = 4600$. The maximum is 10,000 (a single supplier). Lower values indicate a more diversified base.

### Phase 6: Contracting, Onboarding, and Activation

Contract and agreement components typically include:

- **Master supply agreement:** pricing mechanisms, volume commitments, payment terms, liability, IP ownership, termination, and audit rights.
- **Quality agreement:** inspection requirements, nonconformance procedures, change-notification obligations, and traceability.
- **Service-level agreement:** on-time-in-full targets, lead times, responsiveness, and remedies.
- **Compliance flow-downs:** code-of-conduct acceptance, anti-corruption, trade compliance, and sub-tier obligations.
- **Continuity provisions:** notification of site moves, ownership changes, and capacity constraints; last-time-buy and end-of-life terms; escrow of tooling or designs where relevant.
- **Security and data terms:** access controls, incident notification, and data handling.

Activation steps:

1. Create the vendor master record in the ERP and procurement systems with validated banking and tax details (with segregation of duties and verification to prevent payment fraud).
2. Add the supplier to the ASL with its approved scope, status, and expiry or review date.
3. Run pilot orders or a launch ramp with heightened inspection.
4. Complete PPAP or FAI sign-off before releasing full production volume.
5. Brief the supplier on scorecard metrics and escalation contacts.

### Phase 7: Post-Selection Monitoring and Requalification

Qualification is not permanent. Approval status should be tied to ongoing evidence:

- **Performance scorecards:** quality (defect rate in parts per million, corrective action closure), delivery (on-time-in-full), cost (price variance, savings), responsiveness, and compliance.
- **Periodic reviews:** frequency set by risk tier (annual for strategic suppliers, longer cycles for routine ones).
- **Continuous monitoring:** financial alerts, sanctions list updates, adverse media, and disaster or geopolitical events affecting supplier sites.
- **Event-driven requalification triggers:** change of ownership, site relocation, major process or material change, change in critical sub-tier supplier, significant quality escape, financial downgrade, regulatory action, or new sanctions designations.
- **Exit management:** documented criteria and a transition plan for removing a supplier, including tooling recovery, inventory buy-back, and knowledge transfer.

```mermaid
stateDiagram-v2
    [*] --> Prospect
    Prospect --> PreQualified: Passes Gate 1
    Prospect --> Rejected: Fails Gate 1
    PreQualified --> ConditionallyApproved: Gaps with action plan
    PreQualified --> Approved: Passes detailed qualification
    PreQualified --> Rejected: Fails qualification
    ConditionallyApproved --> Approved: Actions closed
    ConditionallyApproved --> Rejected: Actions not closed
    Approved --> Preferred: Sustained high performance
    Preferred --> Approved: Performance slips
    Approved --> Probation: Scorecard below threshold or trigger event
    Preferred --> Probation: Serious failure
    Probation --> Approved: Recovery verified
    Probation --> Disqualified: No recovery
    Approved --> Disqualified: Compliance breach
    Rejected --> [*]
    Disqualified --> [*]
```

### Governance and Roles

| Activity | Procurement | Quality | Engineering | Finance | Legal/Compliance | Security | Operations/Planning |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Requirements definition | C | C | R | C | C | C | R |
| Pre-qualification screening | R | C | I | C | R | C | I |
| Technical and quality qualification | C | R | R | I | I | I | C |
| Financial assessment | C | I | I | R | I | I | I |
| Compliance and ESG review | C | C | I | I | R | I | I |
| Cyber review | C | I | I | I | C | R | I |
| Scoring and award | R | C | C | C | C | C | C |
| Contract execution | R | C | C | C | R | C | I |
| Ongoing monitoring | R | R | C | C | C | C | R |

(R = responsible, C = consulted, I = informed. Actual allocation varies by organization.)

Governance controls:

- A **cross-functional selection committee** for strategic categories, so no single function dominates.
- **Conflict-of-interest declarations** from evaluators.
- **Segregation of duties** between those who recommend a supplier, approve it, and set up its vendor record or payment details.
- **Documented rationale** for every decision, including rejections, to support audit and dispute handling.
- **Exception handling:** any waiver of a gate (for example, a sole-source supplier lacking a certificate) requires documented risk acceptance by a defined authority and a time-limited remediation plan.

### Data and Systems Architecture

Typical systems landscape (varies by organization):

- **Supplier Relationship Management (SRM) or supplier lifecycle platform:** holds qualification questionnaires, documents, scores, and status workflow.
- **Supplier portal:** lets suppliers submit data, certificates, and corrective actions, and view scorecards.
- **ERP vendor master:** authoritative record for transactional status (blocked, active, approved scope).
- **Sourcing and e-RFx tools:** run bid events and capture evaluation scores.
- **Risk and compliance data providers:** supply sanctions screening, financial scores, ESG ratings, and event monitoring feeds.
- **Quality management system:** stores audit results, nonconformances, corrective actions, and PPAP records.

Integration principle: one **supplier master identity** (with a durable supplier ID and legal-entity hierarchy) should be shared across these systems. Duplicate or inconsistent records weaken screening and spend visibility.

**Example: simplified supplier record**

```yaml
supplier:
  id: SUP-004217
  legal_name: Example Precision Components Ltd.
  parent_entity: Example Holdings Group
  tier: 1
  categories: [machined-components]
  kraljic_class: strategic
  status: approved            # prospect | pre_qualified | conditional | approved | preferred | probation | disqualified
  approved_scope:
    part_families: [PF-110, PF-114]
    sites: [Plant-North]
    max_volume_share: 0.60
  gates:
    sanctions_clear: true
    legal_verified: true
    mandatory_certs_valid: true
  certifications:
    - {standard: ISO 9001, expiry: 2027-03-31}
    - {standard: ISO 14001, expiry: 2027-03-31}
  risk:
    financial: 3
    operational: 2
    geographic: 2
    cyber: 2
    compliance: 1
    sub_tier_concentration: 4
  critical_sub_tier:
    - {name: Specialty Steel Mill X, input: alloy-bar, shared_with_other_tier1: true}
  next_review: 2027-05-15
```

### Implementation Example: Scoring with Gates

The following Python script applies knock-out gates, minimum thresholds, and a weighted score. Behavior shown is for the sample data; real implementations should add input validation and audit logging.

```python
WEIGHTS = {
    "quality": 0.25, "cost": 0.25, "delivery": 0.15, "technical": 0.15,
    "financial": 0.10, "risk": 0.05, "esg": 0.05,
}
MIN_SCORES = {"quality": 3, "risk": 2, "esg": 3}

suppliers = {
    "A": {"sanctions_clear": True,
          "scores": {"quality": 4, "cost": 3, "delivery": 4, "technical": 5,
                     "financial": 4, "risk": 3, "esg": 4}},
    "B": {"sanctions_clear": True,
          "scores": {"quality": 5, "cost": 2, "delivery": 3, "technical": 4,
                     "financial": 5, "risk": 4, "esg": 5}},
    "C": {"sanctions_clear": True,
          "scores": {"quality": 3, "cost": 5, "delivery": 4, "technical": 3,
                     "financial": 3, "risk": 2, "esg": 3}},
    "D": {"sanctions_clear": False,
          "scores": {"quality": 5, "cost": 5, "delivery": 5, "technical": 5,
                     "financial": 5, "risk": 5, "esg": 5}},
}

assert abs(sum(WEIGHTS.values()) - 1.0) < 1e-9

def evaluate(suppliers, weights, min_scores):
    results = []
    for name, data in suppliers.items():
        if not data["sanctions_clear"]:
            results.append((name, None, "KNOCKED OUT: sanctions screening not clear"))
            continue
        failed = [k for k, m in min_scores.items() if data["scores"][k] < m]
        if failed:
            results.append((name, None, f"KNOCKED OUT: below minimum on {failed}"))
            continue
        total = sum(weights[k] * data["scores"][k] for k in weights)
        results.append((name, round(total, 2), "ELIGIBLE"))
    return sorted(results, key=lambda r: (r[1] is None, -(r[1] or 0)))

for name, score, status in evaluate(suppliers, WEIGHTS, MIN_SCORES):
    shown = f"{score:.2f}" if score is not None else "  --"
    print(f"{name}  {shown}  {status}")
```

**Output**

```text
A  3.85  ELIGIBLE
B  3.75  ELIGIBLE
C  3.60  ELIGIBLE
D    --  KNOCKED OUT: sanctions screening not clear
```

Supplier D has perfect scores but is excluded because the sanctions gate is a hard requirement that scores cannot offset.

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Selecting on unit price alone | Hidden cost of quality, logistics, and risk | Use TCO and weighted multi-criteria scoring |
| Weights set after seeing bids | Biased or manipulated outcomes | Lock criteria and weights before bid opening |
| Relying only on certificates | Paper compliance without real capability | Verify with audits, samples, and capability data |
| Ignoring sub-tiers | Disruption or violations originating upstream | Map critical sub-tiers, flow down requirements |
| One-time qualification | Stale approvals as conditions change | Define requalification triggers and review cycles |
| Over-auditing low-risk suppliers | Wasted resources, slow onboarding | Risk-tiered qualification depth |
| Single-source dependency by default | Fragile supply, weak negotiating position | Make single-sourcing a deliberate, risk-accepted choice |
| Weak vendor master controls | Payment fraud, duplicates, screening gaps | Segregation of duties, bank-detail verification, unified IDs |
| Conflating onboarding speed with success | Unqualified suppliers activated | Gate activation on completed approval status |
| No documented rationale | Poor audit trail and dispute exposure | Record scores, evaluators, and decision memos |

### Metrics for the Qualification Process

- **Qualification cycle time:** days from candidate identification to approval.
- **First-pass qualification rate:** share of candidates approved without corrective action loops.
- **Percentage of spend with approved suppliers:** a measure of control.
- **Time to ramp:** days from award to full-rate production.
- **Launch quality:** defect rate (parts per million) during the first production months.
- **Post-award performance versus qualification forecast:** a feedback signal for the accuracy of the scoring model.
- **Concentration indicators:** $HHI$ by category and share of spend in single-source parts.
- **Overdue requalifications:** count of suppliers past their review date.

### Emerging Practices

- **Continuous risk monitoring:** automated feeds for financial, sanctions, adverse-media, and event signals replace purely periodic reviews.
- **Multi-tier mapping platforms:** tools that trace sub-tier relationships from supplier-provided and commercial data. Their coverage and accuracy vary and generally need supplier validation.
- **AI-assisted discovery and document review:** screening of candidate lists and questionnaires. [Inference] Benefits are plausible for speed and coverage, but outputs still require human verification for high-stakes decisions.
- **Digital product passports and traceability records:** regulatory initiatives in some regions push toward structured upstream data, which will shape qualification data requirements.
- **Resilience-oriented selection:** explicit weighting of geographic diversification, dual qualification, and recovery capability alongside cost.

**Key Points**

- Qualification verifies capability. Selection allocates business. Both should be evidence-based, risk-tiered, and documented.
- Gates (legal, sanctions, mandatory certifications) are non-negotiable filters applied before any scoring.
- TCO and weighted multi-criteria scoring, validated by sensitivity analysis, produce more defensible awards than price-led decisions.
- Supplier-base architecture (how many suppliers, in which tiers and regions, with what concentration) is shaped directly by qualification and award choices.
- Approval is a status that must be maintained through monitoring and event-driven requalification.
- Thresholds, weights, and standards cited here are typical practice; actual values depend on industry, customer requirements, and regulation.

**Conclusion**

Supplier qualification and selection convert an open market into a controlled, resilient, and performing supplier base. By defining requirements first, filtering with inexpensive gates, verifying capability proportionate to risk, comparing candidates on total cost and weighted criteria, and keeping approvals alive through monitoring, organizations reduce the likelihood of quality failures, compliance violations, and supply disruptions that originate across Tier-1 and deeper tiers.

**Related Topics**

- Category Strategy and the Kraljic Matrix
- Total Cost of Ownership Modeling
- Supplier Performance Management and Scorecards
- Supplier Risk Management and Sub-Tier Mapping
- Single, Dual, and Multi-Sourcing Strategies
- Supplier Development and Corrective Action Management
- Supply Chain Due Diligence and ESG Compliance
- Production Part Approval Process and Advanced Product Quality Planning
- Supplier Contracting and Quality Agreements
- Supplier Relationship Management Systems and Master Data Governance