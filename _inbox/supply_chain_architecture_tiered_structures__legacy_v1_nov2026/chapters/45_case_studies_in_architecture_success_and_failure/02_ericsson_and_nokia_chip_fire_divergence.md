## Ericsson and Nokia Chip Fire Divergence

### Overview

On March 17, 2000, a lightning-induced power surge started a fire in a cleanroom at Philips Semiconductors' Fab 22 in Albuquerque, New Mexico. The fire was small and was reported to have burned for only about ten minutes. Smoke, soot, and firefighting water still contaminated the cleanroom environment and the wafers in process. The fab produced radio-frequency (RF) chips used in mobile handsets, and both **Nokia** and **Ericsson** were major customers.

The two handset makers faced the same disruption from the same sub-tier supplier, yet their outcomes diverged sharply. Nokia is widely reported to have detected the problem early, escalated it to senior leadership, and secured alternate capacity and redesigned parts. Ericsson is widely reported to have been slower to recognize the severity, had fewer alternatives, and suffered a significant component shortage and lost sales.

The case is a standard illustration that **identical external shocks produce different outcomes depending on supply chain architecture, information flow, and organizational response capability**.

**Key Points**

- The disruption source was a single fab in a tiered structure: OEM (Nokia, Ericsson) → Tier-1 chip supplier (Philips Semiconductors) → fab node (Albuquerque).
- Divergence came from four interacting factors: sourcing flexibility, signal detection, escalation speed, and competition for scarce alternate capacity.
- Outcomes were driven by **ex ante architecture** (sourcing and design choices) and **ex post responsiveness** (speed of detection and decision).
- Quantities in published accounts vary by source. Figures here are approximate and flagged where uncertain.

---

### Background

#### Industry Context

In 2000, the mobile handset market was growing rapidly and component supply was tight. Handsets depend on specialized chips, including RF integrated circuits, baseband processors, and application-specific ICs (ASICs). Fabrication capacity for such chips was concentrated in a limited number of facilities, and qualifying a chip on a different fab line typically takes weeks to months because of process-specific tuning and validation.

#### Tiered Structure

| Tier | Role | Example in this case |
| --- | --- | --- |
| OEM | Handset design, brand, final assembly orchestration | Nokia, Ericsson |
| Tier-1 | Component supplier delivering chips to OEMs | Philips Semiconductors |
| Production node | Wafer fabrication facility | Fab 22, Albuquerque |
| Sub-tier | Materials, equipment, and process inputs | Silicon wafers, chemicals, cleanroom systems |

#### Sourcing Concepts Used in This Case

- **Sole sourcing:** one qualified supplier or facility per part.
- **Multi-sourcing:** two or more qualified sources, which reduces concentration risk at the cost of qualification effort and potentially lower volume leverage.
- **Design flexibility:** designing parts or specifications so that different fabs or suppliers can produce them, for example by using standardized processes.
- **Time-to-survive (TTS):** how long operations can continue on buffer inventory after a supply interruption, $TTS = I/d$ where $I$ is inventory and $d$ is daily consumption.
- **Time-to-recover (TTR):** how long until supply is restored, either by repairing the source or by switching to an alternate.

---

### Incident and Timeline

Dates and durations differ among published accounts, so treat them as approximate. [Unverified]

| Phase | Approximate timing | Event |
| --- | --- | --- |
| Fire | Friday, March 17, 2000 | Lightning-related power surge ignites a fire in a cleanroom at Fab 22. The fire is quickly suppressed, but contamination damages wafers and the environment. |
| Initial notice | Within days | Philips informs customers of a delay. The initial estimate is commonly reported as about one week. |
| Reassessment | Late March to early April | The true severity becomes clear. The recovery horizon extends to weeks or longer, and the plant is out of full production for an extended period. |
| Nokia response | Late March onward | Nokia is reported to escalate rapidly, assemble a dedicated team, engage Philips executives, and seek alternate capacity and redesigns. |
| Ericsson response | Weeks later | Ericsson is reported to have recognized the severity later, with limited alternate sources. |
| Reporting | Q2 2000 and following | Ericsson publicly attributes a significant revenue loss to the component shortage. |
| Longer-term | 2000 to 2001 | Ericsson restructures its handset business and sets up supply risk management processes. |

---

### Divergence Analysis

#### Comparison Across Architectural and Organizational Dimensions

