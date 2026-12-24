## Design-Time Assumption Checking at Runtime


### Overview

Every design-time verification or validation result is **conditional**. A proof, a simulation campaign, a safety analysis, or a machine-learning validation study establishes that a property holds *provided that* a set of **assumptions** about the system's environment, inputs, platform, and usage hold. **Design-time assumption checking at runtime** is the practice of turning those assumptions into executable monitors, so that the running system can detect when the conditions underlying its assurance evidence no longer hold, and respond before an unsupported guarantee is silently relied upon.

The central idea is captured by the assume-guarantee form of a verification claim:

$$\text{Assumptions } \mathcal{A} \;\Longrightarrow\; \text{Guarantee } \mathcal{G}$$

Verification establishes the implication. It says nothing about $\mathcal{G}$ when $\mathcal{A}$ is false. A runtime **assumption monitor** checks $\mathcal{A}$ during operation; the guarantee $\mathcal{G}$ is only *justified* while the monitor reports that $\mathcal{A}$ holds.

Two refreshers on concepts used throughout this item:

- **Runtime Verification (RV):** a lightweight formal technique in which a monitor synthesized from a formal property judges a single observed execution trace, emitting verdicts such as conclusively satisfied ($\top$), conclusively violated ($\bot$), or inconclusive ($?$).
- **Operational Design Domain (ODD):** the explicitly stated set of operating conditions (environment, geography, speed range, weather, actors, and so on) under which a system is designed and validated to function.

**Key Points**

- Assumption monitoring closes the gap between **what was verified** (a model under stated conditions) and **what is deployed** (a real system in a real environment).
- Assumptions come in several kinds: environment, input/data distribution, timing and platform, model validity, component behavior, and human/operational assumptions. Each needs a different monitoring technique.
- A violated assumption does **not** mean the system is unsafe; it means the **evidence no longer supports the safety claim**. The response is therefore a change in confidence and behavior (degrade, restrict, hand over, stop), not necessarily an emergency.
- Monitors for assumptions are only useful if the assumptions were captured **explicitly and in checkable form** at design time; implicit assumptions cannot be monitored.
- The assumption monitor is a safety mechanism in its own right and requires validation, bounded resources, and consideration of its own false-alarm and missed-detection rates.

---

### Why Assumptions Break in Practice

Design-time analyses simplify reality. Common sources of assumption violation:

| Source | Example of the gap |
| --- | --- |
| **Environment drift** | New road layouts, weather, lighting, terrain, or surface friction beyond what was tested |
| **Distribution shift** | Inputs to a learned component differ from training and validation data |
| **Model mismatch** | Plant dynamics change through wear, payload change, temperature, or damage |
| **Sensor degradation** | Noise, bias, drift, occlusion, contamination, or calibration loss exceed assumed bounds |
| **Platform deviation** | Timing jitter, CPU contention, dropped messages, or clock skew beyond assumed bounds |
| **Component substitution** | A dependency is updated, replaced, or reconfigured without re-verification |
| **Interface misuse** | Callers violate preconditions or protocol ordering |
| **Human/operational** | Operators bypass procedures; maintenance intervals are missed; unexpected use cases arise |
| **Modeling omission** | An unmodeled effect (delay, saturation, friction, flexible modes) becomes significant |
| **Adversarial or faulty input** | Malicious or malformed data outside the assumed input language |

[Inference] In practice, many operational failures of verified or well-tested systems trace to assumption violations rather than to errors in the verified logic itself, which motivates treating assumption monitoring as a first-class V&V activity.

---

### Assumption Taxonomy

```mermaid
flowchart TD
    A[Design-time assumptions] --> B[Environment and ODD]
    A --> C[Input and data]
    A --> D[Plant and model]
    A --> E[Platform and timing]
    A --> F[Component and interface contracts]
    A --> G[Human and operational]
    B --> B1[Weather, terrain, actors, speed range, geography]
    C --> C1[Training distribution, value ranges, noise bounds, input format]
    D --> D1[Dynamics parameters, disturbance bounds, actuator limits]
    E --> E1[Period, jitter, WCET, message latency, clock sync]
    F --> F1[Preconditions, protocol order, rate limits, fault model]
    G --> G1[Operator response time, maintenance state, permitted use]
```

#### 1. Environment and ODD Assumptions

