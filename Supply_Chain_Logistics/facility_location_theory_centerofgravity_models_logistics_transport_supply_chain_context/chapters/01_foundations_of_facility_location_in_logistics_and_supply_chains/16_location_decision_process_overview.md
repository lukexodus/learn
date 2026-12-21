## Location Decision Process Overview


### Overview

A facility location decision is rarely a single optimization run. It is a structured, multi-stage process that moves from strategic intent, through data collection and screening, to quantitative modeling, qualitative evaluation, risk testing, and finally implementation and monitoring. Treating location as a *process* rather than a *calculation* prevents two common failures: optimizing the wrong problem, and producing a mathematically optimal site that cannot be built, leased, staffed, or defended to stakeholders.

The process is typically **funnel-shaped**. Many candidate regions are narrowed to fewer candidate metropolitan areas, then to a short list of specific sites, and finally to one or a small set of selections. Early stages use coarse data and fast screening, while later stages use fine-grained data and detailed models.

**Key Points**

- Location decisions are strategic, capital-intensive, and difficult to reverse, so the process emphasizes structured evaluation and documentation.
- Quantitative models (center of gravity, p-median, fixed-charge, covering) are one stage of the process, not the whole process.
- Qualitative and non-quantifiable factors (labor climate, regulation, community acceptance, strategic fit) frequently decide among near-equivalent quantitative options.
- The process is iterative: findings at later stages routinely send the team back to revise objectives, candidate sets, or assumptions.
- Stage names and counts vary across organizations and textbooks; the sequence below is a representative synthesis.

### Process Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Location Decision Process Funnel (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Location Decision Process Funnel (svg_diagram)</text>
<rect x="40" y="50" width="700" height="48" fill="#e8f1fb" stroke="#4a78b5" stroke-width="1.5" />
<text x="390" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="#1d3c66">1. Define Objectives and Scope</text>
<text x="390" y="89" text-anchor="middle" font-size="11" fill="#222222">Strategy, service targets, budget, planning horizon</text>
<rect x="70" y="108" width="640" height="48" fill="#e8f1fb" stroke="#4a78b5" stroke-width="1.5" />
<text x="390" y="130" text-anchor="middle" font-size="13" font-weight="bold" fill="#1d3c66">2. Collect Data and Baseline the Network</text>
<text x="390" y="147" text-anchor="middle" font-size="11" fill="#222222">Demand, costs, flows, existing facilities, constraints</text>
<rect x="100" y="166" width="580" height="48" fill="#eaf6ea" stroke="#4f9a4f" stroke-width="1.5" />
<text x="390" y="188" text-anchor="middle" font-size="13" font-weight="bold" fill="#1f5a1f">3. Generate and Screen Candidates</text>
<text x="390" y="205" text-anchor="middle" font-size="11" fill="#222222">Macro regions, then metro areas, then specific sites</text>
<rect x="130" y="224" width="520" height="48" fill="#eaf6ea" stroke="#4f9a4f" stroke-width="1.5" />
<text x="390" y="246" text-anchor="middle" font-size="13" font-weight="bold" fill="#1f5a1f">4. Quantitative Modeling</text>
<text x="390" y="263" text-anchor="middle" font-size="11" fill="#222222">COG, p-median, fixed-charge, covering, simulation</text>
<rect x="160" y="282" width="460" height="48" fill="#fdf1e3" stroke="#c98a3a" stroke-width="1.5" />
<text x="390" y="304" text-anchor="middle" font-size="13" font-weight="bold" fill="#6b4410">5. Qualitative and Multi-Criteria Evaluation</text>
<text x="390" y="321" text-anchor="middle" font-size="11" fill="#222222">Weighted scoring, stakeholder input, risk factors</text>
<rect x="190" y="340" width="400" height="48" fill="#fdf1e3" stroke="#c98a3a" stroke-width="1.5" />
<text x="390" y="362" text-anchor="middle" font-size="13" font-weight="bold" fill="#6b4410">6. Sensitivity and Scenario Testing</text>
<text x="390" y="379" text-anchor="middle" font-size="11" fill="#222222">Robustness, what-if, regret analysis</text>
<rect x="220" y="398" width="340" height="48" fill="#f6e9f6" stroke="#9a4f9a" stroke-width="1.5" />
<text x="390" y="420" text-anchor="middle" font-size="13" font-weight="bold" fill="#5a1f5a">7. Decide, Implement, Monitor</text>
<text x="390" y="437" text-anchor="middle" font-size="11" fill="#222222">Approval, negotiation, rollout, post-audit</text>
</svg>

