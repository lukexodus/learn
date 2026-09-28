## Supplier Selection Using TCO Case Study


### Overview

This case study examines a Total Cost of Ownership (TCO) analysis applied to a multi-supplier selection decision — a mid-sized industrial equipment manufacturer selecting among three qualified suppliers for a critical fastener component, rather than a binary Make-or-Buy decision. Supplier selection using TCO is distinguished from the Make-or-Buy case studies elsewhere in this curriculum because all candidates are external "Buy" options; the analytical challenge is building a structured, weighted TCO comparison across suppliers with materially different price, quality, geographic, and risk profiles, rather than comparing internal versus external production.

### Case Background

**Company profile**: A manufacturer of agricultural equipment requires 850,000 units/year of a precision fastener component used across multiple product lines.

**Decision trigger**: The current sole-source supplier has signaled a 22% price increase at contract renewal, prompting a formal competitive re-sourcing exercise rather than automatic renewal.

**Candidate suppliers**:

- **Supplier X**: The incumbent, domestic, proposing the increased price at renewal.
- **Supplier Y**: A qualified alternative domestic supplier with a lower quoted unit price but a shorter working relationship history.
- **Supplier Z**: An overseas supplier (different continent from the manufacturing facility) with the lowest quoted unit price, requiring longer lead times and additional logistics complexity.

### Step 1: Establish the Unit Price Baseline (The Naive Comparison to Avoid)

| Supplier | Quoted Unit Price | Annual Volume Cost (850,000 units) |
| --- | --- | --- |
| Supplier X (incumbent, at renewal price) | $0.92/unit | $782,000 |
| Supplier Y | $0.81/unit | $688,500 |
| Supplier Z | $0.68/unit | $578,000 |

A naive, price-only comparison would favor Supplier Z by a wide margin — exactly the analytical trap that TCO methodology exists to correct, since unit price alone excludes freight, quality risk, inventory carrying cost, and supply continuity risk that differ substantially across these three candidates.

### Step 2: Build the Full TCO Cost Structure Per Supplier

| Cost Element | Supplier X (Domestic Incumbent) | Supplier Y (Domestic Alternative) | Supplier Z (Overseas) |
| --- | --- | --- | --- |
| Unit price × volume | $782,000 | $688,500 | $578,000 |
| Freight-in | $18,500 (regional trucking) | $24,000 (slightly further distance) | $95,000 (ocean freight plus inland transport) |
| Import duties/tariffs | $0 | $0 | $41,500 (applicable tariff classification) |
| Inventory carrying cost (safety stock required due to lead time) | $12,000 (short lead time, minimal safety stock) | $15,500 (moderate lead time) | $68,000 (long lead time requires substantially larger safety stock buffer) |
| Quality/rework cost (historical or estimated defect-rate-driven cost) | $8,500 (established quality track record) | $22,000 (shorter history, higher estimated risk allowance) | $45,000 (quality risk allowance given distance for inspection/remediation) |
| Supplier qualification/audit cost (one-time, amortized) | $0 (already qualified) | $35,000 (new qualification required) | $58,000 (new qualification plus overseas audit travel cost) |
| Currency/FX risk allowance | $0 (domestic, same currency) | $0 (domestic, same currency) | $19,000 (estimated based on historical FX volatility for the relevant currency pair) |
| **Total Annual TCO** | **$821,000** | **$785,000** | **$904,500** |

Once the full TCO structure is built, the ranking changes substantially from the naive unit-price comparison: Supplier Y, not Supplier Z, shows the lowest total annual cost — and even the incumbent Supplier X (despite its price increase) remains cost-competitive with Supplier Z once freight, inventory carrying cost, quality risk, and currency risk are incorporated. [Inference — illustrative figures constructed for this case study; real supplier TCO comparisons require supplier-specific historical defect rate data, actual freight quotes, and current tariff classification verification rather than assumed figures]

```mermaid
flowchart TD
    A[Supplier Selection TCO Analysis] --> B[Step 1: Naive Unit Price Comparison - Misleading]
    B --> C[Step 2: Build Full TCO Cost Structure Per Supplier]
    C --> D[Freight and Logistics]
    C --> E[Duties and Tariffs]
    C --> F[Inventory Carrying Cost]
    C --> G[Quality and Rework Risk]
    C --> H[Qualification and Audit Cost]
    C --> I[Currency and FX Risk]
    D --> J[Total TCO Ranking - Reverses Naive Price Ranking]
    E --> J
    F --> J
    G --> J
    H --> J
    I --> J
```

### Step 3: Weighted Scorecard Incorporating Non-Cost Factors

TCO alone, while more complete than price alone, still does not capture every relevant selection factor. The company applies a formal weighted scorecard combining quantified TCO with qualitative supplier capability assessment, a common practice in structured strategic sourcing methodology:

| Evaluation Criterion | Weight | Supplier X | Supplier Y | Supplier Z |
| --- | --- | --- | --- | --- |
| Total Cost of Ownership (inverse-scored: lower TCO = higher score) | 45% | Moderate score | Highest score | Lowest score |
| Supply continuity/lead-time risk | 20% | High score (short lead time, established relationship) | Moderate-high score | Lower score (long lead time, single long supply chain) |
| Quality system maturity (certifications, audit history) | 15% | High score (established track record) | Moderate score (newly qualified) | Moderate score (certified but less audit history with this company) |
| Financial stability of supplier | 10% | High score | Moderate-high score | Moderate score (less financial transparency available) |
| Innovation/engineering support capability | 10% | Moderate score | High score (invested in engineering collaboration during quoting) | Lower score (limited engineering collaboration offered) |

The weighted scorecard approach ensures that a single dominant factor (in this case, raw TCO) does not automatically determine the outcome without also weighing supply continuity risk and quality system maturity — factors that are difficult to fully monetize into the TCO figure itself but remain materially relevant to supplier selection risk. [Inference — the specific weighting percentages reflect this company's own sourcing policy priorities and are illustrative rather than a universal standard weighting]

### Step 4: Sensitivity Analysis on Key Uncertain Inputs

Given that several TCO inputs (quality/rework cost estimates, currency risk allowance, inventory carrying cost assumptions) are estimates rather than known figures, the team runs a sensitivity analysis varying the most uncertain inputs to test whether the ranking is robust:

- **Quality/rework cost sensitivity**: Even if Supplier Y's estimated quality risk allowance is reduced by 50% (reflecting an optimistic assumption about the newer relationship performing better than conservatively estimated) or increased by 50% (a pessimistic assumption), Supplier Y remains the lowest-TCO option across this sensitivity range in this case, indicating the ranking is not highly sensitive to this particular input's uncertainty.
- **Currency/FX risk sensitivity for Supplier Z**: Testing a doubling of the currency risk allowance (reflecting a more volatile FX scenario) further widens Supplier Z's TCO disadvantage rather than narrowing it, reinforcing that the ranking conclusion is robust to this uncertainty in the pessimistic direction, though a scenario of unexpectedly favorable currency movement was also tested and would narrow but not eliminate the gap. [Inference — sensitivity analysis results are specific to this constructed case's input ranges; a real analysis must define its own plausible sensitivity ranges based on the specific currencies, suppliers, and historical volatility relevant to the actual decision]

### Step 5: Supplier Diversification Consideration

Beyond selecting a single winning supplier, the team also considers whether a dual-sourcing arrangement (splitting volume between two suppliers) might reduce overall supply risk at an acceptable incremental cost — a consideration directly connected to the supply chain risk and geopolitical sourcing principles covered elsewhere in this curriculum:

$$TCO_{dual-source} = (V_1 \times TCO_{unit,Supplier1}) + (V_2 \times TCO_{unit,Supplier2}) + C_{dual-qualification premium}$$

The team models a dual-sourcing scenario splitting 70% of volume to Supplier Y and 30% to Supplier X (retaining the incumbent relationship at reduced volume rather than a full clean break), finding this arrangement carries a modest cost premium over the single-source Supplier Y option but provides meaningful supply continuity risk reduction by avoiding full dependency on the newer, shorter-history Supplier Y relationship.

### Outcome

Based on the combined TCO analysis, weighted scorecard results, and sensitivity analysis robustness, the company selects a dual-sourcing arrangement: 70% of volume to Supplier Y (the lowest full-TCO single-source option) and 30% retained with incumbent Supplier X, at a renegotiated price reflecting the reduced volume commitment rather than the originally proposed 22% increase (which was predicated on retaining 100% of volume). Supplier Z is not selected, primarily due to the combination of elevated lead-time/continuity risk and the least favorable full-TCO position once freight, duties, and quality risk allowances are incorporated, despite its lowest nominal unit price.

### Key Lessons from This Case

- **Unit price ranking and full-TCO ranking can differ substantially, even reverse entirely**: This case's naive price comparison favored the overseas supplier by the widest margin, while the full TCO comparison placed that same supplier last — illustrating precisely why TCO methodology exists as a corrective to price-only sourcing decisions.
- **A weighted scorecard combining TCO with qualitative factors provides more complete decision support than TCO alone**: Supply continuity, quality system maturity, and financial stability are difficult to fully monetize but remain legitimately decision-relevant.
- **Sensitivity analysis builds confidence in a ranking's robustness**: Testing how much key uncertain inputs would need to change before the ranking reverses is more informative than presenting a single-point-estimate TCO figure without any indication of its sensitivity to underlying assumptions.
- **Dual-sourcing can be a deliberate risk-mitigation strategy rather than an indecisive compromise**: Splitting volume between the top-ranked and a trusted incumbent supplier, at a modest cost premium, can be a rational outcome of a rigorous TCO and risk analysis rather than a failure to reach a clean single-supplier decision.

### Related Topics

- Weighted Scorecard Methodology in Strategic Sourcing
- Sensitivity Analysis and Robustness Testing for Cost Estimates
- Dual-Sourcing and Supply Chain Risk Diversification Strategy
- Currency and Foreign Exchange Risk in International Sourcing
- Inventory Carrying Cost and Safety Stock Calculation Methods
- Geopolitics and Strategic Autonomy in Sourcing (parallel single-source concentration risk)
- Supplier Qualification and Quality System Audit Processes