Statements about where and when the system operates. Examples: "ambient temperature between $-10$ and $45\,^{\circ}\text{C}$", "no precipitation heavier than light rain", "lane markings visible", "pedestrian speed below 3 m/s". These are typically checked by dedicated sensing (weather sensors, map data, perception-derived attributes) and are inherently uncertain because the monitor must *estimate* environmental conditions.

#### 2. Input and Data Assumptions

Statements about the values and statistics of inputs, often central for learning-enabled components: "input images come from the same distribution as the validation set", "sensor noise standard deviation below $\sigma_{\max}$", "no missing sensor channels". Checked by range monitors, statistical tests, out-of-distribution (OOD) detectors, and input-validity checks.

#### 3. Plant and Model Assumptions

Statements about the physical system used in a proof or simulation: "mass in $[m_{\min}, m_{\max}]$", "disturbance $|w(t)| \le w_{\max}$", "actuator saturation at $u_{\max}$", "friction coefficient at least $\mu_{\min}$". Checked through state estimation, parameter estimation, and **model-residual** monitoring (comparing predicted and observed behavior).

#### 4. Platform and Timing Assumptions

Statements about the computing and communication substrate: "control task period $T$ with jitter at most $J$", "end-to-end latency at most $L$", "no more than $k$ consecutive message losses". Checked through timestamps, deadline monitors, and watchdogs.

#### 5. Component and Interface Contracts

Assume-guarantee contracts $(\mathcal{A}_i, \mathcal{G}_i)$ between components: component $C_1$'s guarantee is component $C_2$'s assumption. At runtime, each component's assumptions become monitors at its input interface, and each guarantee becomes a monitor at its output interface. This localizes fault attribution: if $C_2$'s assumption monitor fires while $C_1$'s guarantee monitor also fires, $C_1$ is the violator; if only $C_2$'s assumption monitor fires, the interface itself or the environment is at fault.

#### 6. Human and Operational Assumptions

"The operator confirms handover within 10 s", "maintenance performed at the required interval". Checked through logging, timers, and procedural interlocks.

---

### From Assumptions to Monitors: A Process

```mermaid
flowchart LR
    A[Identify assumptions in proofs, simulations, safety analysis, data studies] --> B[Make explicit and checkable]
    B --> C[Classify by observability and criticality]
    C --> D[Select monitoring technique per assumption]
    D --> E[Define thresholds, margins, verdict semantics]
    E --> F[Bind response policy: warn, restrict, degrade, stop]
    F --> G[Validate monitors and bound overhead]
    G --> H[Deploy and log; feed back to design and re-verification]
```

#### Step 1: Harvest Assumptions

Sources to mine systematically:

- **Formal proofs and model-checking results:** hypotheses, environment models, and constraints on inputs (each "assume" clause).
- **Safety analyses:** hazard analysis and fault trees carry assumptions about failure rates, detection coverage, and independence.
- **Simulation and test campaigns:** the scenario space actually covered is an implicit assumption about the world.
- **Machine-learning validation:** training and test data provenance defines the assumed input distribution.
- **Requirements and interface documents:** preconditions, rate limits, and protocols.
- **Hardware and platform datasheets:** environmental and electrical operating limits.

Each assumption should be recorded with an identifier, an owner, its source artifact, a precise statement, the evidence that depends on it, and whether it is monitorable.

#### Step 2: Make Assumptions Explicit and Checkable

Rewrite natural-language assumptions in a formal or executable form (temporal-logic predicates, statistical hypotheses, interval constraints, contracts). Ambiguous assumptions ("the environment is benign") must be sharpened until they can be evaluated on observable data.

**Example**

| Informal | Checkable form |
| --- | --- |
| "Lidar noise is small" | $\hat\sigma_{\text{range}}(t) \le 0.05\ \text{m}$ over a 2 s window |
| "Sensor data arrives on time" | $\mathbf{G}\,(\text{sensor\_read} \rightarrow \mathbf{F}_{[0,20\text{ ms}]}\,\text{sensor\_msg})$ |
| "Payload within rated range" | $m_{\text{est}} \in [0.5,\,5.0]\ \text{kg}$ |
| "Inputs resemble validation data" | OOD score $\le \theta$ at the calibrated false-alarm rate |
| "No more than two consecutive dropped frames" | $\mathbf{G}\,\neg(\text{drop} \wedge \mathbf{X}\,\text{drop} \wedge \mathbf{X}\mathbf{X}\,\text{drop})$ |

