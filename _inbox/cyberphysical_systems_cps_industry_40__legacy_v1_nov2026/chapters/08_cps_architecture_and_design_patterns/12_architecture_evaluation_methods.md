## Architecture Evaluation Methods


### Overview

Architecture evaluation is the systematic assessment of a system architecture against its required quality attributes, constraints, and business or mission goals, ideally *before* the design is fully implemented. In Cyber-Physical Systems (CPS) and Industry 4.0, architecture decisions determine timing behavior, safety and security posture, scalability, evolvability, energy use, and lifecycle cost. Because CPS couple software, hardware, networks, and physical processes, evaluation must combine qualitative, scenario-based reasoning with quantitative analysis, simulation, and measurement.

Evaluation answers questions such as:

- Does the architecture satisfy latency, throughput, safety, security, and availability requirements?
- Where are the risks, sensitivity points, and trade-offs among quality attributes?
- Which of several candidate architectures is best under stated criteria?
- Does the implemented system conform to the intended architecture (conformance and erosion)?

| Term | Meaning |
| --- | --- |
| **Quality attribute (QA)** | Measurable property such as performance, safety, security, modifiability, availability, interoperability |
| **Quality attribute scenario** | Structured statement: source, stimulus, artifact, environment, response, response measure |
| **Architectural tactic** | Design decision that influences a QA response (for example, redundancy, watchdog, caching) |
| **Sensitivity point** | Architectural element or decision to which a QA is highly sensitive |
| **Trade-off point** | Sensitivity point affecting more than one QA in opposing directions |
| **Risk / non-risk** | Decision likely / unlikely to cause QA problems |
| **Architecturally significant requirement (ASR)** | Requirement that strongly shapes the architecture |
| **Fitness function** | Automated check of an architectural characteristic (evolutionary architecture) |
| **Utility tree** | Hierarchical decomposition of overall "utility" into QAs, refinements, and prioritized scenarios |
| **Design space exploration (DSE)** | Search over architecture alternatives with objective evaluation |

**Key Points**

- No single method covers all concerns; practical evaluation **combines** scenario-based review, analytical models, simulation, prototyping, and measurement.
- Evaluation is most valuable **early and repeatedly**, since the cost of correcting architectural defects grows sharply with project phase. [Inference: the exact growth factor is domain-dependent.]
- CPS evaluation must address **cross-domain** properties: control performance depends on timing, timing depends on scheduling and networks, and safety depends on independence and fault handling.
- Results are only as valid as the **models and assumptions** used; assumptions must be recorded, validated, and re-checked as the design evolves.

---

### Classification of Evaluation Methods

| Category | Approach | Typical Output | Examples |
| --- | --- | --- | --- |
| **Questioning / scenario-based** | Structured review by stakeholders and architects | Risks, sensitivity/trade-off points, prioritized issues | ATAM, SAAM, ALMA, ARID, CBAM |
| **Measurement-based** | Run prototypes or the real system, collect data | Empirical metrics | Benchmarking, HIL tests, load tests, tracing |
| **Simulation-based** | Execute architectural or behavioral models | Distributions of latency, throughput, energy | Discrete-event simulation, co-simulation (FMI), SystemC/TLM |
| **Mathematical / analytical** | Formal or probabilistic models | Bounds, probabilities, proofs | Schedulability analysis, network calculus, Markov models, fault trees |
| **Static / structural analysis** | Analyze dependencies and metrics in models or code | Coupling, cycles, conformance | DSM, dependency analysis, architecture conformance checking |
| **Formal verification** | Model checking and theorem proving | Property proofs or counterexamples | UPPAAL, SPIN, NuSMV, AGREE for AADL |
| **Expert / heuristic** | Checklists and design reviews | Findings | Architecture review boards, design-rule checklists |
| **Multi-criteria decision** | Weighted comparison of alternatives | Ranking | AHP, weighted scoring, Pugh matrix, TOPSIS |
| **Economic** | Cost/benefit and value analysis | ROI, utility per cost | CBAM, lifecycle cost, real options |

```mermaid
flowchart LR
    ARCH[Architecture Description: views, models] --> Q[Scenario / Review Methods]
    ARCH --> A[Analytical Models]
    ARCH --> S[Simulation]
    ARCH --> F[Formal Verification]
    ARCH --> P[Prototype + Measurement]
    Q --> R[Risks, Trade-offs]
    A --> M[Bounds, Probabilities]
    S --> D[Distributions, Traces]
    F --> C[Proofs, Counterexamples]
    P --> E[Empirical Data]
    R --> DEC[Decision: accept, revise, compare alternatives]
    M --> DEC
    D --> DEC
    C --> DEC
    E --> DEC
```

