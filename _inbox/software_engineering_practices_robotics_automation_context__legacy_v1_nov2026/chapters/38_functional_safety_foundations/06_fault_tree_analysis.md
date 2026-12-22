## Fault Tree Analysis

Fault Tree Analysis (FTA) is a top-down, deductive technique. It starts from one undesired system-level outcome, the **top event**, and works backward through Boolean logic to find every combination of lower-level faults that could cause it. FTA is standardized in IEC 61025 and is a recognized safety-analysis technique in IEC 61508 (general functional safety) and ISO 26262 (automotive). Always check the edition your project is bound to. It was created at Bell Labs in 1962 (H. A. Watson) for the Minuteman launch control system, was developed further at Boeing, and was documented in the NRC *Fault Tree Handbook* (NUREG-0492, 1981).

In robotics and automation, FTA answers questions such as:

- Which combinations of sensor, controller, actuator, power, and software faults let an autonomous mobile robot (AMR) strike a person?
- Is there a single fault that can cause the hazard?
- Does the architecture meet its quantitative safety target?
- Which component should be improved first?

### Prerequisites

Each prerequisite is paired with a robotics example. If one feels unfamiliar, work through it before moving on, because the later sections assume it.

#### Fault, error, failure, hazard

- **Fault**: an abnormal condition in a component (a cracked solder joint, a software defect).
- **Error**: a deviation of an internal state from the correct value (a wrong distance reading).
- **Failure**: the component or system no longer delivers its required function (the robot does not stop).
- **Hazard**: a potential source of harm (a moving AMR near a person).

A fault may lead to an error, and an error may lead to a failure. FTA traces from a failure back to the faults that could produce it.

#### Boolean logic

A basic event is either occurring (true) or not (false). Two operations are enough to start:

- **OR**: the output is true if at least one input is true. Example: "robot loses localization" occurs if the LiDAR fails OR the wheel encoder fails, when either alone is sufficient.
- **AND**: the output is true only if all inputs are true. Example: "both redundant brakes fail" requires brake 1 failed AND brake 2 failed.

In Boolean algebra notation, $\cdot$ means AND and $+$ means OR.

#### Probability basics

For independent events $A$ and $B$ (one occurring does not change the chance of the other):

$$P(A \text{ AND } B) = P(A)\,P(B)$$



$$P(A \text{ OR } B) = P(A) + P(B) - P(A)\,P(B)$$

For many inputs, the OR probability is $1-\prod_i (1-p_i)$.

#### Failure rate and probability

A constant failure rate $\lambda$ (failures per hour) over an exposure time $t$ gives:

$$Q(t) = 1 - e^{-\lambda t} \approx \lambda t \quad \text{when } \lambda t \ll 1$$

Every basic event probability in a fault tree must have a stated basis, such as per demand, per mission, or per hour. Mixing bases is a common error.

**Checkpoint 1**

1. Sensor A fails with probability 0.02 and sensor B with 0.05, independently. What is the probability that both fail?
2. Using the same sensors, what is the probability that at least one fails?

*Answers:* (1) $0.02 \times 0.05 = 0.001$. (2) $1 - (0.98)(0.95) = 0.069$.

We need Boolean logic and probability first because a fault tree is a Boolean formula whose inputs are probabilities. Without both, the gate rules below are only symbols.

### Position Among Safety Analysis Methods

| Method | Direction | Starting point | Typical question |
| --- | --- | --- | --- |
| FTA | Top-down, deductive | One undesired top event | What combinations of faults cause this? |
| FMEA | Bottom-up, inductive | One component failure mode | What does this failure lead to? |
| Event Tree Analysis (ETA) | Forward, inductive | An initiating event | What outcomes follow, given the safeguards? |
| HAZOP | Guideword-based review | Process or design intent deviations | What can deviate and with what effect? |
| STPA | Control-structure based | Unsafe control actions | Which control flaws could cause losses? |
| Reliability Block Diagram | Success-oriented | System function | Which paths keep the system working? |

A fault tree is the failure-oriented dual of a success-oriented diagram. FTA and FMEA complement each other: FMEA provides the component failure modes that become basic events, and FTA shows which combinations matter at system level.

### Where FTA Fits in the Safety Lifecycle

1. **Hazard analysis and risk assessment** identifies hazards and sets safety goals or target integrity levels.
2. **FTA** takes the violation of a safety goal as a top event. It identifies the contributing faults and exposes single points of failure.
3. **Safety requirements** such as redundancy, diagnostics, monitoring, and watchdogs are derived from the cut sets.
4. **Quantitative verification** compares the computed top event probability or frequency with the target.
5. **Maintenance of the analysis** repeats the analysis whenever the design changes.

