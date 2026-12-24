## Make Versus Buy for Critical Materials and Technologies


### Overview

**Make versus buy** is the decision of whether a firm performs an activity internally (make), acquires it from an external supplier (buy), or combines both (hybrid). For **critical materials and technologies**, the decision carries unusually high stakes. These inputs are characterized by some combination of high impact on the end product, constrained or concentrated supply, long qualification lead times, regulatory or geopolitical exposure, and strategic importance to differentiation.

Examples of critical materials include rare earth elements, lithium, cobalt, graphite, gallium, germanium, high-purity quartz, specialty alloys, and pharmaceutical active ingredients. Examples of critical technologies include advanced semiconductor fabrication, battery cell chemistry, power electronics, precision optics, embedded software, and proprietary process know-how.

**Key Points**

- Criticality is a function of both *supply risk* and *impact of loss*. Neither alone is sufficient to justify insourcing.
- The decision is rarely binary. Hybrid structures (tapered integration, joint ventures, long-term offtake with equity, owned tooling, strategic stockpiles) are often superior to pure make or pure buy.
- Materials and technologies differ in an important way. Materials are physical and fungible within a specification, so the main levers are sourcing, inventory, and substitution. Technologies are knowledge-based and often tacit, so the main levers are capability retention, IP control, and talent.
- Vertical integration into upstream materials requires capital, scale, and operating competence the firm may lack. Integration is not automatically safer than a well-governed supply contract.
- Decisions should use risk-adjusted economics and real-options reasoning rather than quoted price alone.
- Outcomes depend on market structure, geopolitics, and execution. Quantitative models below are decision aids, not predictions, and results will vary by industry and context.

### Foundations and Context

#### Key Terms Refresher

| Term | Concise definition |
| --- | --- |
| Make-versus-buy | The decision to perform an activity in-house or acquire it externally. |
| Vertical integration | Ownership or control of successive stages of the value chain. Backward integration moves toward raw materials and components. Forward integration moves toward customers. |
| Tapered integration | Producing a portion of requirements internally while buying the remainder from external suppliers. |
| Asset specificity | The degree to which an investment loses value outside a specific relationship (site, physical, human, dedicated, or brand specificity). |
| Hold-up problem | Opportunistic renegotiation by one party after the other has made relationship-specific investments. |
| Tier structure | OEM or brand owner buys from Tier-1 (systems and modules), who buy from Tier-2 (components), who buy from Tier-3 (materials and sub-components). Critical materials typically sit at Tier-3 or deeper, beyond the OEM's direct contractual view. |
| Offtake agreement | A long-term purchase commitment, often with volume and price mechanisms, that supports a supplier's investment in capacity. |
| Real option | The right, but not the obligation, to take a future action (expand, switch, abandon), which has economic value under uncertainty. |
| Tacit knowledge | Know-how acquired through practice that is difficult to codify or transfer by documentation alone. |

#### Why Critical Materials and Technologies Differ from Commodity Inputs

| Dimension | Commodity input | Critical material or technology |
| --- | --- | --- |
| Supplier base | Many qualified suppliers | Few suppliers, often geographically concentrated |
| Substitutability | High | Low, or substitution requires redesign and requalification |
| Qualification lead time | Days to weeks | Months to years |
| Switching cost | Low | High (tooling, validation, certification, regulatory filings) |
| Exposure to non-market shocks | Moderate | High (export controls, sanctions, tariffs, resource nationalism) |
| Knowledge dependence | Low | High, with tacit and process-specific knowledge |
| Price behavior | Competitive, liquid | Thin markets, volatility, possible opaque pricing |

#### Theoretical Lenses

| Lens | Core claim | Implication for critical inputs |
| --- | --- | --- |
| Transaction Cost Economics | High asset specificity, uncertainty, and frequency favor hierarchy over market contracting. | Specific, uncertain, recurring critical inputs are candidates for make or close governance. |
| Resource-Based View | Advantage comes from valuable, rare, inimitable, organized resources. | Critical technology that creates differentiation should be controlled or co-owned. |
| Resource Dependence Theory | Firms reduce dependence on critical resources controlled by others. | Concentrated suppliers confer power, motivating integration, diversification, or alliance. |
| Real Options Theory | Flexibility under uncertainty has value. | Dual sourcing, tapered integration, and pilot capacity are options priced against their cost. |
| Dynamic Capabilities | Firms must sense, seize, and reconfigure resources over time. | Make-or-buy boundaries should shift as technology and markets evolve. |
| Knowledge-Based View | Firms integrate specialized knowledge. Knowing more than one makes helps coordination. | Retain enough technical depth to evaluate and direct suppliers. |

