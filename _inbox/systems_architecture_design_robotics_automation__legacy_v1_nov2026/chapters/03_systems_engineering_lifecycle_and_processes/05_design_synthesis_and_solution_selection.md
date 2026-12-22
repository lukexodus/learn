## Design Synthesis and Solution Selection


### Overview and Purpose

**Design Synthesis** is the systems engineering activity that converts the allocated functional architecture (functions, flows, derived requirements, and budgets) into one or more candidate physical or logical solution architectures composed of hardware, software, human, and procedural elements. **Solution Selection** is the structured evaluation of those candidates against weighted criteria, risk, and constraints, culminating in a justified, baselined choice.

Together they answer: *"Given what the system must do and how well, what should we actually build or buy, and why?"*

In Robotics & Automation, this covers decisions such as:

- Selecting a manipulator kinematic configuration (articulated, SCARA, delta, cobot) for a required payload, reach, and cycle time.
- Choosing a navigation sensor suite (2D LiDAR, 3D LiDAR, stereo camera, radar) and compute platform for an AMR.
- Deciding on a control architecture (centralized PLC, distributed drives with safety, ROS 2 based stack on an industrial PC).
- Choosing between make, buy, or adapt for perception, motion planning, and safety subsystems.

**Key Points**

- Synthesis is *generative*: it produces multiple viable alternatives, not a single pre-ordained answer.
- Selection is *evaluative*: it uses explicit criteria, evidence, and sensitivity analysis to choose among alternatives.
- The activity is iterative and loops back to functional allocation and requirements when infeasibility or new derived requirements appear.
- Decisions, rationale, and rejected alternatives must be recorded so they can be defended and revisited.

### Standards and Reference Frameworks

| Source | Relevance |
| --- | --- |
| ISO/IEC/IEEE 15288 | Architecture Definition, Design Definition, and Decision Management processes |
| ISO/IEC/IEEE 42010 | Architecture description: viewpoints, views, concerns, and rationale |
| ISO/IEC/IEEE 29148 | Requirements traceability into design |
| IEEE 1220 | Systems engineering process, including the synthesis loop |
| INCOSE Systems Engineering Handbook | Trade studies, decision analysis, architecture synthesis guidance |
| ISO 13849-1, IEC 62061, IEC 61508 | Safety architecture constraints (categories, PL, SIL, hardware fault tolerance) |
| ISO 10218, ISO 3691-4, ANSI/RIA R15.08 | Robot and AMR safety design constraints |
| ISO 12100 | Risk assessment and risk reduction (inherently safe design first) |
| IEC 61131-3, IEC 61499 | Industrial control programming and distributed function block models |
| OMG SysML (v1.x, v2) | Modeling logical/physical architecture and allocation |

Edition details and clause numbering vary; verify against current editions.

### Position in the Systems Engineering Process

```mermaid
flowchart LR
    A[Requirements Analysis] --> B[Functional Analysis and Allocation]
    B --> C[Design Synthesis]
    C --> D[Candidate Architectures]
    D --> E[Trade Study / Solution Selection]
    E --> F[Selected Baseline Design]
    F --> G[Detailed Design and Integration]
    E -->|infeasible or new constraints| B
    E -->|requirement conflicts| A
    C -->|new derived requirements| A
```

### Core Concepts

#### Logical vs. Physical Architecture

| Aspect | Logical Architecture | Physical Architecture |
| --- | --- | --- |
| Content | Functions, logical elements, flows | Components, products, software modules, interfaces |
| Technology dependence | Independent | Dependent |
| Purpose | Capture behavior and structure abstractly | Define what is built, bought, or reused |
| Example | *Detect Human* function group | Safety laser scanner + safety PLC |

Synthesis maps the former into the latter, typically through several intermediate abstraction levels (system, subsystem, assembly, component).

#### Architectural Drivers

Drivers are the requirements and constraints that most strongly shape architecture. Identify them before generating alternatives.

