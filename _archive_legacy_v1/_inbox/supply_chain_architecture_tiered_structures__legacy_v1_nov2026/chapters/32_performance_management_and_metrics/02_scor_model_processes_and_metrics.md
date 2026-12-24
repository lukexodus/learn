## SCOR Model Processes and Metrics


### Overview

The Supply Chain Operations Reference (SCOR) model is a process reference model maintained by ASCM (the Association for Supply Chain Management, formed from the merger of APICS and the Supply Chain Council). It gives organizations a standard vocabulary for describing supply chain processes, a standard set of metrics for measuring them, and a catalog of practices for improving them. In a tiered supply chain, where a focal firm depends on Tier-1, Tier-2, and deeper suppliers, SCOR provides a common language so that each tier describes and measures its operations in comparable terms.

SCOR links three elements:

- **Processes**: standardized descriptions of supply chain activity at increasing levels of detail.
- **Performance**: performance attributes and metrics, with strict calculation definitions.
- **Practices and people**: best-practice catalogs and skill requirements (the structure varies by version).

**Key Points**

- SCOR is a *reference* model. It standardizes names, definitions, and calculation methods, but it does not prescribe how a company should organize or compete.
- The classic SCOR (versions through 12.0) uses six processes: Plan, Source, Make, Deliver, Return, and Enable.
- The SCOR Digital Standard (SCOR DS, currently version 14.0 per ASCM documentation) reorganizes processes into Orchestrate, Plan, Order, Source, Transform, Fulfill, and Return.
- Metrics are hierarchical. Level 1 metrics are strategic, Level 2 metrics diagnose Level 1, and Level 3 metrics diagnose Level 2.
- Metrics are organized by performance attributes. Classic SCOR has five (Reliability, Responsiveness, Agility, Costs, Asset Management Efficiency).
- For tiered structures, SCOR's value lies in "threads" that link one tier's Deliver (or Fulfill) process to the next tier's Source process using identical definitions.

---

### Version History and Landscape

| Version / Edition | Notes |
| --- | --- |
| SCOR 1.0 (1996) | Introduced by the Supply Chain Council with four processes: Plan, Source, Make, Deliver |
| SCOR 2.0 to 4.0 | Added Return, then Enable (introduced in later versions) |
| SCOR 9.0 | Introduced the metric codification scheme (RL, RS, AG, CO, AM prefixes) |
| SCOR 10.0 to 12.0 | Refinements to processes and metrics. SCOR 12.0 was released in 2017 and is the last classic version |
| SCOR DS (2022) | ASCM's most significant update since 1996. Deliver was split into Order and Fulfill, and Make became Transform [mhlnews](https://mhlnews.com/global-supply-chain/article/21251037/ascm-releases-new-scor-digital-standard) |

[Version-dependent] Process IDs, metric IDs, and metric names differ between SCOR 12.0 and SCOR DS. Verify against the ASCM edition your organization licenses before standardizing.

---

### Structure of the Reference Model

#### Scope Boundary

SCOR traditionally frames the supply chain from the *supplier's supplier* to the *customer's customer*. This makes it a natural fit for multi-tier analysis, because each tier's Deliver activity is the next tier's Source activity.

#### Process Hierarchy (Classic SCOR 12.0)

| Level | Name | Purpose | Example |
| --- | --- | --- | --- |
| Level 1 | Process types | Defines scope and strategic metrics | Source, Make, Deliver |
| Level 2 | Process categories | Defines supply chain configuration (strategy) | M2 Make-to-Order |
| Level 3 | Process elements | Defines steps, inputs, outputs, and diagnostic metrics | M2.2 Issue Sourced/In-Process Product |
| Level 4+ | Implementation | Company-specific workflows (outside the SCOR standard) | Plant-specific work instructions |