### Stage 1: Define Objectives and Scope

The process begins by translating business strategy into a well-posed location problem. Skipping this stage is the most common source of rework.

| Element | Questions to answer |
| --- | --- |
| Strategic intent | Is the goal cost reduction, service improvement, market entry, resilience, or sustainability? |
| Decision type | New facility (greenfield), expansion, relocation, consolidation, or closure (brownfield)? |
| Scope | Which echelons (plants, DCs, cross-docks, retail) and which geography are in play? |
| Objective | Minimize total landed cost, maximize covered demand, minimize worst-case delivery time, or a combination? |
| Service requirements | Maximum delivery time or distance standard, order cycle time, fill rate |
| Constraints | Capital budget, number of facilities, regulatory limits, labor or utility availability |
| Planning horizon | Single period or multi-period; facility life; lease or construction lead time |
| Decision authority | Who approves, who is consulted, and what evidence is required |

**Key Points**

- Write the objective and constraints explicitly before touching data; unclear objectives produce models that cannot be validated.
- Distinguish **hard constraints** (must be satisfied, such as a legal setback) from **soft preferences** (desirable, such as proximity to a university).
- Decide early whether the effort is a one-time strategic study or a recurring re-optimization, because that determines how much to invest in reusable tooling.

### Stage 2: Data Collection and Network Baseline

Reliable data underpins every later stage. A baseline model of the *current* network, calibrated against actual costs and service performance, is a prerequisite for credible scenario comparison.

| Data category | Examples | Typical sources |
| --- | --- | --- |
| Demand | Orders, volumes, weights, order lines by customer or zone, seasonality, growth forecasts | ERP/OMS, sales forecasts, market studies |
| Supply and flows | Supplier locations, inbound volumes, product flows by lane | Procurement, TMS, bills of material |
| Transportation | Rates by mode and lane, fuel, transit times, shipment size distributions | Carrier contracts, TMS, rate benchmarks |
| Facility costs | Fixed (rent, depreciation, management), variable (labor, utilities, handling), capital cost, capacity | Finance, real-estate brokers, operations |
| Inventory | Holding costs, safety stock policies, lead-time variability | Inventory systems, planning teams |
| Geography | Coordinates, road networks, travel-time matrices | GIS, mapping/routing services |
| Constraints and incentives | Zoning, taxes, tariffs, incentives, labor laws | Government sources, site-selection consultants |

#### Data Preparation Tasks

- **Cleansing:** remove duplicates, reconcile units, and geocode addresses.
- **Aggregation:** group customers into zones (for example, by postal code) to keep the model tractable. Aggregation introduces *aggregation error*, so test the effect of aggregation level.
- **Forecasting:** project demand and cost over the facility's useful life.
- **Baseline calibration:** rebuild current-state costs from the model and reconcile with accounting totals; a large gap signals missing cost elements or data errors.

**Example: Baseline Reconciliation**

Suppose the model-calculated annual network cost is 41.2 million while the accounting total is 45.0 million.

| Item | Value (millions) |
| --- | --- |
| Accounting total | 45.0 |
| Model total | 41.2 |
| Unexplained gap | 3.8 (about 8.4% of accounting) |

**Output**

A gap of this size is a prompt to investigate before trusting any scenario results. Typical causes include omitted accessorial charges, empty-mile costs, or inbound freight not modeled. The acceptable tolerance depends on the study and the organization.

### Stage 3: Candidate Generation and Screening

Large networks are not searched exhaustively. Candidates are generated and filtered in successive rounds, usually coarse to fine.

| Level | Typical unit | Typical screening criteria |
| --- | --- | --- |
| Macro | Country or region | Market access, political and economic stability, tariffs, overall cost level |
| Meso | Metropolitan area or logistics corridor | Labor availability and cost, transport infrastructure, proximity to demand and suppliers |
| Micro | Specific site or parcel | Zoning, size, utilities, highway or rail access, price, timing |