- Safety integrity and certification path
- Real-time performance and determinism
- Payload, reach, speed, and accuracy
- Environmental conditions (dust, washdown, temperature, EMI)
- Availability and maintainability targets
- Cost, schedule, and supply chain constraints
- Interoperability with existing equipment (PLCs, WMS/MES, fieldbuses)
- Cybersecurity and data governance
- Scalability, upgradeability, and product-line strategy
- Regulatory and customer-mandated standards

#### Design Space and Degrees of Freedom

The **design space** is the set of all combinations of design choices. Its size grows combinatorially. For $m$ design decisions, each with $n_i$ options:

$$N_{\text{designs}} = \prod_{i=1}^{m} n_i$$

For example, 4 arm types × 3 sensor suites × 3 compute platforms × 2 safety architectures yields $4 \times 3 \times 3 \times 2 = 72$ theoretical combinations. Compatibility constraints and screening reduce this to a manageable shortlist.

### Design Synthesis Process

```mermaid
flowchart TD
    A[Identify architectural drivers and constraints] --> B[Define design decisions and options]
    B --> C[Generate candidate concepts]
    C --> D[Check compatibility and feasibility]
    D --> E[Screen to viable alternatives]
    E --> F[Elaborate viable architectures]
    F --> G[Define interfaces, budgets, and allocations]
    G --> H[Analyze and model performance, safety, cost, risk]
    H --> I[Solution selection via trade study]
    I --> J{Meets requirements with margin?}
    J -- No --> C
    J -- Yes --> K[Baseline selected architecture and record rationale]
```

#### Step 1: Establish Drivers and Constraints

Separate **hard constraints** (must satisfy, e.g., ISO 13849 PL d, floor loading, supported voltage) from **soft criteria** (preferences to be traded, e.g., cost, footprint). Hard constraints act as pass/fail filters; soft criteria enter scoring.

#### Step 2: Generate Alternatives

Techniques for creative and systematic concept generation:

| Technique | Description |
| --- | --- |
| Morphological analysis (morphological chart) | Enumerate options per function/decision and combine them |
| Functional-to-physical mapping | Propose alternative allocations of functions to elements |
| Benchmarking and reuse | Adapt proven architectures, commercial off-the-shelf (COTS) products, or reference designs |
| Biomimicry and analogy | Borrow structure or behavior from other domains |
| TRIZ | Resolve contradictions between competing requirements |
| Brainstorming and design workshops | Multidisciplinary ideation |
| Product-line and platform thinking | Modular variants from a common core |
| Make / buy / adapt analysis | Compare internal development, purchase, or modification |

**Example: Morphological Chart for an Inspection AMR**

| Function | Option 1 | Option 2 | Option 3 |
| --- | --- | --- | --- |
| Locomotion | Differential drive | Mecanum drive | Ackermann steering |
| Localization | 2D LiDAR SLAM | 3D LiDAR + IMU | Visual-inertial |
| Human detection (safety) | Safety LiDAR | Safety LiDAR + bumper | Radar + safety LiDAR |
| Compute | Embedded SoC | Industrial PC | Edge GPU module |
| Communication | Wi-Fi 6 | Private 5G | Wi-Fi with local autonomy fallback |
| Power | Swappable battery | Opportunity charging | Fast-charge dock |

A candidate concept picks one option per row, subject to compatibility checks (e.g., mecanum drive on uneven floors may conflict with a floor-quality constraint).

#### Step 3: Screen for Feasibility

Apply pass/fail filters early to avoid detailed analysis of non-viable designs:

- Violates a hard requirement (payload, IP rating, safety category)
- Unavailable technology or unacceptable technology readiness level (TRL)
- Unacceptable integration or certification risk
- Exceeds budget or schedule

#### Step 4: Elaborate Viable Architectures

For each shortlisted alternative, define:

- Block structure (components and subsystems)
- Function-to-element allocation
- Interfaces (protocols, rates, safety classification)
- Budgets (mass, power, latency, reliability, cost)
- Key assumptions and risks