#### Step 3: Classify by Observability

| Class | Meaning | Monitoring approach |
| --- | --- | --- |
| **Directly observable** | A sensor or variable measures it | Direct predicate check |
| **Indirectly observable** | Inferable from other signals | Estimation, residuals, observers |
| **Statistically observable** | Only checkable in aggregate | Hypothesis tests, drift detectors |
| **Unobservable at runtime** | No feasible measurement | Cannot be monitored; must be covered by design margin, procedure, or excluded from claims |

Assumptions in the last class deserve special attention in the assurance argument: they represent residual risk that no runtime mechanism addresses.

#### Step 4: Bind a Response Policy

Each monitored assumption needs a documented reaction tied to its criticality (see the Response Strategies section).

---

### Monitoring Techniques by Assumption Type

#### A. Interval and Predicate Checks (Direct Observation)

For assumptions that are simple constraints on measured variables. Cheap, constant-time, and often verifiable in isolation.

```python
from dataclasses import dataclass
from typing import Callable, Dict

@dataclass
class Assumption:
    ident: str
    description: str
    check: Callable[[Dict[str, float]], bool]   # True => assumption holds
    critical: bool = False

class AssumptionMonitor:
    """Evaluates a registry of predicate assumptions on each state snapshot
    and reports which ones are currently violated."""
    def __init__(self, assumptions):
        self.assumptions = assumptions

    def evaluate(self, state: Dict[str, float]):
        violated = [a for a in self.assumptions if not a.check(state)]
        return [(a.ident, a.description, a.critical) for a in violated]

registry = [
    Assumption("A-ENV-01", "Ambient temperature in [-10, 45] C",
               lambda s: -10.0 <= s["temp_c"] <= 45.0),
    Assumption("A-PLANT-02", "Payload mass in [0.5, 5.0] kg",
               lambda s: 0.5 <= s["payload_kg"] <= 5.0, critical=True),
    Assumption("A-INPUT-03", "Speed below 2.0 m/s (verified envelope)",
               lambda s: s["speed"] <= 2.0, critical=True),
]

mon = AssumptionMonitor(registry)
print(mon.evaluate({"temp_c": 20.0, "payload_kg": 3.0, "speed": 1.5}))   # []
print(mon.evaluate({"temp_c": 50.0, "payload_kg": 7.5, "speed": 1.5}))
```

**Output**

The first call returns an empty list (all assumptions hold). The second returns violations of `A-ENV-01` (temperature) and `A-PLANT-02` (payload, marked critical), which a supervisor can map to different responses.

#### B. Temporal-Logic Assumption Monitors

For assumptions about sequences and timing, express them in a monitorable temporal logic (past-time LTL, bounded-future MTL, or STL) and synthesize monitors as in standard runtime verification. Assumption monitors typically check **environment behavior** (inputs to the system), whereas guarantee monitors check **system behavior** (outputs).

**Example**

Assumption for a verified braking controller: "the lead vehicle never decelerates harder than $b_{\max}$".

$$\mathbf{G}\,\big( a_{\text{lead}} \ge -b_{\max} \big)$$

Assumption for a scheduler proof: "sensor messages arrive at most every $T + J$ seconds".

$$\mathbf{G}\,\big( \text{msg} \rightarrow \mathbf{F}_{[0,\,T+J]}\,\text{msg} \big)$$

If the assumption monitor emits $\bot$, the proof of the braking controller's safety no longer applies to the observed environment behavior.

#### C. Statistical and Distributional Monitors

For assumptions of the form "runtime data are drawn from distribution $P_{\text{design}}$". Common approaches:

- **Univariate tests:** Kolmogorov–Smirnov, Anderson–Darling, or chi-squared tests comparing windowed runtime samples to the reference distribution.
- **Multivariate distance measures:** Mahalanobis distance, maximum mean discrepancy (MMD), or density-ratio estimation.
- **Drift detectors:** sequential tests (CUSUM, Page–Hinkley, ADWIN-style adaptive windows) that detect a change in mean or variance online.
- **OOD detectors for learned components:** feature-space density, reconstruction error, ensemble disagreement, or conformal nonconformity scores.