IEC 61508 continuous-mode targets, expressed as average frequency of dangerous failure per hour (PFH), are listed below. Verify them against your edition.

| SIL | PFH (per hour) |
| --- | --- |
| 1 | $10^{-6}$ to $<10^{-5}$ |
| 2 | $10^{-7}$ to $<10^{-6}$ |
| 3 | $10^{-8}$ to $<10^{-7}$ |
| 4 | $10^{-9}$ to $<10^{-8}$ |

In ISO 26262, the target for random hardware failures at the highest integrity level (ASIL D) is commonly expressed as below $10^{-8}$ per hour.

### Notation

The symbols below are drawn after IEC 61025 conventions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 350" width="720" height="350" font-family="sans-serif" font-size="13" fill="none" stroke="currentColor" stroke-width="2">

<title>Fault Tree Symbols (svg_diagram)</title>

<g fill="currentColor" stroke="none" text-anchor="middle">

<text x="360" y="26" font-size="16" font-weight="bold">Fault Tree Symbols (svg_diagram)</text>

</g>



<path d="M60 140 L60 100 A30 30 0 0 1 120 100 L120 140 Z" />

<line x1="90" y1="70" x2="90" y2="50" />

<line x1="75" y1="140" x2="75" y2="165" />

<line x1="105" y1="140" x2="105" y2="165" />



<path d="M220 140 Q250 120 280 140 Q280 95 250 65 Q220 95 220 140 Z" />

<line x1="250" y1="65" x2="250" y2="50" />

<line x1="235" y1="133" x2="235" y2="165" />

<line x1="265" y1="133" x2="265" y2="165" />



<g transform="translate(160,0)">

<path d="M220 140 Q250 120 280 140 Q280 95 250 65 Q220 95 220 140 Z" />

<line x1="250" y1="65" x2="250" y2="50" />

<line x1="235" y1="133" x2="235" y2="165" />

<line x1="265" y1="133" x2="265" y2="165" />

</g>



<path d="M545 140 L595 140 L570 85 Z" />

<line x1="570" y1="85" x2="570" y2="65" />



<rect x="40" y="240" width="100" height="50" />

<circle cx="250" cy="265" r="25" />

<path d="M410 235 L440 265 L410 295 L380 265 Z" />

<polygon points="545,292 545,262 570,240 595,262 595,292" />

<g fill="currentColor" stroke="none" text-anchor="middle">

<text x="90" y="124">AND</text>

<text x="250" y="112">OR</text>

<text x="410" y="112">k/n</text>

<text x="570" y="132">T</text>

<text x="90" y="192">AND gate</text>

<text x="250" y="192">OR gate</text>

<text x="410" y="192">k-of-n voting gate</text>

<text x="570" y="192">Transfer</text>

<text x="90" y="322">Intermediate event</text>

<text x="250" y="322">Basic event</text>

<text x="410" y="322">Undeveloped event</text>

<text x="570" y="322">House event</text>

</g>

</svg>

#### Gates

| Gate | Output occurs when | Notes |
| --- | --- | --- |
| AND | All inputs occur | Models redundancy or protection layers. |
| OR | At least one input occurs | Models single-fault paths. |
| k-of-n (voting) | At least $k$ of $n$ inputs occur | Models voted redundancy, such as 2-of-3 sensors failing. |
| XOR | Exactly one input occurs | Rarely used, and it makes the tree non-coherent. |
| Priority AND | All inputs occur in a specified order | A dynamic gate. Sequence matters. |
| INHIBIT | The input occurs and a conditioning event holds | Equivalent to AND with a condition. |
| NOT | The input does not occur | Makes the tree non-coherent. Use sparingly, because many algorithms assume coherence. |
| Transfer | Links to a subtree drawn elsewhere | Keeps large trees readable. |

#### Events

| Event | Meaning |
| --- | --- |
| Top event | The single undesired outcome at the root. |
| Intermediate event | A fault event produced by a gate. It is described in a rectangle. |
| Basic event | An initiating fault that is not developed further and has probability data. |
| Undeveloped event | A fault not analyzed further because it is insignificant or lacks information. |
| House event | An event assumed to be true or false by configuration, such as "maintenance mode active". |
| Conditioning event | A condition attached to an INHIBIT or priority gate. |

### Rules for Constructing a Fault Tree

#### Define the scope first

