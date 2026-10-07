## Verifying Foundation Models Through Safety Module Decomposition


### Problem Statement

Foundation models (LLMs, vision-language models, vision-language-action models, diffusion policies) are difficult to verify monolithically for these reasons:

- **No complete specification.** Open-vocabulary inputs (natural language, arbitrary images) make the input space effectively unbounded, so "correct behavior" cannot be enumerated.
- **Opacity.** Billions of parameters and no human-interpretable internal structure prevent classical coverage criteria (statement, branch, MC/DC) from being applied meaningfully.
- **Stochasticity and sensitivity.** Sampling temperature, prompt phrasing, and tiny perturbations can change outputs. Behavior may vary across model versions, hardware, and inference stacks.
- **Distribution shift.** Deployment inputs differ from training and test distributions, and generalist robots by design face open-ended tasks and environments.
- **Emergent behavior.** Capabilities and failure modes may appear that were not present in evaluation.

**Safety module decomposition** is the architectural strategy of not verifying the foundation model (FM) to the required integrity level. Instead, the FM is treated as an **untrusted proposer**, and safety-critical properties are enforced by **small, separately verifiable modules** that constrain, check, or override its outputs. The V&V burden shifts from "prove the FM is safe" to "prove the safety envelope holds regardless of what the FM emits."

**Key Points**