**Conformal-style assumption check.** Given nonconformity scores $s_1, \ldots, s_n$ on held-out calibration data from the design distribution, the p-value for a new score $s_{\text{new}}$ is

$$p = \frac{1 + \big|\{ i : s_i \ge s_{\text{new}} \}\big|}{n + 1}$$

If inputs are exchangeable with the calibration data, $p$ is (super-)uniform, so a threshold $p < \alpha$ flags at most a fraction $\alpha$ of in-distribution inputs on average. The guarantee depends on exchangeability, which is exactly the type of assumption being tested, so the monitor's own validity is only approximate under drift. [Inference] Sustained low p-values across a window are stronger evidence of drift than a single low value.

**Example**

```python
import numpy as np

class ConformalInputMonitor:
    """Flags inputs whose nonconformity score is unusually high relative
    to calibration data; raises an assumption alarm on persistent flags."""
    def __init__(self, calib_scores, alpha=0.01, window=50, trip_fraction=0.2):
        self.calib = np.sort(np.asarray(calib_scores))
        self.alpha = alpha
        self.window = window
        self.trip_fraction = trip_fraction
        self.recent = []

    def p_value(self, s):
        n = len(self.calib)
        n_ge = n - np.searchsorted(self.calib, s, side="left")
        return (1 + n_ge) / (n + 1)

    def update(self, score):
        flagged = self.p_value(score) < self.alpha
        self.recent.append(flagged)
        self.recent = self.recent[-self.window:]
        rate = sum(self.recent) / len(self.recent)
        return {"flagged": flagged,
                "flag_rate": round(rate, 3),
                "assumption_violated": (len(self.recent) == self.window
                                        and rate > self.trip_fraction)}

rng = np.random.default_rng(1)
calib = rng.normal(0, 1, 5000) ** 2                # e.g. squared feature deviations
mon = ConformalInputMonitor(calib, alpha=0.01, window=50, trip_fraction=0.2)

for _ in range(60):                                # in-distribution phase
    r = mon.update(rng.normal(0, 1) ** 2)
print("in-dist:", r)
for _ in range(60):                                # shifted phase
    r = mon.update(rng.normal(3, 1) ** 2)
print("shifted:", r)
```

**Output**

In the in-distribution phase the flag rate stays near $\alpha$ and `assumption_violated` is `False`. After the shift, the flag rate rises well above the trip fraction and `assumption_violated` becomes `True`. [Inference] Exact numbers depend on the random seed, window length, and threshold.

#### D. Model-Residual and Observer-Based Monitors

For plant and model assumptions, compare **predicted** behavior (from the design model) with **observed** behavior. With a nominal discrete-time model $x_{k+1} = f(x_k, u_k)$, the one-step prediction residual is

$$r_k = y_k - h\big(f(\hat x_{k-1}, u_{k-1})\big)$$

If the model assumptions hold with disturbance and noise bounded by $\bar w$ and $\bar v$, the residual should stay within a corresponding bound $\bar r$. A residual exceeding $\bar r$ is evidence that some assumption (parameters, disturbance bound, unmodeled dynamics) has been violated:

$$\|r_k\| > \bar r \;\;\Longrightarrow\;\; \text{model-assumption alarm}$$

Variants:

- **Set-membership / interval observers:** maintain a guaranteed enclosure of the state consistent with the model and bounds. An **empty** consistent set proves that at least one assumption is violated (no state or disturbance within bounds explains the measurements). This gives a *sound* violation detection, in contrast to purely statistical tests.
- **Innovation tests for Kalman filters:** the normalized innovation squared $\epsilon_k = \nu_k^\top S_k^{-1}\nu_k$ follows a chi-squared distribution when the filter's noise and model assumptions hold; persistent excursions indicate mismatch.
- **Parameter identification:** online estimation of mass, friction, or gain, with an alarm when estimates leave the verified range.
- **Disturbance estimators:** estimate the lumped disturbance $\hat w$ and compare to the assumed bound $w_{\max}$.

**Example**

