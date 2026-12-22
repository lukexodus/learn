## Risk Identification and Assessment Methods


### Purpose and Scope

**Risk identification** is the process of finding, recognizing, and describing risks that could help or prevent an organization from achieving its objectives. **Risk assessment** is the subsequent process of analyzing and evaluating those risks, that is, estimating their likelihood, impact, and other attributes, and then comparing them against criteria to decide which ones need treatment. ISO 31000:2018 treats identification, analysis, and evaluation together as "risk assessment" within the broader risk management process.

In a **tiered supply network**, a focal firm (OEM) contracts with Tier-1 suppliers, who source from Tier-2 suppliers, continuing to Tier-N (raw materials and base components). The methods in this reference are adapted to that structure: they must reach beyond direct suppliers, account for hidden dependencies, and handle risk propagation between tiers.

**Key Points**

- Identification asks "what could go wrong, where, and why?" Assessment asks "how likely, how bad, how fast, and how detectable, relative to what we can tolerate?"
- No single method is sufficient. Mature programs combine **qualitative**, **semi-quantitative**, and **quantitative** techniques, matched to data availability and decision stakes.
- In tiered networks, **network mapping** and **sub-tier visibility** are prerequisites. Methods applied only to Tier-1 will systematically miss concentration and compliance exposure deeper in the network.
- Method names, scales, and thresholds vary by organization and framework, so the structures below are reference models and not a universal standard.

---

### Process Overview

```mermaid
flowchart TD
    A["Establish Context and Scope"] --> B["Map the Network (Tiers, Nodes, Flows)"]
    B --> C["Identify Risks"]
    C --> D["Analyze Risks (Likelihood, Impact, Velocity, Detectability)"]
    D --> E["Evaluate Against Risk Criteria and Appetite"]
    E --> F{"Above Tolerance?"}
    F -->|Yes| G["Select and Plan Treatment"]
    F -->|No| H["Accept and Monitor"]
    G --> I["Monitor, Review, Report"]
    H --> I
    I --> C
```

The cycle is continuous. Monitoring outputs (incidents, early-warning signals, audit findings) feed back into identification.

---

### Preparatory Step: Establishing Context and Mapping the Network

Before any risk is identified, the following should be defined:

| Element | Description |
| --- | --- |
| **Objectives at stake** | Service level, cost, safety, compliance, brand, continuity targets |
| **Scope boundary** | Product families, sites, regions, business units, tiers in scope |
| **Risk criteria** | Scales for likelihood and impact, risk appetite, escalation thresholds |
| **Criticality basis** | How parts, suppliers, and sites are ranked (revenue at risk, safety, lead time, substitutability) |
| **Data sources** | ERP spend and bill of materials (BOM) data, supplier questionnaires, audits, external feeds |

#### Multi-Tier Network Mapping

Mapping converts a list of suppliers into a **directed graph** $G = (V, E)$, where nodes $V$ are facilities or firms and edges $E$ are material, information, or financial dependencies, each annotated with part, volume, lead time, and location.

Typical approaches, usually combined:

1. **BOM explosion**: start from finished goods, traverse the bill of materials to critical components, and record the supplier of each.
2. **Supplier-reported mapping**: require Tier-1 suppliers to disclose their critical Tier-2 sources, then iterate downward.
3. **Transaction and trade-data inference**: use customs records, shipment data, and commercial databases to infer relationships.
4. **Third-party mapping platforms**: commercial services that maintain supply-network graphs. Coverage and accuracy vary by vendor and sector.
5. **Geospatial overlay**: place every known facility on a map to expose geographic concentration.

Because disclosure is voluntary and incomplete at deeper tiers, a practical policy is to map **fully for critical parts** and **by exception or sample for non-critical parts**.

---

### Risk Identification Methods

#### 1. Structured Workshops and Brainstorming

Cross-functional sessions (procurement, logistics, quality, finance, IT, legal, sustainability) generate candidate risks along each node or flow of the mapped network.

- Use the **risk taxonomy** as a prompt list so that categories are not overlooked.
- Use facilitated techniques (round-robin, silent brainstorming, affinity grouping) to reduce dominance by senior voices.
- Include a **pre-mortem**: assume the supply chain has failed in 12 months and ask what the likely causes were.

**Strengths**: fast, inclusive, good for novel risks. **Limitations**: subject to cognitive bias and groupthink, and depends on participants' knowledge of sub-tiers.

#### 2. Expert Elicitation (Delphi Method)

