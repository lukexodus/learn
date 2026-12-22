## Tier Skipping and Direct Engagement with Sub Tiers

### Definition and Scope

A **tiered supply structure** arranges suppliers by their distance from the Original Equipment Manufacturer (OEM) or brand owner. Tier 1 suppliers sell directly to the OEM, Tier 2 suppliers sell to Tier 1, Tier 3 suppliers sell to Tier 2, and so on down to raw material extraction.

**Tier skipping** is the OEM deliberately creating a direct commercial, technical, or information relationship with a supplier below Tier 1 (a *sub-tier*), bypassing the conventional rule that the OEM manages only its immediate suppliers. Related terms include *direct engagement*, *sub-tier management*, *directed buy*, and *disintermediation*.

Tier skipping is not necessarily the removal of Tier 1. In most real arrangements the Tier 1 supplier remains in the physical flow as assembler or logistics integrator. What changes is who negotiates, who holds the commercial relationship, and who carries risk and visibility.

**Key Points**

- Tier skipping is a spectrum, from visibility-only mapping to full direct contracting.
- It trades Tier 1 aggregation and risk absorption for control, cost transparency, and resilience.
- It works best for a small set of critical, concentrated, or regulated inputs, not for the whole bill of materials.
- Tier skipping can also run upward, when a sub-tier supplier engages the OEM directly for specification or design-in.

### Why Organizations Skip Tiers

| Driver | Mechanism | Typical Inputs |
| --- | --- | --- |
| Margin stacking | Each tier adds markup to pass-through items | Commodity-like components, raw materials |
| Supply security | Direct allocation priority during shortages | Semiconductors, battery materials, rare earths |
| Regulatory traceability | Law requires evidence of sub-tier origin and conditions | Minerals, cotton, batteries, pharmaceutical APIs |
| Quality and technical control | OEM specifies and qualifies the true source | Safety-critical materials, castings, chemistries |
| Innovation access | Early collaboration with technology owners | Novel materials, advanced chips |
| Cost transparency | OEM sees real input prices and index linkage | Metals, resins, energy-intensive materials |
| Risk visibility | Hidden concentration is exposed (many Tier 1s depending on one Tier 2) | Foundries, specialty chemicals |

Publicly reported examples of the pattern include automakers striking direct arrangements with semiconductor makers during the 2021 chip shortage, electronics brands purchasing key components themselves and consigning them to contract manufacturers, and EV makers signing direct offtake agreements for battery raw materials. Details of individual contracts vary and are not fully public.

### Structural View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<rect width="760" height="420" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Tier Skipping Topology (svg_diagram)</text>
<text x="190" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">A. Conventional cascade</text>
<rect x="120" y="72" width="140" height="40" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="190" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">OEM</text>
<rect x="120" y="152" width="140" height="40" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="190" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 1</text>
<rect x="120" y="232" width="140" height="40" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="190" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 2</text>
<rect x="120" y="312" width="140" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="190" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 3</text>
<line x1="190" y1="112" x2="190" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#arrowBlack)" />
<line x1="190" y1="192" x2="190" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#arrowBlack)" />
<line x1="190" y1="272" x2="190" y2="310" stroke="#333333" stroke-width="2" marker-end="url(#arrowBlack)" />
<text x="190" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">All commercial and information flow via Tier 1</text>
<line x1="380" y1="48" x2="380" y2="395" stroke="#cccccc" stroke-dasharray="4 4" />
<text x="570" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B. Direct engagement with sub-tiers</text>
<rect x="500" y="72" width="140" height="40" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="570" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">OEM</text>
<rect x="420" y="152" width="110" height="40" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="475" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 1</text>
<rect x="500" y="232" width="140" height="40" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="570" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 2</text>
<rect x="500" y="312" width="140" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="570" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 3</text>
<line x1="530" y1="112" x2="480" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#arrowBlack)" />
<line x1="478" y1="192" x2="530" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#arrowBlack)" />
<line x1="570" y1="272" x2="570" y2="310" stroke="#333333" stroke-width="2" marker-end="url(#arrowBlack)" />
<line x1="620" y1="112" x2="620" y2="230" stroke="#c0392b" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#arrowRed)" />
<text x="628" y="175" font-family="Arial, sans-serif" font-size="10" fill="#c0392b">contract</text>
<path d="M 640 92 L 700 92 L 700 332 L 642 332" fill="none" stroke="#c0392b" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#arrowRed)" />
<text x="570" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">Dashed red = direct engagement bypassing Tier 1</text>
</svg>