```python
import numpy as np

class SetMembershipDisturbanceMonitor:
    """
    Scalar plant  x_{k+1} = a x_k + b u_k + w_k,  |w_k| <= w_max,
    measured directly (y_k = x_k, noise-free for clarity).
    If |x_{k+1} - (a x_k + b u_k)| > w_max, then NO admissible disturbance
    explains the data: at least one modeling assumption is violated (sound).
    """
    def __init__(self, a, b, w_max, tol=1e-9):
        self.a, self.b, self.w_max, self.tol = a, b, w_max, tol
        self.prev = None

    def step(self, x_k, u_k):
        verdict = "ok"
        if self.prev is not None:
            x_prev, u_prev = self.prev
            w_needed = x_k - (self.a * x_prev + self.b * u_prev)
            if abs(w_needed) > self.w_max + self.tol:
                verdict = f"ASSUMPTION_VIOLATED (needed |w|={abs(w_needed):.3f} > {self.w_max})"
        self.prev = (x_k, u_k)
        return verdict

mon = SetMembershipDisturbanceMonitor(a=0.9, b=0.5, w_max=0.1)
xs = [1.00, 0.95, 0.90, 1.20, 1.05]     # jump at step 3 exceeds the assumed disturbance
us = [0.10, 0.10, 0.10, 0.10, 0.10]
for x, u in zip(xs, us):
    print(mon.step(x, u))
```

**Output**

The first three steps report `ok`; at the fourth sample the implied disturbance is about $0.30$, above the assumed bound $0.1$, so the monitor reports a violation. In the presence of measurement noise, the bound must be widened accordingly, and the detection becomes sound only relative to the stated noise bound.

#### E. Timing and Platform Assumption Monitors

- **Deadline and jitter monitors:** compare actual release/completion times against assumed period, jitter, and WCET.
- **End-to-end latency monitors:** timestamp at source, compare at sink.
- **Message-loss and ordering monitors:** sequence numbers, gap detection, and staleness timeouts.
- **Clock-sync monitors:** cross-check timestamps between nodes; detect skew beyond the assumed bound.
- **Resource monitors:** CPU load, memory, and queue depth versus the assumptions of schedulability analysis.

Schedulability proofs assume, for example, that each task's execution time is at most its WCET. A monitor that measures per-job execution time and flags any job exceeding the assumed WCET (a **budget-overrun monitor**) directly checks that assumption.

#### F. Contract (Assume-Guarantee) Monitors

For component-based systems, instrument each interface with a monitor pair:

```mermaid
flowchart LR
    C1[Component C1] -->|output stream| MG1[Guarantee monitor G1]
    MG1 --> C2in[Interface]
    C2in --> MA2[Assumption monitor A2]
    MA2 --> C2[Component C2]
    MG1 --> ATT[Fault attribution logic]
    MA2 --> ATT
    ATT --> SUP[Supervisor]
```

Attribution logic (a simple decision table):

| $\mathcal{G}_1$ violated | $\mathcal{A}_2$ violated | Interpretation |
| --- | --- | --- |
| No | No | Contract satisfied at this interface |
| Yes | Yes | Upstream component $C_1$ broke its guarantee, causing the assumption violation |
| No | Yes | Assumption of $C_2$ was violated by something not covered by $C_1$'s guarantee (contract gap, environment, or the observation path) |
| Yes | No | $C_1$ violated its guarantee but $C_2$'s assumption is not sensitive to it (no immediate impact) |

The third row is particularly informative: it indicates an **incomplete or inconsistent contract**, which is a design defect and should trigger a design-review action item.

---

### Ensuring Assumption Monitors Are Meaningful

#### Monitorability and Verdict Semantics

Not every assumption admits a conclusive online verdict. Assumptions of safety form ("something bad never happens in the environment", e.g., $\mathbf{G}\,\phi$) can be conclusively violated by a finite bad prefix. Assumptions of pure liveness form ("the environment eventually provides input") cannot be conclusively violated at runtime; convert them to **bounded** forms with deadlines. Three-valued verdicts ($\top$, $\bot$, $?$) should be preserved rather than collapsed: an inconclusive verdict on an assumption means "the evidence is not currently contradicted," which is weaker than "the assumption holds."

#### Soundness Direction

Two failure modes have opposite consequences:

| Error | Meaning | Safety impact |
| --- | --- | --- |
| **False negative** | Assumption violated but monitor reports OK | Unsupported guarantee relied upon (unsafe) |
| **False positive** | Assumption holds but monitor reports violation | Unnecessary degradation (availability loss) |

Design typically biases toward **conservative** detection (accept more false positives) for critical assumptions, tempered by availability requirements. Sound methods (set-membership, deterministic bounds) never produce false positives on modeled violations but may miss violations that stay within their over-approximation; statistical methods trade a controllable false-alarm rate against detection power.

