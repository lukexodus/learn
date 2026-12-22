## Set Based Design


### Overview

Set-Based Design (SBD), also called Set-Based Concurrent Engineering (SBCE), is a design approach in which the team develops and communicates *sets* of alternatives for each subsystem or design decision, and progressively eliminates inferior or infeasible alternatives as evidence accumulates, rather than selecting a single "best" concept early and iterating on it. Commitment is delayed until the last responsible moment, and it is made by narrowing sets, not by picking a point.

The contrast is with **point-based design** (also called point-based concurrent engineering), in which a single concept is chosen early, then refined and repaired through iteration when downstream analysis reveals problems. SBD is most commonly associated with the Toyota Product Development System as described by Ward, Liker, Cristiano, and Sobek in the 1990s, and has since been adopted and adapted in aerospace, naval architecture, automotive, and systems engineering programs (including work under the Systems Engineering Research Center on SBD for defense acquisition). [Inference: specific practices at any given company are reconstructed from published case studies and vary across sources.]

In Systems Architecture & Design for robotics and automation, SBD applies to problems where subsystem interfaces are coupled and early commitment is risky: choosing joint actuator families, sensor and compute suites, gripper concepts, communication topologies, structural layouts, or control architectures while requirements and performance models are still maturing.

**Key Points**

- SBD keeps multiple alternatives alive per subsystem, communicates *ranges* across interfaces, and eliminates options based on evidence and explicit criteria.
- Its central bet is that the cost of carrying extra options for a while is less than the expected cost of rework from committing to the wrong point too early.
- SBD is not "never deciding" and not "exploring forever": it requires a convergence schedule with defined decision gates.
- It works best under high uncertainty, tightly coupled interfaces, expensive late change, and cheap-enough option evaluation. It is a poor fit when alternatives are very expensive to develop in parallel or when the design space is already well understood.
- SBD complements, rather than replaces, MCDA, Pugh matrices, design space exploration, and Pareto analysis: those methods provide the elimination logic.

---

### Point-Based versus Set-Based Design

```mermaid
flowchart LR
    subgraph PB["Point-Based Design"]
        P1["Early single concept choice"] --> P2["Detailed design"]
        P2 --> P3["Integration reveals conflict"]
        P3 --> P4["Rework: redesign or patch"]
        P4 --> P2
    end
    subgraph SB["Set-Based Design"]
        S1["Multiple concepts per subsystem"] --> S2["Analyze and test: eliminate dominated or infeasible options"]
        S2 --> S3["Narrowed sets with communicated ranges"]
        S3 --> S4["Converge at decision gates"]
        S4 --> S5["Single detailed design"]
    end
```

| Aspect | Point-based | Set-based |
| --- | --- | --- |
| Alternatives per decision | One, chosen early | Several, kept until evidence supports elimination |
| Communication across interfaces | Specific values ("the arm is 6.5 kg") | Ranges and feasible regions ("the arm will be 5.5 to 7.5 kg") |
| Convergence mechanism | Iteration and repair of one design | Elimination of options, then refinement of survivors |
| Risk of late discovery | High; problems appear at integration | Lower; infeasible regions are found early across the set |
| Early effort | Lower | Higher (parallel analysis and prototypes) |
| Late rework | Often high | Intended to be lower |
| Commitment timing | Early | Last responsible moment |
| Knowledge capture | Often tied to the chosen design | Trade-off curves and limits reusable across programs |

The net advantage depends on the relative cost of parallel exploration versus rework. This can be framed as an expected-cost comparison.

$$E[C_{point}] = C_{explore,1} + p_{fail}\,C_{rework}, \qquad
E[C_{set}] = C_{explore,k} + p_{fail}'\,C_{rework}'$$

where $k$ is the number of alternatives carried, $p_{fail}' < p_{fail}$ is the reduced probability of late failure, and $C_{rework}'$ is usually smaller because decisions are made later with more information. SBD is favored when $E[C_{set}] < E[C_{point}]$. These probabilities and costs are rarely known precisely, so the comparison is used qualitatively or with sensitivity analysis.

---

### Core Principles

The principles below follow the commonly cited formulation of SBCE, with adaptations for systems engineering.

| Principle | Description |
| --- | --- |
| Define feasible regions | Each function or subsystem defines the region of the design space it considers feasible, rather than a single point |
| Explore multiple alternatives in parallel | Keep several concepts alive and analyze them concurrently |
| Communicate sets | Share ranges and constraints across teams, so that teams can converge on compatible intersections |
| Find the intersection | Identify regions where the feasible sets of interacting subsystems overlap; those are robust design choices |
| Establish feasibility before commitment | Confirm that a region of the space works before narrowing to a point |
| Stay within sets until convergence | Do not decide beyond what the evidence supports; narrow gradually |
| Seek conceptual robustness | Prefer options that remain acceptable under variation in requirements and parameters |
| Integrate by intersection, not iteration | Combine subsystem sets at defined synchronization points |
| Set standards and gates | Converge to decisions at planned milestones, with explicit criteria |