| Dimension | Nokia (as widely reported) | Ericsson (as widely reported) |
| --- | --- | --- |
| Sourcing for affected chips | Alternatives existed or could be created quickly | Heavy reliance on the affected fab, with few qualified alternates |
| Design flexibility | Willingness and ability to redesign parts for other fabs | Limited ability to move quickly to other sources |
| Signal detection | Questioned the optimistic "short delay" message early | Received the notice, but its significance was not recognized quickly |
| Escalation path | Rapid movement to senior leadership and cross-functional action | Slower movement of bad news up the hierarchy |
| Supplier engagement | Executive-level contact with Philips and its other plants | Lower-level, transactional engagement initially |
| Access to alternate capacity | Secured capacity at other Philips plants and external suppliers early | Alternate capacity was already committed by the time it sought it |
| Risk management maturity | Active contingency thinking [Inference] | No effective contingency plan for the affected components |

#### Causal Structure

```mermaid
flowchart TD
    A["Fire at Philips Fab 22"] --> B["Supply interruption of RF chips"]
    B --> N1["Nokia: detects delay signal early"]
    B --> E1["Ericsson: receives same notice"]
    N1 --> N2["Rapid escalation to senior leadership"]
    N2 --> N3["Task force plus executive contact with supplier"]
    N3 --> N4["Secures alternate fab capacity and redesigns parts"]
    N4 --> N5["Supply largely maintained"]
    E1 --> E2["Handled at operational level, escalation delayed"]
    E2 --> E3["Single-source dependence, few qualified alternates"]
    E3 --> E4["Alternate capacity already claimed by others"]
    E4 --> E5["Component shortage and lost sales"]
    S1["Sourcing flexibility and design standardization"] --> N4
    S2["Rigid single sourcing"] --> E3
    G1["Escalation culture and governance"] --> N2
    G2["Hierarchy filters bad news"] --> E2
```

#### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" width="800" height="460" role="img" aria-label="Nokia and Ericsson response paths after the Philips Fab 22 fire (svg_diagram)">
<title>Nokia vs Ericsson Response Paths After the Fab 22 Fire (svg_diagram)</title>
<rect width="800" height="460" fill="#ffffff" />
<text x="400" y="20" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Nokia vs Ericsson Response Paths After the Fab 22 Fire (svg_diagram)</text>
<rect x="250" y="34" width="300" height="36" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="400" y="57" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Fire at Philips Fab 22, March 17, 2000</text>
<line x1="330" y1="70" x2="220" y2="97" stroke="#333333" marker-end="url(#arrow)" />
<line x1="470" y1="70" x2="580" y2="97" stroke="#333333" marker-end="url(#arrow)" />
<text x="220" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Nokia</text>
<text x="580" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ericsson</text>
<line x1="400" y1="100" x2="400" y2="445" stroke="#999999" stroke-dasharray="5,4" />
<rect x="80" y="130" width="280" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="220" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Detects delay signal early and</text>
<text x="220" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">doubts the "one week" estimate</text>
<rect x="80" y="195" width="280" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="220" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Escalates to senior leadership</text>
<text x="220" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">within days</text>
<rect x="80" y="260" width="280" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="220" y="279" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cross-functional task force and</text>
<text x="220" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">executive contact with Philips</text>
<rect x="80" y="325" width="280" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="220" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Secures alternate Philips fabs and</text>
<text x="220" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">redesigns chips for other sources</text>
<rect x="80" y="395" width="280" height="44" rx="6" fill="#bbf7d0" stroke="#166534" stroke-width="2" />
<text x="220" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Supply largely maintained;</text>
<text x="220" y="429" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">handset share rises (reported)</text>
<line x1="220" y1="174" x2="220" y2="193" stroke="#333333" marker-end="url(#arrow)" />
<line x1="220" y1="239" x2="220" y2="258" stroke="#333333" marker-end="url(#arrow)" />
<line x1="220" y1="304" x2="220" y2="323" stroke="#333333" marker-end="url(#arrow)" />
<line x1="220" y1="369" x2="220" y2="393" stroke="#333333" marker-end="url(#arrow)" />
<rect x="440" y="130" width="280" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="580" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Receives the same delay notice</text>
<text x="580" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">at operational level</text>
<rect x="440" y="195" width="280" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="580" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Warning not escalated promptly</text>
<text x="580" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">to top management</text>
<rect x="440" y="260" width="280" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="580" y="279" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Single-sourced chips, few</text>
<text x="580" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">pre-qualified alternates</text>
<rect x="440" y="325" width="280" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="580" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Late response; alternate capacity</text>
<text x="580" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">already allocated (inference)</text>
<rect x="440" y="395" width="280" height="44" rx="6" fill="#fecaca" stroke="#991b1b" stroke-width="2" />
<text x="580" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Component shortage, lost sales</text>
<text x="580" y="429" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(reported; see Data Caveats)</text>
<line x1="580" y1="174" x2="580" y2="193" stroke="#333333" marker-end="url(#arrow)" />
<line x1="580" y1="239" x2="580" y2="258" stroke="#333333" marker-end="url(#arrow)" />
<line x1="580" y1="304" x2="580" y2="323" stroke="#333333" marker-end="url(#arrow)" />
<line x1="580" y1="369" x2="580" y2="393" stroke="#333333" marker-end="url(#arrow)" />
</svg>

