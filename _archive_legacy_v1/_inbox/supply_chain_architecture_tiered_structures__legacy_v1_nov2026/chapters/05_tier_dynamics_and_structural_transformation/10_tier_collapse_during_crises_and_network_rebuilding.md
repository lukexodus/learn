## Tier Collapse During Crises and Network Rebuilding


### Scope and Definitions

A **tier** denotes a supplier's distance from the focal firm (usually the OEM or brand owner). Tier-1 suppliers ship directly to the focal firm, Tier-2 suppliers ship to Tier-1, Tier-3 suppliers ship to Tier-2, and so on, down to raw materials and basic inputs. A **tier-structured network** is the directed graph of these supply relationships.

**Tier collapse** is the loss of function of one or more nodes (suppliers, plants, lanes, or service providers) in a tier, severe or long enough to exhaust downstream buffers, so that stoppages propagate to adjacent tiers and up to the focal firm. The term covers two related phenomena:

- **Functional collapse:** nodes stop delivering (fire, flood, cyberattack, sanctions, insolvency, pandemic closures).
- **Structural collapse:** a tier is hollowed out, with suppliers exiting, consolidating, or going bankrupt, so the network's topology permanently loses redundancy or capability.

**Network rebuilding** is the deliberate restoration and redesign of the supply network after a collapse. It covers restarting flows, replacing or re-qualifying nodes, and changing topology so the next shock has a smaller blast radius.

A **disruption** is a deviation absorbed by buffers and expediting. A **collapse** occurs when the disruption outlasts the network's ability to cover it. The distinction is quantified with the Time-to-Survive and Time-to-Recover metrics defined later in this document.

**Key Points**

- Collapse is usually a *topology problem* (hidden concentration, shared dependencies, thin buffers), not just an *event problem*.
- Deep-tier failures are the most dangerous because visibility is lowest there and substitution lead times are longest.
- Rebuilding is only effective if it changes structure (independence of sources, chokepoint coverage, visibility), not just the supplier names on the approved vendor list.

---

### Why Tiered Networks Are Fragile

| Structural Driver | Mechanism | Collapse Consequence |
| --- | --- | --- |
| Deep-tier concentration | Many Tier-1 suppliers depend on the same few Tier-3 producers (an hourglass or bow-tie topology) | One site failure stops multiple Tier-1s at once |
| Opacity | Focal firms typically contract and audit only Tier-1; sub-tier relationships are unmapped | Exposure is discovered after the shock, not before |
| Lean inventory and JIT | Buffers sized for normal variability, not for multi-week outages | Time-to-Survive is short |
| Single or sole sourcing | Qualification costs and scale economies push toward one source per part | No fallback node |
| Long qualification lead times | New sources need testing, certification, tooling, and customer approval | Time-to-Recover for substitution is months, not days |
| Geographic clustering | Industry clusters (fabs, chemical complexes, ports) share hazards | Correlated failures defeat nominal redundancy |
| Financial coupling | Lower-tier SMEs operate on thin working capital and depend on trade credit | A demand drop or credit squeeze triggers insolvency |
| Information distortion | Order signals amplify upstream (bullwhip) and panic ordering creates phantom demand | Scarcity is worsened by hoarding |

Empirical studies of firm-level production networks generally report heavy-tailed degree distributions, meaning a small number of nodes have a very large number of customers or suppliers. Such networks tolerate random failures well but are vulnerable to failures at high-degree or high-betweenness nodes.

---

### Taxonomy of Crisis Triggers

| Trigger Class | Typical Example | Tiers Most Affected | Duration Profile |
| --- | --- | --- | --- |
| Single-site physical | Plant fire, explosion | Tier-2/3 specialty producers | Weeks to months |
| Regional natural hazard | Earthquake, tsunami, flood, winter storm | Whole industrial clusters | Weeks to months, with correlated failures |
| Logistics link failure | Canal blockage, port closure, carrier bankruptcy, route diversion | Transport and logistics tier | Days to months |
| Systemic or global | Pandemic, financial crisis | All tiers, supply and demand simultaneously | Months to years |
| Financial contagion | Supplier insolvency, trade-credit contraction | Lower tiers, SMEs | Persistent, structural |
| Cyber | Ransomware or wiper malware on supplier or logistics IT | Any tier with shared IT or ERP | Days to weeks |
| Geopolitical or policy | Sanctions, export controls, tariffs, conflict | Region-specific nodes | Months to years |
| Demand collapse | Sudden order cancellations followed by rebound | Upstream capacity decisions | Produces shortages on rebound |

