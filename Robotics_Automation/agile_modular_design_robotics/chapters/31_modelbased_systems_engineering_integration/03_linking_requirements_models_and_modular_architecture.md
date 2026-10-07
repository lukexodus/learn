## Linking Requirements, Models, and Modular Architecture

<syllabot_broad_topic/>

### Overview

In a modular robotic system, three kinds of artifacts must stay consistent with one another:

1. **Requirements**: statements of what the system must do and the constraints it must respect, derived from stakeholder needs.
2. **Models**: executable or analyzable representations (system models, physics simulations, control models, CAD, schematics, software interface definitions) used to design, predict, and verify behavior.
3. **Modular architecture**: the decomposition of the system into modules with defined interfaces, so that modules can be developed, tested, replaced, and reused independently.

Linking them means creating **explicit, typed, machine-traversable relationships** between elements of each kind, so a team can answer questions such as: *Which module satisfies this requirement? Which model predicts its performance? Which test verified it, on which hardware revision? If this interface changes, what else is affected?*

Without links, each artifact drifts independently. Requirements become stale prose, models are tuned to assumptions no one recorded, and module interfaces evolve by informal agreement. With links, changes propagate visibly, verification evidence accumulates against specific requirements, and modularity becomes an enforceable property rather than an aspiration.

**Key Points**

- The unit of linking is a **relationship between identified elements** (requirement, function, module, interface, model, test case, result), not a link between documents.
- Three link families do most of the work: **decomposition/derivation** (needs to requirements to sub-requirements), **allocation/satisfaction** (requirements and functions to modules), and **verification/validation** (requirements to models, tests, and evidence).
- **Interfaces are the anchor.** In a modular architecture, the interface definition is where requirements, models, and physical or software artifacts meet, so it is the most valuable element to link.
- Traceability has a cost. Link where it supports a decision (change impact, certification, safety, reuse) and automate link maintenance and checks; unmaintained links become misleading.

### The Artifact Triangle

```mermaid
flowchart TD
    REQ["Requirements<br/>(needs, constraints, acceptance criteria)"]
    ARCH["Modular architecture<br/>(modules, interfaces, allocations)"]
    MOD["Models<br/>(system, physics, control, CAD, software)"]
    REQ -- "allocated to / satisfied by" --> ARCH
    ARCH -- "described and analyzed by" --> MOD
    MOD -- "evidence that verifies" --> REQ
    REQ -- "parameterizes and constrains" --> MOD
    ARCH -- "interface contracts constrain" --> MOD
    MOD -- "predicted behavior informs" --> ARCH
```

Each edge is a relationship type with different semantics and different maintenance rules:

| Edge | Question it answers | Typical relationship names |
| --- | --- | --- |
| Requirement → Architecture | Which module(s) are responsible for this? | allocate, satisfy, realize |
| Architecture → Model | Which model represents this module or interface? | describedBy, analyzedBy, simulatedBy |
| Model → Requirement | Which requirement does this analysis or test evidence support? | verify, validate, evidence |
| Requirement → Model | Which parameters or constraints come from this requirement? | constrain, parameterize, specify |
| Architecture → Architecture | How are modules connected and composed? | contain, connect, depend, specialize |

### Linked Element Types

A linkable model needs stable, unique identifiers for each element type.

| Element | Description | Example ID |
| --- | --- | --- |
| **Stakeholder need** | Expression of value from a user or stakeholder | `NEED-03` |
| **System requirement** | Verifiable statement about the whole system | `SYS-024` |
| **Derived requirement** | Lower-level requirement flowed from a parent | `MOB-108` |
| **Function** | What the system does, independent of implementation | `FN-NAV-002` |
| **Module (block/component)** | Replaceable unit with defined interfaces | `MOD-DRIVE-01` |
| **Interface** | Contract between modules (mechanical, electrical, data, safety) | `IF-PAYLOAD-01` |
| **Interface item** | Message, signal, power flow, or mechanical feature carried by an interface | `MSG-ODOM-v2` |
| **Analysis model** | Parametric, simulation, or calculation model | `AN-210` |
| **Test case** | Procedure that verifies a requirement | `TC-102` |
| **Result / evidence** | Recorded outcome tied to a baseline | `RES-TC-102-0917` |
| **Baseline** | Tagged, coherent set of element versions | `BL-HW-C3-SW-4.1` |

### Relationship Types and Their Semantics

Consistent relationship semantics are what make queries meaningful.

| Relationship | From → To | Meaning | Maintenance rule |
| --- | --- | --- | --- |
| **derive** | Requirement → Requirement | The target is a decomposition or refinement of the source | Changing the source flags the target for review |
| **allocate** | Requirement/function → Module | The module is responsible for providing the capability | Every allocated requirement must be traceable to an implementation element |
| **satisfy** | Module/design element → Requirement | The design element meets the requirement | Requires supporting evidence, not just an assertion |
| **refine** | Model element → Requirement | Elaborates a requirement with detail (scenario, behavior) | Keep consistent with the requirement text |
| **verify** | Test/analysis → Requirement | Provides evidence the requirement is met | Must reference method, criteria, sample size, and baseline |
| **realize** | Implementation (code, CAD, schematic) → Module | The concrete artifact implements the module | Link to a versioned repository or PLM item |
| **connect** | Port/module → Port/module | A functional or physical connection exists | Types and directions must be compatible |
| **conform** | Module → Interface | The module complies with an interface contract | Checked automatically where possible |
| **depend** | Module → Module | The source needs the target to function | Drives change-impact and integration ordering |
| **trace** | Any → Any | General-purpose link when no specific semantics apply | Use sparingly; prefer typed links |

### Modular Architecture as the Organizing Backbone

#### What Makes an Architecture Modular

A modular architecture has:

- **Cohesive modules**: each groups related functions and hides internal detail.
- **Loose coupling**: dependencies between modules are limited to explicit interfaces.
- **Stable, documented interfaces**: the contract changes less often than the implementation behind it.
- **Substitutability**: a module can be replaced by another that conforms to the same interface (a different motor, a new sensor, a payload swap).

The relationship between interface stability and internal change frequency motivates the common design heuristic of placing module boundaries along **lines of expected change** and **lines of team ownership**.