Before drawing, write down:

- **The top event**, stated precisely: *what* happens, *under what conditions*, and *in which mode*.
- **System boundary**: which hardware, software, and environment elements are inside the analysis.
- **Assumptions**: initial conditions, operating mode, and which fault types are excluded.
- **The basis for probabilities**: per demand, per hour, or per mission.

A vague top event produces a vague tree.

| Poor | Good |
| --- | --- |
| "Robot hits something" | "AMR fails to stop before contact with a person in its path, given the person enters the detection range while the AMR travels at nominal speed" |

#### Construction rules

1. **Immediate cause principle.** Each gate's inputs must be the immediate, necessary, and sufficient causes of the event above it. Do not skip levels.
2. **Complete-the-gate rule.** Define every input of a gate before moving to the next gate.
3. **No gate-to-gate connections.** Every gate output is described by a named event, so the tree reads as event, gate, event.
4. **No miracles.** Do not assume a safeguard prevents the fault unless the safeguard is modeled as an input.
5. **State-of-component versus state-of-system.** If the event is a component fault, classify it:
   - **Primary fault**: the component fails within its design envelope (for example, a motor driver MOSFET short-circuits).
   - **Secondary fault**: the component fails because of stress beyond its envelope (for example, the driver overheats from excessive current).
   - **Command fault**: the component works correctly but receives a wrong or mistimed command (for example, a stale non-zero velocity command is held after communication loss).
6. **Consistent naming.** Phrase events as "component, failure mode, condition". For example, "Safety LiDAR does not detect a person in the protective field".
7. **Stop at the resolution limit.** Stop at basic events that have data, or mark them undeveloped.

#### Robotics-specific modeling guidance

- **Software faults are systematic.** They are built in by design or implementation mistakes rather than occurring randomly with a rate. IEC 61508 and ISO 26262 treat systematic faults through development process rigor, with random hardware failures handled by quantification. A common practice is to represent software events as basic events that carry a required integrity level and are excluded from numerical probability.
- **Perception based on machine learning.** [Unverified] There is no universally accepted method for assigning a failure probability to a learned perception component. Practitioners often use measured miss rates on defined datasets, with operating conditions treated as conditioning events, and the statistical validity depends on dataset representativeness.
- **Timing faults.** Message latency, stale data, and scheduling overruns are typically command faults. Model them explicitly, and model the watchdog or timeout that should catch them.
- **Latent faults.** Faults in protection functions may go unnoticed until a demand. Their unavailability depends on the diagnostic coverage and the proof-test interval.

**Checkpoint 2**

1. Is "Motor failure" an acceptable intermediate event below "AMR does not stop"? Why or why not?
2. Classify: "Controller keeps sending 0.8 m/s after the network cable is unplugged."

*Answers:* (1) No. It is too vague, because it does not say which failure mode (still driven, not braked, or not decelerating) causes the event. (2) A command fault: the actuator obeys a command that should not exist.

### Worked Example: AMR Fails to Stop for a Person

**Top event (TE):** The AMR fails to stop before contact with a person in its path. This is conditional on a demand, meaning a person enters the detection range during travel.

**Architecture assumed:**

- Channel A: a safety LiDAR.
- Channel B: a safety 3D camera, assumed independent of channel A.
- A safety controller evaluates both channels against a speed-dependent protective field.
- Two independent Safe Torque Off (STO) channels remove motor torque on a stop command.
- A mechanical or regenerative braking function brings the AMR to rest.

```mermaid
flowchart TD
    TE["TE: AMR fails to stop before contact with person"] --> GA{{"OR"}}
    GA --> I1["I1: Person not detected in time"]
    GA --> I2["I2: Stop not achieved after detection"]
    I1 --> GB{{"OR"}}
    GB --> I3["I3: Both detection channels miss person"]
    GB --> E5(("E5"))
    I3 --> GC{{"AND"}}
    GC --> I4["I4: Channel A misses person"]
    GC --> I5["I5: Channel B misses person"]
    I4 --> GD{{"OR"}}
    GD --> E1(("E1"))
    GD --> E2(("E2"))
    I5 --> GE{{"OR"}}
    GE --> E3(("E3"))
    GE --> E4(("E4"))
    I2 --> GF{{"OR"}}
    GF --> E6(("E6"))
    GF --> I6["I6: Both STO paths fail"]
    GF --> E9(("E9"))
    I6 --> GG{{"AND"}}
    GG --> E7(("E7"))
    GG --> E8(("E8"))
```

