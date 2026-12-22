## Supplier Segmentation and Sourcing Strategy Workshop


### Workshop Purpose and Outcomes

This hands-on lab teaches participants to segment a multi-tier supplier base and turn the segmentation into differentiated sourcing strategies. Participants work through a fictional case, **Aurora E-Bikes**, using spend analysis, weighted scoring, the Kraljic portfolio matrix, supplier preferencing, tier-aware risk analysis, total cost of ownership (TCO) comparison and a 90-day roadmap.

**Key Points**

- Segmentation exists to decide where management attention, negotiating leverage and risk budget go. It is not an end in itself.
- Spend alone is a poor segmentation basis. Low-spend items can stop production, and high-spend items can be easy to re-source.
- Tier 1 segmentation is incomplete without sub-tier (Tier 2 and Tier 3) visibility, because the most severe bottlenecks often sit behind the direct supplier.
- Every segment gets its own objective, supplier-base structure, contract type, relationship model, KPI set and review cadence.

**Learning Objectives**

By the end of the workshop, participants can:

1. Build a spend baseline and Pareto (ABC) view that avoids double counting across tiers.
2. Define a scoring rubric with weighted criteria for Profit Impact and Supply Risk, and run a calibrated scoring session.
3. Classify suppliers into the four Kraljic quadrants, then test the result with sensitivity and boundary analysis.
4. Overlay supplier preferencing to judge how attractive the buyer is to each supplier.
5. Identify hidden sub-tier concentration and choose tier-appropriate levers.
6. Produce a sourcing strategy canvas, a TCO comparison, a quantified bottleneck risk case and a governance plan.

### Foundational Refresher

#### Tiered Supply Chain Structure

- **Tier 1** suppliers contract directly with the buying company (the OEM).
- **Tier 2** suppliers sell to Tier 1 suppliers.
- **Tier 3** suppliers sell to Tier 2 suppliers, and so on upstream to raw materials.
- The OEM usually has no contract with Tier 2 and beyond, so visibility and influence there must be created deliberately through mapping, flow-down clauses and directed-buy arrangements.

#### Kraljic Portfolio Purchasing Model

The Kraljic matrix (Peter Kraljic, 1983) classifies purchased items or suppliers on two axes: **Profit Impact** (financial and operational importance) and **Supply Risk** (complexity and vulnerability of the supply market).

|  | Low Supply Risk | High Supply Risk |
| --- | --- | --- |
| **High Profit Impact** | Leverage | Strategic |
| **Low Profit Impact** | Routine (non-critical) | Bottleneck |

#### Supplier Preferencing

Supplier preferencing (associated with Steele and Court) adds the supplier's point of view: how attractive is the buyer as a customer compared with the supplier's other customers? It separates relationships the buyer can steer from those where the buyer must earn priority. This workshop uses an adapted version with two axes, the buyer's dependence on the supplier and the supplier's view of the buyer.

#### Spend Analysis and Pareto Cumulative Share

Suppliers are sorted by descending spend. The cumulative share after the $j$-th supplier is:

$$C_j = \frac{\sum_{i=1}^{j} S_{(i)}}{\sum_{i=1}^{n} S_{(i)}} \times 100\%$$

where $S_{(i)}$ is the $i$-th largest spend value. ABC classes are then assigned by cumulative-share bands, commonly roughly 80%, 15% and 5%.

#### Total Cost of Ownership

TCO is the full per-unit cost of acquiring and using an item, not just the invoice price:

$$TCO_u = P + F + H + Q + A$$

where $P$ is unit price, $F$ is freight, duties and handling, $H$ is inventory holding and pipeline cost, $Q$ is quality cost (defects, rework, warranty) and $A$ is administration, including amortized qualification cost.

### Workshop Format and Logistics

**Duration:** about 4 hours plus breaks. It works in person or remote, in teams of 4 to 6.

**Roles:**

| Role | Responsibility in the workshop |
| --- | --- |
| Facilitator | Runs agenda, enforces silent-scoring protocol, challenges assumptions |
| Category manager | Owns the segmentation register and strategy canvas |
| Procurement analyst | Builds spend baseline, runs the scoring script |
| Engineering and quality representative | Scores criticality, quality impact and switching cost |
| Supply chain risk lead | Scores scarcity, geography and lead-time volatility; owns the risk register |
| Finance partner | Validates TCO inputs and carrying-cost assumptions |

**Agenda:**

| Block | Time | Activity | Output |
| --- | --- | --- | --- |
| 1 | 20 min | Kickoff, scenario briefing, role assignment | Shared objectives |
| 2 | 30 min | Data baseline and Pareto | Spend table, ABC classes |
| 3 | 40 min | Rubric calibration and silent scoring | Score sheet |
| 4 | 30 min | Compute, plot and classify | Kraljic matrix |
| 5 | 20 min | Sensitivity and boundary review | Watch list |
| 6 | 30 min | Relationship segmentation and tier-aware analysis | Preferencing map, sub-tier overlap list |
| 7 | 50 min | Strategy canvas, TCO and risk quantification | Canvas, TCO table, risk case |
| 8 | 20 min | Roadmap and team readouts | 90-day plan |