**Intersection of sets**

If subsystem $i$ has a feasible set $\mathcal{F}_i$ of design variables (with interface variables shared), the set of jointly feasible designs is:

$$\mathcal{F}_{sys} = \bigcap_{i=1}^{m} \mathcal{F}_i$$

Decisions that fall in $\mathcal{F}_{sys}$ are compatible with every subsystem's constraints. An empty intersection means the current sets are inconsistent, which is discovered early, when options remain, rather than at integration.

---

### The Set-Based Process

```mermaid
flowchart TD
    A["Define system requirements and decision gates"] --> B["Decompose: identify subsystems and interfaces"]
    B --> C["Generate alternative sets per subsystem"]
    C --> D["Define evaluation criteria and hard constraints"]
    D --> E["Analyze, simulate, and prototype each alternative"]
    E --> F["Eliminate infeasible and dominated alternatives"]
    F --> G["Share surviving ranges across interfaces"]
    G --> H["Compute intersections and check compatibility"]
    H --> I{"Decision gate: sets small enough?"}
    I -- "No" --> J["Narrow further: more analysis or tests"]
    J --> E
    I -- "Yes" --> K["Commit: select final alternative per subsystem"]
    K --> L["Detailed design and verification"]
```

#### Step 1: Frame the Decisions

Identify which decisions are expensive to reverse and which are cheap, and where interfaces couple subsystems. SBD effort should concentrate on decisions with high uncertainty and high cost of change. Cheap, reversible decisions can be made point-wise.

#### Step 2: Generate Alternative Sets

Produce diverse alternatives, including different architectures (not only parameter variations), commercial options, and at least one lower-risk fallback. Diversity matters, because a set of near-identical options adds cost without reducing risk.

#### Step 3: Define Elimination Criteria

State in advance what evidence eliminates an option:

- Violates a hard constraint (safety, interface, regulatory).
- Dominated by another option on all relevant criteria.
- Infeasible under analysis or test at the expected operating range.
- Unacceptable risk with no credible mitigation.
- Cost or schedule exceeds allocation with no path to recovery.

Elimination should be documented with its evidence so that the rationale survives team turnover.

#### Step 4: Analyze and Test in Parallel

Use low-fidelity models to screen broadly, then higher fidelity or prototypes for survivors, consistent with a multi-fidelity design space exploration strategy. Check that low-fidelity rankings correlate with high-fidelity rankings before using them to eliminate options.

#### Step 5: Communicate Ranges

Interface documents specify permitted ranges (mass, power, envelope, latency, connector and protocol options), and each team designs so that its options remain compatible with the other side's set, not with a single number.

#### Step 6: Converge at Gates

Convergence follows a schedule. At each gate the set shrinks, and the last responsible moment for each decision is defined by when delay would begin to cost more than commitment.

---

### Set Representation and Elimination Logic

#### Representing Sets

| Representation | Use |
| --- | --- |
| Discrete list of concepts | Architecture-level alternatives (actuator families, sensor suites) |
| Intervals on continuous variables | Parameter ranges (link length 0.4 to 0.7 m) |
| Constraint-defined regions | Feasible sets defined by inequalities from models |
| Trade-off curves and Pareto fronts | Capability envelopes of an alternative across objectives |
| Probabilistic sets | Distributions over parameters when uncertainty is characterized |

#### Interval Compatibility

For an interface quantity $q$ (for example, available electrical power) with subsystem A's set $[a_{lo}, a_{hi}]$ (what A can supply) and subsystem B's set $[b_{lo}, b_{hi}]$ (what B needs), compatibility requires overlap:

$$[a_{lo}, a_{hi}] \cap [b_{lo}, b_{hi}] \neq \emptyset$$

The overlap region is the set of values that both sides can accept, which defines the interface specification once convergence is reached.

**Example**

A mobile manipulator's power subsystem can supply the arm with 100 to 220 W peak depending on battery and converter options. The arm's candidate actuator families need peak power between 140 W and 260 W. The intersection is 140 to 220 W. The arm team can therefore reject any actuator option needing more than 220 W, and the power team can reject converter options supplying less than 140 W. Neither team has committed to a single value, yet both have pruned their sets.

#### Dominance and Pareto Elimination