#### Mechanism Detail

**1. Structural mechanism: sourcing and design flexibility**

A chip qualified on one fab line cannot normally be moved to another line without process adaptation and validation. A firm that has already invested in multi-fab qualification, or that designs parts to tolerate different process lines, has a shorter $TTR$ when one node fails. A firm that depends on one fab for a part has $HHI = 1$ for that part and no option to switch quickly.

**2. Informational mechanism: signal interpretation**

Supplier notifications about delays are often optimistic and are frequently routed to operational contacts. Nokia is reported to have treated the initial "about one week" message as a risk indicator requiring verification, not as a reliable estimate. Treating supplier ETAs as **uncertain forecasts rather than commitments** shortens detection time.

**3. Organizational mechanism: escalation**

Hierarchies filter and delay bad news, especially when lower-level managers expect to resolve problems themselves or fear negative reactions. Rapid, low-friction escalation to executives with authority to commit resources (redesign budgets, supplier negotiations, cross-business coordination) is a capability that has to exist **before** the event.

**4. Relational mechanism: leverage and allocation**

When a supplier has to ration scarce alternate capacity across customers, allocation tends to favor customers that ask early, escalate at executive level, and represent strategically important business. [Inference] Early requesters claim capacity first, which leaves later requesters with fewer options.

**5. Strategic mechanism: risk governance**

A firm with an explicit supply risk function, critical-component inventories, and pre-agreed contingency roles can act faster than one that must create these under pressure. [Inference]

---

### Quantitative Models

The following models are illustrative simplifications. Real behavior varies with qualification effort, production yields, and demand shifts.

#### Response Latency Decomposition

Time until effective alternate supply begins can be decomposed as

$$T_{resp} = T_{detect} + T_{escalate} + T_{decide} + T_{qualify}$$

where $T_{detect}$ is the time to recognize the disruption as serious, $T_{escalate}$ is the time for the information to reach decision-makers, $T_{decide}$ is the time to commit resources, and $T_{qualify}$ is the time to qualify or redesign for an alternate source. Nokia's reported advantage lies mainly in the first three terms (organizational) and the fourth (architectural).

#### Loss Model

Let $r(t)$ be the fraction of normal supply available at time $t$, $V$ the revenue (or contribution) per day dependent on the part, and $H$ the planning horizon until the original fab is restored:

$$L = V\int_{0}^{H}\bigl(1 - r(t)\bigr)\,dt$$

Assume alternate supply starts at $t_a$, ramps linearly to a fraction $f$ of normal supply over a duration $\rho$, then holds at $f$ until $H$. For $H \ge t_a + \rho$ the loss is

$$L = V\left[t_a + \rho\left(1 - \frac{f}{2}\right) + (1 - f)\,(H - t_a - \rho)\right]$$

Here $t_a \approx T_{resp}$, and $f$ reflects how much alternate capacity the firm could obtain.

#### Capacity Contention

Let alternate capacity be $C$, and let customer $i$ request $d_i$ at arrival time $\tau_i$. Under first-come, first-served allocation,

$$a_i = \min\Bigl(d_i,\ \max\bigl(0,\ C - \sum_{j:\tau_j < \tau_i} a_j\bigr)\Bigr)$$

Early escalation therefore has option value that can be lost quickly.

#### Concentration and Exposure