#### Process Model Diagram

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="SCOR 12.0 process model (svg_diagram)">
<text x="380" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">SCOR 12.0 Process Model (svg_diagram)</text>
<rect x="10" y="40" width="740" height="44" rx="6" fill="#cfe3ff" stroke="#3b6fb6" stroke-width="1.5" />
<text x="380" y="68" text-anchor="middle" font-size="14" font-weight="bold" fill="#10233f">Plan (P1 to P5)</text>
<rect x="10" y="120" width="100" height="60" rx="6" fill="#eeeeee" stroke="#777777" />
<text x="60" y="155" text-anchor="middle" font-size="13" fill="#222222">Supplier</text>
<rect x="140" y="120" width="130" height="60" rx="6" fill="#d9f2d9" stroke="#3f8f3f" stroke-width="1.5" />
<text x="205" y="155" text-anchor="middle" font-size="14" font-weight="bold" fill="#12301a">Source</text>
<rect x="310" y="120" width="130" height="60" rx="6" fill="#fff0c9" stroke="#b8860b" stroke-width="1.5" />
<text x="375" y="155" text-anchor="middle" font-size="14" font-weight="bold" fill="#3d2d00">Make</text>
<rect x="480" y="120" width="130" height="60" rx="6" fill="#e6dcf7" stroke="#6a4fb0" stroke-width="1.5" />
<text x="545" y="155" text-anchor="middle" font-size="14" font-weight="bold" fill="#241447">Deliver</text>
<rect x="650" y="120" width="100" height="60" rx="6" fill="#eeeeee" stroke="#777777" />
<text x="700" y="155" text-anchor="middle" font-size="13" fill="#222222">Customer</text>
<line x1="110" y1="150" x2="138" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="270" y1="150" x2="308" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="440" y1="150" x2="478" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="610" y1="150" x2="648" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<rect x="140" y="205" width="470" height="44" rx="6" fill="#f6d5d5" stroke="#b04a4a" stroke-width="1.5" />
<text x="375" y="233" text-anchor="middle" font-size="14" font-weight="bold" fill="#3d1010">Return (Source Return / Deliver Return)</text>
<line x1="60" y1="182" x2="60" y2="226" stroke="currentColor" stroke-width="1.2" />
<line x1="60" y1="226" x2="138" y2="226" stroke="currentColor" stroke-width="1.2" marker-end="url(#arr2)" />
<line x1="700" y1="182" x2="700" y2="226" stroke="currentColor" stroke-width="1.2" />
<line x1="700" y1="226" x2="612" y2="226" stroke="currentColor" stroke-width="1.2" marker-end="url(#arr2)" />
<rect x="10" y="275" width="740" height="40" rx="6" fill="#e8e8e8" stroke="#777777" stroke-width="1.5" />
<text x="380" y="300" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Enable (rules, data, assets, contracts, compliance, risk)</text>
</svg>

---

### Level 1 and Level 2 Processes (SCOR 12.0)

| Level 1 | Level 2 Categories | Description |
| --- | --- | --- |
| **Plan (P)** | P1 Plan Supply Chain; P2 Plan Source; P3 Plan Make; P4 Plan Deliver; P5 Plan Return | Balance demand and supply, set plans, communicate requirements |
| **Source (S)** | S1 Source Stocked Product; S2 Source Make-to-Order Product; S3 Source Engineer-to-Order Product | Procure goods and services to meet planned or actual demand |
| **Make (M)** | M1 Make-to-Stock; M2 Make-to-Order; M3 Engineer-to-Order | Convert materials into finished goods |
| **Deliver (D)** | D1 Deliver Stocked Product; D2 Deliver Make-to-Order Product; D3 Deliver Engineer-to-Order Product; D4 Deliver Retail Product | Order management, warehousing, transportation, installation, invoicing |
| **Return (R)** | SR1 to SR3 (Source Return: Defective, MRO, Excess); DR1 to DR3 (Deliver Return: Defective, MRO, Excess) | Reverse flows to and from suppliers and customers |
| **Enable (E)** | Business rules, performance, data and information, human resources, assets, contracts, network, regulatory compliance, risk, and related enabling processes | Governance and infrastructure that support the other processes |

[Version-dependent] The exact set and numbering of Enable categories varies among classic SCOR editions.

#### Configuration Choices (Level 2)

Level 2 is where a company's supply chain *strategy* becomes visible. Product types can be configured differently within the same company:

| Product Type | Typical Thread | Inventory Position |
| --- | --- | --- |
| Commodity or high-volume | S1, M1, D1 | Stock before demand |
| Configurable product | S2, M2, D2 | Stock components, build after order |
| Custom or project product | S3, M3, D3 | Engineer after order |
| Retail goods | S1, D4 | Stock at retail points |

#### Level 3 Process Elements (Selected Examples)

Level 3 breaks each Level 2 category into ordered steps.