An alternative dominated by another on every criterion (within uncertainty) can be eliminated. Dominance is checked under the uncertainty in the evaluation: an alternative should be eliminated only if the dominance holds across the assessed uncertainty range, since eliminating on nominal values discards options that may prove best.

$$A \text{ dominates } B \iff f_j(A) \le f_j(B)\ \forall j \text{ and } f_j(A) < f_j(B) \text{ for some } j$$

(for minimization objectives), with robust dominance requiring this to hold for all plausible parameter values within the uncertainty set.

```python
import numpy as np

def robust_dominance_eliminate(F_lo, F_hi):
    """
    F_lo, F_hi: (m, k) arrays of optimistic and pessimistic objective values
    (minimization) for m alternatives. Alternative b is eliminated if some
    alternative a has pessimistic values <= b's optimistic values on all
    objectives and strictly better on at least one (robust dominance).
    Returns boolean mask of survivors.
    """
    F_lo = np.asarray(F_lo, dtype=float)
    F_hi = np.asarray(F_hi, dtype=float)
    m = F_lo.shape[0]
    survive = np.ones(m, dtype=bool)
    for b in range(m):
        for a in range(m):
            if a == b:
                continue
            if np.all(F_hi[a] <= F_lo[b]) and np.any(F_hi[a] < F_lo[b]):
                survive[b] = False
                break
    return survive

# Objectives: cost ($k), energy per task (Wh); ranges reflect estimate uncertainty
F_lo = [[10, 38], [16, 30], [24, 55], [12, 60]]
F_hi = [[14, 45], [21, 38], [30, 68], [15, 72]]
print(robust_dominance_eliminate(F_lo, F_hi))
```

In this illustrative data the fourth alternative is eliminated because alternative 1 is robustly better on both objectives even when its estimates are pessimistic and the fourth's are optimistic. Robust dominance is a strict test, so it eliminates fewer alternatives than nominal dominance, which is the intended conservative behavior.

#### Feasibility Screening

A constraint-based screen removes alternatives whose feasible region is empty:

$$\mathcal{F}_i = \{\mathbf{x} \in \mathcal{X}_i : g_j(\mathbf{x}) \le 0\ \forall j\}$$

If $\mathcal{F}_i = \emptyset$ under a validated model over the plausible operating range, the alternative is eliminated. The conclusion is only as valid as the model, and models used for elimination should be validated over the range in which they are being trusted.

---

### Communicating Sets Across Teams

Communication is where SBD most often succeeds or fails.

| Practice | Purpose |
| --- | --- |
| Interface control documents with ranges | Replace point values with permitted intervals and options |
| Trade-off curves shared between teams | Let neighbors see what each additional unit of one resource buys |
| Shared feasibility maps | Visualize where sets overlap and where they conflict |
| Regular synchronization events | Force sets to be reconciled and narrowed at defined times |
| Decision log | Record eliminations, evidence, owners, and dates |
| Explicit "who may narrow what" rules | Prevent one team from unilaterally shrinking a range that others rely on |

Teams narrow their own sets freely within their scope, but a change that shrinks a shared interface range is a negotiated event, since it may eliminate another team's options.

**Example: Interface Range Record**

```markdown
### Interface: Arm ↔ Power Subsystem

**Quantity**: Peak electrical power to arm
**Power team set**: 100 to 220 W (options: converter A, B, C)
**Arm team set**: 140 to 260 W (actuator families X, Y, Z)
**Current intersection**: 140 to 220 W
**Next narrowing gate**: Preliminary design review
**Pending evidence**: Measured peak current of actuator family Y;
converter C thermal test
**Owner of narrowing decision**: Systems engineering
```

---

### Convergence and Decision Timing

#### Last Responsible Moment

A decision should be delayed until the point at which further delay eliminates an important alternative or increases cost. Delay has value because information arrives over time, and it has cost because downstream work waits.

The expected value of delaying can be framed with the value of information: if additional analysis or testing will resolve uncertainty that affects which alternative is best, the benefit is bounded by:

$$EVPI = E\!\left[\max_i v(A_i, \mathbf{s})\right] - \max_i E\!\left[v(A_i, \mathbf{s})\right]$$

where $v(A_i, \mathbf{s})$ is the value of alternative $A_i$ in uncertain state $\mathbf{s}$. If the cost of delay exceeds this value, commit earlier.

#### Convergence Schedule

| Gate | Typical set state | Activity |
| --- | --- | --- |
| Concept | Wide sets, many architectures | Broad screening with low-fidelity models |
| Preliminary design | Reduced sets, feasible regions mapped | Analysis and prototypes of survivors |
| Critical design | Small sets, often a single option per subsystem | Commit, freeze interfaces, detailed design |
| Post-commit | Single design | Verification; retain a fallback only where risk warrants it |