**Materials:** the case dataset below, the scoring rubric, the Python script (or a spreadsheet with equivalent formulas), the canvas and register templates, and a printed blank matrix.

### Case Scenario: Aurora E-Bikes

Aurora E-Bikes is a fictional mid-range e-bike maker that builds about 50,000 bikes per year. Assume an average contribution margin of 400 USD per bike. The company wants to reduce supply disruption exposure and lift sourcing value without adding procurement headcount.

All supplier names, spend figures and scores in this case are fictional teaching data. Weights and cut-offs are workshop conventions, and real programs calibrate them to their own context.

| ID | Supplier | Tier | Category | Annual direct spend (USD M) | Notes |
| --- | --- | --- | --- | --- | --- |
| S01 | VoltPack Assembly | 1 | Battery packs (cells plus BMS) | 18.0 | Only qualified pack source; Aurora is about 40% of its revenue |
| S02 | DriveTech Motors | 1 | Hub motors | 9.0 | Uses NdFeB magnets from S10; Aurora is about 25% of its revenue |
| S03 | FrameWorks Alloy | 1 | Aluminum frames | 7.5 | Several alternative frame builders exist |
| S04 | CtrlSemi Electronics | 1 | Motor controller boards | 6.0 | Allocation-prone microcontrollers, long lead times |
| S05 | BrightSpoke Wheels | 1 | Wheel sets | 4.5 | Commodity category, many vendors |
| S06 | FastenAll Hardware | 1 | Fasteners | 1.2 | Hundreds of SKUs |
| S07 | PackRight Packaging | 1 | Cartons and protective packaging | 1.8 | Standard materials |
| S08 | SwiftLogix Freight | 1 | Inbound freight and customs | 2.0 | Service supplier |
| S09 | CellCore Materials | 2 | Lithium-ion cells (supplies S01) | 0.0 direct (about 10.8 embedded) | Embedded value is about 60% of S01 price; do not add to total |
| S10 | NeoMag Magnets | 2 | NdFeB magnet sets (supplies S02) | 0.0 direct (about 0.9 embedded) | Embedded value is about 10% of S02 price |

A sub-tier map of the case, including a hidden shared dependency on a microcontroller vendor:

```mermaid
flowchart LR
    subgraph T3["Tier 3"]
        R1["Lithium and nickel refiners"]
        R2["Rare earth separators"]
        R3["Wafer foundry"]
    end
    subgraph T2["Tier 2"]
        S09["S09 CellCore Materials"]
        S10["S10 NeoMag Magnets"]
        M1["MCU chip vendor"]
    end
    subgraph T1["Tier 1"]
        S01["S01 VoltPack Assembly"]
        S02["S02 DriveTech Motors"]
        S04["S04 CtrlSemi Electronics"]
        S03["S03 FrameWorks Alloy"]
        S05["S05 BrightSpoke Wheels"]
        RT["S06 S07 S08 Routine suppliers"]
    end
    OEM["Aurora E-Bikes OEM"]
    R1 --> S09 --> S01 --> OEM
    R2 --> S10 --> S02 --> OEM
    R3 --> M1 --> S04 --> OEM
    M1 --> S01
    S03 --> OEM
    S05 --> OEM
    RT --> OEM
```

Workshop workflow:

```mermaid
flowchart TD
    A["1 Data preparation and spend baseline"] --> B["2 Define scoring rubric and weights"]
    B --> C["3 Calibrated scoring session"]
    C --> D["4 Compute PI and SR and classify"]
    D --> E["5 Sensitivity and boundary review"]
    E --> F["6 Relationship segmentation"]
    F --> G["7 Tier-aware sub-tier analysis"]
    G --> H["8 Sourcing strategy canvas"]
    H --> I["9 TCO and risk quantification"]
    I --> J["10 Roadmap and governance"]
    J -.->|"quarterly cadence and trigger events"| A
```

### Step 1: Spend Baseline and Pareto Analysis

Sum **direct** spend only. Tier 2 values are embedded in Tier 1 prices, so adding them would double count. Use embedded values for scoring only.

| Rank | Supplier | Spend (USD M) | Share (%) | Cumulative (%) | ABC class |
| --- | --- | --- | --- | --- | --- |
| 1 | S01 | 18.0 | 36.0 | 36.0 | A |
| 2 | S02 | 9.0 | 18.0 | 54.0 | A |
| 3 | S03 | 7.5 | 15.0 | 69.0 | A |
| 4 | S04 | 6.0 | 12.0 | 81.0 | A |
| 5 | S05 | 4.5 | 9.0 | 90.0 | B |
| 6 | S08 | 2.0 | 4.0 | 94.0 | B |
| 7 | S07 | 1.8 | 3.6 | 97.6 | C |
| 8 | S06 | 1.2 | 2.4 | 100.0 | C |

Total direct spend is 50.0 USD M. Four of eight direct suppliers (50%) account for 81% of spend. Spend ranking says nothing yet about supply risk, which is why a second dimension is needed.