```mermaid
flowchart LR
    subgraph Alt_A [Alternative A: Centralized Controller]
        A1[Industrial PC: vision, planning, motion control] --> A2[Servo drives]
        A3[Safety PLC] --> A2
        A4[Camera] --> A1
    end
    subgraph Alt_B [Alternative B: Layered Distributed Controller]
        B1[Vision edge module] --> B2[Real-time motion controller]
        B2 --> B3[Servo drives with integrated safety]
        B4[Safety PLC] --> B3
        B5[Camera] --> B1
    end
```

#### Step 5: Analyze and Model Alternatives

Use analysis and modeling proportionate to decision risk:

| Analysis Type | Purpose | Typical Tools |
| --- | --- | --- |
| Kinematic/dynamic analysis | Reach, payload, cycle time, torque | CAD, MATLAB/Simulink, multibody simulation |
| Physics-based simulation | Perception and navigation behavior | Gazebo, Isaac Sim, Webots |
| Discrete-event simulation | Throughput, contention, buffer sizing | AnyLogic, Simio, custom models |
| Timing/schedulability analysis | Real-time deadlines and jitter | Rate-monotonic analysis, trace tools |
| Reliability analysis | MTBF, availability, redundancy value | Reliability block diagrams, FMEA, FTA |
| Safety analysis | Hazards, safety function performance | STPA, FMEA, PL/SIL calculations |
| Cost analysis | Life-cycle cost | Parametric and bottom-up models |
| Risk analysis | Technical, schedule, supply, certification risk | Risk registers, Monte Carlo |
| Prototyping / proof-of-concept | Retire high-risk unknowns | Breadboards, test rigs, vendor evaluation kits |

### Solution Selection Methods

#### Decision Framing

Before scoring, define:

1. **Decision statement** (e.g., "Select the control architecture for the pick-and-place cell").
2. **Alternatives** under consideration, including a baseline/"do nothing" or incumbent option.
3. **Criteria** derived from stakeholder needs and requirements, with definitions and measurement methods.
4. **Weights** reflecting stakeholder priorities.
5. **Decision authority** and review forum.

Criteria should be **independent, measurable, discriminating, and complete** (avoid double-counting and criteria on which all alternatives score equally).

#### Method 1: Weighted Sum Model (Decision Matrix)

Each alternative $j$ receives a score:

$$S_j = \sum_{k=1}^{K} w_k \, s_{jk}, \qquad \sum_{k=1}^{K} w_k = 1$$

where $w_k$ is the weight of criterion $k$ and $s_{jk}$ is the normalized score of alternative $j$ on that criterion.

**Example: Control Architecture Trade Study**

| Criterion | Weight | Alt A: Centralized IPC | Alt B: Layered Distributed | Alt C: PLC-Centric Vendor Suite |
| --- | --- | --- | --- | --- |
| Real-time determinism | 0.20 | 3 | 5 | 4 |
| Safety certifiability | 0.25 | 3 | 4 | 5 |
| Development flexibility | 0.15 | 5 | 4 | 2 |
| Life-cycle cost | 0.15 | 4 | 3 | 3 |
| Integration risk | 0.15 | 3 | 3 | 4 |
| Maintainability | 0.10 | 3 | 3 | 5 |
| **Weighted score** |  | **3.50** | **3.90** | **3.85** |

Scores use a 1–5 scale (5 best); weights and scores are illustrative. The narrow margin between B and C signals that sensitivity analysis is necessary.