Experts independently provide estimates or risk lists through several anonymous rounds, with aggregated feedback between rounds. Convergence reduces anchoring on the loudest participant. It is suited to low-frequency, high-impact events where data are scarce.

#### 3. Checklists and Taxonomy-Driven Reviews

A checklist derived from the taxonomy (supply, demand, operational, logistics, financial, cyber, geopolitical, natural, compliance, labor, pandemic) is applied to each critical part, supplier, and lane.

**Strengths**: consistent and auditable. **Limitations**: can miss risks that do not fit the list, so it should be supplemented with open-ended methods.

#### 4. Supplier Assessments, Questionnaires, and Audits

| Instrument | What It Surfaces |
| --- | --- |
| Self-assessment questionnaire | Financial position, certifications, business continuity plans, cyber controls, sub-supplier lists |
| On-site audit | Process capability, safety, labor conditions, physical security |
| Third-party certification review | Evidence against standards such as ISO 9001, ISO 14001, ISO 28000, or sector-specific schemes |
| Cyber assessment | Control maturity, incident history, vulnerability posture |

Self-reported data is unverified by default. Weighting by verification level (self-declared, documented, audited) is good practice.

#### 5. Process and Flow Analysis

- **Value stream mapping**: expose handoffs, queues, and buffers where delay and inventory risk accumulate.
- **SIPOC (Suppliers, Inputs, Process, Outputs, Customers)**: define boundaries and interfaces at each stage.
- **Single-point-of-failure (SPOF) scanning**: identify nodes or links with no alternate, such as a sole-source fab, a single port, or a single shared software platform.

#### 6. Failure Mode and Effects Analysis (FMEA)

FMEA systematically lists **failure modes** at each step or node, their **effects**, and their **causes**, then scores them. It is adapted from product and process engineering to supply chain nodes (for example, failure mode "Tier-2 foundry halts production", effect "microcontroller shortage", cause "fire, power loss, or force majeure").

#### 7. Scenario Analysis and Stress Testing

Scenarios describe plausible, internally consistent futures. They surface risks that are not visible in historical data.

- **Event scenarios**: loss of a single facility, port, or region for a defined duration.
- **Systemic scenarios**: multi-factor shocks (for example, simultaneous logistics disruption and demand spike).
- **Reverse stress testing**: start from an unacceptable outcome (for example, production halt of 30 days) and work backward to identify combinations of failures that could cause it.

#### 8. Data-Driven and Signal-Based Identification

| Source | Signals |
| --- | --- |
| Internal operational data | On-time-in-full performance, lead-time drift, defect rates, expedite frequency |
| Supplier financial data | Credit ratings, payment behavior, liquidity ratios, ownership changes |
| External event feeds | Weather, natural hazards, geopolitical events, port status, labor actions, cyber incidents |
| News and media monitoring | Early reports of supplier incidents or reputational issues |
| Trade and customs data | Shipment volumes, rerouting, origin shifts |

Automated monitoring flags events but still requires human triage to establish relevance to specific nodes.

#### 9. Historical Incident and Loss Analysis

Review past disruptions, near misses, claims, and audit findings, both internal and from industry case studies. Root-cause analysis (for example, 5 Whys or fishbone diagrams) converts incidents into recurring risk patterns.

#### 10. Network and Graph Analysis

Graph methods identify structural risks that cannot be found by examining suppliers in isolation:

- **Degree and betweenness centrality**: nodes connected to many others, or lying on many shortest paths, are potential SPOFs.
- **Common-mode dependency detection**: find sub-tier facilities that feed multiple Tier-1 suppliers.
- **Geographic clustering**: find nodes sharing a hazard zone.

---

### Risk Assessment Methods

#### Overview Comparison

| Approach | Basis | Output | Best For | Main Limitation |
| --- | --- | --- | --- | --- |
| **Qualitative** | Expert judgment, descriptive scales | Ordinal ratings (High/Medium/Low) | Early screening, limited data | Subjective, poor discrimination within a rating band |
| **Semi-quantitative** | Numeric scales mapped from descriptions | Scores and rankings | Prioritizing large registers | Numeric scores can imply false precision |
| **Quantitative** | Probability distributions and cost models | Expected loss, loss distributions, value at risk | High-stakes decisions, investment cases | Needs data and assumptions that are often uncertain |

#### 1. Qualitative Assessment and the Risk Matrix

Each risk is rated on likelihood and impact scales with defined descriptors.

| Likelihood Level | Descriptor (Illustrative) |
| --- | --- |
| 1 | Rare: not expected within the planning horizon |
| 2 | Unlikely |
| 3 | Possible |
| 4 | Likely |
| 5 | Almost certain |