### Step 2: Scoring Rubric and Weights

Each criterion is scored 1 to 5. Higher Supply Risk scores mean greater risk.

**Profit Impact (PI)** uses weights of 0.40 spend, 0.40 criticality and 0.20 quality impact.

| Criterion | Score 1 | Score 3 | Score 5 |
| --- | --- | --- | --- |
| Spend score (computed from share of total direct spend) | under 2% | 5% to under 10% | 15% or more |
| Product criticality | Cosmetic or optional; customers would not notice | Affects a feature or performance level; workaround exists | Product cannot ship or be sold without it; safety or regulatory relevance |
| Quality and failure-cost impact | Defects are cheap and caught at incoming inspection | Defects cause rework or warranty cost | Defects cause safety incidents, recalls or brand damage |

The spend score scale is: 5 for 15% or more, 4 for 10% to under 15%, 3 for 5% to under 10%, 2 for 2% to under 5%, and 1 for under 2%.

**Supply Risk (SR)** uses weights of 0.35 scarcity, 0.25 lead time and volatility, 0.20 geography and 0.20 switching cost.

| Criterion | Score 1 | Score 3 | Score 5 |
| --- | --- | --- | --- |
| Market scarcity | Many qualified suppliers readily available | 3 to 5 qualified alternatives | Sole source or two sources worldwide |
| Lead time and volatility | Under 2 weeks, stable | 6 to 10 weeks, moderate volatility | Over 20 weeks or allocation-prone |
| Geographic and geopolitical exposure | Multiple regions, low hazard | Single region, moderate hazard | Concentrated in a region with high trade-policy or disruption exposure |
| Switching cost and qualification barrier | Under 1 month, no tooling | 3 to 6 months, some tooling or validation | Over 12 months, certification, tooling or design change |

The weighted score for supplier $i$ is:

$$PI_i = \sum_{k=1}^{m} w_k\, s_{ik}, \qquad \sum_{k=1}^{m} w_k = 1$$

and $SR_i$ is computed the same way with its own weights. For S04, the supply risk score is $SR = 0.35(4) + 0.25(5) + 0.20(4) + 0.20(4) = 4.25$.

### Step 3: Calibrated Scoring Session

1. **Silent scoring first.** Each participant scores every supplier independently before any discussion, to limit anchoring on the loudest voice.
2. **Reveal and compare.** Flag any criterion where the spread (maximum minus minimum) is 2 points or more.
3. **Evidence-based discussion.** Discuss flagged items using evidence such as lead-time data, supplier counts and qualification records, not opinions.
4. **Record the consensus** (or the median) and the rationale for every flagged item.
5. **Lock weights before seeing results.** Changing weights after seeing the matrix is a common way to bias the outcome.

The case scores that result from this session are:

| ID | Criticality | Quality | Scarcity | Lead time | Geography | Switching |
| --- | --- | --- | --- | --- | --- | --- |
| S01 | 5 | 5 | 3 | 3 | 3 | 4 |
| S02 | 5 | 4 | 3 | 4 | 3 | 4 |
| S03 | 4 | 4 | 2 | 2 | 2 | 3 |
| S04 | 5 | 4 | 4 | 5 | 4 | 4 |
| S05 | 4 | 3 | 1 | 2 | 2 | 1 |
| S06 | 2 | 2 | 1 | 1 | 1 | 1 |
| S07 | 1 | 1 | 1 | 1 | 2 | 1 |
| S08 | 3 | 2 | 2 | 3 | 3 | 1 |
| S09 | 5 | 5 | 4 | 4 | 5 | 4 |
| S10 | 4 | 3 | 5 | 4 | 5 | 3 |

### Step 4: Compute, Classify and Plot

The cut-off is 3.0 on both axes, and a score of 3.0 or higher counts as "high". The script uses pure Python with no external dependencies.

**Example**