#### Margins and Early Warning

Rather than a single binary threshold, define:

- **Nominal region:** well inside the assumption.
- **Caution region:** approaching the boundary (a margin, e.g., 80% of the limit), used for early warning and increased conservatism.
- **Violation region:** assumption broken.

Quantitative (robustness-style) measures give a continuous **assumption margin** signal $m(t)$, positive when the assumption holds, that supervisors can trend and threshold.

$$m(t) = \min_i \frac{\text{limit}_i - \text{measure}_i(t)}{\text{scale}_i}$$

Normalizing by a per-assumption scale makes margins comparable across heterogeneous units. [Inference] The choice of scale factors is a design judgment and should be documented.

---

### Response Strategies

A violated assumption reduces the confidence in the associated safety evidence. The response should be proportional to the **criticality** of the assumption and the **time available**.

| Assumption status | Typical response |
| --- | --- |
| **Holding, with margin** | Normal operation |
| **Approaching boundary (caution)** | Log, alert, increase conservatism (reduce speed/authority, enlarge safety margins) |
| **Violated, non-critical** | Degrade non-essential functions; notify operator; record for analysis |
| **Violated, critical, recoverable** | Switch to a fallback whose own assumptions still hold (e.g., a simpler verified controller, or a controller verified for a wider envelope) |
| **Violated, critical, unrecoverable** | Transition to a minimal-risk condition (controlled stop or safe location) |
| **Assumption unobservable/unknown** | Rely on design margin; restrict use or treat as accepted residual risk documented in the safety case |

**Assumption-aware runtime assurance.** In a Simplex-style architecture, the decision module can use assumption monitors as switching conditions: the complex controller is trusted only while the assumptions of its supporting evidence hold; the safety controller's own assumptions must remain valid *after* the switch (for example, a safety controller verified only for low speeds requires the vehicle to be slowed first).

```python
from enum import Enum

class Mode(Enum):
    NOMINAL = 1
    RESTRICTED = 2
    FALLBACK = 3
    SAFE_STOP = 4

class AssumptionSupervisor:
    """
    Maps assumption-monitor outputs to operating modes, with debouncing
    and a one-way escalation latch for critical violations.
    """
    def __init__(self, debounce_n=3):
        self.mode = Mode.NOMINAL
        self.debounce_n = debounce_n
        self.count_noncrit = 0
        self.count_crit = 0

    def update(self, noncritical_violated: bool, critical_violated: bool,
               fallback_assumptions_ok: bool) -> Mode:
        self.count_noncrit = self.count_noncrit + 1 if noncritical_violated else 0
        self.count_crit = self.count_crit + 1 if critical_violated else 0

        if self.mode == Mode.SAFE_STOP:
            return self.mode                       # latched until verified restart

        if self.count_crit >= self.debounce_n:
            # Only fall back if the fallback's own assumptions still hold.
            self.mode = Mode.FALLBACK if fallback_assumptions_ok else Mode.SAFE_STOP
        elif self.count_noncrit >= self.debounce_n and self.mode == Mode.NOMINAL:
            self.mode = Mode.RESTRICTED
        elif not (noncritical_violated or critical_violated) and self.mode == Mode.RESTRICTED:
            self.mode = Mode.NOMINAL               # recover after a clean sample
        return self.mode

sup = AssumptionSupervisor(debounce_n=2)
events = [(False, False, True), (True, False, True), (True, False, True),
          (False, True, True), (False, True, True), (False, True, False)]
for e in events:
    print(sup.update(*e).name)
```

**Output**

The mode moves from `NOMINAL` to `RESTRICTED` after persistent non-critical violations, to `FALLBACK` after persistent critical violations when the fallback's assumptions hold, and would move to `SAFE_STOP` if the fallback's own assumptions were also violated.

---

### Special Case: Learning-Enabled Components

For neural networks and other learned components, the dominant design-time assumption is that **deployment inputs resemble the data on which the component was trained and validated**. Additional assumptions include the following:

- **Specified input domain for a formal verification result.** A neural-network verification result holds only for inputs in a stated set (e.g., an $\ell_\infty$ ball or an ODD region). At runtime, check that the actual input lies within that set (a membership test), and that any preprocessing matches what was verified.
- **Calibration assumptions.** Reported confidences are calibrated only under the validation distribution; monitor calibration drift using delayed ground truth where available.
- **Label and environment stationarity.** Concept drift makes old validation obsolete; use drift detection and periodic revalidation triggers.
- **Preprocessing and pipeline equivalence.** The deployed pipeline (resizing, normalization, quantization, codecs) must match the verified/validated pipeline; checksum and version checks act as assumption monitors.
- **Operational design domain membership.** Estimate ODD attributes (weather, lighting, scene type) from perception or metadata and check against the validated ODD.

**Example**

Checking membership in a verified input region:

```python
import numpy as np

class VerifiedRegionMonitor:
    """Checks that the runtime input lies in the region for which a formal
    verification result was obtained: ||x - x_nom||_inf <= eps (per-feature scaling),
    and that preprocessing metadata matches what was verified."""
    def __init__(self, x_nom, eps, expected_pipeline_hash):
        self.x_nom = np.asarray(x_nom, float)
        self.eps = np.asarray(eps, float)
        self.hash = expected_pipeline_hash

    def check(self, x, pipeline_hash):
        x = np.asarray(x, float)
        margin = float(np.min(self.eps - np.abs(x - self.x_nom)))
        issues = []
        if margin < 0:
            issues.append("input outside verified region")
        if pipeline_hash != self.hash:
            issues.append("preprocessing pipeline differs from verified pipeline")
        return {"margin": round(margin, 4), "ok": not issues, "issues": issues}

mon = VerifiedRegionMonitor(x_nom=[0.0, 1.0], eps=[0.1, 0.1], expected_pipeline_hash="a1b2")
print(mon.check([0.05, 1.02], "a1b2"))
print(mon.check([0.05, 1.30], "a1b2"))
print(mon.check([0.00, 1.00], "ffff"))
```

**Output**

The first call is inside the verified region with positive margin; the second reports the input is outside the region; the third reports a pipeline mismatch even though the input is inside the region.

---

### Integration With the Assurance Case

Assumption monitors turn a static assurance argument into a **dynamic** one.