| Impact Level | Descriptor (Illustrative) |
| --- | --- |
| 1 | Negligible: absorbed by buffers |
| 2 | Minor: small service or cost effect |
| 3 | Moderate: noticeable shortfall, recoverable |
| 4 | Major: significant revenue, safety, or compliance effect |
| 5 | Severe: prolonged shutdown, regulatory action, or major harm |

The two ratings are plotted on a **risk matrix (heat map)** with zones that map to treatment priority. The thresholds are organization-specific.

**Known weaknesses of risk matrices**: ordinal scales can be misinterpreted as cardinal, different risks can land in the same cell despite very different real exposure, and category boundaries can distort ranking. Matrices are best treated as screening tools.

#### 2. Semi-Quantitative Scoring

**Likelihood-impact score:**

$$\text{Score} = L \times I$$

**Risk Priority Number (from FMEA):**

$$\text{RPN} = S \times O \times D$$

where $S$ is severity, $O$ is occurrence, and $D$ is detectability (higher means harder to detect). RPN is useful in tiered networks because deep-tier risks tend to have high $D$.

A caution: RPN is a product of ordinal ratings and can rank different combinations equally (for example, $S{=}10, O{=}1, D{=}1$ and $S{=}1, O{=}1, D{=}10$ give the same result). Severity-first overrides, where any severity above a threshold triggers review regardless of RPN, are a common safeguard.

**Weighted multi-criteria scoring** adds additional dimensions:

$$\text{Score} = \sum_{j=1}^{m} w_j \cdot r_j, \qquad \sum_{j} w_j = 1$$

where $r_j$ is the rating on criterion $j$ (likelihood, impact, velocity, detectability, controllability, tier depth) and $w_j$ is its weight. Weights are a management judgment and should be documented and reviewed.

#### 3. Quantitative Assessment

**Expected loss** for a set of risk events:

$$EL = \sum_{k} p_k \cdot C_k$$

where $p_k$ is the probability of event $k$ in the horizon and $C_k$ is its estimated cost. Expected loss hides tail severity, so it should be accompanied by percentile measures.

**Value at risk style measures** summarize a loss distribution at a chosen confidence level $\alpha$:

$$\text{VaR}_\alpha = \inf\{ x : P(\text{Loss} \le x) \ge \alpha \}$$

**Monte Carlo simulation** samples many scenarios from assumed distributions for event occurrence, duration, and cost, and produces a loss distribution. Inputs for rare events are typically uncertain, so results should be read as indicative and accompanied by sensitivity analysis.

**Bayesian updating** combines prior expert estimates with observed data:

$$P(H \mid E) = \frac{P(E \mid H)\,P(H)}{P(E)}$$

For example, a prior probability of supplier failure can be revised when a credit downgrade ($E$) is observed.

**Supplier financial distress scoring** often uses a statistical or rating-based model. Well-known academic examples include the Altman Z-score family. Model validity varies by industry and geography, so a model built for one context should be validated before reuse in another.

#### 4. Time-Based Resilience Assessment: Time-to-Recover and Time-to-Survive

A distinctive method for tiered networks compares how long a node takes to restore function against how long its dependents can operate without it.

- **Time-to-Recover (TTR)**: time for a failed node to return to normal output.
- **Time-to-Survive (TTS)**: time the network can continue to meet demand without that node, determined by inventory, alternate sources, and substitutable capacity.

A node is **exposed** when:

$$TTR_i > TTS_i$$

Financial exposure grows with the gap $TTR_i - TTS_i$. This metric avoids dependence on event probability: it assesses how severe any outage of that node would be, regardless of cause. TTR and TTS values are typically estimated through supplier input and scenario assumptions and should be validated.

#### 5. Concentration Metrics

The **Herfindahl-Hirschman Index** over supplier shares $s_i$ for a part, commodity, tier, or country:

$$HHI = \sum_{i=1}^{n} s_i^2$$

It ranges from $1/n$ (even split) to $1$ (sole source). The same calculation can be applied to **geographic shares** (shares of volume by region) to measure location concentration.

#### 6. Network and Cascading-Impact Assessment

Disruption propagates along the edges of $G$. A simplified **impact propagation** model assigns each node a loss of output fraction $x_i \in [0,1]$, and each downstream node's loss reflects its dependence on its suppliers:

$$x_j = \min\!\left(1,\ \sum_{i \in \text{Suppliers}(j)} \phi_{ij}\, x_i \right)$$