#### Module Boundaries and Requirements

Requirements should be allocated so that each module has a **coherent responsibility** and each requirement has an **accountable owner**.

| Requirement type | Allocation guidance |
| --- | --- |
| **System-level (emergent)** (for example stopping distance, runtime) | Allocate to multiple modules with **budgets**; the system model checks the combination |
| **Module-level (local)** (for example connector pinout, sensor rate) | Allocate to one module; verify at module level |
| **Interface requirements** (for example message format, latency, voltage limits) | Attach to the interface, and to both provider and consumer modules |
| **Cross-cutting** (safety, security, EMC, thermal) | Model as constraints applied to sets of modules, with explicit ownership |

```mermaid
flowchart TD
    SYS["SYS-024: Stop within 0.5 m from 1.0 m/s"] --> B1["Budget: reaction delay ≤ 0.10 s"]
    SYS --> B2["Budget: deceleration ≥ 2.0 m/s^2"]
    B1 --> M1["MOD-SAFETY: relay + enable chain"]
    B1 --> M2["MOD-DRIVE: driver disable latency"]
    B2 --> M2
    B2 --> M3["MOD-CHASSIS: mass, traction"]
    M1 -. "conforms to" .-> I1["IF-ESTOP-01 (safety loop)"]
    M2 -. "conforms to" .-> I1
```

In this pattern, an emergent system requirement is **decomposed into module-level budgets**; each budget becomes a verifiable requirement on a specific module, and the system model verifies that the budgets combine to meet the parent.

#### Interface Definition as a First-Class Element

An interface should capture, in one linked element, all aspects that must agree across the boundary.

| Interface aspect | Content | Linked artifact |
| --- | --- | --- |
| **Mechanical** | Mounting pattern, tolerances, envelope, forces | CAD interface drawing, tolerance analysis |
| **Electrical** | Voltage, current limits, connector, pinout, grounding, protection | Schematic, connector datasheet, harness drawing |
| **Data/software** | Message types, rates, latency, QoS, versioning | Message definition files (for example ROS 2 `.msg`/`.srv`/`.action`), schema registry |
| **Safety** | Interlocks, fail-safe states, diagnostic coverage | Safety analysis, e-stop logic |
| **Thermal** | Heat flow, temperature limits | Thermal model |
| **Behavioral** | Protocols, state expectations, timing | Sequence/state models, conformance tests |
| **Verification** | How conformance is demonstrated | Interface test cases, HIL scripts |

```mermaid
flowchart LR
    subgraph IF["IF-PAYLOAD-01 (interface element)"]
        MECH["Mechanical spec"]
        ELEC["Electrical spec"]
        DATA["Data spec"]
        SAFE["Safety spec"]
        VER["Conformance tests"]
    end
    REQ["Interface requirements<br/>IFR-001..IFR-014"] --> IF
    IF --> PROV["Provider: MOD-BASE-DOCK"]
    IF --> CONS["Consumer: MOD-PAYLOAD-x"]
    MECH --> CAD["CAD drawing"]
    ELEC --> SCH["Schematic + pinout table"]
    DATA --> MSG["Message definitions (repo)"]
    SAFE --> HAZ["Hazard analysis"]
    VER --> TC["Test cases + HIL scripts"]
```

**Key Points**

- **Both sides link to the same interface element.** Provider and consumer modules each `conform` to it; neither owns a private copy of the contract.
- **Version interfaces.** A breaking change creates a new interface version, and the model shows which modules still conform to the old version, which is the basis for compatibility management in modular product families.
- **Interface requirements are requirements too.** Give them IDs, verification methods, and owners.

### Linking Requirements to Models

Models provide the evidence that requirements are met, and requirements provide the parameters and pass/fail criteria that models must use. Getting this link right prevents the common failure of analyses built on assumptions that no longer match the requirements.

#### Requirement-to-Model Link Patterns

| Pattern | Description | Example |
| --- | --- | --- |
| **Parametric constraint** | Requirement values bind to model parameters | Runtime requirement `≥ 8 h` binds to the runtime constraint's threshold |
| **Scenario derivation** | Requirement defines the scenarios a simulation must run | Stopping requirement generates the e-stop scenario at the specified speed and payload |
| **Acceptance criteria** | Requirement provides pass/fail thresholds for model outputs | Goal-reaching accuracy `≤ 0.20 m` at a stated confidence |
| **Budget allocation** | System requirement decomposes into module budgets checked by roll-up | Mass or power budgets per module |
| **Assumption record** | Model assumptions link back to requirements and operating envelope | Payload range, floor friction range, temperature range |

#### Making a Requirement Executable

A requirement is easier to link to models when written with **measurable criteria, conditions, and a verification method**.

```yaml
# requirement_SYS-024.yaml — machine-readable requirement record
id: SYS-024
statement: >
  The robot shall stop within 0.5 m from an initial speed of 1.0 m/s
  after e-stop actuation, under the stated operating conditions.
type: system
rationale: "Safety margin around personnel in shared corridors."
derived_from: [NEED-04]
verification:
  methods: [analysis, test]
  acceptance:
    metric: stop_distance_m
    threshold_max: 0.5
    confidence: 0.95            # 95% of trials must satisfy the threshold, with stated confidence
    min_trials: 30
operating_envelope:
  initial_speed_mps: [1.0, 1.0]
  payload_kg: [0.0, 10.0]
  floor_friction_mu: [0.35, 0.80]
  temperature_c: [5, 35]
allocated_to: [MOD-SAFETY, MOD-DRIVE, MOD-CHASSIS]
model_links:
  analysis: AN-210
  simulation_scenarios: [SC-ESTOP-001, SC-ESTOP-002]
test_links: [TC-102]
status: baselined
```

The acceptance record states the metric, threshold, confidence, and sample size so that analysis, simulation, and physical test all evaluate the same criterion.

#### Model Assumptions Must Be Traceable

Every model has an **operating envelope** and a set of **assumptions**. Linking these to requirements prevents silently using a model outside its valid range.