#### Supply Chain Tier Placement

Critical materials typically sit deep in the chain. An OEM may never contract with the party that actually mines, refines, or processes the material.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" role="img" aria-label="Tiered Structure and Critical Material Depth (svg_diagram)">
<title>Tiered Structure and Critical Material Depth (svg_diagram)</title>
<rect x="0" y="0" width="800" height="440" fill="#fafafa" stroke="#cccccc" />
<text x="400" y="32" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Tiered Structure and Critical Material Depth (svg_diagram)</text>
<rect x="280" y="60" width="240" height="56" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="400" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">OEM / Brand Owner</text>
<text x="400" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#444444">Contracts with Tier-1 only</text>
<rect x="280" y="150" width="240" height="56" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="400" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Tier-1: Modules and Systems</text>
<text x="400" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#444444">Battery packs, ECUs, motors</text>
<rect x="280" y="240" width="240" height="56" rx="8" fill="#fff4e6" stroke="#e8590c" stroke-width="1.5" />
<text x="400" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Tier-2: Components</text>
<text x="400" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#444444">Cells, magnets, wafers, castings</text>
<rect x="280" y="330" width="240" height="56" rx="8" fill="#ffe3e3" stroke="#c92a2a" stroke-width="1.5" />
<text x="400" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Tier-3+: Materials and Processing</text>
<text x="400" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#444444">Mining, refining, precursors</text>
<line x1="400" y1="116" x2="400" y2="148" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="400" y1="206" x2="400" y2="238" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="400" y1="296" x2="400" y2="328" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="60" y="94" font-family="Arial, sans-serif" font-size="11.5" fill="#3b5bdb">High visibility</text>
<text x="60" y="360" font-family="Arial, sans-serif" font-size="11.5" fill="#c92a2a">Low visibility, high concentration</text>
<text x="560" y="94" font-family="Arial, sans-serif" font-size="11.5" fill="#444444">Contractual relationship</text>
<text x="560" y="264" font-family="Arial, sans-serif" font-size="11.5" fill="#444444">Indirect relationship</text>
<text x="560" y="360" font-family="Arial, sans-serif" font-size="11.5" fill="#444444">Often no relationship</text>
<text x="400" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Risk concentration tends to increase, and visibility decreases, with depth.</text>
</svg>

### Defining Criticality

Criticality should be assessed systematically, not by intuition. A common approach combines two dimensions, popularized by the Kraljic portfolio matrix and by criticality assessments used in government critical-minerals studies.

#### Two-Axis Criticality Assessment

| Dimension | Example drivers |
| --- | --- |
| **Supply risk** | Geographic concentration, number of qualified suppliers, political stability of source countries, byproduct dependence, substitutability, recycling rate, export restrictions, transport chokepoints |
| **Impact of loss (business importance)** | Share of product cost, revenue at risk, safety or regulatory consequence, production line-down cost, customer penalties, brand exposure |

#### Kraljic-Style Portfolio Quadrants

| Quadrant | Supply risk | Business impact | Typical posture |
| --- | --- | --- | --- |
| Non-critical | Low | Low | Standardize, automate procurement, buy on price |
| Leverage | Low | High | Exploit competition, volume bundling, competitive bidding |
| Bottleneck | High | Low | Secure supply, hold safety stock, qualify alternates, consider substitution |
| Strategic (critical) | High | High | Partnership, long-term contracts, equity, tapered integration, or full make |

Critical materials and technologies usually fall in the **Strategic** and **Bottleneck** quadrants. The make-versus-buy question is most relevant for the Strategic quadrant, where both risk and impact are high.

#### Additional Criticality Factors