**Basic events.** The probabilities below are illustrative per-demand assumptions for teaching purposes, not manufacturer data.

| ID | Basic event | $p$ |
| --- | --- | --- |
| E1 | Safety LiDAR dangerous undetected internal fault | $10^{-4}$ |
| E2 | Person in LiDAR blind spot or occluded by payload | $10^{-2}$ |
| E3 | Safety 3D camera dangerous undetected internal fault | $5\times10^{-4}$ |
| E4 | Camera misses person (lighting, pose, clutter) | $2\times10^{-2}$ |
| E5 | Protective field configured too small for current speed | $10^{-3}$ |
| E6 | Safety controller dangerous undetected failure | $10^{-5}$ |
| E7 | STO channel 1 fails to remove torque | $10^{-4}$ |
| E8 | STO channel 2 fails to remove torque | $10^{-4}$ |
| E9 | Brake or traction degradation makes stopping distance exceed field depth | $10^{-3}$ |

### Qualitative Analysis

#### Cut sets

A **cut set** is a set of basic events that together cause the top event. A **minimal cut set (MCS)** is a cut set from which no event can be removed without the top event no longer occurring. The **order** of a cut set is the number of events in it.

- **Order 1** cut sets are *single-point failures*. One fault alone causes the top event.
- Higher-order cut sets indicate redundancy, because more faults must coincide.

#### Boolean laws used for minimization

$$A \cdot A = A \qquad A + A = A$$



$$A + A\cdot B = A \qquad \text{(absorption)}$$



$$A \cdot (B + C) = A\cdot B + A\cdot C \qquad \text{(distribution)}$$

Absorption is the key step. If $\{A\}$ and $\{A,B\}$ are both found, $\{A,B\}$ is discarded because it is not minimal.

#### MOCUS (top-down expansion)

MOCUS (Method of Obtaining Cut Sets) starts at the top and repeatedly replaces gates:

- An **OR** gate splits a row into separate rows, one per input.
- An **AND** gate replaces the gate in a row with all its inputs.
- Continue until every row has only basic events, then apply absorption.

**Example (AMR tree):**

| Step | Rows |
| --- | --- |
| Start | [TE] |
| TE = I1 OR I2 | [I1], [I2] |
| I1 = I3 OR E5 | [I3], [E5], [I2] |
| I3 = I4 AND I5 | [I4, I5], [E5], [I2] |
| I4 = E1 OR E2 | [E1, I5], [E2, I5], [E5], [I2] |
| I5 = E3 OR E4 | [E1,E3], [E1,E4], [E2,E3], [E2,E4], [E5], [I2] |
| I2 = E6 OR I6 OR E9 | ..., [E6], [I6], [E9] |
| I6 = E7 AND E8 | ..., [E7, E8] |

**Result:** 8 minimal cut sets, none a superset of another.

- Order 1: {E5}, {E6}, {E9}
- Order 2: {E1,E3}, {E1,E4}, {E2,E3}, {E2,E4}, {E7,E8}

**Interpretation:** the three single-point failures are the first items to challenge in a design review. Safety standards expect that dangerous single faults are either excluded with justification or covered by a safety mechanism.

**Checkpoint 3**

Given the cut sets {A}, {A,B}, {B,C}, {B,C,D}, which are minimal?

*Answer:* {A} and {B,C}. {A,B} is absorbed by {A}, and {B,C,D} is absorbed by {B,C}.

### Quantitative Analysis

#### Gate formulas, assuming independent basic events

$$P_{AND} = \prod_i p_i \qquad P_{OR} = 1 - \prod_i (1-p_i)$$

#### Top event from minimal cut sets

With $C_1,\dots,C_m$ the minimal cut sets and $P(C_j)=\prod_{i \in C_j} p_i$:

- **Rare-event approximation** (an upper bound, accurate when probabilities are small):

$$P(TE) \approx \sum_{j=1}^{m} P(C_j)$$

- **Min cut upper bound** (tighter, valid for coherent trees with independent events):

$$P(TE) \le 1 - \prod_{j=1}^{m}\bigl(1 - P(C_j)\bigr)$$

- **Exact** values come from inclusion-exclusion over cut sets, Shannon decomposition, or Binary Decision Diagrams (BDDs). BDDs are the usual method in industrial tools for large trees.

#### Basic event models

