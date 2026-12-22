## Kraljic Portfolio Matrix and Extensions


The Kraljic portfolio matrix is a purchasing portfolio model, introduced by Peter Kraljic in a 1983 Harvard Business Review article, that classifies purchased items into four groups by two dimensions. The first is **profit impact** (how much the item matters to cost, quality, and business results). The second is **supply risk** (how difficult and exposed the supply market is, which Kraljic framed as the complexity of the supply market). The four groups are non-critical, leverage, bottleneck, and strategic items, and each calls for a different sourcing posture. The extensions are later models and refinements that add buyer and supplier power, relationship attributes, specifications, sustainability, supplier-side perspectives, quantitative risk, and time.

In a tiered supply chain, the original equipment manufacturer (OEM) sells to the end customer, Tier 1 suppliers sell directly to the OEM, Tier 2 suppliers sell to Tier 1, and Tier 3 suppliers provide components, materials, and process inputs. The matrix is usually applied to what the OEM buys directly, but supply risk often originates at lower tiers. A Tier 1 module with many qualified assemblers can still be a bottleneck if it depends on a scarce Tier 3 material or a single foundry. A tier-aware use of the matrix therefore scores items across the bill of materials (BOM), not only at the first tier, and uses the result to choose the contracting model between tiers.

### Introduction and Scope

The matrix answers three practical questions for every purchased item, category, or supplier relationship:

1. **How much attention does it deserve?** Profit impact and risk determine where scarce sourcing effort goes.
2. **What posture fits?** Exploit buying power, secure supply, simplify, or partner.
3. **What would change the answer?** Market shifts, design changes, supplier consolidation, and regulation can move an item to a different quadrant.

**Key Points**

- The model segments purchases on two dimensions and prescribes a differentiated strategy per segment. It exists to avoid applying one approach, such as competitive bidding, to everything.
- Kraljic's original method has four stages: classification, market analysis, strategic positioning, and action plans. The 2×2 grid covers only the first stage. Many practitioners stop there and skip the later stages that carry the strategy.
- Supply risk in the model is mainly about **structural difficulty of sourcing** (few suppliers, high switching cost, scarcity, technology change). It is not the same as an enterprise risk estimate of probability times loss. The two should be kept distinct.
- Profit impact is broader than spend. A low-cost part that stops a production line can have a high impact.
- Classification is a judgment supported by data. Threshold choice, weights, and the unit of analysis (item, category, supplier, or item–supplier pair) change the result.
- Positions are not permanent. Standardization, qualification of alternates, supplier consolidation, and market shocks all move items between quadrants.
- Extensions add what the 2×2 omits: power and dependence, relationship strength and attractiveness, specifications, sustainability, supplier perspectives, and quantified risk.
- In multi-tier structures, an item's effective risk can be higher than its own market suggests because of sub-tier dependencies. Scoring only Tier 1 items understates exposure.
- Numeric thresholds, weights, time allocations, and durations in this material are illustrative. Actual values vary by industry, category, market conditions, and organizational policy.

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Purchasing portfolio model** | A framework that classifies purchases or supplier relationships into segments with different strategies. |
| **Profit impact** | The effect of an item on cost, margin, quality, and business results. Often proxied by spend share, share of product cost, and disruption consequence. |
| **Supply risk / supply market complexity** | The difficulty and exposure of securing supply, driven by scarcity, concentration, entry barriers, switching difficulty, technology change, and logistics. |
| **Non-critical items** | Low impact, low risk. Many suppliers, easy substitution. |
| **Leverage items** | High impact, low risk. Significant spend with many alternatives. |
| **Bottleneck items** | Low impact, high risk. Modest spend but hard to source or substitute. |
| **Strategic items** | High impact, high risk. Important to results and hard to replace. |
| **Positioning (exploit / balance / diversify)** | Kraljic's third-stage choice based on relative buyer and supplier strength. |
| **Buyer power / supplier power** | The ability of each party to influence terms, rooted in the other's dependence on it. |
| **Dependence** | The extent to which a party needs the other's resources and lacks alternatives. |
| **Interdependence** | Mutual dependence of buyer and supplier. |
| **Switching cost** | Cost and time to change supplier, including qualification, tooling, requalification, and ramp-up. |
| **Qualified source** | A supplier that has passed approval and can ship in production, as opposed to one that merely exists in the market. |
| **Single / dual / multi-source** | One, two, or three-plus qualified suppliers for an item. |
| **TCO** | Total cost of ownership: all costs of acquiring, using, and disposing of an item. |
| **BOM explosion** | Expanding a product structure into its components and sub-components to find where an input is used. |
| **Effective (derived) risk** | An item's supply risk after accounting for the risk it inherits from its sub-tier inputs. |
| **Directed buy** | An arrangement where the OEM selects and negotiates with a lower-tier supplier and directs a higher-tier supplier to buy from it. |
| **Free-issue material** | Material the OEM buys and supplies at no charge to a supplier for conversion. |
| **Preferred customer status** | A buyer's standing with a supplier, affecting allocation, responsiveness, and access to innovation. |
| **AHP** | Analytic hierarchy process: a method for deriving criterion weights from pairwise comparisons. |
| **Borderline band** | A zone around a quadrant threshold within which small scoring changes flip the classification. |
| **Safety stock** | Buffer inventory held against demand and lead-time variability. |
| **HHI** | Herfindahl–Hirschman Index: the sum of squared supplier shares (in percent), from near 0 to 10,000. The effective number of suppliers is $10{,}000/\text{HHI}$. |

### Origins and the Original Method

Kraljic argued that purchasing should evolve into supply management, and described stages of maturity from purchasing, to materials management, to sourcing management, to supply management. The portfolio model was offered as a tool for the higher stages, where purchasing contributes to competitive strategy and supply risk is managed deliberately.

#### The Four Stages

```mermaid
flowchart LR
    A["1. Classification: list items, score profit impact and supply complexity"] --> B["2. Market analysis: compare buyer strength and supplier strength"]
    B --> C["3. Strategic positioning: exploit, balance, or diversify"]
    C --> D["4. Action plans: volume, supplier, price, inventory, contracts"]
    D --> E["Monitor and reposition"]
    E -. "Annual review or trigger event" .-> A
```

| Stage | Purpose | Typical outputs |
| --- | --- | --- |
| **1. Classification** | Place each item on the two dimensions | Item list with scores and quadrant |
| **2. Market analysis** | Assess supplier strength (capacity, financial position, market share, cost structure) against the buyer's strength (volume, share of supplier's capacity, price sensitivity, ability to make or switch) | Strength comparison per critical item |
| **3. Strategic positioning** | Choose a posture: exploit buying power where the buyer is strong, balance where strength is similar, diversify where the supplier is strong | Positioning decision |
| **4. Action plans** | Translate posture into concrete moves on volume, supplier mix, price, inventory, and contracts | Sourcing plans with owners and timelines |