```python
"""Supplier segmentation scoring for the Aurora E-Bikes workshop case."""

PI_WEIGHTS = {"spend": 0.40, "criticality": 0.40, "quality": 0.20}
SR_WEIGHTS = {"scarcity": 0.35, "lead_time": 0.25, "geography": 0.20, "switching": 0.20}
CUTOFF = 3.0

# id, name, tier, direct_spend_usd_m, scoring_spend_usd_m,
# criticality, quality, scarcity, lead_time, geography, switching
SUPPLIERS = [
    ("S01", "VoltPack Assembly",    1, 18.0, 18.0, 5, 5, 3, 3, 3, 4),
    ("S02", "DriveTech Motors",     1,  9.0,  9.0, 5, 4, 3, 4, 3, 4),
    ("S03", "FrameWorks Alloy",     1,  7.5,  7.5, 4, 4, 2, 2, 2, 3),
    ("S04", "CtrlSemi Electronics", 1,  6.0,  6.0, 5, 4, 4, 5, 4, 4),
    ("S05", "BrightSpoke Wheels",   1,  4.5,  4.5, 4, 3, 1, 2, 2, 1),
    ("S06", "FastenAll Hardware",   1,  1.2,  1.2, 2, 2, 1, 1, 1, 1),
    ("S07", "PackRight Packaging",  1,  1.8,  1.8, 1, 1, 1, 1, 2, 1),
    ("S08", "SwiftLogix Freight",   1,  2.0,  2.0, 3, 2, 2, 3, 3, 1),
    ("S09", "CellCore Materials",   2,  0.0, 10.8, 5, 5, 4, 4, 5, 4),
    ("S10", "NeoMag Magnets",       2,  0.0,  0.9, 4, 3, 5, 4, 5, 3),
]


def spend_score(share_pct: float) -> int:
    if share_pct >= 15:
        return 5
    if share_pct >= 10:
        return 4
    if share_pct >= 5:
        return 3
    if share_pct >= 2:
        return 2
    return 1


def classify(pi: float, sr: float) -> str:
    if pi >= CUTOFF and sr >= CUTOFF:
        return "Strategic"
    if pi >= CUTOFF:
        return "Leverage"
    if sr >= CUTOFF:
        return "Bottleneck"
    return "Routine"


def main() -> None:
    total_direct = round(sum(s[3] for s in SUPPLIERS), 2)
    rows = []
    for sid, name, tier, direct, scoring, crit, qual, scar, lead, geo, sw in SUPPLIERS:
        share = round(scoring * 100 / total_direct, 2)
        pi = round(
            PI_WEIGHTS["spend"] * spend_score(share)
            + PI_WEIGHTS["criticality"] * crit
            + PI_WEIGHTS["quality"] * qual,
            2,
        )
        sr = round(
            SR_WEIGHTS["scarcity"] * scar
            + SR_WEIGHTS["lead_time"] * lead
            + SR_WEIGHTS["geography"] * geo
            + SR_WEIGHTS["switching"] * sw,
            2,
        )
        rows.append((sid, name, tier, direct, pi, sr, classify(pi, sr)))

    print(f"{'ID':<4}{'Supplier':<22}{'Tier':<5}{'PI':>5}{'SR':>6}  Quadrant")
    for sid, name, tier, direct, pi, sr, quad in rows:
        print(f"{sid:<4}{name:<22}{'T' + str(tier):<5}{pi:>5.2f}{sr:>6.2f}  {quad}")

    print()
    print(f"Total direct spend: {total_direct:.1f} USD M")
    for quad in ("Strategic", "Leverage", "Routine", "Bottleneck"):
        spend = sum(r[3] for r in rows if r[6] == quad)
        print(f"{quad:<11}{spend:>6.1f} USD M {spend * 100 / total_direct:>5.1f}%")


if __name__ == "__main__":
    main()
```

**Output**

Expected result for the dataset above. Exact column spacing can vary slightly with formatting choices.

```text
ID  Supplier              Tier    PI    SR  Quadrant
S01 VoltPack Assembly     T1    5.00  3.20  Strategic
S02 DriveTech Motors      T1    4.80  3.45  Strategic
S03 FrameWorks Alloy      T1    4.40  2.20  Leverage
S04 CtrlSemi Electronics  T1    4.40  4.25  Strategic
S05 BrightSpoke Wheels    T1    3.40  1.45  Leverage
S06 FastenAll Hardware    T1    2.00  1.00  Routine
S07 PackRight Packaging   T1    1.40  1.20  Routine
S08 SwiftLogix Freight    T1    2.40  2.25  Routine
S09 CellCore Materials    T2    5.00  4.20  Strategic
S10 NeoMag Magnets        T2    2.60  4.35  Bottleneck

Total direct spend: 50.0 USD M
Strategic    33.0 USD M  66.0%
Leverage     12.0 USD M  24.0%
Routine       5.0 USD M  10.0%
Bottleneck    0.0 USD M   0.0%
```