| Situation | Model |
| --- | --- |
| Per-demand probability | A fixed $q$ taken from data or testing |
| Running failure with exposure time $t$ | $Q(t)=1-e^{-\lambda t}\approx\lambda t$ |
| Latent fault with proof-test interval $T$ | Average unavailability $\bar{Q}\approx\lambda_{DU}\,T/2$ |
| Order-2 cut set $\{A,B\}$, frequency form | $w\approx\lambda_A Q_B+\lambda_B Q_A$ |

Here $\lambda_{DU}$ is the dangerous undetected failure rate. The latent-fault and frequency formulas are standard approximations, valid only for small $\lambda T$ and independent events.

#### Numerical results for the AMR tree

| Minimal cut set | Order | $P(C)$ |
| --- | --- | --- |
| {E5} | 1 | $1.0\times10^{-3}$ |
| {E9} | 1 | $1.0\times10^{-3}$ |
| {E6} | 1 | $1.0\times10^{-5}$ |
| {E2,E4} | 2 | $2.0\times10^{-4}$ |
| {E2,E3} | 2 | $5.0\times10^{-6}$ |
| {E1,E4} | 2 | $2.0\times10^{-6}$ |
| {E1,E3} | 2 | $5.0\times10^{-8}$ |
| {E7,E8} | 2 | $1.0\times10^{-8}$ |

| Method | $P(TE)$ |
| --- | --- |
| Exact (all basic event states enumerated) | $2.2155\times10^{-3}$ |
| Min cut upper bound | $2.2156\times10^{-3}$ |
| Rare-event approximation | $2.2171\times10^{-3}$ |

The three methods agree to about three significant figures here because all probabilities are small. Single-point failures contribute about $2.01\times10^{-3}$, roughly 91% of the total, even though two of the three events are less likely than the sensor-miss events individually. Two-event coincidences are far less likely than single faults of the same magnitude.

The per-demand probability is not directly comparable to a PFH target. Convert it by multiplying by the demand rate (how often a person enters the detection range per hour), or perform the analysis in frequency terms.

### Importance Measures

Importance measures rank basic events by their contribution to the top event.

- **Birnbaum importance**: sensitivity of the top event to event $i$. For coherent trees with independent events it equals $\partial P(TE)/\partial q_i$.

$$I_B(i) = P(TE \mid q_i = 1) - P(TE \mid q_i = 0)$$

- **Fussell-Vesely (FV)**: the fraction of the top event probability contributed by cut sets containing event $i$, computed here from minimal cut sets:

$$FV_i = \frac{\sum_{C \ni i} P(C)}{\sum_{C} P(C)}$$

- **Risk Achievement Worth (RAW)**: $P(TE \mid q_i=1)/P(TE)$. It shows how much worse the system becomes if event $i$ is certain.
- **Risk Reduction Worth (RRW)**: $P(TE)/P(TE \mid q_i=0)$. It shows how much better the system becomes if event $i$ is eliminated.

**Fussell-Vesely values for the AMR tree** (from minimal cut sets, rare-event total):

| Event | $FV$ |
| --- | --- |
| E5 | 0.451 |
| E9 | 0.451 |
| E2 | 0.092 |
| E4 | 0.091 |
| E6 | 0.005 |
| E3 | 0.002 |
| E1 | 0.001 |
| E7, E8 | ≈ 0.000 |

E5 and E9 dominate. The STO path (E7, E8) looks negligible only because the tree assumes the two channels fail independently. The next section shows why that assumption deserves scrutiny.

### Repeated Events and Common Cause Failures

#### Repeated events

When the same basic event appears in several branches, multiplying gate outputs independently gives a wrong answer. Working with minimal cut sets handles it correctly.

**Example:** two detection channels are powered from one 24 V supply (event PS, $p=10^{-3}$), and each channel also has its own fault ($p_A=p_B=10^{-2}$). The top event is "both channels lost":

$$TE = (A + PS)\cdot(B + PS)$$

By distribution and absorption this equals $PS + A\cdot B$, so the cut sets are {PS} and {A,B}.

- Naive gate-by-gate product: $(1-0.99\times0.999)^2 \approx 1.21\times10^{-4}$.
- Correct (minimal cut sets): $P(PS) + (1-P(PS))\,p_Ap_B \approx 1.10\times10^{-3}$.

The naive result understates the probability by about a factor of 9, because the shared supply is a single point of failure hidden by the redundancy in the diagram.

#### Common cause failures (CCF)

Redundant channels often share causes: the same design flaw, manufacturing batch, power supply, software, temperature, or maintenance error. A standard parametric model is the **beta-factor model**: a fraction $\beta$ of a channel's failure probability is attributed to a common cause.