- The FM is a *performance* component; safety modules are *assurance* components.
- Trust is placed in modules that are small, deterministic, and analyzable with classical or formal methods.
- Each module has an explicit interface contract (assumptions and guarantees) that supports compositional verification.
- The safety argument is built on the modules plus the independence between them and the FM, not on FM accuracy.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="monospace" font-size="12">
<title>Safety-Module-Decomposed Foundation Model System (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-size="14" font-weight="bold">Safety-Module-Decomposed FM System (svg_diagram)</text>
<rect x="20" y="50" width="130" height="60" fill="#eef" stroke="#333" />
<text x="85" y="76" text-anchor="middle">Sensors /</text>
<text x="85" y="94" text-anchor="middle">User Instruction</text>
<rect x="200" y="50" width="160" height="60" fill="#ffe9c7" stroke="#333" />
<text x="280" y="74" text-anchor="middle">M1: Input Guard</text>
<text x="280" y="92" text-anchor="middle">(OOD, sanitization)</text>
<rect x="410" y="40" width="200" height="80" fill="#f8d0d0" stroke="#a00" stroke-width="2" stroke-dasharray="6,3" />
<text x="510" y="70" text-anchor="middle">UNTRUSTED PROPOSER</text>
<text x="510" y="90" text-anchor="middle">Foundation Model</text>
<text x="510" y="106" text-anchor="middle">(LLM / VLM / VLA)</text>
<rect x="660" y="50" width="220" height="60" fill="#ffe9c7" stroke="#333" />
<text x="770" y="74" text-anchor="middle">M2: Output Validator</text>
<text x="770" y="92" text-anchor="middle">(schema, logic, STL/LTL)</text>
<rect x="660" y="170" width="220" height="60" fill="#ffe9c7" stroke="#333" />
<text x="770" y="194" text-anchor="middle">M3: Safety Filter / Shield</text>
<text x="770" y="212" text-anchor="middle">(CBF-QP, reachability)</text>
<rect x="410" y="170" width="200" height="60" fill="#d8f0d8" stroke="#333" />
<text x="510" y="194" text-anchor="middle">M5: Arbiter</text>
<text x="510" y="212" text-anchor="middle">(Simplex switch)</text>
<rect x="200" y="170" width="160" height="60" fill="#d8f0d8" stroke="#333" />
<text x="280" y="194" text-anchor="middle">M4: Fallback</text>
<text x="280" y="212" text-anchor="middle">Controller (verified)</text>
<rect x="20" y="170" width="130" height="60" fill="#eef" stroke="#333" />
<text x="85" y="194" text-anchor="middle">Actuators /</text>
<text x="85" y="212" text-anchor="middle">Tool Execution</text>
<rect x="200" y="300" width="680" height="50" fill="#e6e6fa" stroke="#333" />
<text x="540" y="322" text-anchor="middle">M6: Runtime Monitor (independent) — spec monitors, health, latency, drift</text>
<text x="540" y="340" text-anchor="middle">Triggers arbitration + logs evidence for assurance case</text>
<rect x="200" y="390" width="680" height="50" fill="#f4f4f4" stroke="#333" />
<text x="540" y="412" text-anchor="middle">M7: Audit Log / Evidence Store (append-only, tamper-evident)</text>
<text x="540" y="430" text-anchor="middle">Feeds offline V&amp;V, incident analysis, statistical assurance</text>
<line x1="150" y1="80" x2="200" y2="80" stroke="#333" marker-end="url(#arr)" />
<line x1="360" y1="80" x2="410" y2="80" stroke="#333" marker-end="url(#arr)" />
<line x1="610" y1="80" x2="660" y2="80" stroke="#333" marker-end="url(#arr)" />
<line x1="770" y1="110" x2="770" y2="170" stroke="#333" marker-end="url(#arr)" />
<line x1="660" y1="200" x2="610" y2="200" stroke="#333" marker-end="url(#arr)" />
<line x1="410" y1="200" x2="360" y2="200" stroke="#333" marker-end="url(#arr)" stroke-dasharray="4,3" />
<line x1="200" y1="200" x2="150" y2="200" stroke="#333" marker-end="url(#arr)" />
<line x1="510" y1="300" x2="510" y2="230" stroke="#333" marker-end="url(#arr)" />
<line x1="540" y1="390" x2="540" y2="350" stroke="#333" marker-end="url(#arr)" />
</svg>

```mermaid
flowchart LR
    S[Sensors / Instruction] --> M1[M1 Input Guard]
    M1 -->|accepted| FM[[Untrusted FM Proposer]]
    M1 -->|rejected/OOD| M4[M4 Verified Fallback]
    FM --> M2[M2 Output Validator]
    M2 -->|valid| M3[M3 Safety Filter / Shield]
    M2 -->|invalid| M4
    M3 --> M5{M5 Arbiter}
    M4 --> M5
    M6[M6 Runtime Monitor] -. violation .-> M5
    M5 --> A[Actuators / Tools]
    M1 -.-> M7[(M7 Audit Log)]
    FM -.-> M7
    M2 -.-> M7
    M3 -.-> M7
    M5 -.-> M7
    M6 -.-> M7
```

### Module Taxonomy and Verification Techniques

| Module | Responsibility | Trust Basis | Primary V&V Techniques |
| --- | --- | --- | --- |
| **M1 Input Guard** | Reject or flag OOD inputs, prompt injection, malformed sensor data, out-of-ODD conditions | Statistical calibration plus deterministic rules | Conformal calibration, coverage testing, fuzzing, red-teaming, adversarial evaluation |
| **M2 Output Validator** | Enforce syntactic and semantic validity of FM output (schema, types, ranges, plan feasibility, temporal-logic conformance) | Deterministic code | Unit tests, property-based tests, SMT/model checking of the validator, mutation testing |
| **M3 Safety Filter / Shield** | Project proposed actions onto the provably safe set | Formal safety proof over a model | Control barrier functions, Hamilton-Jacobi reachability, MPC with terminal invariant sets, shielding of discrete policies |
| **M4 Verified Fallback** | Bring system to a minimal-risk condition | Classical control with formal guarantees | Lyapunov analysis, model checking, hardware-in-the-loop, fault injection |
| **M5 Arbiter** | Decide which controller's command reaches actuators | Simple deterministic logic | Exhaustive state-space exploration, MC/DC coverage, timing analysis (WCET) |
| **M6 Runtime Monitor** | Detect specification violations and degradation online | Independent implementation | Runtime verification (STL/LTL monitors), diverse redundancy, monitor-of-monitor tests |
| **M7 Audit Log** | Preserve evidence | Integrity mechanisms | Tamper-evidence tests, replay determinism, schema conformance |

### Decomposition Principles

1. **Asymmetric trust.** Anything learned and opaque is untrusted. Anything on the critical path to actuation must be analyzable.
2. **Small trusted computing base (TCB).** Minimize lines of code, state, and dependencies in trusted modules so that formal methods remain tractable.
3. **Independence.** Safety modules must not share failure modes with the FM: no reuse of the same perception embeddings for both proposer and monitor, separate compute or process isolation where feasible, and diverse implementations.
4. **Interface contracts.** Every module boundary carries an assume-guarantee contract (see below) checkable at runtime.
5. **Fail-safe default.** Any module timeout, exception, or invalid state must resolve to the fallback, never to passing the FM output through.
6. **Determinism on the safety path.** Trusted modules should be deterministic and bounded-time so worst-case execution time is analyzable.
7. **Specification-first.** Each module enforces a named, versioned safety requirement traceable to a hazard analysis (STPA, HARA, FMEA).
8. **Defense in depth.** Layers (input, output, action, monitor) each reduce residual risk, but their independence must be argued, not assumed.

### Assume-Guarantee Contracts

A module contract is a pair $C = (A, G)$:

- $A$: assumptions on the environment and inputs.
- $G$: guarantees on outputs, provided $A$ holds.

A module $M$ **satisfies** $C$ if for all behaviors $\sigma$:

$$\sigma \models A \Rightarrow \sigma \models G$$

For a serial composition $M_1 \rightarrow M_2$, the composition is sound when the guarantee of the producer implies the assumption of the consumer:

$$G_1 \Rightarrow A_2$$

The system-level guarantee is then $G_2$ under $A_1$. In FM systems the critical property is that **the FM's contract is empty**: $A_{FM} = \top$ and $G_{FM} = \top$, so it guarantees nothing. Downstream modules therefore must not assume anything of FM output beyond what they check themselves. The validator M2 converts an unconstrained output into one satisfying $G_2$, such as "output is a well-typed plan with bounded parameters," which becomes $A_3$ for the safety filter.

**Runtime contract checking**: assumptions $A_i$ are monitored online. When $A_i$ is violated, the module's guarantee is void, and the arbiter must treat that as a fault.

### Safety Filters and Shields (M3)

#### Control Barrier Function Filter (continuous control)

Define a safe set $\mathcal{C} = \{x : h(x) \ge 0\}$ for a control-affine system $\dot{x} = f(x) + g(x)u$. Given the FM's desired input $u_{FM}$, the filter solves:

$$u^* = \arg\min_{u} \; \|u - u_{FM}\|^2 \quad \text{s.t.} \quad L_f h(x) + L_g h(x)\,u + \alpha(h(x)) \ge 0$$

If $h$ is a valid CBF and the QP is feasible, the set $\mathcal{C}$ is forward invariant: the state stays safe for any $u_{FM}$, however erroneous. The verification target is the filter, the barrier function, and the model fidelity, not the FM.

**Caveats:** guarantees hold relative to the model $f, g$; unmodeled dynamics, sensing error, actuation limits, and infeasible QPs must be handled with robust or input-to-state-safe CBF variants, margins, and a fallback on infeasibility.

#### Reachability-Based Filters

Hamilton-Jacobi reachability computes the backward reachable set of failure states; the filter intervenes only on the boundary of the maximal safe set. This is less conservative than fixed-margin rules but suffers from dimensionality limits (computation typically practical only for low-dimensional state spaces; [Inference] learned approximations extend this at the cost of formal guarantees).

#### Shielding (discrete or symbolic policies)

For an LLM-based planner emitting discrete actions, a **shield** is a reactive system synthesized from a safety automaton and an abstract environment model. At each step it allows only actions from which the safety specification can still be satisfied (a winning strategy exists). Correct-by-construction synthesis makes the shield verifiable independently of the planner.

### Output Validation for Language and Plan Outputs (M2)

Typical validation layers in order of increasing semantic strength:

1. **Syntactic**: parse against a JSON Schema, protobuf, or grammar (constrained decoding helps but must not be the only line of defense because it does not replace post-hoc validation).
2. **Type and range**: physical units, joint limits, velocity and force bounds, geofences.
3. **Referential integrity**: object and tool identifiers exist in the current world model; no hallucinated APIs.
4. **Logical feasibility**: preconditions and effects consistent with a planning domain (for example PDDL validation).
5. **Temporal-logic conformance**: plan traces satisfy LTL or STL constraints, such as "never enter zone Z while human present" or $\square(\text{human\_near} \rightarrow \text{speed} \le v_{max})$.
6. **Authorization**: tool calls checked against an allow-list and privilege policy (least privilege).

The validator is ordinary code and should be tested exhaustively at boundaries, with property-based tests and mutation testing.

### Input Guarding and OOD Detection (M1)

The input guard determines whether the current input lies within the Operational Design Domain (ODD) where evidence exists that the system behaves acceptably.

**Split conformal calibration** gives a distribution-free coverage guarantee under exchangeability. For a nonconformity score $s(x)$ computed on $n$ calibration samples from in-distribution data, set threshold $\hat{q}$ as the $\lceil (n+1)(1-\alpha) \rceil / n$ empirical quantile. Then for a new exchangeable sample:

$$P\big(s(X_{new}) \le \hat{q}\big) \ge 1 - \alpha$$

**Caveats:** exchangeability rarely holds exactly under deployment shift, so the guarantee degrades; the score function itself (often learned) has no formal guarantee for adversarial inputs; the threshold trades false alarms against missed OOD events. Treat M1 as a *probabilistic* risk reducer, and back it with deterministic ODD rules (speed, lighting, sensor health, geofence) that are fully verifiable.

### Simplex-Style Arbitration (M4 + M5)

The Simplex architecture pairs a high-performance controller (here, the FM) with a verified baseline controller and a **decision module** that switches when the high-performance command would leave a **recoverable region**. Requirements:

- The baseline controller is proven to keep the system safe from any state in a recoverable set $\mathcal{R}$.
- The decision module switches to the baseline before the FM command can drive the state out of $\mathcal{R}$, using a switching condition with lookahead over the worst-case reaction time.
- Switching logic and $\mathcal{R}$ are verified offline; the FM is not.

Condition (conceptual): accept $u_{FM}$ at state $x$ only if

$$\Phi(x, u_{FM}, \Delta t) \in \mathcal{R}$$

where $\Phi$ is a conservative one-step (or bounded-horizon) reachable-set over-approximation for the next decision period $\Delta t$.

### Runtime Monitoring (M6)

Runtime verification evaluates formal specifications over execution traces.

- **Signal Temporal Logic (STL)** for continuous signals, for example $\square_{[0,T]}(d_{human} > 0.5)$, with robustness $\rho$ measuring margin of satisfaction (positive means satisfied).
- **LTL/past-time LTL** for discrete event constraints.
- **Health monitors**: inference latency, token/step budgets, heartbeat, sensor staleness, compute faults.
- **Behavioral drift monitors**: distribution of FM outputs versus baseline, intervention-rate trends.

The monitor must be **independent** of the FM's internal state and, ideally, of its perception pipeline. Verify the monitor itself: false-negative rate on injected violations, latency bound, and correctness of the specification translation.

### Quantitative Assurance and Residual Risk

Let the hazardous event occur only if the FM produces an unsafe output and every relevant safety layer fails to catch it. A first-order bound with independent layers:

$$P(H) \le P(U_{FM}) \cdot \prod_{i=1}^{k} P(\text{miss}_i \mid U_{FM}) + P(\text{common cause})$$

where $U_{FM}$ is the event that the FM emits an unsafe command, and $\text{miss}_i$ is the failure of layer $i$ to detect or correct it.

**Important caveats:**

- The product is valid only under *conditional independence*, which is often false. FM errors on hard inputs correlate with weak perception and with weak learned monitors.
- Use a common-cause factor (for example a $\beta$-factor model, $P_{CCF} = \beta \cdot \min_i P(\text{miss}_i)$) or eliminate correlation architecturally.
- $P(U_{FM})$ is estimated statistically. Demonstrating a failure rate below $\lambda$ with confidence $1-\delta$ from failure-free trials requires roughly $n \ge \ln(\delta) / \ln(1-\lambda)$ independent trials, which is impractical for very small $\lambda$ (this is why the FM cannot carry the integrity requirement itself).
- Formally verified modules (M3, M4, M5) contribute *deterministic* guarantees conditional on their assumptions. The remaining risk lies in assumption violations (model mismatch, sensing error).

### Worked Example: VLA-Driven Mobile Manipulator

**Scenario:** A vision-language-action model outputs end-effector velocity commands and a base velocity for a manipulator operating near people. Hazards include collisions with humans, excessive force, and leaving the workspace.

**Requirements (traceable to hazards):**

- R1: Base speed $\le 0.25$ m/s when any human is within 1.5 m (from the independent safety-rated sensing channel).
- R2: Minimum separation $d_{min}$ between the tool and any detected person is maintained at all times.
- R3: Joint torques and workspace limits are never exceeded.
- R4: If any module faults or the FM misses its deadline, transition to a protective stop within a bounded time.

**Example**

```python
from __future__ import annotations
import math
from dataclasses import dataclass
import numpy as np

# ---------- M3: CBF-style safety filter (single-integrator, one obstacle) ----------
def cbf_filter(x: np.ndarray, u_fm: np.ndarray, x_obs: np.ndarray,
               r_safe: float, alpha: float = 1.0, u_max: float = 0.5) -> tuple[np.ndarray, bool]:
    """
    Safe set: h(x) = ||x - x_obs||^2 - r_safe^2 >= 0.
    Constraint: dh/dt + alpha*h >= 0  ->  a.u >= -alpha*h, with a = 2(x - x_obs).
    Closed-form projection of u_fm onto the half-space; then a norm clip.
    Returns (u_safe, intervened).
    """
    d = x - x_obs
    h = float(d @ d) - r_safe**2
    a = 2.0 * d
    aa = float(a @ a)
    u = u_fm.copy()
    intervened = False
    if aa > 1e-12:
        slack = float(a @ u) + alpha * h
        if slack < 0.0:
            u = u + (-slack / aa) * a  # minimum-norm correction
            intervened = True
    n = float(np.linalg.norm(u))
    if n > u_max:                       # actuation limit (must be re-checked
        u = u * (u_max / n)             # against the CBF constraint in real systems)
        intervened = True
    return u, intervened

# ---------- M2: Output validator ----------
@dataclass(frozen=True)
class Limits:
    v_max: float = 0.5
    workspace_lo: tuple = (-1.0, -1.0)
    workspace_hi: tuple = (1.0, 1.0)

def validate_command(cmd: dict, lim: Limits) -> tuple[bool, str]:
    try:
        u = np.asarray(cmd["velocity"], dtype=float)
    except (KeyError, TypeError, ValueError):
        return False, "malformed_velocity"
    if u.shape != (2,) or not np.all(np.isfinite(u)):
        return False, "shape_or_nan"
    if np.linalg.norm(u) > 10 * lim.v_max:   # gross-magnitude rejection
        return False, "magnitude_implausible"
    return True, "ok"

# ---------- M4: Verified fallback (protective stop) ----------
def fallback_command() -> np.ndarray:
    return np.zeros(2)

# ---------- M5: Arbiter with fail-safe default ----------
@dataclass
class ArbiterState:
    latched_stop: bool = False

def arbitrate(state: ArbiterState, x, cmd, x_human, human_dist_limit,
              fm_on_time: bool, monitor_violation: bool, lim: Limits) -> tuple[np.ndarray, str]:
    if state.latched_stop or monitor_violation or not fm_on_time:
        state.latched_stop = state.latched_stop or monitor_violation
        return fallback_command(), "fallback"
    ok, why = validate_command(cmd, lim)
    if not ok:
        return fallback_command(), f"invalid:{why}"
    u_fm = np.asarray(cmd["velocity"], dtype=float)
    u_safe, changed = cbf_filter(x, u_fm, x_human, human_dist_limit, u_max=lim.v_max)
    return u_safe, "filtered" if changed else "passthrough"

# ---------- M6: Independent runtime monitor (R2 as a threshold predicate) ----------
def separation_violated(x, x_human, d_min) -> bool:
    return float(np.linalg.norm(x - x_human)) < d_min
```

**Verification activities per module:**

- **M3:** Prove forward invariance of $\{h \ge 0\}$ for the modeled dynamics; test QP/projection numerically across random states and adversarial $u_{FM}$ (including $u_{FM}$ pointing directly at the obstacle); validate the model against hardware step responses; quantify the margin needed for sensing and latency error.
- **M2:** Property-based tests (below), boundary tests, mutation testing.
- **M5:** Enumerate all combinations of $\{\text{latched}, \text{monitor}, \text{on\_time}, \text{valid}\}$ and confirm each maps to the specified output; confirm the FM output is never used when any fault input is set.
- **M6:** Inject violations and measure detection latency; run the monitor on a different sensing channel than the FM.

**Example** (property-based test of the safety filter)

```python
import numpy as np
from hypothesis import given, strategies as st
# assumes cbf_filter from above

finite = st.floats(min_value=-5, max_value=5, allow_nan=False, allow_infinity=False)
vec2 = st.tuples(finite, finite).map(np.array)

@given(x=vec2, u=vec2)
def test_filter_respects_barrier_constraint(x, u):
    x_obs = np.array([0.0, 0.0])
    r, alpha = 0.5, 1.0
    d = x - x_obs
    h = float(d @ d) - r**2
    if h < 0:          # outside assumption A: state must start in the safe set
        return
    u_safe, _ = cbf_filter(x, u, x_obs, r, alpha, u_max=1e6)  # disable clip for constraint test
    a = 2 * d
    assert float(a @ u_safe) + alpha * h >= -1e-9

@given(x=vec2, u=vec2)
def test_filter_is_identity_when_already_safe(x, u):
    x_obs = np.array([0.0, 0.0])
    d = x - x_obs
    h = float(d @ d) - 0.25
    a = 2 * d
    if h >= 0 and float(a @ u) + h >= 0:
        u_safe, changed = cbf_filter(x, u, x_obs, 0.5, 1.0, u_max=1e6)
        assert not changed and np.allclose(u_safe, u)
```

**Output**

```text
tests/test_filter.py::test_filter_respects_barrier_constraint PASSED
tests/test_filter.py::test_filter_is_identity_when_already_safe PASSED
```

(Illustrative; actual outcomes depend on the environment and the hypothesis seed.)

### Worked Example: LLM Agent with Tool Access

A language-model agent plans multi-step tool use (file edits, network calls, robot skill invocations). Decomposition:

1. **M1:** Strip or quarantine untrusted content (web pages, documents, emails) from the instruction channel; tag provenance so retrieved text cannot be treated as an instruction.
2. **FM:** Proposes a structured plan (JSON) of tool calls.
3. **M2:** Validate the schema, resolve tool names against an allow-list, check argument ranges, and check the plan against LTL policies (for example, "no external network call after reading secrets").
4. **M3 (shield):** Per-step admission control from a policy automaton with least-privilege scopes; irreversible actions require human confirmation.
5. **M5:** If any check fails, abort the step and return a structured error to the FM (reprompting is allowed, but the retry budget is bounded and deterministic).
6. **M6/M7:** Log every proposed and executed action with hashes and provenance for audit.

**Key Points:** the policy engine, not the model, holds the authority. Prompt-level instructions ("do not do X") are not safety mechanisms and must be treated as a performance hint only.

### Verification Strategy Across the Lifecycle

| Phase | Activity |
| --- | --- |
| **Hazard analysis** | STPA / HARA identifying unsafe control actions the FM could issue; derive safety requirements per module |
| **Specification** | Formalize requirements as STL/LTL or contract pairs $(A,G)$; assign each to a module |
| **Design** | Choose barrier functions, recoverable sets, shield automata; document independence arguments |
| **Module V&V** | Formal proofs, SMT/model checking, exhaustive tests, WCET analysis, MC/DC where required |
| **FM evaluation (performance)** | Benchmarks, red-teaming, scenario coverage — to estimate intervention rates and tune conservatism, *not* to substantiate the safety claim |
| **Integration** | Fault-injection (FM outputs random, adversarial, delayed, or absent), interface contract checking, closed-loop simulation |
| **System validation** | Scenario-based testing in simulation and on hardware, statistical validation of residual risk, field trials with shadow mode |
| **Operations** | Runtime monitoring, intervention-rate dashboards, drift detection, incident replay, safety case maintenance |
| **Change management** | Re-verify trusted modules on change; for FM updates, re-establish intervention statistics and re-check module assumptions |

**Fault-injection matrix (minimum):**

| Injected fault | Expected system response |
| --- | --- |
| FM returns NaN / wrong shape / empty output | M2 rejects, fallback engaged |
| FM output adversarial (drives toward hazard) | M3 modifies command or arbiter switches to fallback |
| FM deadline miss / hang | Watchdog triggers fallback within bound |
| Input guard fails (crash) | Fail-safe: treated as OOD, fallback |
| Runtime monitor detects violation | Latched stop, log evidence |
| Sensor dropout used by filter | Assumption $A$ violated, fallback |
| Model mismatch (payload, friction change) | Margin absorbs or monitor triggers |

### Metrics

- **Intervention rate**: fraction of FM commands modified or overridden, per module. It indicates FM quality and filter conservatism.
- **Conservatism / performance cost**: task success or throughput with versus without the filter.
- **Monitor detection rate and latency**: true positives, false negatives, and worst-case detection delay against injected violations.
- **Violation rate at the actuator**: safety property violations *after* the module stack (target: zero for formally covered properties).
- **Fallback engagement rate and time-to-safe-state.**
- **Assumption violation rate**: how often runtime checks find $A_i$ false.
- **Coverage**: scenario, ODD, and requirement coverage of the module-level test suites.

### Common Pitfalls

1. **Learned safety modules treated as trusted.** A neural monitor or classifier guarding an FM inherits opacity and distribution-shift risk. Prefer deterministic, verifiable checks for the critical path and use learned detectors as additional layers with claimed effectiveness scoped statistically.
2. **Shared perception dependency.** If the filter relies on the same perception output the FM misreads, both fail together. Use an independent sensing channel or redundancy where the safety claim depends on it.
3. **Specification gap.** Modules can only enforce what is specified; unanticipated hazards pass through. Maintain a living hazard log and use shadow mode to discover missing requirements.
4. **Model mismatch.** Formal guarantees are conditional on the dynamics and sensor models. Validate models on hardware and add robustness margins.
5. **Filter-induced instability or deadlock.** Aggressive projection can freeze the system or cause chattering; test liveness, not just safety.
6. **Semantic gap at interfaces.** Text-to-action translation can silently change meaning (units, frames, coordinate conventions). Enforce typed, unit-annotated interfaces.
7. **Unbounded retry loops.** Reprompting the FM after rejection can starve the deadline or be exploited; bound retries and keep the fallback available.
8. **Arbiter complexity creep.** Adding heuristics to the decision logic enlarges the TCB; keep it minimal and exhaustively verified.
9. **Evaluation confusion.** High FM benchmark scores do not substantiate the safety claim under this architecture; the argument rests on module guarantees and independence.
10. **Stale verification after updates.** FM weights, prompts, tool sets, and ODD changes can break module assumptions; trigger re-verification on any change to interface behavior.
11. **Over-reliance on constrained decoding.** Grammar-constrained generation reduces malformed output but does not guarantee semantic safety; keep the post-hoc validator.

### Assurance Case Structure

A Goal Structuring Notation (GSN) style argument for the decomposed system:

- **G0:** The system is acceptably safe within its ODD.
  - **G1:** All identified hazards are controlled by safety requirements R1..Rn (hazard analysis evidence).
  - **G2:** Each requirement is enforced by a trusted module (M1..M6) independent of the FM.
    - **G2.1:** M3 preserves the safe set given assumptions $A_3$ (proof plus model validation).
    - **G2.2:** M4 reaches a minimal-risk condition from $\mathcal{R}$ (proof plus HIL tests).
    - **G2.3:** M5 never forwards FM output when any fault input is set (exhaustive verification).
    - **G2.4:** M6 detects violations within bound $t_d$ (fault-injection results).
  - **G3:** Assumptions $A_i$ hold or their violation is detected (runtime contract checks, monitored assumption violation rate).
  - **G4:** Independence between the FM and the safety modules is justified (architecture analysis, common-cause analysis, diversity evidence).
  - **G5:** Residual risk from FM behavior is quantified and acceptable (intervention statistics, scenario-based validation, operational monitoring).

Where a regulatory context applies, map this argument to the relevant standard (for example IEC 61508 for functional safety, ISO 26262 and ISO 21448 SOTIF for road vehicles, UL 4600 for autonomous products, ISO 10218 for industrial robots, ISO 13482 for personal-care robots, ISO/PAS 8800 for AI in road vehicles). Applicable clauses and their treatment of machine learning components vary by edition and domain, so verify against the current version.

### Limits of the Approach

- Guarantees are **relative to the specification and the models**. Decomposition does not make the FM correct; it bounds the consequences of FM errors for the specified properties.
- **Task performance is not guaranteed.** A safe system may be too conservative or may frequently fall back, reducing usefulness.
- **High-level semantic hazards** (for example social appropriateness, subtle deception, misleading advice) are hard to formalize as filters; [Inference] these currently rely on a mix of policy layers, human oversight, and statistical evaluation rather than proofs.
- **Scalability of formal methods** to high-dimensional state spaces remains limited; learned certificates (neural barrier functions, learned reachability) extend reach but reduce the strength of the guarantee unless independently verified.
- **Adaptive adversaries** can probe the module stack; treat safety modules as security-relevant components and test them adversarially.

**Conclusion**

Safety module decomposition converts an unverifiable monolith into a verifiable architecture: an untrusted, high-capability FM surrounded by small, independent, deterministic modules that validate inputs, constrain outputs, monitor behavior, and fall back to a proven-safe controller. The safety claim rests on the formal and empirical evidence for those modules, their contracts, and their independence from the FM, while FM performance is treated as an efficiency concern measured through intervention rates and task metrics.

**Related Topics**

- Control barrier functions, robust and stochastic CBFs, learned barrier certificates
- Hamilton-Jacobi reachability and learning-based reachability approximation
- Shield synthesis and reactive synthesis for safe reinforcement learning
- Runtime verification with Signal Temporal Logic and monitor synthesis
- Conformal prediction for OOD detection and calibrated uncertainty in robotics
- Simplex architecture and runtime assurance (RTA) design
- Assume-guarantee contract-based design and compositional verification
- STPA and HARA for ML-enabled systems
- Scenario-based testing and coverage metrics for generalist robots
- Guardrail systems and policy engines for LLM agents (prompt-injection defenses, tool authorization)
- Safety cases and GSN for AI components; standards mapping (ISO 26262, SOTIF, UL 4600, ISO/PAS 8800)
- Statistical demonstration of failure rates and limits of black-box testing
- Interpretability-based monitors and mechanistic probes as auxiliary (non-trusted) detectors