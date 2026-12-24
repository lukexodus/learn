## Unauthorized Subcontracting and Hidden Tiers


### Overview and Definitions

**Subcontracting** is the transfer of part of an order (a whole production run, a single process, or a block of labour) from a contracted supplier to another party. It becomes **unauthorized** when it happens without the buyer's prior knowledge and written approval, or contrary to contract terms. A **hidden tier** is any link in the chain that the buyer does not know about, cannot identify, or cannot monitor. The two overlap but are not identical: a subcontractor can be known yet unapproved, or approved on paper yet effectively unmonitored.

A **tiered supply chain** is a network in which a buyer contracts directly with Tier 1 suppliers, who source from Tier 2 suppliers, who rely on Tier 3 and deeper suppliers, sub-contractors, labour agents, and home-based workers. Buyer visibility, leverage, and audit coverage decline with each tier, which is why hidden tiers concentrate risk.

| Term | Meaning |
| --- | --- |
| Authorized subcontracting | Declared, assessed, approved, and registered before production starts |
| Unauthorized subcontracting | Production or labour moved to an unapproved party |
| Undisclosed subcontracting | Buyer has no knowledge of the arrangement |
| Shadow or informal unit | Unregistered workshop with little or no regulatory oversight |
| Vertical subcontracting | Work passed down to a lower tier (a supplier's supplier) |
| Horizontal subcontracting | Work shared with a peer-level facility to absorb capacity |
| Labour-only subcontracting | A contractor supplies workers who work under the host's direction |
| Hidden tier | Any supply chain link outside the buyer's visibility |

**Key Points**

- Audits, certificates, and grievance channels normally cover only **declared** sites, so abuse risk concentrates in sites that are not declared.
- Unauthorized subcontracting is mostly a **system outcome** driven by buyer and supplier incentives, and not only by supplier dishonesty.
- Detection relies on **triangulating data** (capacity, materials, workforce, payments, logistics, worker reports) and not on audits alone.

### Typology of Hidden Tiers

| Type | Description | Typical sectors | Main risks |
| --- | --- | --- | --- |
| Capacity-overflow subcontracting | Entire orders or lots shifted when the supplier is overbooked | Apparel, footwear, toys, furniture | Unaudited conditions, quality and safety drift |
| Process-level subcontracting | Specialised steps (washing, printing, embroidery, plating, finishing) sent out | Apparel, electronics, metal goods | Chemical exposure, informal labour |
| Home-based piece-rate work | Work performed in homes or small shops | Garments, footwear, handicrafts | No coverage, child labour, low pay |
| Labour-only or dispatch labour | Agency or contractor supplies workers | Electronics, food processing, logistics, construction | Fee-charging, document retention, unequal pay |
| Informal or shadow workshops | Unregistered units in clusters | Garments, leather, carpets | Fire and structural hazards, no inspection |
| Related-party relocation | Production moved to a sister site under common ownership | Many sectors | Audit gap despite legal links |
| Undeclared material suppliers | Upstream suppliers of yarn, fabric, components, or minerals unknown to the buyer | Textiles, electronics, minerals | Forced labour, environmental harm |
| Seasonal labour contractors | Gangmasters or intermediaries supply farm labour | Agriculture, food | Debt bondage, coercion, wage withholding |
| Logistics and packaging subcontracting | Warehousing, packing, transport outsourced | Retail, consumer goods | Overtime, informal and agency labour |
| Digital or service outsourcing | Data labelling, content moderation, call centres outsourced to further parties | Technology, services | Precarious work, psychological harm |

### Root Causes and Drivers

#### Buyer-Side Drivers

- **Price pressure, short lead times, and order volatility:** Research on Bangladesh's apparel sector describes unrealistic lead times, price pressure, and order volatility as drivers of labour exploitation and links excess orders directly to unauthorized subcontracting. [norc](https://www.norc.org/research/library/bangladesh-apparel-industry-study-reveals-hidden-human-rights-risks-supply-chains.html)
- **Volatile relationships:** Civil society analysis points to heavy pressure for low prices and fast delivery, together with unstable buyer-supplier relationships, as a cause of rising unauthorised subcontracting. [somo](https://www.somo.nl/hidden-subcontracting-in-the-garment-industry/)
- Late order changes, split orders, and penalties for late delivery.
- Slow or burdensome approval processes, so that approving a new subcontractor takes longer than the delivery window.
- Poor demand forecasting and weak coordination between sourcing, merchandising, and sustainability teams.

#### Supplier-Side Drivers

- Peak-season capacity constraints and limited skilled labour.
- Fear of losing orders if the supplier declines volume.
- Specialised processes the supplier does not own (washing, embroidery, plating).
- Margin pressure, which makes cheaper informal units attractive.
- Weak production planning and lack of data on true capacity.

#### Systemic Drivers

- Weak or reduced labour inspection and widespread informality.
- Clustered production ecosystems with many small units.
- Lack of facility identifiers and shared registries.
- Corruption or collusion in inspection and audit processes.

**Key Points**

- **Policy paradox:** If disclosed subcontracting is punished severely, suppliers conceal it. A strict zero-tolerance rule without an approval pathway can therefore reduce visibility. [Inference] The strength of this effect varies by sector and relationship.
- Fixing hidden tiers without fixing the buyer's purchasing patterns usually moves the problem and does not remove it.

#### Capacity Gap Model

A supplier's practical monthly capacity in a sewing-based sector can be approximated as:

$$Cap = \frac{M \times T \times \eta}{SAM} \times D$$

where $M$ is machines, $T$ is minutes per machine per day, $\eta$ is line efficiency, $SAM$ is the standard allowed minutes per piece, and $D$ is working days. The commitment ratio compares total committed volume across all buyers with capacity:

$$R = \frac{V_{committed}}{Cap}$$

An $R$ well above 1 means the supplier has promised more than it can produce, so overflow must go somewhere.

**Example**

A factory has $M = 300$ machines, $T = 480$ minutes, $\eta = 0.60$, $SAM = 18$ minutes, and $D = 26$ days. Capacity is $\frac{300 \times 480 \times 0.60}{18} \times 26 = 124{,}800$ pieces per month. If total commitments are 150,000 pieces, then $R = 150000 / 124800 \approx 1.20$, so about 25,200 pieces (roughly 17% of commitments) have no declared place to be made.

### Visibility Gap Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="sans-serif" font-size="12">
<title>Declared and Hidden Tiers Beneath the Visibility Line (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Declared and Hidden Tiers Beneath the Visibility Line (svg_diagram)</text>
<rect x="0" y="40" width="760" height="120" fill="#e0f2fe" />
<rect x="0" y="160" width="760" height="260" fill="#bae6fd" />
<line x1="0" y1="160" x2="760" y2="160" stroke="#0369a1" stroke-width="2" stroke-dasharray="8,5" />
<text x="750" y="154" text-anchor="end" font-size="11" fill="#0c4a6e">Visibility line</text>
<rect x="290" y="50" width="180" height="40" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="380" y="75" text-anchor="middle" fill="#111111">Brand / Buyer</text>
<rect x="230" y="100" width="300" height="44" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="380" y="120" text-anchor="middle" fill="#111111">Declared Tier 1 Supplier</text>
<text x="380" y="136" text-anchor="middle" fill="#111111">Audited, certified, in contact with buyer</text>
<line x1="380" y1="90" x2="380" y2="98" stroke="#444444" stroke-width="2" marker-end="url(#ar)" />
<line x1="330" y1="144" x2="145" y2="185" stroke="#444444" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ar)" />
<line x1="380" y1="144" x2="380" y2="185" stroke="#444444" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ar)" />
<line x1="430" y1="144" x2="615" y2="185" stroke="#444444" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ar)" />
<rect x="40" y="188" width="210" height="52" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="145" y="210" text-anchor="middle" fill="#111111">Unauthorised sub-contractor</text>
<text x="145" y="228" text-anchor="middle" fill="#111111">(full orders)</text>
<rect x="275" y="188" width="210" height="52" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="380" y="210" text-anchor="middle" fill="#111111">Process sub-contractors</text>
<text x="380" y="228" text-anchor="middle" fill="#111111">(wash, print, embroidery)</text>
<rect x="510" y="188" width="210" height="52" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="615" y="210" text-anchor="middle" fill="#111111">Home-based piece-rate</text>
<text x="615" y="228" text-anchor="middle" fill="#111111">workers</text>
<rect x="40" y="262" width="210" height="52" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="145" y="284" text-anchor="middle" fill="#111111">Labour agents and</text>
<text x="145" y="302" text-anchor="middle" fill="#111111">dispatch labour</text>
<rect x="275" y="262" width="210" height="52" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="380" y="284" text-anchor="middle" fill="#111111">Undeclared material</text>
<text x="380" y="302" text-anchor="middle" fill="#111111">suppliers (Tier 2 and 3)</text>
<rect x="510" y="262" width="210" height="52" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="615" y="284" text-anchor="middle" fill="#111111">Informal workshops</text>
<text x="615" y="302" text-anchor="middle" fill="#111111">and shadow units</text>
<rect x="40" y="340" width="680" height="56" rx="8" fill="#ffffff" stroke="#0369a1" />
<text x="380" y="364" text-anchor="middle" fill="#111111">Typical effects below the line: no audit coverage, weak inspection,</text>
<text x="380" y="382" text-anchor="middle" fill="#111111">limited grievance access, higher exposure to abuse and unsafe conditions</text>
</svg>