| Level 2 | Selected Level 3 Elements |
| --- | --- |
| P1 Plan Supply Chain | P1.1 Identify, Prioritize and Aggregate Supply Chain Requirements; P1.2 Identify, Prioritize and Aggregate Supply Chain Resources; P1.3 Balance Resources with Requirements; P1.4 Establish and Communicate Supply Chain Plans |
| S1 Source Stocked Product | S1.1 Schedule Product Deliveries; S1.2 Receive Product; S1.3 Verify Product; S1.4 Transfer Product; S1.5 Authorize Supplier Payment |
| M1 Make-to-Stock | M1.1 Schedule Production Activities; M1.2 Issue Material; M1.3 Produce and Test; M1.4 Package; M1.5 Stage Finished Product; M1.6 Release Finished Product to Deliver; M1.7 Waste Disposal |
| D1 Deliver Stocked Product | D1.2 Receive, Enter and Validate Order; D1.3 Reserve Inventory and Determine Delivery Date; D1.9 Pick Product; D1.10 Pack Product; D1.12 Ship Product; D1.13 Receive and Verify Product by Customer; D1.15 Invoice |

Level 3 elements are the basis for process mapping, gap analysis, and diagnostic metrics. Level 4 and below are not part of the standard.

---

### SCOR Digital Standard (SCOR DS)