```yaml
# model_AN-210.yaml — analysis model metadata
id: AN-210
title: "E-stop stopping distance (parametric + Monte Carlo)"
verifies: [SYS-024]
inputs:
  - {name: v0,       source: SYS-024.operating_envelope.initial_speed_mps}
  - {name: mass,     source: MOD-CHASSIS.mass_kg, uncertainty: {dist: normal, sigma: 0.5}}
  - {name: t_delay,  source: MOD-SAFETY.response_time_s, uncertainty: {dist: normal, sigma: 0.015}}
  - {name: mu,       source: SYS-024.operating_envelope.floor_friction_mu}
assumptions:
  - "Level surface; no slope."
  - "Traction-limited or torque-limited deceleration, whichever is smaller."
  - "No wheel lock-up dynamics or suspension effects modeled."
valid_envelope:
  payload_kg: [0.0, 10.0]
  speed_mps: [0.0, 1.2]
validation:
  measured_against: "TC-102 hardware trials"
  baseline: BL-HW-C3-SW-4.1
  rmse_stop_distance_m: 0.021
known_limitations:
  - "Not validated on wet floors."
```

**Key Points**

- **Requirement values are single-sourced.** Model inputs reference the requirement or module property rather than copying numbers, so a requirement change flags the model for re-run.
- **Validated envelope is explicit.** Queries can flag requirements whose operating envelope extends beyond the model's validated range.
- **Record model validation evidence** (comparison against hardware) alongside the link, because a `verify` link from an unvalidated model is weak evidence.

### Linking Models to Modular Architecture

#### Model Types and Their Anchors

| Model type | Anchors to | Provides |
| --- | --- | --- |
| **System model (SysML/Capella)** | Modules, interfaces, requirements | Structure, allocation, budgets, traceability graph |
| **Mechanical CAD/FEA** | Mechanical modules and interfaces | Mass properties, envelopes, stress margins |
| **Electrical schematic/PCB** | Electrical modules and interfaces | Pinouts, power budgets, protection design |
| **Software architecture and code** | Software modules and message interfaces | Component structure, message types, timing |
| **Control models (Simulink/Modelica)** | Control functions and actuator modules | Gains, bandwidth, stability margins |
| **Physics simulation / digital twin** | Full-system or subsystem assemblies | Scenario-based behavior prediction |
| **Reliability/safety models** | Modules and safety functions | Failure rates, fault trees, diagnostic coverage |
| **Cost/supply models** | Modules and components | Cost roll-up, availability |

#### Module Descriptor: A Single Record Tying Everything Together

A **module descriptor** is a versioned, machine-readable record that links a module to its requirements, interfaces, models, and implementation artifacts.

```yaml
# module_MOD-DRIVE-01.yaml
id: MOD-DRIVE-01
name: "Differential drive module"
version: "2.3.0"
owner: "mobility-team"
description: "Two-wheel differential drive with encoders and motor drivers."

requirements:
  allocated: [SYS-010, SYS-011, SYS-022, MOB-108, MOB-109]
  budgets:
    mass_kg: {allocated: 9.5, current: 9.0, margin_pct: 5.3}
    power_w_avg: {allocated: 20.0, current: 17.0}
    driver_disable_latency_ms: {allocated: 20, current: 12}

interfaces:
  provides:
    - {id: IF-ODOM-01, version: "2", conforms_to: "message: nav_msgs/msg/Odometry"}
  requires:
    - {id: IF-CMDVEL-01, version: "1", conforms_to: "message: geometry_msgs/msg/Twist"}
    - {id: IF-POWER24-01, version: "1"}
    - {id: IF-ESTOP-01, version: "3"}

models:
  cad: "plm://CAD-DRIVE-01@rev-C"
  schematic: "eda://SCH-DRIVE-01@rev-B"
  control_model: "models/control/drive_velocity_loop.slx@v1.4"
  simulation_asset: "sim/urdf/drive_module.urdf@v2.3.0"
  analysis: [AN-101, AN-210]

implementation:
  firmware: "git@repo:robot/drive_fw.git@tag=v2.3.0"
  ros2_package: "robot_drive@2.3.0"
  bom: "plm://BOM-DRIVE-01@rev-C"

verification:
  module_tests: [TC-DRV-001, TC-DRV-002, TC-DRV-010]
  interface_tests: [TC-IF-ODOM-01, TC-IF-ESTOP-01]
  last_baseline: "BL-HW-C3-SW-4.1"
  status: "verified"

change_policy:
  interface_breaking_change_requires: [architecture-review, version-bump]
```

The descriptor makes modularity operational: replacing the module means supplying a new descriptor that conforms to the same interfaces and satisfies the same allocated requirements, and the model can check both conditions.

#### Consistency Between System Model and Discipline Models

Mass, geometry, pinouts, and rates live in discipline tools. The system model should **reference** them or **synchronize** them under defined rules, not duplicate them.

| Data item | Authoritative source | System-model treatment |
| --- | --- | --- |
| Mass, center of mass, inertia | CAD/PLM | Read-only synchronized value with source ID |
| Connector pinout | EDA / harness tool | Linked table with revision reference |
| Message types | Software repository | Generated or linked interface definitions |
| Control gains | Control model / config repo | Referenced parameter set version |
| Battery capacity, motor constants | Datasheet / bench characterization | Value property with source and uncertainty |
| Test results | Test management system | Linked evidence records |

```mermaid
flowchart TD
    SM["System model<br/>(requirements, architecture, allocation)"]
    CAD["CAD / PLM<br/>(mass, geometry)"] -- "synchronize (read-only)" --> SM
    EDA["EDA<br/>(pinouts, power)"] -- "link / import" --> SM
    REPO["Software repo<br/>(message defs, configs)"] -- "generate / verify" --> SM
    SM -- "parameters, scenarios" --> SIM["Simulation / digital twin"]
    SIM -- "results" --> SM
    TEST["Test management + HIL"] -- "results, evidence" --> SM
    SM -- "interface + requirement checks" --> CI["CI pipeline"]
```

### Traceability Architecture

#### The Model as a Graph

Represent artifacts as **nodes** with typed **edges**. This makes coverage, impact, and consistency questions into graph queries.