### Spectrum of Engagement Models

| Model | Who Contracts With Sub-Tier | Title and Invoice Flow | Tier 1 Role | Control Level |
| --- | --- | --- | --- | --- |
| Visibility-only | No commercial contract | Unchanged | Supplies sub-tier data | Low |
| Technical engagement / design-in | OEM engages on specification and qualification | Unchanged | Buys the specified part | Low–Medium |
| Directed buy (nominated supplier) | OEM negotiates price and terms; Tier 1 issues the purchase order | Tier 2 invoices Tier 1; Tier 1 bills OEM pass-through plus fee | Order placement, logistics, quality interface | Medium |
| Buy-sell / consignment | OEM buys the material, then supplies it to Tier 1 | OEM holds title until processed; Tier 1 charges for value-add only | Processing and assembly | Medium–High |
| Direct supply agreement | OEM contracts directly with Tier 2 or Tier 3 | Sub-tier invoices OEM | Assembler of delivered parts | High |
| Strategic capacity or offtake agreement | OEM commits volume, prepayment, or capital | Sub-tier invoices OEM | Varies | High |
| Backward integration / JV / equity | OEM owns or co-owns the sub-tier | Intra-group | Varies | Highest |

**Directed buy** is the most common middle path. The OEM nominates the sub-tier source and negotiates commercial terms, but the Tier 1 supplier keeps the purchase order, inbound logistics, and integration responsibility.

```mermaid
sequenceDiagram
    participant OEM
    participant T1 as Tier 1
    participant T2 as Tier 2
    OEM->>T2: Negotiate price, volume, quality terms
    OEM->>T1: Issue nomination (directed-buy) instruction
    T1->>T2: Place purchase order at agreed terms
    T2->>T1: Ship goods and invoice
    T1->>OEM: Deliver assembly, invoice pass-through plus handling fee
    OEM-->>T2: Joint scorecards, audits, capacity reviews
```

### Economic Rationale

**Margin stacking.** If each tier $k$ applies a markup $m_k$ to the cost it receives, the OEM's price for a pass-through item is:

$$P_{OEM} = C_{raw} \prod_{k=1}^{n} (1 + m_k)$$

Skipping removes the markup on pass-through content, but not the markup on genuine value-add such as machining, integration, testing, or certification. The OEM must separate the two before concluding that a tier is redundant.

**Net benefit of direct engagement** for one input over one period:

$$NB = Q\,(P_{via} - P_{direct}) + \Delta p \cdot L - F$$

Where:

- $Q$ is annual volume.
- $P_{via}$ is the unit price paid through Tier 1, including its markup.
- $P_{direct}$ is the Tier 2 price plus any Tier 1 handling fee.
- $\Delta p$ is the reduction in annual disruption probability.
- $L$ is the expected loss given a disruption.
- $F$ is the annualized fixed cost of direct engagement: sourcing and quality staff, audits, systems integration, legal work, and working-capital carrying cost.

Working-capital carrying cost for paying sub-tiers on different terms can be estimated as:

$$WC = S \cdot r \cdot \frac{\Delta DPO}{365}$$

where $S$ is annual spend, $r$ is the cost of capital, and $\Delta DPO$ is the change in days payable outstanding.

**Example**

A Tier 2 supplier sells a component at $10.00. The Tier 1 supplier resells it to the OEM at a 12% markup ($11.20). Under a directed buy, the OEM pays the Tier 2 price plus a 3% handling fee ($10.30). Annual volume is 5,000,000 units, and fixed engagement cost is $1,200,000. The illustrative risk benefit assumes a 2% reduction in disruption probability against a $50,000,000 loss.