Two points stand out. First, 66% of direct spend sits with only three Strategic suppliers, which signals concentration. Second, the Bottleneck supplier (S10) shows 0.0 direct spend, so a spend-only view would never have flagged it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 540" width="660" height="540" role="img" aria-label="Kraljic Matrix of Aurora E-Bikes Suppliers (svg_diagram)">
<title>Kraljic Matrix of Aurora E-Bikes Suppliers (svg_diagram)</title>
<text x="330" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Kraljic Matrix of Aurora E-Bikes Suppliers (svg_diagram)</text>
<rect x="60" y="40" width="280" height="200" fill="#3b82f6" fill-opacity="0.10" />
<rect x="340" y="40" width="280" height="200" fill="#10b981" fill-opacity="0.12" />
<rect x="60" y="240" width="280" height="200" fill="#9ca3af" fill-opacity="0.12" />
<rect x="340" y="240" width="280" height="200" fill="#f59e0b" fill-opacity="0.14" />
<rect x="60" y="40" width="560" height="400" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="340" y1="40" x2="340" y2="440" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<line x1="60" y1="240" x2="620" y2="240" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<text x="70" y="58" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor" fill-opacity="0.7">LEVERAGE</text>
<text x="610" y="58" text-anchor="end" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor" fill-opacity="0.7">STRATEGIC</text>
<text x="70" y="432" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor" fill-opacity="0.7">ROUTINE</text>
<text x="610" y="432" text-anchor="end" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor" fill-opacity="0.7">BOTTLENECK</text>
<g font-family="sans-serif" font-size="11" fill="currentColor">
<text x="116" y="458" text-anchor="middle">1</text>
<text x="228" y="458" text-anchor="middle">2</text>
<text x="340" y="458" text-anchor="middle">3</text>
<text x="452" y="458" text-anchor="middle">4</text>
<text x="564" y="458" text-anchor="middle">5</text>
<text x="50" y="404" text-anchor="end">1</text>
<text x="50" y="324" text-anchor="end">2</text>
<text x="50" y="244" text-anchor="end">3</text>
<text x="50" y="164" text-anchor="end">4</text>
<text x="50" y="84" text-anchor="end">5</text>
</g>
<text x="340" y="482" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Supply Risk score (SR)</text>
<text transform="translate(16 240) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Profit Impact score (PI)</text>
<circle cx="362" cy="80" r="8" fill="#2563eb" />
<circle cx="390" cy="96" r="8" fill="#2563eb" />
<circle cx="250" cy="128" r="8" fill="#2563eb" />
<circle cx="480" cy="128" r="8" fill="#2563eb" />
<circle cx="166" cy="208" r="8" fill="#2563eb" />
<circle cx="116" cy="320" r="8" fill="#2563eb" />
<circle cx="138" cy="368" r="8" fill="#2563eb" />
<circle cx="256" cy="288" r="8" fill="#2563eb" />
<circle cx="474" cy="80" r="8" fill="none" stroke="#2563eb" stroke-width="2.5" stroke-dasharray="3 2" />
<circle cx="491" cy="272" r="8" fill="none" stroke="#2563eb" stroke-width="2.5" stroke-dasharray="3 2" />
<g font-family="sans-serif" font-size="11" font-weight="bold" fill="currentColor">
<text x="362" y="66" text-anchor="middle">S01</text>
<text x="402" y="100">S02</text>
<text x="262" y="132">S03</text>
<text x="492" y="132">S04</text>
<text x="178" y="212">S05</text>
<text x="128" y="324">S06</text>
<text x="150" y="372">S07</text>
<text x="268" y="292">S08</text>
<text x="474" y="66" text-anchor="middle">S09</text>
<text x="503" y="276">S10</text>
</g>
<circle cx="80" cy="512" r="7" fill="#2563eb" />
<text x="94" y="516" font-family="sans-serif" font-size="12" fill="currentColor">Tier 1 supplier</text>
<circle cx="230" cy="512" r="7" fill="none" stroke="#2563eb" stroke-width="2.5" stroke-dasharray="3 2" />
<text x="244" y="516" font-family="sans-serif" font-size="12" fill="currentColor">Tier 2 supplier (embedded spend)</text>
<text x="640" y="516" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">Cut-off 3.0 on both axes</text>
</svg>

### Step 5: Sensitivity and Boundary Review

A segmentation is only as trustworthy as its stability under reasonable changes to weights and cut-offs.

**Weight sensitivity.** Replace the PI weights with 0.20 spend, 0.50 criticality and 0.30 quality:

| Supplier | PI baseline | PI alternative | Quadrant change |
| --- | --- | --- | --- |
| S05 | 3.40 | 3.50 | None (Leverage) |
| S08 | 2.40 | 2.50 | None (Routine) |
| S10 | 2.60 | 3.10 | **Bottleneck to Strategic** |

S10 flips because its criticality (4) outweighs its tiny spend share once criticality is weighted more heavily. This is a key finding: the supplier's classification depends on a judgment about how much spend should matter.

**Cut-off sensitivity.** Raising the SR cut-off from 3.0 to 3.5 moves S01 (SR 3.20) and S02 (SR 3.45) from Strategic to Leverage. Both have a switching-cost score of 4, so treating them as easily competed would be dangerous.

**Watch band.** Flag any supplier within ±0.5 of a cut-off as a boundary case for explicit judgment. In this case that is S01 (SR 3.20), S02 (SR 3.45), S05 (PI 3.40) and S10 (PI 2.60). Document the final call and the reasoning for each boundary supplier.

### Step 6: Relationship Segmentation with Supplier Preferencing

Overlay the supplier's view of Aurora. Customer Attractiveness (CA, 1 to 5) is based on Aurora's share of the supplier's revenue, payment behavior, forecast quality and growth potential. Buyer dependence uses the SR score as a proxy. The cut-off is 3.0 on both axes.

| ID | Dependence (SR) | CA | Basis for CA | Preferencing quadrant |
| --- | --- | --- | --- | --- |
| S01 | 3.20 | 4 | About 40% of supplier revenue | Core |
| S02 | 3.45 | 4 | About 25% | Core |
| S03 | 2.20 | 4 | About 20% | Exploit |
| S04 | 4.25 | 2 | About 3% | Develop |
| S05 | 1.45 | 3 | About 10% | Exploit |
| S06 | 1.00 | 2 | Under 1% via distributor | Nuisance |
| S07 | 1.20 | 3 | About 12% | Exploit |
| S08 | 2.25 | 2 | About 2% | Nuisance |
| S09 | 4.20 | 2 | About 4% of volume via S01 | Develop |
| S10 | 4.35 | 1 | Under 1% | Develop |