$$q_{CCF}=\beta\,q \qquad q_{ind}=(1-\beta)\,q$$

**Example, STO channels** with $q=10^{-4}$ each and an illustrative $\beta=0.05$:

| Model | Probability that both STO paths fail |
| --- | --- |
| Independent (as in the AMR tree) | $1.0\times10^{-8}$ |
| With CCF: CCF event $5\times10^{-6}$ plus independent pair $9.025\times10^{-9}$ | $\approx 5.0\times10^{-6}$ |

The result is about 500 times higher, and a new single-point cut set {CCF} appears. A redundancy claim in a fault tree is only as strong as the independence argument behind it. Typical $\beta$ values must come from a justified source, and [Unverified] ranges quoted in the literature vary by domain and standard.

### Dynamic Fault Trees

Standard fault trees are static, so event order and time do not matter. When sequence matters, extended formalisms add gates such as **PAND** (priority AND, order-dependent), **SPARE** (cold or warm spares), **SEQ** (sequence enforcing), and **FDEP** (functional dependency). They are usually solved by converting to Markov models or by simulation. Examples include a standby controller that takes over only if the primary fails first, or a watchdog that is useful only if it fails after the fault it monitors.

### Implementation in Python

The code below builds the AMR tree, computes minimal cut sets by bottom-up Boolean expansion (it yields the same set as MOCUS), and evaluates the probability. Results depend on the independence assumption. For trees with more than about 20 basic events, replace the exact enumeration with a BDD-based tool.

```python
from __future__ import annotations

from dataclasses import dataclass
from itertools import product
from math import prod
from typing import Dict, FrozenSet, List, Union


@dataclass(frozen=True)
class Basic:
    name: str
    p: float                       # per-demand probability (illustrative)


@dataclass(frozen=True)
class Gate:
    name: str
    kind: str                      # "AND" or "OR"
    inputs: tuple                  # tuple of Gate | Basic


Node = Union[Gate, Basic]


def basics(node: Node, acc: Dict[str, Basic] | None = None) -> Dict[str, Basic]:
    acc = {} if acc is None else acc
    if isinstance(node, Basic):
        acc[node.name] = node
    else:
        for child in node.inputs:
            basics(child, acc)
    return acc


def minimize(sets: List[FrozenSet[str]]) -> List[FrozenSet[str]]:
    """Remove duplicates and supersets (absorption law)."""
    unique = set(sets)
    kept = [s for s in unique if not any(other < s for other in unique)]
    return sorted(kept, key=lambda s: (len(s), sorted(s)))


def cut_sets(node: Node) -> List[FrozenSet[str]]:
    if isinstance(node, Basic):
        return [frozenset([node.name])]
    child_sets = [cut_sets(c) for c in node.inputs]
    if node.kind == "OR":
        merged = [cs for sets in child_sets for cs in sets]
    elif node.kind == "AND":
        merged = [frozenset().union(*combo) for combo in product(*child_sets)]
    else:
        raise ValueError(f"Unsupported gate kind: {node.kind}")
    return minimize(merged)


def evaluate(node: Node, state: Dict[str, bool]) -> bool:
    if isinstance(node, Basic):
        return state[node.name]
    results = (evaluate(c, state) for c in node.inputs)
    return all(results) if node.kind == "AND" else any(results)


def top_probability_exact(root: Node) -> float:
    """Exact P(TE) by enumerating all 2^n basic-event states (small trees only)."""
    events = basics(root)
    names = sorted(events)
    total = 0.0
    for combo in product([False, True], repeat=len(names)):
        state = dict(zip(names, combo))
        if evaluate(root, state):
            total += prod(
                events[n].p if state[n] else 1 - events[n].p for n in names
            )
    return total


def cut_set_probability(cs: FrozenSet[str], events: Dict[str, Basic]) -> float:
    return prod(events[n].p for n in cs)


def rare_event(mcs, events) -> float:
    return sum(cut_set_probability(cs, events) for cs in mcs)


def min_cut_upper_bound(mcs, events) -> float:
    return 1 - prod(1 - cut_set_probability(cs, events) for cs in mcs)


def fussell_vesely(mcs, events) -> Dict[str, float]:
    total = rare_event(mcs, events)
    return {
        name: sum(cut_set_probability(cs, events) for cs in mcs if name in cs) / total
        for name in sorted(events)
    }


def build_amr_tree() -> Gate:
    e1 = Basic("E1", 1e-4)   # LiDAR dangerous undetected fault
    e2 = Basic("E2", 1e-2)   # person in LiDAR blind spot / occluded
    e3 = Basic("E3", 5e-4)   # camera dangerous undetected fault
    e4 = Basic("E4", 2e-2)   # camera misses person
    e5 = Basic("E5", 1e-3)   # protective field misconfigured
    e6 = Basic("E6", 1e-5)   # safety controller dangerous failure
    e7 = Basic("E7", 1e-4)   # STO channel 1 fails
    e8 = Basic("E8", 1e-4)   # STO channel 2 fails
    e9 = Basic("E9", 1e-3)   # brake degradation

    i4 = Gate("I4", "OR", (e1, e2))
    i5 = Gate("I5", "OR", (e3, e4))
    i3 = Gate("I3", "AND", (i4, i5))
    i1 = Gate("I1", "OR", (i3, e5))
    i6 = Gate("I6", "AND", (e7, e8))
    i2 = Gate("I2", "OR", (e6, i6, e9))
    return Gate("TE", "OR", (i1, i2))


if __name__ == "__main__":
    tree = build_amr_tree()
    events = basics(tree)
    mcs = cut_sets(tree)

    print("Minimal cut sets:")
    for cs in mcs:
        print(f"  order {len(cs)}: {sorted(cs)}  P={cut_set_probability(cs, events):.3e}")

    print(f"Exact P(TE)   = {top_probability_exact(tree):.4e}")
    print(f"Rare-event    = {rare_event(mcs, events):.4e}")
    print(f"MCS upper bd  = {min_cut_upper_bound(mcs, events):.4e}")

    print("Fussell-Vesely:")
    for name, fv in fussell_vesely(mcs, events).items():
        print(f"  {name}: {fv:.3f}")
```