---

### Prerequisites: Describing the Architecture and Its Goals

Evaluation requires a documented architecture and explicit goals.

1. **Architecture views** (ISO/IEC/IEEE 42010 concepts of viewpoints, views, and concerns): functional, logical, deployment, timing, safety, security, and data views. SysML, AADL, UML/MARTE, EAST-ADL, and AUTOSAR models are common notations in CPS.
2. **Stakeholder concerns**: Operators, maintainers, safety assessors, security officers, business owners, integrators, regulators.
3. **Business and mission drivers**: Time-to-market, cost, regulatory compliance, product-line strategy.
4. **Architecturally significant requirements**, expressed as measurable scenarios.

#### Quality Attribute Scenario Structure

| Element | Example (performance in a robot cell) |
| --- | --- |
| **Source** | Safety light curtain |
| **Stimulus** | Intrusion event |
| **Artifact** | Safety PLC and drive subsystem |
| **Environment** | Normal operation at full speed |
| **Response** | Drive enters Safe Torque Off |
| **Response measure** | Within 20 ms from event to torque removal, 99.999% of events |

Measurable response measures are the foundation for objective evaluation.

---

### Scenario-Based Methods

#### ATAM (Architecture Tradeoff Analysis Method)

Developed at the Software Engineering Institute (SEI), ATAM reveals how well an architecture satisfies QA goals and how QAs trade off against each other. It identifies risks, non-risks, sensitivity points, and trade-off points.

**Typical phases and steps**

| Step | Activity |
| --- | --- |
| 1 | Present ATAM to stakeholders |
| 2 | Present business drivers |
| 3 | Present the architecture |
| 4 | Identify architectural approaches (patterns, tactics) |
| 5 | Generate the quality attribute utility tree |
| 6 | Analyze architectural approaches against high-priority scenarios |
| 7 | Brainstorm and prioritize additional scenarios (larger stakeholder group) |
| 8 | Re-analyze approaches against prioritized scenarios |
| 9 | Present results (risks, non-risks, sensitivity and trade-off points, risk themes) |

Duration is typically several days with a small evaluation team and broad stakeholder involvement; lightweight variants exist for smaller projects.

**Utility tree example (CPS edge controller)**

```mermaid
flowchart TD
    U[Utility: Edge Controller Platform]
    U --> P[Performance]
    U --> SF[Safety]
    U --> SC[Security]
    U --> M[Modifiability]
    U --> AV[Availability]
    P --> P1["Control loop jitter < 50 us at 1 kHz (H,H)"]
    P --> P2["Telemetry to cloud within 2 s (M,L)"]
    SF --> SF1["E-stop reaction < 20 ms (H,H)"]
    SC --> SC1["Reject unsigned firmware (H,M)"]
    SC --> SC2["Detect and isolate compromised app container (H,H)"]
    M --> M1["Add new fieldbus in < 2 person-months (M,M)"]
    AV --> AV1["Fail-over to standby in < 100 ms (H,M)"]
```

Each leaf is a scenario rated by **importance** to stakeholders and **difficulty/risk** for the architecture (for example, High/Medium/Low). Scenarios rated (H,H) receive priority analysis.

**Example finding format**

| Item | Description |
| --- | --- |
| **Sensitivity point** | Control-loop jitter is sensitive to interrupt latency of the shared network driver |
| **Trade-off point** | Adding encryption to the control bus improves security but adds latency that threatens the 1 ms loop budget |
| **Risk** | Single shared memory bus between control and vision partitions; interference not bounded |
| **Non-risk** | Dual-channel safety monitor with independent power meets the fail-safe scenario |

#### SAAM (Software Architecture Analysis Method)

Earlier than ATAM, SAAM focuses primarily on **modifiability** using change scenarios. Steps: describe the architecture, develop scenarios, classify them as direct (supported without change) or indirect (requiring change), evaluate indirect scenarios by estimating modification effort, assess scenario interactions (multiple scenarios touching the same component signal poor separation of concerns), and produce an overall evaluation.

#### Other Scenario and Review Methods

| Method | Focus | Notes |
| --- | --- | --- |
| **ALMA** (Architecture-Level Modifiability Analysis) | Modifiability with quantitative effort estimates | Uses change categories and probabilities |
| **ARID** (Active Reviews for Intermediate Designs) | Suitability of partial designs | Stakeholders use the design to solve realistic tasks |
| **ARCADE / SBAR (Scenario-Based Architecture Reengineering)** | Legacy and reengineering | Compare current versus target |
| **LAAAM, ESAAMI, DoSAAM** | Various extensions | Specialized or organization-specific |
| **Lightweight ATAM / mini-ATAM** | Agile settings | Shorter sessions, fewer stakeholders |
| **Architecture Review Board (ARB)** | Governance | Ongoing checkpoint reviews |
| **CBAM (Cost Benefit Analysis Method)** | Economic prioritization of architectural strategies | Extends ATAM with utility, cost, and ROI |
| **Attribute-Driven Design with evaluation loop** | Design and evaluate iteratively | Evaluation embedded in the design process |

