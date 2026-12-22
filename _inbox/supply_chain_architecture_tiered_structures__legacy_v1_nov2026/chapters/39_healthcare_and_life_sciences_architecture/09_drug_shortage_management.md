## Drug Shortage Management


### Overview and Scope

Drug shortage management is the set of practices by which manufacturers, distributors, providers, and regulators detect, assess, respond to, and recover from supply interruptions of medicines. It covers early-warning analytics, clinical risk assessment, sourcing alternatives, conservation, fair allocation, communication, and long-term resilience.

#### Definitions

Terms are used inconsistently across sources, so precise definitions matter for data models and reporting.

| Term | Working Definition |
| --- | --- |
| Shortage (regulatory) | A period when demand or projected demand for a drug exceeds its supply. The US Food and Drug Administration (FDA) uses this demand-versus-supply framing, and other regulators use similar ones. |
| Shortage (practice) | A supply issue that forces a pharmacy to change how it prepares or dispenses a product, or forces prescribers to use an alternative. The American Society of Health-System Pharmacists (ASHP) uses this operational framing, which counts more events than the regulatory one. |
| Backorder | A temporary inability to fill an order, which may resolve in days. It is not always a shortage. |
| Allocation | A supplier limiting the quantity each customer may buy, usually based on historical purchases. |
| Stockout | Zero usable inventory at a given node at a given time. |
| Discontinuation | Permanent withdrawal of a product from the market by its manufacturer. |
| Critical medicine | A medicine whose absence causes serious harm and for which alternatives are limited or absent. Regulators and health systems maintain their own lists. |

#### Tiered Structure Context

In a **tiered supply chain structure**, the focal firm is usually the finished-dose manufacturer (the marketing authorization holder). Tier 1 suppliers sell directly to it (active pharmaceutical ingredient (API) makers, container-closure suppliers, contract fill-finish sites), Tier 2 sell to Tier 1 (intermediates, excipients, glass, stoppers), and Tier 3 and beyond supply starting materials and solvents. Downstream, product moves through wholesalers (distributors that hold inventory and deliver to many sites) and group purchasing organizations (GPOs, which negotiate contract prices for members without usually handling product) to hospitals and pharmacies. For a hospital, the focal firm's "Tier 1" is its prime vendor wholesaler, and the true origin of a shortage is often three or four tiers upstream and invisible.

**Key Points**

- Most shortages originate upstream (API, sterile manufacturing, quality failures), but they are experienced downstream as clinical workarounds.
- Response is a clinical-operational discipline as much as a supply chain one. Safe substitution and fair allocation are patient safety issues.
- The same shortage looks different at each node. Manufacturers manage capacity, wholesalers manage allocation, and providers manage clinical risk.
- Regulations, lists, and program details change frequently. Verify current requirements with the relevant authority.