### Detection and Red-Flag Indicators

No single indicator proves unauthorized subcontracting. Effective detection triangulates several independent evidence types.

| Evidence type | What to compare | Red flag |
| --- | --- | --- |
| Capacity analytics | Committed volume vs calculated capacity | Commitment ratio above 1 with no declared overflow plan |
| Productivity | Output per worker per day vs benchmark | Output implausibly high for the declared headcount |
| Material balance | Fabric or input issued vs declared finished output | Large unexplained variance in either direction |
| Utilities | Electricity, water, steam vs output | Consumption far below what the declared output would require |
| Workforce | Headcount, shift patterns, overtime, absentee rates | Low headcount for the volume, sudden overtime peaks, empty lines |
| Logistics | Gate passes, vehicle logs, delivery notes | Unmarked loading at odd hours, cut parts or semi-finished goods leaving |
| Financial | Payments to unknown entities, invoice patterns | Payments or subcontract invoices without matching approved entities |
| Product | Labels, lot codes, workmanship variation, inspection reports | Mixed factory codes, inconsistent quality between lots |
| Worker and community | Hotline, worker interviews, union and NGO reports | Mention of off-site work or unfamiliar workplaces |
| Trade and customs data | Export and shipment records | Shipments from entities not on the approved list |
| Digital traceability | Bundle-level barcodes, RFID, production tracking systems | Scan events at unregistered locations |