**Output** (expected, derived by hand calculation from the table values):

```text
Minimal cut sets:
  order 1: ['E5']  P=1.000e-03
  order 1: ['E6']  P=1.000e-05
  order 1: ['E9']  P=1.000e-03
  order 2: ['E1', 'E3']  P=5.000e-08
  order 2: ['E1', 'E4']  P=2.000e-06
  order 2: ['E2', 'E3']  P=5.000e-06
  order 2: ['E2', 'E4']  P=2.000e-04
  order 2: ['E7', 'E8']  P=1.000e-08
Exact P(TE)   = 2.2155e-03
Rare-event    = 2.2171e-03
MCS upper bd  = 2.2156e-03
Fussell-Vesely:
  E1: 0.001
  E2: 0.092
  E3: 0.002
  E4: 0.091
  E5: 0.451
  E6: 0.005
  E7: 0.000
  E8: 0.000
  E9: 0.451
```

### Iterating on the Design

FTA is used in a loop: analyze, find the dominant contributors, change the design, and re-analyze. Suppose the importance ranking prompts two illustrative changes:

- **E5:** add independent verification of the protective field configuration (a configuration checksum cross-check and a commissioning test with a test piece), reducing $p$ from $10^{-3}$ to $10^{-5}$.
- **E9:** add brake and traction monitoring with speed derating, reducing $p$ from $10^{-3}$ to $10^{-5}$.

| Quantity | Baseline | After changes |
| --- | --- | --- |
| Single-point contribution | $2.01\times10^{-3}$ | $3.0\times10^{-5}$ |
| Total, rare-event approximation | $2.2171\times10^{-3}$ | $\approx2.37\times10^{-4}$ |
| Dominant cut set | {E5} and {E9} | {E2,E4}, about 84% of the total |

The total improves by roughly 9 times, and the dominant contributor moves to the coincidence of a LiDAR blind spot and a camera miss. The next design question becomes sensor placement, payload height limits, or speed limits when the field of view is occluded.

### FTA as Code in a Development Workflow

Treating the fault tree as a version-controlled artifact keeps the analysis synchronized with the design.

**Example (tree data fragment for review diffs):**

```yaml
top_event: TE
nodes:
  TE: {type: OR,  inputs: [I1, I2]}
  I1: {type: OR,  inputs: [I3, E5]}
  I3: {type: AND, inputs: [I4, I5]}
basic_events:
  E5: {p: 1.0e-3, basis: "per demand", source: "assumption, pending field test data"}
```

**Example (regression tests that gate a release):**

```python
def test_no_single_point_failure_over_budget():
    tree = build_amr_tree()
    events = basics(tree)
    singles = [cs for cs in cut_sets(tree) if len(cs) == 1]
    budget = 1e-4   # illustrative per-event allocation
    offenders = [sorted(cs) for cs in singles
                 if cut_set_probability(cs, events) > budget]
    assert not offenders, f"Single-point failures over budget: {offenders}"


def test_top_event_target():
    assert top_probability_exact(build_amr_tree()) < 1e-3
```