### Shortage Propagation Across Tiers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 430" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Shortage Propagation Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="940" height="430" fill="#ffffff" />
<text x="470" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#111">Shortage Propagation Across Tiers (svg_diagram)</text>
<rect x="20" y="50" width="135" height="100" rx="8" fill="#e8f1fb" stroke="#2b5d8a" stroke-width="2" />
<text x="88" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Tier 3</text>
<text x="88" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">Starting materials</text>
<text x="88" y="108" text-anchor="middle" font-size="11" fill="#111">Solvents, precursors,</text>
<text x="88" y="124" text-anchor="middle" font-size="11" fill="#111">excipient inputs</text>
<rect x="173" y="50" width="135" height="100" rx="8" fill="#e8f1fb" stroke="#2b5d8a" stroke-width="2" />
<text x="241" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Tier 2</text>
<text x="241" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">API makers</text>
<text x="241" y="108" text-anchor="middle" font-size="11" fill="#111">Synthesis, fermentation,</text>
<text x="241" y="124" text-anchor="middle" font-size="11" fill="#111">intermediates</text>
<rect x="326" y="50" width="135" height="100" rx="8" fill="#e8f1fb" stroke="#2b5d8a" stroke-width="2" />
<text x="394" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Tier 1</text>
<text x="394" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">Finished-dose maker</text>
<text x="394" y="108" text-anchor="middle" font-size="11" fill="#111">Formulation, fill-finish,</text>
<text x="394" y="124" text-anchor="middle" font-size="11" fill="#111">packaging, QA release</text>
<rect x="479" y="50" width="135" height="100" rx="8" fill="#fdf1e0" stroke="#a66a00" stroke-width="2" />
<text x="547" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Distribution</text>
<text x="547" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">Wholesalers, 3PLs</text>
<text x="547" y="108" text-anchor="middle" font-size="11" fill="#111">Storage, delivery,</text>
<text x="547" y="124" text-anchor="middle" font-size="11" fill="#111">contract pricing</text>
<rect x="632" y="50" width="135" height="100" rx="8" fill="#eaf6ea" stroke="#2f7a2f" stroke-width="2" />
<text x="700" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Providers</text>
<text x="700" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">Hospitals, clinics</text>
<text x="700" y="108" text-anchor="middle" font-size="11" fill="#111">Retail, specialty,</text>
<text x="700" y="124" text-anchor="middle" font-size="11" fill="#111">long-term care</text>
<rect x="785" y="50" width="135" height="100" rx="8" fill="#f3e9f7" stroke="#6b3a85" stroke-width="2" />
<text x="853" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Patients</text>
<text x="853" y="88" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">Point of dispensing</text>
<text x="853" y="108" text-anchor="middle" font-size="11" fill="#111">Inpatient, outpatient,</text>
<text x="853" y="124" text-anchor="middle" font-size="11" fill="#111">home care</text>
<line x1="155" y1="100" x2="171" y2="100" stroke="#222" stroke-width="2" marker-end="url(#sha)" />
<line x1="308" y1="100" x2="324" y2="100" stroke="#222" stroke-width="2" marker-end="url(#sha)" />
<line x1="461" y1="100" x2="477" y2="100" stroke="#222" stroke-width="2" marker-end="url(#sha)" />
<line x1="614" y1="100" x2="630" y2="100" stroke="#222" stroke-width="2" marker-end="url(#sha)" />
<line x1="767" y1="100" x2="783" y2="100" stroke="#222" stroke-width="2" marker-end="url(#sha)" />
<path d="M853,150 V178 H88 V152" fill="none" stroke="#8a4b00" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#shb)" />
<text x="470" y="196" text-anchor="middle" font-size="11" fill="#8a4b00">Orders, backorders, and precautionary buying amplify upstream (bullwhip effect)</text>
<text x="470" y="222" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Typical disruption triggers</text>
<rect x="20" y="232" width="135" height="60" rx="6" fill="#fbeaea" stroke="#a62b2b" stroke-width="1.5" />
<text x="88" y="252" text-anchor="middle" font-size="10" fill="#111">Precursor shortage,</text>
<text x="88" y="266" text-anchor="middle" font-size="10" fill="#111">export limits,</text>
<text x="88" y="280" text-anchor="middle" font-size="10" fill="#111">plant outage</text>
<rect x="173" y="232" width="135" height="60" rx="6" fill="#fbeaea" stroke="#a62b2b" stroke-width="1.5" />
<text x="241" y="252" text-anchor="middle" font-size="10" fill="#111">Single-source API,</text>
<text x="241" y="266" text-anchor="middle" font-size="10" fill="#111">site quality failure,</text>
<text x="241" y="280" text-anchor="middle" font-size="10" fill="#111">geopolitics</text>
<rect x="326" y="232" width="135" height="60" rx="6" fill="#fbeaea" stroke="#a62b2b" stroke-width="1.5" />
<text x="394" y="252" text-anchor="middle" font-size="10" fill="#111">Sterile line shutdown,</text>
<text x="394" y="266" text-anchor="middle" font-size="10" fill="#111">recall, warning letter,</text>
<text x="394" y="280" text-anchor="middle" font-size="10" fill="#111">storm damage</text>
<rect x="479" y="232" width="135" height="60" rx="6" fill="#fbeaea" stroke="#a62b2b" stroke-width="1.5" />
<text x="547" y="252" text-anchor="middle" font-size="10" fill="#111">Allocation limits,</text>
<text x="547" y="266" text-anchor="middle" font-size="10" fill="#111">gray market offers,</text>
<text x="547" y="280" text-anchor="middle" font-size="10" fill="#111">delivery gaps</text>
<rect x="632" y="232" width="135" height="60" rx="6" fill="#fbeaea" stroke="#a62b2b" stroke-width="1.5" />
<text x="700" y="252" text-anchor="middle" font-size="10" fill="#111">Stockouts, substitution</text>
<text x="700" y="266" text-anchor="middle" font-size="10" fill="#111">errors, workload,</text>
<text x="700" y="280" text-anchor="middle" font-size="10" fill="#111">price spikes</text>
<rect x="785" y="232" width="135" height="60" rx="6" fill="#fbeaea" stroke="#a62b2b" stroke-width="1.5" />
<text x="853" y="252" text-anchor="middle" font-size="10" fill="#111">Delayed therapy,</text>
<text x="853" y="266" text-anchor="middle" font-size="10" fill="#111">rationing,</text>
<text x="853" y="280" text-anchor="middle" font-size="10" fill="#111">dose changes</text>
<text x="470" y="318" text-anchor="middle" font-size="13" font-weight="bold" fill="#111">Response levers</text>
<rect x="20" y="328" width="135" height="60" rx="6" fill="#eaf6ea" stroke="#2f7a2f" stroke-width="1.5" />
<text x="88" y="348" text-anchor="middle" font-size="10" fill="#111">Multi-source inputs,</text>
<text x="88" y="362" text-anchor="middle" font-size="10" fill="#111">supplier mapping,</text>
<text x="88" y="376" text-anchor="middle" font-size="10" fill="#111">strategic reserves</text>
<rect x="173" y="328" width="135" height="60" rx="6" fill="#eaf6ea" stroke="#2f7a2f" stroke-width="1.5" />
<text x="241" y="348" text-anchor="middle" font-size="10" fill="#111">Second API source,</text>
<text x="241" y="362" text-anchor="middle" font-size="10" fill="#111">quality maturity,</text>
<text x="241" y="376" text-anchor="middle" font-size="10" fill="#111">buffer capacity</text>
<rect x="326" y="328" width="135" height="60" rx="6" fill="#eaf6ea" stroke="#2f7a2f" stroke-width="1.5" />
<text x="394" y="348" text-anchor="middle" font-size="10" fill="#111">Redundancy plan,</text>
<text x="394" y="362" text-anchor="middle" font-size="10" fill="#111">regulator notification,</text>
<text x="394" y="376" text-anchor="middle" font-size="10" fill="#111">alternate sites</text>
<rect x="479" y="328" width="135" height="60" rx="6" fill="#eaf6ea" stroke="#2f7a2f" stroke-width="1.5" />
<text x="547" y="348" text-anchor="middle" font-size="10" fill="#111">Fair allocation,</text>
<text x="547" y="362" text-anchor="middle" font-size="10" fill="#111">verified sources,</text>
<text x="547" y="376" text-anchor="middle" font-size="10" fill="#111">trading partner checks</text>
<rect x="632" y="328" width="135" height="60" rx="6" fill="#eaf6ea" stroke="#2f7a2f" stroke-width="1.5" />
<text x="700" y="348" text-anchor="middle" font-size="10" fill="#111">Shortage committee,</text>
<text x="700" y="362" text-anchor="middle" font-size="10" fill="#111">conservation,</text>
<text x="700" y="376" text-anchor="middle" font-size="10" fill="#111">therapeutic alternatives</text>
<rect x="785" y="328" width="135" height="60" rx="6" fill="#eaf6ea" stroke="#2f7a2f" stroke-width="1.5" />
<text x="853" y="348" text-anchor="middle" font-size="10" fill="#111">Clear communication,</text>
<text x="853" y="362" text-anchor="middle" font-size="10" fill="#111">equitable criteria,</text>
<text x="853" y="376" text-anchor="middle" font-size="10" fill="#111">outcome monitoring</text>
<text x="470" y="414" text-anchor="middle" font-size="11" fill="#444">Solid arrows = product flow. Dashed arrow = demand and order signal. Tiers are numbered from the finished-dose manufacturer.</text>
</svg>