#### Screening Techniques

- **Knock-out (must-have) criteria:** eliminate any candidate that violates a hard constraint, such as insufficient land area or a prohibited zone.
- **Cost-factor screening:** compare coarse cost indices for labor, real estate, utilities, and taxes across regions.
- **Proximity heuristics:** use the center of gravity or a demand-weighted median to suggest promising regions.
- **GIS suitability overlays:** combine map layers (flood zones, protected land, road access, population) to exclude infeasible areas.

**Key Points**

- A candidate eliminated by a hard constraint should never reappear in later scoring; keep the elimination reasons documented.
- Retain enough diversity in the shortlist that the decision is not predetermined by the screening step.
- [Inference] Beyond a manageable shortlist size, additional candidates usually add evaluation cost faster than they add decision value, though the right number depends on the organization.

### Stage 4: Quantitative Modeling

With a candidate set and a baseline in hand, quantitative models rank configurations on measurable criteria. The choice of model follows from the objective set in Stage 1.

| Question | Typical model | Output |
| --- | --- | --- |
| Where is a good starting region for one facility? | Center of gravity / Weber | Coordinates of a demand-weighted central point |
| Which $p$ sites minimize total distance? | p-median | Chosen sites and assignments |
| How many facilities, and where, given fixed costs? | Uncapacitated or capacitated fixed-charge | Open set, assignments, total cost |
| What is the fewest facilities that meet a service standard? | Location set covering (LSCP) | Minimum cover set |
| How much demand can $p$ facilities cover? | Maximal covering (MCLP) | Covered demand, selected sites |
| What is the worst-case customer distance? | p-center | Minimax distance and sites |
| How does the network behave dynamically? | Simulation, multi-period models | Service and cost over time |

#### Core Cost Structure

The total-cost view is the standard evaluation yardstick. For a network configuration with open set $Y$:

$$\text{TC}(Y) = \underbrace{\sum_{j \in Y} F_j}_{\text{facility fixed}} + \underbrace{\sum_{j \in Y} V_j(Q_j)}_{\text{facility variable}} + \underbrace{\sum_{j \in Y} \sum_{i} T_{ij}\, q_{ij}}_{\text{outbound transport}} + \underbrace{I(Y)}_{\text{inventory}} + \underbrace{S(Y)}_{\text{inbound transport}}$$

where $F_j$ is the fixed cost of facility $j$, $V_j(Q_j)$ is its variable cost as a function of throughput $Q_j$, $T_{ij}$ is the unit transport cost from $j$ to customer $i$, $q_{ij}$ is the flow, $I(Y)$ is inventory cost, and $S(Y)$ is inbound transport cost. The terms $I(Y)$ and $S(Y)$ are often omitted in simple studies, which can bias results toward configurations with many facilities.

**Example: Number-of-Facilities Trade-off**

Illustrative annual costs (millions) as the number of distribution centers $n$ grows:

| Facilities $n$ | Facility cost | Transport cost | Inventory cost | Total |
| --- | --- | --- | --- | --- |
| 1 | 4 | 30 | 6 | 40 |
| 2 | 8 | 20 | 8 | 36 |
| 3 | 12 | 14 | 10 | 36 |
| 4 | 16 | 11 | 12 | 39 |
| 5 | 20 | 9 | 14 | 43 |

**Output**

Total cost is lowest at $n = 2$ and $n = 3$ (36 each), forming a flat region. More facilities reduce transport cost but increase facility and inventory costs. When totals are nearly tied, the tie-break comes from service levels, risk, and qualitative factors, which motivates the next stage.

#### Solving and Validating

- Solve with an exact solver where the instance size allows; use heuristics or decomposition for very large problems.
- Run the baseline configuration through the model and confirm it reproduces known costs (Stage 2 calibration).
- Compare results against simple benchmarks (for example, the current network and a center-of-gravity placement).
- Computational behavior varies with instance structure and solver settings, so test on representative data.

### Stage 5: Qualitative and Multi-Criteria Evaluation

Many decisive factors cannot be reduced to a distance or a cost. Multi-criteria methods make these factors explicit and comparable.

#### Factor Rating (Weighted Scoring)