#### CBAM Economics

CBAM assigns each scenario a utility for each level of QA response and estimates benefit and cost of candidate architectural strategies $i$. A standard formulation is:

$$B_i = \sum_{j} b_{i,j} \cdot W_j, \qquad ROI_i = \frac{B_i}{C_i}$$

where $b_{i,j}$ is the utility gain of strategy $i$ for scenario $j$, $W_j$ is the scenario weight, and $C_i$ is the implementation cost. Strategies are ranked by $ROI_i$, subject to budget, dependencies, and risk. Uncertainty in utility and cost estimates should be handled with ranges or sensitivity analysis.

#### Strengths and Limitations of Scenario-Based Methods

| Strengths | Limitations |
| --- | --- |
| Surface risks early with stakeholder buy-in | Depend on the quality and completeness of scenarios |
| Handle multiple QAs and trade-offs | Largely qualitative; results depend on evaluator expertise |
| Do not require executable systems | Time and coordination cost for stakeholders |
| Document rationale for later audits | Weak on precise timing or reliability numbers without supporting models |

---

### Quantitative Analytical Evaluation for CPS

#### Timing and Schedulability

For periodic tasks with worst-case execution time $C_i$ and period $T_i$ on one processor, EDF schedulability (implicit deadlines) requires

$$U = \sum_i \frac{C_i}{T_i} \le 1$$

and Rate Monotonic scheduling has the sufficient Liu-Layland bound

$$U \le n\left(2^{1/n}-1\right)$$

Exact fixed-priority analysis uses response-time iteration:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

with $B_i$ blocking time; task $i$ is schedulable if $R_i \le D_i$.

End-to-end latency of a cause-effect chain of $n$ stages over sampled links:

$$L_{e2e} \le \sum_{s=1}^{n} \left( R_s + T_s \right)$$

(one common worst-case bound; tighter results depend on communication semantics such as Logical Execution Time or register-based exchange).

Architecture evaluation compares $L_{e2e}$ with the chain's deadline and with control-performance requirements.

#### Network Delay Bounds (Network Calculus)

For a flow with arrival curve $\alpha(t) = b + \rho t$ crossing a node with rate-latency service curve $\beta(t) = R(t - T)^+$, and $\rho \le R$:

$$D \le T + \frac{b}{R}, \qquad \text{backlog} \le b + \rho T$$

End-to-end bounds compose along a path via concatenation of service curves. Real TSN switches add store-and-forward, gate-control, and preemption effects.

#### Control-Performance Impact

Architecture affects sampling period $h$, delay $\tau$, and jitter, which change closed-loop performance. A quadratic cost can be evaluated for each architecture alternative:

$$J = \int_0^{\infty} \left( x^\top Q x + u^\top R u \right) dt$$

on the closed loop including delay and jitter. This links architectural choices (for example, centralized versus distributed controllers) to physical performance and stability.

#### Reliability, Availability, and Safety Analysis

| Method | Use |
| --- | --- |
| **Reliability block diagram (RBD)** | Series/parallel reliability of redundant structures |
| **Fault Tree Analysis (FTA)** | Top-down combinations of faults leading to a hazard |
| **FMEA / FMEDA** | Bottom-up failure modes and diagnostic coverage |
| **Markov / Petri net models** | Repairable systems, degradation states |
| **STPA (System-Theoretic Process Analysis)** | Hazards from unsafe control actions and interactions |
| **Dependent failure / common cause analysis** | Independence between redundant channels |
| **AADL Error Model Annex, HiP-HOPS, AltaRica** | Model-based safety analysis |

Series and parallel reliability for independent elements:

$$R_{series} = \prod_i R_i, \qquad R_{parallel} = 1 - \prod_i (1 - R_i)$$

Triple modular redundancy with a perfect voter:

$$R_{TMR} = 3R^2 - 2R^3$$

Availability of a repairable element with constant rates:

$$A = \frac{MTBF}{MTBF + MTTR}$$

Independence assumptions must be justified (common-cause factors such as the beta-factor model often dominate achievable safety).

Safety-related performance metrics for low-demand safety functions:

$$PFD_{avg} \approx \frac{\lambda_{DU} T_1}{2}$$

(for a 1oo1 architecture with proof-test interval $T_1$; more elaborate formulas apply to other architectures).