```mermaid
flowchart LR
    NEED["NEED-04<br/>Safe around people"] -- "derive" --> SYS["SYS-024<br/>Stop within 0.5 m"]
    SYS -- "derive" --> B1["MOD-SAFETY-R12<br/>Reaction ≤ 0.10 s"]
    SYS -- "derive" --> B2["MOB-108<br/>Decel ≥ 2.0 m/s^2"]
    B1 -- "allocate" --> M1["MOD-SAFETY"]
    B2 -- "allocate" --> M2["MOD-DRIVE-01"]
    M1 -- "conform" --> IF["IF-ESTOP-01 v3"]
    M2 -- "conform" --> IF
    M2 -- "realize" --> FW["drive_fw v2.3.0"]
    SYS -- "verify" --> AN["AN-210 analysis"]
    SYS -- "verify" --> TC["TC-102 stopping test"]
    AN -- "uses" --> SIMM["Sim scenarios SC-ESTOP-001/2"]
    TC -- "produced" --> RES["RES-TC-102-0917<br/>Pass, baseline BL-C3-4.1"]
```

#### Graph-Based Queries That Drive Decisions

| Query | Purpose |
| --- | --- |
| Requirements with no `verify` link | Find verification gaps |
| Requirements with no `allocate` link | Find unowned requirements |
| Modules with no `satisfy` link | Find gold-plated or orphan modules |
| Interfaces with a provider but no consumer (or reverse) | Find dangling interfaces |
| Modules conforming to an outdated interface version | Plan compatibility upgrades |
| Requirements whose operating envelope exceeds the validated model envelope | Find extrapolation risk |
| Verification evidence tied to a superseded baseline | Find stale evidence |
| Downstream elements of a changed requirement or interface | Change impact analysis |

```python
from collections import defaultdict, deque

class TraceGraph:
    """Minimal typed graph for traceability queries (illustrative)."""

    def __init__(self):
        self.out = defaultdict(lambda: defaultdict(set))   # node -> rel -> {targets}
        self.inc = defaultdict(lambda: defaultdict(set))   # node -> rel -> {sources}
        self.kind = {}                                     # node -> element type

    def add_node(self, node, kind):
        self.kind[node] = kind

    def link(self, src, rel, dst):
        self.out[src][rel].add(dst)
        self.inc[dst][rel].add(src)

    def nodes_of(self, kind):
        return [n for n, k in self.kind.items() if k == kind]

    def without_incoming(self, kind, rel):
        """Nodes of a kind that have no incoming link of a given relation type."""
        return sorted(n for n in self.nodes_of(kind) if not self.inc[n][rel])

    def without_outgoing(self, kind, rel):
        return sorted(n for n in self.nodes_of(kind) if not self.out[n][rel])

    def impact(self, start, rels=("derive", "allocate", "satisfy", "verify", "conform", "realize")):
        """Breadth-first downstream impact set from a changed element."""
        seen, q = {start}, deque([start])
        while q:
            n = q.popleft()
            for rel in rels:
                for m in self.out[n][rel]:
                    if m not in seen:
                        seen.add(m); q.append(m)
        seen.discard(start)
        return sorted(seen)

g = TraceGraph()
for n, k in [("SYS-024", "requirement"), ("SYS-025", "requirement"),
             ("MOD-DRIVE-01", "module"), ("MOD-SAFETY", "module"),
             ("MOD-GRIPPER", "module"), ("IF-ESTOP-01", "interface"),
             ("TC-102", "test"), ("AN-210", "analysis")]:
    g.add_node(n, k)

g.link("SYS-024", "allocate", "MOD-DRIVE-01")
g.link("SYS-024", "allocate", "MOD-SAFETY")
g.link("MOD-DRIVE-01", "conform", "IF-ESTOP-01")
g.link("MOD-SAFETY", "conform", "IF-ESTOP-01")
g.link("SYS-024", "verify", "TC-102")
g.link("SYS-024", "verify", "AN-210")

print("Requirements with no verification:", g.without_outgoing("requirement", "verify"))
print("Requirements with no allocation:  ", g.without_outgoing("requirement", "allocate"))
print("Modules satisfying nothing:       ", g.without_incoming("module", "allocate"))
print("Impact of changing SYS-024:       ", g.impact("SYS-024"))
```

**Output**



```
Requirements with no verification: ['SYS-025']
Requirements with no allocation:   ['SYS-025']
Modules satisfying nothing:        ['MOD-GRIPPER']
Impact of changing SYS-024:        ['AN-210', 'IF-ESTOP-01', 'MOD-DRIVE-01', 'MOD-SAFETY', 'TC-102']
```

Each result maps to an action: write or allocate the missing requirement content, decide whether `MOD-GRIPPER` needs a requirement or should not exist, and schedule re-verification of the five impacted elements after a change.

### Requirements Flow-Down and Budget Management

Flow-down connects system-level requirements to module-level requirements while preserving the system's ability to meet the parent.

#### Allocation with Margin

For an additive budget such as mass:

$$m_{system} = \sum_{i=1}^{n} m_i \le m_{alloc}, \qquad m_i \le m_{i,alloc}, \qquad \sum_{i=1}^{n} m_{i,alloc} \le (1 - \mu)\, m_{alloc}$$

where $\mu$ is the reserved growth margin (for example 5 to 15%, depending on design maturity and risk). Allocations are set so that the sum of module allocations leaves margin at the system level.

For **non-additive** requirements such as timing chains, allocate the parent budget across serial stages:

$$t_{chain} = \sum_{k=1}^{K} t_k + t_{margin} \le t_{req}$$

For **probabilistic** requirements such as reliability of a series system, module failure rates combine differently:

$$R_{system}(t) = \prod_{i=1}^{n} R_i(t) \quad \Rightarrow \quad \lambda_{system} \approx \sum_{i=1}^{n} \lambda_i \ \ (\text{constant failure rates, series})$$

**Example: allocating an e-stop reaction budget**

The system requires stopping within 0.5 m from 1.0 m/s. Using $d = v_0 t_d + v_0^2/(2a)$ with a minimum guaranteed deceleration $a = 2.0$ m/s²:

$$t_d \le \frac{d_{req} - \frac{v_0^2}{2a}}{v_0} = \frac{0.5 - 0.25}{1.0} = 0.25\ \text{s}$$

The system-level reaction budget is 0.25 s. Reserving 20% margin leaves 0.20 s to allocate across the chain:

| Stage | Module | Allocation |
| --- | --- | --- |
| E-stop button and wiring | MOD-SAFETY | 0.010 s |
| Safety relay actuation | MOD-SAFETY | 0.030 s |
| Driver enable disable | MOD-DRIVE-01 | 0.020 s |
| Motor torque decay / brake engagement | MOD-DRIVE-01 | 0.060 s |
| Software supervision (if in path) | MOD-COMPUTE | 0.040 s |
| Unallocated within reserved |  | 0.040 s |
| **Total allocated** |  | **0.160 s of 0.20 s** |

```python
def allocate_chain(req_distance, v0, decel, margin_frac, stages):
    """Compute the time budget for a serial chain and check the allocated stages."""
    t_budget = (req_distance - v0**2 / (2 * decel)) / v0
    t_usable = t_budget * (1 - margin_frac)
    total = sum(stages.values())
    return {
        "t_budget_s": round(t_budget, 3),
        "t_usable_s": round(t_usable, 3),
        "t_allocated_s": round(total, 3),
        "ok": total <= t_usable,
        "slack_s": round(t_usable - total, 3),
    }

print(allocate_chain(
    req_distance=0.5, v0=1.0, decel=2.0, margin_frac=0.2,
    stages={"estop_wiring": 0.010, "safety_relay": 0.030,
            "driver_disable": 0.020, "torque_decay": 0.060, "sw_supervision": 0.040},
))
```

**Output**



```
{'t_budget_s': 0.25, 't_usable_s': 0.2, 't_allocated_s': 0.16, 'ok': True, 'slack_s': 0.04}
```

The allocation values are assumptions to be replaced by measured module latencies. Each stage becomes a module-level requirement linked to its parent, and the measured latency becomes verification evidence on that module.

**Key Points**

- **Every module-level budget must link to its parent.** Otherwise the budget is an orphan number no one can justify or relax.
- **Track margin as a first-class value.** Consumed margin over time is an early indicator of design risk.
- **Re-verify the roll-up** whenever any module's actual value changes; automated roll-ups in the model make this a routine check.

### Verification and Validation Linkage

#### Requirement-to-Evidence Chain

```mermaid
flowchart LR
    REQ["Requirement<br/>SYS-024"] --> PLAN["Verification plan<br/>method, criteria, sample size"]
    PLAN --> AN["Analysis AN-210<br/>(validated model)"]
    PLAN --> SIMV["Simulation scenarios<br/>SC-ESTOP-001/2"]
    PLAN --> TEST["Physical test TC-102"]
    AN --> EV["Evidence record<br/>results + baseline + envelope"]
    SIMV --> EV
    TEST --> EV
    EV --> STATUS["Requirement status:<br/>verified / failed / partial / stale"]
    STATUS -- "baseline change" --> STALE["Mark evidence stale<br/>if affected elements changed"]
```

#### Verification Method Selection

| Method | Appropriate when | Evidence strength |
| --- | --- | --- |
| **Inspection** | Attribute is directly observable (labels, connector type, documentation) | Strong for attributes; not for behavior |
| **Analysis** | Behavior can be predicted with a validated model, or physical test is impractical | Depends on model validation and stated assumptions |
| **Simulation** | Scenarios are hazardous, expensive, or numerous | Depends on fidelity and reality-gap evidence |
| **Demonstration** | Qualitative operation is sufficient | Limited for quantitative claims |
| **Test** | Performance must be measured on the actual system | Strongest, subject to sample size and conditions |

Requirements with a **statistical** character (success rates, latency percentiles) specify **confidence and sample size**. For a success-rate requirement, a normal-approximation interval for $\hat{p} = k/n$ is

$$\hat{p} \pm z_{\alpha/2}\sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$$

and for small $n$ or extreme proportions an exact (Clopper-Pearson) or Wilson interval is more appropriate. The link should record the interval used, so a passing point estimate with a wide interval is not mistaken for verification.

#### Evidence Records and Baselines

Evidence must be **tied to a baseline** so it can be judged current or stale.

```yaml
# evidence_RES-TC-102-0917.yaml
id: RES-TC-102-0917
verifies: [SYS-024]
test_case: TC-102
baseline:
  hardware: HW-C3
  firmware: drive_fw@v2.3.0
  software_stack: robot_stack@4.1.0
  twin_release: twin-2.4.0
conditions:
  initial_speed_mps: 1.0
  payload_kg: [0, 5, 10]
  floor: ["concrete", "vinyl"]
  temperature_c: 22
sample:
  trials: 36
  successes: 36                     # stop_distance <= 0.5 m
  max_stop_distance_m: 0.412
  mean_stop_distance_m: 0.301
statistics:
  method: "Clopper-Pearson exact interval"
  confidence: 0.95
  lower_bound_success_rate: 0.9026
result: pass
artifacts: ["logs/TC-102/2026-09-17/", "video/TC-102-0917.mp4"]
depends_on_elements:                # used for staleness detection
  - MOD-DRIVE-01@2.3.0
  - MOD-SAFETY@1.4.2
  - IF-ESTOP-01@3
```

The `depends_on_elements` list enables **staleness detection**: if any listed element changes version, the evidence is flagged for review rather than silently remaining "verified."

```python
def find_stale_evidence(evidence_records, current_versions):
    """Flag evidence whose dependency versions differ from the current baseline."""
    stale = []
    for ev in evidence_records:
        for dep in ev["depends_on_elements"]:
            name, ver = dep.split("@")
            if current_versions.get(name) != ver:
                stale.append((ev["id"], name, ver, current_versions.get(name)))
    return stale

evidence = [{"id": "RES-TC-102-0917",
             "depends_on_elements": ["MOD-DRIVE-01@2.3.0", "MOD-SAFETY@1.4.2", "IF-ESTOP-01@3"]}]
current = {"MOD-DRIVE-01": "2.4.0", "MOD-SAFETY": "1.4.2", "IF-ESTOP-01": "3"}
print(find_stale_evidence(evidence, current))
```