The number of alternatives remaining should decline on a planned trajectory. If the count is not decreasing at the expected rate, either the evidence is insufficient (invest in more analysis), the criteria are unclear (revisit them), or the team is avoiding decisions (escalate).

```python
from dataclasses import dataclass
from typing import Dict, List

@dataclass
class Alternative:
    name: str
    status: str = "active"       # "active" | "eliminated" | "selected"
    reason: str = ""

@dataclass
class DecisionSet:
    subsystem: str
    alternatives: List[Alternative]

    def active(self):
        return [a for a in self.alternatives if a.status == "active"]

    def eliminate(self, name: str, reason: str):
        for a in self.alternatives:
            if a.name == name and a.status == "active":
                a.status, a.reason = "eliminated", reason
                return
        raise KeyError(f"No active alternative named {name}")

def convergence_report(sets: Dict[str, DecisionSet], gate: str, max_active: int):
    """Flag subsystems whose set is still larger than the gate allows."""
    report = {}
    for name, ds in sets.items():
        n = len(ds.active())
        report[name] = {"active": n, "on_track": n <= max_active}
    return {"gate": gate, "subsystems": report}

arm = DecisionSet("arm actuator", [Alternative("X"), Alternative("Y"), Alternative("Z")])
arm.eliminate("Z", "Peak power 275 W exceeds 220 W interface limit")
print(convergence_report({"arm": arm}, gate="PDR", max_active=2))
```

The tracker is a minimal record of elimination decisions with reasons. It supports the audit trail and the convergence trend, and real programs would add evidence links, owners, and dates.

---

### Combining SBD with Other Trade Study Methods

SBD provides the process; other methods provide elimination and selection logic.

| Method | Role within SBD |
| --- | --- |
| Hard-constraint screening | First elimination pass; pass/fail |
| Pugh matrix | Early screening and generation of hybrid concepts within a set |
| Design space exploration | Maps feasible regions and generates Pareto fronts for each alternative |
| Multi-objective optimization | Characterizes each alternative's trade-off envelope for sharing across teams |
| Sensitivity and uncertainty analysis | Determines which uncertainties justify keeping options open and supports robust dominance |
| Weighted scoring, AHP, TOPSIS | Final selection among survivors at convergence gates |
| Margins and design reserves | Ranges shared across interfaces double as margin allocations |
| Make versus buy | Some alternatives in each set are commercial options; their evaluation includes supplier evidence |

**Example: Gripper Selection with SBD**

A bin-picking cell must handle varied parts. At concept stage the set contains four end-effector families: parallel fingers, vacuum suction, adaptive soft fingers, and a hybrid suction-plus-finger design.

1. **Hard-constraint screen**: all four meet the cell's payload and interface requirements.
2. **Pugh screening**: the adaptive soft gripper trails the datum on cycle time, cost, and maintenance and is dropped unless a specific requirement favors it.
3. **Parallel analysis**: the three survivors are evaluated with a grasp-success simulation over a representative part catalog, with uncertainty on estimated cycle times.
4. **Interface ranges shared**: the controls team publishes the range of cycle time the downstream conveyor can accept; the gripper team publishes the achievable cycle-time range per option.
5. **Convergence**: after prototype testing on porous parts, suction alone is eliminated because grasp reliability falls below the requirement; the decision is between parallel fingers and the hybrid, and is deferred to the critical design gate pending a cost quote.

The deferral is deliberate: the remaining uncertainty (hybrid cost and integration effort) can be resolved cheaply, and downstream teams can proceed with an interface range that covers both.

---

### Set-Based Design in Robotics and Automation

| Area | SBD application |
| --- | --- |
| Actuator and joint design | Carry multiple motor-gearbox families with published torque, mass, and power ranges until arm dynamics and payload requirements settle |
| Sensor suite | Keep lidar-centric, camera-centric, and fused options open while perception performance is measured on representative data |
| Compute platform | Retain candidate modules with published power, thermal, and interface ranges until the perception and planning workloads are profiled |
| Control architecture | Prototype several architectural options on a vertical slice and eliminate based on measured latency and verification effort |
| Structure and packaging | Share envelope and mass ranges, not single CAD configurations, until interfaces stabilize |
| Communication and middleware | Keep bus options open behind an abstraction layer until bandwidth and latency needs are measured |
| Simulation-driven exploration | Use fast simulation to evaluate large sets and reserve hardware prototypes for finalists |
| Digital twin and hardware-in-the-loop | Test alternatives under representative conditions before commitment |