```python
def net_benefit(units, t2_price, t1_markup, handling_fee, fixed_cost, risk_reduction=0.0):
    p_via_t1 = t2_price * (1 + t1_markup)
    p_direct = t2_price * (1 + handling_fee)
    unit_saving = p_via_t1 - p_direct
    gross = unit_saving * units
    net = gross - fixed_cost + risk_reduction
    return unit_saving, gross, net

for label, risk in [("cost only", 0.0), ("cost + risk", 0.02 * 50_000_000)]:
    unit, gross, net = net_benefit(5_000_000, 10.00, 0.12, 0.03, 1_200_000, risk)
    print(f"{label:<12} unit_saving=${unit:.2f} gross=${gross:,.2f} net=${net:,.2f}")
```

**Output**

```plaintext
cost only    unit_saving=$0.90 gross=$4,500,000.00 net=$3,300,000.00
cost + risk  unit_saving=$0.90 gross=$4,500,000.00 net=$4,300,000.00
```

The inputs are illustrative. Real handling fees, markups, and risk parameters vary by industry, contract, and negotiation, and the risk term in particular is an estimate rather than a measured value [Inference].

### Identifying Candidates for Skipping

#### Multi-Tier Mapping and Concentration Analysis

Sub-tier concentration is invisible when the OEM looks only at Tier 1. Modeling the supply network as a directed graph exposes sub-tier nodes shared by several Tier 1 suppliers. Those shared nodes are strong candidates for direct engagement.

```python
import networkx as nx

G = nx.DiGraph()
G.add_edges_from([
    ("OEM", "T1_A"), ("OEM", "T1_B"), ("OEM", "T1_C"),
    ("T1_A", "T2_Foundry"), ("T1_A", "T2_Resin"),
    ("T1_B", "T2_Foundry"), ("T1_B", "T2_Fasteners"),
    ("T1_C", "T2_Foundry"), ("T1_C", "T2_Fasteners"),
    ("T2_Foundry", "T3_Wafer"),
    ("T2_Resin", "T3_Monomer"),
    ("T2_Fasteners", "T3_Steel"),
])

tier1 = list(G.successors("OEM"))
exposure = {}
for node in G.nodes:
    if node == "OEM" or node in tier1:
        continue
    exposure[node] = sum(node in nx.descendants(G, t1) for t1 in tier1)

for node, count in sorted(exposure.items(), key=lambda kv: (-kv[1], kv[0])):
    print(f"{node:<14} shared_by={count}/{len(tier1)}")
```

**Output**

```plaintext
T2_Foundry     shared_by=3/3
T3_Wafer       shared_by=3/3
T2_Fasteners   shared_by=2/3
T3_Steel       shared_by=2/3
T2_Resin       shared_by=1/3
T3_Monomer     shared_by=1/3
```

In this example network, `T2_Foundry` and its upstream `T3_Wafer` supply all three Tier 1 suppliers. A single failure there would halt the entire program, which makes them the strongest candidates for direct engagement. The `Resin` and `Monomer` chain serves only one Tier 1 and is a weaker candidate.

#### Weighted Scoring

A weighted score combines several criteria, each rated by the sourcing team:

$$S = \sum_{i=1}^{m} w_i s_i, \qquad \sum_{i=1}^{m} w_i = 1$$

| Criterion $i$ | Direction | Description |
| --- | --- | --- |
| Supply criticality | + | Impact of stock-out on production or safety |
| Supplier concentration | + | Few qualified sources, or many Tier 1s sharing one |
| Stacked margin on pass-through content | + | Share of Tier 1 price that is pure resale |
| Regulatory traceability need | + | Legal obligation to evidence sub-tier origin |
| Tier 1 value-add in the item | − | Real engineering, integration, or services provided |
| OEM management readiness | + | Capacity to run supplier relationships directly |

Weights and thresholds are organization-specific. Treat them as calibration parameters rather than universal values [Inference].

#### Decision Flow