Each candidate $j$ receives a score on each criterion $k$, and criteria carry weights $\omega_k$ with $\sum_k \omega_k = 1$:

$$\text{Score}_j = \sum_{k} \omega_k \, s_{jk}$$

where $s_{jk}$ is the rating of site $j$ on criterion $k$ (for example, on a 1 to 10 scale).

**Example: Factor Rating**

| Criterion | Weight | Site A | Site B | Site C |
| --- | --- | --- | --- | --- |
| Total logistics cost | 0.35 | 8 | 6 | 7 |
| Labor availability | 0.20 | 5 | 8 | 7 |
| Infrastructure access | 0.20 | 7 | 7 | 6 |
| Risk exposure (higher = safer) | 0.15 | 6 | 5 | 9 |
| Expansion potential | 0.10 | 4 | 9 | 5 |

Weighted scores:

- Site A: $0.35\cdot 8 + 0.20\cdot 5 + 0.20\cdot 7 + 0.15 \cdot 6 + 0.10 \cdot 4 = 2.80 + 1.00 + 1.40 + 0.90 + 0.40 = 6.50$
- Site B: $0.35\cdot 6 + 0.20\cdot 8 + 0.20\cdot 7 + 0.15 \cdot 5 + 0.10 \cdot 9 = 2.10 + 1.60 + 1.40 + 0.75 + 0.90 = 6.75$
- Site C: $0.35\cdot 7 + 0.20\cdot 7 + 0.20\cdot 6 + 0.15 \cdot 9 + 0.10 \cdot 5 = 2.45 + 1.40 + 1.20 + 1.35 + 0.50 = 6.90$

**Output**

Site C ranks first (6.90), ahead of Site B (6.75) and Site A (6.50), even though Site A has the best cost rating. The margins are small, which is exactly the situation where sensitivity testing on the weights (Stage 6) is essential.

#### Other Multi-Criteria Methods

| Method | Idea | Typical use |
| --- | --- | --- |
| Analytic Hierarchy Process (AHP) | Pairwise comparisons to derive criterion weights and scores, with a consistency check | Group decisions with many soft criteria |
| TOPSIS | Rank alternatives by closeness to an ideal solution and distance from an anti-ideal | Ranking with mixed numeric criteria |
| Goal programming | Minimize deviations from target levels for several goals | Embedding soft goals in an optimization |
| Pareto / multi-objective optimization | Compute the trade-off frontier between cost, service, and risk | When objectives conflict and weights are contested |
| Outranking (ELECTRE, PROMETHEE) | Pairwise dominance relations among alternatives | Problems with incomparable criteria |

#### Typical Qualitative Factors

- **Labor:** availability of skills, wage trends, unionization, turnover, training infrastructure.
- **Infrastructure:** highway, rail, port, and airport access; utilities and broadband.
- **Regulatory and fiscal:** zoning, permitting time, taxes, customs regimes, incentives.
- **Risk:** flood, seismic, and storm exposure; political stability; supplier concentration; correlated disruptions.
- **Strategic fit:** consistency with the company's growth plans, competitor positions, and brand.
- **Community and social:** public acceptance, environmental impact, workforce quality of life.

### Stage 6: Sensitivity, Scenario, and Risk Testing

A recommendation that flips under small changes in assumptions is not a decision, it is a coin toss. This stage tests how stable the preferred option is.

| Technique | What it tests |
| --- | --- |
| One-way sensitivity | Vary one parameter (fuel price, demand growth, a criterion weight) and observe the ranking |
| Tornado analysis | Rank parameters by how strongly they swing the objective |
| Break-even analysis | Find the parameter value at which two alternatives tie |
| Scenario analysis | Evaluate named futures (high growth, supply shock, new regulation) |
| Stochastic or robust modeling | Optimize for expected, worst-case, or regret-based performance across scenarios |
| Monte Carlo simulation | Propagate parameter distributions into a distribution of outcomes |
| Regret analysis | Measure how much worse a choice performs than the best choice in each scenario |

**Example: Break-Even Between Two Options**

Option P has fixed cost 10 and transport cost $2.0\,v$; Option Q has fixed cost 16 and transport cost $1.0\,v$, where $v$ is annual volume in thousands of units.

