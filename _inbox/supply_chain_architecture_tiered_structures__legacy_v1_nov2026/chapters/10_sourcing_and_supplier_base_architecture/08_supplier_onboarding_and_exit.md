## Supplier Onboarding and Exit


### Overview

**Supplier onboarding** is the controlled process by which a prospective supplier is identified, screened, qualified, contracted, integrated into the buyer's systems, and ramped to production readiness. **Supplier exit** (offboarding) is the controlled process by which a supplier relationship is wound down: volumes are transitioned, obligations are settled, and system access and master data are deactivated.

Together these two processes bound the life of every node in a supplier network. They are also the main mechanisms by which supplier base architecture changes over time. That architecture includes the number of suppliers, tier depth, geographic spread, concentration, and redundancy.

**Key Points**

- Onboarding is not just paperwork. It is a risk-gating and capability-verification process whose depth should scale with supplier criticality, risk, and tier position.
- Exit is an architectural event. Removing a node changes concentration, redundancy, and sub-tier dependencies, so exit planning must begin before the exit decision is final.
- Replacement-source qualification lead time is usually the critical path of any planned exit.
- Master data, financial controls, and system access must be treated as first-class workstreams in both processes. Fraud, data leakage, and compliance failures cluster here.
- In tiered structures, both onboarding and exit must account for sub-tier suppliers: visibility, flow-down obligations, nominated (directed-buy) sub-suppliers, and cascading effects.
- Disengagement for ethical, human-rights, or environmental reasons is generally treated as a last resort after remediation attempts, not a first response.

### Context: Tiered Structures and Segmentation

**Tiered supply structure (refresher):** A *Tier 1* supplier sells directly to the focal company (the buying organization at the center of the network). A *Tier 2* supplier sells to Tier 1, and *Tier 3 and beyond* extend upstream toward raw materials. The focal company usually has a contract only with Tier 1, so visibility and control weaken with each tier.

**Kraljic matrix (refresher):** A portfolio model that classifies purchased categories by *supply risk* and *profit impact* into four segments: strategic, bottleneck, leverage, and non-critical. The segment determines how much effort onboarding and exit warrant.

| Segment | Onboarding Intensity | Exit Characteristics |
| --- | --- | --- |
| Strategic (high risk, high impact) | Enhanced: on-site audit, deep financial review, sub-tier mapping, joint continuity planning, executive approval | Multi-quarter transitions, tooling and IP transfer, parallel qualification, executive-level decision |
| Bottleneck (high risk, low impact) | Standard to enhanced: focus on continuity and alternative-source scouting | Few alternatives; exit may be infeasible without redesign; buffer stock or design change often required |
| Leverage (low risk, high impact) | Standard: commercial focus plus quality gates | Easier substitution; exit driven by price or performance; competitive re-bid |
| Non-critical | Light: automated screening, catalog or portal self-service | Low complexity; handled via consolidation or tail-spend rationalization |

### The Supplier Lifecycle

The lifecycle spans identification through exit. Onboarding covers stages 1 to 3, steady-state operation is stage 4, and exit covers stages 5 and 6. A decision gate after stage 5 allows a supplier to return to normal operation if recovery is feasible.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 240" width="960" height="240" role="img" aria-label="Supplier Lifecycle (svg_diagram)">
<title>Supplier Lifecycle: Onboarding to Exit (svg_diagram)</title>
<rect x="0" y="0" width="960" height="240" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Supplier Lifecycle: Onboarding to Exit (svg_diagram)</text>
<rect x="18" y="40" width="462" height="130" rx="8" fill="#E8F1FB" stroke="#6B9BD1" />
<text x="30" y="60" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a3a5c">Onboarding Phase</text>
<rect x="486" y="40" width="150" height="130" rx="8" fill="#E9F6EC" stroke="#6DB27F" />
<text x="498" y="60" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1f4d2b">Operate Phase</text>
<rect x="642" y="40" width="300" height="130" rx="8" fill="#FBEAEA" stroke="#D17B7B" />
<text x="654" y="60" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#6b1f1f">Exit Phase</text>
<rect x="30" y="72" width="130" height="88" rx="6" fill="#ffffff" stroke="#333333" />
<text x="95" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">1. Identify</text>
<text x="95" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">and Screen</text>
<text x="95" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">RFx, sanctions, risk</text>
<rect x="184" y="72" width="130" height="88" rx="6" fill="#ffffff" stroke="#333333" />
<text x="249" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">2. Qualify</text>
<text x="249" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">and Contract</text>
<text x="249" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">audit, PPAP or FAI</text>
<rect x="338" y="72" width="130" height="88" rx="6" fill="#ffffff" stroke="#333333" />
<text x="403" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">3. Activate</text>
<text x="403" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">and Ramp Up</text>
<text x="403" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">ERP, EDI, pilot POs</text>
<rect x="492" y="72" width="130" height="88" rx="6" fill="#ffffff" stroke="#333333" />
<text x="557" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">4. Manage</text>
<text x="557" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">and Develop</text>
<text x="557" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">KPIs, reviews, risk</text>
<rect x="646" y="72" width="130" height="88" rx="6" fill="#ffffff" stroke="#333333" />
<text x="711" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">5. Decide</text>
<text x="711" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">and Plan Exit</text>
<text x="711" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">retain, develop, exit</text>
<rect x="800" y="72" width="130" height="88" rx="6" fill="#ffffff" stroke="#333333" />
<text x="865" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">6. Transition</text>
<text x="865" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12.5" font-weight="bold" fill="#1a1a1a">and Offboard</text>
<text x="865" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">resource, settle</text>
<line x1="160" y1="116" x2="182" y2="116" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="314" y1="116" x2="336" y2="116" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="468" y1="116" x2="490" y2="116" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="622" y1="116" x2="644" y2="116" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="776" y1="116" x2="798" y2="116" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M711,160 L711,198 L557,198 L557,162" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<text x="634" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Retain or develop: return to Operate</text>
</svg>

