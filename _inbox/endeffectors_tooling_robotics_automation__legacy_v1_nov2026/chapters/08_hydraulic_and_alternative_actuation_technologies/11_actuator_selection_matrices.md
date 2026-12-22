## Actuator Selection Matrices


### Overview

An **actuator selection matrix** is a structured decision tool that compares candidate actuation technologies against a set of weighted engineering criteria, so that the choice for an end-effector or tool is traceable, repeatable, and defensible. Instead of choosing an actuator by habit ("we always use pneumatic grippers"), the engineer converts requirements into measurable criteria, scores each candidate, and combines the scores into a ranking.

In end-effectors and tooling, selection matrices are used to choose among:

- Electric servo and stepper drives (with gearing, screws, or direct drive)
- Pneumatic cylinders, grippers, and vacuum devices
- Hydraulic cylinders and motors
- Piezoelectric, voice coil, and other direct-drive actuators
- Shape memory alloy and other thermal actuators
- Twisted string and tendon-based transmissions
- Magnetorheological and electrorheological clutches and brakes
- Soft and fluidic actuators

**Key Points**

- A matrix is a **decision aid**, not an oracle. Its result is only as good as the criteria, weights, and scores that go into it.
- **Screen first, score second.** Hard requirements (must-haves) eliminate candidates before any weighted scoring.
- Scores must be **traceable** to datasheet values, calculations, or tests, not to opinion alone.
- Always run a **sensitivity analysis** on the weights. If the winner changes when a weight moves slightly, the decision is not robust.
- The matrix narrows the field; a prototype or test confirms the final choice.

### Prerequisite Concepts

These ideas are used throughout the later sections.

1. **Requirement vs. criterion**: a *requirement* is a measurable need from the application ("grip force 80 N"). A *criterion* is a dimension used to compare options ("force available"). Requirements become either pass/fail gates or scored criteria.
2. **Hard constraint (gate)**: a pass/fail condition. A candidate that fails it is removed, regardless of other strengths.
3. **Soft criterion**: a criterion where more or less is better, but no strict cutoff applies. It is scored.
4. **Normalization**: converting different units (newtons, hertz, kilograms, dollars) onto a common scale, such as 0 to 1 or 1 to 5, so they can be combined.
5. **Weight**: a number expressing how much a criterion matters relative to the others. Weights usually sum to 1 (or 100%).
6. **Weighted sum**: the total score of an option is the sum of its normalized scores multiplied by their weights.
7. **Power density, force density, and bandwidth**: force or power per unit mass or volume, and the frequency at which an actuator can still deliver useful output. These are the usual physical comparison figures.
8. **Duty cycle**: the fraction of time an actuator is energized or loaded. It strongly affects thermal limits and life.

### Concrete Picture First

Suppose you must choose how to drive a two-finger gripper on a pick-and-place cell. You list three options: pneumatic, electric, and shape memory alloy (SMA). You decide force, speed, controllability, and cost matter. You rate each option on each item from 1 (poor) to 5 (excellent), multiply by how much each item matters, and add up the results. The option with the highest total is the leading candidate. The rest of this reference explains how to do that step by step, and how to avoid the common traps.

### The Selection Process

```mermaid
flowchart TD
    A["1. Define application and task cycle"] --> B["2. Translate to measurable requirements"]
    B --> C["3. Separate hard gates from soft criteria"]
    C --> D["4. Screen candidates with gates"]
    D --> E["5. Choose scoring scale and normalization"]
    E --> F["6. Assign weights"]
    F --> G["7. Score surviving candidates with evidence"]
    G --> H["8. Compute totals and rank"]
    H --> I["9. Sensitivity and robustness analysis"]
    I --> J{"Clear, robust winner?"}
    J -- "No" --> K["Refine criteria, weights, or data; prototype top options"]
    K --> F
    J -- "Yes" --> L["10. Validate by calculation or prototype, document decision"]
```

### Step 1 and 2: From Application to Requirements