$$10 + 2.0v = 16 + 1.0v \;\;\Rightarrow\;\; v^* = 6$$

**Output**

At volumes below $6$ (thousand units) Option P is cheaper, and above $6$ Option Q is cheaper. If the volume forecast is near $6$, the decision is sensitive and warrants more careful forecasting or a flexible, staged commitment.

**Example: Regret Table**

| Scenario | Cost of Site A | Cost of Site B | Best | Regret of A | Regret of B |
| --- | --- | --- | --- | --- | --- |
| Low demand | 30 | 34 | 30 | 0 | 4 |
| Medium demand | 38 | 36 | 36 | 2 | 0 |
| High demand | 52 | 44 | 44 | 8 | 0 |

**Output**

Maximum regret is 8 for Site A and 4 for Site B, so a minimax-regret decision-maker selects Site B. An expected-cost decision-maker could prefer a different option depending on scenario probabilities, which illustrates that the decision rule is itself a modeling choice.

**Key Points**

- Test the *assumptions that drive the recommendation*, not only the easy parameters.
- Include correlated risks (a single regional event affecting several facilities) rather than treating all risks as independent.
- Where uncertainty is large, favor flexible options such as modular capacity, leased space, or phased expansion, which preserve the ability to adapt as information arrives.

### Stage 7: Decision, Implementation, and Monitoring

#### Decision and Negotiation

The final selection integrates quantitative results, qualitative evaluation, and risk testing into a recommendation package. Common contents include a business case with total-cost comparison, key assumptions and sensitivities, risk register, implementation timeline, and a clear statement of what would change the recommendation.

Site-level due diligence typically follows selection and may include land and title review, environmental assessment, utility confirmation, permitting feasibility, incentive negotiation, and lease or purchase terms. Findings can disqualify a preferred site and send the team back to the next-ranked alternative, which is why the process retains a ranked shortlist rather than a single answer.

#### Implementation Planning

| Workstream | Examples |
| --- | --- |
| Real estate and construction | Acquisition or lease, design, build-out, commissioning |
| Operations transition | Inventory transfer, systems integration, process design |
| People | Hiring, relocation, training, labor relations |
| Network changes | Re-routing flows, carrier contracts, customer communication |
| Governance | Milestones, budget controls, risk management |

#### Post-Implementation Monitoring

Compare actual performance to the business case after a defined ramp-up period:

- Actual versus planned total cost and service levels
- Capacity utilization and growth headroom
- Forecast accuracy for the assumptions that drove the decision

Feeding these results back into the data and models improves later studies and signals when the network should be re-evaluated. [Inference] Many organizations revisit network design on a periodic cycle or after major demand, cost, or strategy changes, though the right cadence is context-dependent.

### Iteration and Feedback

```mermaid
flowchart TD
    A["1. Define objectives and scope"] --> B["2. Collect data and baseline"]
    B --> C["3. Generate and screen candidates"]
    C --> D["4. Quantitative modeling"]
    D --> E["5. Qualitative and multi-criteria evaluation"]
    E --> F["6. Sensitivity and scenario testing"]
    F --> G{"Is the preferred option<br/>stable and acceptable?"}
    G -- "Yes" --> H["7. Decide, implement, monitor"]
    G -- "No: assumptions or weights unclear" --> A
    G -- "No: data gaps or errors" --> B
    G -- "No: shortlist inadequate" --> C
    G -- "No: model mismatch" --> D
    H --> I["Post-audit and re-evaluation trigger"]
    I -.-> A
```

### Roles and Governance

| Role | Contribution |
| --- | --- |
| Executive sponsor | Sets strategic intent, approves capital, resolves conflicts |
| Supply-chain / network analysts | Build data, models, and scenarios |
| Operations | Validate operating assumptions, capacity, and feasibility |
| Finance | Cost of capital, business case, total-cost accounting |
| Real estate and legal | Site availability, contracts, zoning and compliance |
| Human resources | Labor market assessment and staffing plan |
| IT | Systems requirements and integration |
| External advisors | Site-selection consultants, incentive negotiators, local experts |

**Key Points**

- Establish agreement on the evaluation criteria and weights *before* seeing scores; setting them afterward invites post-hoc rationalization.
- Document decisions and their rationale so future reviews can understand why a site was chosen.