$$HHI_i = \sum_{j} s_{ij}^2$$

where $s_{ij}$ is supplier (or facility) $j$'s share of part $i$. A sole-sourced part has $HHI_i = 1$. Expected annual exposure is $E_i = \lambda_i \times L_i$ with $\lambda_i$ the annual disruption probability.

#### Dual-Sourcing Breakeven

If a second source adds a unit cost premium $\Delta c$ on annual volume $N$, the resilience investment is justified in expectation when

$$\Delta c \cdot N < \lambda \cdot L_{avoided}$$

**Example**

Assume a premium of $0.20 per chip on 10 million chips per year, which is $2 million per year, and an avoidable loss of $400 million per event:

$$\lambda_{breakeven} = \frac{2{,}000{,}000}{400{,}000{,}000} = 0.005$$

A 0.5% annual chance of such a disruption equates the premium to the expected avoided loss. Real decisions also weigh qualification cost, reputational effects, and risk appetite. The inputs here are illustrative, not historical.

#### Python Sketch

```python
def loss_days(t_a, ramp, f, horizon):
    """Revenue-days lost: integral over [0, horizon] of (1 - r(t)) dt."""
    if horizon <= t_a:
        return float(horizon)
    loss = float(t_a)
    h = horizon - t_a
    if h <= ramp:
        return loss + h - f * h * h / (2 * ramp)
    loss += ramp * (1 - f / 2)
    loss += (1 - f) * (h - ramp)
    return loss


def allocate(capacity, requests):
    """requests: list of (customer, demand, arrival_day). First-come, first-served."""
    remaining = capacity
    grants = {}
    for cust, demand, _ in sorted(requests, key=lambda r: r[2]):
        g = min(demand, remaining)
        grants[cust] = g
        remaining -= g
    return grants


scenarios = {
    "A: fast escalation, flexible design": dict(t_a=7, ramp=14, f=0.9),
    "B: slow escalation, rigid single source": dict(t_a=35, ramp=28, f=0.5),
    "C: pre-qualified partial alternate": dict(t_a=2, ramp=7, f=0.6),
}
H = 90
results = {name: loss_days(horizon=H, **p) for name, p in scenarios.items()}
for name, loss in results.items():
    print(f"{name}: {loss:.1f} revenue-days")

names = list(scenarios)
print(f"Ratio B/A = {results[names[1]] / results[names[0]]:.1f}")

print(allocate(100, [("Early escalator", 70, 5), ("Late escalator", 60, 30)]))
```

**Output**

```text
A: fast escalation, flexible design: 21.6 revenue-days
B: slow escalation, rigid single source: 69.5 revenue-days
C: pre-qualified partial alternate: 39.3 revenue-days
Ratio B/A = 3.2
{'Early escalator': 70, 'Late escalator': 30}
```

Scenario C loses less than B but more than A. Pre-qualified alternates cut the response time sharply, but limited alternate capacity ($f = 0.6$) leaves a persistent shortfall. Both speed and capacity matter.

---

### Confounders and Interpretation Limits

- **Other causes of Ericsson's difficulties.** Ericsson's handset business was also affected by product-portfolio and market-position issues beyond the chip shortage. The fire is a significant but probably not the only factor in its 2000 results. [Inference]
- **Different exposure.** The two firms did not necessarily have identical dependence on the affected parts, so differences in outcomes partly reflect differences in exposure and not only response quality. [Inference]
- **Narrative simplification.** Popular accounts compress a complex sequence into a "fast versus slow" story. Details of timing, internal decisions, and quantities rest on a limited set of secondary sources, including a widely cited 2001 *Wall Street Journal* article and later academic case studies such as those by Norrman and Jansson (2004) and Sheffi (2005). [Unverified]
- **Survivorship in the lesson.** Because Nokia's response is remembered as successful, it can be read as proof that its approach was optimal. Whether similar actions would succeed under different supplier capacity conditions is uncertain. [Speculation]

---

### Aftermath and Ericsson's Changes

Commonly reported developments include the following. Specifics vary by source. [Unverified]