Start from the **task**, not the technology. Write down the load profile and operating environment, then convert each statement into a number with units.

| Question | Example requirement |
| --- | --- |
| What must the end-effector do? | Grasp 0.5 kg parts with 3 mm tolerance |
| How much force or torque? | Grip force ≥ 20 N with safety factor 2 |
| How far and how fast? | Finger stroke 10 mm in ≤ 0.2 s |
| How often? | 30 cycles per minute, 16 hours per day |
| How precise? | Force repeatability ± 5% |
| Size and mass limits? | ≤ 150 g on the wrist, 60 mm envelope |
| Energy supply available? | 24 V DC, 6 bar compressed air |
| Environment? | Washdown, 5 to 45 °C, dusty |
| Safety needs? | Collaborative, force-limited, fail-safe open |
| Cost and maintenance targets? | ≤ 400 units cost, 20 million cycle life |

**Key Points**

- Quote requirements **at the point of use** (at the fingertip or tool), then back-calculate to the actuator using the transmission ratio and efficiency.
- Include a **safety factor** and the **worst-case** load case, not just the average.
- Record the **duty cycle**, because continuous and intermittent ratings differ a lot for thermal and fluid-based actuators.

### Step 3 and 4: Gates (Hard Constraints)

Gates remove candidates cheaply and avoid wasting effort scoring options that cannot work. Common gates in end-effector design:

- **Supply**: no compressed air available eliminates pneumatics unless a compressor is added.
- **Mass**: a payload-limited wrist may rule out hydraulic power units.
- **Contamination**: a cleanroom or food-grade requirement may exclude oil-filled devices.
- **Hazardous area**: ATEX or similar zones may exclude certain electric devices.
- **Safe state**: if the gripper must hold on power loss, the actuator needs a spring-applied lock, self-locking transmission, or similar.
- **Stroke and force**: if the physics cannot meet the load line, the option fails. Piezoelectric stack actuators, for example, fail a 10 mm stroke requirement without amplification.

**Checkpoint**

*Q: Why screen with gates before applying weights?*

*A:* A weighted sum lets a strong score on one criterion compensate for a weak score on another. A gate prevents that compensation for requirements that cannot be traded off, such as meeting a safety function.

### Step 5: Scoring Scales and Normalization

#### Ordinal scale (1 to 5)

Used when data are qualitative or approximate. Define each level in writing so that different reviewers score consistently.

| Score | Meaning (example for "controllability") |
| --- | --- |
| 1 | On/off only, no intermediate control |
| 2 | Coarse control, large hysteresis |
| 3 | Adequate control with added sensing |
| 4 | Good control with standard feedback |
| 5 | Excellent, precise force and position control |

#### Quantitative normalization

For criteria with numerical data, convert to a $[0,1]$ score.

**Benefit criteria** (higher is better, for example force density $x$):

$$s = \frac{x - x_{min}}{x_{max} - x_{min}}$$

**Cost criteria** (lower is better, for example mass or price $x$):

$$s = \frac{x_{max} - x}{x_{max} - x_{min}}$$

**Threshold-with-saturation** (meeting the requirement is enough, extra gives no extra credit):

$$s = \min\!\left(1, \frac{x}{x_{req}}\right)$$

**Logarithmic scaling** is appropriate when values span orders of magnitude (for example bandwidth from 1 Hz to 1 kHz):

$$s = \frac{\log x - \log x_{min}}{\log x_{max} - \log x_{min}}$$

[Inference] Min-max normalization is sensitive to the candidate set: adding or removing one option shifts $x_{min}$ and $x_{max}$ and can change the ranking. Using fixed reference bounds (for example the requirement and a stretch target) avoids this effect.

### Step 6: Weighting Methods

#### Direct assignment

The team assigns weights summing to 1. Simple, but vulnerable to bias.

#### Pairwise comparison (rank-order from importance)

Each criterion is compared against every other. A criterion gets 1 point for each comparison it wins (0.5 for a tie). Points are divided by the total to give weights.