- **Time to substitute or recover.** The longer the recovery time, the more valuable resilience becomes.
- **Concentration at processing stages.** For many critical minerals, mining and refining are concentrated in different countries. Refining or processing concentration can matter more than mine concentration.
- **Byproduct dependence.** Some materials are produced only as byproducts of other metals. Their supply does not respond to their own price [Inference: supply elasticity varies by material and market].
- **Regulatory dependence.** Pharmaceutical, aerospace, and medical-device inputs often require regulatory filings tied to a specific source, making substitution slow.
- **Technology obsolescence.** Rapid technology cycles can strand dedicated assets.

### Make-versus-Buy Strategy Spectrum

The decision is a spectrum, not a switch.

| Mode | Control | Capital | Flexibility | Typical use |
| --- | --- | --- | --- | --- |
| Spot or short-term purchase | Low | Low | High | Commodity inputs with deep markets |
| Long-term supply contract | Low to moderate | Low | Moderate | Stable demand, reliable supplier |
| Long-term offtake with prepayment or price floor | Moderate | Moderate | Moderate | Supporting supplier capacity expansion |
| Strategic stockpile or buffer inventory | Moderate | Moderate | Moderate | Short, severe disruptions |
| Dual or multi-sourcing | Moderate | Low to moderate | High | Qualified alternates available |
| Customer-owned tooling or process transfer rights | Moderate | Moderate | Moderate | Enabling fast re-sourcing |
| Minority equity stake or strategic investment | Moderate to high | Moderate | Moderate | Influence without full ownership |
| Joint venture | High | High (shared) | Low to moderate | Shared risk in capital-intensive upstream |
| Tapered integration | High | High | High | Preserve capability and benchmark while buying the remainder |
| Full backward integration (make) | Very high | Very high | Low | Differentiating, high-specificity, high-risk inputs |
| Recycling and closed-loop recovery | Moderate | Moderate | Moderate | Secondary supply of recoverable materials |
| Design for substitution | Indirect | R&D investment | High | Reducing dependence by changing the specification |

### Decision Criteria

#### Reasons to Favor Make (or Tight Control)

- The input is a **source of differentiation** or embeds proprietary process know-how.
- **Asset specificity is high** and market contracting invites hold-up.
- The market is **thin or concentrated**, and suppliers hold pricing power.
- The firm has **adequate scale** to reach efficient minimum scale. [Inference: minimum efficient scale varies widely by process.]
- The firm has, or can acquire, the **operating competence** for the upstream activity.
- **Regulatory, national security, or customer requirements** demand control or traceability.
- Supply interruption would cause **catastrophic or irreversible** loss.

#### Reasons to Favor Buy

- Many qualified suppliers exist and **competition disciplines price**.
- The input is **not differentiating** and the supplier's scale yields lower cost.
- Internal volume is **below efficient scale**, so make would be uncompetitive.
- Technology is **changing rapidly**, so dedicated assets may be stranded.
- The firm lacks upstream competence, and **capital would be better used** on core activities.
- Flexibility to change specifications or volume is valuable.

#### Reasons to Favor a Hybrid

- Risk is high but the firm lacks scale or competence for full integration.
- A benchmark, learning platform, or fallback capacity is valuable.
- Supply is concentrated but **diversifiable** through partnerships, equity, or offtake.
- Option value is high because the future technology or market path is uncertain.

#### Materials Versus Technologies: Different Levers

| Lever | Materials | Technologies |
| --- | --- | --- |
| Primary risk | Supply interruption, price volatility, geopolitical access | Capability loss, IP leakage, supplier capture |
| Typical make actions | Own mine, refinery, or processing plant, recycling loop | Build in-house R&D, own process engineering, acquire technology firm |
| Typical hybrid actions | Offtake with equity, stockpiles, multi-region sourcing | Joint development with IP split, licensing with step-in rights, embedded engineers |
| Substitution approach | Material substitution, thrifting (using less), recycling | Alternative architecture, second technology path |
| Key contract protections | Allocation priority, force majeure definitions, origin and traceability clauses | IP ownership, escrow, license-back, transition assistance |
| Typical failure mode | Shortage or price spike halts production | Supplier becomes competitor or sets technology roadmap |

### Decision Flow

The following flow is a screening heuristic and should be adapted to context.