Verification of Alt B: $0.20(5) + 0.25(4) + 0.15(4) + 0.15(3) + 0.15(3) + 0.10(3) = 1.00 + 1.00 + 0.60 + 0.45 + 0.45 + 0.30 = 3.80$. [Correction check: the table's Alt B total should be 3.80, not 3.90; recompute each total from its own row and always show the arithmetic in the trade study record.]

For consistency, recomputed totals are: Alt A $= 0.60 + 0.75 + 0.75 + 0.60 + 0.45 + 0.30 = 3.45$; Alt B $= 3.80$; Alt C $= 0.80 + 1.25 + 0.30 + 0.45 + 0.60 + 0.50 = 3.90$. Under these numbers, Alt C narrowly leads, which illustrates why arithmetic must be checked and why sensitivity analysis is required before a decision is declared.

#### Method 2: Analytic Hierarchy Process (AHP)

AHP derives weights from **pairwise comparisons** on the Saaty 1–9 scale. For a comparison matrix $A$ with principal eigenvalue $\lambda_{\max}$, the weights are the normalized principal eigenvector, and consistency is checked with:

$$CI = \frac{\lambda_{\max} - n}{n - 1}, \qquad CR = \frac{CI}{RI}$$

where $RI$ is the random index for matrix size $n$. A consistency ratio $CR < 0.10$ is commonly treated as acceptable. This method improves weight defensibility but adds effort.

#### Method 3: Pugh Matrix (Concept Selection)

Compare each alternative to a **datum** (baseline concept) with +, 0, or − per criterion.

| Criterion | Datum (A) | Alt B | Alt C |
| --- | --- | --- | --- |
| Determinism | 0 | + | + |
| Certifiability | 0 | + | + |
| Flexibility | 0 | − | − |
| Cost | 0 | − | − |
| Integration risk | 0 | 0 | + |
| **Net** | 0 | +1 | +2 |

Pugh is useful early to prune options quickly; it can be followed by weighted scoring for finalists.

#### Method 4: Multi-Attribute Utility Theory (MAUT)

Converts raw attribute values to utilities through value functions $u_k(x)$ (often nonlinear, capturing diminishing returns or thresholds):

$$U_j = \sum_{k} w_k \, u_k(x_{jk})$$

This handles cases where a 10% improvement matters more in one range than another, and where raw units differ (ms, kg, USD).

#### Method 5: Cost-Effectiveness and Life-Cycle Cost Analysis

Compare effectiveness (measures of effectiveness/performance) against total ownership cost:

$$LCC = C_{\text{acq}} + \sum_{t=1}^{T} \frac{C_{\text{op},t} + C_{\text{maint},t} + C_{\text{other},t}}{(1+r)^t}$$

where $r$ is the discount rate and $T$ is the system service life. Acquisition price alone often misleads; energy, downtime, spares, training, and disposal can dominate.

#### Method 6: Risk-Adjusted and Probabilistic Evaluation

Use expected values or Monte Carlo simulation on uncertain scores, costs, and schedules to estimate the probability that each alternative meets the requirements and budget, rather than relying on point estimates.

#### Method 7: Set-Based Design

Instead of converging early on one point design, retain **sets** of alternatives while progressively narrowing them as knowledge grows. This suits high-uncertainty decisions (e.g., a novel gripper or perception approach), reducing rework risk at the cost of temporarily higher design effort.

#### Method Comparison

| Method | Strengths | Limitations | Best Used |
| --- | --- | --- | --- |
| Weighted sum | Simple, transparent | Weight subjectivity, compensatory | Most trade studies |
| AHP | Structured weight derivation, consistency check | Effort grows with criteria count; rank reversal issues | High-stakes weighting disputes |
| Pugh | Fast, low information demand | Coarse | Early concept screening |
| MAUT | Handles nonlinear preferences and mixed units | Requires elicitation of value functions | Complex, quantitative decisions |
| LCC / cost-effectiveness | Captures full cost | Needs reliable cost data | Capital equipment decisions |
| Monte Carlo | Quantifies uncertainty | Needs input distributions | Risk-dominated decisions |
| Set-based design | Reduces premature commitment | Higher parallel effort | Immature technologies |

### Sensitivity and Robustness Analysis

A selection is only credible if it survives changes in assumptions.

- **Weight sensitivity:** vary each weight (e.g., ±20%) and check if the ranking changes.
- **Score sensitivity:** vary uncertain scores within plausible ranges.
- **Scenario testing:** evaluate under different operational scenarios (e.g., high volume, degraded network, facility expansion).
- **Break-even analysis:** find the weight or cost value at which the ranking flips.
- **Dominance check:** identify alternatives that are strictly worse on all criteria and discard them.

For two alternatives with scores $S_B$ and $S_C$, the critical weight shift for criterion $k$ that equalizes them satisfies:

$$\Delta S(w_k) = S_B(w_k) - S_C(w_k) = 0$$

If a small change in a weight flips the ranking, the decision is fragile and deserves additional analysis, prototyping, or explicit risk acceptance.

```mermaid
flowchart TD
    A[Initial ranking] --> B[Vary weights and scores]
    B --> C{Ranking stable?}
    C -- Yes --> D[Proceed with selection]
    C -- No --> E[Identify sensitive criteria]
    E --> F[Gather better data / prototype / refine criteria]
    F --> B
```

### Design Considerations for Robotics and Automation Synthesis

#### Mechanical and Kinematic Synthesis

| Decision | Considerations |
| --- | --- |
| Kinematic configuration | Workspace shape, payload, stiffness, singularities, cost |
| Actuation | Electric (servo/BLDC), pneumatic, hydraulic; torque density, controllability, safety |
| Transmission | Harmonic drives, planetary gearboxes, belts; backlash, efficiency, compliance |
| Structure | Stiffness-to-mass, thermal stability, manufacturability |
| End effector | Gripper type, compliance, changeover, sensing |

Joint torque sizing checks such as the following are typical of synthesis-level feasibility analysis:

$$\tau_{\text{required}} = J\ddot{\theta} + \tau_{\text{gravity}} + \tau_{\text{friction}} + \tau_{\text{payload}}$$

with a selected motor-gearbox combination required to satisfy $\tau_{\text{rated}} \ge k_{\text{margin}} \, \tau_{\text{required}}$ across the duty cycle (also considering RMS torque and thermal limits).

#### Sensing and Perception Synthesis

| Option | Strengths | Weaknesses |
| --- | --- | --- |
| 2D safety LiDAR | Certified options, robust, long range | Planar coverage only |
| 3D LiDAR | Rich geometry | Cost, compute, limited certification |
| Stereo/RGB-D camera | Dense, low cost | Lighting sensitivity, range/accuracy limits |
| Radar | Robust to dust/fog | Coarse resolution |
| Force-torque / tactile | Contact-rich tasks | Cost, calibration, noise |
| Encoders / IMU | Proprioception | Drift, calibration |

Sensor fusion architectures should be selected with explicit consideration of failure modes and diagnostic coverage.

#### Compute and Software Architecture Synthesis

- **Real-time vs. non-real-time partitioning** (RTOS or PREEMPT_RT Linux for control; general-purpose OS for planning/perception).
- **Middleware choice** (e.g., ROS 2 with DDS, OPC UA, MQTT, EtherCAT for deterministic fieldbus).
- **Deployment topology** (embedded, edge, cloud) and network dependencies.
- **Software architecture style** (layered, component-based, publish-subscribe, behavior trees, state machines).
- **Build vs. buy** for planners, perception stacks, and fleet managers.

**Example: Layered Software Allocation**

| Layer | Example Content | Typical Platform |
| --- | --- | --- |
| Fleet / task | Job scheduling, traffic management | Server/edge |
| Skill / behavior | Navigation, grasp planning, behavior trees | Onboard PC |
| Real-time control | Servo loops, trajectory interpolation | Real-time controller / drives |
| Safety | Safe stop, speed and separation monitoring | Safety PLC / safety-rated drive |

#### Safety Architecture Synthesis

Risk reduction follows the **three-step method**: (1) inherently safe design, (2) safeguarding and complementary protective measures, (3) information for use. Synthesis choices should:

- Prefer **inherently safe** mechanical and power/force limitations when feasible.
- Segregate **safety-related** functions from non-safety functions.
- Choose architectures (category, redundancy, diagnostics) to meet the required performance level or SIL, verified through calculation (e.g., using $MTTF_d$, $DC_{avg}$, and CCF assessments under ISO 13849-1).
- Define **safe states** and fault reactions for each mode.

#### Cybersecurity Synthesis

- Network segmentation (IT/OT zones and conduits per IEC 62443 concepts)
- Authentication and authorization for operator and maintenance access
- Secure update mechanisms and signed firmware
- Logging and monitoring

#### Human Factors Synthesis

- Operator interface design (situational awareness, alarms, error prevention)
- Maintenance access, tool-less replacement, and diagnostics
- Training and procedure design

### Interface and Integration Definition in Synthesis

Each selected architecture must define interfaces early to avoid integration failures.

| Interface Attribute | Example |
| --- | --- |
| Physical | Connector type, mounting pattern, cable routing |
| Electrical | Voltage, current, grounding, EMC |
| Data/protocol | EtherCAT PDO mapping, CIP Safety, OPC UA information model |
| Timing | Cycle time, latency, jitter bounds |
| Fault behavior | Timeout, default value, safe state |
| Ownership | Responsible team or supplier, change control |

**Modular design** and **interface stability** allow subsystems to be replaced or upgraded with limited ripple effects. Coupling and cohesion can be reasoned about with a **Design Structure Matrix (DSM)**:

|  | Perception | Planning | Control | Safety | HMI |
| --- | --- | --- | --- | --- | --- |
| Perception | – | X |  | X |  |
| Planning | X | – | X |  | X |
| Control |  | X | – | X |  |
| Safety | X |  | X | – | X |
| HMI |  | X |  | X | – |

An "X" marks a dependency. Clustering the DSM reveals natural module boundaries and highlights integration hot spots.

### Budgets and Margin Management

Synthesis must close the budgets established during allocation.

| Budget | Typical Formulation |
| --- | --- |
| Mass | $\sum m_i \le m_{\text{limit}}$ |
| Power | $\sum P_i \le P_{\text{supply}}$ with peak/average distinction |
| Latency | $\sum T_i \le T_{\text{system}}$ |
| Reliability | $\lambda_{\text{sys}} = \sum \lambda_i$ (series, constant failure rates) |
| Accuracy | $\epsilon_{\text{total}} = \sqrt{\sum \epsilon_i^2}$ for independent random errors |
| Cost | $\sum C_i \le C_{\text{target}}$ |

Retain **margins** (e.g., 10–30% depending on technology maturity) and track them at each design review. The percentages here are illustrative; the appropriate margin depends on organizational policy, uncertainty, and risk.

### Technical Risk and Maturity Considerations

| Concept | Description |
| --- | --- |
| Technology Readiness Level (TRL) | Maturity of a technology (1–9 scale) |
| Integration Readiness Level (IRL) | Maturity of interfaces between components |
| Manufacturing Readiness Level (MRL) | Producibility maturity |
| Risk register | Likelihood × consequence, owner, mitigation |
| Spike / prototype | Time-boxed experiment to retire a specific risk |

High-risk choices should be paired with **fallback options** and decision points ("off-ramps") so that the program can switch to an alternative if the risk materializes.

### Documenting the Decision

A decision record protects rationale and enables later revisits. A typical **Architecture Decision Record (ADR)** or trade study report includes:



```
Decision ID:        AD-007
Title:              Select control architecture for pick-and-place cell
Status:             Approved
Context:            Requirements SR-020, SR-031, SR-040; drivers: safety PL d, 1 kHz control
Alternatives:       A: Centralized IPC; B: Layered distributed; C: PLC-centric vendor suite
Criteria/Weights:   Determinism 0.20, Certifiability 0.25, Flexibility 0.15, ...
Analysis Summary:   Weighted scoring, timing analysis, vendor evaluation, sensitivity results
Decision:           Alternative C for safety and motion; Alternative B pattern for vision offload
Rationale:          Best certifiability and maintainability; acceptable flexibility with edge module
Risks/Assumptions:  Vendor lock-in; vision latency assumption to be validated by prototype
Consequences:       Interfaces I-12..I-19 defined; training needs for PLC programming
Reversibility:      Moderate; interfaces isolated behind a defined gateway
Approvers / Date:   (per governance)
```

### Traceability and Baselining

```mermaid
flowchart LR
    R[Requirement] --> F[Function]
    F --> LA[Logical Element]
    LA --> PA[Physical Component / Software Module]
    PA --> I[Interfaces]
    R --> D[Decision Record]
    D --> PA
    PA --> V[Verification Evidence]
```

- Each design element traces to the functions it realizes and the requirements it satisfies.
- Each significant decision traces to the requirements and criteria that drove it.
- Selected architecture, interface definitions, and budgets are placed under **configuration control** at the design baseline (often at or before Preliminary Design Review).

### Design Reviews Associated with Synthesis and Selection

| Review | Focus |
| --- | --- |
| Concept / System Design Review | Feasibility of alternatives, chosen concept, top-level architecture |
| Preliminary Design Review (PDR) | Allocated baseline, interfaces, budgets, risk, trade study outcomes |
| Critical Design Review (CDR) | Detailed design readiness, verification plans |
| Peer and Architecture Reviews | Technical correctness, safety, security, maintainability |

Reviews should examine rationale and evidence, not just the chosen result.

### Worked Example: Selecting a Mobile Manipulation Architecture for Machine Tending

#### Requirement Summary

A mobile manipulator must tend CNC machines across a shop floor: navigate between stations, dock, open doors, load and unload parts up to 10 kg, and operate near people.

#### Architectural Drivers

- Safety in shared spaces (speed and separation monitoring, power and force limiting)
- Docking accuracy at the machine (sub-millimeter to millimeter class, depending on the task)
- Shift-long availability with charging
- Integration with machine tool interface (door, chuck signals)

#### Candidate Concepts

| Concept | Description |
| --- | --- |
| M1 | Differential-drive AMR base with a 6-axis collaborative arm, docking via fiducial and arm-mounted camera |
| M2 | Omnidirectional (mecanum) base with 6-axis arm, docking via 3D perception |
| M3 | Fixed robot cells per machine with AGV part delivery (non-mobile-manipulator alternative) |

#### Screening

M3 is retained as a **baseline alternative** because it may outperform on precision and cost per cell but is weaker on flexibility. M2 is flagged for floor-quality risk (mecanum wheels and floor unevenness), an item for prototype or site survey.

#### Selection Summary (Illustrative)

| Criterion | Weight | M1 | M2 | M3 |
| --- | --- | --- | --- | --- |
| Positioning accuracy at machine | 0.25 | 3 | 3 | 5 |
| Flexibility across stations | 0.20 | 5 | 5 | 2 |
| Safety certifiability | 0.20 | 4 | 3 | 5 |
| Life-cycle cost | 0.15 | 4 | 3 | 3 |
| Integration risk | 0.10 | 4 | 3 | 4 |
| Maintainability | 0.10 | 4 | 3 | 4 |

Weighted totals: M1 $= 0.75 + 1.00 + 0.80 + 0.60 + 0.40 + 0.40 = 3.95$; M2 $= 0.75 + 1.00 + 0.60 + 0.45 + 0.30 + 0.30 = 3.40$; M3 $= 1.25 + 0.40 + 1.00 + 0.45 + 0.40 + 0.40 = 3.90$.

M1 and M3 are close. A sensitivity check shows that raising the weight on positioning accuracy above roughly 0.30 [Inference: depends on rescaling of other weights] may flip the ranking to M3. The team therefore runs a docking-accuracy prototype for M1 before committing, with M3 retained as a fallback off-ramp if accuracy targets cannot be met.

#### Resulting Baseline

- Selected: M1 with a documented precision-docking risk and an accuracy verification milestone.
- Safety architecture: safety-rated LiDAR and safety controller on the base; arm operated within power and force limiting with additional speed and separation monitoring, verified per applicable standards.
- Interfaces defined: base-to-arm power and communication, machine-tool handshake, fleet manager API.

### Common Pitfalls and Best Practices

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Fixating on a single solution early | Missed better alternatives | Require at least two to three genuinely different concepts, including a baseline |
| Criteria that are correlated or redundant | Hidden double-counting and biased scores | Review criteria independence; merge or restructure |
| Weights chosen to justify a preferred answer | Unsound decision | Set weights before scoring; use stakeholder input and AHP where contested |
| Arithmetic and scoring errors | Wrong selection | Recompute totals, use scripts or spreadsheets with review |
| Ignoring hard constraints in scoring | A high-scoring design that is infeasible | Apply pass/fail filters first |
| No sensitivity analysis | Fragile decisions | Test weight and score variation and document results |
| Optimizing subsystems in isolation | System-level suboptimality | Evaluate at system level with integrated models |
| Underestimating integration and certification effort | Schedule and cost overruns | Include integration risk and certification cost as explicit criteria |
| Undocumented rationale | Re-litigation and knowledge loss | Maintain decision records with alternatives and evidence |
| Skipping prototyping for high-risk unknowns | Late discovery of failure | Use time-boxed proofs of concept |
| Vendor lock-in unexamined | Long-term flexibility and cost problems | Assess openness, exit cost, and interface standardization |

**Best Practices**

- Generate alternatives from functions and drivers, not from familiar products.
- Use staged selection: screen coarsely, then evaluate finalists in depth.
- Tie criteria directly to stakeholder needs, measures of effectiveness, and requirements.
- Keep the logical architecture stable while physical alternatives vary.
- Quantify where data exists; state assumptions and uncertainty where it does not.
- Preserve margins and define off-ramps for high-risk selections.
- Involve safety, software, mechanical, electrical, operations, and maintenance disciplines in scoring.
- Revisit decisions when assumptions, requirements, or technology change, and update the baseline through change control.

### Design Synthesis and Solution Selection Review Checklist

- [ ] Are architectural drivers and hard constraints identified and agreed?
- [ ] Were multiple, meaningfully different alternatives generated, including a baseline?
- [ ] Is each alternative traceable to the allocated functional architecture?
- [ ] Are interfaces, budgets, and allocations defined for each finalist?
- [ ] Are criteria independent, measurable, and linked to requirements?
- [ ] Were weights set and documented before scoring?
- [ ] Are scores supported by analysis, simulation, testing, or vendor data?
- [ ] Have arithmetic and normalization been independently checked?
- [ ] Was sensitivity and robustness analysis performed?
- [ ] Are technical, schedule, safety, and certification risks recorded with mitigations?
- [ ] Is the decision rationale documented and approved through governance?
- [ ] Is the selected design baselined with updated traceability and derived requirements?

**Conclusion**

Design Synthesis and Solution Selection transform an allocated functional architecture into a justified physical and logical design. Synthesis widens the option space through systematic generation of alternatives, and selection narrows it through explicit criteria, analysis, sensitivity testing, and risk assessment. In robotics and automation, where mechanical, electrical, software, safety, and human factors concerns are tightly coupled, disciplined trade studies, early interface definition, and well-documented decisions reduce integration risk and support certification. The output is a baselined architecture with traceable rationale, closed budgets, and defined fallback options, ready to move into detailed design, integration, and verification.

**Related Topics**

- Architecture Trade Studies and Decision Analysis
- Morphological Analysis and Concept Generation
- Analytic Hierarchy Process and Multi-Criteria Decision Making
- Interface Management and Interface Control Documents
- Design Structure Matrix and Modularity Analysis
- Safety Architecture Design and Performance Level Verification
- Model-Based Systems Engineering with SysML
- Technology Readiness and Risk Management
- Life-Cycle Cost Modeling
- Set-Based Design and Design Space Exploration
- Preliminary and Critical Design Reviews
- Verification and Validation Planning