### Root Causes

The FDA's 2019 report on drug shortages identified three recurring root causes: weak economic incentives to produce lower-priced mature products, a market that does not reward manufacturers for strong quality management, and logistical and regulatory hurdles that slow recovery from disruptions. The table below extends that view across tiers.

| Category | Mechanism | Typical Tier of Origin | Visible to Downstream? |
| --- | --- | --- | --- |
| Economics | Low-margin generic sterile injectables, price competition through contracts, manufacturer exits, few remaining suppliers | Tier 1 and market structure | Partly (number of labelers is visible, margin is not) |
| Manufacturing quality | Contamination, particulates, failed inspections, warning letters, consent decrees, line shutdowns | Tier 1, Tier 2 | After the fact, through recalls or regulator notices |
| Capacity and complexity | Sterile injectables need specialized fill-finish, lyophilization, and filters, so capacity is not quickly scalable | Tier 1 | Rarely |
| Concentration | A single API source or a single fill-finish site for many products, or geographic clustering | Tier 2, Tier 3 | Rarely |
| Raw material and component supply | Starting material, solvent, glass vial, stopper, or single-use filter shortages | Tier 2, Tier 3 | Rarely |
| Demand shocks | Pandemics, outbreaks, new indications, off-label surges (for example, a weight-loss use of a diabetes drug) | Demand side | Yes, through order patterns |
| Natural disasters and utilities | Hurricanes, floods, power or water loss at a plant | Any tier | Usually only after the event |
| Regulatory and policy | Controlled-substance production quotas, export restrictions, tariffs, slow approval of alternate sources | Any tier | Partly |
| Behavioral amplification | Precautionary purchasing and hoarding, which increase order variance upstream | Distribution, providers | Yes |
| Information gaps | Weak notification, limited tier visibility, and inconsistent data across sources | All tiers | Not applicable |

#### Selected Historical Events

| Event | Cause and Pathway | Lesson |
| --- | --- | --- |
| Heparin adulteration (2007–2008) | Contaminated API entered through a multi-tier supply chain | Deep-tier opacity creates safety and supply risk |
| Hurricane Maria (2017) | Damage to Puerto Rico manufacturing affected intravenous (IV) solutions and other products | Geographic concentration of critical production |
| Nitrosamine impurities in certain blood pressure medicines (from 2018) | Process-related impurities in API led to recalls and tight supply | Quality events at one API source ripple across many finished products |
| COVID-19 pandemic (2020 onward) | Demand surges for sedatives, neuromuscular blockers, and critical care drugs, plus export restrictions | Demand and trade policy can change within weeks |
| Iodinated contrast media (2022) | A lockdown at a major manufacturing site constrained supply [Unverified: confirm details] | Single-site dependence for a diagnostic essential |
| Cisplatin and carboplatin (2023) | A quality-related stop at a major producer, with limited alternate capacity; FDA allowed temporary importation of foreign-labeled products [Unverified: confirm details] | Few sources plus regulatory flexibility as a bridge |
| IV fluids after Hurricane Helene (2024) | Storm damage to a plant that supplied a large share of US IV fluids [Unverified: confirm market share and recovery timeline] | Single-site concentration for high-volume commodities |
| GLP-1 receptor agonists (2022–2025) | Demand-driven shortage, with compounding enabled while the products were listed as in shortage [Unverified: confirm resolution dates] | Shortage status carries regulatory consequences for compounding |

### Regulatory and Policy Landscape