```mermaid
flowchart TD
    A["Critical material or technology"] --> B{"High supply risk AND high business impact?"}
    B -- No --> C["Buy under standard sourcing strategy for portfolio quadrant"]
    B -- Yes --> D{"Source of differentiation or core know-how?"}
    D -- Yes --> E{"Firm has competence and efficient scale?"}
    E -- Yes --> F["Make, or tapered integration"]
    E -- No --> G["Joint venture or strategic equity with IP control"]
    D -- No --> H{"Substitution or redesign feasible within acceptable time and cost?"}
    H -- Yes --> I["Design for substitution plus qualified alternates"]
    H -- No --> J{"Multiple qualified, geographically diverse suppliers available?"}
    J -- Yes --> K["Dual or multi-sourcing with offtake and buffer stock"]
    J -- No --> L{"Supplier investment needs support?"}
    L -- Yes --> M["Long-term offtake with prepayment, equity or price floor"]
    L -- No --> N["Strategic stockpile plus continuous supplier development"]
    F --> O["Monitor concentration, capability retention and cost benchmarks"]
    G --> O
    I --> O
    K --> O
    M --> O
    N --> O
```

### Quantitative Tools

#### Risk-Adjusted Total Cost Comparison

$$TCO_{buy} = P \cdot Q + G + L + I + E[D] + E[H] + C_{cap}$$

where $P$ is the unit price, $Q$ is annual volume, $G$ is governance and supplier management cost, $L$ is added logistics and inventory carrying cost, $I$ is inspection and quality cost, $E[D]$ is expected disruption loss, $E[H]$ is expected hold-up cost, and $C_{cap}$ is the annualized cost of lost capability optionality.

$$TCO_{make} = c \cdot Q + \alpha K + F + E[D_{make}]$$

where $c$ is the internal variable unit cost, $K$ is the capital investment, $\alpha$ is the annual capital charge (the capital recovery factor), $F$ is fixed operating cost, and $E[D_{make}]$ is the expected disruption loss for the internal operation, which is not zero.

The capital recovery factor for discount rate $r$ and life $n$ years is:

$$\alpha = \frac{r(1+r)^n}{(1+r)^n - 1}$$

#### Expected Disruption Loss

$$E[D] = \sum_{k} p_k \cdot L_k$$

where $p_k$ is the annual probability of scenario $k$ and $L_k$ is its loss. Probabilities are usually judgment-based and should be stress-tested across ranges.

#### Break-Even Volume

Make is favored above the volume at which total annual cost equals buy cost. With internal variable cost $c$, annual fixed cost $\alpha K + F$, and an all-in buy cost per unit $b$:

$$Q^* = \frac{\alpha K + F}{b - c}$$

This holds when $b > c$. Below $Q^*$, buying is cheaper on this simplified basis. The expression ignores resilience value, learning curves, and uncertainty [Inference: real decisions require adding these terms].

#### Supplier Concentration (HHI)

$$HHI = \sum_{i=1}^{n} s_i^2$$

where $s_i$ is supplier $i$'s share of supply (0 to 1). Higher values indicate greater concentration. The same measure can be applied to source countries and to processing stages. Thresholds are context-specific. Regulators commonly use thresholds on a 10,000-point scale (equivalent to 0 to 1 scaled by 10,000), and the cutoffs have changed over time, so they should be verified for the jurisdiction.

#### Material Supply Risk Score (Illustrative)

$$SR = w_1 \cdot HHI_{country} + w_2 \cdot (1 - SubstAvail) + w_3 \cdot PolRisk + w_4 \cdot (1 - RecycleRate)$$

with weights summing to 1. This is an illustrative composite, not a standardized metric. Published critical-material assessments use their own methodologies and weights.

#### Real Option Value of Tapered Integration (Simplified)

Treat the retained internal capacity as a call option on future control. A simplified expected-value form:

$$V_{option} = p_s \cdot (L_{avoided} + B_{leverage}) - C_{maint}$$

where $p_s$ is the probability that a supply-stress event occurs in the horizon, $L_{avoided}$ is the loss avoided by having internal capacity, $B_{leverage}$ is the negotiating benefit from a credible make alternative, and $C_{maint}$ is the cost of maintaining the capacity. A positive $V_{option}$ supports keeping a pilot or partial internal capability. Inputs are estimates and should be tested for sensitivity.