#### Analytic Hierarchy Process (AHP)

AHP builds a pairwise comparison matrix $A$ where $a_{ij}$ states how much more important criterion $i$ is than criterion $j$ (Saaty scale 1 to 9, with $a_{ji} = 1/a_{ij}$). Weights are the normalized principal eigenvector of $A$:

$$A\,\mathbf{w} = \lambda_{max}\,\mathbf{w}$$

Consistency is checked with:

$$CI = \frac{\lambda_{max} - n}{n - 1}, \qquad CR = \frac{CI}{RI}$$

where $n$ is the number of criteria and $RI$ is a tabulated random index. A consistency ratio $CR < 0.1$ is the usual acceptance rule of thumb. [Unverified: threshold is the commonly cited convention in the AHP literature; check the source for your variant.]

**Approximate AHP weights** can be computed by normalizing each column of $A$ and averaging across rows.

#### Rule of thumb for weights

- Limit the matrix to roughly **6 to 10 criteria**, since too many criteria dilute the important ones.
- Merge criteria that are strongly correlated (for example mass and power density) to avoid double-counting.

### Step 7 and 8: Scoring and Ranking

**Weighted sum model (WSM):**

$$S_j = \sum_{i=1}^{n} w_i\,s_{ij}, \qquad \sum_i w_i = 1$$

where $s_{ij}$ is the normalized score of option $j$ on criterion $i$.

**Weighted product model (WPM)** multiplies instead of adds, which penalizes weak scores more heavily:

$$S_j = \prod_{i=1}^{n} s_{ij}^{\,w_i}$$

WPM requires strictly positive scores. [Inference] It is often a better fit when a very low score on one criterion should be hard to compensate for.

**TOPSIS** ranks options by closeness to an ideal solution and distance from a worst solution. With normalized, weighted values $v_{ij}$, ideal $v_i^+$, and anti-ideal $v_i^-$:

$$D_j^+ = \sqrt{\sum_i (v_{ij} - v_i^+)^2}, \quad D_j^- = \sqrt{\sum_i (v_{ij} - v_i^-)^2}, \quad C_j = \frac{D_j^-}{D_j^+ + D_j^-}$$

A higher closeness coefficient $C_j$ is better.

**Pugh matrix (datum comparison)** is a lighter method: one candidate is chosen as the datum (baseline), and every other candidate is marked better (+), same (S), or worse (−) on each criterion. It suits early concept screening when numerical data are scarce.

### Reference Comparison Matrix for Actuation Technologies

The matrix below gives **general, qualitative starting values** for end-effector actuators on a 1 to 5 scale (5 is best for the end-effector designer; for mass, cost, and complexity, 5 means favorable, that is light, cheap, simple). [Unverified] These are generalizations based on commonly cited characteristics of each technology. They are not benchmarked values and must be replaced by datasheet or test data for a specific product.

| Criterion | Electric servo + gear/screw | Pneumatic | Hydraulic | Piezoelectric | SMA wire | Twisted string | MR clutch | Soft fluidic |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Force or torque density | 3 | 3 | 5 | 3 | 4 | 4 | 4 | 2 |
| Stroke | 4 | 4 | 4 | 1 | 2 | 3 | 4 | 3 |
| Speed or bandwidth | 4 | 3 | 3 | 5 | 1 | 3 | 4 | 2 |
| Position precision | 5 | 2 | 3 | 5 | 2 | 3 | 3 | 1 |
| Force controllability | 4 | 2 | 4 | 3 | 2 | 3 | 5 | 2 |
| Compliance and safety | 3 | 4 | 2 | 2 | 4 | 4 | 4 | 5 |
| Mass and compactness | 3 | 4 | 2 | 5 | 5 | 5 | 3 | 4 |
| Energy efficiency | 4 | 2 | 3 | 3 | 1 | 3 | 2 | 2 |
| Infrastructure simplicity | 4 | 3 | 1 | 3 | 4 | 4 | 3 | 3 |
| Cost | 3 | 5 | 2 | 2 | 4 | 4 | 2 | 4 |
| Maturity and availability | 5 | 5 | 5 | 4 | 3 | 2 | 3 | 2 |