#### Supplier Status State Machine

Status values drive system behavior: whether purchase orders can be issued, payments released, and portal access granted. Explicit state transitions prevent suppliers from skipping controls.

```mermaid
stateDiagram-v2
    [*] --> Prospect
    Prospect --> UnderReview: registration submitted
    UnderReview --> Rejected: fails screening
    UnderReview --> Conditional: gaps found
    Conditional --> UnderReview: corrective actions closed
    Conditional --> Rejected: gaps not closed
    UnderReview --> Approved: all gates passed
    Approved --> Active: first PO released
    Active --> Watchlist: KPI or risk breach
    Watchlist --> Active: recovery verified
    Watchlist --> PhaseOut: exit decision
    Active --> PhaseOut: strategic exit
    Active --> Blocked: sanctions or compliance event
    Watchlist --> Blocked: sanctions or compliance event
    PhaseOut --> Exited: obligations settled
    Blocked --> Exited: wind-down complete
    Rejected --> [*]
    Exited --> [*]
```

### Onboarding

#### Objectives

1. **Protect the enterprise** from legal, financial, reputational, security, and fraud exposure introduced by a new counterparty.
2. **Verify capability**: quality systems, capacity, technical competence, and logistics performance.
3. **Establish the commercial and legal basis**: contract, pricing, terms, flow-down obligations, and audit rights.
4. **Enable operations**: accurate master data, integrated order-to-pay transactions, and an approved-source designation tied to specific items.
5. **Create visibility**, including the supplier's own critical sub-tier suppliers, so the architecture is understood beyond Tier 1.

#### Qualification, Onboarding, and Activation

These terms are often conflated. They are separate controls:

| Term | Question Answered | Typical Output |
| --- | --- | --- |
| Qualification | Is this supplier *capable and acceptable* in principle? | Audit report, certifications verified, risk rating |
| Onboarding | Is this supplier *set up* to transact and comply? | Contract signed, master data created, integration tested |
| Activation (go-live) | Is this supplier *released* for production volume? | Approved source status, first production PO |
| Item-level approval | Is this supplier approved for *this specific part or service*? | Approved Vendor List (AVL) or Approved Manufacturer List (AML) entry |

A supplier can be qualified overall but not approved for a specific part. This distinction matters when assessing real redundancy during exit planning.

#### Risk-Tiered Onboarding Tracks

Applying maximum diligence to every supplier wastes capacity, and applying minimal diligence to critical suppliers creates exposure. A common approach is a composite risk score that routes each candidate to a track.

$$R_s = \sum_{i=1}^{n} w_i \, r_i, \qquad \sum_{i=1}^{n} w_i = 1, \quad r_i \in [0, 100]$$

Here $R_s$ is the composite risk score for supplier $s$, $r_i$ is the score on risk dimension $i$ (for example financial, compliance, operational, cyber, ESG, geopolitical), and $w_i$ is the organization-defined weight for that dimension.

Hard-stop rules (for example, a sanctions match) should override the weighted score rather than being averaged into it.

| Track | Typical Trigger (illustrative [Inference]) | Core Activities | Approvers |
| --- | --- | --- | --- |
| Light | $R_s < 30$ and non-critical segment | Automated sanctions, tax ID, and bank verification; click-through code of conduct; catalog or portal setup | Category buyer plus automated controls |
| Standard | $30 \le R_s < 60$ or bottleneck segment | Light activities plus financial review, ESG and security questionnaires, quality system evidence, contract with flow-downs | Category manager, quality, compliance |
| Enhanced | $R_s \ge 60$ or strategic segment | Standard activities plus on-site audit, sub-tier mapping, continuity plan review, financial deep dive, pilot qualification | Cross-functional committee, executive sponsor |

The thresholds above are illustrative and should be calibrated to the organization's risk appetite.

#### Onboarding Workstreams

**1. Registration and identity verification**

- Supplier self-registers through a portal with legal name, registered address, tax identifiers, entity registration number, ownership structure, and banking details.
- Verify the legal entity against official registries and a commercial identifier (for example a DUNS number or Legal Entity Identifier).
- Run duplicate detection against existing vendor master data (matching on tax ID, bank account, address, and phonetic name variants).
- Flag red indicators: post-office-box-only addresses, bank accounts in a different country than the entity, and addresses or accounts matching employee records.

**2. Compliance screening**

- Screen the entity, directors, and beneficial owners against sanctions and restricted-party lists (for example OFAC SDN, EU consolidated, UN, and UK lists). Under OFAC's 50 Percent Rule, entities owned 50% or more in aggregate by blocked persons are themselves treated as blocked. Screening only the supplier's name is therefore insufficient.
- Perform adverse media and politically exposed person (PEP) checks, and anti-bribery and corruption (ABAC) risk assessment, with the depth driven by country and category risk.
- Check export-control exposure (for example ITAR or EAR) where technical data or controlled items are involved.
- Establish *continuous* screening after approval. A one-time check at onboarding becomes stale.

**3. Financial viability**

- Review financial statements, credit ratings, payment behavior, and liquidity indicators.
- For public manufacturers, the Altman Z-score is a commonly used screening heuristic:

$$Z = 1.2X_1 + 1.4X_2 + 3.3X_3 + 0.6X_4 + 1.0X_5$$