| Domain | Mechanism (verify current text) |
| --- | --- |
| US federal notification | Section 506C of the Federal Food, Drug, and Cosmetic Act requires manufacturers of certain critical drugs to notify FDA of a permanent discontinuance or an interruption likely to cause a meaningful supply disruption, generally at least six months in advance or as soon as practicable. The CARES Act of 2020 expanded this to include APIs and added volume reporting and risk management plan provisions. [Unverified: confirm current scope and section numbers] |
| FDA tools | A public drug shortage list, expedited review and inspection for shortage products, discretion to allow temporary importation of unapproved foreign products, review of expiration-date extensions, and regulatory outreach to manufacturers |
| Controlled substances | The US Drug Enforcement Administration sets aggregate production quotas and procurement quotas, which can constrain supply of some stimulants and opioids |
| Compounding | Under sections 503A and 503B of the US federal law, compounding of products that are essentially copies of commercially available drugs is generally restricted, but is allowed for drugs on FDA's shortage list. Listing status therefore matters for pharmacies and outsourcing facilities. [Unverified: confirm current conditions] |
| Traceability | The Drug Supply Chain Security Act (DSCSA) requires trading partners to be authorized and to exchange serialized transaction data, which supports detecting suspect product when buying outside normal channels |
| EU | The European Medicines Agency and national authorities operate a shortage coordination framework under Regulation (EU) 2022/123, including a Union list of critical medicines and a European Medicines Shortages Monitoring Platform. Directive 2001/83/EC places supply continuity duties on marketing authorization holders and wholesalers. A Critical Medicines Act has been proposed. [Unverified: confirm status and dates] |
| UK | Serious shortage protocols allow pharmacists to dispense a protocol-defined alternative without a new prescription under defined conditions |
| Canada and Australia | Mandatory shortage and discontinuation reporting by manufacturers or sponsors, with public databases |
| Other countries | Reporting duties, export controls, and tender rules vary widely. Verify local rules. |

**Key Points**

- A manufacturer's duty to notify is the single most valuable early-warning input, but notification is inconsistently timed and often late.
- Regulatory flexibility (importation, expiry extension, compounding) shifts risk to the provider. Each option needs its own quality and safety assessment.
- Public shortage lists differ in scope and definition. ASHP, FDA, EMA, and national lists should be treated as complementary, not interchangeable.

### Shortage Management Lifecycle

```mermaid
flowchart TD
    A["Detect signal: supplier notice, backorder, price spike, regulator listing"] --> B["Validate and confirm with supplier, wholesaler, and databases"]
    B --> C["Assess impact: clinical criticality, inventory, alternatives, expected duration"]
    C --> D["Classify severity and assign accountable owner"]
    D --> E["Select response: alternate source, substitute, conserve, allocate"]
    E --> F["Implement: purchasing, informatics, clinical guidance, communication"]
    F --> G["Monitor inventory, usage, safety events, and supplier updates"]
    G --> H{"Supply restored?"}
    H -- "No" --> C
    H -- "Yes" --> I["Step down: rebuild stock, revert order sets and restrictions, close case"]
    I --> J["Post-event review and risk register update"]
```

| Phase | Core Activities | Typical Owner |
| --- | --- | --- |
| Detect | Monitor suppliers, wholesaler reports, regulator and ASHP lists, internal fill rates | Pharmacy purchasing, supply chain analytics |
| Validate | Confirm cause, affected National Drug Codes (NDCs), supplier estimates, and whether alternates exist | Pharmacy purchasing |
| Assess | Compute days of supply, identify patient populations, rank clinical risk | Clinical pharmacists, clinicians |
| Decide | Choose substitution, restriction, or allocation actions | Shortage committee, Pharmacy and Therapeutics (P&T) committee |
| Execute | Update order sets, dispensing cabinets, infusion pump libraries, compounding formulas, and labeling | Pharmacy informatics, operations |
| Communicate | Notify prescribers, nurses, and leadership with a single source of truth | Pharmacy leadership, communications |
| Monitor | Track inventory, errors, and exceptions daily or more often | Purchasing, medication safety |
| Recover | Rebuild buffer, revert changes, review lessons | Committee, supply chain |

### Early Warning and Detection

Signals arrive at every tier. Strong programs combine external intelligence with internal consumption data.

| Signal | Source | Interpretation |
| --- | --- | --- |
| Regulatory inspection findings, warning letters, import alerts for a supplier site | Regulator databases | Possible forthcoming production stop at a Tier 1 or Tier 2 site |
| Manufacturer notice of discontinuation or interruption | Manufacturer, regulator listing | Strongest and most direct signal |
| Increasing backorder lines or partial fills at the wholesaler | Wholesaler reports, EDI inventory and fill data | Distribution-level scarcity, possibly allocation to come |
| Lead time extension or order cancellations | Supplier portals | Upstream capacity stress |
| Price spikes from secondary sellers | Market quotes | Scarcity or arbitrage, and gray market risk |
| Competitor exits or sole-source status | Market intelligence, product listings | Single-point failure risk |
| Sudden demand growth | Internal usage and external trends | Possible demand-driven shortage |
| Disaster or geopolitical event near a known site | News, risk platforms | Potential disruption to a mapped supplier |

#### Product Fragility Indicators

A product-level fragility profile helps rank which items to protect before a shortage occurs.

| Indicator | Higher Risk When |
| --- | --- |
| Number of marketed sources (labelers) | One or two |
| API source diversity | Single API source or single country |
| Finished-dose site concentration | Few sites supply the market |
| Dosage form complexity | Sterile injectable, biologic, or lyophilized product |
| Margin and price level | Low price with thin margin |
| Regulatory inspection history of sites | Recent adverse findings |
| Demand predictability | Volatile or seasonal |
| Clinical criticality | No therapeutic alternative |

**Key Points**

- Tier visibility is limited. A hospital rarely sees API sources, but it can infer concentration from the number of labelers and from supplier-provided site disclosures.
- Many manufacturers treat site and API source data as confidential. Contract language that requires disclosure of site changes improves visibility for large buyers.
- Mapping products to ingredient-level identifiers (for example, RxNorm concepts) lets a system find alternatives across brands and NDCs.

### Impact Assessment and Severity Classification

A transparent score keeps prioritization consistent across drugs and over time. Define a weighted score over criteria rated from 1 (low concern) to 5 (high concern):