- Ericsson cited the component shortage as costing on the order of $400 million in lost sales, and its handset division reported large losses for 2000.
- Nokia's handset market share is commonly reported to have risen from the high-20s percent to about 30% over 2000, while Ericsson's share slipped to roughly 9%.
- Ericsson subsequently outsourced much of its handset manufacturing and, in 2001, combined its handset business with Sony in a joint venture, Sony Ericsson.
- Ericsson is reported to have introduced a structured supply risk management approach, including risk assessment of critical suppliers and components, business continuity planning, early-warning processes, and crisis management roles.
- Philips Semiconductors was reported to have reviewed its own contingency and recovery arrangements for fabs and customer communication.

---

### Architectural Lessons

| Principle | Implication |
| --- | --- |
| Treat supplier ETAs as uncertain forecasts | Verify optimistic restoration estimates against the physical facts of the damage |
| Design for sourcing flexibility | Standardize processes and specifications so parts can move between fabs |
| Pre-qualify alternates for critical parts | Qualification time is part of $TTR$, so do it before the disruption |
| Make escalation fast and explicit | Define thresholds that automatically bring serious supplier notices to executives |
| Engage suppliers at multiple levels | Executive relationships help when allocation of scarce capacity is contested |
| Act early on capacity | Alternate capacity is rival and first-come, so delay has a measurable cost |
| Map sub-tier nodes | Know which facilities produce each critical part, including those behind Tier-1 suppliers |
| Prioritize by criticality | Low-volume, single-sourced, hard-to-substitute parts warrant explicit risk plans |
| Rehearse | Tabletop exercises reduce $T_{escalate}$ and $T_{decide}$ |
| Balance cost and resilience | Use expected-loss and breakeven analysis to justify buffers and second sources |

#### Practitioner Checklist

1. Identify parts with $HHI_i = 1$ or where a single facility serves the part.
2. Estimate $TTS_i$ from inventory and consumption, and $TTR_i$ from rebuild, requalification, and redesign time.
3. Rank parts by $E_i = \lambda_i \times L_i$ and focus on those where $TTR_i \gg TTS_i$.
4. Define who must be told, and by when, for each severity level of supplier notice.
5. Pre-agree decision rights and budgets for emergency redesign and alternate sourcing.
6. Maintain executive-level contacts at critical suppliers.
7. Run periodic simulations of a sub-tier facility loss.

#### Example: Escalation Rule Specification

An illustrative configuration for automatically escalating supplier disruption notices. The thresholds are examples, not recommendations.

```yaml
escalation_policy:
  applies_to:
    criticality: [A]            # parts with no qualified alternate
    sourcing: [sole, single_facility]
  triggers:
    - id: supplier_delay_notice
      condition: "supplier_reported_delay_days >= 2 OR cause in [fire, flood, contamination]"
      actions:
        - notify: ["sourcing_lead", "supply_chain_director"]
        - within_hours: 4
    - id: unverified_eta
      condition: "no_independent_verification_of_eta == true AND age_hours >= 24"
      actions:
        - notify: ["vp_operations"]
        - request: "supplier_site_assessment"
    - id: severity_confirmed
      condition: "estimated_ttr_days > tts_days"
      actions:
        - notify: ["executive_committee"]
        - activate: "cross_functional_task_force"
        - start: ["alternate_source_inquiry", "design_flexibility_review"]
        - within_hours: 24
```

---

### Data Caveats

- Quantities such as lost sales, market-share shifts, wafer counts, and exact dates differ across sources and are marked [Unverified] where uncertain.
- Descriptions of internal decision-making at Nokia and Ericsson come mostly from secondary reporting and academic case writing, so details may be incomplete or simplified.
- Model results in this document use illustrative parameters and should not be read as historical estimates.

**Conclusion**

The Nokia and Ericsson divergence shows that a shared upstream disruption does not produce shared downstream outcomes. Architecture sets the range of possible responses through sourcing flexibility, design standardization, and pre-qualified alternates. Organizational capability determines how much of that range is used, through signal interpretation, escalation speed, and executive-level supplier engagement. Resilient design therefore needs both structural options and the governance to exercise them before scarce alternate capacity is gone.

**Related Topics**

- Time-to-survive and time-to-recover analysis
- Single-point-of-failure identification in multi-tier networks
- Dual sourcing versus buffer inventory trade-offs
- Design for sourcing and process standardization
- Supplier early-warning and disruption-signal triage
- Escalation governance and crisis management roles
- Sub-tier visibility and facility-level supplier mapping
- Allocation of scarce supplier capacity during shortages
- Business continuity planning and disruption simulation
- Outsourcing and contract manufacturing risk in electronics