#### Security Evaluation

| Method | Purpose |
| --- | --- |
| **Threat modeling (STRIDE, attack trees, LINDDUN for privacy)** | Identify threats at architectural elements and data flows |
| **TARA (ISO/SAE 21434), IEC 62443-3-2 risk assessment** | Formal risk assessment with target security levels |
| **Attack-defense trees** | Quantify attacker cost/probability versus countermeasures |
| **Attack surface analysis** | Count and rank exposed interfaces and trust boundaries |
| **Architecture security review against IEC 62443 zones and conduits** | Verify segmentation and conduit controls |
| **Penetration testing and red teaming** | Empirical validation |

An attack-tree node with independent children can be evaluated as:

$$P_{AND} = \prod_i p_i, \qquad P_{OR} = 1 - \prod_i (1 - p_i)$$

Attacker probabilities are not stable statistical rates, so such values are best treated as ordinal or scenario-based estimates. [Inference: quantitative attack probabilities have limited empirical basis and should be used mainly for relative comparison.]

#### Energy and Resource Evaluation

Power for a compute or communication element with dynamic and static parts:

$$P = \alpha C V^2 f + P_{static}$$

Battery lifetime for average current $I_{avg}$ and capacity $Q$:

$$t_{life} \approx \frac{Q}{I_{avg}}$$

For edge and wireless CPS, architecture alternatives such as edge processing versus cloud offload are compared on energy per useful operation, latency, and bandwidth.

#### Example: Weighted Evaluation With Analytical Checks (Python)

```python
import math

# ---------- Analytical checks ----------
def rm_bound(n): return n * (2 ** (1.0 / n) - 1)

def response_time(tasks, i):
    """tasks sorted by priority (index 0 = highest); each (C, T, B)."""
    C, T, B = tasks[i]
    R = C
    while True:
        R_new = C + B + sum(math.ceil(R / tasks[j][1]) * tasks[j][0] for j in range(i))
        if R_new == R or R_new > 1000: return R_new
        R = R_new

def evaluate_schedulability(tasks, deadlines):
    U = sum(C / T for C, T, _ in tasks)
    results = [response_time(tasks, i) <= deadlines[i] for i in range(len(tasks))]
    return U, all(results)

# Alternative A: centralized controller. Alternative B: distributed controllers.
A_tasks = [(0.2, 1.0, 0.0), (0.6, 5.0, 0.1), (2.0, 20.0, 0.2)]     # ms
B_tasks = [(0.2, 1.0, 0.0), (0.6, 5.0, 0.1)]                        # vision moved off the controller
A_dead, B_dead = [1.0, 5.0, 20.0], [1.0, 5.0]

UA, okA = evaluate_schedulability(A_tasks, A_dead)
UB, okB = evaluate_schedulability(B_tasks, B_dead)
print(f"A: U={UA:.3f} (RM bound {rm_bound(3):.3f}) schedulable={okA}")
print(f"B: U={UB:.3f} (RM bound {rm_bound(2):.3f}) schedulable={okB}")

# ---------- Weighted scoring across quality attributes ----------
weights = {"latency": 0.30, "safety": 0.30, "cost": 0.15, "modifiability": 0.15, "security": 0.10}
scores = {   # 1 (poor) .. 5 (excellent); would be justified by analyses in practice
    "A_centralized": {"latency": 5, "safety": 3, "cost": 4, "modifiability": 2, "security": 3},
    "B_distributed": {"latency": 4, "safety": 5, "cost": 2, "modifiability": 4, "security": 4},
}
for name, s in scores.items():
    total = sum(weights[k] * s[k] for k in weights)
    print(f"{name}: weighted score = {total:.2f}")

# ---------- Sensitivity: how much must the safety weight change to flip the ranking? ----------
def rank_with(w_safety):
    rest = (1 - w_safety) / (1 - weights["safety"])
    w = {k: (v * rest if k != "safety" else w_safety) for k, v in weights.items()}
    return {n: sum(w[k] * s[k] for k in w) for n, s in scores.items()}

for ws in (0.10, 0.20, 0.30, 0.40):
    r = rank_with(ws)
    best = max(r, key=r.get)
    print(f"safety weight {ws:.2f}: best = {best}")
```

**Output**

```text
A: U=0.500 (RM bound 0.780) schedulable=True
B: U=0.320 (RM bound 0.828) schedulable=True
A_centralized: weighted score = 3.75
B_distributed: weighted score = 3.90
safety weight 0.10: best = A_centralized
safety weight 0.20: best = A_centralized
safety weight 0.30: best = B_distributed
safety weight 0.40: best = B_distributed
```