$$\text{Score} = \sum_{k} w_k\, s_k, \qquad \sum_{k} w_k = 1$$

Example criteria: clinical criticality, lack of alternatives, low days of supply, expected duration, and patient volume affected.

| Score | Level | Typical Response |
| --- | --- | --- |
| 4.0 or above | Critical | Executive escalation, allocation criteria, ethics consultation, daily review |
| 3.0 to 3.99 | High | Formal restriction or substitution protocol, P&T approval, frequent review |
| 2.0 to 2.99 | Moderate | Purchasing mitigation, targeted conservation, monitor weekly |
| Below 2.0 | Low | Monitor, communicate to affected users |

### Quantitative Models

**Days to stockout.** For initial inventory $I_0$, daily demand $D$, and daily inbound supply $S$ with $D > S$:

$$T_{out} = \frac{I_0}{D - S}$$

**Recovery time.** After supply returns at a rate $S_{new} > D$ with a backlog $B$:

$$T_{recover} = \frac{B}{S_{new} - D}$$

**Bullwhip effect.** Order variance amplification upstream can be measured as:

$$BWE = \frac{\operatorname{Var}(O)}{\operatorname{Var}(D)}$$

If downstream demand has a standard deviation of 10 units and upstream orders have a standard deviation of 25, then $BWE = 625/100 = 6.25$. A value above 1 shows amplification, and shortages commonly raise it.

**Safety stock with demand and lead-time variability**, where $z$ is the service factor, $L$ the mean lead time, $\sigma_d$ the daily demand standard deviation, $d$ the mean daily demand, and $\sigma_L$ the lead-time standard deviation:

$$SS = z\sqrt{L\,\sigma_d^2 + d^2\,\sigma_L^2}$$

**Proportional allocation within a priority tier**, where $R$ is the quantity available to the tier and $q_i$ is requester $i$'s need:

$$a_i = R\,\frac{q_i}{\sum_j q_j}$$

Manufacturers and wholesalers often use a historical-share variant, $a_i = R\,h_i/\sum_j h_j$, where $h_i$ is trailing purchases. [Inference: historical allocation can disadvantage new or fast-growing sites.]

**Example**

```python
import math

# 1. Days of supply under a supply gap
on_hand, demand, inbound = 1200, 80, 50      # vials, vials/day, vials/day
print(f"Days on hand at full demand: {on_hand / demand:.1f}")
print(f"Days to stockout with allocation: {on_hand / (demand - inbound):.1f}")
conserved = demand * (1 - 0.20)
print(f"Daily demand after 20% conservation: {conserved:.1f}")
print(f"Days to stockout with conservation: {on_hand / (conserved - inbound):.1f}")

# 2. Weighted severity score (integer weights sum to 100)
weights = {"criticality": 30, "no_alternatives": 25, "low_days_supply": 20,
           "long_duration": 15, "patient_volume": 10}

def severity(scores):
    total = sum(weights[k] * scores[k] for k in weights) / 100
    level = ("Critical" if total >= 4.0 else "High" if total >= 3.0
             else "Moderate" if total >= 2.0 else "Low")
    return total, level

drug_a = {"criticality": 5, "no_alternatives": 4, "low_days_supply": 4,
          "long_duration": 4, "patient_volume": 3}
drug_b = {"criticality": 2, "no_alternatives": 1, "low_days_supply": 2,
          "long_duration": 2, "patient_volume": 5}
for name, s in [("Drug A", drug_a), ("Drug B", drug_b)]:
    t, lvl = severity(s)
    print(f"{name}: score {t:.2f} -> {lvl}")

# 3. Strict priority across tiers, proportional within a tier
def allocate(available, requests):
    alloc, remaining = {}, available
    for tier in sorted({t for _, t, _ in requests}):
        group = [(n, q) for n, t, q in requests if t == tier]
        need = sum(q for _, q in group)
        if need <= remaining:
            for n, q in group:
                alloc[n] = q
            remaining -= need
        else:
            raw = {n: remaining * q / need for n, q in group}
            base = {n: math.floor(v) for n, v in raw.items()}
            leftover = remaining - sum(base.values())
            order = sorted(raw, key=lambda n: raw[n] - base[n], reverse=True)
            for n in order[:leftover]:
                base[n] += 1
            alloc.update(base)
            remaining = 0
    return alloc

requests = [("ICU", 1, 400), ("Oncology", 1, 300), ("Surgery", 2, 200),
            ("Cath lab", 2, 100), ("Outpatient", 3, 100)]
alloc = allocate(780, requests)
for name, tier, need in requests:
    print(f"{name}: {alloc[name]} of {need} ({alloc[name] / need:.1%})")

# 4. Safety stock and cycle stockout probability
d, sd_d, L, sd_L, z = 80, 15, 14, 5, 1.65
ss_demand_only = z * sd_d * math.sqrt(L)
ss_full = z * math.sqrt(L * sd_d**2 + d**2 * sd_L**2)
print(f"Safety stock, demand variability only: {math.ceil(ss_demand_only)} vials")
print(f"Safety stock, with lead-time variability: {math.ceil(ss_full)} vials")
stockout_prob = 1 - 0.5 * (1 + math.erf(z / math.sqrt(2)))
print(f"Cycle stockout probability at z=1.65: {stockout_prob:.2%}")

# 5. Backlog recovery
backlog, restored = 3000, 120
print(f"Days to clear backlog after supply returns: {backlog / (restored - demand):.1f}")

# 6. Buffer stock economics
buffer_days, unit_cost, carry = 30, 12.00, 0.20
buffer_units = demand * buffer_days
inventory_value = buffer_units * unit_cost
annual_carry = inventory_value * carry
premium_avoided = 14 * demand * (unit_cost * 2)   # 14 days bought at 3x price
print(f"Buffer: {buffer_units:,} vials, inventory value ${inventory_value:,.2f}")
print(f"Annual carrying cost: ${annual_carry:,.2f}")
print(f"Emergency premium avoided (14 days at 3x price): ${premium_avoided:,.2f}")
```

