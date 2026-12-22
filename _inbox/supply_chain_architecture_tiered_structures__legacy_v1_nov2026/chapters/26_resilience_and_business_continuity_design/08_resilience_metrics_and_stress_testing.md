## Resilience Metrics and Stress Testing


### Introduction and Scope

**Resilience metrics** quantify how well a supply network can absorb, adapt to, and recover from disruption. **Stress testing** is the deliberate application of severe but plausible disruption scenarios to a model or to real operations, to find out whether the network stays within acceptable limits and where it breaks first.

The two disciplines are complementary:

- **Metrics** define what "good" looks like and give a common language for comparing suppliers, products, regions, and design options.
- **Stress tests** generate the evidence behind those metrics, because most resilience metrics describe behavior under stress and can only be estimated by simulating or exercising stress.

Resilience is hard to measure because the events that matter are rare. Normal-state indicators such as cost, on-time delivery, and quality say little about stressed-state behavior. A network can look excellent on an operating scorecard and still fail within days of losing a single sub-tier site.

A **tiered supply structure** organizes suppliers by contractual distance from the focal firm (the OEM or brand owner). Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1, and so on down to raw materials. Metrics and stress tests have to cover deeper tiers, because the binding bottleneck is often a sole-source Tier-2 or Tier-3 node the focal firm cannot see directly. Evidence for those tiers usually comes from Tier-1 attestations, bill-of-materials tracing, trade data, and directed-buy relationships.

### Foundational Concepts

#### The Performance Curve View of Resilience

A disruption can be described by a normalized performance function $P(t) \in [0,1]$, such as service level, fill rate, or output relative to plan. Before the event $P = 1$. The event causes a drop, and recovery follows some trajectory.