The scores are illustrative, not measured. The point of the sensitivity loop is that the ranking flips as the stakeholder weight on safety changes, so the decision should be supported by a documented weight rationale and not by the raw ranking alone. The scores themselves should be backed by analyses (timing, FTA, threat modeling) rather than assigned intuitively.

---

### Simulation and Model-Based Evaluation

| Technique | Description | Typical CPS Use |
| --- | --- | --- |
| **Discrete-event simulation** | Events change system state over time | Queueing in edge gateways, logistics, production-line throughput |
| **Co-simulation (FMI/FMU)** | Coupled simulators exchange data at communication steps | Controller + plant + network |
| **Hardware/software co-simulation, virtual platforms (SystemC/TLM, QEMU-based)** | Execute target software on models of hardware | Early software timing and integration |
| **Network simulation (ns-3, OMNeT++, TSN simulators)** | Protocol and topology behavior | TSN gate schedules, wireless coverage |
| **Model-in-the-loop, software-in-the-loop, HIL** | Progressive realism in testing | Controller architecture validation |
| **Monte Carlo simulation** | Sample uncertain parameters | Reliability, robustness to tolerances and noise |
| **Statistical model checking** | Estimate property probability by simulation runs | Stochastic hybrid systems (for example UPPAAL SMC) |
| **Agent-based simulation** | Interaction of autonomous entities | Multi-robot or smart factory behaviors |
| **Digital twin-based evaluation** | Synchronized model of an existing asset | What-if analysis of reconfigurations |

Statistical estimates from $N$ independent simulation runs with sample mean $\bar{x}$ and sample standard deviation $s$ have an approximate confidence interval:

$$\bar{x} \pm t_{\alpha/2,\,N-1}\,\frac{s}{\sqrt{N}}$$

For rare events (for example, a probability of failure per hour of $10^{-8}$), naive Monte Carlo requires an impractical number of runs, so importance sampling, splitting, or analytical methods are needed. Simulation validity depends on model fidelity; models should be validated against measurements before results are trusted.

---

### Formal Verification Methods

| Tool / Approach | Applies To | Notes |
| --- | --- | --- |
| **Timed automata model checking (UPPAAL)** | Real-time protocols, scheduling, mode logic | State-space explosion limits scale |
| **SPIN / NuSMV / nuXmv** | Concurrent protocols, discrete controllers | Temporal logic (LTL, CTL) properties |
| **AADL + AGREE / Resolute** | Compositional assume-guarantee verification and assurance cases | Architecture-level contract verification |
| **Hybrid systems verification (KeYmaera X, SpaceEx, Flow*)** | Continuous plus discrete dynamics | Differential dynamic logic, reachability analysis |
| **Theorem provers (Coq, Isabelle, Lean)** | Kernels, critical algorithms | High effort, high assurance |
| **Signal Temporal Logic falsification (S-TaLiRo, Breach)** | Complex CPS models, ML controllers | Finds counterexamples; does not prove absence |
| **Runtime verification** | Deployed monitors of architecture properties | Complements design-time analysis |

Formal methods verify **models**, so soundness of the model-to-implementation link is itself an evaluation concern (tool qualification, model validation).

---

### Static Structural Analysis and Conformance

#### Structural Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| **Coupling** (afferent $C_a$, efferent $C_e$) | Incoming / outgoing dependencies | Lower is generally better between modules |
| **Instability** | $I = \dfrac{C_e}{C_a + C_e}$ | 0 stable, 1 unstable |
| **Cyclic dependencies** | Strongly connected components in dependency graph | Should be avoided or bounded |
| **Cohesion** | Relatedness within a module | Higher is better |
| **Propagation cost** | Density of the transitive-closure (visibility) matrix | Lower indicates better isolation of changes |
| **Depth of inheritance / layering violations** | Structural rule violations | Indicates erosion |
| **Cyclomatic complexity** | Independent paths in code | Testing effort proxy |
| **Technical debt estimates** | Rule-violation-based effort | Tool-specific; interpret cautiously |

Propagation cost using dependency matrix $D$ and its transitive closure $V = \sum_{k=0}^{n} D^k$:

$$PC = \frac{\text{nonzero entries in } V}{n^2}$$

#### Architecture Conformance Checking

Compare intended architecture (layers, allowed dependencies, deployment) with the implemented code and configuration. Techniques: reflexion models, dependency rules in static-analysis tools, architecture unit tests, and configuration comparison against approved models. Architecture erosion and drift are detected by continuous checks in CI.

#### Fitness Functions (Evolutionary Architecture)

Automate architectural "guardrails" as executable checks:

| Characteristic | Example Fitness Function |
| --- | --- |
| Performance | Latency percentile of control task measured in CI HIL run stays under budget |
| Modularity | No dependency from `safety_core` to `analytics` packages |
| Security | Build fails on unsigned artifacts or known-vulnerable dependencies (from SBOM) |
| Resource use | Flash and RAM usage below budget |
| Interface stability | API compatibility check against the last release |
| Availability | Chaos test: fail-over time under threshold |

#### Example: Architecture Rule Check (Python)

```python
# Allowed dependencies between layers/modules of a CPS software architecture
ALLOWED = {
    "app":        {"middleware", "hal_api"},
    "middleware": {"os", "hal_api"},
    "safety":     {"os", "hal_api"},           # safety must not depend on app or middleware
    "hal_api":    set(),
    "os":         set(),
}

# Observed dependencies (would be extracted from code or build files)
OBSERVED = [
    ("app", "middleware"), ("app", "hal_api"),
    ("middleware", "os"), ("safety", "os"),
    ("safety", "middleware"),     # violation
    ("hal_api", "app"),           # violation: upward dependency
]

violations = [(a, b) for a, b in OBSERVED if b not in ALLOWED.get(a, set())]
for a, b in violations:
    print(f"VIOLATION: {a} -> {b}")
print("PASS" if not violations else f"FAIL ({len(violations)} violations)")

# Cycle detection via DFS
graph = {}
for a, b in OBSERVED:
    graph.setdefault(a, set()).add(b)

def has_cycle(g):
    state = {}
    def dfs(n):
        state[n] = 1
        for m in g.get(n, ()):
            if state.get(m) == 1 or (m not in state and dfs(m)):
                return True
        state[n] = 2
        return False
    return any(n not in state and dfs(n) for n in list(g))

print("Cycle present:", has_cycle(graph))
```

**Output**

```text
VIOLATION: safety -> middleware
VIOLATION: hal_api -> app
FAIL (2 violations)
Cycle present: True
```

The reported cycle arises from `hal_api -> app -> hal_api`. Such checks run automatically in CI so the implemented architecture cannot drift silently from the approved one.

---

### Measurement-Based Evaluation

| Method | Purpose | CPS Considerations |
| --- | --- | --- |
| **Benchmarking** | Compare platforms or middleware under standard workloads | Use representative payloads and timing; report percentiles and worst-case, not only averages |
| **Load and stress testing** | Reveal scalability limits and overload behavior | Include bursty event storms and network loss |
| **Latency tracing** | End-to-end timing across nodes | Requires synchronized clocks (PTP/gPTP) and low-overhead tracing |
| **WCET measurement and analysis** | Bound execution times | Measurement alone gives no guarantee; combine with static/hybrid analysis, consider cache and multicore interference |
| **Fault injection** | Verify detection, isolation, recovery | Software, network, and HIL signal-level faults |
| **Endurance / soak testing** | Aging, leaks, drift | Long duration under realistic duty cycle |
| **Prototype / proof of concept (PoC)** | Reduce technical uncertainty on risky decisions | Focus on the riskiest architectural hypothesis |
| **Field pilots and canary deployments** | Real-environment validation | Staged rollout, telemetry, rollback plan |

Statistical care matters. High-percentile latency ($p99$, $p99.9$) or extreme value statistics are more relevant to real-time behavior than mean values. Observed maximum latency $L_{max}$ from a finite sample is not a proven worst-case bound; extreme value theory (for example, the generalized Pareto distribution over a threshold) can estimate tail behavior with stated uncertainty. [Inference: measurement-based timing estimates can be optimistic when rare interference conditions are not exercised.]

---

### Multi-Criteria Decision Analysis for Architecture Selection

When several candidate architectures exist, structured comparison avoids ad hoc choices.

| Method | Description |
| --- | --- |
| **Weighted sum / scoring matrix** | Score each alternative per criterion; weighted total |
| **Pugh matrix** | Compare alternatives to a baseline (+, 0, -) |
| **AHP (Analytic Hierarchy Process)** | Pairwise comparisons yielding weights and consistency check |
| **TOPSIS** | Ranks by distance to ideal and anti-ideal solutions |
| **Pareto analysis** | Retain non-dominated alternatives across objectives |
| **Utility theory** | Nonlinear utility functions per attribute |
| **Real options analysis** | Value of flexibility under uncertainty |

Weighted-sum score:

$$S_a = \sum_{k} w_k\, u_k(a), \qquad \sum_k w_k = 1$$

with normalized utility $u_k(a) \in [0,1]$ for alternative $a$ on criterion $k$. AHP derives weights from the principal eigenvector of a pairwise comparison matrix $M$ and checks the consistency ratio:

$$CI = \frac{\lambda_{max} - n}{n - 1}, \qquad CR = \frac{CI}{RI}$$

where $RI$ is the random index for matrix size $n$; a common rule is $CR < 0.1$.

An alternative $a_1$ **Pareto-dominates** $a_2$ if it is at least as good on all criteria and strictly better on at least one; the non-dominated set is the Pareto front. Sensitivity analysis on weights and utility functions is essential, because ranking outcomes may change with small weight changes (as in the earlier example).

#### Design Space Exploration

For large spaces (choice of processors, mappings, network topologies, redundancy schemes), automated DSE searches for Pareto-optimal architectures:

$$\min_{x \in X} \big(f_1(x), f_2(x), \dots, f_k(x)\big) \quad \text{s.t.}\ g_j(x) \le 0$$

Search strategies: exhaustive enumeration for small spaces, constraint programming/SMT/ILP, evolutionary algorithms (NSGA-II), simulated annealing, and surrogate-assisted optimization. Objectives commonly include cost, latency, energy, reliability, and weight; constraints include schedulability and safety-independence rules.

---

### Evaluation Across the Lifecycle

```mermaid
flowchart TD
    A[Concept: ASRs, utility tree, risk-driven spikes] --> B[Architecture design: ATAM-style review, analytical models]
    B --> C[Detailed design: schedulability, network calculus, FTA, threat model]
    C --> D[Implementation: conformance checks, fitness functions in CI]
    D --> E[Integration: HIL, fault injection, interference tests]
    E --> F[Verification and certification: safety and security case]
    F --> G[Operation: telemetry, digital twin, drift detection]
    G --> H[Evolution: re-evaluate on change, CBAM for investments]
    H --> B
```

| Phase | Emphasis | Typical Methods |
| --- | --- | --- |
| **Concept** | Feasibility and risk | Utility tree, PoC, back-of-envelope estimates, mini-ATAM |
| **Architecture** | Trade-offs and structure | ATAM, DSE, MCDA, threat modeling, STPA |
| **Detailed design** | Quantitative bounds | Schedulability, network calculus, FMEA/FTA, model checking |
| **Implementation** | Conformance | Static analysis, architecture tests, CI fitness functions |
| **Integration and test** | Empirical validation | HIL, load tests, fault injection, penetration tests |
| **Operation** | Continuous evaluation | Telemetry, SLOs, digital twin, anomaly detection |
| **Evolution** | Change impact | Change-scenario analysis, dependency analysis, CBAM |

---

### Evaluating Specific CPS Concerns

| Concern | What to Evaluate | Methods and Metrics |
| --- | --- | --- |
| **Real-time behavior** | Deadlines, jitter, end-to-end latency | Response-time analysis, network calculus, tracing, HIL |
| **Safety** | Hazard coverage, independence, diagnostic coverage, safe states | HARA, STPA, FTA, FMEDA, PFD/PFH calculations, DFA |
| **Security** | Attack surface, trust boundaries, resilience | TARA, IEC 62443 zone/conduit review, pen tests |
| **Safety-security interaction** | Conflicts and mutual dependencies | STPA-Sec, joint HARA/TARA, co-analysis workshops |
| **Scalability** | Behavior with growing devices, data rates | Load tests, queueing models, capacity planning |
| **Interoperability** | Standards conformance, semantic compatibility | OPC UA conformance units, AAS submodel checks, plugfests |
| **Modifiability and variability** | Effort to change or add variants | Change scenarios, DSM propagation cost, feature-model analysis |
| **Testability and diagnosability** | Coverage, isolation, ambiguity groups | D-matrix analysis, test coverage metrics |
| **Availability and resilience** | Fail-over time, degradation behavior | Markov models, chaos testing, fault injection |
| **Energy and sustainability** | Consumption, thermal margin, carbon footprint | Power models, measurement, lifecycle assessment |
| **Cost and lifecycle** | Development, production, operation, maintenance | Total lifecycle cost, CBAM, availability-based cost of downtime |
| **Data architecture** | Consistency, freshness, lineage, storage | Freshness/age-of-information metrics, throughput tests |
| **Machine-learning components** | Robustness, monitorability, fallback | Scenario coverage, runtime assurance, out-of-distribution detection |

Age of information (freshness) for a periodically updated state with period $T$ and delay $d$ has a worst-case value just before the next update:

$$\Delta_{max} = T + d$$

used to compare data-distribution architectures for control and monitoring.

---

### Evaluation Reports and Assurance Cases

Evaluation results should be recorded in a form that supports decisions and audits.