**Implications by preferencing quadrant:**

| Quadrant | Meaning | Posture |
| --- | --- | --- |
| Core | High dependence, attractive customer | Joint planning, shared roadmaps, executive sponsorship |
| Develop | High dependence, unattractive customer | Raise attractiveness: aggregate volume, share forecasts, fair payment terms, longer commitments, access to innovation |
| Exploit | Low dependence, attractive customer | Use competitive tension, rebid, consolidate volume |
| Nuisance | Low dependence, unattractive customer | Standardize, automate and reduce transaction cost |

The "Develop" group (S04, S09, S10) is the most exposed: Aurora needs these suppliers but is a low-priority customer for them. This is where allocation shortages hurt first.

### Step 7: Tier-Aware Analysis

#### Sub-Tier Visibility Maturity

| Level | Description |
| --- | --- |
| L0 | Only the existing supplier master data is known |
| L1 | Tier 1 suppliers are mapped and risk-scored |
| L2 | Tier 2 is mapped for critical parts (the Strategic and Bottleneck categories) |
| L3 | Multi-tier map with shared-node analysis and external risk data |

Typical mapping methods are bill-of-materials explosion, supplier questionnaires, contractual disclosure clauses and external trade or risk data. Treat the accuracy of any single data source as unverified until it is cross-checked.

#### Hidden Concentration

In the case map, the MCU chip vendor (M1) supplies both S04 (controller) and S01 (battery management system). One upstream event could therefore halt two separate Tier 1 suppliers at once:

| Sub-tier node | Tier 1 dependents | Aurora products affected | Exposure |
| --- | --- | --- | --- |
| MCU chip vendor (M1) | S04, S01 | All e-bikes | Common-cause risk; not visible in a Tier 1-only view |
| CellCore (S09) | S01 | All e-bikes | Single-path dependency |
| NeoMag (S10) | S02 | All e-bikes | Single-path dependency |

#### Levers for Indirect Suppliers

| Lever | Description | Applied in the case |
| --- | --- | --- |
| Flow-down clauses | Require Tier 1 to pass quality, traceability, disclosure and audit terms to Tier 2 | S01 to S09 |
| Directed buy (nominated supplier) | Aurora negotiates price, capacity and terms with the Tier 2 and instructs the Tier 1 to buy from it | S02 to S10 magnets |
| Tri-party agreement | Aurora, Tier 1 and Tier 2 sign a capacity and continuity agreement | S01 and S09 |
| Aggregated buying | Combine demand across Tier 1 suppliers to raise attractiveness to a Tier 2 | M1 shared by S04 and S01 |
| Design flexibility | Qualify alternate parts or materials so the design is not locked to a single sub-tier source | Alternate MCU, alternate cell format |

### Step 8: Sourcing Strategies by Segment

#### Segment Playbooks

|  | Strategic | Leverage | Bottleneck | Routine |
| --- | --- | --- | --- | --- |
| **Objective** | Secure advantage and continuity jointly | Maximize value from buying power | Secure supply, reduce dependency | Minimize transaction effort and cost |
| **Supplier base** | One to two, with a qualified contingency | Several qualified, competitive | Qualify alternatives where feasible | Consolidate to few or distributors |
| **Contract and pricing** | Multi-year agreements, open-book or index-linked pricing | Competitive bids, shorter terms, volume tiers | Longer supply commitments, capacity reservation, safety stock | Catalogs, framework agreements, purchasing cards |
| **Relationship** | Partnership, executive sponsor, joint roadmaps | Arm's length with performance management | Supplier development, early warning sharing | Transactional, automated |
| **Key tactics** | Early supplier involvement, joint cost reduction, co-investment | Reverse auctions, TCO bids, should-cost, volume consolidation | Buffer stock, directed buy, design-to-substitute, consignment | VMI, e-procurement, SKU rationalization |
| **KPIs** | On-time-in-full, quality PPM, innovation, risk trend | Savings vs baseline, TCO, price index variance | Cover weeks, alternative readiness, lead-time stability | Cost per transaction, compliance with catalog |
| **Review cadence** | Quarterly business review, monthly operational | Per tender cycle plus quarterly scorecard | Monthly risk review | Annual review |

#### Supplier-Level Strategy Canvas