where $\phi_{ij}$ is the share of node $j$'s critical input supplied by node $i$ (after accounting for buffers and alternates). Full models also include time dynamics, inventory depletion, and rerouting. Such models rest on assumptions about dependency data that are often incomplete, so they provide directional insight more than precise forecasts.

Related techniques include **agent-based simulation** and **discrete-event simulation** of the network under disruption scenarios, and **input-output analysis** for estimating indirect economic effects.

#### 7. Criticality and Vulnerability Segmentation

Combine **impact if the supply fails** with **supply risk level** to segment parts or suppliers, in the spirit of the Kraljic portfolio matrix.

| Segment | Impact of Failure | Supply Risk | Typical Posture |
| --- | --- | --- | --- |
| Strategic | High | High | Deep mapping, dual sourcing, strategic partnership |
| Leverage | High | Low | Competitive sourcing, contract optimization |
| Bottleneck | Low | High | Secure supply, buffer stock, find alternatives |
| Non-critical | Low | Low | Standardize, automate, minimal oversight |

Deep-tier mapping effort is directed first to the Strategic and Bottleneck segments.

#### 8. Bow-Tie Analysis

A bow-tie places a **top event** (for example, "loss of Tier-2 microcontroller supply") in the center, with **causes and preventive controls** on the left and **consequences and recovery controls** on the right. It links identification (causes and consequences) to assessment (control effectiveness) and is helpful for communicating to non-specialists.

```mermaid
flowchart LR
    C1["Cause: Fab fire"] --> P1["Preventive control: Site fire protection audit"]
    C2["Cause: Power loss"] --> P2["Preventive control: Backup power requirement"]
    P1 --> T(("Top Event: Loss of Tier-2 MCU Supply"))
    P2 --> T
    T --> R1["Recovery control: Safety stock and alternate qualification"]
    T --> R2["Recovery control: Spot-market purchasing agreement"]
    R1 --> K1["Consequence: Assembly line stoppage"]
    R2 --> K2["Consequence: Cost premium and delayed shipments"]
```

---