Where alternatives can be evaluated in simulation, the marginal cost of carrying another option is often small, which lowers the barrier to SBD. Where each alternative requires physical prototyping or tooling, carrying many alternatives is expensive, and the set must be pruned earlier using analysis.

---

### When SBD Fits and When It Does Not

| Condition | Favors SBD | Favors point-based |
| --- | --- | --- |
| Uncertainty in requirements or performance | High | Low, well-understood |
| Coupling across subsystem interfaces | Tight | Loose, standardized interfaces |
| Cost of late change | High | Low |
| Cost of evaluating an extra alternative | Low (simulation, small prototypes) | High (major tooling, long-lead hardware) |
| Novelty of technology | Novel | Mature, proven |
| Schedule pressure | Some slack for early exploration | Extremely compressed with fixed known design |
| Team organization | Capable of frequent cross-team synchronization | Siloed with limited coordination |
| Design space knowledge | Sparse | Extensive, reusable |

Applying SBD to a well-understood product variant wastes effort. Applying point-based design to a novel, tightly coupled system risks expensive rework. Hybrid approaches are common: SBD for the high-uncertainty, high-impact decisions and point-based development for the rest.

---

### Organizational and Management Aspects

- **Culture**: SBD requires tolerance for visible work on alternatives that will be discarded. Discarded alternatives are not waste if they produced the evidence that supported the decision, but this should be understood by management.
- **Knowledge capture**: trade-off curves, limit data, and elimination rationales are reusable assets. A repository of these supports future programs and reduces the cost of the next set-based effort.
- **Roles**: a systems integrator or chief engineer owns the convergence schedule and interface ranges, and arbitrates when subsystem sets conflict.
- **Metrics**: number of active alternatives over time, fraction of eliminations backed by documented evidence, late-stage change orders, and time-to-converge per decision.
- **Incentives**: reward teams for producing decision-quality evidence, not for defending a favorite concept.
- **Risk of endless exploration**: without hard gates, teams can defer decisions indefinitely. Gates must have owners and consequences.

---

### Common Pitfalls

- **Keeping too many alternatives too long**: exploration cost grows, and the team never converges. Set gates with a maximum number of alternatives per stage.
- **Sets with no diversity**: near-identical variants add cost without reducing risk. Include structurally different options.
- **Eliminating on nominal values**: discarding an option that would have been best within its uncertainty range. Use robust dominance or explicit uncertainty treatment.
- **Eliminating on unvalidated models**: confident elimination based on models outside their validated range.
- **Poor interface communication**: teams share point values or private assumptions instead of ranges, negating the intersection logic.
- **Unilateral narrowing of shared ranges**: one team shrinks a shared interface set and silently eliminates another team's options.
- **No documented rationale**: eliminations that cannot be audited, leading to relitigation or repeated mistakes.
- **Treating SBD as an excuse to avoid deciding**: the approach requires commitment at planned gates.
- **Applying SBD everywhere**: spending parallel effort on reversible or well-understood decisions.
- **Ignoring the cost of parallel development**: for alternatives requiring expensive tooling or long-lead hardware, carrying multiple options may cost more than it saves.
- **Losing the fallback too early**: dropping the only low-risk option before the risky alternative is verified.
- **Weak convergence tracking**: no visibility into whether the number of alternatives is falling on schedule.

---

### Documentation Template

1. Decision context, subsystems, interfaces, and decision gates with dates.
2. For each decision: the set of alternatives, with the rationale for inclusion and evidence of diversity.
3. Hard constraints and elimination criteria defined in advance.
4. Evaluation models, fidelity levels, validity ranges, and validation evidence.
5. Interface range records: quantities, each side's set, current intersection, and narrowing schedule.
6. Elimination log: alternative, evidence, criterion applied, decision owner, and date.
7. Uncertainty treatment: how dominance and feasibility were judged under uncertainty.
8. Convergence tracking: number of active alternatives per decision over time.
9. Final selection method (for example weighted scoring or AHP) and weights set before scoring.
10. Retained fallbacks, if any, and the conditions under which they will be dropped.
11. Knowledge captured: trade-off curves and limits for reuse.

---

### Related Topics

- Decision Analysis and Multi Criteria Methods
- Pugh Matrices and Weighted Scoring
- Design Space Exploration
- Multi Objective Optimization and Pareto Fronts
- Sensitivity and Uncertainty Analysis
- Margins and Design Reserves
- Make versus Buy Analysis
- Value of Information and Real Options Analysis
- Modular Architecture and Interface Standardization
- Toyota Product Development System and Lean Product Development