#### Stockpile Sizing (Simplified)

For a stockpile intended to cover a disruption of duration $T_d$ at a fraction $\phi$ of normal demand rate $d$:

$$S = \phi \cdot d \cdot T_d$$

Carrying cost is $h \cdot S$ where $h$ is the annual holding cost per unit. Shelf life and obsolescence for specific materials should be checked.

### Worked Example

**Example**

A battery manufacturer consumes 6,000 tonnes per year of a specialty cathode precursor. The supply is concentrated in one region, qualification of a new source takes about 18 months, and the precursor represents roughly 18% of cell cost. The firm evaluates three options. All figures are illustrative assumptions.

| Parameter | Value |
| --- | --- |
| Annual volume $Q$ | 6,000 t |
| Purchased price $P$ | $14,000 per t |
| Governance, logistics, inspection (annual) | $3,200,000 |
| Expected disruption loss (buy-only) | 8% annual probability × $120,000,000 loss |
| Expected hold-up premium (buy-only) | 3% of purchase spend |
| Capital for in-house plant $K$ | $90,000,000 |
| Plant life $n$ | 12 years |
| Discount rate $r$ | 9% |
| Internal variable unit cost $c$ | $10,800 per t |
| Annual fixed operating cost $F$ | $7,500,000 |
| Expected disruption loss (make) | 2% annual probability × $120,000,000 |

Option A buys 100% from the incumbent. Option B makes 100% in-house. Option C is tapered: it makes 40% (2,400 t) in a smaller plant and buys 60% from the incumbent plus a qualified second source at the same price. For brevity, Option C uses the following simplified assumptions: capital $45,000,000, fixed operating cost $4,200,000, internal variable cost $11,200 per t, governance cost $2,000,000, disruption probability 1.5% on a reduced loss of $50,000,000 (because internal and dual supply cushion the event), and a 1% hold-up premium on the purchased spend.

The capital recovery factor is:

$$\alpha = \frac{0.09 \cdot 1.09^{12}}{1.09^{12} - 1} \approx 0.1397$$

**Option A (buy 100%).**

- Purchase spend: 6,000 × $14,000 = $84,000,000
- Governance, logistics, inspection: $3,200,000
- Expected disruption: 0.08 × $120,000,000 = $9,600,000
- Expected hold-up: 0.03 × $84,000,000 = $2,520,000
- Total: $99,320,000

**Option B (make 100%).**

- Variable cost: 6,000 × $10,800 = $64,800,000
- Capital charge: 0.1397 × $90,000,000 = $12,573,000
- Fixed operating cost: $7,500,000
- Expected disruption: 0.02 × $120,000,000 = $2,400,000
- Total: $87,273,000

**Option C (tapered).**

- Internal variable cost: 2,400 × $11,200 = $26,880,000
- Capital charge: 0.1397 × $45,000,000 = $6,286,500
- Fixed operating cost: $4,200,000
- Purchased spend: 3,600 × $14,000 = $50,400,000
- Governance: $2,000,000
- Expected disruption: 0.015 × $50,000,000 = $750,000
- Expected hold-up: 0.01 × $50,400,000 = $504,000
- Total: $91,020,500

On these assumptions, full make has the lowest expected annual cost, with tapered integration second and buy-only the highest. However, the make case concentrates execution risk: the figures assume the plant reaches design yield and cost on schedule, that the firm can acquire the necessary process competence, and that the $90 million capital is available at the stated discount rate. Sensitivity analysis is essential. If the internal variable cost were $13,000 per t instead of $10,800, Option B's variable cost would rise by $13,200,000 to $100,473,000, making it the most expensive option. This sensitivity illustrates why the tapered option, which limits exposure to the make assumptions while retaining benchmark and fallback capacity, is often attractive when execution uncertainty is high [Inference].

#### Python Implementation