On the baseline data, both tests fail. {E5} and {E9} exceed the single-point budget, and $P(TE)=2.2\times10^{-3}$ exceeds the target. After the two mitigations above, both tests pass, since the single-point contributions are $10^{-5}$ and the total is about $2.4\times10^{-4}$. A failing test is a useful signal that a design or data change has moved the safety case.

### Tools

Commonly cited tools include SAPHIRE (Idaho National Laboratory), XFTA, SCRAM (open source, supports the Open-PSA Model Exchange Format), OpenFTA, RiskSpectrum, and Isograph Reliability Workbench. [Unverified] Tool availability, licensing, and maintenance status change over time, so confirm before adopting one. A qualified tool is preferable for large trees because it supports BDD-based quantification, cut-off thresholds, uncertainty analysis, and exchange formats.

### Data Sources for Basic Events

- Manufacturer safety manuals and FMEDA reports (dangerous undetected failure rates, diagnostic coverage).
- Failure rate standards and databases such as IEC 61709 and SN 29500. [Unverified] Availability and applicability differ by component type and year.
- Field data from fleet telemetry and maintenance records.
- Test campaigns for perception and environment-dependent events.
- Expert judgment, which must be flagged as an assumption with its rationale.

Uncertainty can be propagated by sampling basic event probabilities from distributions (often lognormal) and computing the resulting distribution of the top event by Monte Carlo simulation.

### Common Pitfalls

1. **Vague or compound top events.** Analyze one hazard per tree.
2. **Skipping levels or assuming miracles.** A safeguard must appear as an event.
3. **Ignoring repeated events and common causes.** Shared power, software, and environment can defeat redundancy.
4. **Assigning random failure rates to systematic software faults.** Handle systematic faults through process rigor and design assurance.
5. **Mixing probability bases.** Per hour, per demand, and per mission must not be combined without conversion.
6. **Over-reading precision.** A computed value with many digits is only as reliable as its data and independence assumptions.
7. **Using NOT gates carelessly.** They make the tree non-coherent, and many minimization and bounding methods assume coherence.
8. **Treating the tree as a one-off document.** Revisit it with every design, software, or operating-environment change.
9. **Truncating cut sets without justification.** Cut-off thresholds must be documented and shown not to hide important contributors.

### Documentation and Review Checklist

- Top event, scope, operating mode, and assumptions are written down.
- Each gate satisfies the immediate-cause and complete-the-gate rules.
- Every basic event has an ID, description, probability, basis, and source.
- Minimal cut sets and their probabilities are listed, with all single-point failures justified or mitigated.
- Repeated events and common cause failures are explicitly addressed.
- Results are traced to safety requirements, mitigation actions, and verification evidence.
- The tree is under version control, with an independent review recorded.

**Key Points**

- FTA is top-down and deductive. It begins with a precisely defined top event and expands through AND/OR logic to basic events.
- Minimal cut sets are the central qualitative result. Order-1 sets are single-point failures.
- Quantification combines basic event probabilities through the cut sets. The rare-event approximation and min cut upper bound are conservative approximations, and BDDs give exact results for large trees.
- Importance measures rank where design effort pays off most.
- Independence is an assumption to be justified. Repeated events and common cause failures can invalidate redundancy claims.
- Software faults are systematic and are addressed by development rigor rather than by failure rates.
- Keeping the tree as versioned data with automated checks lets it evolve with the design.

**Conclusion**

Fault Tree Analysis turns a safety concern into a structured, checkable model. The model identifies single points of failure, exposes hidden dependencies, quantifies residual risk, and prioritizes design changes. Its value depends on a precise top event, disciplined construction, honest treatment of dependence, and regular updates as the system changes.

**Related Topics**

- Failure Modes and Effects Analysis (FMEA) and FMEDA
- Event Tree Analysis and bow-tie analysis
- Hazard Analysis and Risk Assessment (HARA)
- Common Cause Failure modeling (beta-factor, alpha-factor)
- Binary Decision Diagrams for fault tree quantification
- Dynamic Fault Trees and Markov models
- Diagnostic coverage, safe failure fraction, and proof-test intervals
- Safety integrity levels and PFH/PFD calculation
- STPA (System-Theoretic Process Analysis)
- Safety case construction and traceability to safety requirements