| ID | Segment | Strategy | First 90-day actions | Target outcome |
| --- | --- | --- | --- | --- |
| S01 | Strategic / Core | Partnership with capacity reservation | Open-book cost review; cell-cost index clause; joint forecast process; require Tier 2 disclosure for cells; begin design work for a second pack source | Stable supply, indexed pricing, qualified contingency within 12 months |
| S02 | Strategic / Core | Multi-year agreement with volume bands | Agree volume bands; add magnet directed-buy provision; start a joint study of a magnet-grade design alternative | Continuity and lower magnet dependency |
| S03 | Leverage / Exploit | Competitive tender on TCO with split award | Shortlist two challengers; build should-cost; index aluminum content and fix the fabrication fee; plan a 70/30 split | Verified TCO savings with maintained tension |
| S04 | Strategic / Develop | Secure and de-risk | Long-term supply agreement with forecast visibility and buffer stock; pin-compatible alternate MCU in the design roadmap; tri-party contact with chip vendor | Reduced allocation exposure |
| S05 | Leverage / Exploit | Annual competitive RFQ | Bundle wheel components; qualify a second source; run an e-auction | Price reduction with unchanged quality |
| S06 | Routine / Nuisance | Simplify and automate | Move to distributor catalog and kanban bins; rationalize part numbers | Lower cost per transaction |
| S07 | Routine / Exploit | Indexed short-term contract | Index to a corrugate price benchmark; standardize carton sizes | Predictable cost, fewer SKUs |
| S08 | Routine / Nuisance | Periodic freight RFQ | Benchmark lanes; set a contract-to-spot mix | Competitive rates, low effort |
| S09 | Strategic / Develop (Tier 2) | Tri-party agreement and alternate qualification | Sign flow-down and traceability terms with S01; evaluate a second cell vendor and alternate cell format; monitor raw-material index | Secured cell supply and traceability |
| S10 | Bottleneck / Develop (Tier 2) | Buffer and dependency reduction | Hold 12 weeks of cover; set up directed buy with S02; qualify a second magnet source; monitor export-control developments | Lower outage probability and impact |

### Step 9: Total Cost of Ownership Comparison

Aurora considers a lower-priced offshore challenger for frames (S03). Annual volume is 50,000 units. Quality cost assumes 200 USD per defective unit. Holding cost assumes a 20% annual carrying rate with average inventory and pipeline days of about 30 for the incumbent and about 80 for the challenger, rounded to the nearest 0.50 USD. The challenger's qualification cost is 450,000 USD amortized over three years, which is 3.00 USD per unit.

| Cost element (USD per unit) | Incumbent | Challenger |
| --- | --- | --- |
| Unit price $P$ | 150.00 | 138.00 |
| Freight, duties and handling $F$ | 6.00 | 14.00 |
| Inventory holding and pipeline $H$ | 2.50 | 6.00 |
| Quality cost $Q$ (1.5% vs 3.0% defect rate × 200) | 3.00 | 6.00 |
| Administration and qualification $A$ | 0.50 | 3.00 |
| **TCO** | **162.00** | **167.00** |

The challenger's price is 12.00 USD (8%) lower, yet its TCO is 5.00 USD higher per unit, a difference of about 250,000 USD per year at 50,000 units. The lesson is that price-only comparisons mislead. The challenger can still be valuable as a qualified minority source (for example a 30% share) that preserves competitive tension, if its quality and lead-time gaps can be closed. All inputs are workshop assumptions.

### Step 10: Bottleneck Risk Quantification and Dual Sourcing

#### Buffer Versus Expected Loss for S10

Assumptions: weekly production is 50,000 / 52 ≈ 961.5 bikes; a magnet set costs about 18 USD (0.9 M USD / 50,000); contribution margin is 400 USD per bike; an 8-week disruption has an assumed 10% annual probability.

| Quantity | Calculation | Result (approx.) |
| --- | --- | --- |
| Weekly margin at risk | 961.5 × 400 | 384,600 USD |
| Loss from an 8-week stoppage | 8 × 384,600 | 3.08 M USD |
| Expected annual loss | 10% × 3.08 M | 308,000 USD |
| Buffer size (12 weeks of cover) | 50,000 × 12 / 52 | about 11,540 sets |
| Inventory value | 11,540 × 18 | about 207,700 USD |
| Annual carrying cost at 20% | 207,700 × 0.20 | about 41,500 USD |

Carrying cost is roughly a seventh of the assumed expected loss, so the buffer is justified on these numbers. Probability and impact are assumptions that the risk lead should challenge in the workshop.

#### Supplier Concentration Under Dual Sourcing

The Herfindahl–Hirschman Index (HHI) for a category is:

$$HHI = \sum_{i} s_i^2$$

where $s_i$ is supplier $i$'s share of category volume in percent.

| Split | HHI |
| --- | --- |
| 100 / 0 | 10,000 |
| 80 / 20 | 6,800 |
| 70 / 30 | 5,800 |
| 60 / 40 | 5,200 |
| 50 / 50 | 5,000 |

A 70/30 split lowers concentration noticeably while keeping the incumbent's scale advantage. The right split depends on switching cost, capacity and volume-discount structure.

### Step 11: Roadmap, KPIs and Governance