Real crises are often compound: a physical shock plus logistics congestion plus panic ordering plus financial stress.

---

### Propagation Mechanics

#### Threshold Cascade Model

Each node $j$ receives inputs from upstream suppliers $i$ with input-share weights $w_{ij}$, where $\sum_i w_{ij} = 1$. Let $F(t)$ be the set of failed nodes at round $t$. The **lost input share** is

$$L_j(t) = \sum_{i \in F(t)} w_{ij}$$

Node $j$ has a pre-arranged **backup share** $b_j$ (qualified alternates, safety stock, spot supply) and a failure **tolerance** $\tau_j$. Node $j$ fails in the next round if

$$\max\left(0,\; L_j(t) - b_j\right) \ge \tau_j$$

This is a simplified, deterministic abstraction. Real nodes degrade gradually, rebalance product mix, and draw on inventory, so treat it as a structural stress-testing tool rather than a forecast.

#### Input-Output Views

Two classical linear models describe propagation direction:

- **Leontief (demand-pull) model:** $x = (I - A)^{-1} f$, where $A_{ij}$ is the input of $i$ required per unit of output of $j$ and $f$ is final demand. A *demand* shock propagates *upstream* through the Leontief inverse.
- **Ghosh (supply-push) model:** $x^{\top} = v^{\top}(I - B)^{-1}$, where $B_{ij}$ is the share of $i$'s output allocated to $j$ and $v$ is primary input. A *supply* shock propagates *downstream* through the Ghosh inverse.

Both assume fixed coefficients (no substitution). They therefore give an upper bound on propagation, which is appropriate for worst-case analysis.

#### Time-to-Survive and Time-to-Recover

- **Time-to-Recover ($TTR_i$):** the time for node $i$ (or its replacement) to return to full function.
- **Time-to-Survive ($TTS_i$):** the maximum time the downstream network can continue to meet demand after node $i$ fails, given inventory, alternates, and flexible capacity.

The **exposure gap** and the **expected loss** are

$$G_i = \max\left(0,\; TTR_i - TTS_i\right)$$



$$E[L] = \sum_{s} p_s \cdot m \cdot G_s$$

where $p_s$ is the scenario probability and $m$ is the daily margin at risk. Collapse corresponds to $G_i > 0$.

#### Resilience Triangle

Let $Q(t)$ be network performance (for example, percentage of demand fulfilled), $Q_0$ the pre-shock level, $t_0$ the shock time, and $t_1$ the full recovery time. The **resilience loss** is

$$R_L = \int_{t_0}^{t_1} \left[Q_0 - Q(t)\right] dt$$

A normalized resilience score is

$$R = 1 - \frac{R_L}{Q_0\,(t_1 - t_0)}$$

Resilience improves by reducing the depth of the drop (buffers, redundancy), shortening its duration (fast recovery capability), or both.

#### Amplification Effects

- **Ripple effect:** a disruption propagates structurally through dependencies, as the cascade model describes.
- **Bullwhip effect:** order variability amplifies upstream. In crises, shortage gaming (placing inflated or duplicate orders to secure allocation) creates phantom demand that deepens scarcity and then triggers cancellations when supply normalizes.

---

### Phases of a Collapse and Rebuild

```mermaid
flowchart LR
    A["Latent vulnerability: concentration, opacity, lean buffers"] --> B["Trigger event"]
    B --> C["Buffer depletion: TTS clock runs"]
    C --> D{"TTR greater than TTS?"}
    D -- "No" --> E["Absorbed disruption: expedite and draw down buffers"]
    D -- "Yes" --> F["Cascade: stoppages across tiers"]
    F --> G["Triage and allocation"]
    G --> H["Restart and recovery"]
    H --> I["Structural rebuilding"]
    I --> J["Institutionalize: monitoring, contracts, drills"]
    J --> A
```