#### Dimension Factors

Kraljic described profit impact through factors such as the volume purchased, the share of total purchase cost, and the effect on product quality or business growth. For supply complexity he named factors such as scarcity, the pace of technology or materials substitution, entry barriers, logistics cost or complexity, and monopoly or oligopoly conditions. Later users have broadened both lists.

#### Orientation Note

Kraljic's original exhibit and modern renditions arrange the axes differently. Most modern diagrams place supply risk on the vertical axis and profit impact on the horizontal axis, giving bottleneck (top left), strategic (top right), non-critical (bottom left), and leverage (bottom right). This material uses that orientation.

### The Four Quadrants

| Quadrant | Impact | Risk | Typical items (tiered-chain examples) | Primary goal |
| --- | --- | --- | --- | --- |
| **Non-critical** | Low | Low | Labels, standard fasteners, packaging, cleaning supplies | Reduce transaction cost and effort |
| **Leverage** | High | Low | Standard machined parts, commodity castings, standard electronic components with many sources | Minimize TCO using competition and volume |
| **Bottleneck** | Low | High | Sole-source custom connectors, specialty seals, legacy parts, low-volume materials | Assure supply at acceptable cost |
| **Strategic** | High | High | Custom control modules, proprietary-tooled castings, safety-critical subsystems | Secure advantage and continuity through partnership |

#### Strategy Detail by Quadrant

| Dimension | Non-critical | Leverage | Bottleneck | Strategic |
| --- | --- | --- | --- | --- |
| **Posture** | Simplify and automate | Exploit buying power | Secure supply, reduce dependency | Partner and co-develop |
| **Typical levers** | Standardize specifications, catalogs, procure-to-pay automation, supplier consolidation, purchasing cards, vendor-managed inventory or consignment | Competitive bidding, volume bundling across sites, e-auctions, index-linked pricing, periodic market re-tests, dual or multi-sourcing | Buffer stock, longer contracts, qualification of alternates, redesign or standardization to remove the dependency, capacity reservation | Early supplier involvement, joint roadmaps, open-book or target costing, gain-sharing, continuity rights, executive sponsorship |
| **Sourcing configuration** | One or two suppliers, or a distributor | Three or more qualified suppliers, or two with a volume split | At least two qualified sources if feasible, even when one is active | One or two suppliers with continuity plans |
| **Contract form** | Catalog or framework, short term | Fixed or indexed price with volume tiers, 1 to 3 years | Supply assurance, last-time-buy, step-in, 3 to 5+ years | Long-term agreement with joint governance, 5 to 10+ years |
| **Relationship** | Transactional | Arm's length, competitive | Managed dependency | Partnership |
| **Inventory approach** | Automated replenishment, consignment | Lean, bid-driven | Higher safety stock | Shared forecasts and joint planning |
| **Typical KPIs** | Process cost per order, contract compliance, supplier count | Price versus index, TCO trend, savings realized | Coverage days, number of qualified sources, lead time | Joint improvement results, innovation, continuity, TCO |
| **Typical failure mode** | Over-managing low-value items, or missing creeping risk | Price-only bidding that degrades quality or damages supplier health, or ignoring tightening markets | Paying large premiums without building alternatives, accepting supplier dominance | Complacency, lock-in, hold-up, relying on goodwill instead of contract structure |

The indicative durations and configurations above are conventions, not rules. Adapt them to market cycles, qualification effort, and policy.

### Scoring and Positioning Mechanics

#### Weighted Two-Dimension Scores

Each dimension is scored from several factors. With factor scores $x_{ia}$ for impact and $y_{ib}$ for risk, and weights summing to 1:

$$I_i = \sum_{a} w_a\, x_{ia}, \qquad R_i = \sum_{b} v_b\, y_{ib}, \qquad \sum_a w_a = \sum_b v_b = 1$$

Scores of 1 to 5 are common. A threshold (often the scale midpoint 3.0, or a locally calibrated value) divides the quadrants.

#### Factor Catalog and Data Sources

| Dimension | Factor | Typical evidence |
| --- | --- | --- |
| **Profit impact** | Share of total spend | Spend analysis |
|  | Share of product cost or BOM cost | BOM costing |
|  | Effect on quality, safety, or performance | Engineering and quality data |
|  | Disruption consequence (line stop, lost revenue, penalties) | Operations and finance estimates |
|  | Growth in volume or strategic product linkage | Forecasts, portfolio plans |
|  | Regulatory or safety criticality | Compliance records |
| **Supply risk** | Number of qualified suppliers | Approved supplier list |
|  | Supplier concentration | Market shares, HHI |
|  | Entry barriers and qualification lead time | Engineering and quality qualification records |
|  | Switching difficulty (tooling, requalification, certification) | Transition cost estimates |
|  | Scarcity and capacity tightness | Market intelligence, allocation notices |
|  | Price volatility | Index history |
|  | Technology change and obsolescence | Supplier roadmaps, lifecycle status |
|  | Geographic and logistics exposure | Lane and origin data |
|  | Supplier financial health | Credit and financial reports |
|  | Sub-tier dependency | BOM and supplier disclosures |

#### Composite Impact Beyond Spend

Spend share alone can misrank items. A composite combines spend share with the share of margin exposed to a disruption:

$$I_i^{comp} = \alpha\, s_i + \beta\, m_i, \qquad \alpha + \beta = 1$$

where $s_i$ is the item's share of total spend and $m_i$ is the share of total margin that depends on the item.

**Example**

Item X is a connector with 0.3% of spend that supports product lines generating 12% of margin. Item Y is a commodity part with 6% of spend that supports 1% of margin. With $\alpha = \beta = 0.5$:

- Item X: $0.5 \times 0.3 + 0.5 \times 12 = 6.15\%$
- Item Y: $0.5 \times 6 + 0.5 \times 1 = 3.5\%$

On spend alone Y outranks X by a factor of 20. On the composite, X ranks higher.

#### Normalizing Continuous Metrics

Spend shares are heavy-tailed, so mapping them to a 1 to 5 scale usually uses percentile ranks or log scaling instead of linear scaling. Two common mappings are percentile bands (for example, the top 5% of spend scores 5) and absolute bands (for example, above 5% of total spend scores 5). Document whichever is used so scores are reproducible and comparable across reviews.