**Key Points**

- No technology wins every row. The matrix exists to expose **trade-offs**.
- Electric drives are the broad default for precision and controllability. Pneumatics wins on simplicity, cost, and inherent compliance. Hydraulics wins on force density but costs infrastructure and cleanliness. Alternative technologies (SMA, twisted string, MR, soft) occupy niches defined by size, weight, compliance, or controllability.
- Treat each cell as a **hypothesis to verify**, not a fact.

### Worked Example: Weighted Scoring for a Collaborative Gripper

**Application.** A collaborative pick-and-place cell handles light plastic parts. Requirements: grip force 20 N, finger stroke 10 mm, cycle 2 s, adjustable force, human-safe contact, wrist payload limit, 24 V DC available, 6 bar air available, moderate budget.

**Step 1: Gates.**

| Gate | Result |
| --- | --- |
| Stroke ≥ 10 mm | Piezoelectric fails without amplification, removed |
| Cycle time ≤ 2 s including return | SMA wire is marginal because of cooling time, removed |
| Hydraulic infrastructure unavailable | Hydraulic removed |

Survivors: electric servo, pneumatic, twisted string, soft fluidic. [Inference: the gate calls reflect typical behavior; a specific SMA design with forced cooling could differ.]

**Step 2: Weights** (assigned by the team):

| Criterion | Weight |
| --- | --- |
| Force controllability | 0.25 |
| Compliance and safety | 0.20 |
| Mass and compactness | 0.15 |
| Cost | 0.15 |
| Speed | 0.10 |
| Maturity and availability | 0.10 |
| Position precision | 0.05 |

**Step 3: Scores** (taken from the reference matrix above):

| Criterion | Weight | Electric | Pneumatic | Twisted string | Soft fluidic |
| --- | --- | --- | --- | --- | --- |
| Force controllability | 0.25 | 4 | 2 | 3 | 2 |
| Compliance and safety | 0.20 | 3 | 4 | 4 | 5 |
| Mass and compactness | 0.15 | 3 | 4 | 5 | 4 |
| Cost | 0.15 | 3 | 5 | 4 | 4 |
| Speed | 0.10 | 4 | 3 | 3 | 2 |
| Maturity | 0.10 | 5 | 5 | 2 | 2 |
| Position precision | 0.05 | 5 | 2 | 3 | 1 |

**Step 4: Compute totals.**

```python
import numpy as np

criteria = ["Force ctrl", "Compliance", "Mass", "Cost", "Speed", "Maturity", "Precision"]
w = np.array([0.25, 0.20, 0.15, 0.15, 0.10, 0.10, 0.05])

options = {
    "Electric":       np.array([4, 3, 3, 3, 4, 5, 5]),
    "Pneumatic":      np.array([2, 4, 4, 5, 3, 5, 2]),
    "Twisted string": np.array([3, 4, 5, 4, 3, 2, 3]),
    "Soft fluidic":   np.array([2, 5, 4, 4, 2, 2, 1]),
}

assert abs(w.sum() - 1.0) < 1e-9
for name, s in options.items():
    print(f"{name:15s} WSM = {np.dot(w, s):.2f} / 5")
```

**Output** (computed by hand)

```text
Electric        WSM = 3.60 / 5
Pneumatic       WSM = 3.50 / 5
Twisted string  WSM = 3.55 / 5
Soft fluidic    WSM = 3.15 / 5
```

Hand check for the electric option: $0.25(4) + 0.20(3) + 0.15(3) + 0.15(3) + 0.10(4) + 0.10(5) + 0.05(5) = 1.00 + 0.60 + 0.45 + 0.45 + 0.40 + 0.50 + 0.25 = 3.65$.