**Example**

A material-balance check compares fabric issued to cutting with the fabric needed for declared output, and a capacity check compares commitments with calculated capacity.

```python
def monthly_capacity(machines, minutes_per_day, efficiency, sam, days):
    return machines * minutes_per_day * efficiency / sam * days

def commitment_ratio(committed, capacity):
    return committed / capacity

def material_check(units_declared, meters_per_piece, wastage, fabric_issued):
    expected = units_declared * meters_per_piece * (1 + wastage)
    variance = (fabric_issued - expected) / expected
    supported_units = fabric_issued / (meters_per_piece * (1 + wastage))
    return expected, variance, supported_units

cap = monthly_capacity(300, 480, 0.60, 18, 26)
print("capacity:", round(cap))
print("commitment ratio:", f"{commitment_ratio(150000, cap):.2f}")

exp, var, supported = material_check(40000, 1.2, 0.08, 45000)
print("expected fabric (m):", round(exp, 1))
print("variance:", round(var, 3))
print("units supported by fabric issued:", round(supported))
```

**Output**

```text
capacity: 124800
commitment ratio: 1.20
expected fabric (m): 51840.0
variance: -0.132
units supported by fabric issued: 34722
```

A negative material variance means the declared 40,000 units cannot be explained by the fabric issued, so either output was inflated or material came from another source. A large positive variance means material left the declared site without matching output, which can indicate cut parts sent elsewhere. Real analysis must account for returns, sampling, defects, and multiple styles, so thresholds need calibration.

**Key Points**

- Behavior of these checks varies by sector. Garments, electronics, and food processing need different reconciliation logic.
- Independent data sources (utilities, logistics, payments) are harder for a supplier to fabricate consistently than a single set of production records.
- Worker reports are often the earliest signal, which links detection to functioning worker voice channels.