#### Deriving Weights with AHP

When stakeholders disagree on weights, pairwise comparison can structure the discussion. AHP builds a comparison matrix, takes its principal eigenvector as weights, and checks consistency:

$$CI = \frac{\lambda_{max} - n}{n - 1}, \qquad CR = \frac{CI}{RI}$$

where $\lambda_{max}$ is the largest eigenvalue, $n$ is the number of criteria, and $RI$ is the random index (Saaty's published values include 0.58 for $n=3$, 0.90 for $n=4$, and 1.12 for $n=5$). A consistency ratio $CR$ below about 0.10 is conventionally treated as acceptable.

#### Thresholds and the Borderline Band

| Threshold approach | Description | Trade-off |
| --- | --- | --- |
| **Absolute (scale midpoint)** | Fixed cut, such as 3.0 | Transparent; may put most items in one quadrant |
| **Relative (median or percentile)** | Cut at portfolio median or a chosen percentile | Forces a spread; may place trivial items in "high" groups |
| **Calibrated** | Cut set by workshop against known reference items | Defensible; needs upkeep |

Define a borderline band (for example, within 0.3 of either threshold) and review those items explicitly. Small scoring differences should not drive large strategy differences.

**Example**

The script scores five items on three impact factors and five risk factors, assigns quadrants at a threshold of 3.0, and flags items within 0.3 of a threshold.

```python
IMPACT_W = {"spend": 0.40, "quality": 0.30, "line_stop": 0.30}
RISK_W = {"suppliers": 0.30, "switching": 0.25, "scarcity": 0.20,
          "technology": 0.15, "logistics": 0.10}
THRESHOLD = 3.0
BORDER = 0.30

items = {
    "Die castings":         ({"spend": 5, "quality": 4, "line_stop": 5},
                             {"suppliers": 4, "switching": 4, "scarcity": 3, "technology": 3, "logistics": 3}),
    "Standard machined":    ({"spend": 4, "quality": 3, "line_stop": 3},
                             {"suppliers": 2, "switching": 2, "scarcity": 2, "technology": 2, "logistics": 2}),
    "Custom connector":     ({"spend": 2, "quality": 2, "line_stop": 4},
                             {"suppliers": 5, "switching": 4, "scarcity": 3, "technology": 4, "logistics": 2}),
    "Labels and packaging": ({"spend": 1, "quality": 1, "line_stop": 1},
                             {"suppliers": 1, "switching": 1, "scarcity": 2, "technology": 1, "logistics": 1}),
    "Specialty alloy":      ({"spend": 3, "quality": 3, "line_stop": 4},
                             {"suppliers": 3, "switching": 3, "scarcity": 3, "technology": 2, "logistics": 3}),
}

def score(scores, weights):
    return sum(weights[k] * scores[k] for k in weights)

def quadrant(i, r):
    if i >= THRESHOLD:
        return "Strategic" if r >= THRESHOLD else "Leverage"
    return "Bottleneck" if r >= THRESHOLD else "Non-critical"

print(f"{'Item':<22}{'Impact':>8}{'Risk':>7}  {'Quadrant':<13}Note")
for name, (imp, rsk) in items.items():
    i, r = score(imp, IMPACT_W), score(rsk, RISK_W)
    near = min(abs(i - THRESHOLD), abs(r - THRESHOLD)) < BORDER
    print(f"{name:<22}{i:>8.2f}{r:>7.2f}  {quadrant(i, r):<13}{'borderline' if near else ''}")
```

**Output**

```text
Item                    Impact   Risk  Quadrant     Note
Die castings              4.70   3.55  Strategic
Standard machined         3.40   2.00  Leverage
Custom connector          2.60   3.90  Bottleneck
Labels and packaging      1.00   1.20  Non-critical
Specialty alloy           3.30   2.85  Leverage     borderline
```

The specialty alloy sits 0.15 below the risk threshold. Raising the technology score from 2 to 3 adds $0.15 \times 1 = 0.15$ and brings its risk score to 3.00, so a one-point judgment change could move it from leverage to the edge of strategic. The diagram plots these scores.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img" aria-labelledby="kpTitle kpDesc" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title id="kpTitle">Scored Placement on the Kraljic Matrix (svg_diagram)</title>
<desc id="kpDesc">A scatter placement of five items on a two by two matrix with profit impact on the horizontal axis and supply risk on the vertical axis, thresholds at 3.0, and shaded borderline bands of plus or minus 0.3.</desc>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#1f2937">Scored Placement on the Kraljic Matrix (svg_diagram)</text>
<rect x="100" y="80" width="300" height="150" fill="#fde68a" stroke="#d97706" stroke-width="1.5" />
<rect x="400" y="80" width="300" height="150" fill="#fecaca" stroke="#ef4444" stroke-width="1.5" />
<rect x="100" y="230" width="300" height="150" fill="#e5e7eb" stroke="#6b7280" stroke-width="1.5" />
<rect x="400" y="230" width="300" height="150" fill="#bbf7d0" stroke="#16a34a" stroke-width="1.5" />
<rect x="364" y="80" width="72" height="300" fill="#374151" fill-opacity="0.10" />
<rect x="100" y="212" width="600" height="36" fill="#374151" fill-opacity="0.10" />
<line x1="400" y1="80" x2="400" y2="380" stroke="#374151" stroke-width="1.2" stroke-dasharray="6,4" />
<line x1="100" y1="230" x2="700" y2="230" stroke="#374151" stroke-width="1.2" stroke-dasharray="6,4" />
<g font-size="14" font-weight="bold" fill="#111827">
<text x="110" y="102" text-anchor="start">Bottleneck</text>
<text x="690" y="102" text-anchor="end">Strategic</text>
<text x="110" y="372" text-anchor="start">Non-critical</text>
<text x="690" y="372" text-anchor="end">Leverage</text>
</g>
<g fill="#1d4ed8" stroke="#ffffff" stroke-width="1.5">
<circle cx="604" cy="197" r="7" />
<circle cx="448" cy="290" r="7" />
<circle cx="352" cy="176" r="7" />
<circle cx="160" cy="338" r="7" />
<circle cx="436" cy="239" r="7" />
</g>
<g font-size="11" fill="#111827">
<text x="604" y="181" text-anchor="middle">Die castings</text>
<text x="460" y="294" text-anchor="start">Standard machined</text>
<text x="352" y="160" text-anchor="middle">Custom connector</text>
<text x="172" y="342" text-anchor="start">Labels and packaging</text>
<text x="448" y="243" text-anchor="start">Specialty alloy (borderline)</text>
</g>
<g font-size="11" fill="#374151" text-anchor="middle">
<text x="160" y="398">1</text>
<text x="280" y="398">2</text>
<text x="400" y="398">3</text>
<text x="520" y="398">4</text>
<text x="640" y="398">5</text>
</g>
<g font-size="11" fill="#374151" text-anchor="end">
<text x="92" y="354">1</text>
<text x="92" y="294">2</text>
<text x="92" y="234">3</text>
<text x="92" y="174">4</text>
<text x="92" y="114">5</text>
</g>
<text x="400" y="420" text-anchor="middle" font-size="12" font-weight="bold" fill="#111827">Profit impact score (weighted, 1 to 5)</text>
<text transform="translate(36,230) rotate(-90)" text-anchor="middle" font-size="12" font-weight="bold" fill="#111827">Supply risk score (weighted, 1 to 5)</text>
<text x="400" y="448" text-anchor="middle" font-size="11" fill="#4b5563">Scores from the worked example. Thresholds at 3.0 on both axes; shaded bands mark the +/- 0.3 borderline zone.</text>
</svg>

### Unit of Analysis

The matrix can be applied at several levels, and the choice changes the answer.

| Unit | Description | Strengths | Limits |
| --- | --- | --- | --- |
| **Item (part number)** | Each purchased item scored individually | Most precise; links to engineering data | Large volumes; effort and data demands |
| **Category** | A group of items sharing a supply market | Matches category strategy | Hides outliers inside the category |
| **Supplier** | Each supplier placed by the mix of what it supplies | Supports relationship decisions | A supplier often spans several quadrants |
| **Item–supplier pair** | Each source for each item | Captures supplier-specific dependence | Most data-intensive |

A supplier that provides several items often spans quadrants. A spend-weighted quadrant mix can summarize it.

**Example**

Supplier S provides items with annual spend of $4.0M (strategic), $2.0M (leverage), and $1.0M (non-critical), for a total of $7.0M.

| Quadrant | Spend | Share of supplier's spend |
| --- | --- | --- |
| Strategic | $4.0M | 57.1% |
| Leverage | $2.0M | 28.6% |
| Non-critical | $1.0M | 14.3% |

The majority of spend is strategic, so the supplier merits relationship management. The leverage and non-critical items can still be tendered or moved to catalogs, provided that does not weaken the strategic relationship. This is a judgment call for the relationship owner.

### Dynamics and Repositioning

Positions change with markets, designs, and supplier structure. A portfolio that is not refreshed becomes a record of past conditions.

```mermaid
flowchart LR
    NC["Non-critical"]
    LV["Leverage"]
    BN["Bottleneck"]
    ST["Strategic"]
    BN -->|"Standardize or redesign, qualify alternates"| NC
    BN -->|"Develop supply base, add qualified sources"| LV
    ST -->|"Qualify alternatives, reduce switching cost"| LV
    LV -->|"Spec becomes custom or suppliers consolidate"| ST
    NC -->|"Market shock or regulation raises risk"| BN
    NC -->|"Volume or product criticality grows"| LV
    LV -->|"Shortage or capacity allocation"| ST
    ST -->|"Spend falls but dependency persists"| BN
```

| Movement | Typical cause or action | Implication |
| --- | --- | --- |
| **Bottleneck → non-critical** | Standardize the specification, accept an alternate part | Dependency removed; revert to low-touch buying |
| **Bottleneck → leverage** | Qualify additional suppliers and grow volume | Moves toward competitive sourcing |
| **Strategic → leverage** | Qualify alternates, reduce switching cost | Restores buyer power; ends dependence on one partner |
| **Leverage → strategic** | Supplier consolidation, tightening capacity, or an item becoming custom | Requires relationship and continuity management |
| **Non-critical → bottleneck** | Market shock, regulation, or discontinuation | Needs a risk response |
| **Non-critical → leverage** | Growth in volume or product linkage | Warrants a sourcing event |
| **Strategic → bottleneck** | Volume decline with continued dependency, for example at product end of life | Supply assurance replaces partnership |

#### Review Triggers

- Contract expiry or renewal windows.
- Supplier events (acquisition, insolvency, quality failure, capacity change).
- Supply shocks, allocation notices, or price spikes.
- Design changes or new products that alter an item's role.
- Regulatory changes affecting materials or processes.
- Obsolescence notices and lifecycle status changes.
- A scheduled annual or semiannual review.

### Extensions of the Model

The extensions below add what the base matrix omits. Author names and years identify the commonly cited sources. Verify full bibliographic details before formal citation.

| Extension | Added dimension or idea | Output |
| --- | --- | --- |
| **Kraljic's own positioning step** | Relative buyer and supplier strength | Exploit, balance, or diversify |
| **Power and dependence analysis (Cox 2001; Caniëls and Gelderman 2005, 2007)** | Buyer and supplier dependence and power | Dominance or interdependence per item |
| **Relationship portfolios (Olsen and Ellram 1997; Bensaou 1999)** | Supplier attractiveness, relationship strength, specific investments | Relationship strategy per supplier |
| **Specification link (Nellore and Söderquist 2000)** | Product specification approach | Specification strategy per quadrant |
| **Measurement and update (Gelderman and van Weele 2002, 2003, 2005)** | Operationalization of the dimensions, strategic direction | More explicit scoring and use |
| **Sustainability (Pagell, Wu, and Wasserman 2010)** | Social and environmental dimensions | Sustainable sourcing posture |
| **Supplier-side segmentation (for example Rezaei and Ortt 2012, 2013; customer-attractiveness research)** | Supplier capabilities and willingness; buyer's attractiveness to suppliers | Supplier development and preferred-customer actions |
| **Network critique (Dubois and Pedersen 2002)** | Relationships and networks | Cautions about item-level models |
| **Quantitative and risk-based extensions** | Probabilities, losses, propagation | Ranked exposure and mitigation economics |
| **Lifecycle and multi-tier extensions** | Time and BOM structure | Dynamic, tier-aware positioning |

#### Extension 1: Strategic Positioning (Exploit, Balance, Diversify)

Kraljic's third stage compares the buyer's strength with the supplier's strength per item. Typical factors:

- **Buyer strength:** purchasing volume, share of the supplier's capacity, price sensitivity, ability to substitute, ability to integrate vertically or make in-house.
- **Supplier strength:** capacity and utilization, financial position, market share, cost structure, growth, forward integration.

If the buyer is stronger, the posture is to exploit. If strength is similar, balance and look for mutual gain. If the supplier is stronger, diversify to reduce dependence or accept the dependence with protections.

#### Extension 2: Power and Dependence

Power–dependence theory (Emerson) holds that one party's power over another derives from the other's dependence. The dependence of party $X$ on party $Y$ increases with the importance of the resources $Y$ provides and decreases with the availability of alternatives. A simple scoring heuristic is:

$$D_X = \frac{V_X}{A_X}, \qquad \Delta = D_B - D_S$$

where $V_X$ is the value (importance, 1 to 5) of what the other party provides, $A_X$ is the availability of alternatives (1 to 5, higher means more alternatives), $D_B$ is the buyer's dependence, $D_S$ is the supplier's dependence, and $\Delta$ is the net dependence. A positive $\Delta$ means the supplier holds the advantage, a negative $\Delta$ favors the buyer, and values near zero suggest balance.

**Example**

| Item | $V_B$ | $A_B$ | $D_B$ | $V_S$ | $A_S$ | $D_S$ | $\Delta$ | Reading |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Die castings (strategic) | 5 | 2 | 2.50 | 4 | 3 | 1.33 | +1.17 | Supplier-leaning interdependence |
| Standard machined (leverage) | 3 | 4 | 0.75 | 4 | 2 | 2.00 | -1.25 | Buyer-dominant |
| Custom connector (bottleneck) | 4 | 1 | 4.00 | 2 | 4 | 0.50 | +3.50 | Supplier-dominant |
| Labels and packaging (non-critical) | 1 | 5 | 0.20 | 1 | 5 | 0.20 | 0.00 | Independence |

The pattern fits the expectation that leverage items favor the buyer, bottleneck items favor the supplier, strategic items tend toward interdependence, and non-critical items tend toward independence. Power and dependence research on the matrix examines how often real relationships follow these patterns. Individual cases deviate, and the scores above are hypothetical.

Cox's power framework uses a related two-by-two of buyer power versus supplier power with outcomes labeled buyer dominance, supplier dominance, interdependence, and independence. Each outcome implies a different approach to extracting value.

#### Extension 3: Relationship Portfolios

**Olsen and Ellram (1997)** proposed a three-step portfolio approach. The first step analyzes the purchase (importance and difficulty of managing it). The second analyzes the supplier relationship (attractiveness of the supplier to the buyer and strength of the relationship). The third compares the two to decide whether to improve, maintain, or reduce each relationship. The model moves attention from the item to the supplier.

**Bensaou (1999)** classified buyer–supplier relationships by the specific investments each side has made.

| Quadrant | Buyer's specific investment | Supplier's specific investment | Meaning |
| --- | --- | --- | --- |
| **Market exchange** | Low | Low | Arm's-length, easily replaced |
| **Captive buyer** | High | Low | Buyer is locked in |
| **Captive supplier** | Low | High | Supplier is locked in |
| **Strategic partnership** | High | High | Mutual commitment |

Specific investments include dedicated tooling, customized systems, co-located staff, and learning that has no value outside the relationship. This view is useful for recognizing hold-up risk, where one party has sunk costs that the other can exploit.

#### Extension 4: Link to Specifications

Nellore and Söderquist (2000) argued that portfolio positions should be connected to specification choices. The practical reading is that the way an item is specified affects both impact and risk.

| Specification approach | Effect on position |
| --- | --- |
| **Standard or catalog item** | Lowers risk by widening the supply base; supports leverage or non-critical treatment |
| **Buyer design specification (build-to-print)** | Gives the buyer control and portability, but needs capable suppliers and may raise qualification effort |
| **Functional (performance) specification** | Allows supplier innovation, but increases dependence on supplier design capability |
| **Custom, proprietary-tooled design** | Raises switching cost and risk; strategic or bottleneck handling needed |

Specification is therefore a lever for moving an item between quadrants, not only a consequence of its position.

#### Extension 5: Measurement and Update

Gelderman and van Weele's work on the matrix highlights that results depend on how the two dimensions are measured and on whether the classification leads to strategic direction. Practical recommendations from that line of work include:

- Use explicit, multi-factor operationalizations of each dimension, with documented weights and scales.
- Involve both buyers and internal users in scoring, since they rate risk and impact differently.
- Treat classification as the start of strategy development, not the end.
- Track whether actual practice matches the prescribed posture for each quadrant.

#### Extension 6: Sustainability

Pagell, Wu, and Wasserman (2010) argued that the standard dimensions do not capture sustainability exposure, and that the social and environmental performance of suppliers should shape portfolio treatment. A practical way to apply this is to add sustainability factors to the supply risk or impact score, or to run a parallel screen.

| Sustainability factor | Possible use |
| --- | --- |
| Supplier labor and environmental audit findings | Raises risk score or triggers corrective action |
| Exposure to regulated materials or conflict minerals | Raises risk for affected items |
| Carbon intensity of supply | Adds weight to impact when targets apply |
| Disclosure transparency of sub-tiers | Reduces uncertainty; low transparency can raise risk |

Obligations differ by jurisdiction and are changing. Confirm current requirements with compliance counsel.

#### Extension 7: Supplier-Side Perspective

The matrix classifies items from the buyer's viewpoint, but suppliers also segment customers. A buyer that is unattractive to a supplier may lose allocation, responsiveness, and innovation in tight markets, which is particularly important in bottleneck and strategic positions.

| Supplier-side consideration | Buyer response |
| --- | --- |
| Customer attractiveness (profit potential, growth, reliability, ease of doing business) | Improve forecasting accuracy, payment reliability, and communication |
| Preferred customer status | Monitor supplier satisfaction and allocation behavior |
| Supplier capability and willingness to collaborate | Segment suppliers on these criteria and choose development or substitution accordingly |

Segmenting suppliers on capability and willingness, as proposed in supplier-segmentation research, adds a view of whether a supplier can and will deliver improvement. That view cannot be derived from item scores.

#### Extension 8: Quantitative and Risk-Based Treatments

The matrix's supply risk dimension measures structural difficulty. Enterprise risk practice adds probability and loss. The two views can be combined: use structural scoring to classify, then estimate expected loss for items in the bottleneck and strategic quadrants to size mitigation.

$$EL_i = p_i \times d_i \times m_i$$

where $p_i$ is the annual probability of a disruption, $d_i$ is the expected duration in days, and $m_i$ is the margin lost per day.

**Example**

A bottleneck item has $p = 0.10$ per year, an expected disruption of $d = 45$ days, and $20,000 of margin lost per day.

- Expected loss: $0.10 \times 45 \times 20{,}000 = \$90{,}000$ per year.
- A buffer of 20 days of stock is assumed to cut effective duration to 25 days. Expected loss becomes $0.10 \times 25 \times 20{,}000 = \$50{,}000$, a benefit of $40,000 per year.
- If the buffer costs $18,000 per year to carry, the net benefit is $22,000 per year.

Probabilities and durations are uncertain estimates, so treat results as rankings and order-of-magnitude comparisons [Inference].

Other quantitative treatments include multi-criteria decision methods (AHP, weighted scoring with sensitivity analysis) and fuzzy-logic approaches that avoid hard thresholds. They add transparency and handle uncertainty, but they also add data and modeling effort.

#### Extension 9: Time and Lifecycle

A static matrix hides trajectory. A time dimension asks where an item is heading.

| Lifecycle stage | Typical portfolio tendency |
| --- | --- |
| **New product introduction** | Items tend to be scored higher in risk because suppliers are unproven; early supplier involvement matters |
| **Growth** | Volume rises; items migrate toward leverage or strategic |
| **Maturity** | Cost-down and market re-tests; stable positions |
| **Decline and end of life** | Spend falls while dependency persists; strategic items can become bottlenecks; last-time-buy planning needed |
| **Post-production service** | Bottleneck handling for spares |

Trend flags, such as expected changes in supplier count, price volatility, or technology transitions, can accompany each item's score.

### Application Across Tiers

#### Why Tier 1 Scoring Alone Is Insufficient

An OEM's spend data shows direct purchases. The risk and value drivers of those purchases often sit at Tier 2 and Tier 3. A control module with many qualified assemblers can still be unobtainable if its microcontroller comes from one foundry. A scoring process that stops at the first tier can classify the module as leverage, while the real exposure is bottleneck or strategic.

#### Effective Risk Propagation

One conservative heuristic assigns each item the greater of its own risk and the risk it inherits from critical sub-tier inputs:

$$R_i^{eff} = \max\left(R_i^{own},\ \max_{c \in \text{children}(i)} \phi_c\, R_c^{eff}\right)$$

where $\phi_c \in [0,1]$ expresses how hard it is to design around or substitute child $c$ (1 means no workaround) and $\text{children}(i)$ are the sub-tier items used in $i$. The maximum rule is deliberately conservative. Alternatives, such as weighted combinations, can be used where the BOM is large and many children contribute modest risk [Inference].

**Example**

The script computes effective risk for a control module and its inputs.

```python
bom = {
    "Control module":     {"own": 2.0, "children": [("Microcontroller", 0.9),
                                                    ("Passive components", 1.0),
                                                    ("PCB laminate", 0.6)]},
    "Microcontroller":    {"own": 4.2, "children": [("Foundry capacity", 0.7)]},
    "Passive components": {"own": 1.5, "children": []},
    "PCB laminate":       {"own": 2.5, "children": []},
    "Foundry capacity":   {"own": 4.5, "children": []},
}

def effective(name):
    node = bom[name]
    inherited = [phi * effective(child) for child, phi in node["children"]]
    return max([node["own"]] + inherited)

for name in bom:
    print(f"{name:<20} own={bom[name]['own']:.2f}  effective={effective(name):.2f}")
```

**Output**

```text
Control module       own=2.00  effective=3.78
Microcontroller      own=4.20  effective=4.20
Passive components   own=1.50  effective=1.50
PCB laminate         own=2.50  effective=2.50
Foundry capacity     own=4.50  effective=4.50
```

The control module's own market is competitive (risk 2.00), but its effective risk is 3.78 ($0.9 \times 4.2$, inherited from the microcontroller), which is above a 3.0 threshold. Provided its impact is high, it belongs in the strategic quadrant, not the leverage quadrant. The foundry capacity (4.50 at $\phi = 0.7$ gives 3.15) does not exceed the microcontroller's own score of 4.20.

#### Choosing the Contracting Model by Sub-Tier Position

```mermaid
flowchart TD
    A["Explode BOM to sub-tier items"] --> B["Score each item: impact and own risk"]
    B --> C["Propagate sub-tier risk to parent items"]
    C --> D{"Quadrant of the sub-tier item"}
    D -->|"Strategic or bottleneck"| E{"Is OEM visibility and leverage through Tier 1 sufficient?"}
    D -->|"Leverage"| F["Tier 1 managed with index clauses and approved source list"]
    D -->|"Non-critical"| G["Tier 1 managed with no OEM intervention"]
    E -->|"No"| H["Directed buy, free-issue material, or capacity reservation"]
    E -->|"Yes"| I["Tier 1 managed with disclosure, flow-down, and continuity rights"]
```

| Sub-tier item position | Typical tier-structure response | Reason |
| --- | --- | --- |
| **Non-critical** | Leave to Tier 1 | Low value and low risk; intervention costs more than it saves |
| **Leverage** | Tier 1 managed, possibly with index-linked pricing for pass-through content or an approved source list | Competition at Tier 1 works; indexation keeps price aligned with cost movement |
| **Bottleneck** | Visibility, buffer at the right tier, second-source qualification, possibly directed buy or free-issue | Risk sits where Tier 1 may lack incentive or scale to fix it |
| **Strategic** | Direct engagement with the lower-tier supplier (joint planning, continuity rights, directed buy where justified) plus flow-down through Tier 1 | The OEM carries the consequence, so it should hold some control |

#### Margin Stacking Check

When a pass-through item is bought through intermediaries, each adds a markup. With markups $m_k$ across $K$ intermediaries and base price $P_0$:

$$P_{OEM} = P_0 \prod_{k=1}^{K}(1 + m_k)$$

For a $4.0M pass-through purchase through one Tier 1 adding an 8\% markup, the OEM pays $4.32M. A directed buy with a 2% handling fee costs $4.08M, a difference of $240,000 per year. Markups also pay for real services such as financing, handling, and risk, so the net benefit after the OEM's added administration and working capital is smaller. Ask this question only for items that are already strategic or bottleneck, since the administrative burden is hard to justify for low-value items.

#### Design Considerations

- **Visibility.** Require sub-tier disclosure for strategic and bottleneck items.
- **Flow-down.** Quality, continuity, and compliance requirements should be written so the Tier 1 supplier can impose them on its own suppliers.
- **Responsibility allocation.** If the OEM nominates a lower-tier supplier, the contract should state who is responsible for part performance and failure resolution.
- **Forecast sharing.** Share demand forecasts consistently so that safety stock decisions do not amplify across tiers.
- **Continuity.** Last-time-buy and second-source rights are easier to obtain when negotiated at the point where the dependency is created.

### Linking Portfolio Class to Operating Policies

The class can drive default operating rules, which makes the matrix a working tool and not only a slide.

| Policy | Non-critical | Leverage | Bottleneck | Strategic |
| --- | --- | --- | --- | --- |
| **Approval route** | Automated or buyer approval | Category manager and finance | Category manager with risk review | Steering committee |
| **Competition rule** | Catalog or one quote | Competitive bid required | Qualification before bid | Strategic evaluation |
| **Inventory policy** | Min–max, consignment | Lean | Elevated safety stock | Collaborative planning |
| **Supplier review cadence** | Exception-based | Annual | Semiannual | Quarterly with executive sponsor |
| **Risk monitoring** | Basic | Standard | Enhanced (financial and event) | Enhanced with sub-tier mapping |
| **Re-sourcing check** | At contract end | Every 1 to 2 years | When alternates are qualified | On trigger |

#### Safety Stock by Class

Safety stock with variable demand and lead time is commonly computed as:

$$SS = z\,\sqrt{L\,\sigma_d^{2} + d^{2}\,\sigma_L^{2}}$$

where $z$ is the service-level factor, $L$ is mean lead time in days, $\sigma_d$ is the standard deviation of daily demand, $d$ is mean daily demand, and $\sigma_L$ is the standard deviation of lead time in days.

**Example**

Mean daily demand is $d = 200$ units with $\sigma_d = 40$. The bottleneck item has $L = 30$ days, $\sigma_L = 8$ days, and a 99% service target ($z \approx 2.33$). The leverage item has $L = 10$ days, $\sigma_L = 1$ day, and a 95% target ($z \approx 1.645$).

| Item | Under-root terms | $SS$ (units) | Days of demand |
| --- | --- | --- | --- |
| Bottleneck | $30 \times 1{,}600 + 40{,}000 \times 64 = 2{,}608{,}000$ | $2.33 \times 1{,}615 \approx 3{,}763$ | about 18.8 |
| Leverage | $10 \times 1{,}600 + 40{,}000 \times 1 = 56{,}000$ | $1.645 \times 236.6 \approx 389$ | about 1.9 |

The bottleneck item needs roughly ten times the buffer, mostly because of lead-time uncertainty. That cost supports building alternate sources, which attack the lead-time variability itself. Figures are hypothetical.

### Sourcing Configuration and Concentration

| Class | Typical qualified-source goal | Illustrative allocation | HHI | Effective number of suppliers |
| --- | --- | --- | --- | --- |
| **Non-critical** | One or two, or a distributor | 100% or 70 / 30 | 10,000 or 5,800 | 1.00 or 1.72 |
| **Leverage** | Three or more | 40 / 30 / 20 / 10 | 3,000 | 3.33 |
| **Bottleneck** | Two qualified even if one is active | 90 / 10 | 8,200 | 1.22 |
| **Strategic** | One or two with continuity plans | 70 / 30 | 5,800 | 1.72 |

HHI is $\sum s_i^2$ with shares in percent. For a 90 / 10 split, $90^2 + 10^2 = 8{,}100 + 100 = 8{,}200$ and $10{,}000/8{,}200 \approx 1.22$. The figures are indicative. For bottleneck items the number of **qualified** sources can matter more than allocation, because a small trial volume at a second source keeps its qualification current.

### Limitations and Criticisms

| Criticism | Description | Mitigation |
| --- | --- | --- |
| **Static snapshot** | Positions change over time | Review triggers, trend flags, scheduled refresh |
| **Subjective scoring** | Different raters score the same item differently | Documented scales, multiple raters, calibration sessions, evidence for each score |
| **Only two dimensions** | Omits power, relationship, sustainability, and specification factors | Use extensions as overlays |
| **Item focus** | Suppliers span several quadrants | Add supplier-level and relationship views |
| **Generic prescriptions** | Strategies are broad and may not fit specific markets | Adapt actions to the market analysis stage |
| **Relationship blindness** | Networks and history matter, which item-level models ignore (a point raised by the industrial network approach) | Combine with relationship portfolio analysis |
| **Threshold artifacts** | Items near thresholds flip class | Borderline band and sensitivity review |
| **Supply risk ambiguity** | Structural difficulty differs from probability times loss | Keep both views and name them |
| **Tier blindness** | Direct-tier scoring misses derived risk | BOM explosion and effective risk |
| **Misuse as a labeling exercise** | Teams classify and stop | Link class to action plans, policies, and KPIs |

### Implementation Process

1. **Define the scope and unit of analysis.** Choose items, categories, or supplier–item pairs, and set the spend and risk coverage.
2. **Build the data set.** Combine spend, BOM, supplier, lead-time, and quality data. Reconcile spend with the finance ledger.
3. **Agree the factors, weights, and scales.** Use workshops, and AHP when the group disagrees.
4. **Score with evidence.** Record the basis for each score. Use several raters and reconcile large differences.
5. **Explode the BOM for strategic and high-spend assemblies.** Compute effective risk for parents of risky children.
6. **Classify and review borderline items.** Apply the borderline band and escalate disputed cases.
7. **Run market analysis for strategic and bottleneck items.** Compare buyer and supplier strength, and add power and dependence scoring.
8. **Choose positioning and action plans.** Specify volumes, supplier mix, contracts, inventory, specifications, and owners.
9. **Load the class into systems.** Store the class in the item and supplier master data so policy rules can use it.
10. **Monitor and refresh.** Track triggers and review the portfolio on a fixed cycle.

**Governance Elements**

- A named owner for the model and a data steward for scores.
- Cross-functional scoring participation (sourcing, engineering, quality, operations, finance).
- Documented thresholds and changes, so classification history is auditable.
- Link to the procurement policy, so class drives approvals and competition rules.
- Regular reporting of portfolio mix and movements to a steering group.

### End-to-End Scenario

**Example**

An OEM that manufactures industrial pumps buys $40.0M per year across 715 suppliers. A Tier 1 supplier machines housings from castings made by Tier 2 foundries. Those foundries buy specialty aluminum alloy from Tier 3 producers. A Tier 1 electronics assembler builds control modules that use microcontrollers from a single foundry-dependent supplier. Figures are hypothetical.

1. **Scope and data.** Items are scored at part-family level for direct spend and at category level for indirect spend. Spend is reconciled to the ledger.
2. **Scoring.** The OEM uses the weights and scales from the worked example above, with a threshold of 3.0 and a borderline band of 0.3. Sourcing, engineering, and quality score independently and reconcile gaps over 1.0.
3. **BOM explosion.** The control module scores 2.0 on own risk (many assemblers), but its microcontroller scores 4.2. With a workaround factor of 0.9, the module's effective risk is 3.78. The module moves from leverage to strategic.
4. **Portfolio result.**

| Quadrant | Annual spend | Share of spend | Suppliers | Share of suppliers |
| --- | --- | --- | --- | --- |
| Strategic | $14.0M | 35.0% | 8 | 1.1% |
| Leverage | $18.0M | 45.0% | 55 | 7.7% |
| Bottleneck | $3.0M | 7.5% | 12 | 1.7% |
| Non-critical | $5.0M | 12.5% | 640 | 89.5% |

5. **Insight.** Almost 90% of suppliers sit in the non-critical quadrant but account for 12.5% of spend, while 8 strategic suppliers carry 35%.
6. **Action plans.**
   - *Strategic (control modules, die castings):* dual-source castings 70/30, add aluminum index pricing, reserve foundry capacity, run quarterly executive reviews, and negotiate continuity rights for tooling and design data.
   - *Strategic via sub-tier (microcontroller):* request sub-tier disclosure, qualify a pin-compatible alternate, and secure last-time-buy and allocation commitments. Directed buy is considered only if disclosure fails.
   - *Leverage (standard machined parts):* aggregate demand across plants, bid competitively, and standardize four near-identical variants into two.
   - *Bottleneck (custom connector):* hold elevated safety stock, qualify a second source, and run a design review to accept an alternate footprint, which would move it to non-critical.
   - *Non-critical:* consolidate to two distributors, introduce catalogs, and automate replenishment.
7. **Borderline handling.** The specialty alloy (impact 3.30, risk 2.85) is reviewed quarterly. It receives enhanced monitoring and a contingency plan, since a small score change would place it among strategic items.
8. **Operating policies.** The class is stored in the item master. Approval thresholds, safety stock policy, and review cadence follow the class.
9. **Effort allocation (illustrative).** Category team time is planned at roughly 40% strategic, 25% bottleneck, 25% leverage, and 10% non-critical [Inference].
10. **Refresh.** The portfolio is rescored annually and after trigger events. After two years, the connector's alternate is qualified, its switching difficulty falls, and it moves to non-critical.

### Metrics and KPIs

| Metric | Definition | Use |
| --- | --- | --- |
| **Portfolio coverage** | Share of spend with a documented class | Completeness |
| **Spend and supplier mix by quadrant** | Share of spend and suppliers per class | Focus of effort |
| **Borderline share** | Share of items within the borderline band | Classification stability |
| **Reclassification rate** | Items moving quadrant per period | Dynamics and data freshness |
| **Strategy coverage** | Share of strategic and bottleneck items with a current action plan | Execution |
| **Single-source share by class** | Share of spend or items with one qualified source | Supply risk |
| **Qualified sources per bottleneck item** | Average count of qualified suppliers | Mitigation progress |
| **Effective-risk uplift** | Items whose effective risk exceeds own risk by more than 1.0 | Sub-tier exposure |
| **Sub-tier visibility** | Share of strategic and bottleneck items with mapped Tier 2 and Tier 3 sources | Transparency |
| **Savings realization (leverage)** | Realized savings ÷ identified savings | Value delivered |
| **Coverage days (bottleneck)** | Inventory plus open supply ÷ daily demand | Resilience |
| **Supplier performance by class** | OTIF and defect rate per class | Operations |
| **Supplier satisfaction or preferred-customer score (strategic)** | Survey or index of supplier perception | Access to capacity and innovation |
| **Score review currency** | Share of items scored within the review cycle | Governance |

### Pitfalls and Best Practices

**Pitfalls**

- Stopping at the 2×2 grid and never completing market analysis, positioning, and action plans.
- Scoring impact on spend alone, which misses small parts with large disruption consequences.
- Confusing structural supply risk with enterprise probability-times-loss risk.
- Using relative thresholds that force a fixed share of items into each quadrant.
- Classifying only direct-tier items and missing sub-tier dependencies.
- Letting one function score alone, since sourcing and engineering often disagree.
- Treating borderline items as precisely classified.
- Applying leverage tactics to items that are becoming strategic, for example forcing price cuts on a supplier the OEM cannot replace.
- Treating strategic partnerships as sentiment instead of structure, with no continuity rights or audit access.
- Leaving the portfolio unrefreshed after supply shocks, design changes, or supplier events.
- Paying bottleneck premiums indefinitely without working to qualify alternates or change the specification.
- Ignoring the supplier's view of the buyer, so allocation is lost in tight markets.

**Best Practices**

- Document scales, weights, and evidence, and have several raters reconcile scores.
- Define impact with spend and with disruption consequence, and keep supply risk separate from loss estimates.
- Explode the BOM for strategic assemblies and compute effective risk.
- Use a borderline band and review items near thresholds.
- Overlay power and dependence scoring for strategic and bottleneck items.
- Use specification, standardization, and qualification as levers to move items toward lower risk.
- Store the class in master data and tie it to approval, inventory, review, and monitoring policies.
- Pair strategic positions with continuity rights, open-book terms, and joint governance.
- Track trend flags and review triggers, and refresh on a fixed cycle.
- Measure supplier perception and preferred-customer standing for critical items.

**Conclusion**

The Kraljic matrix gives sourcing organizations a shared language for deciding where to spend attention and which posture to adopt, based on profit impact and supply risk. Its value depends on completing the method (market analysis, positioning, and action plans), scoring with evidence, and refreshing positions as markets and designs change. The extensions address its main gaps. Power and dependence analysis explains who holds leverage, relationship portfolios and supplier-side views address the supplier perspective, specification links show how design choices move items between quadrants, sustainability factors broaden risk, and quantitative treatments size mitigation. In tiered supply chains, sub-tier propagation matters most: an item's real position can differ from the one its direct market suggests, and the choice of contracting model between tiers is part of the response. Organizations that combine disciplined scoring with tier-aware risk, explicit policy links, and regular review turn the matrix into a working control for supply base architecture and not a one-time classification.

**Related Topics**

- Strategic Sourcing Process
- Spend Analysis and Category Management
- Supplier Segmentation and Relationship Management
- Buyer–Supplier Power and Dependence Analysis
- Single, Dual, and Multi-Sourcing Strategies
- Supplier Risk Assessment and N-Tier Visibility
- Directed Buy, Nominated Suppliers, and Free-Issue Arrangements
- Total Cost of Ownership Modeling
- Preferred Customer Status and Supplier Satisfaction
- Product Lifecycle and Obsolescence Management
- Multi-Criteria Decision Methods for Sourcing (AHP and Weighted Scoring)