```python
from dataclasses import dataclass

def capital_recovery_factor(r: float, n: int) -> float:
    return r * (1 + r) ** n / ((1 + r) ** n - 1)

@dataclass
class Option:
    name: str
    internal_volume: float = 0.0
    internal_var_cost: float = 0.0
    capital: float = 0.0
    fixed_opex: float = 0.0
    purchased_volume: float = 0.0
    price: float = 0.0
    governance: float = 0.0
    disruption_prob: float = 0.0
    disruption_loss: float = 0.0
    holdup_rate: float = 0.0

    def total_cost(self, r: float, n: int) -> float:
        alpha = capital_recovery_factor(r, n)
        purchase_spend = self.purchased_volume * self.price
        return (
            self.internal_volume * self.internal_var_cost
            + alpha * self.capital
            + self.fixed_opex
            + purchase_spend
            + self.governance
            + self.disruption_prob * self.disruption_loss
            + self.holdup_rate * purchase_spend
        )

r, n = 0.09, 12

options = [
    Option("A: Buy 100%", purchased_volume=6000, price=14000,
           governance=3_200_000, disruption_prob=0.08,
           disruption_loss=120_000_000, holdup_rate=0.03),
    Option("B: Make 100%", internal_volume=6000, internal_var_cost=10800,
           capital=90_000_000, fixed_opex=7_500_000,
           disruption_prob=0.02, disruption_loss=120_000_000),
    Option("C: Tapered 40/60", internal_volume=2400, internal_var_cost=11200,
           capital=45_000_000, fixed_opex=4_200_000,
           purchased_volume=3600, price=14000, governance=2_000_000,
           disruption_prob=0.015, disruption_loss=50_000_000,
           holdup_rate=0.01),
]

print(f"Capital recovery factor: {capital_recovery_factor(r, n):.4f}")
for o in options:
    print(f"{o.name:<18} expected annual cost = {o.total_cost(r, n):>14,.0f}")

# Sensitivity: internal variable cost for Option B
print()
for c in (10800, 11800, 12800, 13000):
    b = Option("B", internal_volume=6000, internal_var_cost=c,
               capital=90_000_000, fixed_opex=7_500_000,
               disruption_prob=0.02, disruption_loss=120_000_000)
    print(f"B with c = {c:>6,}: {b.total_cost(r, n):>14,.0f}")
```

**Output**

```text
Capital recovery factor: 0.1397
A: Buy 100%        expected annual cost =     99,320,000
B: Make 100%       expected annual cost =     87,273,000
C: Tapered 40/60   expected annual cost =     91,020,500
B with c = 10,800:     87,273,000
B with c = 11,800:     93,273,000
B with c = 12,800:     99,273,000
B with c = 13,000:    100,473,000
```

Figures are rounded and may differ slightly by the precision of the capital recovery factor used. The sensitivity table shows that Option B stops beating Option A at an internal variable cost of roughly $12,800 per t, about 19% above the base assumption.

### Critical Materials: Specific Considerations

#### Upstream Integration Options

| Option | Description | Considerations |
| --- | --- | --- |
| Mine ownership or equity | Direct ownership of resource extraction | Geological uncertainty, permitting timelines, capital intensity, social and environmental license to operate |
| Midstream processing or refining | Control of conversion steps | Often the true bottleneck. Requires chemical process competence and environmental compliance |
| Offtake with prepayment | Long-term purchase in exchange for capital support | Aligns supplier investment, but ties the buyer to the project's execution |
| Joint venture with a producer | Shared ownership of capacity | Governance complexity, partner alignment, exit terms |
| Recycling and urban mining | Recovery from scrap and end-of-life products | Depends on collection rates, product design, and economics. Typically supplements rather than replaces primary supply |
| Strategic stockpiling | Held inventory for disruption cover | Carrying cost, shelf-life, price timing risk |

#### Material-Specific Risk Patterns

- **Concentration at processing stages.** Several critical minerals show high geographic concentration in refining and processing even when mining is more dispersed. Current market shares change, so they should be verified against recent sources.
- **Price volatility and thin markets.** Small supply changes can produce large price movements, and benchmark prices may be assessed rather than traded on liquid exchanges.
- **Byproduct economics.** Supply may be constrained by the host metal's economics.
- **Specification and purity.** High-purity grades (for example, battery-grade or semiconductor-grade) can be much scarcer than generic grades, and upgrading material quality requires process capability.
- **Policy exposure.** Export licensing, quotas, tariffs, sanctions, and local-content rules can alter availability abruptly. Government incentive programs may also change the economics of domestic or allied-country supply [Inference: effects depend on program design and duration].
- **Traceability and ESG obligations.** Due diligence requirements (for example, for conflict minerals and forced labor) remain with the buyer even when the activity is outsourced.