(svg_diagram) Illustration of the performance curve:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 350" width="720" height="350" role="img" font-family="sans-serif" font-size="12">
<title>Performance Curve Under Disruption (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Performance Curve Under Disruption (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="290" x2="690" y2="290" stroke="currentColor" stroke-width="1.5" />
<text x="14" y="170" transform="rotate(-90 14 170)" text-anchor="middle" fill="currentColor">Performance P(t)</text>
<text x="55" y="94" text-anchor="end" fill="currentColor">100%</text>
<text x="55" y="174" text-anchor="end" fill="currentColor">60%</text>
<text x="55" y="214" text-anchor="end" fill="currentColor">40%</text>
<text x="55" y="294" text-anchor="end" fill="currentColor">0%</text>
<text x="700" y="294" text-anchor="end" fill="currentColor">Time</text>
<polygon points="200,90 200,210 440,90" fill="#d9534f" fill-opacity="0.3" />
<line x1="60" y1="170" x2="680" y2="170" stroke="currentColor" stroke-width="1.2" stroke-dasharray="6 4" />
<text x="680" y="164" text-anchor="end" fill="currentColor">Impact tolerance (60%)</text>
<polyline points="60,90 200,90 200,210 440,90 680,90" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="200" y1="90" x2="200" y2="312" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<line x1="280" y1="170" x2="280" y2="312" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<line x1="440" y1="90" x2="440" y2="312" stroke="currentColor" stroke-width="1" stroke-dasharray="2 3" />
<text x="130" y="80" text-anchor="middle" fill="currentColor">Baseline</text>
<text x="215" y="115" fill="currentColor">Resilience loss</text>
<text x="215" y="131" fill="currentColor">(area above curve)</text>
<text x="192" y="232" text-anchor="end" fill="currentColor">Minimum performance 40%</text>
<text x="420" y="222" text-anchor="middle" fill="currentColor">Recovery trajectory</text>
<text x="200" y="328" text-anchor="middle" fill="currentColor">t0</text>
<text x="280" y="328" text-anchor="middle" fill="currentColor">tolerance restored</text>
<text x="440" y="328" text-anchor="middle" fill="currentColor">full recovery</text>
<line x1="200" y1="340" x2="280" y2="340" stroke="currentColor" stroke-width="1.5" />
<text x="240" y="337" text-anchor="middle" fill="currentColor" font-size="11">below tolerance</text>
</svg>

Three features of the curve generate most resilience metrics: the **depth** of the drop, the **duration** of the shortfall, and the **area** between the curve and the baseline.

#### Resilience Phases

| Phase | Question | Typical metric family |
| --- | --- | --- |
| Anticipate | How well do we see risk coming? | Visibility, early-warning coverage, time-to-detect |
| Absorb | How much impact is limited immediately? | Time-to-survive, minimum performance, buffer cover |
| Adapt | How quickly can flows be redirected? | Switching time, reconfiguration coverage |
| Recover | How fast does performance return? | Time-to-recover, resilience loss |
| Learn | What changes afterward? | Closure rate of findings, back-test accuracy |

#### Time-to-Survive and Time-to-Recover

Two time quantities anchor the field:

- **Time-to-Recover (TTR):** the time a node (supplier site, lane, or facility) takes to return to full function after a disruption.
- **Time-to-Survive (TTS):** the time the focal firm can keep meeting demand after a node fails, given buffers and alternates.

Exposure exists when $TTR > TTS$. The **resilience gap** is:

$$G = \max(0,\; TTR - TTS)$$

Because TTR is uncertain and right-skewed, it is better modeled as a distribution than as a single number.

**Example: Effective Time-to-Survive with an Alternate Source**

Let inventory cover be $C = I/\bar d$ days, and let an alternate source supply a share $r$ of demand after a ramp time $\tau$. Before the ramp, inventory is drawn at the full demand rate. After the ramp, it is drawn at $(1-r)$ of demand. The effective survival time is:

$$TTS_{eff} = \begin{cases} C & C \le \tau \\ \tau + \dfrac{C - \tau}{1 - r} & C > \tau,\; r < 1 \end{cases}$$

With 1,500 units on hand, demand of 100 units/day ($C = 15$ days), an alternate supplying 50% of demand ($r = 0.5$) after $\tau = 10$ days:

$$TTS_{eff} = 10 + \frac{15 - 10}{1 - 0.5} = 20 \text{ days}$$

The alternate extends survival from 15 to 20 days. If the primary node's TTR is 30 days, a 10-day gap remains.

### Metric Taxonomy

#### Metric Families

| Family | What it measures | Typical examples | Nature |
| --- | --- | --- | --- |
| Time-based | Speed of survival, response, recovery | TTS, TTR, time-to-detect, switching time | Scenario-based; best as distributions |
| Performance-based | Service and output during disruption | Minimum fill rate, resilience loss, time below tolerance | Simulated or observed |
| Structural | Network topology and concentration | HHI, node-disjoint paths, flow retention, single points of failure | Computed from the network graph |
| Financial | Monetary exposure and value of mitigation | Revenue at risk, expected loss, VaR, CVaR, resilience ROI | Probabilistic |
| Capability and readiness | Whether stated protections work | Demonstrated vs stated recovery, drill pass rate, qualification currency | Evidence-based |
| Visibility and data | Quality of the information base | Mapping depth, mapping coverage, evidence grade mix | Process-based |
| Early-warning (KRIs) | Signals that exposure is changing | Lead-time creep, payment delays, alert-to-action time | Leading indicators |

#### Properties of a Good Resilience Metric

1. **Decision-relevant.** It changes what someone would do, such as buying a buffer, qualifying an alternate, or renegotiating a contract.
2. **Stress-conditioned.** It describes behavior under defined disruption, not just average operations.
3. **Tier-aware.** It can be computed or at least bounded for sub-tier nodes.
4. **Comparable.** Normalization, such as a 0–1 scale or days of demand, allows comparison across products and regions.
5. **Distributional.** It reports percentiles or tail measures, not just means, because averages hide rare, large losses.
6. **Verifiable.** It can be checked through audits, drills, or back-testing against real events.
7. **Hard to game.** It resists manipulation. Measures based on self-reported figures alone invite optimism bias.

#### Leading vs. Lagging

| Type | Examples | Use |
| --- | --- | --- |
| Leading | Lead-time creep, rising defect rates, deteriorating supplier payment behavior, falling spare capacity | Early action while options are cheap |
| Lagging | Missed shipments, force majeure declarations, insolvency filings | Confirmation and post-event learning |

### Time-Based Metrics

#### Core Time Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Time-to-Survive (TTS) | Days of demand coverable after a node fails | Depends on buffers, alternates, and ramp time |
| Time-to-Recover (TTR) | Days until the failed node returns to full output | Includes re-sourcing and requalification; model as a distribution |
| Time-to-Detect (TTD) | Days from event occurrence to internal awareness | Strongly affected by sub-tier visibility |
| Time-to-Decide | Days from awareness to authorized response | Reflects decision rights and playbooks |
| Switching time ($\tau$) | Days from decision to first shipment from an alternate | Best measured through drills |
| Time-to-Performance-Recovery | Days from onset until $P(t)$ stays above a recovery threshold | Often differs from TTR because buffers and alternates mask outages |
| Time below tolerance | Days with $P(t)$ below the impact tolerance | Directly tied to stakeholder harm |

#### Probability That Recovery Exceeds Survival

If TTR is lognormal with median $m$ and shape parameter $\sigma$, then:

$$P(TTR > TTS) = 1 - \Phi\!\left(\frac{\ln(TTS) - \ln(m)}{\sigma}\right)$$

where $\Phi$ is the standard normal cumulative distribution function.

**Example: Exposure Probability**

A supplier-site has median TTR of 45 days and $\sigma = 0.7$. The buyer's TTS is 30 days.

$$z = \frac{\ln 30 - \ln 45}{0.7} = -0.579, \qquad P(TTR > 30) = 1 - \Phi(-0.579) \approx 0.72$$

If a disruption occurs, there is roughly a 72% chance that recovery outlasts survival. With TTS raised to 60 days, $z = (\ln 60 - \ln 45)/0.7 = 0.411$ and $P \approx 0.34$. The distribution parameters are illustrative assumptions [Inference].

### Performance-Based Metrics

#### Resilience Loss and Resilience Index

For a disruption beginning at $t_0$ and an evaluation horizon $T_h$, define the **resilience loss** as the area between baseline and the performance curve:

$$L = \int_{t_0}^{t_0 + T_h} \big(1 - P(t)\big)\,dt$$

and the normalized **resilience index**:

$$R = 1 - \frac{L}{T_h}$$

$R = 1$ means no performance loss over the horizon, and $R = 0$ means total loss. In discrete daily data, $L = \sum_t (1 - P_t)$ in "performance-days".

**Example: Comparing Two Designs**

Horizon $T_h = 90$ days.

- **Design A:** performance drops immediately to 0.4 and recovers linearly to 1.0 over 30 days. The area is a triangle: $L_A = 0.5 \times 30 \times 0.6 = 9$ performance-days, so $R_A = 1 - 9/90 = 0.90$.
- **Design B:** performance drops to 0.7 and recovers linearly over 20 days: $L_B = 0.5 \times 20 \times 0.3 = 3$ performance-days, so $R_B = 1 - 3/90 \approx 0.967$.

Design B is more resilient by this metric, with a shallower drop and a faster recovery. Resilience loss is a single number that combines depth and duration, so it should be reported alongside minimum performance and time below tolerance, which show how the loss was distributed.

#### Supporting Performance Measures

| Metric | Definition |
| --- | --- |
| Minimum performance | $\min_t P(t)$ during the event |
| Time below tolerance | Count of periods with $P(t) < P_{tol}$ |
| Peak backlog | Maximum unfilled demand queue (where backorders are allowed) |
| Lost-sales volume | $\sum_t d_t\,(1 - P_t)$ |
| Recovery rate | Slope of $P(t)$ during recovery (performance points per day) |
| Overshoot or rebound | Post-recovery surge, for example while rebuilding inventory |

#### Portfolio Aggregation

For a set of items or products $i$ with revenue weights $w_i$ ($\sum w_i = 1$), a portfolio index is $R_{port} = \sum_i w_i R_i$. A weighted average can hide a failing high-value item, so report the minimum ($\min_i R_i$) and the count of items below tolerance next to it.

### Structural Metrics

#### Network Representation

A supply network can be modeled as a directed graph $G=(V,E)$ with nodes (supplier sites, plants, ports, warehouses) and edges (material flows) carrying capacities and lead times. A multi-layer view overlays product structure (the bill of materials) on the physical site-and-lane network.

#### Concentration

The **Herfindahl-Hirschman Index (HHI)** of supplier or regional shares $s_i$ is:

$$HHI = \sum_{i=1}^{n} s_i^2$$

and the **effective number of sources** is $N_{eff} = 1/HHI$. A component sourced 70%, 20%, and 10% from three sites has $HHI = 0.54$ and $N_{eff} \approx 1.85$, so it behaves like fewer than two independent sources. Compute HHI at every tier, because a balanced Tier-1 base can sit on top of a concentrated Tier-3 input.

#### Connectivity and Flow Retention

By **Menger's theorem**, the maximum number of node-disjoint paths between sources and the focal firm equals the minimum number of nodes whose removal disconnects them. Connectivity alone ignores capacity. The **max-flow min-cut** result says the maximum deliverable flow equals the capacity of the minimum cut. For a failure scenario $s$ with residual max-flow $\Phi_s$ and undisrupted max-flow $\Phi_0$, define **flow retention**:

$$R_s = \frac{\Phi_s}{\Phi_0}, \qquad \bar{R} = \sum_s \pi_s R_s, \qquad R_{min} = \min_s R_s$$

where $\pi_s$ is the scenario probability.

#### Structural Metric Table

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Single points of failure | Nodes whose loss drops flow retention below a threshold | Direct remediation list |
| Node-disjoint path count | Independent supply paths per critical item | Redundancy depth |
| Betweenness centrality | Share of shortest paths passing through a node | Flow chokepoints |
| Common-cause exposure | Share of redundant pairs sharing hazard, grid, or sub-tier source | False-redundancy detector |
| Shared-source overlap | Share of Tier-1 suppliers drawing on the same sub-tier site | Hidden coupling |
| Cascade size | Nodes failing after an initial shock under a threshold propagation rule | Systemic nodes |

### Financial Metrics

#### Expected Loss, VaR, and CVaR

Resilience investments are justified by avoided loss, and loss distributions are heavy-tailed. Three measures are standard:

- **Expected loss** $E[L]$: the probability-weighted average loss.
- **Value at Risk** $VaR_\alpha$: the loss threshold exceeded with probability $1-\alpha$, for example the 95th percentile.
- **Conditional Value at Risk** $CVaR_\alpha$: the average loss in the worst $(1-\alpha)$ tail, written for continuous distributions as $E[L \mid L \ge VaR_\alpha]$.

**Example: Tail Measures from a Discrete Loss Distribution**

| Annual loss | Probability |
| --- | --- |
| $0 | 0.90 |
| $2M | 0.06 |
| $5M | 0.03 |
| $20M | 0.01 |

- Expected loss: $0.06 \times 2 + 0.03 \times 5 + 0.01 \times 20 = \$0.47\text{M}$
- $VaR_{95}$: cumulative probability reaches 0.96 at $2M, so the 95th percentile is $2M.
- $CVaR_{95}$: the worst 5% of probability mass contains 1% at $20M, 3\% at $5M, and 1% of the $2M outcome. The average is $(0.01 \times 20 + 0.03 \times 5 + 0.01 \times 2)/0.05 = \$7.4\text{M}$.

The expected loss of $0.47M looks modest, while the tail average is nearly sixteen times larger. This is why tail measures belong in resilience reporting.

#### Resilience Return

Define the net benefit of a resilience program with annual cost $K$, expected loss before $E[L_0]$, and expected loss after $E[L_1]$:

$$ROI = \frac{(E[L_0] - E[L_1]) - K}{K}$$

**Example: Program Return**

A program of buffers and capacity reservations costs $600,000 per year. It reduces expected annual loss from $1.5M to $0.8M and reduces $CVaR_{95}$ from $12M to $7M.

$$ROI = \frac{(1.5 - 0.8) - 0.6}{0.6} \approx 16.7\%$$

On expected value alone the return is modest. On a tail basis the program avoids $5M of $CVaR_{95}$ loss. Which lens governs is a risk-appetite decision. The figures are illustrative assumptions [Inference].

#### Other Financial Measures

| Metric | Definition |
| --- | --- |
| Revenue at risk (RaR) | Revenue dependent on a node, lane, or region |
| Cost of resilience | (Carrying cost + reservation fees + standing redundancy cost) ÷ cost of goods sold |
| Penalty exposure | Contractual damages triggered per day of shortfall |
| Insurance recovery ratio | Expected insured recovery ÷ expected loss (accounting for waiting periods and limits) |

### Capability and Readiness Metrics

Stated protections matter only if they work when needed. Readiness metrics test the claim.

| Metric | Definition |
| --- | --- |
| Demonstrated vs stated recovery | Ratio of drill-measured recovery time to the figure self-reported by the supplier |
| Drill pass rate | Share of exercises meeting target switching time and quality |
| Qualification currency | Share of alternates whose qualification is current (recent production run, valid certification) |
| Playbook currency | Share of playbooks reviewed and exercised within the review period |
| Capacity verification currency | Share of reserved capacity verified by audit or exercise within the period |
| Buffer integrity | Share of strategic stock passing condition and expiry audits |

### Visibility and Early-Warning Metrics

#### Visibility Metrics

| Metric | Definition |
| --- | --- |
| Mapping depth | Number of tiers mapped for critical items |
| Mapping coverage | Share of critical spend with sites mapped to facility level |
| Evidence grade mix | Share of critical-supplier assessments backed by direct observation or verified documents rather than self-report |
| Data freshness | Median age of master data on critical nodes |

#### Key Risk Indicators (KRIs)

| KRI | Signal | Typical trigger |
| --- | --- | --- |
| Lead-time creep | Rising quoted or actual lead times | Defined multiple of baseline |
| Order-acknowledgment delays | Slower supplier confirmations | Threshold breach over several periods |
| Quality escape rate | Rising defects | Control-limit breach |
| Supplier payment stress | Delayed payments to sub-tier suppliers, covenant news | Credit or payment-term deterioration |
| Capacity utilization | Supplier running near full load | Sustained utilization above a high threshold |
| Time-to-detect | Event-to-awareness lag | Above target for critical sites |
| Alert-to-action time | Days from alert to documented response | Above target |

Utilization deserves special attention. Waiting time rises nonlinearly as utilization approaches 100%. In a single-station queue approximation (Kingman), $E[W_q] \approx \frac{\rho}{1-\rho}\cdot\frac{c_a^2 + c_s^2}{2}\,\tau$, where $\rho$ is utilization, $c_a$ and $c_s$ are the coefficients of variation of arrivals and service, and $\tau$ is mean service time. A supplier at 95% utilization has little capacity to absorb a surge or a recovery backlog. Real multi-station factories deviate from this approximation.

### Impact Tolerance and Thresholds

Metrics become decision tools when they are tied to thresholds. A **tolerance statement** defines, for each critical product or service, the maximum disruption the organization is willing to accept.

| Concept | Meaning |
| --- | --- |
| Impact tolerance | Maximum acceptable harm, expressed as minimum service level and maximum duration |
| Recovery time objective (RTO) | Target time to restore a function to an agreed level |
| Maximum tolerable period of disruption | Duration beyond which harm is unacceptable |
| Minimum business continuity objective | Lowest acceptable output level during disruption |
| Risk appetite | Aggregate loss the organization will accept, often stated on expected and tail bases |

Business continuity standards such as ISO 22301 and risk-management standards such as ISO 31000 use related concepts. Exact terminology varies by edition and organization.

**Example: Tolerance Statement**

"For Product Family X, service level shall not fall below 90% of demand for more than 7 consecutive days, and shall return to at least 95% within 30 days, under a scenario of total loss of any single Tier-1 or Tier-2 site."

This statement is testable. A stress test either meets it or fails it, and a failure identifies the gap to close.

### Stress Testing

#### Purpose and Distinctions

| Technique | Question answered | Direction |
| --- | --- | --- |
| Sensitivity analysis | How much does an outcome change when one input changes? | Vary one parameter at a time |
| Scenario analysis | What happens under a specific, narrated event? | Forward from event to impact |
| Stress test | Does the network stay within tolerance under severe but plausible scenarios? | Forward, with pass/fail against tolerance |
| Reverse stress test | What is the smallest or most plausible disruption that breaks tolerance? | Backward from failure to cause |
| Monte Carlo simulation | What is the distribution of outcomes under uncertainty? | Probabilistic forward |
| Interdiction (worst-case) analysis | Which $q$ nodes would hurt most if lost? | Adversarial optimization |
| Tabletop exercise | Do people and playbooks work? | Discussion-based |
| Live drill | Can the network actually switch, ramp, and ship? | Operational test |

#### Scenario Design

A stress scenario specifies:

1. **Trigger and scope:** which nodes, lanes, regions, or tiers are affected.
2. **Severity:** capacity loss fraction, such as full or partial.
3. **Duration:** a point value for deterministic tests or a distribution for probabilistic ones.
4. **Onset:** sudden or progressive.
5. **Correlation:** whether several nodes fail together, such as a shared hazard, grid, or sub-tier source.
6. **Concurrent shocks:** demand surges, logistics delays, and cyber events that coincide with the supply shock.
7. **Response assumptions:** which mitigations are assumed to work, with what delay.

#### Scenario Library

| Scenario class | Example | Tier focus |
| --- | --- | --- |
| Single-node loss | Fire at a sole-source component plant | Tier-1 to Tier-3 |
| Regional loss | Earthquake or flood affecting all sites in one region | All tiers |
| Sub-tier chokepoint | Loss of a shared Tier-2 or Tier-3 processing site | Tier-2 and below |
| Logistics disruption | Port closure, strait or canal blockage, carrier failure | Cross-tier |
| Policy shock | Export controls, tariffs, sanctions | Country-level |
| Supplier insolvency | Financial failure of a critical supplier | Tier-1, Tier-2 |
| Cyber event | Ransomware halting a supplier's production or data systems | Any tier |
| Demand shock | Sudden surge or collapse in demand | Focal firm |
| Compound | Supply loss coincident with demand surge or transport delay | Multi-tier |
| Prolonged or slow-burn | Multi-month capacity constraint or input scarcity | Raw materials |

#### Calibrating Severity

Severity should be "severe but plausible", and it can be calibrated from several sources:

- **Hazard return periods.** An event with return period $T_r$ years has annual exceedance probability $p = 1/T_r$. Over $n$ years the chance of at least one occurrence is $1 - (1-p)^n$. A "100-year" event has $p = 0.01$ per year. Over 30 years, $1 - 0.99^{30} \approx 26\%$, which is not remote on the time horizon of a long-lived facility or contract.
- **Historical analogues** from the firm and from its industry.
- **Expert elicitation** with documented ranges.
- **Supplier self-reported recovery data**, adjusted for demonstrated-versus-stated ratios from drills.

Return periods from hazard models are estimates, and climate trends can shift them, so the probabilities used in scenario weighting are uncertain [Inference].

#### Reverse Stress Testing

A reverse stress test searches for the weakest point instead of testing a chosen scenario. Given a tolerance threshold $\tau$ on a resilience measure, find the cheapest or most plausible disruption that violates it:

$$\min_{\delta}\ \text{Plausibility cost}(\delta) \quad \text{subject to} \quad R(\delta) \le \tau$$

In simple cases the search is a sweep over one parameter, such as outage duration, to find the **breaking point**. In network settings it is an interdiction problem.

**Interdiction.** An attacker-defender model finds the $q$ nodes whose removal most reduces deliverable flow:

$$\max_{\delta \in \{0,1\}^{|V|},\ \sum_v \delta_v \le q}\ \left[\Phi_0 - \Phi(\delta)\right]$$

where $\delta_v = 1$ means node $v$ is removed and $\Phi(\delta)$ is the max-flow afterward. Plotting the loss against $q$ shows how many simultaneous failures the network can absorb before performance collapses.

#### Cascade Stress Tests

A **threshold cascade model** treats a node as failing when the fraction of its input flow lost exceeds a tolerance $\theta_v$:

$$\text{fail}(v) \iff \frac{\sum_{u \in \text{In}(v)\,\cap\,\text{Failed}} w_{uv}}{\sum_{u \in \text{In}(v)} w_{uv}} > \theta_v$$

where $w_{uv}$ is the flow weight from supplier $u$ to node $v$. Iterating the rule from an initial failure set identifies **systemic nodes**. The model is a stylized upper-bound indicator because real nodes respond with inventory, substitution, and rationing.

#### Stress Test Lifecycle

```mermaid
flowchart TD
    A["Define critical products and impact tolerances"] --> B["Map multi-tier network and baseline metrics"]
    B --> C["Design scenario set: single, regional, compound, reverse"]
    C --> D["Choose method: simulation, graph analysis, tabletop, live drill"]
    D --> E["Execute test and record performance curves"]
    E --> F["Compute metrics: TTS, resilience loss, flow retention, CVaR"]
    F --> G{"Within impact tolerance?"}
    G -- "Yes" --> H["Document pass; schedule retest and monitor KRIs"]
    G -- "No" --> I["Root-cause analysis of failing nodes and assumptions"]
    I --> J["Select mitigations: buffers, alternates, contracts, redesign"]
    J --> K["Assign owners, dates, verification evidence"]
    K --> L["Retest to confirm closure"]
    L --> G
    H --> M["Review scenarios and metrics after real events"]
    M --> C
```

#### From Metrics to Decisions

```mermaid
flowchart LR
    A["Time-based metrics"] --> D["Buffer and reservation sizing"]
    B["Structural metrics"] --> E["Topology change, dual sourcing, sub-tier flow-down"]
    C["Financial metrics"] --> F["Investment case and risk acceptance"]
    G["Readiness metrics"] --> H["Drill program and supplier development"]
    I["Early-warning KRIs"] --> J["Triggered playbooks and reassessment"]
    D --> K["Governance review"]
    E --> K
    F --> K
    H --> K
    J --> K
```

### Worked Example: Network Stress Test and Reverse Stress Test

The script below simulates a focal firm with one primary source, one alternate source that activates after a ramp delay, and a finite inventory buffer. It runs a suite of stress scenarios, computes resilience metrics, performs a reverse stress test to find the breaking-point outage duration, and estimates tail risk by Monte Carlo sampling of outage durations. All parameters are illustrative.

**Example**

```python
import numpy as np

# ---- Illustrative parameters; replace with real data ----
HORIZON = 120        # simulated days
DEMAND = 100.0       # units/day
INV0 = 1500.0        # target and starting inventory (15 days of cover)
PRIMARY_CAP = 110.0  # primary supply capacity (10% headroom allows rebuild)
ALT_CAP = 50.0       # alternate source capacity when active
ALT_RAMP = 10        # days from first impairment until alternate ships
TOL = 0.90           # impact tolerance: minimum acceptable service level
ONSET = 10           # day on which scenarios begin
MARGIN = 40.0        # lost margin per unit short (USD)


def simulate(events):
    """events: list of (kind, start_day, duration_days, value).
    kind in {"primary", "alt", "demand"}: value is a capacity factor
    for supply sources or a demand multiplier."""
    p = np.ones(HORIZON)   # primary capacity factor by day
    a = np.ones(HORIZON)   # alternate capacity factor by day
    m = np.ones(HORIZON)   # demand multiplier by day
    for kind, start, dur, val in events:
        sl = slice(start, start + dur)
        if kind == "primary":
            p[sl] = val
        elif kind == "alt":
            a[sl] = val
        elif kind == "demand":
            m[sl] = val

    impaired = np.where(p < 1.0)[0]
    first = int(impaired[0]) if impaired.size else None

    inv = INV0
    perf = np.ones(HORIZON)
    for t in range(HORIZON):
        d = DEMAND * m[t]
        supply = PRIMARY_CAP * p[t]
        # Alternate ships only while the primary is impaired and after ramp
        if first is not None and p[t] < 1.0 and t >= first + ALT_RAMP:
            supply += ALT_CAP * a[t]
        avail = inv + supply
        sold = min(d, avail)
        perf[t] = sold / d                 # service level P(t)
        inv = min(INV0, avail - sold)      # rebuild inventory up to target
    return perf


def metrics(perf, onset=ONSET):
    loss = float((1.0 - perf).sum())                 # performance-days
    below = int((perf < TOL).sum())
    bad = np.where(perf < 0.95)[0]
    ttr = int(bad[-1] - onset + 1) if bad.size else 0
    return {"loss_pd": loss, "R": 1.0 - loss / HORIZON,
            "min_perf": float(perf.min()), "days_below_tol": below,
            "ttr_days": ttr}


SCENARIOS = {
    "S1 primary out 30d":        [("primary", ONSET, 30, 0.0)],
    "S2 primary out 60d":        [("primary", ONSET, 60, 0.0)],
    "S3 regional (both) 45d":    [("primary", ONSET, 45, 0.0), ("alt", ONSET, 45, 0.0)],
    "S4 demand surge x1.3 20d":  [("demand", ONSET, 20, 1.3)],
    "S5 outage 30d + demand x1.2": [("primary", ONSET, 30, 0.0), ("demand", ONSET, 30, 1.2)],
    "S6 primary at 40% for 45d": [("primary", ONSET, 45, 0.4)],
}


def reverse_stress(max_days=90):
    """Smallest total-outage duration at which service drops below tolerance."""
    for dur in range(1, max_days + 1):
        perf = simulate([("primary", ONSET, dur, 0.0)])
        if perf.min() < TOL:
            return dur
    return None


def tail_risk(n=2000, median=30.0, sigma=0.8, seed=42):
    """Loss distribution CONDITIONAL on a primary outage occurring."""
    rng = np.random.default_rng(seed)
    durs = np.clip(np.rint(rng.lognormal(np.log(median), sigma, n)).astype(int), 1, 100)
    losses = np.empty(n)
    for i, dur in enumerate(durs):
        perf = simulate([("primary", ONSET, int(dur), 0.0)])
        losses[i] = float(((1.0 - perf) * DEMAND).sum()) * MARGIN
    var95 = float(np.quantile(losses, 0.95))
    cvar95 = float(losses[losses >= var95].mean())
    return float(losses.mean()), var95, cvar95


if __name__ == "__main__":
    print(f"{'scenario':<30}{'R':>7}{'minP':>7}{'daysBelow':>11}{'TTR':>6}{'verdict':>9}")
    for name, ev in SCENARIOS.items():
        mt = metrics(simulate(ev))
        verdict = "PASS" if mt["min_perf"] >= TOL else "FAIL"
        print(f"{name:<30}{mt['R']:>7.3f}{mt['min_perf']:>7.2f}"
              f"{mt['days_below_tol']:>11d}{mt['ttr_days']:>6d}{verdict:>9}")

    bp = reverse_stress()
    print(f"\nReverse stress: smallest total outage breaching tolerance = {bp} days")

    print("\nStress surface: resilience index R by outage depth and duration")
    durations = (15, 30, 45, 60)
    print(f"{'capacity loss':<15}" + "".join(f"{d:>8}d" for d in durations))
    for depth in (0.25, 0.50, 0.75, 1.00):
        row = []
        for dur in durations:
            perf = simulate([("primary", ONSET, dur, 1.0 - depth)])
            row.append(metrics(perf)["R"])
        print(f"{depth:<15.2f}" + "".join(f"{r:>9.3f}" for r in row))

    mean_l, var95, cvar95 = tail_risk()
    print(f"\nConditional loss given an outage (USD): mean={mean_l:,.0f}  "
          f"VaR95={var95:,.0f}  CVaR95={cvar95:,.0f}")
```

**Output**

The script prints four blocks.

1. A scenario table with the resilience index $R$, minimum service level, days below tolerance, time to recover, and a PASS or FAIL verdict against the 90% tolerance.
2. The reverse-stress breaking point.
3. A stress surface of $R$ by outage depth and duration.
4. Conditional mean, $VaR_{95}$, and $CVaR_{95}$ of loss given an outage.

With these illustrative parameters, the results can be checked by hand:

- **S1 (30-day primary outage):** inventory covers the first 10 days at full draw, the alternate then halves the draw rate, and inventory runs out after 20 days of outage. Service sits at 50% for the last 10 days. That gives 5 performance-days of loss, $R = 1 - 5/120 \approx 0.958$, minimum service 0.50, 10 days below tolerance, and a 30-day time to recover. The effective time-to-survive of 20 days matches the formula in the foundational section.
- **S2 (60-day outage):** 20 performance-days of loss, so $R \approx 0.833$, with 40 days below tolerance.
- **S3 (both sources out for 45 days):** the alternate provides no help, inventory lasts 15 days, and service is zero for 30 days. That gives $R = 0.75$.
- **S4 (demand surge) and S6 (partial capacity loss at 40%):** buffers and the activated alternate absorb the shock, so both pass with no service loss. This shows that depth of impairment matters nonlinearly.
- **S5 (compound outage and demand surge):** the loss is substantially larger than S1, because the surge drains inventory faster before the alternate ramps up.
- **Reverse stress:** the first breach occurs at a 21-day total outage, one day beyond the 20-day effective survival time.

The Monte Carlo block shows a conditional $CVaR_{95}$ well above the mean. Its exact values depend on the random seed and distribution assumptions. The model uses deterministic daily dynamics, instant replenishment once supply is available, no lead times, a single alternate, and lost sales rather than backorders, so real behavior will vary. Annual risk requires multiplying by event frequency and combining multiple event types.

### Reporting and Interpretation

#### Dashboard Design

An effective resilience dashboard layers information:

| Layer | Content | Audience |
| --- | --- | --- |
| Executive | Number of critical products breaching tolerance, portfolio resilience index, tail-loss trend | Leadership |
| Risk and planning | Scenario results by product family, breaking points, ranked single points of failure | Supply chain and risk managers |
| Operational | KRIs, alert status, drill outcomes, playbook currency | Procurement, logistics, plant teams |
| Assurance | Evidence grades, back-test accuracy, model change log | Audit and governance |

#### Status Bands

A common approach maps metrics to red, amber, and green bands tied to tolerance:

| Band | Meaning | Typical response |
| --- | --- | --- |
| Green | Within tolerance with margin | Maintain; scheduled retest |
| Amber | Within tolerance but thin margin, or evidence is weak | Gap-closure plan; additional evidence |
| Red | Breaches tolerance under a severe-but-plausible scenario | Mitigation program with executive visibility |

Thresholds and margins are organization-specific and should be calibrated against actual disruption experience where available.

#### Reading Results Responsibly

- Report **ranges and distributions**, not only point estimates.
- Distinguish **scenarios that fail** from **scenarios that were not tested**.
- Show the assumptions that drive the outcome, such as alternate ramp time, buffer integrity, and sub-tier availability.
- Separate **structural failures** (no alternate exists) from **readiness failures** (an alternate exists but was never exercised).
- Treat a pass as conditional on model assumptions, not as a guarantee.

### Validation and Model Risk

Stress-test models are themselves a source of risk because they simplify reality, and their results can create false confidence.

| Validation activity | Purpose |
| --- | --- |
| Back-testing | Compare model-predicted impact and recovery with real disruptions |
| Drill comparison | Compare simulated switching and ramp times with measured drill results |
| Sensitivity analysis | Identify which assumptions most affect conclusions |
| Independent review | Have a team other than the model builders challenge scenarios and assumptions |
| Assumption register | Document every key assumption with owner, source, and review date |
| Change control | Version scenarios, parameters, and code, and record rationale for changes |

#### Common Biases and Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Scenario anchoring on the last event | Tests replay recent disruptions and miss novel ones | Maintain a library that includes unseen scenario types and run reverse stress tests |
| Optimistic supplier data | Self-reported recovery times are too short | Calibrate with demonstrated-versus-stated ratios and audit sampling |
| Single-event thinking | Tests ignore compound and cascading events | Include concurrent shocks and correlated failures |
| Tier-1 only scope | Sub-tier chokepoints stay invisible | Extend tests to mapped Tier-2 and Tier-3 nodes |
| Static model, dynamic network | Network changes while the model does not | Refresh master data; retest after material changes |
| Goodhart effects | Teams optimize the metric rather than resilience | Use multiple metrics and independent verification |
| Averaging away severity | Portfolio averages hide failing critical items | Report minimum and count of breaches |
| Precision illusion | Numerical output suggests accuracy the inputs cannot support | Show ranges; label uncertain inputs |

### Governance and Cadence

#### Testing Cadence

| Activity | Typical frequency |
| --- | --- |
| Full scenario suite on critical product families | Annually, or after a material network change |
| Targeted stress tests on newly identified chokepoints | On discovery, then periodically |
| Tabletop exercises with key suppliers and internal teams | At least annually for critical suppliers |
| Live drills (alternate activation, reserved capacity exercise) | Periodic, scoped to limit operational disruption |
| KRI monitoring | Continuous, with scheduled review |
| Post-event review and metric recalibration | After every real disruption |

These are common practices rather than universal requirements, and cadence should reflect criticality and rate of network change.

#### Roles

- **Executive sponsor:** owns risk appetite and tolerance statements.
- **Resilience or risk function:** designs scenarios, maintains models, and reports metrics.
- **Procurement and supply planning:** supply the data and own supplier-side remediation.
- **Finance:** validates loss estimates and resilience investment cases.
- **Internal audit or independent reviewer:** challenges models and assumptions.
- **Suppliers:** participate in assessments, tabletop exercises, and drills under agreed terms.

Information shared for joint stress testing may be commercially sensitive. Confidentiality terms and, where competitors are involved, competition-law review are advisable.

#### Metric Maturity

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Metrics are reactive and event-driven; no tolerance statements |
| 2. Defined | Core metrics (TTS, TTR, HHI) calculated for critical items; basic scenarios |
| 3. Integrated | Tier-2 mapping; scenario suite; tolerance statements; KRIs linked to playbooks |
| 4. Quantified | Probabilistic simulation with tail measures; drills calibrate models; metrics feed investment decisions |
| 5. Adaptive | Continuous monitoring and digital-twin stress testing; automated scenario refresh; back-tested accuracy tracked |

### Failure Modes of Metrics Programs

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Metric overload | Too many indicators; no clear decision link | Limit to a tiered core set; map each metric to a decision |
| No tolerance defined | Results cannot be judged pass or fail | Establish tolerance statements before testing |
| Stale scenarios | Library not refreshed after network or threat changes | Scheduled review; event-triggered updates |
| Untested assumptions | Alternate ramp times and buffer availability assumed | Drills and verification |
| Action gap | Findings recorded but not remediated | Named owners, due dates, escalation, retest |
| Siloed ownership | Risk, procurement, and planning use different data | Shared master data and common definitions |
| Over-reliance on simulation | Model results treated as fact | Pair with drills and back-testing |
| Excessive supplier burden | Repeated, overlapping requests | Proportionality; reuse evidence; shared-benefit programs |

### Implementation Roadmap

1. **Set tolerances.** Agree impact tolerances and risk appetite for critical products, including expected-loss and tail-loss limits.
2. **Establish the baseline.** Map critical products to at least Tier-2 and compute HHI, flow retention, TTS, and TTR distributions.
3. **Define the metric set.** Choose a core set across time, performance, structural, financial, readiness, and early-warning families, with precise definitions and owners.
4. **Build the scenario library.** Include single-node, regional, sub-tier, logistics, policy, cyber, demand, and compound scenarios, with severity calibrated from return periods, history, and expert input.
5. **Build or select the test models.** Start with a simple simulation and graph analysis, then add Monte Carlo and interdiction capability as data quality allows.
6. **Run the first stress tests.** Report pass or fail against tolerance, breaking points, and ranked single points of failure.
7. **Verify with exercises.** Use tabletop exercises and targeted live drills to measure switching time, ramp time, and quality, and compare results with model assumptions.
8. **Remediate.** Route failures into buffers, capacity reservations, alternates, contract changes, topology changes, and supplier development, then retest.
9. **Operationalize monitoring.** Connect KRIs and event feeds to nodes, thresholds, and playbooks.
10. **Validate and improve.** Back-test against real disruptions, review assumptions on a fixed cadence, and increase model sophistication as evidence improves.

**Key Points**

- Resilience metrics describe stressed-state behavior. Their most decision-relevant outputs are time-based (TTS compared with TTR distributions) and performance-based (minimum performance, time below tolerance, resilience loss).
- The resilience index $R = 1 - L/T_h$ combines depth and duration of a shortfall. It should be reported with minimum performance and time below tolerance.
- Structural metrics such as HHI, node-disjoint paths, and flow retention reveal single points of failure and false redundancy, and must be computed at every tier.
- Tail measures such as $VaR$ and $CVaR$ matter because disruption losses are rare and heavy-tailed. Expected values alone often understate the case for protection.
- A stress test needs a tolerance statement to be meaningful. Without a defined limit, results cannot be judged pass or fail.
- Reverse stress testing and interdiction analysis find the breaking point and the most damaging combinations of failures, which forward scenarios chosen by people can miss.
- Stated protections count only if verified. Drills and demonstrated-versus-stated ratios calibrate model assumptions.
- Models carry their own risk. Validate through back-testing, sensitivity analysis, independent review, and documented assumptions.

**Conclusion**

Resilience metrics and stress testing turn resilience from a qualitative aspiration into a measurable, testable, and governable property of a tiered supply network. Effective programs set explicit impact tolerances, measure the network across time-based, performance-based, structural, financial, readiness, and early-warning dimensions, and test those measures with a deliberately broad scenario library that includes compound events, sub-tier chokepoints, and reverse stress tests. They pair simulation with drills so that assumed ramp times and buffers are checked against reality, report distributions and tail risk instead of single averages, and link every finding to a funded, owned, and retested remediation. The limits are practical: models simplify, data on deep tiers is incomplete, and rare events resist precise probability estimates. Disciplined validation, honest reporting of uncertainty, and periodic refresh keep the measurement system useful as the network changes.

**Related Topics**

- Multi-tier supply chain visibility and mapping
- Time-to-Survive and Time-to-Recover analysis
- Strategic inventory and capacity reservation
- Geographic diversification and regionalization
- Resilient topology design and reconfigurability
- Supplier resilience assessment
- Monte Carlo simulation and digital twins for supply networks
- Network interdiction and cascade modeling
- Business continuity exercises and crisis governance
- Supply risk quantification and insurance (including contingent business interruption cover)