---

### Illustration of a Cascade

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Tier Collapse Cascade from a Single Tier-3 Failure (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" stroke="#999999" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Tier Collapse Cascade from a Single Tier-3 Failure (svg_diagram)</text>
<text x="90" y="52" text-anchor="middle" font-weight="bold" fill="#222222">Tier-3 (raw)</text>
<text x="270" y="52" text-anchor="middle" font-weight="bold" fill="#222222">Tier-2</text>
<text x="450" y="52" text-anchor="middle" font-weight="bold" fill="#222222">Tier-1</text>
<text x="630" y="52" text-anchor="middle" font-weight="bold" fill="#222222">OEM</text>
<line x1="140" y1="90" x2="218" y2="119" stroke="#666666" stroke-width="1.5" marker-end="url(#arrGray)" />
<line x1="140" y1="150" x2="218" y2="121" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<line x1="140" y1="150" x2="218" y2="179" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<line x1="140" y1="210" x2="218" y2="181" stroke="#666666" stroke-width="1.5" marker-end="url(#arrGray)" />
<line x1="140" y1="270" x2="218" y2="270" stroke="#666666" stroke-width="1.5" marker-end="url(#arrGray)" />
<line x1="320" y1="120" x2="398" y2="149" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<line x1="320" y1="180" x2="398" y2="151" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<line x1="320" y1="180" x2="398" y2="229" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<line x1="320" y1="270" x2="398" y2="231" stroke="#666666" stroke-width="1.5" marker-end="url(#arrGray)" />
<line x1="500" y1="150" x2="578" y2="189" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<line x1="500" y1="230" x2="578" y2="191" stroke="#c0392b" stroke-width="2" marker-end="url(#arrRed)" />
<rect x="40" y="70" width="100" height="40" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="90" y="95" text-anchor="middle" fill="#111111">R1</text>
<rect x="40" y="130" width="100" height="40" rx="6" fill="#f5b7b1" stroke="#c0392b" stroke-width="3" />
<text x="90" y="147" text-anchor="middle" fill="#111111">R2 (shock)</text>
<text x="90" y="162" text-anchor="middle" font-size="11" fill="#111111">round 0</text>
<rect x="40" y="190" width="100" height="40" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="90" y="215" text-anchor="middle" fill="#111111">R3</text>
<rect x="40" y="250" width="100" height="40" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="90" y="275" text-anchor="middle" fill="#111111">R4</text>
<rect x="220" y="100" width="100" height="40" rx="6" fill="#f5b7b1" stroke="#c0392b" stroke-width="1.5" />
<text x="270" y="117" text-anchor="middle" fill="#111111">S1</text>
<text x="270" y="132" text-anchor="middle" font-size="11" fill="#111111">fails: round 1</text>
<rect x="220" y="160" width="100" height="40" rx="6" fill="#f5b7b1" stroke="#c0392b" stroke-width="1.5" />
<text x="270" y="177" text-anchor="middle" fill="#111111">S2</text>
<text x="270" y="192" text-anchor="middle" font-size="11" fill="#111111">fails: round 1</text>
<rect x="220" y="250" width="100" height="40" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="270" y="275" text-anchor="middle" fill="#111111">S3</text>
<rect x="400" y="130" width="100" height="40" rx="6" fill="#f5b7b1" stroke="#c0392b" stroke-width="1.5" />
<text x="450" y="147" text-anchor="middle" fill="#111111">T1</text>
<text x="450" y="162" text-anchor="middle" font-size="11" fill="#111111">fails: round 2</text>
<rect x="400" y="210" width="100" height="40" rx="6" fill="#f5b7b1" stroke="#c0392b" stroke-width="1.5" />
<text x="450" y="227" text-anchor="middle" fill="#111111">T2</text>
<text x="450" y="242" text-anchor="middle" font-size="11" fill="#111111">fails: round 2</text>
<rect x="580" y="170" width="100" height="40" rx="6" fill="#f5b7b1" stroke="#c0392b" stroke-width="1.5" />
<text x="630" y="187" text-anchor="middle" fill="#111111">OEM</text>
<text x="630" y="202" text-anchor="middle" font-size="11" fill="#111111">fails: round 3</text>
<text x="380" y="318" text-anchor="middle" fill="#222222">Baseline scenario, no backups: 6 of 10 nodes collapse in 3 rounds from one Tier-3 failure.</text>
<rect x="190" y="334" width="14" height="14" fill="#f5b7b1" stroke="#c0392b" />
<text x="210" y="346" fill="#222222">failed node / red flow</text>
<rect x="390" y="334" width="14" height="14" fill="#d5f5e3" stroke="#1e8449" />
<text x="410" y="346" fill="#222222">surviving node / gray flow</text>
</svg>

---

### Historical Case Patterns

Figures below are commonly cited approximations and vary by source.

| Event | What Failed | Propagation Pattern | Lesson |
| --- | --- | --- | --- |
| Aisin Seiki plant fire (1997) | Sole-source supplier of a brake component (P-valves) for Toyota | Toyota production stopped for days; many Toyota-group suppliers improvised alternative production | Sole-sourcing at a low-visibility node; rapid collaborative re-tooling can compress recovery |
| Philips Albuquerque fab fire (2000) | Shared chip supplier for two handset makers | One handset maker secured alternative capacity quickly; the other was slow to react and reported large losses | Speed of detection and escalation determines who captures scarce alternative capacity |
| Tohoku earthquake and tsunami (2011) | Microcontroller fabs and specialty pigment producers in Japan | Multiple automakers and electronics firms were affected through Tier-2/3 dependencies they had not mapped | Hidden sub-tier chokepoints; post-event efforts such as Toyota's parts and site database (RESCUE) focused on multi-tier visibility |
| Thailand floods (2011) | Industrial estates hosting hard-disk-drive and component plants | Global storage supply constrained | Geographic clustering produces correlated failures |
| Hanjin Shipping insolvency (2016) | Major container carrier | Cargo stranded; port and customer disputes | Logistics-tier financial failure is a supply risk |
| NotPetya (2017) | Shared enterprise IT at a shipping and logistics group and others | Terminal operations disrupted across ports | Cyber failures propagate through shared digital infrastructure |
| COVID-19 (2020 onward) | Simultaneous supply and demand shocks across all tiers | Lockdown closures, demand swings, container imbalance, labor shortages | Systemic shocks defeat regional redundancy; demand whiplash converts a supply dip into prolonged shortage |
| Texas Winter Storm Uri (2021) | Petrochemical and resin plants | Plastics and chemical shortages across downstream industries | Utility and infrastructure dependencies create common-cause failures |
| Suez Canal blockage (2021) | One critical logistics link for roughly six days | Vessel queues and schedule disruption extended beyond the blockage period | Link failures cause knock-on congestion much longer than the initial blockage |
| Automotive semiconductor shortage (2020 to 2022) | Mature-node chip capacity after demand misforecasting and reallocation, plus fab incidents | Vehicle production curtailed worldwide | Order cancellations followed by rebound can lock out low-priority buyers; direct supplier agreements became more common |
| Ukraine war (2022 onward) | Wire-harness plants, certain gases and metals | European automotive and industrial lines disrupted | Geopolitical shocks can hit labor-intensive, low-value Tier-2 nodes that are hard to relocate |
| Red Sea diversions (late 2023 onward) | Shipping route through the Suez corridor | Longer transit times, schedule unreliability, rate volatility | Link-level shocks require inventory and lead-time planning, not just supplier redundancy |

---

### Detection and Visibility

#### Multi-Tier Mapping Method

1. **Select critical products** by revenue, margin, or regulatory importance.
2. **Explode the bill of materials (BOM)** to identify critical components and materials.
3. **Identify the supplier and the manufacturing site** (not just the legal entity) for each critical item.
4. **Request sub-tier disclosure** from Tier-1 suppliers for critical inputs, and cross-check with customs and shipment data, third-party risk-intelligence providers, and site-level data.
5. **Build the graph:** nodes carry site, capacity, location, and financial-health attributes; edges carry volume share, lead time, and substitutability.
6. **Refresh periodically,** because mapped networks drift as suppliers change sources.

#### Criticality and Risk Scoring

A failure-mode-style score ranks nodes:

$$RPN_i = S_i \times O_i \times D_i$$

where $S_i$ is severity (impact on output), $O_i$ is likelihood of occurrence, and $D_i$ is difficulty of detection or substitution (higher means harder). Calibration is organization-specific.

Graph measures help find structural chokepoints:

- **Articulation points:** nodes whose removal disconnects a product's supply path.
- **Betweenness centrality:** the share of supply paths passing through a node.
- **Common-cause clusters:** nodes sharing a site, utility, region, or parent company.
- **Effective source count:** with supplier shares $s_i$, the Herfindahl-Hirschman index is $HHI = \sum_i s_i^2$ and the effective number of independent sources is $N_{eff} = 1/HHI$. A 90/10 split gives $HHI = 0.82$ and $N_{eff} \approx 1.22$, so the second source offers little real protection. A 50/50 split gives $N_{eff} = 2$.

#### Early-Warning Indicators

| Indicator Category | Example Signals |
| --- | --- |
| Supplier performance | On-time-delivery slippage, lead-time creep, rising quality escapes |
| Financial health | Payment delays, credit-score downgrades, covenant breaches |
| Capacity signals | Allocation notices, force majeure declarations, extended lead-time quotes |
| External hazards | Weather and seismic alerts, port congestion indices, conflict and sanctions news |
| Network signals | Spike in orders from peers, spot-market price jumps, broker offers for scarce parts |

Thresholds on these indicators should trigger pre-defined actions (increase monitoring, pull forward orders, activate alternates), not just dashboards.

---

### Crisis Response Playbook

#### Time-Phased Actions

| Phase | Horizon | Core Actions |
| --- | --- | --- |
| Stabilize | 0 to 72 hours | Activate the crisis team; confirm supplier status and safety; identify affected parts via the mapped BOM; freeze non-essential commitments; communicate to customers and suppliers |
| Assess | Days 3 to 14 | Quantify $TTS$ per affected part; estimate $TTR$ with supplier site-visit evidence; segment inventory (on hand, in transit, at suppliers); identify alternates already qualified |
| Mitigate | Weeks 2 to 8 | Expedite alternates; seek engineering deviations (form-fit-function equivalents); reroute logistics; allocate scarce supply; provide financial support to viable distressed suppliers |
| Restart | Weeks to months | Phase-in recovered capacity in line with allocation priorities; verify quality of restarted and substitute supply before releasing volume |
| Rebuild | Months to years | Execute structural changes described in the rebuilding section |

#### Scarce-Supply Allocation

When one or more critical parts are short, allocation can be formulated as a linear program. Let $x_p$ be units of product $p$ built, $m_p$ its contribution margin, $a_{pk}$ units of scarce part $k$ per unit of product, $S_k$ available supply, and $d_p$ demand or contractual commitment:

$$\max_{x}\ \sum_{p} m_p\, x_p \quad \text{s.t.} \quad \sum_{p} a_{pk}\, x_p \le S_k\ \ \forall k, \quad 0 \le x_p \le d_p$$

Real allocation also weights penalty clauses, strategic customers, safety-critical products, and downstream bottlenecks, so the LP is a starting point for decision support rather than a complete policy.

#### Practical Response Tactics

- **Spot buying:** electronics and other regulated components carry counterfeit and quality risk; prefer authorized channels and incoming inspection or testing.
- **Engineering flexibility:** pre-approved alternates and design deviations shorten substitution time.
- **Supplier financial support:** accelerated payments, advances, or supply-chain-finance programs can keep viable lower-tier suppliers alive.
- **Government engagement:** some jurisdictions have priority or allocation mechanisms for critical programs (for example, priority-rated orders in certain U.S. defense and critical-infrastructure contexts); applicability is jurisdiction-specific.
- **Customer communication:** early, honest allocation messaging reduces panic ordering.
- **Avoid shortage gaming:** inflating orders worsens network-wide scarcity and exposes the firm to cancellation costs when supply normalizes.

---

### Network Rebuilding

#### Rebuilding Process

1. **Post-incident analysis by tier:** reconstruct the failure path, noting where visibility, buffers, or contracts failed.
2. **Re-map the network** with updated site-level and sub-tier data.
3. **Identify chokepoints:** single-source nodes, articulation points, high-betweenness nodes, and common-cause clusters.
4. **Set resilience targets:** for example, require $TTS \ge TTR$ for defined scenarios (such as a single-site loss of the most critical suppliers).
5. **Select interventions** by comparing the cost of each option against the reduction in expected loss.
6. **Qualify and onboard** new sources, including trial production, audits, and customer approvals.
7. **Test** through tabletop exercises and simulated cascades.
8. **Institutionalize** through governance, KPIs, supplier contracts, and recurring re-mapping.

```mermaid
flowchart TD
    A["Identify chokepoint node"] --> B{"Multiple qualified sources exist?"}
    B -- "Yes" --> C{"Sources independent at deeper tiers?"}
    B -- "No" --> D{"Design change allows alternates?"}
    C -- "Yes" --> E["Maintain and monitor source shares"]
    C -- "No" --> F["Map common-cause dependency and diversify upstream"]
    D -- "Yes" --> G["Re-specify and qualify a second source"]
    D -- "No" --> H{"Buffer or direct contract economical?"}
    H -- "Yes" --> I["Safety stock plus capacity reservation"]
    H -- "No" --> J["Insource, invest, or accept and insure the risk"]
```

#### Intervention Toolkit

| Strategy | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Multi-sourcing | Qualify two or more sources for critical inputs | Direct protection against node failure | Nominal redundancy fails if sources share a Tier-2/3 dependency or region; split volumes can raise unit cost |
| Geographic diversification | Regionalization, nearshoring, "China plus one" style footprints | Reduces regional correlated risk | New regions may have immature supplier bases; consolidation in a single new country recreates concentration |
| Strategic buffers | Safety stock placed at chokepoints, not everywhere | Extends $TTS$ at low coordination cost | Carrying cost, obsolescence, working capital; ineffective if $TTR$ is far longer than the buffer |
| Design for supply | Component standardization, commonality, modular architectures, pre-approved alternates in the BOM | Shortens substitution time; broadens the supplier pool | Requires engineering investment and may conflict with performance optimization |
| Directed buy and tier flattening | The focal firm contracts directly with critical Tier-2/3 suppliers and consigns inputs to Tier-1 | Gains visibility and priority access | Added management burden and shifted liability; Tier-1 may resist |
| Capacity reservation and long-term agreements | Prepayments, take-or-pay, joint investment in capacity | Secures allocation in shortages | Locks in commitments; demand risk moves to the buyer |
| Vertical integration or equity stakes | Insource or invest in chokepoint capability | Control over critical capability | Capital-intensive; reduces flexibility |
| Supplier financial resilience | Early-payment programs, supply-chain finance, joint working-capital support | Prevents insolvency-driven structural collapse | Requires credit-risk management; benefit may not reach deep tiers without explicit pass-through |
| Industry collaboration | Shared databases of sites and parts, mutual aid agreements, inventory pools | Spreads cost; speeds restart | Antitrust and confidentiality constraints must be managed |
| Contract design | Allocation-priority clauses, defined force majeure, step-in rights, sub-tier disclosure obligations | Clarifies rights during crises | Enforceability and supplier acceptance vary |
| Risk transfer | Contingent business interruption or parametric insurance | Offsets financial loss | Does not restore physical supply; coverage terms and exclusions vary |
| Digital capability | Control towers, digital twins, event-driven alerting | Faster detection and what-if analysis | Only as good as the underlying multi-tier data |

#### Qualification Lead Times

Time to bring a new source to production varies widely by industry. [Inference] Typical orders of magnitude are weeks to a few months for commodity or machined components with established approval processes (such as automotive production part approval), many months to over a year for semiconductors or specialty chemicals, and potentially years for regulated products such as pharmaceuticals where regulatory change approvals are required. Plan rebuilding timelines against the specific approval regime for each part.

#### True versus Nominal Redundancy

Redundancy is effective only if failure modes are independent. Test each pair of alternate sources for:

- shared upstream material or component suppliers,
- shared region, utility, or port,
- shared parent company or financial backer,
- shared logistics lane or IT platform.

Where independence fails, either diversify upstream or treat the pair as a single node in risk calculations.

---

### Cost-Resilience Trade-off

Resilience investments are justified when their cost is below the reduction in expected loss. For a candidate set of interventions $I$:

$$\min_{I}\ \ C(I) + E[L \mid I]$$

Carrying cost of added buffer inventory of value $V$ at annual holding rate $h$ over $d$ days is approximately

$$C_{carry} = V \cdot h \cdot \frac{d}{365}$$

#### Worked Example: Sole-Source Microcontroller

Illustrative figures: a Tier-1 module maker holds 20 days of cover for a microcontroller produced at a single Tier-3 fab. Recovery of that fab after a severe incident is estimated at 90 days. Daily margin at risk for the OEM is $2 million. Assume that any alternate source delivers full volume once ramped (a simplification).

| Option | Effective TTS (days) | TTR relevant to gap (days) | Gap $G$ (days) | Unmitigated Loss |
| --- | --- | --- | --- | --- |
| Baseline | 20 | 90 | 70 | $140 million |
| Add buffer to 45 days | 45 | 90 | 45 | $90 million |
| Qualify alternate source ramping in 40 days | 20 | 40 | 20 | $40 million |
| Buffer (45 days) plus alternate (40-day ramp) | 45 | 40 | 0 | $0 |

The combined option eliminates the gap because inventory covers the alternate source's ramp time. In practice, ramps are partial and incremental, so a more careful model would use a ramp curve rather than a step.

---

### Simulation Example: Stress-Testing a Tiered Network

The following deterministic Python script implements the threshold cascade model from earlier on a ten-node network (four Tier-3, three Tier-2, two Tier-1, one OEM) and compares three backup configurations. Behavior may vary with modified weights, tolerance, or update rules; this is an illustrative structural model, not a forecasting tool.

**Example**

```python
# Supplier -> customer input shares. For each customer, shares sum to 1.0.
INPUT_SHARES = {
    "S1":  {"R1": 0.5, "R2": 0.5},
    "S2":  {"R2": 0.5, "R3": 0.5},
    "S3":  {"R4": 1.0},
    "T1":  {"S1": 0.5, "S2": 0.5},
    "T2":  {"S2": 0.6, "S3": 0.4},
    "OEM": {"T1": 0.4, "T2": 0.6},
}

ALL_NODES = {"R1", "R2", "R3", "R4", "S1", "S2", "S3", "T1", "T2", "OEM"}


def simulate(shocked, backup=None, tolerance=0.5):
    """
    Synchronous threshold cascade.
    - shocked:   set of initially failed nodes
    - backup:    dict node -> share of inputs that can be replaced (alternates, stock)
    - tolerance: effective lost-input share at which a node fails
    """
    backup = backup or {}
    failed = set(shocked)
    rounds = [sorted(failed)]

    while True:
        newly_failed = set()
        for node, shares in INPUT_SHARES.items():
            if node in failed:
                continue
            lost = sum(w for supplier, w in shares.items() if supplier in failed)
            effective_loss = max(0.0, lost - backup.get(node, 0.0))
            if effective_loss >= tolerance - 1e-9:
                newly_failed.add(node)
        if not newly_failed:
            break
        failed |= newly_failed
        rounds.append(sorted(newly_failed))

    return failed, rounds


scenarios = {
    "Baseline (no backups)":    {},
    "Backup at S2 only":        {"S2": 0.5},
    "Backup at S1 and S2":      {"S1": 0.5, "S2": 0.5},
}

for name, backup in scenarios.items():
    failed, rounds = simulate({"R2"}, backup)
    print(f"{name}: failed {len(failed)}/{len(ALL_NODES)} -> {rounds}")
```

**Output**

```text
Baseline (no backups): failed 6/10 -> [['R2'], ['S1', 'S2'], ['T1', 'T2'], ['OEM']]
Backup at S2 only: failed 3/10 -> [['R2'], ['S1'], ['T1']]
Backup at S1 and S2: failed 1/10 -> [['R2']]
```

**Interpretation**

- In the baseline, a single raw-material failure collapses six of ten nodes, including the OEM, in three rounds.
- A backup at only one of the two affected Tier-2 nodes contains the cascade at Tier-1 because the OEM's exposure to the failed Tier-1 node falls below its tolerance.
- Backups at both Tier-2 nodes confine the failure to the shocked node.
- The result illustrates that *where* redundancy is placed matters as much as how much exists. Backup at the node feeding multiple downstream paths (S2) has more containment value than backup elsewhere.

Extensions worth modeling: gradual (not binary) node failure, time-dependent recovery with per-node $TTR$, inventory depletion over time, correlated multi-node shocks (shared region), and demand-side feedback.

---

### Metrics for Monitoring Resilience

| Metric | Definition | Use |
| --- | --- | --- |
| Mapped-tier coverage | Share of critical spend or parts mapped to sub-tier sites | Visibility health |
| Single-source ratio | Share of critical parts with one qualified source | Concentration risk |
| $N_{eff}$ | $1/HHI$ of source shares per part | True redundancy |
| $TTS$ and $TTR$ distributions | Per-part and per-node estimates | Exposure gap identification |
| Common-cause cluster count | Number of critical alternates sharing a hazard | Independence check |
| Cascade size under stress tests | Failed-node share or lost output under defined shocks | Structural vulnerability |
| Resilience loss $R_L$ | Area under the performance drop curve | Post-event evaluation |
| Supplier financial-distress share | Critical suppliers below a credit-health threshold | Structural collapse early warning |
| Recovery speed | Time from shock to $x\%$ of normal output | Response effectiveness |

---

### Common Pitfalls in Rebuilding

- **Cosmetic redundancy:** adding a second vendor who buys from the same Tier-3 source.
- **Everywhere buffers:** holding stock across all parts rather than at chokepoints, inflating cost without reducing the critical exposure gap.
- **Overcorrection and hoarding:** duplicate orders worsen shortages and later cause cancellations and write-downs.
- **Concentration relocation:** moving everything to a single alternative region trades one correlated risk for another.
- **Ignoring finance:** physical redundancy does not help if the alternate supplier fails financially under stress.
- **Static maps:** supplier networks change; unmaintained maps become false comfort.
- **One-off fixes:** responding to the last crisis while neglecting different trigger classes (cyber, policy, utility failure).
- **Neglecting demand-side dynamics:** failing to plan for rebound after a demand collapse.
- **Underinvesting in testing:** unrehearsed playbooks and untested alternates frequently fail at the moment of need.

---

**Conclusion**

Tier collapse happens when a failure at some node or link outlasts the network's buffers and spreads through dependencies that were often invisible beforehand. Effective management combines four capabilities: seeing the multi-tier structure, quantifying exposure with $TTS$, $TTR$, and cascade models, responding with disciplined triage and allocation, and rebuilding in ways that change topology. That means independent sources, covered chokepoints, financially resilient suppliers, and tested contracts and playbooks. The aim is not to eliminate all risk, which is uneconomical, but to place resilience investments where they most reduce expected loss.

**Related Topics**

- Multi-Tier Supply Chain Mapping and Sub-Tier Visibility
- Network Science Metrics for Supply Chains (Centrality, Percolation, k-core)
- Supply Chain Stress Testing and Digital Twin Simulation
- Dual Sourcing, Qualification, and Supplier Development Programs
- Safety Stock Positioning and Multi-Echelon Inventory Optimization
- Bullwhip Effect and Shortage Gaming
- Supply Chain Finance and Supplier Financial Risk
- Nearshoring, Reshoring, and Regionalization Strategies
- Contract Design for Disruption (Force Majeure, Allocation, Step-in Rights)
- Business Continuity Management and Crisis Governance
- Contingent Business Interruption and Parametric Insurance
- Tier Flattening, Directed Buy, and Vertical Integration Decisions