```mermaid
flowchart TD
    A[Identify sub-tier input] --> B{Critical or concentrated?}
    B -- No --> C[Keep conventional cascade]
    B -- Yes --> D{Tier 1 adds real value to this item?}
    D -- Yes --> E[Visibility-only or technical engagement]
    D -- No --> F{OEM has readiness to manage supplier?}
    F -- No --> G[Directed buy with Tier 1 as order handler]
    F -- Yes --> H{Strategic or capacity-constrained input?}
    H -- No --> I[Direct supply agreement]
    H -- Yes --> J[Offtake, capacity reservation, or equity]
```

### Mapping to the Kraljic Matrix

The **Kraljic matrix** classifies purchased items by supply risk and profit impact into four categories: non-critical, leverage, bottleneck, and strategic. Tier skipping concentrates in two of them.

| Category | Supply Risk | Profit Impact | Tier Skipping Posture |
| --- | --- | --- | --- |
| Non-critical | Low | Low | Not justified; keep the cascade |
| Leverage | Low | High | Directed buy to capture price and index transparency |
| Bottleneck | High | Low | Visibility and buffer stock; selective direct contracts |
| Strategic | High | High | Direct agreements, offtake, partnership, or integration |

### Implementation Workflow

1. **Map** the network to the required depth, using Tier 1 disclosures, bills of materials, customs and shipment data, and supplier surveys.
2. **Prioritize** candidates using concentration analysis and scoring.
3. **Consult Tier 1** before acting. Tier 1 suppliers hold the contractual accountability for the finished product and can obstruct or slow a change they were not part of.
4. **Select the model** from the engagement spectrum, starting with the lightest form that achieves the objective.
5. **Re-paper the contracts.** Update the Tier 1 agreement for responsibility, warranty, and fees, and create the sub-tier agreement.
6. **Onboard** the sub-tier through qualification, audits, data connectivity (EDI or API), and capacity commitments.
7. **Govern** with scorecards, joint business reviews, and escalation paths.
8. **Define an exit.** Preserve the ability to revert to the cascade or switch sub-tier sources.

### Contractual and Governance Considerations

| Topic | Issue | Common Treatment |
| --- | --- | --- |
| Responsibility allocation | Who bears quality and delivery failure from a nominated source | Written responsibility matrix; Tier 1 often limits liability for directed-buy parts |
| Warranty and recall | Chain of liability for defective sub-tier content | Back-to-back warranties or OEM-specific carve-outs |
| Pricing and fees | Tier 1 loses margin but still does work | Handling or administration fee; price pass-through clauses |
| Information rights | Tier 1 may withhold sub-tier identity | Flow-down clauses requiring disclosure and audit rights |
| Intellectual property | Sub-tier may touch OEM or Tier 1 designs | Clear IP ownership and confidentiality terms in all three parties' agreements |
| Payment terms | Small sub-tiers may need faster payment | Negotiated terms, supply chain finance |
| Step-in rights | Sub-tier failure threatens the program | Pre-agreed right to take over tooling or redirect supply |

This table is general information, not legal advice. Enforceability varies by jurisdiction and contract structure, and competition-law implications of the OEM negotiating on behalf of Tier 1 should be reviewed with counsel [Inference].

### Regulatory Drivers

- **Conflict minerals (US Dodd-Frank Section 1502):** requires reasonable country-of-origin inquiry and due diligence for tin, tantalum, tungsten, and gold, which pushes visibility down to smelters.
- **Uyghur Forced Labor Prevention Act (US, 2022):** creates a rebuttable presumption against goods linked to specified regions, so importers must trace sub-tier inputs to rebut it.
- **German Supply Chain Due Diligence Act (LkSG):** obligations apply to direct suppliers, and extend to indirect suppliers when the company has substantiated knowledge of violations.
- **EU Battery Regulation (2023/1542):** introduces due diligence duties and a battery passport that depends on upstream material data. Application dates are phased, so verify the current schedule.
- **EU corporate sustainability due diligence rules:** scope and timelines have been subject to revision, so verify current status before relying on them.

The legal obligation usually sits with the brand owner. That obligation is a main reason OEMs can no longer rely on Tier 1 attestations alone.

### Upward Tier Skipping (Sub-Tier Initiated)