**Output**



```
[('RES-TC-102-0917', 'MOD-DRIVE-01', '2.3.0', '2.4.0')]
```

The drive module changed version after the test ran, so the stopping-distance evidence needs re-examination. Whether re-testing is required depends on whether the change could affect the verified behavior, which is an engineering judgment recorded in the change record.

### Change Management and Impact Analysis

#### Change Propagation

```mermaid
flowchart TD
    CH["Proposed change<br/>(requirement, interface, or module)"] --> IA["Impact analysis<br/>graph traversal"]
    IA --> LIST["Affected: requirements, modules,<br/>interfaces, models, tests, evidence"]
    LIST --> RISK{"Interface-breaking<br/>or safety-relevant?"}
    RISK -- "Yes" --> REV["Architecture / safety review"]
    RISK -- "No" --> PLAN["Plan updates + re-verification"]
    REV --> PLAN
    PLAN --> IMPL["Implement change<br/>(update model + artifacts)"]
    IMPL --> RERUN["Re-run affected analyses,<br/>simulations, tests"]
    RERUN --> CHECK["Automated consistency + coverage checks"]
    CHECK --> BASE["New baseline; mark old evidence superseded"]
```

#### Interface Change Classification

| Change class | Example | Effect | Required action |
| --- | --- | --- | --- |
| **Compatible addition** | Add an optional field to a status message | Existing consumers continue to work | Minor version bump; update docs and tests |
| **Compatible tightening** | Provider reduces latency | Consumers unaffected | Update budgets and evidence |
| **Breaking change** | Change connector pinout or message semantics | Consumers must change | Major version bump; migration plan; coordinated release |
| **Deprecation** | Retire an interface version | Long-term compatibility impact | Sunset schedule; conformance query for remaining users |

Semantic versioning conventions (major, minor, patch) applied to interfaces make compatibility policy explicit, and the model can enforce that a major-version interface change triggers review.

```python
def classify_interface_change(old: dict, new: dict) -> str:
    """Classify a message-interface change (illustrative, field-level)."""
    removed = set(old["fields"]) - set(new["fields"])
    added = set(new["fields"]) - set(old["fields"])
    retyped = {f for f in set(old["fields"]) & set(new["fields"])
               if old["fields"][f] != new["fields"][f]}
    if removed or retyped:
        return "breaking (major version bump required)"
    if added:
        return "compatible addition (minor version bump)"
    return "no interface change (patch or none)"

old = {"fields": {"x": "float64", "y": "float64", "theta": "float64"}}
new = {"fields": {"x": "float64", "y": "float64", "theta": "float32", "covariance": "float64[]"}}
print(classify_interface_change(old, new))
```

**Output**



```
breaking (major version bump required)
```

The retyped field makes the change breaking even though a field was also added, so a change that looks incremental at a glance is caught by the check.

### Automation and Continuous Integration for Linked Models

Automating link maintenance and checks keeps the graph trustworthy without manual audits.

```yaml
# .ci/traceability_pipeline.yaml (conceptual; syntax varies by CI system)
stages: [extract, validate_links, budgets, interfaces, evidence, report]

extract:
  script:
    - export-model --format json --out build/model.json        # tool-specific export or API query
    - scan-repo --messages msgs/ --out build/interfaces_code.json
    - scan-plm --bom --out build/bom.json

validate_links:
  script:
    - trace-check build/model.json --rules rules/trace_rules.yaml
  rules_summary:
    - "every 'shall' requirement has >=1 allocate and >=1 verify link"
    - "every non-library module satisfies >=1 requirement"
    - "every requirement has a status and owner"

budgets:
  script:
    - budget-rollup build/model.json --margin-policy rules/margins.yaml

interfaces:
  script:
    - interface-conformance build/model.json build/interfaces_code.json
  rules_summary:
    - "modeled message interfaces match repository definitions (name, type, fields, version)"
    - "connected ports have compatible types and directions"
    - "no module conforms to an interface version marked retired"

evidence:
  script:
    - evidence-staleness build/model.json results/ --baseline $BASELINE_ID
    - envelope-check build/model.json         # requirement envelope within model validated envelope

report:
  script:
    - generate-views --matrix traceability --matrix verification --dashboard coverage
  artifacts: [reports/]
  gate:
    fail_on: [broken_links, interface_mismatch, budget_violation]
    warn_on: [stale_evidence, orphan_modules, envelope_extrapolation]
```

#### Interface Conformance Check Between Model and Code

A frequent failure is a model that says one thing while the code does another. A conformance check compares model-declared interfaces to code-derived ones.

```python
def check_interface_conformance(model_ifaces, code_ifaces):
    """
    model_ifaces / code_ifaces: {interface_name: {"type": str, "version": str}}
    Returns a list of discrepancies between the system model and the repository.
    """
    issues = []
    for name, m in model_ifaces.items():
        c = code_ifaces.get(name)
        if c is None:
            issues.append(f"{name}: declared in model but not found in code")
            continue
        if m["type"] != c["type"]:
            issues.append(f"{name}: type mismatch (model {m['type']} vs code {c['type']})")
        if m["version"] != c["version"]:
            issues.append(f"{name}: version mismatch (model {m['version']} vs code {c['version']})")
    for name in code_ifaces:
        if name not in model_ifaces:
            issues.append(f"{name}: present in code but not in model")
    return issues or ["OK"]

model = {"odom": {"type": "nav_msgs/msg/Odometry", "version": "2"},
         "cmd_vel": {"type": "geometry_msgs/msg/Twist", "version": "1"}}
code  = {"odom": {"type": "nav_msgs/msg/Odometry", "version": "3"},
         "cmd_vel": {"type": "geometry_msgs/msg/Twist", "version": "1"},
         "debug_cmd": {"type": "std_msgs/msg/String", "version": "1"}}
for line in check_interface_conformance(model, code):
    print(line)
```

**Output**



```
odom: version mismatch (model 2 vs code 3)
debug_cmd: present in code but not in model
```

### Linking Across Toolchains

#### Common Integration Approaches