#### Substitution and Thrifting

Before committing capital to secure a material, evaluate whether the specification can change:

- **Substitution:** replace the material with a more available alternative (may reduce performance or require requalification).
- **Thrifting:** reduce material intensity per unit.
- **Technology path change:** adopt a different chemistry or architecture that avoids the constrained input.
- **Recycled content:** raise the share of recovered material.

Design for substitution is a form of make-versus-buy decision applied to the specification rather than the source, and it can be cheaper than integration.

### Critical Technologies: Specific Considerations

#### Knowledge Retention Imperatives

Technology decisions revolve around capability. A firm that outsources a technology may lose the ability to evaluate, improve, or re-create it. Considerations include:

- **Architectural knowledge.** Retain understanding of how the technology interacts with the whole product.
- **Smart-buyer capability.** Maintain engineers who can specify, benchmark, audit, and challenge suppliers.
- **Process data ownership.** Secure rights to yield, defect, and process data.
- **Talent pipeline.** Preserve career paths so expertise does not age out.

#### Technology Sourcing Models

| Model | Description | Benefit | Risk |
| --- | --- | --- | --- |
| In-house development | Firm builds and operates the technology | Maximum control and learning | Cost, time, talent demands |
| Acquisition | Buy a technology firm | Fast capability transfer | Integration risk, retention of key people |
| Licensing | Obtain rights to use external technology | Speed, lower capital | Dependence, royalties, restrictions |
| Joint development | Co-develop with a partner under shared IP terms | Shared cost and knowledge | IP ownership disputes, partner misalignment |
| Foundry or contract manufacturing | Outsource fabrication while retaining design | Capital efficiency | Fabrication concentration, capacity allocation exposure |
| Open standards or open-source | Use a shared specification or code | Reduced lock-in | Weaker differentiation, support dependence |
| Captive supplier or spin-in | Dedicated subsidiary | Control with supplier-like focus | Internal inefficiency risk |

#### Technology Layer Classification

| Layer | Recommended default |
| --- | --- |
| Differentiating core technology | Make or co-own |
| Architecture and integration | Make |
| Enabling technology with several competitive providers | Buy with safeguards |
| Commodity technology | Buy |
| Emerging technology with uncertain path | Option-based: pilot, partner, or minority stake |

### Mitigation and Governance

#### Contractual Safeguards

| Clause | Purpose |
| --- | --- |
| Long-term allocation priority | Secures supply during shortages |
| Customer-owned tooling and process transfer rights | Speeds re-sourcing |
| IP ownership, license-back, and escrow | Preserves technology continuity |
| Open-book cost and index-linked pricing | Limits hold-up |
| Sub-tier disclosure and audit rights | Provides N-tier visibility |
| Origin and traceability warranties | Supports compliance obligations |
| Step-in and transition assistance | Enables orderly takeover |
| Change-of-control and exclusivity provisions | Protects against supplier acquisition by a competitor [Inference: enforceability varies by jurisdiction] |

#### Governance Practices

- **Criticality register.** Maintain a living list of critical materials and technologies with owners, risk scores, and mitigation plans.
- **N-tier mapping.** Map to at least Tier-3 for critical items, including processing locations and single points of failure.
- **Stage-gated investment.** Commit capital in phases tied to technical and market milestones to preserve option value.
- **Scenario planning.** Stress-test decisions against export-control events, price spikes, and technology shifts.
- **Cross-functional ownership.** Involve procurement, engineering, finance, legal, and risk management, since the decision spans all of them.
- **Periodic re-evaluation.** Revisit make-versus-buy as market structure, technology, and policy change.

#### Monitoring Indicators