Skipping also runs in the opposite direction. A sub-tier supplier, such as a semiconductor or specialty-materials company, engages the OEM directly to be specified in the design (a *design-in* or *spec-in*) while the actual purchase continues through Tier 1 or distributors. Implications:

- The OEM's engineering choices can lock in a sub-tier supplier that the Tier 1 supplier did not select.
- Pricing may be negotiated between OEM and sub-tier, with Tier 1 executing the order.
- Governance should decide who owns second-source qualification and obsolescence management.

### Risks and Mitigations

| Risk | Description | Mitigation |
| --- | --- | --- |
| Accountability gap | Nobody clearly owns a failure | Explicit responsibility matrix and single point of escalation |
| Tier 1 disengagement | Tier 1 reduces cooperation after losing margin | Fair handling fees, scope in other areas, joint planning |
| OEM overload | Too many direct relationships to manage | Limit scope to critical items; use a dedicated sub-tier management team |
| Sub-tier capability limits | Small supplier cannot meet OEM compliance or volume | Capability assessment, development programs, financing support |
| Working-capital and inventory burden | OEM absorbs inventory or payment-term cost | Include carrying cost in $F$; use consignment or VMI structures |
| Increased compliance exposure | Direct knowledge creates direct responsibility | Embed due diligence processes; document findings and remediation |
| Parallel-flow inconsistency | Different information at OEM, Tier 1, and sub-tier | Shared data standards, a single source of truth for forecasts and allocations |

### Performance Metrics

| Metric | Definition |
| --- | --- |
| Spend-weighted visibility | $V_{spend} = \frac{\text{spend with mapped sub-tier sources}}{\text{total spend}}$ |
| Direct coverage of critical items | Share of critical inputs under a direct agreement or directed buy |
| Time to recover (TTR) | Time for a sub-tier node to return to full function after a disruption |
| Time to survive (TTS) | Duration the network can meet demand after a node fails, given buffers and alternates |
| On-time in-full (OTIF) | Delivery performance of the nominated sub-tier |
| Price variance to index | Gap between paid price and the relevant commodity or market index |
| Realized savings versus plan | Actual $NB$ compared with the business-case forecast |

Tools in this space include multi-tier mapping and risk-monitoring platforms and ERP-integrated collaboration portals. Capabilities differ by vendor and should be validated against the specific data coverage needed.

### Industry Patterns

- **Automotive:** direct engagement with chip foundries and battery material producers for scarce or strategic inputs.
- **Consumer electronics:** buy-sell and consignment of high-value components to contract manufacturers.
- **Aerospace:** direct purchase of specialty alloys and forgings under long-term agreements.
- **Pharmaceuticals:** oversight of API and intermediate manufacturers well below the contract manufacturer, driven by regulatory expectations.
- **Apparel and food:** disclosure and auditing of Tier 2 and Tier 3 mills, farms, and processors for labor and sustainability compliance.

These patterns are broadly reported. Specific arrangements and terms differ by company and may change.

### Common Pitfalls

- Skipping tiers for items where Tier 1 provides real engineering or integration value.
- Treating a visibility project as if it creates control.
- Negotiating with the sub-tier without aligning the Tier 1 contract, creating conflicting obligations.
- Ignoring the working-capital and administrative costs when computing savings.
- Over-extending: more direct relationships than the organization can govern.
- Failing to preserve the option to revert, leaving the OEM locked into a single sub-tier source.

**Conclusion**

Tier skipping is a targeted structural tool, not a general replacement for the tiered model. The strongest cases combine high criticality, concentrated sub-tier supply, significant pass-through margin, or a legal traceability duty, and the OEM must have the capacity to govern what it takes on. The least disruptive path usually starts with visibility, moves to directed buy, and reserves full direct contracting or ownership for strategic inputs.

**Related Topics**

- Multi-tier supply chain mapping and visibility techniques
- Directed buy and consigned (buy-sell) material agreements
- Kraljic portfolio matrix and category strategy
- Supply network resilience metrics (time to recover, time to survive)
- Supplier relationship models: transactional, collaborative, strategic
- Backward integration, joint ventures, and strategic equity stakes
- Supply chain due diligence regulation and traceability systems
- Supply chain finance for sub-tier suppliers