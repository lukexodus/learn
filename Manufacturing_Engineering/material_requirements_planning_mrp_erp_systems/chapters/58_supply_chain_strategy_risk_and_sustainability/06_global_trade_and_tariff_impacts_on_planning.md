## Global Trade and Tariff Impacts on Planning


### Conceptual Foundations

Global trade and tariff considerations introduce landed-cost and regulatory-compliance variables into MRP/ERP planning that extend beyond the domestic net-requirements calculation. Where standard MRP logic optimizes sourcing on unit cost, lead time, and lot-sizing, cross-border sourcing requires the planning engine to account for duties, tariffs, customs clearance time, trade-agreement eligibility, and country-of-origin rules, all of which can materially change both the true cost and the effective lead time of a sourced item.

This matters structurally because a component's nominal purchase price on a vendor quote is frequently not its true cost to the business; landed cost — purchase price plus freight, insurance, duty, and customs handling — is the figure that should drive sourcing decisions, and tariff volatility can shift that figure significantly between planning cycles.

### Landed Cost Components

**Key Points**

- **FOB/EXW price**: The base vendor-quoted unit price, exclusive of shipping and duty.
- **Freight and insurance**: Transport cost from origin to destination port/facility, which varies by Incoterm (EXW, FOB, CIF, DDP) and determines which party bears risk and cost at each leg.
- **Customs duty/tariff**: A percentage or fixed rate applied based on the item's Harmonized System (HS) classification code and country of origin.
- **Customs brokerage and handling fees**: Administrative costs for clearance, often flat or volume-based.
- **Value-added tax (VAT) / import tax**: Applied in many jurisdictions on the customs value, though frequently recoverable and thus distinct from a true cost addition in some accounting treatments. [Inference — recoverability depends on jurisdiction and the buyer's tax registration status, so it should not be assumed uniformly for landed-cost sourcing comparisons.]

The landed cost formula is commonly expressed as:

$$LC = P_{unit} + F + I + (P_{unit} \times t) + H$$

Where $P_{unit}$ is unit purchase price, $F$ is freight cost allocated per unit, $I$ is insurance per unit, $t$ is the applicable tariff rate, and $H$ is per-unit handling/brokerage cost.

### Example Calculation

A component is quoted at $40 FOB from an overseas supplier, with the following landed cost inputs:

- Freight allocated: $3.50/unit
- Insurance: $0.40/unit
- Applicable tariff rate: 15% (based on HS classification and country of origin)
- Brokerage/handling: $1.10/unit

$$LC = 40 + 3.50 + 0.40 + (40 \times 0.15) + 1.10 = 40 + 3.50 + 0.40 + 6.00 + 1.10 = 51.00$$

Compared against a domestic alternative quoted at $47 with no tariff exposure and $1.20 freight (landed cost $48.20), the domestic source is the lower-total-cost option despite the higher base unit price — a comparison that a naive cost-only sourcing rule (evaluating only $P_{unit}$) would get wrong.

### Data Model Extensions

**Item Master Extensions**

| Field | Purpose |
| --- | --- |
| `hs_code` | Harmonized System classification, determines applicable tariff schedule |
| `country_of_origin` | Required for duty calculation and trade-agreement eligibility (not necessarily the shipping origin) |
| `preferential_trade_eligible` | Flag for FTA (Free Trade Agreement) qualification, e.g., USMCA, EU-Mercosur |

**Vendor/Source Master Extensions**

| Field | Purpose |
| --- | --- |
| `incoterm` | Determines cost/risk transfer point (EXW, FOB, CIF, DDP, etc.) |
| `customs_clearance_lead_time` | Additional planning lead time buffer for border clearance |
| `tariff_schedule_ref` | Link to applicable duty rate table, versioned by effective date |

**Landed Cost Engine**

A dedicated calculation layer, often a sub-ledger similar in architecture to the carbon emissions ledger, that computes and posts landed cost components at goods-receipt time, reconciling estimated (planning-time) landed cost against actual (post-clearance) landed cost.

### Tariff Classification and Trade Agreement Logic

===MERMAID_DIAGRAM===

flowchart TD

A[Item Master: HS Code + Country of Origin] --> B{Trade Agreement Eligible?}

B -->|Yes: e.g., USMCA/FTA| C[Apply Preferential/Reduced Tariff Rate]

B -->|No| D[Apply Standard/MFN Tariff Rate]

C --> E[Landed Cost Calculation]

D --> E

E --> F{Anti-Dumping/Countervailing Duty Applicable?}

F -->|Yes| G[Add AD/CVD Surcharge]

F -->|No| H[Final Landed Cost]

G --> H

H --> I[Sourcing Decision in MRP Planning Run]



```
**Key Points**
- **HS Code classification**: An internationally standardized 6-digit commodity code (extended nationally to 8–10 digits), which is the primary driver of applicable duty rate; misclassification is a common compliance risk and source of duty overpayment or underpayment.
- **Rules of origin**: Trade agreements require goods to meet specific origin criteria (e.g., minimum regional value content, tariff-shift rules) to qualify for preferential rates; origin is not simply "where it was shipped from" but often depends on where substantial transformation occurred, which can require BOM-level component origin tracing for complex assemblies.
- **Anti-dumping and countervailing duties (AD/CVD)**: Additional punitive tariffs applied to specific product/country combinations found to be unfairly subsidized or dumped below fair market value; these are typically product- and country-specific and change based on periodic trade investigations, requiring frequent tariff schedule updates.

### MRP Sourcing Impact

Tariff exposure introduces a decision variable into supplier/source selection during the planning run, analogous to the carbon-weighted sourcing logic discussed for sustainable sourcing:

**Key Points**
- **Dual/multi-sourcing across tariff jurisdictions**: Maintaining approved sources in multiple countries allows MRP to dynamically re-rank sourcing preference as tariff rates change, rather than being locked into a single-country supply base.
- **Tariff engineering**: [Speculation] Some organizations adjust product design, assembly location, or component sourcing specifically to achieve a more favorable HS classification or country-of-origin qualification; this is a legitimate trade-compliance strategy in some contexts but requires legal/customs expertise to execute correctly, and specifics vary significantly by jurisdiction and product category.
- **Buffer/safety stock adjustment**: Extended customs clearance lead times and the risk of sudden tariff changes are commonly addressed by increasing safety stock or safety lead time on affected items, effectively treating trade-policy volatility as a supply risk factor within standard safety stock formulas.
- **Bonded warehousing / Foreign Trade Zones (FTZs)**: Allow duty payment deferral until goods leave the zone for domestic consumption, which some ERP systems model via a distinct inventory location type with its own duty-liability posting rules.

### Total Landed Cost vs. Net Requirements Interaction

Net requirements calculation itself remains unchanged by tariffs (tariffs do not alter quantity needed), but tariffs affect two adjacent planning parameters:

$$Effective\ Lead\ Time = Supplier\ Lead\ Time + Customs\ Clearance\ Buffer$$

$$Sourcing\ Rank = f(Landed\ Cost, Effective\ Lead\ Time, Risk\ Score)$$

Where the sourcing rank function determines which approved source the planning engine selects when multiple valid sources exist for an item, typically evaluated during the source-list resolution step that precedes planned order generation.

### Regulatory and Compliance Frameworks

| Framework/Body | Relevance |
|---|---|
| World Customs Organization (WCO) Harmonized System | Basis for HS code classification globally |
| WTO Agreement on Rules of Origin | Governs origin determination principles |
| USMCA / EU FTAs / RCEP | Regional trade agreements affecting preferential tariff eligibility |
| Section 301 / Section 232 (US) | Examples of unilateral tariff actions requiring frequent tariff schedule updates in ERP systems |
| Automated Commercial Environment (ACE) | US Customs and Border Protection's electronic filing system, often integrated via EDI/API from ERP for customs declarations |

### Scenario Planning and Volatility Response

Because tariff policy can change with limited notice, mature planning processes incorporate scenario/what-if capability distinct from standard MRP:

**Key Points**
- **What-if simulation**: Running parallel MRP simulations under alternate tariff-rate assumptions to evaluate sourcing resilience before a policy change takes effect, rather than reacting only after the change is posted to the tariff schedule.
- **Effective-dated tariff tables**: Tariff rate records require start/end effective dates so historical transactions remain auditable against the rate in force at time of import, and future-dated rate changes can be loaded in advance for known scheduled changes (e.g., FTA phase-in schedules).
- **Exception messaging**: Planning exception reports can flag open purchase orders or planned orders affected by a newly announced tariff change, prompting manual review of sourcing decisions already in flight.

### Implementation Considerations

**Key Points**
- Maintain HS codes and country-of-origin at the item level with version history, since reclassification can occur and retroactive misclassification carries compliance and financial audit risk.
- Separate estimated (planning-time) landed cost from actual (post-clearance) landed cost as distinct fields, reconciling variance at goods receipt rather than assuming the planning estimate is final.
- Model customs clearance time as an explicit lead-time component rather than folding it into a single opaque supplier lead time, so that clearance delays are diagnosable separately from carrier transit delays.
- Version tariff rate tables by effective date and maintain an audit trail of rate changes, given the frequency with which unilateral tariff actions and trade agreement adjustments occur.

**Related Topics**
- Sustainable Sourcing and Carbon Footprint Tracking
- Incoterms and International Shipping Risk Allocation
- Multi-Echelon Safety Stock Planning Under Supply Uncertainty
- Bonded Warehousing and Foreign Trade Zone Inventory Management
- Supplier Risk Scoring and Approved Vendor List Governance
- Scenario-Based and What-If MRP Simulation


```