where $X_1$ is working capital divided by total assets, $X_2$ is retained earnings divided by total assets, $X_3$ is EBIT divided by total assets, $X_4$ is market value of equity divided by total liabilities, and $X_5$ is sales divided by total assets. In the original model, scores above roughly 2.99 are conventionally read as the "safe" zone and below roughly 1.81 as the "distress" zone. The original model was calibrated on public manufacturing firms. Variants exist for private and non-manufacturing firms, and the score should be treated as a screening signal, not a verdict.

**4. Quality and technical qualification**

- Verify certifications (for example ISO 9001, IATF 16949, AS9100, ISO 13485) at the issuing body, not just by accepting a copy.
- Conduct process audits (system, process, and product audits) proportionate to criticality.
- Run industry-specific part approval: PPAP in automotive, First Article Inspection (for example AS9102) in aerospace, or equivalent validation in regulated sectors.
- Assess capacity versus forecast demand with a reasonable utilization margin.

**5. Sustainability, ethics, and human rights**

- Collect code of conduct acknowledgment and self-assessments, and verify through third-party audits for higher-risk categories and geographies.
- Request responsible-sourcing disclosures (for example conflict minerals reporting for tin, tantalum, tungsten, and gold, commonly via the RMI Conflict Minerals Reporting Template).
- Assess forced-labor exposure. In the United States, the Uyghur Forced Labor Prevention Act (UFLPA) creates a rebuttable presumption against goods mined, produced, or manufactured wholly or in part in the Xinjiang region, so traceability evidence is material.
- Several jurisdictions impose supply chain due diligence duties (for example Germany's Supply Chain Due Diligence Act and the EU Corporate Sustainability Due Diligence Directive). Scope and timelines of the EU directive have been subject to legislative amendment [Unverified: verify current status before relying on specific dates or thresholds].

**6. Information security and business continuity**

- Use security questionnaires, independent attestations (for example SOC 2 reports or ISO/IEC 27001 certificates), and scoped access reviews proportional to data and system access.
- Review business continuity and disaster recovery plans, alternate site capability, and single points of failure (energy, key equipment, sole-source inputs).
- Verify insurance certificates (general liability, product liability, cargo as relevant).

**7. Commercial and contractual setup**

- Master Services or Supply Agreement, quality agreement, non-disclosure agreement, and service-level terms.
- Flow-down clauses, covering requirements the supplier must pass to its own suppliers: compliance, quality, traceability, audit access, and change notification.
- Pricing structure, payment terms, Incoterms, currency, volume commitments, and rebate mechanisms.
- Intellectual property, tooling ownership, and consigned material terms (see the Exit section for why these are critical).
- **Exit provisions agreed at onboarding**: termination rights, notice periods, transition assistance, and return of assets. These are far easier to negotiate before dependence exists.

**8. Master data and payment controls**

- Create the vendor master record only after required approvals, using governed templates and mandatory fields.
- Apply segregation of duties: the person who creates or changes a supplier record must not approve payments to that supplier.
- Verify bank details through an independent channel, for example a call-back to a previously known contact. This is the primary defense against payment-diversion fraud, where a fraudster impersonates a supplier to redirect payments.
- Apply four-eyes review to bank detail changes at any point in the lifecycle, not just onboarding.

**9. Systems integration and logistics**

- Configure ordering and communication channels (portal, EDI, or API), including purchase order, advance ship notice, invoice, and forecast exchange.
- Test end-to-end transactions in a non-production environment before go-live.
- Set up logistics parameters (ship-from locations, carriers, packaging, labeling and barcode standards, customs documentation).
- Link the supplier to specific items through AVL/AML and source-list entries with sourcing shares and lead times.

**10. Pilot, ramp-up, and hypercare**

- Run pilot orders or limited production lots before full volume.
- Use a defined hypercare period (often the first 60 to 90 days [Inference]) with heightened monitoring of delivery, quality, communication responsiveness, and invoicing accuracy.
- Establish baseline KPIs and a first formal performance review at the end of hypercare.

#### Sub-Tier Visibility and Flow-Down

In a tiered structure, a Tier 1 supplier that passes onboarding may still depend on high-risk upstream suppliers. Practical measures include:

- **Critical sub-tier disclosure:** Require Tier 1 to identify sub-suppliers for critical or regulated components (for example, the foundry behind a machined casting, or smelters behind a metal input).
- **BOM-linked mapping:** Link each purchased item to its upstream sources so a disruption or compliance event at a Tier 2 or Tier 3 site can be traced to affected finished products.
- **Flow-down clauses:** Require the supplier to bind its own suppliers to equivalent obligations on quality, ethics, traceability, and audit access.
- **Change notification:** Require notice and, for critical items, buyer approval before the supplier changes sub-suppliers, materials, or manufacturing sites. In automotive PPAP practice, for example, a change in sub-supplier or material source is a recognized trigger for customer notification and resubmission.
- **Nominated (directed-buy) sub-suppliers:** When the focal company designates a specific Tier 2 supplier for the Tier 1 to use, document the commercial and liability responsibilities explicitly. Ambiguity here becomes a serious problem during exit.

#### Onboarding Workflow

```mermaid
flowchart TD
    A["Sourcing award or business need"] --> B["Supplier registration via portal"]
    B --> C["Risk tiering and segmentation"]
    C --> D{"Risk track"}
    D -->|"Low"| E["Light diligence: sanctions, tax, bank verification"]
    D -->|"Medium"| F["Standard diligence: financial, ESG, security questionnaire"]
    D -->|"High or critical"| G["Enhanced diligence: on-site audit, sub-tier mapping, continuity review"]
    E --> H{"Approval gate"}
    F --> H
    G --> H
    H -->|"Rejected"| I["Decline and log reason"]
    H -->|"Conditional"| J["Corrective action plan"]
    J --> H
    H -->|"Approved"| K["Contract, quality agreement and flow-down terms"]
    K --> L["Master data creation with four-eyes bank verification"]
    L --> M["Integration via EDI, API or portal"]
    M --> N["Pilot orders and first article or PPAP"]
    N --> O["Go-live: Active status and AVL entry"]
    O --> P["Hypercare and KPI baseline"]
```

#### Data Model for Supplier Lifecycle

A relational sketch of the entities that support onboarding, tier mapping, and later exit analysis. The focal company is modeled as a party with `tier_level = 0`. Syntax is PostgreSQL-style, and behavior may vary by database engine, version, and schema design.

```sql
CREATE TABLE supplier (
  supplier_id    BIGINT PRIMARY KEY,
  legal_name     TEXT NOT NULL,
  tax_id         TEXT,
  entity_ref     TEXT,                       -- e.g., DUNS or LEI
  country_code   CHAR(2) NOT NULL,
  tier_level     SMALLINT NOT NULL CHECK (tier_level >= 0),
  criticality    TEXT NOT NULL CHECK (criticality IN
                   ('strategic','bottleneck','leverage','non_critical')),
  status         TEXT NOT NULL CHECK (status IN
                   ('prospect','under_review','conditional','approved','active',
                    'watchlist','phase_out','blocked','rejected','exited')),
  risk_score     NUMERIC(5,2),
  onboarded_at   DATE,
  exited_at      DATE
);

-- Directed relationship: downstream buys from upstream
CREATE TABLE supplier_link (
  downstream_id  BIGINT NOT NULL REFERENCES supplier(supplier_id),
  upstream_id    BIGINT NOT NULL REFERENCES supplier(supplier_id),
  link_type      TEXT NOT NULL CHECK (link_type IN ('direct','nominated','sub_tier')),
  PRIMARY KEY (downstream_id, upstream_id)
);

-- Item-level approval and sourcing share (AVL / source list)
CREATE TABLE item_source (
  item_id        TEXT NOT NULL,
  supplier_id    BIGINT NOT NULL REFERENCES supplier(supplier_id),
  status         TEXT NOT NULL CHECK (status IN
                   ('approved','conditional','phase_out','blocked')),
  share_pct      NUMERIC(5,2),
  lead_time_days INTEGER,
  PRIMARY KEY (item_id, supplier_id)
);
```

**Example: sub-tier discovery.** The recursive query below lists every upstream supplier reachable from a given Tier 1 supplier, with a depth limit as protection against cycles in imperfect data.

```sql
WITH RECURSIVE upstream AS (
  SELECT upstream_id, downstream_id, 1 AS depth
  FROM supplier_link
  WHERE downstream_id = :tier1_id
  UNION ALL
  SELECT l.upstream_id, l.downstream_id, u.depth + 1
  FROM supplier_link l
  JOIN upstream u ON l.downstream_id = u.upstream_id
  WHERE u.depth < 5
)
SELECT upstream_id, MIN(depth) AS tiers_below
FROM upstream
GROUP BY upstream_id
ORDER BY tiers_below, upstream_id;
```

#### Risk Scoring and Track Assignment

**Example: composite risk scoring with a hard-stop override.**

```python
from typing import Dict

WEIGHTS: Dict[str, float] = {
    "financial": 0.25, "compliance": 0.25, "operational": 0.20,
    "cyber": 0.10, "esg": 0.10, "geopolitical": 0.10,
}
assert abs(sum(WEIGHTS.values()) - 1.0) < 1e-9

def composite_risk(scores: Dict[str, float]) -> float:
    missing = set(WEIGHTS) - set(scores)
    if missing:
        raise ValueError(f"Missing risk dimensions: {sorted(missing)}")
    return round(sum(WEIGHTS[k] * scores[k] for k in WEIGHTS), 2)

def onboarding_track(risk: float, criticality: str, sanctions_hit: bool) -> str:
    if sanctions_hit:                       # hard stop, not averaged into the score
        return "blocked"
    if criticality == "strategic" or risk >= 60:
        return "enhanced"
    if criticality == "bottleneck" or risk >= 30:
        return "standard"
    return "light"

scores = {"financial": 40, "compliance": 20, "operational": 55,
          "cyber": 30, "esg": 25, "geopolitical": 60}
r = composite_risk(scores)
print(f"composite_risk={r} track={onboarding_track(r, 'leverage', False)}")
```

**Output**

```text
composite_risk=37.5 track=standard
```

The calculation is $0.25(40) + 0.25(20) + 0.20(55) + 0.10(30) + 0.10(25) + 0.10(60) = 37.5$.

**Example: enforcing lifecycle transitions.**

```python
ALLOWED = {
    "prospect":     {"under_review"},
    "under_review": {"approved", "conditional", "rejected"},
    "conditional":  {"under_review", "rejected"},
    "approved":     {"active"},
    "active":       {"watchlist", "phase_out", "blocked"},
    "watchlist":    {"active", "phase_out", "blocked"},
    "phase_out":    {"exited", "blocked"},
    "blocked":      {"exited"},
    "rejected":     set(),
    "exited":       set(),
}

def transition(current: str, target: str) -> str:
    if target not in ALLOWED[current]:
        raise ValueError(f"Illegal transition: {current} -> {target}")
    return target
```

A supplier that has reached `exited` or `rejected` should not be reactivated by editing its status. Re-entry should be a *new* onboarding case that references the historical record, so diligence is repeated against current conditions.

#### Industry-Specific Regimes

| Sector | Typical Supplier Control Elements |
| --- | --- |
| Automotive | IATF 16949 expectations, APQP and PPAP, customer-specific requirements, sub-supplier change control |
| Aerospace and defense | AS9100-family quality systems, First Article Inspection, counterfeit-part prevention, export-control screening |
| Medical devices | ISO 13485 supplier evaluation and purchasing controls, quality agreements, change notification |
| Pharmaceuticals | GMP supplier qualification, quality agreements, audit programs for materials and contract manufacturers |
| Food and beverage | Recognized food-safety certification schemes, supplier verification programs, traceability |
| Electronics | Restricted-substance compliance (for example RoHS and REACH), conflict minerals reporting, counterfeit component controls, authorized-source purchasing |

Specific regulatory obligations vary by jurisdiction and change over time, so compliance teams should confirm current requirements.

#### Onboarding KPIs

| KPI | Definition |
| --- | --- |
| Onboarding cycle time | $T_{onb} = t_{go\text{-}live} - t_{registration}$, reported by track |
| First-pass completeness | $\dfrac{N_{\text{complete first submission}}}{N_{\text{submitted}}}$ |
| Time to first PO | Days from approval to first released purchase order |
| Early-life quality | Defect rate or PPM during hypercare versus mature-supplier baseline |
| Post-approval compliance findings | Issues discovered after approval that earlier diligence should have caught |
| Master data accuracy | Share of records requiring correction within 90 days |

#### Common Onboarding Pitfalls

- Treating onboarding as a purchasing-only task, leaving quality, finance, legal, and compliance as late reviewers.
- Applying one uniform process to every supplier, which leaves critical suppliers under-examined and low-risk suppliers over-burdened.
- Creating master records before screening completes, which allows purchase orders or payments to precede approval.
- Skipping independent bank-detail verification.
- Negotiating exit and transition terms only after dependence is established.
- Mapping only Tier 1 and assuming upstream risk is the supplier's problem.
- Failing to link the supplier to specific items, so the approved list does not reflect real, usable alternatives.

### Exit

#### Exit as an Architectural Event

Exiting a supplier changes the shape of the supply base. Source counts drop, shares shift, concentration rises, and sub-tier relationships may be orphaned or must be re-routed. Exit planning therefore combines commercial, operational, legal, and architectural analysis. An exit that is "successful" at the contract level can still leave the network more fragile if it removes a needed source without a qualified replacement.

#### Exit Triggers and Types

| Exit Type | Typical Triggers | Characteristics |
| --- | --- | --- |
| Performance-driven | Persistent quality, delivery, or responsiveness failure after corrective action | Planned; usually preceded by watchlist and development attempts |
| Strategic or rationalization | Supplier base consolidation, category strategy change, tail-spend reduction | Planned; economic and risk trade-offs analyzed; volume reallocated |
| Lifecycle or obsolescence | Product end-of-life, technology change, part discontinuation | Planned; last-time buy and warranty-tail considerations dominate |
| Contract expiry (non-renewal) | Term ends; re-bid selects another source | Planned; timing aligned to contract calendar |
| Financial distress or insolvency | Liquidity crisis, insolvency filing, loss of key customers | Often urgent; focus on securing inventory, tooling, data |
| Compliance or ethics | Sanctions, forced-labor findings, corruption, severe safety violations | May be immediate; legal review mandatory |
| Geopolitical or regulatory | Tariffs, trade restrictions, regional instability | Mixed urgency; may favor regionalization or re-shoring |
| Ownership change | Acquisition by a competitor or by a party failing screening | Triggered by change-of-control provisions |

#### Exit Decision Framework

Exit should be the *result* of a decision process, not an impulse reaction. A defensible process asks, in order:

1. **What is the root cause?** Is the problem systemic or fixable?
2. **Can it be corrected or developed?** Consider corrective actions, supplier development, or a joint improvement program with measurable milestones.
3. **What is the cost and risk of exit?** Quantify the transition costs and the risk of disruption.
4. **What are the alternatives?** Existing qualified sources, new sources, insourcing, or design change.
5. **What does the architecture look like afterward?** Concentration, geography, and sub-tier exposure.

**Exit economics.** A simple model aggregates one-time exit costs:

$$C_{exit} = C_{requal} + C_{tool} + C_{inv} + C_{disrupt} + C_{legal} + C_{premium}$$

where $C_{requal}$ covers qualification and validation of replacement sources, $C_{tool}$ covers tooling transfer or re-creation, $C_{inv}$ covers bridge inventory and last-time-buy carrying costs, $C_{disrupt}$ is expected disruption cost, $C_{legal}$ covers legal and settlement costs, and $C_{premium}$ covers temporary price premiums from the replacement source.

An exit is economically supported when the discounted stream of benefits exceeds its costs:

$$NPV = \sum_{t=1}^{T} \frac{\Delta_t}{(1+r)^t} - C_{exit}$$

Here $\Delta_t$ is the net annual benefit in year $t$ (cost savings plus risk-adjusted avoided losses), $r$ is the discount rate, and $T$ is the evaluation horizon. Some exits are mandatory (for example sanctions) and are not decided by NPV.

**Concentration impact.** The Herfindahl-Hirschman Index (HHI) of supplier shares for an item or category is a compact measure of concentration:

$$HHI = \sum_{j=1}^{m} s_j^2$$

where $s_j$ is supplier $j$'s share of volume in percent and $m$ is the number of suppliers.

**Example:** Three suppliers hold 50%, 30%, and 20% of a category, so $HHI = 2500 + 900 + 400 = 3800$. If the 20% supplier exits and its volume is redistributed proportionally, the remaining shares become 62.5% and 37.5%, giving $HHI = 3906.25 + 1406.25 = 5312.5$. Concentration rises materially, which indicates that onboarding a replacement source may be needed to preserve redundancy rather than relying only on the incumbents.

#### Contractual Foundations for Exit

Exit goes smoothly when the necessary rights were negotiated at onboarding:

| Provision | Purpose |
| --- | --- |
| Termination for convenience and for cause | Defines when and how either party may exit, with notice periods and cure rights |
| Minimum notice and wind-down supply commitment | Guarantees continued supply while the replacement is qualified |
| Transition assistance | Obliges the supplier to cooperate in knowledge transfer, documentation, and training |
| Tooling and asset ownership | Clarifies who owns tooling, fixtures, gauges, and molds, and the right to retrieve them |
| Intellectual property and data return | Governs return or destruction of drawings, specifications, process data, and confidential information |
| Consigned and buyer-owned inventory | Defines title and retrieval rights |
| Last-time-buy and end-of-life provisions | Allows final purchases to cover remaining demand |
| Warranty and liability tail | Preserves warranty, recall, and indemnity coverage after exit |
| Change-of-control and insolvency triggers | Gives early warning and termination options; enforceability of insolvency-triggered termination varies by jurisdiction and requires legal advice |
| Step-in or escrow rights | Allows continuity measures for critical services or technology |
| Survival clauses | Keeps confidentiality, audit, and indemnity obligations alive after termination |

#### Exit Playbook

```mermaid
flowchart TD
    A["Exit trigger identified"] --> B{"Severity and urgency"}
    B -->|"Emergency: sanctions, insolvency, safety"| C["Activate emergency playbook: secure inventory, tooling and data"]
    B -->|"Planned: performance, strategy, consolidation"| D["Root-cause review and development option assessed"]
    D --> E{"Recoverable?"}
    E -->|"Yes"| F["Corrective action or development plan"]
    F --> G["Return to Operate with watchlist status"]
    E -->|"No"| H["Impact analysis: sole-source parts, spend, sub-tier dependencies"]
    C --> H
    H --> I["Exit decision and approval"]
    I --> J["Qualify replacement sources in parallel"]
    I --> K["Build bridge inventory and negotiate wind-down terms"]
    J --> L["Transfer tooling, knowledge and volume in waves"]
    K --> L
    L --> M["Commercial settlement and reconciliation"]
    M --> N["Block master data, revoke access, update AVL and BOM sourcing"]
    N --> O["Post-exit review and archive"]
```

**Phase summary**

1. **Trigger and triage:** Classify the exit as planned or emergency and assemble the cross-functional team.
2. **Impact analysis:** Identify affected items, spend, sole-source exposure, open orders, owned assets at the supplier, and upstream and downstream dependencies.
3. **Decision and approval:** Document the rationale, options considered, costs, and risks, with approval aligned to criticality.
4. **Transition planning:** Build the timeline around the replacement qualification critical path, define inventory strategy, and plan tooling and knowledge transfer.
5. **Execution:** Move volume in waves, monitor quality and delivery on both sides, and keep communication disciplined.
6. **Settlement and closure:** Reconcile liabilities, close open orders, settle disputes, and obtain release documentation.
7. **Deactivation:** Block the vendor record, revoke access, update sourcing records, and archive documents.
8. **Post-exit review:** Capture lessons learned and update onboarding criteria to prevent recurrence.

#### Transition Mechanics

**Bridge inventory.** When replacement qualification takes longer than the supplier's committed supply period, a gap must be covered by inventory:

$$B = d \cdot \max(0,\; T_q - T_s)$$

where $d$ is the demand rate (units per period), $T_q$ is the time to qualify and ramp the replacement source, and $T_s$ is the period during which the exiting supplier remains contractually committed to supply. Add safety stock for demand and supply variability, and compute the buffer per item in practice, since lead times differ.

**Last-time-buy (LTB) quantity** for lifecycle exits:

$$Q_{LTB} = \sum_{t=1}^{T} \hat{d}_t + SS - I_0$$

where $\hat{d}_t$ is forecast demand in period $t$ across the support horizon $T$ (including service and warranty needs), $SS$ is safety stock, and $I_0$ is current usable inventory.

**Tooling transfer.** Inventory tooling at the supplier, verify ownership markings and documentation, inspect condition and completeness before extraction, and plan trials at the receiving supplier. Revalidate parts built on transferred tooling (for example by resubmitting part approval documentation where the industry requires it).

**Knowledge transfer.** Collect drawings, specifications, control plans, process failure mode analyses, work instructions, inspection methods, gauge definitions, and process parameters. Tacit knowledge needs on-site support, which transition-assistance clauses should enable.

**Parallel qualification.** Qualify replacement sources while the incumbent is still supplying, because dual supply during transition is the main protection against stockouts. Prioritize sole-source and long-lead items first.

**Waved volume transfer.** Move volume in staged tranches, starting with lower-risk items and holding review gates on quality and delivery before each increase.

#### Implications for Tiered Structures

- **Nominated sub-suppliers:** If the exiting Tier 1 uses a Tier 2 supplier nominated by the focal company, determine who owns the relationship, tooling, and liabilities. Often the Tier 2 supplier needs a new buyer, either the replacement Tier 1 or a direct purchasing relationship.
- **Sub-tier tooling and inventory:** Buyer-owned tooling may sit at a Tier 2 or Tier 3 site that the focal company has no direct contract with. Flow-down clauses and prior mapping determine whether it can be retrieved.
- **Cascading effects:** The exit of a Tier 1 supplier may strand sub-suppliers who depended on its volume, creating financial distress upstream that affects other customers of the same sub-tier suppliers and, indirectly, the focal company.
- **Tier restructuring option:** Exit can be an opportunity to change architecture, for example buying critical Tier 2 content directly (directed buy) to improve visibility and reduce margin stacking, at the cost of taking on more management and coordination work.
- **Sub-tier initiated exits:** A Tier 1 may drop or replace one of *its* suppliers. Change-notification clauses and approval rights for critical components ensure the focal company learns of this before it affects quality or compliance.
- **Re-mapping:** After exit, update the tier map and BOM-to-source linkages so the visible network reflects the new reality.

#### Impact Analysis

**Example: identify items that would lose their last alternative.** Syntax is PostgreSQL-style, and behavior may vary by database engine, version, and schema design.

```sql
WITH exiting AS (
  SELECT item_id
  FROM item_source
  WHERE supplier_id = :exit_supplier_id
    AND status IN ('approved', 'conditional')
),
alternatives AS (
  SELECT item_id, COUNT(*) AS alt_count
  FROM item_source
  WHERE supplier_id <> :exit_supplier_id
    AND status = 'approved'
  GROUP BY item_id
)
SELECT e.item_id,
       COALESCE(a.alt_count, 0) AS alternative_sources
FROM exiting e
LEFT JOIN alternatives a USING (item_id)
ORDER BY alternative_sources ASC, e.item_id;
```

Items returning `alternative_sources = 0` become sole-source orphans if the exit proceeds and need first priority in the transition plan.

#### Offboarding Checklist

| Workstream | Key Actions |
| --- | --- |
| Commercial | Reconcile open purchase orders; cancel or complete; settle price adjustments, rebates, and cancellation charges; clear payables and receivables; document final settlement |
| Operational | Run down or transfer inventory; confirm last shipments; retrieve consigned stock and returnable packaging; update planning parameters and source lists |
| Quality | Close open corrective actions; archive inspection and traceability records; define the warranty and complaint handling path after exit |
| Engineering | Transfer drawings and specifications; remove the supplier from AVL/AML for affected items; update BOM sourcing |
| Tooling and assets | Verify, inspect, and retrieve buyer-owned tooling; document condition; confirm ownership release or transfer |
| Legal and compliance | Confirm termination notices, release documents, confidentiality and IP return or destruction certificates; apply retention rules to records |
| IT and master data | Block the vendor record for new orders and payments (do not delete it); revoke portal, EDI, and API credentials; remove user accounts; archive supplier data |
| Finance | Stop recurring payments; reconcile accruals; confirm final invoice handling and any holdbacks |
| Relationship | Communicate clearly and professionally; preserve goodwill where future engagement is possible; record lessons learned |

**Deactivate, do not delete.** Blocked and archived master data preserves the audit trail and prevents re-creation of duplicate records. Retention periods differ by jurisdiction and record type.

#### Responsible Disengagement and Regulated Exits

When the trigger is a human-rights, labor, or environmental violation, widely used due diligence frameworks (such as the OECD guidance on responsible business conduct and the UN Guiding Principles on Business and Human Rights) treat disengagement as a *last resort* after reasonable attempts to prevent, mitigate, or remediate fail, or where impacts are severe and no mitigation is feasible. Abrupt termination can itself harm workers and communities, so the decision should weigh the consequences of leaving, document leverage attempts, and consider a phased withdrawal. Legal counsel should confirm obligations under applicable supply chain due diligence laws.

For sanctions and legally prohibited dealings, the rules are different. Transactions may need to stop immediately, with legal advice on permissible wind-down activity (for example, licensed transactions or restricted payment handling).

#### Emergency Exits

| Situation | Immediate Priorities |
| --- | --- |
| Insolvency or imminent failure | Secure inventory in transit and at the supplier; assert title to buyer-owned tooling and materials; verify the supplier's bankruptcy or insolvency status and the legal position of supply termination with counsel; consider supporting critical suppliers to continue operating if economically justified; start emergency qualification of alternatives |
| Sanctions or legal prohibition | Freeze new orders and payments as legally required; obtain legal guidance on permitted wind-down; identify affected items and prepare alternates |
| Safety or severe quality event | Quarantine affected inventory and finished goods; evaluate field actions; contain supplier production; document evidence |
| Natural disaster or site loss | Assess recovery timeline; activate alternate sources; allocate scarce supply by customer priority |

Emergency exits are far less costly when the following already exist: mapped sub-tiers, pre-qualified alternates for critical items, documented tooling ownership, and complete item-to-source data.

#### Exit KPIs

| KPI | Definition |
| --- | --- |
| Transition on-time completion | Share of exit milestones met versus plan |
| Service continuity | Fill rate or on-time-in-full performance during transition |
| Exit cost versus plan | $C_{exit}$ actual versus approved estimate |
| Orphaned item count | Items without an approved alternate at exit date (target: zero) |
| Residual access | Number of active credentials or accounts after exit date (target: zero) |
| Block latency | Days from exit effective date to vendor record block |
| Open-item closure | Unresolved financial, quality, or legal items at project close |
| Lessons-learned completion | Share of exits with documented review and updated criteria |

#### Common Exit Pitfalls

- Announcing the exit before replacement sources are qualified, which removes negotiating leverage and risks supply interruption.
- Failing to verify tooling ownership, location, and condition until the relationship has soured.
- Ignoring nominated or critical sub-tier suppliers and their dependencies.
- Deleting vendor records or documents, losing the audit trail.
- Leaving EDI links, portal accounts, or API keys active after exit.
- Paying invoices to a blocked or exited vendor because system controls were not updated.
- Treating exit as a purchasing-only event without quality, legal, finance, and planning ownership.
- Moving all volume at once instead of in staged, gated waves.
- Skipping the post-exit review, so the onboarding criteria that admitted a weak supplier remain unchanged.

### Worked Example: Planned Tier 1 Exit

All figures below are illustrative.

**Scenario:** An industrial equipment manufacturer decides to exit a Tier 1 supplier of machined housings. Persistent quality escapes continued after a formal corrective action program, and financial indicators have weakened.

- Annual spend: USD 4.8M across 120 part numbers.
- 70 part numbers already have an approved alternate, Supplier Y, in the item-source records.
- 50 part numbers need new qualification, of which 9 are sole-source.
- Two tools owned by the manufacturer sit at the exiting supplier.
- A casting foundry nominated by the manufacturer serves the exiting supplier as a Tier 2 supplier.

**Step 1, impact analysis.** The item-source query flags the 9 sole-source part numbers as having zero alternates. Sub-tier discovery confirms the nominated foundry's role. The plan assigns Supplier Y as the new buyer of the foundry's castings, which requires a new commercial arrangement.

**Step 2, timeline logic.** Replacement qualification and ramp take $T_q = 26$ weeks. The negotiated wind-down supply commitment is $T_s = 16$ weeks. Aggregate weekly demand on the at-risk sole-source items is $d = 1{,}500$ units.

$$B = d \cdot \max(0, T_q - T_s) = 1500 \times (26 - 16) = 15{,}000 \text{ units}$$

The team plans to build about 15,000 units of bridge inventory before the committed supply period ends, plus safety stock, and also tries to negotiate a longer supply commitment to shrink the gap.

| Week | Activity |
| --- | --- |
| 0 to 2 | Approval, formal notice, team assembly, exit communication plan |
| 0 to 4 | Impact analysis, tooling inventory, sub-tier mapping, legal review of termination and tooling rights |
| 2 to 26 | Parallel qualification of 50 part numbers with Supplier Y, sole-source items first |
| 4 to 16 | Bridge inventory build; tooling inspection and extraction planning |
| 8 to 20 | Staged tooling transfer, trial runs, part approval resubmission |
| 16 | Committed supply from the exiting supplier ends; volume increasingly served by Supplier Y and bridge stock |
| 26 to 30 | Final volume transfer, commercial reconciliation, settlement, release documents |
| 30 | Block vendor record, revoke access, update AVL and BOM sourcing, post-exit review |

**Step 3, architecture check.** After the exit, Supplier Y's share of this category rises sharply. The team begins onboarding a third supplier for the nine formerly sole-source items to restore redundancy, rather than accepting a new single point of failure.

### Governance and Responsibilities

An illustrative RACI (R = responsible, A = accountable, C = consulted, I = informed) that should be adapted to organizational structure:

| Activity | Category Mgmt | Supplier Quality | Legal | Finance/AP | Risk and Compliance | IT/Master Data | Planning |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Risk screening and due diligence | A | C | C | C | R | I | I |
| Quality qualification | I | A/R | I | I | C | I | C |
| Contract and flow-down terms | A/R | C | R | C | C | I | I |
| Master data and bank verification | C | I | I | A | C | R | I |
| Exit decision | A/R | R | C | C | C | I | C |
| Transition and resourcing plan | A | R | C | I | I | I | R |
| Settlement and closure | R | I | R | A | I | I | I |
| Deactivation and access removal | I | I | I | C | C | A/R | I |

High-criticality onboarding and exit decisions should also have an executive sponsor, and decisions should be recorded with rationale.

### Technology Enablers

- **Supplier relationship management and portal platforms:** Registration, document collection, questionnaires, workflow, and communication.
- **Vendor master data governance tools:** Controlled creation and change workflows, duplicate detection, and audit trails.
- **Screening and monitoring services:** Sanctions, adverse media, and ownership data with continuous monitoring.
- **Financial and risk data providers:** Credit, financial health, and event-based alerts.
- **Multi-tier visibility tools:** Sub-tier mapping and BOM-to-source linkage.
- **Contract lifecycle management:** Clause libraries, obligation tracking, and renewal and notice alerts that feed exit planning.
- **Integration layer:** EDI, API gateways, and B2B networks for supplier connectivity, with credential lifecycle management.
- **Product lifecycle and sourcing systems:** AVL/AML maintenance and BOM sourcing visibility.
- **Workflow orchestration and analytics:** Automated status transitions, SLA tracking, and KPI dashboards.

Tool capabilities and the degree of integration vary by product and implementation.

### Conclusion

Supplier onboarding and exit are the entry and exit controls of a supplier network. Onboarding should be risk-tiered, cross-functional, and aligned with sub-tier visibility, so that every active supplier is verified, contractually bound, correctly set up, and linked to specific items. Exit should be planned as an architectural change: it quantifies impact, protects continuity with parallel qualification and bridge inventory, secures tooling and data, and cleanly closes financial, legal, and system obligations. The strongest programs negotiate exit rights at onboarding, keep accurate item-to-source and tier maps, and feed the lessons from every exit back into onboarding criteria.

**Related Topics**

- Supplier Segmentation and the Kraljic Matrix
- Supplier Risk Assessment and Scoring Models
- Multi-Tier Supply Chain Visibility and Sub-Tier Mapping
- Dual and Multi-Sourcing Strategies
- Supplier Performance Management and Scorecards
- Supplier Development and Corrective Action Programs
- Supplier Base Rationalization and Consolidation
- Contract Structures: Quality Agreements, Flow-Downs, and Termination Clauses
- Vendor Master Data Governance and Payment Fraud Controls
- Responsible Sourcing and Supply Chain Due Diligence Regulation
- Business Continuity Planning and Resilience for Supplier Networks
- Tooling Ownership, Last-Time-Buy, and End-of-Life Management