| Horizon | Actions |
| --- | --- |
| 0 to 30 days | Approve segmentation; assign category owners; issue sub-tier disclosure requests for S01, S02 and S04; start 12-week cover build for magnets |
| 31 to 90 days | Launch the S03 and S05 tenders; open-book review with S01; negotiate directed-buy terms for S10; start the tri-party discussion for S09; migrate S06 to catalog and kanban |
| 3 to 12 months | Qualify second sources (pack, frame, wheels, magnets); complete the alternate-MCU design change; reach L2 sub-tier visibility for all Strategic and Bottleneck items |

**Programme KPIs:**

- Share of Tier 1 spend with Tier 2 mapped (visibility coverage).
- Share of spend under single-source arrangements.
- Savings and TCO variance against the baseline.
- On-time-in-full and quality PPM for Strategic suppliers.
- Cover weeks for Bottleneck items.
- Number of boundary suppliers with documented decisions.

**Re-segmentation triggers** (in addition to a quarterly review): new product launches, price shocks, supplier financial distress, mergers and acquisitions, geopolitical or regulatory events, and sustained quality or delivery failures.

### Deliverables and Templates

**Segmentation Register (one row per supplier)**

| Field | Example |
| --- | --- |
| Supplier ID, name, tier, category | S10, NeoMag Magnets, Tier 2, NdFeB magnet sets |
| Spend basis (direct or embedded) | Embedded, 0.9 USD M |
| Criterion scores with rationale | Scarcity 5: two sources worldwide |
| PI, SR, quadrant, preferencing quadrant | 2.60, 4.35, Bottleneck, Develop |
| Boundary flag | Yes (PI within ±0.5 of cut-off) |

**Strategy Canvas Fields:** segment, objective, supplier-base design, contract type, pricing mechanism, relationship model, 90-day actions, KPIs, risk response, owner, review date.

**Risk Register Fields:** risk description, tier, likelihood, impact, expected loss, owner, mitigation, early-warning trigger, residual risk.

**Executive One-Pager:** the matrix, the three biggest findings, top five actions, expected value and the resources requested.

### Assessment Rubric

| Criterion | Weight | Exemplary | Developing |
| --- | --- | --- | --- |
| Data quality and spend baseline | 15% | No double counting; embedded spend separated; sources cited | Tier 2 spend summed into total |
| Scoring rigor and calibration | 20% | Rubric anchors applied; spreads discussed; evidence recorded | Scores assigned without rationale |
| Classification and visualization | 15% | Correct quadrants; boundary suppliers flagged | Spend used as the only basis |
| Strategy fit | 25% | Strategy matches segment and preferencing; tactics concrete | Same tactic applied to all segments |
| Tier visibility and risk | 15% | Hidden concentration found; quantified buffer case | Tier 1 only; risk stated qualitatively |
| Roadmap and governance | 10% | Sequenced actions, owners, KPIs and triggers | Generic action list |

### Common Pitfalls and Facilitation Tips

- **Everything becomes "strategic."** [Inference] The Strategic segment is typically a small minority of a supplier base in most programs. If more than a quarter of suppliers land there, re-test the criteria.
- **Confusing price with value.** Always compare TCO, not unit price.
- **Ignoring Tier 2 and beyond.** Bottlenecks often sit upstream of the direct supplier.
- **Changing weights after seeing results.** Lock weights before scoring.
- **One-time exercise.** Without a review cadence and trigger events, the segmentation goes stale.
- **Treating the cut-off as a wall.** Use the watch band and record judgments for boundary suppliers.
- **Applying partnership tactics to non-strategic suppliers** wastes management attention. Applying purely transactional tactics to Strategic suppliers can erode supply continuity.

### Extensions

- **Sustainability and compliance overlay:** add criteria for forced-labor exposure, conflict-minerals due diligence and emissions data. Regulatory requirements and timelines change, so verify the current rules for the relevant markets.
- **Financial health scoring:** add a supplier distress indicator, for example an Altman-style Z-score where financial statements are available.
- **Network analytics:** model the multi-tier map as a graph and identify shared upstream nodes automatically.
- **Scenario stress testing:** simulate loss of a node (for example M1) and measure the production impact.
- **Scaling up:** for hundreds or thousands of suppliers, automate scoring from ERP and external data, and consider clustering to supplement the rubric-based approach.

**Conclusion**

Supplier segmentation converts a long supplier list into a small set of decisions about where to compete, where to partner, where to protect and where to simplify. The Aurora case shows three recurring lessons. Spend and risk are different dimensions. Classification depends on weights and cut-offs that must be tested for sensitivity. The most serious exposures are frequently multiple tiers upstream, so a Tier 1-only view is incomplete. A strategy is only credible when it is tied to a segment, a contract mechanism, a quantified risk or TCO case, an owner and a review cadence.

**Related Topics**

- Multi-tier supply chain mapping and sub-tier visibility methods
- Supplier relationship management (SRM) governance and scorecards
- Total cost of ownership modeling and should-cost analysis
- Dual and multi-sourcing strategy design and volume allocation
- Directed-buy and consignment arrangements
- Supply risk quantification, scenario analysis and safety stock policy
- Supplier development and early supplier involvement
- Category strategy development and negotiation planning
- ESG and regulatory due diligence across supplier tiers
- Supplier financial health monitoring and early-warning systems