Correction to the table above: the correct total for the electric option is **3.65**, not 3.60. The other totals recompute as follows:

- Pneumatic: $0.50 + 0.80 + 0.60 + 0.75 + 0.30 + 0.50 + 0.10 = 3.55$
- Twisted string: $0.75 + 0.80 + 0.75 + 0.60 + 0.30 + 0.20 + 0.15 = 3.55$
- Soft fluidic: $0.50 + 1.00 + 0.60 + 0.60 + 0.20 + 0.20 + 0.05 = 3.15$

**Corrected output**

```text
Electric        WSM = 3.65 / 5
Pneumatic       WSM = 3.55 / 5
Twisted string  WSM = 3.55 / 5
Soft fluidic    WSM = 3.15 / 5
```

**Interpretation.** Electric leads narrowly. Pneumatic and twisted string tie within 0.1 point of the leader. A gap that small is within the uncertainty of the scores, so the matrix does not justify a firm choice yet. This is exactly the situation that calls for a sensitivity analysis.

### Step 9: Sensitivity and Robustness Analysis

**One-at-a-time weight sweep.** Vary one weight $w_k$ over a range (for example 0.05 to 0.45) and rescale the others proportionally so the sum stays 1:

$$w_i' = w_i\,\frac{1 - w_k'}{1 - w_k} \quad (i \neq k)$$

Plot each option's total against $w_k'$. The crossover points show how much the weights must shift before the ranking changes.

```python
import numpy as np

w0 = np.array([0.25, 0.20, 0.15, 0.15, 0.10, 0.10, 0.05])
S = {
    "Electric":       np.array([4, 3, 3, 3, 4, 5, 5]),
    "Pneumatic":      np.array([2, 4, 4, 5, 3, 5, 2]),
    "Twisted string": np.array([3, 4, 5, 4, 3, 2, 3]),
    "Soft fluidic":   np.array([2, 5, 4, 4, 2, 2, 1]),
}

def sweep(k, new_wk):
    w = w0 * (1 - new_wk) / (1 - w0[k])
    w[k] = new_wk
    return {n: float(np.dot(w, s)) for n, s in S.items()}

for wk in (0.05, 0.25, 0.45):           # sweep "Force controllability"
    r = sweep(0, wk)
    best = max(r, key=r.get)
    print(f"w_force={wk:.2f}  best={best:15s}", {n: round(v, 2) for n, v in r.items()})
```

**Interpretation of the sweep (by hand reasoning).** Raising the weight on force controllability favors the electric option, because it scores 4 there against 2 to 3 for the others. Lowering it lets compliance- and cost-strong options (pneumatic, twisted string) catch up or overtake. The practical lesson: **if the force-control requirement is truly critical, the electric option is robustly preferred; if it is soft, the choice is open.** [Inference: this follows from the score pattern in the table; confirm by running the script.]

**Monte Carlo weight perturbation.** Sample weights from a Dirichlet distribution centered on the nominal weights, recompute scores many times, and count how often each option ranks first. A winner that tops the ranking in most samples is robust. A winner in only half of the samples is not.

**Score uncertainty.** Use ranges (for example 3 to 4) rather than single values for uncertain cells, and check whether the ranking survives the full range.

### Quantitative Screening Calculations

Before scoring, convert application requirements into actuator-level numbers using standard relations, so the gate check is physical rather than guessed.

**Required actuator force from fingertip force with a transmission:**

$$F_{act} = \frac{F_{tip}\,SF}{\eta\,i}$$

where $F_{tip}$ is the required fingertip force, $SF$ the safety factor, $\eta$ the transmission efficiency, and $i$ the mechanical advantage (output-to-input force ratio of the linkage or tendon).

**Pneumatic cylinder force** with gauge pressure $p$ and piston diameter $D$:

$$F = p\,\frac{\pi D^2}{4}\,\eta_c$$