### Illustration: Method Selection Across Tiers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" role="img" aria-label="Methods applied by tier depth">
<title>Assessment Methods by Tier Depth (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#222222">Assessment Methods by Tier Depth (svg_diagram)</text>
<rect x="40" y="50" width="150" height="50" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="115" y="80" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#1e3a8a">Focal Firm</text>
<rect x="220" y="50" width="150" height="50" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="295" y="80" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#14532d">Tier-1</text>
<rect x="400" y="50" width="150" height="50" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="475" y="80" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#78350f">Tier-2</text>
<rect x="580" y="50" width="140" height="50" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="650" y="80" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#7f1d1d">Tier-N</text>
<rect x="40" y="125" width="150" height="150" rx="6" fill="#eff6ff" stroke="#1e40af" />
<text x="115" y="148" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1e3a8a">Direct data</text>
<text x="115" y="172" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1e3a8a">Internal KPIs</text>
<text x="115" y="190" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1e3a8a">FMEA, workshops</text>
<text x="115" y="208" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1e3a8a">Monte Carlo</text>
<text x="115" y="226" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1e3a8a">Stress testing</text>
<rect x="220" y="125" width="150" height="150" rx="6" fill="#f0fdf4" stroke="#166534" />
<text x="295" y="148" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#14532d">Contractual access</text>
<text x="295" y="172" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#14532d">Questionnaires</text>
<text x="295" y="190" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#14532d">Audits, cyber review</text>
<text x="295" y="208" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#14532d">Financial scoring</text>
<text x="295" y="226" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#14532d">TTR / TTS estimates</text>
<rect x="400" y="125" width="150" height="150" rx="6" fill="#fffbeb" stroke="#92400e" />
<text x="475" y="148" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#78350f">Indirect visibility</text>
<text x="475" y="172" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#78350f">Supplier-reported maps</text>
<text x="475" y="190" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#78350f">BOM explosion</text>
<text x="475" y="208" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#78350f">Graph centrality</text>
<text x="475" y="226" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#78350f">Geospatial overlay</text>
<rect x="580" y="125" width="140" height="150" rx="6" fill="#fef2f2" stroke="#991b1b" />
<text x="650" y="148" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#7f1d1d">Sparse visibility</text>
<text x="650" y="172" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#7f1d1d">Trade-data inference</text>
<text x="650" y="190" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#7f1d1d">Commodity-level</text>
<text x="650" y="208" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#7f1d1d">country risk indices</text>
<text x="650" y="226" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#7f1d1d">Third-party audits</text>

<text x="380" y="305" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#444444`">Method precision typically declines with tier depth as data access decreases.</text>

</svg>

---

### Worked Example: Combining Methods in Code

The following Python example scores a small multi-tier register using a semi-quantitative RPN, computes HHI for a sole-source-prone part, checks a TTR vs TTS exposure condition, and runs a simple Monte Carlo estimate of annual loss.

**Example**

```python
import random
from dataclasses import dataclass

random.seed(42)  # reproducible illustration


@dataclass
class Risk:
    id: str
    name: str
    tier: int
    severity: int      # 1-5
    occurrence: int    # 1-5
    detectability: int # 1-5 (higher = harder to detect)
    ttr_days: int      # estimated time to recover
    tts_days: int      # estimated time to survive (buffers + alternates)

    @property
    def rpn(self) -> int:
        return self.severity * self.occurrence * self.detectability

    @property
    def exposed(self) -> bool:
        return self.ttr_days > self.tts_days

    @property
    def gap_days(self) -> int:
        return max(0, self.ttr_days - self.tts_days)


register = [
    Risk("R1", "Tier-2 MCU fab outage",        2, 5, 2, 4, 90, 30),
    Risk("R2", "Tier-1 ransomware",            1, 4, 3, 3, 21, 14),
    Risk("R3", "Tier-3 forced-labor finding",  3, 4, 2, 5, 60, 60),
    Risk("R4", "Port congestion",              1, 3, 4, 2, 10, 15),
]

print("Semi-quantitative ranking (RPN) and time-based exposure:")
for r in sorted(register, key=lambda r: -r.rpn):
    print(f"{r.id} Tier-{r.tier} rpn={r.rpn:>3} exposed={r.exposed!s:<5} "
          f"gap_days={r.gap_days:>3}  {r.name}")

# Concentration (HHI) for one part's supplier shares
shares = [0.70, 0.20, 0.10]
hhi = sum(s * s for s in shares)
print(f"\nHHI for supplier shares {shares}: {hhi:.2f}")

# Monte Carlo annual loss for R1 (illustrative assumptions)
p_event = 0.04          # annual probability of the outage
daily_loss = 50_000     # cost per uncovered day (illustrative)
trials = 100_000
losses = []
for _ in range(trials):
    if random.random() < p_event:
        duration = random.triangular(30, 180, 90)  # low, high, mode
        uncovered = max(0.0, duration - 30)        # beyond time-to-survive
        losses.append(uncovered * daily_loss)
    else:
        losses.append(0.0)

losses.sort()
mean_loss = sum(losses) / trials
var_95 = losses[int(0.95 * trials) - 1]
var_99 = losses[int(0.99 * trials) - 1]
print(f"Mean annual loss: {mean_loss:,.0f}")
print(f"95th percentile : {var_95:,.0f}")
print(f"99th percentile : {var_99:,.0f}")
```

**Output**

The deterministic portion of the output is:

```text
Semi-quantitative ranking (RPN) and time-based exposure:
R3 Tier-3 rpn= 40 exposed=False gap_days=  0  Tier-3 forced-labor finding
R1 Tier-2 rpn= 40 exposed=True  gap_days= 60  Tier-2 MCU fab outage
R2 Tier-1 rpn= 36 exposed=True  gap_days=  7  Tier-1 ransomware
R4 Tier-1 rpn= 24 exposed=False gap_days=  0  Port congestion

HHI for supplier shares [0.7, 0.2, 0.1]: 0.54
```

The Monte Carlo figures (mean, 95th percentile, 99th percentile) depend on the random seed and the Python version's random implementation, so exact values will vary. With a 4% event probability, the 95th and 99th percentiles are determined mostly by the tail, so the 95th percentile will be zero in most runs, while the 99th percentile will reflect uncovered outage days. The inputs are illustrative assumptions and not empirical estimates.

The example demonstrates three points. First, R1 and R3 tie on RPN, but only R1 has a time-based exposure gap, so combining methods gives a clearer picture than either alone. Second, the HHI of 0.54 for a 70/20/10 split indicates substantial concentration (a fully even three-way split would be $1/3 \approx 0.33$). Third, expected loss and tail percentiles tell different stories for rare events, so both should be reported.

---

### Integrating Methods into a Risk Register

Each identified and assessed risk should be recorded with attributes that preserve the results of the methods above.

| Field | Source Method |
| --- | --- |
| Risk ID, description, taxonomy category | Identification (workshop, checklist) |
| Tier of origin, node(s) affected | Network mapping |
| Likelihood, impact, detectability, velocity | Qualitative or semi-quantitative assessment |
| Quantified loss range | Scenario or Monte Carlo analysis |
| TTR, TTS, exposure gap | Time-based resilience analysis |
| Concentration index | HHI on spend, volume, or geography |
| Existing controls and effectiveness | Bow-tie, audit, supplier assessment |
| Owner, review date, status | Governance |
| Data confidence level | Assessor's judgment on source quality |

Recording **data confidence** (for example, verified, supplier-reported, or inferred) prevents unverified sub-tier data from being treated as equal to audited data.

---

### Selecting Methods: Decision Guide

| Situation | Suggested Methods |
| --- | --- |
| Starting a program with limited data | Workshops, taxonomy checklists, qualitative matrix, BOM-based mapping |
| Prioritizing hundreds of suppliers | Criticality segmentation, semi-quantitative scoring, automated signal monitoring |
| Understanding sub-tier dependencies | Supplier-reported mapping, graph analysis, geospatial overlay |
| Evaluating a rare, severe event | Scenario analysis, TTR/TTS analysis, Delphi elicitation, bow-tie |
| Justifying a mitigation investment | Monte Carlo loss modeling, expected-loss comparison with and without mitigation |
| Cyber supplier risk | Standardized questionnaires, control-framework assessments, vulnerability and incident data |
| ESG and compliance due diligence | Risk-based supplier screening by country and commodity, audits, grievance channels |
| Dynamic monitoring | Event feeds, financial signals, KPI drift thresholds, periodic re-scoring |

---

### Common Pitfalls and Remedies

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Relying on Tier-1 data only | Hidden concentration and compliance exposure | Map critical parts to deeper tiers and tag data confidence |
| Treating ordinal scores as precise numbers | False precision, misranking | Use scores for screening, add quantitative analysis for major decisions |
| Single-method dependence | Blind spots specific to that method | Triangulate (workshop plus data plus scenario) |
| Optimism and availability bias | Underestimating rare events | Use Delphi, reverse stress tests, and historical incident reviews |
| Stale assessments | Register no longer reflects the network | Define review triggers (supplier change, incident, geopolitical event) as well as calendar cadence |
| Ignoring detectability and velocity | Slow-onset, hard-to-see risks are under-prioritized | Include both in the scoring model |
| Double counting | Same event scored under several categories | Assign a root-cause category and treat impacts as dimensions |
| Overcomplicated models without data | Results that look rigorous but are not defensible | Match method complexity to data quality, and document assumptions |

---

**Key Points**

- Identification and assessment form a continuous cycle: establish context, map the network, identify, analyze, evaluate, treat, and monitor.
- Network mapping to critical deep tiers is a prerequisite for credible assessment in tiered structures.
- Identification methods include workshops, Delphi elicitation, taxonomy-driven checklists, supplier assessments, process analysis, FMEA, scenario analysis, signal monitoring, incident review, and graph analysis.
- Assessment methods range from qualitative matrices to semi-quantitative scoring (L×I, RPN, weighted criteria) and quantitative approaches (expected loss, Monte Carlo, Bayesian updating, VaR-style measures).
- Time-based analysis (TTR versus TTS), concentration metrics (HHI), and network propagation modeling address risks that arise from structure and not from individual events.
- Combining methods and recording data confidence makes the register more defensible than any single technique.

**Conclusion**

Effective risk identification and assessment in tiered networks depends on matching methods to what is knowable at each tier. Direct, data-rich techniques work close to the focal firm. Deeper in the network, mapping, inference, and structural analysis compensate for limited visibility. A program that integrates taxonomy-driven identification, mixed qualitative and quantitative assessment, time-based exposure analysis, and clear governance produces a prioritized, auditable view of risk that supports mitigation decisions and is easier to keep current.

**Related Topics**

- Supply chain risk taxonomy and categories
- Multi-tier supplier mapping and sub-tier visibility techniques
- Risk appetite, tolerance, and evaluation criteria
- Cascading failure and ripple-effect modeling
- Supplier financial health and early-warning indicators
- Supply chain cyber risk assessment and software bills of materials
- ESG and human-rights due diligence in multi-tier networks
- Risk treatment strategies: dual sourcing, buffers, flexibility, and risk transfer
- Key risk indicators and continuous monitoring
- Resilience metrics and stress-testing programs
- Risk governance, ownership, and reporting