- **Traceability:** each monitor links to the assumption identifier, the evidence that depends on it (proof, test campaign, analysis), and the top-level safety claim. If a monitor fires, the affected claims are identifiable.
- **Confidence tracking:** the assurance case can define a status per claim (supported, at risk, unsupported) that follows monitor verdicts, enabling **dynamic assurance cases** or "safety cases at runtime."
- **Residual-risk documentation:** unmonitorable assumptions are listed explicitly with the justification for accepting them (margin, procedure, or restriction of the claim's scope).
- **Change management:** when software, hardware, models, or the environment change, the assumption register is the checklist for what must be re-verified.
- **Field feedback loop:** logged assumption violations identify where the validated ODD is too narrow, where margins are too tight, or where assumptions were wrong, informing redesign, retraining, and revalidation.

```mermaid
flowchart TD
    A[Assumption register] --> B[Runtime assumption monitors]
    B --> C[Verdict and margin stream]
    C --> D[Supervisor and response policy]
    C --> E[Dynamic assurance case: claim status]
    C --> F[Field logging and analysis]
    F --> G[Update assumptions, ODD, margins, training data]
    G --> A
    E --> H[Regulator and safety-case evidence]
```

---

### Evaluating Assumption Monitors

| Metric | Description |
| --- | --- |
| **Coverage** | Fraction of identified, monitorable assumptions with an implemented monitor; list of unmonitored ones |
| **Detection latency** | Time from onset of violation to verdict versus the time available to react safely |
| **False-alarm rate** | Spurious violations per operating hour (or km); drives availability |
| **Missed-detection rate** | Violations not flagged; assessed via fault injection and replay |
| **Margin accuracy** | Whether early-warning margins meaningfully anticipate violations |
| **Overhead** | CPU, memory, bandwidth, and timing perturbation |
| **Independence** | Whether the monitor shares failure modes with the monitored component or its sensors |

Evaluation methods: replay of recorded logs with injected shifts and faults, simulation with parametric sweeps that deliberately exceed assumed bounds, mutation of traces, statistical characterization of alarm rates on long nominal datasets, and cross-checking against independent implementations. [Inference] Rare-event missed-detection rates are difficult to establish empirically and are usually argued through a combination of analysis and testing.

---

### Common Pitfalls

1. **Implicit assumptions.** Assumptions never written down cannot be monitored; conduct an explicit assumption-harvesting exercise across proofs, tests, and analyses.
2. **Monitoring the estimate rather than the truth.** Assumptions about the world are checked using sensors whose own errors may be part of the problem; treat monitor inputs' uncertainty explicitly and consider redundant or diverse sources.
3. **Circular reasoning.** Using the same perception stack whose reliability is in question to decide whether its assumptions hold gives weak evidence; prefer independent observation paths.
4. **Overly coarse thresholds.** A single binary threshold hides gradual degradation; add margins and trends.
5. **Alarm fatigue and disabled monitors.** Tune false-alarm rates with realistic nominal data, and debounce; a monitor that is routinely bypassed provides no assurance.
6. **No defined response.** A violated assumption with no bound reaction is diagnostic only.
7. **Fallback with violated assumptions.** Switching to a fallback whose own assumptions are also invalid; verify fallback preconditions before switching.
8. **Static thresholds under nonstationarity.** Assumption bounds set from nominal data may not remain appropriate as sensors age; plan recalibration and revalidation.
9. **Ignoring conjunction of assumptions.** Each assumption may hold individually while their *combination* (for example, high speed together with low friction) falls outside the validated region; monitor joint conditions where the analysis was joint.
10. **Assumption drift across versions.** Software or model updates change the true assumptions; keep the register under configuration management.
11. **Monitors that are themselves unvalidated.** Test monitors with known-violating and known-satisfying scenarios, and review specifications for vacuity.
12. **Confusing "no violation observed" with "assumption holds."** Inconclusive and unobservable cases must be reported as such.

---

### Design Checklist

1. **Harvest** all assumptions from proofs, safety analyses, simulations, ML data provenance, and interface specifications; assign identifiers and owners.
2. **Formalize** each assumption into a checkable statement (predicate, temporal formula, statistical hypothesis, or contract).
3. **Classify** by observability (direct, indirect, statistical, unobservable) and by criticality (impact on the safety claim).
4. **Select techniques**: interval/predicate checks, temporal-logic monitors, statistical drift/OOD detectors, model-residual and set-membership observers, timing monitors, contract monitors.
5. **Define semantics**: verdict domain (two/three-valued or quantitative margin), thresholds, caution regions, and debouncing.
6. **Bind responses** to each assumption, ensuring fallback assumptions are checked before switching.
7. **Place monitors** for independence from the monitored components, with bounded worst-case time and memory.
8. **Validate** the monitors: fault injection, sweeps beyond assumed bounds, replay of field logs, and false-alarm characterization.
9. **Link to the assurance case:** traceability from assumption to evidence to claim, and dynamic claim status.
10. **Log** verdicts with context for post-hoc analysis and design feedback.
11. **Manage change:** maintain the assumption register under configuration control and re-verify when assumptions or components change.
12. **Document residual risk** for unmonitorable assumptions and justify their acceptance.

---

### Summary

Design-time verification results are valid only under their stated assumptions, and real deployments routinely stray from those assumptions. Design-time assumption checking at runtime converts each assumption into an executable monitor tied to a proportional response, so the system knows when its assurance evidence has lapsed. The approach requires making assumptions explicit and checkable, choosing monitoring techniques suited to each assumption's observability (predicates, temporal logic, statistical tests, model residuals, timing checks, contract monitors), handling uncertainty and false-alarm trade-offs deliberately, and integrating the results into a dynamic assurance case. Its guarantees are bounded by the quality of the assumption register, the observability of the assumptions, and the validation of the monitors themselves; assumptions that cannot be monitored must be explicitly acknowledged as residual risk.

---

**Related Topics**

- Assume-guarantee contracts and contract-based design
- Operational design domain (ODD) specification and runtime monitoring
- Runtime assurance and Simplex architectures
- Out-of-distribution detection, drift detection, and conformal prediction
- Set-membership estimation and interval observers for fault detection
- Kalman-filter consistency tests and residual-based fault detection and isolation
- Dynamic assurance cases and safety cases at runtime
- Schedulability analysis assumptions and budget-overrun monitoring
- Verification of learned components and verified input-region monitoring
- Change management and re-verification triggers for deployed autonomous systems
- Specification validation: vacuity, coverage, and consistency checking