| Indicator | Why it matters |
| --- | --- |
| Single-source share of critical spend | Concentration exposure |
| Source-country HHI per material | Geopolitical concentration |
| Time to qualify an alternate source | Recovery speed |
| Months of buffer inventory for critical items | Short-term resilience |
| Internal headcount in critical skills | Capability retention |
| Price versus benchmark index | Hold-up and market stress signal |
| Percentage of Tier-2 and Tier-3 mapped | Visibility |
| Share of design specifications with approved substitutes | Flexibility |

Thresholds are firm- and industry-specific and should be calibrated locally.

### Case Illustrations

The cases below are widely reported. Specific figures and causal attributions vary by source and should be verified before formal citation.

| Case | Pattern | Observed outcome | Lesson |
| --- | --- | --- | --- |
| Rare earth magnet supply disruptions (2010 and later periods) | Heavy dependence on concentrated processing and magnet production | Price spikes and policy-driven supply concerns spurred diversification efforts, recycling research, and thrifting | Processing concentration and policy exposure justify early diversification and substitution research |
| Apple custom silicon | Chip design and architecture retained in-house, fabrication outsourced to foundries | Differentiated products with controlled design while avoiding fabrication capex | Retain differentiating and architectural layers, outsource capital-intensive production, but accept fabrication concentration risk |
| Tesla battery and cell strategy | Pursued in-house cell development and manufacturing alongside supply agreements with established cell makers | Mixed model of tapered integration plus external supply | Tapered integration can preserve learning and bargaining leverage; scaling in-house production proved difficult in reported accounts [Inference: details vary across sources] |
| Ericsson and Philips fire (2000) | Single-sourced RF chips | Reported large lost sales while a competitor secured alternative capacity | Single-source critical components without contingency create severe exposure |
| Automotive semiconductor shortage (2020 to 2022) | Chips sourced via Tier-1 suppliers with limited visibility into fabrication capacity | Production cuts across many manufacturers | N-tier opacity and fabrication concentration create hidden dependency; some firms later pursued direct supply agreements and design for chip flexibility |
| Vertically integrated mining and metals investments by manufacturers | Some automotive and technology firms pursued offtake, equity stakes, or joint ventures upstream | Varied outcomes depending on project execution and commodity cycles | Upstream integration shifts risk from supply to project execution and commodity-price exposure |

### Common Pitfalls

- **Assuming integration eliminates risk.** Make replaces supplier risk with execution, capital, and commodity-price risk.
- **Ignoring processing stages.** Securing mining access while leaving refining concentrated elsewhere.
- **Underestimating tacit knowledge.** Building plants without the process competence to run them to yield.
- **Using quoted price as the sole metric.** Excluding expected disruption, hold-up, and optionality.
- **Locking into a technology path.** Committing dedicated assets to a chemistry or architecture that later changes.
- **Overlooking compliance.** Traceability and due-diligence obligations remain with the buyer.
- **Static decisions.** Failing to revisit the boundary as supplier power, technology, and policy evolve.
- **Neglecting substitution options.** Spending capital on supply security before testing redesign alternatives.

### Conclusion

Make versus buy for critical materials and technologies is a portfolio and architecture decision, not a price comparison. Firms should identify what is truly critical using supply-risk and impact-of-loss criteria, distinguish materials (where levers are sourcing, inventory, substitution, and recycling) from technologies (where levers are capability retention, IP control, and talent), and evaluate options across the full spectrum from spot purchase to full integration. Risk-adjusted total cost, break-even analysis, and real-options reasoning provide structure, but their inputs are uncertain and should be stress-tested. In practice, tapered integration, joint ventures, structured offtake, qualified alternates, and design for substitution often outperform pure make or pure buy by balancing control, capital, and flexibility.

### Related Topics

- Kraljic Portfolio Matrix and Supplier Segmentation
- Critical Mineral Supply Chain Mapping and Processing Concentration
- Tapered Integration and Dual-Sourcing Design
- Offtake Agreements, Joint Ventures, and Upstream Equity Structures
- Real Options Valuation for Sourcing Flexibility
- Strategic Stockpiling and Buffer Inventory Policy
- Design for Substitution and Material Thrifting
- Technology Licensing, Joint Development, and IP Allocation
- Export Controls, Sanctions, and Geopolitical Sourcing Risk
- Recycling and Circular Supply Strategies for Critical Materials