**Output**



```
Days on hand at full demand: 15.0
Days to stockout with allocation: 40.0
Daily demand after 20% conservation: 64.0
Days to stockout with conservation: 85.7
Drug A: score 4.20 -> Critical
Drug B: score 2.05 -> Moderate
ICU: 400 of 400 (100.0%)
Oncology: 300 of 300 (100.0%)
Surgery: 53 of 200 (26.5%)
Cath lab: 27 of 100 (27.0%)
Outpatient: 0 of 100 (0.0%)
Safety stock, demand variability only: 93 vials
Safety stock, with lead-time variability: 667 vials
Cycle stockout probability at z=1.65: 4.95%
Days to clear backlog after supply returns: 75.0
Buffer: 2,400 vials, inventory value $28,800.00
Annual carrying cost: $5,760.00
Emergency premium avoided (14 days at 3x price): $26,880.00
```

The example shows several points. A 20% conservation effort more than doubles the time to stockout (40 to about 86 days) because the gap itself shrinks. Upstream lead-time variability, which a downstream buyer cannot control, increases the required safety stock from 93 to 667 vials. Recovery takes far longer than the shortage's visible end, since backlog must be cleared. A buffer's carrying cost can be small relative to emergency premiums, although the comparison excludes clinical risk, labor, and expiry loss. All figures are illustrative.

### Manufacturer and Upstream Strategies

| Strategy | Description | Trade-off |
| --- | --- | --- |
| Multi-tier supplier mapping | Map every product to finished-dose sites, API sources, key starting materials, and container-closure suppliers | Effort and supplier confidentiality |
| Dual or multiple sourcing | Qualify at least two API sources and, where feasible, two fill-finish sites | Qualification cost, regulatory filings, and months to years of lead time [Inference] |
| Buffer inventory | Hold strategic inventory of API or finished product for critical items | Carrying cost, expiry risk |
| Capacity buffers | Maintain spare line capacity or contracted overflow capacity | Fixed cost on low-margin products |
| Redundancy risk management plan | A documented plan covering vulnerabilities, redundancy, and response, which US law now requires for certain manufacturers [Unverified: confirm scope] | Administrative load, but it institutionalizes preparedness |
| Quality management maturity | Invest in robust quality systems to avoid shutdown-causing failures; regulators have explored maturity-based programs [Unverified: confirm status] | Upfront cost, with benefit that is hard to price |
| Notification discipline | Notify regulators and customers early and with substance | Competitive and reputational sensitivity |
| Fair allocation policy | Predefined rules for allocating scarce supply, communicated before use | Needs customer trust and transparency |

### Wholesaler and Distributor Strategies

- **Allocation pass-through:** wholesalers receive manufacturer allocations and distribute them by customer history, sometimes reserving a portion for emergency or critical-use requests.
- **Order-pattern governance:** purchase limits and anti-hoarding rules reduce precautionary buying and bullwhip amplification.
- **Alternate sourcing:** sourcing from additional manufacturers, specialty distributors, or outsourcing facilities for customers with critical needs.
- **Gray market control:** third-party sellers often appear during shortages at inflated prices. Verification of trading partner licenses and serialized transaction data under the DSCSA, plus vendor vetting, limits exposure to counterfeit, diverted, or improperly stored product.
- **Data sharing:** reporting backorders, on-hand inventory, and fill rates to customers, GPOs, and regulators gives earlier warning.
- **Fairness:** consistent, documented rules protect small and rural customers, who often lack purchasing leverage. [Inference]

### Provider Strategies

#### Governance

A standing **drug shortage committee** (a subgroup or companion of the P&T committee, which governs formulary decisions) should include pharmacy leadership, purchasing, clinical pharmacists, physicians and nurses from affected areas, medication safety, informatics, supply chain, risk management, ethics, and communications. The ASHP Guidelines on Managing Drug Product Shortages describe a structured approach covering assessment, decision-making, operations, and communication.

| Severity Level | Typical Actions |
| --- | --- |
| Low | Purchasing mitigation, notice to pharmacy staff |
| Moderate | Conservation tips, preferred alternatives, dispensing adjustments |
| High | Restriction criteria, formal substitution protocols, P&T approval, EHR changes |
| Critical | Allocation criteria, ethics and executive involvement, patient-level review, regular status briefings |

#### Sourcing and Substitution Decision Flow

```mermaid
flowchart TD
    A["Shortage confirmed for product"] --> B{"Safe therapeutic alternative on formulary?"}
    B -- "Yes" --> C["P&T approves substitution; update order sets, pump libraries, and labels"]
    B -- "No" --> D{"Other approved supplier or presentation available?"}
    D -- "Yes" --> E["Purchase through authorized trading partners and verify transaction data"]
    D -- "No" --> F{"Temporary importation or compounding option available?"}
    F -- "Yes" --> G["Assess quality and labeling; issue clinician guidance; adjust scanning and pumps"]
    F -- "No" --> H["Activate conservation and allocation criteria"]
    C --> I["Monitor usage, safety events, and inventory"]
    E --> I
    G --> I
    H --> I
```