| Approach | Description | Trade-offs |
| --- | --- | --- |
| **Single-tool suite** | One vendor's tools share a repository | Tight integration; lock-in and limited discipline coverage |
| **Linked best-of-breed tools** | Separate tools linked via OSLC, APIs, or plug-ins | Flexible; link maintenance and identifier stability are critical |
| **Central traceability repository** | A neutral store holds artifact references and links | Neutral, queryable; adds an integration layer to maintain |
| **Git-centric text artifacts** | Requirements, interfaces, and descriptors as versioned text | Diff/review friendly, CI-native; needs conventions and tooling for non-text artifacts |
| **Digital thread platform** | Platform ties PLM, ALM, MBSE, and test data | Enterprise-scale traceability; cost and integration effort |

#### Identifier and Reference Discipline

- **Stable, unique IDs** that never change meaning; use new IDs for new concepts.
- **Versioned references** (`ID@version`) for links that must pin a specific revision, and **unversioned** references only where "latest" semantics are intended and understood.
- **Baselines** that snapshot coherent sets of versions across tools.
- **Namespaces** per tool or domain to avoid collisions.

```mermaid
flowchart LR
    subgraph REQTOOL["Requirements tool"]
        R1["SYS-024 @ v5"]
    end
    subgraph MBSE["System model"]
        M1["MOD-DRIVE-01 @ 2.3.0"]
        I1["IF-ESTOP-01 @ 3"]
    end
    subgraph PLM["PLM / CAD"]
        C1["CAD-DRIVE-01 @ rev-C"]
    end
    subgraph GIT["Software repo"]
        S1["drive_fw @ v2.3.0"]
    end
    subgraph TESTMGT["Test management"]
        T1["TC-102 @ v4"]
        E1["RES-TC-102-0917"]
    end
    R1 -- "allocate" --> M1
    M1 -- "conform" --> I1
    M1 -- "realize (mech)" --> C1
    M1 -- "realize (sw)" --> S1
    R1 -- "verify" --> T1
    T1 -- "produced" --> E1
    E1 -. "depends on versions" .-> M1
```

### Worked Example: Adding a Payload Module Family

**Situation**: A team supports interchangeable payload modules (tote carrier, small manipulator arm, sensor mast) on a common base. They need requirements, models, and architecture to remain consistent as new modules are added.

**Step 1: Define the interface once**

`IF-PAYLOAD-01 v1` specifies: latch geometry and tolerance, 24 V supply limited to 10 A, CAN messages `PayloadStatus` and `PayloadCommand`, safety-loop pass-through, and thermal dissipation limit. Each aspect links to an authoritative artifact (CAD interface drawing, connector datasheet, message definitions in the repository, hazard analysis entry).

**Step 2: Derive interface requirements**

```markdown
| ID       | Statement                                                              | Verify   | Owner          |
|----------|------------------------------------------------------------------------|----------|----------------|
| IFR-001  | The dock shall supply 24 V ±5% with a continuous current up to 10 A.   | Test     | MOD-BASE-DOCK  |
| IFR-002  | A payload module shall draw no more than 10 A continuous, 15 A for 1 s.| Test     | Payload module |
| IFR-003  | A payload module shall publish PayloadStatus at ≥ 5 Hz.                | Test     | Payload module |
| IFR-004  | A payload module shall open the safety loop on internal fault.         | Test     | Payload module |
| IFR-005  | Module swap shall take under 60 s without tools.                       | Demo     | MOD-BASE-DOCK  |
```

**Step 3: Bind system requirements to the interface**

System requirement `SYS-021` (swap in under 60 s) allocates to the dock module and links to `IFR-005`; system requirement `SYS-024` (stopping distance) links to `IFR-004` because a faulty payload must be able to trigger a safe stop.

**Step 4: Model the system-level effect**

The system model's mass and power roll-ups take a **payload module variable**, evaluating each variant against the system budgets. The stopping-distance analysis `AN-210` parameterizes payload mass from the module's descriptor, so adding a heavier module automatically flags a re-run and a possible budget violation.

| Payload variant | Mass (kg) | Peak power (W) | Runtime prediction | Stop distance p99 (analysis) | Status |
| --- | --- | --- | --- | --- | --- |
| Tote carrier | 3.0 | 8 | 7.9 h | 0.31 m | Meets |
| Small arm | 8.0 | 45 | 6.6 h | 0.40 m | Fails runtime SYS-012 |
| Sensor mast | 2.0 | 20 | 7.5 h | 0.29 m | Fails runtime SYS-012 |

The numbers are illustrative outputs of assumed models; real values require calibrated analyses. The table shows how linkage exposes that two variants miss the runtime requirement, prompting a decision (larger battery option, revised requirement for that variant, or reduced duty).

**Step 5: Add a new module through conformance, not redesign**

A new sensor-mast variant is added by writing its module descriptor with `conforms_to: IF-PAYLOAD-01 v1`. The pipeline then automatically:

- Checks port and message compatibility.
- Rolls up budgets with the new module.
- Generates the interface test list (`TC-IF-PAYLOAD-*`) for the new module.
- Flags requirements needing re-verification because their operating envelope changed (payload mass range).

**Step 6: Change management**

Later, the safety team requires a faster fault response (`IFR-004` tightens from 50 ms to 20 ms). Impact analysis lists: the interface version (minor or major bump decision), all payload modules conforming to `IF-PAYLOAD-01`, the analysis `AN-210`, tests `TC-IF-PAYLOAD-004` and `TC-102`, and evidence records depending on those elements. The team plans updates per module and marks old evidence superseded when the new baseline is tagged.

**Conclusion of the example**: linking turned "add a payload" into a bounded procedure: conform to the interface, satisfy the allocated requirements, pass the generated checks, and let the model show system-level consequences before hardware is built.

### Governance and Roles

| Role | Responsibility in linked modeling |
| --- | --- |
| **System architect** | Module boundaries, interface definitions, allocation decisions |
| **Requirements owner** | Requirement quality, derivation, acceptance criteria |
| **Module owner** | Module descriptor, budgets, conformance, module-level verification |
| **Interface owner** | Interface contract, versioning, compatibility policy |
| **Model owner** | Model validity, assumptions, validated envelope, calibration evidence |
| **Verification lead** | Verification plans, evidence records, baseline-tied status |
| **Configuration manager** | Baselines, identifiers, change control workflow |
| **Safety engineer** | Hazard links, safety requirements, independence of protection functions |