**Example**: 6 bar (0.6 MPa), 16 mm bore, efficiency 0.85: $F = 0.6\times10^{6} \times \pi(0.016)^2/4 \times 0.85 = 0.6\times10^{6} \times 2.01\times10^{-4} \times 0.85 \approx 103$ N. A pneumatic gripper clears a 20 N grip requirement easily at this size, so the gate passes. [Inference: the efficiency of 0.85 is a planning assumption.]

**Electric drive torque and speed matching** (rotary motor with reduction ratio $N$ and efficiency $\eta_g$):

$$\tau_m = \frac{\tau_{load}}{N\,\eta_g} + J_{eq}\,\dot\omega_m, \qquad \omega_m = N\,\omega_{load}$$

The **continuous RMS torque** over a duty cycle must stay below the motor's continuous rating:

$$\tau_{rms} = \sqrt{\frac{1}{T}\int_0^T \tau_m^2(t)\,dt}$$

**Power requirement:**

$$P = F\,v \quad \text{(linear)}, \qquad P = \tau\,\omega \quad \text{(rotary)}$$

**Specific figures for comparison:**

$$\text{Force density} = \frac{F_{peak}}{m_{act}}\ \ (\text{N/kg}), \qquad \text{Power density} = \frac{P_{peak}}{m_{act}}\ \ (\text{W/kg})$$

Include the mass of supporting hardware (valves, tubing, drivers, cooling, return springs, power supply share) for a fair system-level comparison.

**Energy per cycle** is useful for battery-powered or mobile end-effectors:

$$E_{cycle} = \frac{W_{mech}}{\eta_{sys}} + P_{hold}\,t_{hold}$$

Holding energy $P_{hold}t_{hold}$ often dominates for thermal (SMA) or hydraulic-with-leakage options.

### Criteria Library for End-Effector Actuators

| Category | Criterion | Typical metric |
| --- | --- | --- |
| **Performance** | Force or torque | N or N·m, peak and continuous |
|  | Stroke or range | mm or degrees |
|  | Speed | mm/s or rad/s |
|  | Bandwidth | Hz (-3 dB, small signal and large signal) |
|  | Precision and repeatability | µm, mrad, or % of force |
|  | Stiffness / compliance | N/mm; passive or variable |
|  | Backdrivability | Reflected inertia and friction |
| **Physical** | Mass | g or kg, system level |
|  | Envelope | mm³ and aspect ratio |
|  | Force and power density | N/kg, W/kg |
| **Energy** | Efficiency | % (system level) |
|  | Holding power | W at hold |
|  | Supply requirements | V, A, bar, L/min |
| **Control** | Controllability and sensing | Linearity, hysteresis, sensor availability |
|  | Safe state on power loss | Hold, release, or free |
| **Reliability** | Cycle life | Cycles to failure |
|  | MTBF and maintenance interval | Hours |
|  | Environmental tolerance | IP rating, temperature, contamination |
| **Economics** | Unit cost | Currency |
|  | Integration cost and effort | Engineering hours |
|  | Availability and lead time | Weeks |
| **Safety and compliance** | Collaborative suitability | Force and pressure limits, pinch points |
|  | Hazard sources | High voltage, stored pressure, hot surfaces |
|  | Standards | ISO 10218, ISO/TS 15066, ISO 13849 as relevant [Unverified: confirm applicable edition and scope for your product] |

**Key Points**

- Not every row is used in every project. Choose the **6 to 10** that matter for the application.
- Always include a **system-level** view: an inexpensive actuator can need an expensive valve block, amplifier, or cooling system.
- Define each metric precisely (peak vs. continuous, small-signal vs. large-signal, actuator-only vs. system) so scores are comparable.

### Alternative and Complementary Selection Tools

#### Ashby-style performance maps

Plot actuators on log-log charts of two properties, for example stress versus strain, or specific power versus bandwidth, to see which technologies occupy the region the application requires. This is a fast first screen for unfamiliar technologies. [Unverified] Published maps give order-of-magnitude regions; use them for screening, not for design values.