#### Operational Tactics

| Tactic | Examples | Safety Considerations |
| --- | --- | --- |
| Therapeutic substitution | Use of a different drug in the same class or an alternate formulation | Dosing differences, interaction profiles, allergies, monitoring needs |
| Conservation | Dose rounding to vial size, IV-to-oral conversion, avoiding waste, shared multi-dose vials where allowed, restricting to indications with the greatest benefit | Dose accuracy, sterility, avoiding unsafe sharing |
| Alternate presentations | Prefilled syringes, different vial strengths or bag sizes | Concentration changes cause dosing errors |
| In-house compounding or repackaging | Preparing from bulk or other presentations under pharmacy compounding standards | Sterility, stability, beyond-use dating, regulatory limits |
| 503B outsourcing or other compounded supply | Ready-to-use products from outsourcing facilities | Source qualification, labeling, availability limited to allowed circumstances |
| Temporary importation | Foreign-labeled product authorized by a regulator | Labels in other languages, different concentrations, no scannable barcodes; manufacturers usually issue a "Dear Healthcare Provider" letter with usage information |
| Expiry extension | Use of product beyond labeled date where the regulator or manufacturer provides supporting data | Use only with documented authorization |
| Mutual aid | Borrowing and lending between hospitals or health-system sites | Chain of custody, storage conditions, legal and licensing requirements |
| Inventory consolidation | Centralizing scarce stock for visibility and equitable distribution | Handling and delivery time to units |

**Medication safety considerations.** Shortage-driven change is a known source of errors, including mistaken concentrations, wrong substitution doses, mislabeled repackaged products, and bypassed barcode scanning. Controls include pre-built substitution order sets, pump library updates before go-live, pharmacist verification, tall-man lettering and distinct labeling, and staff education that is specific to the change. Safety organizations such as the Institute for Safe Medication Practices publish shortage-related error alerts.

#### Ethical Allocation

When supply cannot cover need, allocation criteria should be explicit, applied consistently, and reviewed by someone other than the treating clinician where possible. Frameworks adapted from resource allocation literature emphasize maximizing benefit, treating patients equally, rewarding instrumental value, and giving priority to the worst off. [Inference: first-come, first-served and purchasing-power-based allocation conflict with equity and should be avoided in critical shortages.] Documentation and transparent communication support legal defensibility and trust.

### Communication

- Maintain a **single source of truth** (a dashboard or intranet page) listing the shortage, current status, approved alternatives, restrictions, contacts, and last update time.
- Use plain language and role-specific messages, with different guidance for prescribers, nurses, pharmacy staff, and patient-facing teams.
- Define update cadence by severity, for example daily for critical items.
- Share information externally with GPOs, peer hospitals, and regulators to improve collective visibility.
- Preserve an audit trail of decisions and communications.

### Data and Systems Architecture

| Layer | Capabilities |
| --- | --- |
| Ingestion | Regulator and professional-society shortage lists, wholesaler backorder and fill feeds, supplier notices, internal inventory and consumption, news and risk feeds |
| Master data | Product identifiers (NDC, GTIN, RxNorm ingredient and form), supplier and site registry, alternative-product relationships, formulary status |
| Analytics | Days of supply, demand forecasting, fragility scoring, severity scoring, early-warning rules, scenario modeling |
| Workflow | Case management for shortages with owners, tasks, approvals, and audit logs |
| Clinical integration | EHR order sets and alerts, automated dispensing cabinet settings, infusion pump drug libraries, barcode scanning databases, compounding formulas |
| Procurement | ERP or purchasing system integration, approved vendor controls, trading partner verification |
| Reporting | Dashboards, regulator and partner reports, KPI tracking, post-event review |

Illustrative shortage case record (fictional values, not a standard schema):

```json
{
  "caseId": "SHORT-2026-0117",
  "status": "ACTIVE",
  "product": {
    "ingredient": "Example Antineoplastic",
    "dosageForm": "Injection solution",
    "strength": "50 mg/50 mL",
    "rxnormConcept": "000000",
    "ndcsAffected": ["12345-6789-01", "12345-6789-02"]
  },
  "cause": "Manufacturing site quality hold (Tier 1)",
  "sources": ["Manufacturer notice", "Wholesaler backorder report"],
  "inventory": { "onHandVials": 1200, "dailyUseVials": 80, "daysOfSupply": 15.0 },
  "inboundAllocationVialsPerDay": 50,
  "severity": { "score": 4.2, "level": "CRITICAL" },
  "approvedAlternatives": ["Example Alternative Injection 100 mg/10 mL"],
  "actions": [
    { "type": "SUBSTITUTION_PROTOCOL", "owner": "P&T", "status": "APPROVED" },
    { "type": "ORDER_SET_UPDATE", "owner": "Informatics", "status": "IN_PROGRESS" },
    { "type": "ALLOCATION_CRITERIA", "owner": "Shortage Committee", "status": "APPROVED" }
  ],
  "nextReview": "2026-11-16T09:00:00+08:00",
  "expectedResolution": "Unknown"
}
```

**Data design notes**

- Ingredient-level mapping is essential. NDC-level tracking misses alternate labelers and presentations.
- Regulator lists differ in scope and timing, so reconcile them rather than treating one as authoritative.
- Link shortage cases to patient safety event reports so the review can quantify error and delay outcomes.
- Machine-readable alternative relationships should carry dose-conversion rules reviewed by clinical pharmacists, not inferred automatically.

### Economics and Policy Levers