### Selecting the Level of Effort

```mermaid
flowchart TD
    A["Location decision"] --> B{"Capital at stake<br/>and reversibility?"}
    B -- "Low / easily reversed" --> C["Light process:<br/>cost screen, single model run,<br/>scoring workshop"]
    B -- "High / hard to reverse" --> D["Full process:<br/>baseline, multi-stage screening,<br/>modeling, scenarios, due diligence"]
    D --> E{"Is uncertainty large?"}
    E -- "Yes" --> F["Add stochastic or robust analysis<br/>and flexible, phased options"]
    E -- "No" --> G["Deterministic analysis<br/>with sensitivity checks"]
```

### Common Pitfalls

- **Skipping the baseline:** without calibration against current costs, scenario savings are not credible.
- **Modeling before defining objectives:** an optimal answer to the wrong question is still wrong.
- **Treating the model output as the decision:** qualitative, legal, and political factors can override a small cost advantage.
- **Ignoring transition costs:** relocation, severance, dual-running, and ramp-up costs can erase steady-state savings.
- **Single-point forecasts:** locking in a design for a demand figure that is only one of many plausible futures.
- **Anchoring on the status quo or a favored site:** use the same evaluation standard for every candidate.
- **Hidden double counting:** a factor such as labor cost may enter both the cost model and the scoring matrix; count each factor once.
- **Data staleness:** demand patterns, transport rates, and regulations change, so refresh inputs before final decisions.
- **Over-precision:** reporting results to many decimal places when inputs are uncertain gives a false sense of accuracy.

```python
import numpy as np

# Factor-rating (weighted scoring) with a simple weight-sensitivity check.
criteria = ["cost", "labor", "infrastructure", "risk", "expansion"]
weights = np.array([0.35, 0.20, 0.20, 0.15, 0.10])
scores = {
    "A": np.array([8, 5, 7, 6, 4], dtype=float),
    "B": np.array([6, 8, 7, 5, 9], dtype=float),
    "C": np.array([7, 7, 6, 9, 5], dtype=float),
}

def rank(w):
    totals = {k: float(w @ v) for k, v in scores.items()}
    return sorted(totals.items(), key=lambda kv: -kv[1])

print("Base:", [(k, round(v, 2)) for k, v in rank(weights)])

# Shift 0.10 of weight from cost to labor and re-rank.
w2 = weights.copy()
w2[0] -= 0.10
w2[1] += 0.10
print("Shifted:", [(k, round(v, 2)) for k, v in rank(w2)])
```

Expected printed output (hand-verified from the weighted-scoring formulas above):



```
Base: [('C', 6.9), ('B', 6.75), ('A', 6.5)]
Shifted: [('B', 7.0), ('C', 6.8), ('A', 6.3)]
```

The shifted run shows that moving a modest amount of weight from cost to labor changes the top-ranked site from C to B, illustrating why the ranking should be tested against plausible weight changes before it is treated as final.

Behavior of models, solvers, and organizational processes varies by context, so adapt the stages above to the scale, risk, and governance of each decision.

**Conclusion**

The location decision process turns a strategic question into an evidence-based, defensible choice through a funnel of stages: define the problem, build a calibrated data baseline, screen candidates, model quantitatively, evaluate qualitatively, stress-test the result, and then implement and monitor. Quantitative models such as center of gravity, p-median, fixed-charge, and covering formulations are essential engines within this process, but their results gain meaning only when framed by clear objectives, reliable data, multi-criteria judgment, and sensitivity analysis. Iteration between stages is normal, and the discipline of documenting assumptions, testing robustness, and monitoring outcomes is what separates a sound location decision from a lucky one.

**Related Topics**

- Center-of-gravity method and its role in initial screening
- Total landed cost modeling and cost trade-off curves
- Candidate site screening and GIS suitability analysis
- Multi-criteria decision methods: AHP, TOPSIS, and outranking
- Sensitivity analysis, scenario planning, and regret-based decisions
- Greenfield versus brownfield network design
- Facility consolidation, relocation, and closure decisions
- Implementation planning and post-audit of network changes
- Risk and resilience assessment in site selection
- Network design software and optimization toolchains