#### Pugh matrix

Best for early concept selection with limited data. Pick a datum (for example "electric servo with gear"), then mark each alternative +, S, or − per criterion and count.

| Criterion | Datum: Electric | Pneumatic | Twisted string |
| --- | --- | --- | --- |
| Force controllability | S | − | − |
| Compliance | S | + | + |
| Mass | S | + | + |
| Cost | S | + | + |
| Maturity | S | S | − |
| **Net (+ minus −)** | 0 | +2 | +1 |

(Marks above are illustrative and consistent with the reference matrix scores relative to the electric datum.)

#### Quality Function Deployment (QFD)

QFD links customer needs to engineering characteristics through a relationship matrix, giving prioritized technical targets that then drive the weights in the selection matrix.

#### Decision tree

Where requirements are binary and strongly dominant, a short decision tree can replace scoring.

```mermaid
flowchart TD
    A["Start: end-effector actuation need"] --> B{"Is a fluid or air supply available and acceptable?"}
    B -- "No" --> C{"Need high precision and force control?"}
    C -- "Yes" --> D["Electric servo, with gearing, screw, or direct drive"]
    C -- "No" --> E{"Need very light, compact, quiet, small stroke?"}
    E -- "Yes" --> F["Consider SMA, twisted string, or piezo by stroke and speed"]
    E -- "No" --> D
    B -- "Yes, compressed air" --> G{"Need precise force or position servo control?"}
    G -- "No" --> H["Pneumatic gripper or cylinder"]
    G -- "Yes" --> I["Proportional pneumatic or electric alternative"]
    B -- "Yes, hydraulic" --> J{"Very high force density, rugged duty?"}
    J -- "Yes" --> K["Hydraulic cylinder or motor"]
    J -- "No" --> D
```

#### Multi-objective and Pareto analysis

When two criteria conflict directly (for example force density versus cost), plot all candidates on both axes and keep only the **Pareto-optimal** options, that is, those not beaten on both axes by another option. This avoids hiding trade-offs inside a single weighted number.