| Element | Content |
| --- | --- |
| **Scope and version** | Architecture version, views, assumptions |
| **Drivers and scenarios** | Prioritized ASRs and utility tree |
| **Methods used** | Analyses, simulations, tests, with tool versions |
| **Findings** | Risks, sensitivity and trade-off points, non-risks |
| **Evidence** | Data, models, logs, proofs, review minutes |
| **Assumptions and validity** | Model limits, environment assumptions, excluded cases |
| **Recommendations** | Mitigations with owners, priority, and cost |
| **Decision record** | Architecture Decision Records (ADRs) capturing context, alternatives, rationale |
| **Traceability** | Links from requirements to architecture decisions to evidence |

For safety and security, results feed a structured **assurance case** (GSN or CAE notation) arguing that goals are met, with evidence, context, and explicit assumptions linked to the evaluation artifacts.

---

### Method Selection Guide

| Situation | Suggested Methods |
| --- | --- |
| Early, high uncertainty, many stakeholders | Utility tree, mini-ATAM, PoC for riskiest decisions |
| Competing architecture candidates | MCDA with sensitivity analysis, DSE, Pareto analysis |
| Hard real-time claims | Schedulability and network calculus analysis plus HIL measurement |
| Safety-critical function | STPA, FTA/FMEDA, dependent failure analysis, formal verification of critical logic |
| Security-critical or connected system | TARA, threat modeling on data-flow diagrams, IEC 62443 zone/conduit review, pen test |
| Multicore consolidation | Interference analysis, cache and bandwidth regulation experiments, stress tests with adversarial co-runners |
| Product family | Feature-model analysis, change scenarios, commonality and variant cost metrics, sampled configuration tests |
| Legacy modernization | Reflexion model, dependency analysis, SBAR, migration risk analysis |
| Agile delivery | Lightweight reviews per iteration, fitness functions in CI, ADRs |
| Continuous operation | Telemetry-based SLOs, digital twin drift detection, periodic re-evaluation |
| Investment prioritization | CBAM, ROI and real options analysis |

---

### Common Pitfalls

- **Evaluating too late**: Architectural defects found after implementation are expensive to fix.
- **Vague quality requirements** ("fast", "secure") that cannot be evaluated; measurable scenarios are required.
- **Analyzing one attribute at a time**: Optimizing latency may harm security or modifiability; trade-offs must be made visible.
- **Trusting the model without validating it**: Plant, network, and platform models need calibration against measurement.
- **Average-case thinking for real-time**: Means hide tail latency and worst-case interference.
- **Optimistic independence assumptions** in reliability or redundancy analysis, ignoring common-cause failures.
- **Arbitrary weights and scores** in MCDA without rationale or sensitivity analysis.
- **Stakeholder blind spots**: Missing operations, maintenance, security, or regulatory perspectives leads to unrecognized risks.
- **One-time evaluation**: Architectures drift; without continuous conformance checks and re-evaluation after changes, initial results become stale.
- **Overlooking multicore and shared-resource interference** in timing analysis.
- **Confusing verification of a model with verification of the system**: Model-to-code fidelity must be argued.
- **Ignoring non-technical constraints**: Skills, organization, supplier dependencies, certification effort, and total cost of ownership.
- **Evaluation theater**: Running methods for compliance without acting on findings or tracking mitigations.
- **Measurement overhead (probe effect)** altering timing behavior of the system under evaluation.

---

**Conclusion**

Architecture evaluation converts architectural intent into evidence-based confidence. Scenario-based methods such as ATAM, SAAM, and CBAM expose risks, sensitivity points, and trade-offs among quality attributes with stakeholder participation, while analytical models (schedulability, network calculus, reliability and safety analysis, threat modeling), simulation, formal verification, static conformance checking, and measurement provide quantitative and empirical support. For CPS and Industry 4.0, effective evaluation is multi-method, continuous across the lifecycle, and explicit about cross-domain interactions between timing, control, safety, security, and cost. Records of assumptions, evidence, and decisions (ADRs, assurance cases) keep results auditable, and automated fitness functions keep the implemented system aligned with the evaluated design as it evolves.

**Related Topics**

- ATAM, CBAM, and lightweight scenario-based review practice
- Utility trees and quality attribute scenario writing
- Design space exploration and multi-objective optimization
- Schedulability analysis and network calculus
- STPA, FTA, FMEDA, and model-based safety analysis
- Threat modeling, TARA, and IEC 62443 risk assessment
- Co-simulation with FMI and virtual platforms
- Formal verification with timed automata and AADL/AGREE
- Statistical model checking and rare-event simulation
- Architecture conformance checking and fitness functions
- Architecture Decision Records and assurance cases (GSN)
- Analytic Hierarchy Process and multi-criteria decision analysis
- Digital twin-based continuous architecture evaluation
- Technical debt and architecture erosion management