| Lever | Description | Considerations |
| --- | --- | --- |
| Contract design | Multi-source awards, volume commitments split across suppliers, shortage clauses, supply assurance terms | Higher price in exchange for resilience |
| Quality and resilience-based purchasing | Weighing supplier quality and redundancy, not only price | Needs trustworthy metrics |
| Payment adjustments | Government payments to support buffer stocks of essential medicines at hospitals [Unverified: confirm current program details] | Eligibility and scale |
| Strategic reserves | Government stockpiles of finished drugs or APIs, with proposals for an API reserve [Unverified: confirm current status] | Rotation and expiry, governance |
| Domestic or regional manufacturing incentives | Grants, tax benefits, and guaranteed demand | Capacity ramp time, cost, and the fact that raw materials and APIs may still come from elsewhere [Inference] |
| Nonprofit and collaborative manufacturing | Health systems forming generic manufacturers or pooled procurement vehicles | Scale, portfolio breadth |
| Advanced manufacturing | Continuous and modular production that can be qualified faster or sited closer to demand | Regulatory acceptance, capital cost |
| Transparency requirements | Mandated reporting of volumes, sites, and risk plans | Confidentiality and compliance burden |

### Emerging Approaches

- **Predictive analytics:** models combining inspection data, supplier concentration, price trends, and demand signals to flag at-risk products. [Speculation: accuracy and lead time vary and depend on data availability.]
- **Digital supply networks:** shared real-time visibility of inventory and orders across tiers, subject to data-sharing agreements.
- **Pooled purchasing and inventory sharing:** regional or system-wide pools that allow redistribution during local stockouts.
- **Point-of-care or distributed manufacturing:** small-scale compounding or manufacturing near hospitals for selected critical products. [Speculation: regulatory and quality constraints limit scope.]

### Risks and Failure Modes of Response

| Risk | Cause | Mitigation |
| --- | --- | --- |
| Substitution errors | Concentration or dose-conversion differences, unfamiliar products | Pre-built order sets, pump library updates, pharmacist verification, targeted education |
| Gray market exposure | Desperation buying from unvetted sellers | Authorized trading partner policy, serialized data verification, escalation approvals |
| Hoarding and amplification | Precautionary buying by many sites | Purchase limits, transparent allocation, shared inventory visibility |
| Inequitable allocation | Ad hoc decisions, purchasing-power bias | Written criteria, ethics review, equity monitoring |
| Stale information | Fragmented communication | Single source of truth with timestamps |
| Prolonged restrictions | Failure to step down after recovery | Defined exit criteria and review cadence |
| Fatigue and workload | Many concurrent shortages | Triage by severity, dedicated staffing, automation of routine tasks |
| Incomplete tier visibility | Opaque upstream sources | Contract disclosure terms, product fragility scoring, supplier diversification |

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Active shortage count | Number of products in shortage at a point in time, by severity |
| Average shortage duration | Mean time from detection to resolution |
| Days of supply on critical items | On-hand inventory divided by average daily use |
| Fill rate | Units shipped divided by units ordered |
| Single-source exposure | Share of critical products with only one qualified source |
| Premium over contract price | Extra cost paid during shortage buying |
| Labor hours on shortage management | Staff time spent per event |
| Shortage-related safety events | Errors or delays attributed to shortage response |
| Time to communicate | Time from decision to notification of affected staff |
| Allocation equity | Distribution of scarce supply versus need across units or sites |
| Recovery time | Time from supply restoration to normal inventory and removal of restrictions |

### Implementation Checklist

1. Define shortage, severity levels, and escalation paths, and charter a multidisciplinary shortage committee.
2. Map critical products to ingredient identifiers, suppliers, and known tiers of origin, and score product fragility.
3. Build early-warning feeds from regulators, wholesalers, suppliers, and internal data, with clear alert thresholds.
4. Establish severity scoring, decision templates, and approved substitution protocols for high-risk categories before a shortage occurs.
5. Set purchasing policies, including authorized trading partners, contingency vendors, and buffer stock for the most critical items.
6. Pre-plan informatics changes (order sets, pump libraries, cabinet configuration, barcode data) with testing procedures.
7. Document allocation criteria and ethics review procedures, and train leaders to apply them consistently.
8. Create communication templates, a dashboard, and an update cadence.
9. Monitor safety events and inventory daily during active shortages, and define step-down criteria.
10. Conduct a post-event review, update the risk register, and revisit supplier contracts and diversification.

**Conclusion**

Drug shortage management joins supply chain risk analytics, regulatory strategy, clinical decision-making, and medication safety. Because shortages usually originate in upstream tiers that downstream buyers cannot see, effective programs rely on early-warning data, product fragility scoring, pre-approved response protocols, fair allocation criteria, and clear communication. Durable improvement requires upstream resilience (multiple sources, quality maturity, buffer capacity) and market and policy mechanisms that reward reliability. Regulatory details, definitions, and program status vary by jurisdiction and change over time, so verify them against current authoritative sources.

**Related Topics**

- Multi-tier supply chain mapping and supplier risk scoring
- Sterile injectable manufacturing capacity and fill-finish dependencies
- Pharmaceutical quality management maturity and inspection outcomes
- Drug Supply Chain Security Act traceability and gray market controls
- Hospital pharmacy compounding, outsourcing facilities, and compounding regulation during shortages
- Pharmacy and Therapeutics committee governance and therapeutic interchange
- Ethical frameworks for scarce resource allocation
- Strategic stockpiles, reserves, and public-private supply programs
- Pooled procurement, GPO contract design, and resilience-based purchasing
- Demand forecasting and predictive analytics for supply disruptions