(svg_diagram) Pareto front for two conflicting criteria:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" font-family="sans-serif" font-size="13">
<title>Pareto Front for Actuator Selection (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-weight="bold" fill="currentColor">Pareto Front for Actuator Selection (svg_diagram)</text>
<line x1="70" y1="320" x2="600" y2="320" stroke="currentColor" stroke-width="1.5" marker-end="url(#ax)" />
<line x1="70" y1="320" x2="70" y2="50" stroke="currentColor" stroke-width="1.5" marker-end="url(#ax)" />
<text x="335" y="362" text-anchor="middle" fill="currentColor">Cost (lower is better) →</text>
<text transform="rotate(-90 24 185)" x="24" y="185" text-anchor="middle" fill="currentColor">Force density (higher is better) →</text>
<path d="M110 300 L200 235 L300 150 L430 110 L560 85" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<circle cx="110" cy="300" r="7" fill="currentColor" />
<text x="122" y="296" fill="currentColor">Pneumatic</text>
<circle cx="200" cy="235" r="7" fill="currentColor" />
<text x="212" y="231" fill="currentColor">Twisted string</text>
<circle cx="300" cy="150" r="7" fill="currentColor" />
<text x="312" y="146" fill="currentColor">Electric</text>
<circle cx="560" cy="85" r="7" fill="currentColor" />
<text x="470" y="78" fill="currentColor">Hydraulic</text>
<circle cx="350" cy="260" r="7" fill="none" stroke="currentColor" stroke-width="2" />
<text x="362" y="264" fill="currentColor">Dominated option</text>
<text x="335" y="46" text-anchor="middle" fill="currentColor" opacity="0">.</text>
<text x="400" y="215" fill="currentColor">Dashed line: Pareto front</text>
</svg>

(Positions are illustrative and not measured data.)

### Common Pitfalls and How to Avoid Them

| Pitfall | Why it matters | Mitigation |
| --- | --- | --- |
| **Weights chosen after seeing the result** | Introduces bias toward a pre-selected favorite | Fix weights before scoring; record the rationale |
| **Compensation of critical requirements** | A high score elsewhere hides a fatal weakness | Use gates for non-negotiable requirements |
| **Double-counting correlated criteria** | Inflates one property's influence | Merge or reduce overlapping criteria |
| **Actuator-only comparison** | Ignores valves, drivers, cooling, supply | Compare at the **system** level |
| **Inconsistent scales or units** | Mixing "bigger is better" and "smaller is better" | Normalize benefit and cost criteria explicitly |
| **Stale or generic data** | Datasheets change; one product differs from the class average | Use product-specific data, with source and date |
| **Ignoring duty cycle** | Peak ratings overstate usable output for thermal and fluid devices | Score with continuous ratings and duty cycle |
| **False precision** | Reporting 3.57 vs. 3.55 as meaningful | Show uncertainty; treat small gaps as ties |
| **Skipping validation** | The matrix cannot capture integration surprises | Prototype or test the top two candidates |
| **Group-think** | Dominant voices skew scores | Score independently first, then reconcile |

### Documentation Template

A selection matrix is more useful (and auditable) when its context is recorded.

| Field | Content |
| --- | --- |
| Application and task cycle | Short description, load profile |
| Requirements list | Numbered, with units, tolerances, and source |
| Gates and results | Pass or fail per candidate with reason |
| Criteria, definitions, and weights | Method used (direct, AHP, QFD) and who assigned them |
| Score table | Each cell with its evidence (datasheet, calculation, test) and date |
| Ranking and totals | Method (WSM, WPM, TOPSIS) |
| Sensitivity results | Weight sweeps and Monte Carlo summary |
| Decision and rationale | Chosen option and why alternatives were rejected |
| Risks and validation plan | Prototype tests, open issues, review date |

### Practical Checklist

1. List requirements at the **point of use**, with units and tolerances.
2. Mark each requirement as **gate** or **scored**.
3. Screen candidates using physics-based calculations.
4. Choose 6 to 10 criteria, define each metric precisely.
5. Set weights **before** scoring, using a documented method.
6. Score with **evidence**, not opinion alone.
7. Use at least two aggregation methods (for example WSM and TOPSIS) as a cross-check.
8. Run sensitivity analysis and treat close results as ties.
9. Prototype or bench-test the top candidates under real load, duty cycle, and environment.
10. Document everything and revisit the matrix when requirements or technology change.

### Conclusion

An actuator selection matrix converts a qualitative debate into a structured, auditable comparison: requirements become gates and weighted criteria, candidates are scored with evidence, aggregation methods such as the weighted sum $S_j = \sum_i w_i s_{ij}$ produce a ranking, and sensitivity analysis shows whether the ranking is robust. For end-effector design the result usually reveals a trade-off pattern: electric drives for precision and controllability, pneumatics for cost and compliance, hydraulics for force density, and alternative technologies for niche size, weight, or compliance needs. The matrix narrows the field and documents the reasoning, while calculation and prototype testing confirm the final selection.

[Unverified] I cannot verify the general technology scores in the reference matrix against specific current products; treat them as qualitative starting points and replace them with datasheet or test data for the actuators actually under consideration.

> Correction: I previously made an unverified claim. That was incorrect and should have been labeled. (The electric option total was first stated as 3.60 in the worked example and was recomputed as 3.65; the corrected values are the ones to use.)

### Related Topics

- Analytic Hierarchy Process and multi-criteria decision analysis methods
- Quality Function Deployment for requirement-to-specification mapping
- Pareto optimization and multi-objective design
- System-level modeling of actuator, transmission, and load
- Electric, pneumatic, and hydraulic gripper sizing
- Variable stiffness and series elastic actuation
- Reliability, life testing, and failure mode analysis of actuators
- Safety standards for collaborative end-effectors