### Prevention Architecture

#### Contractual Controls

| Clause | Purpose |
| --- | --- |
| Prohibition of subcontracting without prior written approval | Establishes the rule |
| Full disclosure of production units and outsourced processes | Creates visibility |
| Flow-down of the buyer's code of conduct to all sub-tiers | Extends standards |
| Access and audit rights for sub-tier sites | Enables verification |
| Cooperation with investigations and records access | Supports detection |
| Approved-subcontractor list with change notification | Keeps registry current |
| Proportionate remedies (warning, probation, order suspension, termination as last resort) | Gives graduated enforcement |
| Cost responsibility for remediation, shared where buyer practices contributed | Avoids incentive to hide |

Published buyer procedures show how escalation can be structured. One retailer's procedure issues a warning letter for unauthorised subcontracting that remains valid for 12 months and affects the supplier's performance score. [cottonongroup](https://cottonongroup.com.au/wp-content/uploads/2026/03/Supplier-Unauthorised-Subcontracting-Management.pdf)

#### Authorized Subcontracting Pathway

A realistic approval pathway is a key control, because a rule with no workable route to compliance pushes subcontracting underground. A typical pathway:

1. Supplier requests approval, stating process, volume, and reason (capacity or specialist skill).
2. Buyer checks the supplier's capacity data and risk profile.
3. The proposed subcontractor undergoes legal registration checks and an assessment (audit, self-assessment with verification, or accepted third-party report).
4. Approval is granted with conditions, such as a defined volume cap and monitoring plan.
5. The subcontractor is added to the facility registry and linked to purchase orders.
6. Approval is reviewed periodically, and re-approval depends on performance.

#### Operational and Commercial Controls

- Capacity-aware order placement (planning against calculated capacity, not only supplier promises).
- Stable forecasts, realistic lead times, and limits on late changes.
- Order-split rules that require buyer visibility when volume is shared.
- Fair pricing that covers compliant production costs.
- Joint contingency planning for peaks, such as pre-approved overflow partners.
- An **amnesty or disclosure window**, in which suppliers declare existing unauthorized arrangements and enter the approval pathway without penalty. [Inference] This tends to increase disclosure, though results depend on trust and follow-through.

#### Technical and Data Controls

A facility registry gives each site a persistent identifier and links it to orders. Open facility databases and standard location identifiers can support matching, though quality varies.

**Example**

```json
{
  "facility_id": "FAC-004217",
  "legal_entity": "Example Garments Ltd",
  "address": "Industrial Zone, Example City",
  "geo": {"lat": 0.0, "lon": 0.0},
  "tier": 2,
  "role": "process_subcontractor",
  "process": "embroidery",
  "parent_supplier_id": "FAC-001033",
  "status": "approved_with_conditions",
  "volume_cap_units_per_month": 20000,
  "workforce_declared": 85,
  "last_assessment": "2026-06-14",
  "linked_purchase_orders": ["PO-77281", "PO-77304"]
}
```

Status values such as `declared`, `pending_assessment`, `approved`, `approved_with_conditions`, `suspended`, and `delisted` allow reporting on disclosure and approval rates.

### Investigation and Response Protocol

```mermaid
flowchart TD
    A["Signal: capacity anomaly, worker report, record mismatch"] --> B["Verify discreetly and document evidence"]
    B --> C{"Unauthorised unit confirmed?"}
    C -->|No| D["Close signal and record rationale"]
    C -->|Yes| E["Immediate worker safety and rights screening"]
    E --> F{"Severe risk present?"}
    F -->|Yes| G["Stop work at unit, protect workers, escalate to senior management"]
    F -->|No| H["Require disclosure and onboarding assessment"]
    G --> I["Remedy for affected workers"]
    H --> J{"Unit can meet standards?"}
    J -->|Yes| K["Approve with corrective plan and monitoring"]
    J -->|No| L["Phase out with responsible exit plan"]
    I --> M["Root-cause analysis: orders, lead times, capacity"]
    K --> M
    L --> M
    M --> N["Supplier accountability and scorecard update"]
    N --> O["Update controls and share learning"]
```

| Finding level | Example | Typical response |
| --- | --- | --- |
| Low risk | Undeclared process subcontractor with compliant conditions | Bring into approval pathway, record warning |
| Moderate risk | Undeclared unit with correctable violations (hours, wages, safety gaps) | Corrective action plan, volume restrictions, verification |
| Severe risk | Child labour, forced labour indicators, imminent danger | Immediate stop of work at the unit, worker protection, remedy, executive escalation, supplier sanctions |
| Systemic | Repeated concealment by a supplier | Probation, order reduction, structured exit with notice |

**Key Points**

- The first question is the safety and rights of the workers at the hidden site, and not punishment of the supplier.
- Abrupt disengagement can worsen conditions for workers, so responsible exit planning (notice, remediation, alternative employment where possible) is preferred when exit is necessary.
- Root-cause analysis must include the buyer's own order patterns, otherwise the pattern repeats.
- Decisions about shipped goods may involve legal, customs, and reputational considerations and should involve legal counsel.

### Metrics and Measurement

| Indicator | Definition | Interpretation |
| --- | --- | --- |
| Sub-tier mapping coverage | Share of purchase volume with fully mapped sub-tiers | Visibility progress |
| Approved sub-tier share | $A = V_{approved\ sub} / V_{sub\ total}$ | High share means subcontracting is mostly authorised |
| Unauthorized incidence rate | $I = N_{unauth} / N_{checked}$ | Frequency among sites checked |
| Commitment ratio | $R = V_{committed} / Cap$ | Overbooking risk |
| Time to detect and time to respond | Days from signal to confirmation, and to action | Responsiveness |
| Order volatility | $CV = \sigma / \mu$ of monthly order volumes | Buyer-driven instability |
| Lead-time adequacy | Share of orders meeting standard lead times | Pressure indicator |
| Remedy completion | Share of confirmed cases with worker-level remedy delivered | Outcome quality |

**Example**

Monthly orders to a supplier are 80, 120, 60, and 140 (thousand units). The mean is 100 and the population variance is $\frac{(-20)^2 + 20^2 + (-40)^2 + 40^2}{4} = 1000$, so $\sigma \approx 31.6$ and $CV \approx 0.32$. A high coefficient of variation indicates unstable demand, which raises the incentive to subcontract at peaks.

A rising disclosure rate can reflect improved trust and detection, and not an increase in subcontracting, so trends should be read alongside how detection effort changed. [Inference] This is a common interpretive caution and not a universal rule.

### Regulatory and Normative Context

- **UN Guiding Principles and OECD guidance:** Companies are expected to identify and address adverse impacts they cause, contribute to, or that are directly linked to their operations through business relationships, including indirect ones. Risk-based prioritisation is permitted, but hidden tiers do not remove the responsibility to look for severe risk.
- **EU Corporate Sustainability Due Diligence Directive:** It covers a company's chain of activities, which includes subcontracting. As amended, it applies from 26 July 2029 to companies with 5,000+ employees and €1.5bn turnover. Scope for indirect partners was revised in the amendments, so the consolidated text and national law should be checked. [speakup](https://www.speakup.com/regulations/what-is-the-csddd-corporate-sustainability-due-diligence-directive)
- **German Supply Chain Due Diligence Act:** It requires risk analysis focused on direct suppliers, with obligations for indirect suppliers triggered by substantiated knowledge. [Unverified] The statute has been subject to reform proposals, so verify its current form.
- **Labour supply chain liability:** UK right-to-work changes are described as extending civil-penalty exposure up the supply chain, so that businesses may be exposed even without a direct contract with the worker's employer. Commentary lists contractual controls on further subcontracting and audit rights among expected provisions. These changes concern immigration compliance and not human rights due diligence as such, and sources differ on status and details, so verify current law. [mishcon](https://www.mishcon.com/news/uk-right-to-work-checks-what-changes-on-1-october-2026?publication=7694)[paragonlaw](https://www.paragonlaw.co.uk/resources/right-to-work-changes-2026-employers-guide)
- **Enforcement trends:** Italian court cases have investigated labour exploitation buried in subcontracting networks, including the caporalato system of intermediary labour. [unibo](https://zonemoda.unibo.it/?p=14934)
- **Transparency commitments:** Some brands publish facility lists (for example under the Transparency Pledge), and shared facility databases help detect when an unfamiliar site appears in a chain.

Regulatory details vary by jurisdiction and change frequently, so this is a reference orientation and not legal advice.

### Tier-Specific Strategies

| Tier or segment | Visibility approach | Controls |
| --- | --- | --- |
| Tier 1 (assembly, cut-and-sew, contract manufacturing) | Facility registry, capacity analytics, unannounced and semi-announced checks | Subcontracting clause, PO-to-site linkage, approval pathway |
| Process subcontractors (wash, print, plating) | Mandatory disclosure of outsourced processes | Approved list, chemical and safety assessment |
| Tier 2 and 3 (fabric, yarn, components) | Supplier mapping questionnaires, material traceability, shipment data | Flow-down requirements, collaborative audits, sector initiatives |
| Raw materials and primary production | Commodity traceability, certification, community engagement | Origin verification, labour contractor due diligence |
| Labour intermediaries | Agency registry, licence checks, recruitment fee monitoring | Direct worker contact, fee repayment verification |
| Home-based work | Piece-rate registration schemes, community and NGO partnerships | Mapping through local organisations, fair piece rates |
| Services and logistics | Contract flow-down, site access, identity checks | Subcontracting consent and audit rights |

Sector examples:

- **Apparel:** Capacity analytics, bundle-level tracking, process subcontracting disclosure.
- **Electronics:** Contract-manufacturer sub-tier disclosure and labour agency control.
- **Food and agriculture:** Gangmaster or labour contractor licensing, farm-level worker voice.
- **Construction:** Control of labour-only subcontractors and site-level identity verification.

### Implementation Roadmap

1. **Baseline risk assessment:** Identify sectors, countries, and suppliers where subcontracting pressure is highest.
2. **Build a facility registry:** Assign persistent identifiers and link purchase orders to named sites.
3. **Set the rules:** Contract clauses, approval pathway, escalation matrix, amnesty window.
4. **Add capacity and material analytics:** Run commitment-ratio and reconciliation checks for priority suppliers.
5. **Fix commercial drivers:** Review lead times, order stability, and pricing, with merchandising and sourcing leadership accountable.
6. **Strengthen verification:** Unannounced visits, worker interviews, logistics checks, data triangulation.
7. **Open worker channels:** Ensure workers at any tier can report off-site work or unfamiliar workplaces.
8. **Respond and remediate:** Apply the investigation protocol and track worker-level remedy.
9. **Collaborate:** Share facility data and lessons with other buyers and sector initiatives, subject to competition and data-protection rules.
10. **Report and improve:** Track metrics, publish performance, and revise controls.

### Common Pitfalls

- Treating a strict prohibition as sufficient without a workable approval pathway
- Punishing disclosure harshly, which incentivises concealment
- Auditing only the declared site and assuming it represents the order's true path
- Ignoring the buyer's own order volatility, late changes, and price pressure
- Relying on supplier self-declarations without independent data
- Failing to link purchase orders to specific facilities
- Cutting orders immediately on discovery, leaving workers without remedy
- Overlooking upstream material and labour-agent tiers while focusing on final assembly
- Using one set of capacity assumptions across different products and processes
- Treating subcontractor approval as a one-time event and not a periodic review

**Conclusion**

Unauthorized subcontracting and hidden tiers are where visibility, audits, and grievance channels are weakest, and where severe abuses are most likely to persist. They arise largely from the combination of buyer pressure, supplier capacity limits, and weak enforcement. Effective programmes pair clear rules with a workable approval pathway, detect anomalies through capacity, material, workforce, logistics, and financial data, protect workers first when hidden sites are found, and correct the commercial practices that created the incentive. No single control is sufficient, so layered visibility, responsible purchasing, and worker voice work together.

**Related Topics**

- Supply Chain Mapping and Sub-Tier Visibility
- Social Audits and Their Limitations
- Worker Voice and Grievance Mechanisms
- Responsible Purchasing Practices and Lead-Time Management
- Facility Registries, Identifiers, and Shared Supplier Databases
- Capacity Planning and Order Allocation Analytics
- Responsible Recruitment and Labour Broker Due Diligence
- Home-Based Work and Informal Economy Due Diligence
- Responsible Disengagement and Exit Policies
- Traceability Technologies and Product-Level Verification
- Collaborative Due Diligence and Pre-Competitive Data Sharing