SCOR DS is organized around seven primary management processes: Orchestrate, Plan, Order, Source, Transform, Fulfill, and Return. [ascm](https://scor.ascm.org/api/files/24)

| SCOR DS Process | Description |
| --- | --- |
| **Orchestrate** | Integration and enablement of supply chain strategies. It largely absorbs the classic Enable concerns |
| **Plan** | Planning for Order, Source, Transform, Fulfill, and Return, including balancing requirements against resources |
| **Order** | Customer purchase of products and services, including locations, payment methods, pricing, and fulfillment status |
| **Source** | Procurement of goods and services |
| **Transform** | Conversion of inputs into products or services. It replaces Make and covers services as well as manufacturing |
| **Fulfill** | Execution of customer orders: scheduling delivery, picking, packing, shipping, installing, commissioning, and invoicing |
| **Return** | Reverse flows, updated to include services [scor ds +3](https://www.ascm.org/corporate-solutions/standards-tools/scor-ds/) |

#### Changes in Shape and Emphasis

- Classic SCOR is drawn largely as a left-to-right sequence. SCOR DS is drawn as a connected, looped network (often a double-loop diagram).
- Order and Fulfill separate commercial order capture from physical and service execution, supporting omnichannel models.
- SCOR DS defines eight performance attributes in three categories: Resilience, Economic, and Sustainability, which brings sustainability into the standard measurement set. [Version-dependent] The attribute-level names within each category (commonly cited as Reliability, Responsiveness, and Agility under Resilience; Cost, Profit, and Assets under Economic; Environmental and Social under Sustainability) should be confirmed against the current ASCM document. [rework](https://resources.rework.com/libraries/process-management/scor-model)
- Metric names and calculation details differ from SCOR 12.0 in places. The classic metrics below remain the most widely documented and taught.

---

### Performance Attributes and Metrics (Classic SCOR 12.0)

#### Attribute Overview

| Attribute | Focus | Question Answered |
| --- | --- | --- |
| Reliability (RL) | Customer-facing | Does the supply chain perform tasks as expected? |
| Responsiveness (RS) | Customer-facing | How fast does the supply chain deliver? |
| Agility (AG) | Customer-facing | How well does it respond to market changes? |
| Costs (CO) | Internal-facing | What does it cost to operate? |
| Asset Management Efficiency (AM) | Internal-facing | How well are assets and capital used? |

Metric codes follow the pattern `ATTRIBUTE.LEVEL.SEQUENCE`, such as `RL.1.1`. The codes let companies adopt SCOR metrics without renaming their existing metrics.

#### Metric Hierarchy

```mermaid
flowchart TD
    L1["Level 1: RL.1.1 Perfect Order Fulfillment"] --> A["RL.2.1 % Orders Delivered In Full"]
    L1 --> B["RL.2.2 Delivery Performance to Customer Commit Date"]
    L1 --> C["RL.2.3 Documentation Accuracy"]
    L1 --> D["RL.2.4 Perfect Condition"]
    A --> A3["Level 3: Fill rate by line, shortage cause codes"]
    B --> B3["Level 3: Supplier on-time-to-commit, transit variance"]
    C --> C3["Level 3: ASN accuracy, invoice accuracy"]
    D --> D3["Level 3: Damage rate, packaging compliance"]
```

#### Level 1 Strategic Metrics

| Code | Metric | Definition (summary) |
| --- | --- | --- |
| RL.1.1 | Perfect Order Fulfillment | Percentage of orders delivered in full, on time to customer commit date, with accurate documentation, and in perfect condition |
| RS.1.1 | Order Fulfillment Cycle Time | Average actual cycle time to fulfill customer orders, from order receipt to customer acceptance |
| AG.1.1 | Upside Supply Chain Flexibility | Days required to achieve an unplanned, sustainable 20% increase in quantities delivered |
| AG.1.2 | Upside Supply Chain Adaptability | Maximum sustainable percentage increase in quantity delivered achievable within 30 days |
| AG.1.3 | Downside Supply Chain Adaptability | Reduction in quantities ordered that can be sustained 30 days before delivery without inventory or cost penalties |
| AG.1.4 | Overall Value at Risk (VaR) | Sum, over risk events, of probability times monetary impact |
| CO.1.1 | Total Supply Chain Management Cost | Sum of supply chain cost components (planning, sourcing, delivery, return, risk mitigation, and related) |
| CO.1.2 | Cost of Goods Sold | Direct material and labor plus manufacturing overhead |
| AM.1.1 | Cash-to-Cash Cycle Time | Days of inventory plus days of receivables minus days of payables |
| AM.1.2 | Return on Supply Chain Fixed Assets | Supply chain operating income relative to fixed assets |
| AM.1.3 | Return on Working Capital | Supply chain operating income relative to net working capital |

[Version-dependent] Component lists for Total SCM Cost and the exact Agility definitions differ across editions.

#### Core Formulas

**Perfect Order Fulfillment**

$$POF = \frac{\text{Orders meeting all four criteria}}{\text{Total orders}}$$

An order is perfect only if all four conditions hold: in full, on time to commit date, documentation accurate, and perfect condition. A single failure on any criterion makes the order imperfect.

**Relationship to component rates**

Let $p_1, \dots, p_4$ be the four component rates. If failures are statistically independent, then:

$$POF \approx \prod_{i=1}^{4} p_i$$

In general, the count-based POF lies within the Fréchet bounds:

$$\max\left(0,\ 1 - \sum_{i=1}^{4}(1 - p_i)\right) \le POF \le \min_i p_i$$

The lower bound is reached when failures never overlap. The upper bound is reached when every failing order fails all criteria at once.

**Order Fulfillment Cycle Time**

$$OFCT = \frac{\sum_{j=1}^{N} (t^{accept}_j - t^{receipt}_j)}{N}$$

**Cash-to-Cash Cycle Time**

$$C2C = DIO + DSO - DPO$$



$$DIO = \frac{\text{Inventory}}{COGS} \times 365, \quad DSO = \frac{\text{Receivables}}{\text{Revenue}} \times 365, \quad DPO = \frac{\text{Payables}}{COGS} \times 365$$

**Returns on assets**

$$ROFA = \frac{\text{Revenue} - COGS - \text{Total SCM Cost}}{\text{Supply chain fixed assets}}$$



$$ROWC = \frac{\text{Revenue} - COGS - \text{Total SCM Cost}}{\text{Inventory} + \text{Receivables} - \text{Payables}}$$

**Value at Risk**

$$VaR = \sum_{k} P_k \times I_k$$

where $P_k$ is the probability of risk event $k$ and $I_k$ is its monetary impact.

#### Level 2 Examples by Attribute

| Attribute | Level 2 Metrics |
| --- | --- |
| Reliability | RL.2.1 % Orders Delivered In Full; RL.2.2 Delivery Performance to Customer Commit Date; RL.2.3 Documentation Accuracy; RL.2.4 Perfect Condition |
| Responsiveness | RS.2.1 Source Cycle Time; RS.2.2 Make Cycle Time; RS.2.3 Deliver Cycle Time; RS.2.4 Deliver Retail Cycle Time |
| Agility | Upside and downside flexibility and adaptability by process (Source, Make, Deliver, Return) |
| Costs | Cost to Plan, Source, Deliver, Return, plus risk mitigation cost |
| Asset Management | Days sales outstanding, inventory days of supply, days payable outstanding, and asset-turn measures |

[Version-dependent] Level 2 and Level 3 codes beyond the RL and RS families should be confirmed in the licensed edition.

#### Diagnostic Logic

Diagnosis moves down the hierarchy. A weak Level 1 result is traced to its Level 2 contributors, then to Level 3 process elements, and finally to practices:

1. POF drops from 96% to 91%.
2. Level 2 shows delivery performance to commit date fell while in-full, documentation, and condition were stable.
3. Level 3 shows Tier-2 supplier schedule adherence deteriorated for one component family.
4. The relevant process element (S1.1 Schedule Product Deliveries) and planning inputs (P2 Plan Source) are reviewed.

---

### Applying SCOR Across Tiers

#### Thread Diagrams

A *thread diagram* shows the configuration of a supply chain by linking Level 2 process categories across tiers, so that each tier's Deliver step connects to the next tier's Source step.

```mermaid
flowchart LR
    subgraph T2["Tier-2 Supplier"]
        T2M["M1 Make-to-Stock"] --> T2D["D1 Deliver Stocked Product"]
    end
    subgraph T1["Tier-1 Supplier"]
        T1S["S1 Source Stocked Product"] --> T1M["M2 Make-to-Order"] --> T1D["D2 Deliver Make-to-Order Product"]
    end
    subgraph OEM["Focal Firm (OEM)"]
        OS["S2 Source Make-to-Order Product"] --> OM["M2 Make-to-Order"] --> OD["D1 Deliver Stocked Product"]
    end
    T2D --> T1S
    T1D --> OS
    OD --> CUST["Customer"]
```

#### Tier-Alignment Principles

| Principle | Application |
| --- | --- |
| Common definitions | Every tier computes "delivered in full" and "on time to commit date" identically, using the same timestamps |
| Boundary clarity | The customer's Source process and the supplier's Deliver process measure the same event from two sides, so definitions and data should reconcile |
| Metric ownership | Each Level 1 metric is owned by the entity that controls its drivers. Shared metrics require shared governance |
| Differentiated depth | Strategic Tier-1 suppliers are measured at Level 2 or 3. Lower-criticality or deeper tiers are measured at Level 1 or by attestation |
| Configuration awareness | A make-to-order supplier and a make-to-stock supplier have different cycle time and agility profiles, so benchmarks must be configuration-aware |

#### Aggregation Across Tiers

SCOR metrics do not aggregate by simple averaging.

- **Reliability** compounds across a serial chain: $R_{chain} = \prod_i R_i$. Four tiers each at 97% yield about 88.5% end to end, assuming independence.
- **Cycle times** accumulate along the critical path. Source, Make, and Deliver cycle times add serially, while parallel branches are governed by the longest path.
- **Agility** is limited by the slowest tier, because upside flexibility for the chain is constrained by the constraining node.
- **Costs** accumulate through the chain. Cost shifting between tiers (for example, stretching payment terms) can leave Total SCM Cost unchanged or higher while one party's cash-to-cash improves.
- **Cash-to-cash** should be reviewed network-wide. Reducing the focal firm's C2C by extending payables lengthens a supplier's receivable days.

---

### Implementation Methodology

SCOR projects commonly follow a structured sequence. ASCM materials describe variations of the following phases:

1. **Scope**: Define the supply chain boundaries, product families, and strategic priorities.
2. **Analyze the basis of competition**: Identify customer requirements and rank performance attributes, such as reliability versus cost versus agility.
3. **Benchmark**: Compare Level 1 metrics against peer groups. A common convention classifies results as parity (around the median), advantage (roughly the 70th percentile), or superior (roughly the 90th percentile). [Inference] The percentile cut-offs are conventional and depend on the benchmarking provider.
4. **Configure**: Build the supply chain thread diagram at Level 2, including tier-to-tier links.
5. **Decompose**: Map Level 3 process elements and associate diagnostic metrics.
6. **Gap analysis**: Compare current to target performance and identify practices that close gaps.
7. **Implement and sustain**: Deploy changes, assign metric owners, and institute a review cadence.

---

### Worked Example: Computing SCOR Metrics

**Example**

A focal firm computes Level 1 metrics from order data and annual financials. The data is simplified for illustration.

Order-level data, with flags for in full, on time to commit date, documentation accurate, and perfect condition:

| Order | In Full | On Time | Docs OK | Condition OK |
| --- | --- | --- | --- | --- |
| O1 | Y | Y | Y | Y |
| O2 | Y | N | Y | Y |
| O3 | Y | Y | Y | Y |
| O4 | Y | Y | N | Y |
| O5 | Y | Y | Y | Y |
| O6 | N | Y | Y | Y |
| O7 | Y | Y | Y | Y |
| O8 | Y | Y | Y | N |
| O9 | Y | Y | Y | Y |
| O10 | Y | Y | Y | Y |

Other inputs: order cycle times of 4, 6, 5, 9, and 6 days for five sampled orders. Annual figures in USD millions are revenue 500, COGS 320, total SCM cost 60, inventory 70, receivables 62, payables 48, and supply chain fixed assets 150. Three risk events: a Tier-2 plant fire (probability 0.02, impact 40), a port strike (0.10, 6), and a cyber outage (0.05, 15). Upside flexibility components, in days: Source 25, Make 15, Deliver 10, Return 5.

```python
orders = [
    # (in_full, on_time_to_commit, docs_accurate, perfect_condition)
    (True, True, True, True),
    (True, False, True, True),
    (True, True, True, True),
    (True, True, False, True),
    (True, True, True, True),
    (False, True, True, True),
    (True, True, True, True),
    (True, True, True, False),
    (True, True, True, True),
    (True, True, True, True),
]

n = len(orders)
pof = sum(all(o) for o in orders) / n
components = [sum(o[i] for o in orders) / n for i in range(4)]
independent = 1.0
for c in components:
    independent *= c

print(f"POF: {pof:.1%}")
print("Component rates (IF, OT, DOC, PC): " + ", ".join(f"{c:.1%}" for c in components))
print(f"Independence estimate: {independent:.1%}")

cycle_days = [4, 6, 5, 9, 6]
print(f"Order fulfillment cycle time: {sum(cycle_days) / len(cycle_days):.1f} days")

revenue, cogs, scm_cost = 500.0, 320.0, 60.0
inventory, receivables, payables, fixed_assets = 70.0, 62.0, 48.0, 150.0

dio = inventory / cogs * 365
dso = receivables / revenue * 365
dpo = payables / cogs * 365
print(f"DIO / DSO / DPO: {dio:.1f} / {dso:.1f} / {dpo:.1f} days")
print(f"Cash-to-cash: {dio + dso - dpo:.1f} days")

operating_income = revenue - cogs - scm_cost
print(f"Total SCM cost: {scm_cost / revenue:.1%} of revenue")
print(f"ROFA: {operating_income / fixed_assets:.1%}")
print(f"ROWC: {operating_income / (inventory + receivables - payables):.1%}")

risk_events = [(0.02, 40.0), (0.10, 6.0), (0.05, 15.0)]
var = sum(p * impact for p, impact in risk_events)
print(f"VaR: {var:.2f} USD M")

upside_days = {"source": 25, "make": 15, "deliver": 10, "return": 5}
print(f"Upside flexibility: {max(upside_days.values())} days")
```

**Output**



```
POF: 60.0%
Component rates (IF, OT, DOC, PC): 90.0%, 90.0%, 90.0%, 90.0%
Independence estimate: 65.6%
Order fulfillment cycle time: 6.0 days
DIO / DSO / DPO: 79.8 / 45.3 / 54.8 days
Cash-to-cash: 70.4 days
Total SCM cost: 12.0% of revenue
ROFA: 80.0%
ROWC: 142.9%
VaR: 2.15 USD M
Upside flexibility: 25 days
```

**Interpretation**

- Each criterion individually scores 90%, which looks healthy, yet POF is only 60%. The four failures fall on four different orders, so they never overlap. This is the lower Fréchet bound: $1 - 4 \times 0.10 = 0.60$.
- The independence estimate (65.6%) is higher than the actual POF here because the failures are perfectly non-overlapping. With real data, the gap between the product of rates and the count-based POF indicates how failures cluster.
- A 6.0-day order fulfillment cycle time and a 70.4-day cash-to-cash cycle should be compared against peers with the same Level 2 configuration.
- ROFA and ROWC use the simplified definition shown above. Production implementations should follow the exact supply chain revenue and asset boundaries in the licensed SCOR edition.
- The VaR of 2.15 USD M is dominated by the Tier-2 plant fire (0.8) even though its probability is the lowest. This supports directing risk-mitigation effort to concentrated Tier-2 dependencies.
- The Upside Flexibility of 25 days is set by Source, which suggests supplier-side capacity or lead time is the binding constraint. [Version-dependent] Some SCOR editions define the aggregate as the longest of the components because they run in parallel. Verify the current definition.

---

### Best Practices

- **Define before measuring.** Document each metric's formula, timestamps, exclusions, and data source in a metric dictionary. SCOR provides the baseline definitions.
- **Choose attributes by strategy.** Rank Reliability, Responsiveness, Agility, Costs, and Asset Efficiency by the basis of competition, since a company cannot be superior at all five simultaneously.
- **Benchmark like with like.** Compare against peers with similar Level 2 configurations (make-to-stock versus make-to-order), product types, and volumes.
- **Drive diagnostics top-down.** Use Level 1 for monitoring, Level 2 for triage, and Level 3 for root cause. Avoid dashboards that report only Level 1.
- **Pair customer-facing and internal-facing metrics.** Improving POF at the expense of Total SCM Cost or working capital may not be a net gain.
- **Flow definitions down.** Include SCOR-aligned metric definitions in supplier agreements and data contracts so Tier-1 and Tier-2 data is comparable.
- **Measure risk explicitly.** Use VaR or similar exposure metrics for critical single-source and long-lead-time nodes.
- **Tailor depth by tier.** Apply Level 2 or 3 measurement to strategic suppliers and lighter Level 1 or attestation-based measurement to routine ones.
- **Revalidate periodically.** Reconfirm process configurations and metric definitions after network changes or SCOR edition upgrades.

#### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Mixing SCOR versions or metric definitions across tiers | Non-comparable results and disputes over performance |
| Reporting component rates without POF | Hides compounding failures (as in the worked example) |
| Measuring Level 1 only | Slow root-cause identification |
| Ignoring configuration differences in benchmarking | Misleading comparisons, such as judging a make-to-order plant by make-to-stock cycle times |
| Optimizing one attribute in isolation | Trade-offs shift cost or risk to other tiers |
| Treating SCOR as a software or organizational design prescription | SCOR is a reference model. It does not define IT architecture or reporting structure |

---

### Limitations

- SCOR standardizes *what* to measure and *how to calculate it*, but it does not set targets or governance. These must be defined by the organization.
- The model historically emphasizes physical goods flows. SCOR DS broadens this to services, omnichannel, and sustainability.
- Full adoption can be heavy for smaller suppliers, so tiered, risk-based adoption is usually more practical.
- Behavior and applicability may vary by industry, contract structure, and the edition of the standard in use.

**Conclusion**

The SCOR model provides a layered process taxonomy and a hierarchical metric system that together make supply chain performance describable, comparable, and diagnosable. Its classic form uses Plan, Source, Make, Deliver, Return, and Enable with five performance attributes, while the SCOR Digital Standard restructures processes into a looped network of Orchestrate, Plan, Order, Source, Transform, Fulfill, and Return and adds sustainability to the performance view. In tiered supply chains, SCOR's strongest contribution is a shared vocabulary: identical definitions for perfect order, cycle time, and cash-to-cash across tiers, combined with thread diagrams that show how each tier's Deliver connects to the next tier's Source. Effective use requires attention to version-specific definitions, configuration-aware benchmarking, and the mathematics of how reliability, cycle time, cost, and risk aggregate across tiers.

**Related Topics**

- SCOR Digital Standard Information Model and Metric Catalog
- SCOR Level 3 Process Mapping and Gap Analysis
- Perfect Order Rate and OTIF Measurement
- Cash-to-Cash Cycle Time and Network Working Capital
- Supply Chain Risk Quantification and Value at Risk
- Thread Diagrams and Supply Chain Configuration Strategy
- SCOR-Based Supplier Scorecards and Flow-Down Clauses
- GreenSCOR and Sustainability Metrics in Supplier Networks
- Benchmarking with Peer-Group Percentiles
- Balanced Scorecard Alignment with SCOR Metrics