**Key Points**

- **Ownership prevents orphan links.** Every element and every link class has an accountable role.
- **Review links, not only elements.** Model reviews should sample traceability paths from need through evidence to catch weak or missing links.
- **Keep safety functions independent** of models and software-only assurances; link them to hardware protection elements and their own verification evidence.

### Metrics for Linked-Model Health

| Metric | Definition | Signal |
| --- | --- | --- |
| **Allocation coverage** | Requirements with at least one `allocate` / total | Unowned requirements |
| **Verification coverage** | Requirements with at least one `verify` / total | Verification gaps |
| **Verified status** | Requirements whose evidence is current and passing / total | Actual readiness |
| **Stale evidence count** | Evidence with changed dependencies | Re-verification backlog |
| **Interface conformance rate** | Modules conforming to current interface versions / total | Compatibility debt |
| **Orphan module count** | Modules satisfying no requirement | Possible gold plating or missing requirements |
| **Budget margin trend** | Remaining margin by module over time | Design risk |
| **Envelope extrapolation count** | Requirements exceeding validated model envelope | Unvalidated claims |
| **Change impact size** | Average elements affected per change | Architectural coupling |
| **Link defect rate** | Broken or ambiguous links found per audit | Model hygiene |

A rising **change impact size** across many changes suggests hidden coupling between modules, which is a signal to revisit module boundaries.

### Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| **Linking documents, not elements** | Coarse, unusable traceability | Identify individual requirements, interfaces, and results |
| **Over-linking** | Maintenance burden; stale links | Link where a decision needs it; automate generation and checks |
| **Untyped "trace" links everywhere** | Ambiguous meaning; poor queries | Use typed relationships with defined semantics |
| **Copied values instead of references** | Divergent numbers across tools | Single-source values; reference or synchronize with source IDs |
| **Interfaces only in prose** | Integration surprises | Model interfaces as versioned elements linked to artifacts |
| **Model assumptions unrecorded** | Silent extrapolation | Record assumptions, validated envelope, and calibration evidence |
| **Evidence not tied to baseline** | Stale "verified" claims | Attach baseline and dependency versions to every evidence record |
| **Requirement written unverifiably** | No usable link to models or tests | Use measurable criteria, conditions, method, and confidence |
| **Modules with hidden dependencies** | Changes break unrelated modules | Model dependencies explicitly; measure change impact; refactor boundaries |
| **Emergent requirements allocated to one module** | Local optimization misses system behavior | Decompose into budgets; verify roll-up at system level |
| **Tool-only linkage with no identifiers policy** | Broken links after renames or migrations | Stable IDs, versioned references, and periodic link audits |
| **Treating a passing simulation as verification** | Reality gap ignored | Validate models against hardware; record limitations; hardware gate for critical claims |
| **No owner for links** | Decay over time | Assign roles; include link checks in CI and reviews |

Tool capabilities, supported link types, and exchange formats vary between vendors and versions, so validate the workflows described here against your specific toolchain and adapt the automation accordingly.

### Best Practices Checklist

- [ ] Assign **stable, unique IDs** to needs, requirements, modules, interfaces, models, tests, and evidence
- [ ] Use **typed relationships** (derive, allocate, satisfy, verify, conform, realize) with documented semantics
- [ ] Define each **interface once** as a versioned element covering mechanical, electrical, data, and safety aspects
- [ ] Make provider and consumer modules **conform to the same interface element**
- [ ] Write requirements with **measurable criteria, operating envelope, verification method, and confidence/sample size**
- [ ] **Decompose emergent requirements into module budgets** with explicit margin and verify the roll-up
- [ ] Record **model assumptions, validated envelope, and calibration evidence**; flag envelope extrapolation
- [ ] **Single-source values** (mass, pinouts, message types) in authoritative tools and reference them
- [ ] Maintain **module descriptors** linking each module to requirements, interfaces, models, implementations, and tests
- [ ] Tie every **evidence record to a baseline and dependency versions**; detect and flag staleness
- [ ] Apply **semantic versioning to interfaces** and enforce review for breaking changes
- [ ] Run **automated link, budget, interface-conformance, and evidence checks in CI**
- [ ] Use **graph queries for impact analysis** before approving changes
- [ ] Keep **safety functions independent** of software and model assurances, with their own linked evidence
- [ ] Assign **owners** for requirements, modules, interfaces, models, and baselines
- [ ] Track **link-health metrics** and revisit module boundaries when change impact grows

### Conclusion

Linking requirements, models, and modular architecture converts three parallel bodies of engineering knowledge into one navigable, checkable system description. Requirements gain owners and evidence through allocation and verification links; models gain purpose and traceable assumptions through requirement and interface links; and the modular architecture gains enforceable interfaces through versioned contracts that both providers and consumers conform to. The practical machinery is modest but disciplined: stable identifiers, typed relationships, single-sourced values, module descriptors, budgets with margin, baseline-tied evidence, and CI checks that keep the graph honest. With these in place, teams can answer change-impact and readiness questions from the model rather than from memory, add or swap modules through conformance rather than redesign, and keep verification claims proportionate to the evidence actually collected.

### Related Topics

- Requirements engineering: decomposition, quality attributes, and acceptance criteria design
- Interface management and interface control in modular and product-line systems
- Semantic versioning and compatibility policy for hardware and software interfaces
- SysML v1.x and v2 constructs for allocation, satisfy/verify relationships, and parametrics
- Digital thread architecture: PLM, ALM, MBSE, and test-data integration
- OSLC, ReqIF, and API-based traceability across tools
- Budget management and margin policy for mass, power, timing, and reliability
- Verification planning: sample-size design, confidence intervals, and evidence management
- Configuration management, baselines, and change control for hardware/software systems
- Product-line engineering and variability modeling for modular robot families
- Safety analysis linked to architecture: FMEA, FTA, STPA, and independence of protection functions
- Graph databases and query languages for traceability analysis