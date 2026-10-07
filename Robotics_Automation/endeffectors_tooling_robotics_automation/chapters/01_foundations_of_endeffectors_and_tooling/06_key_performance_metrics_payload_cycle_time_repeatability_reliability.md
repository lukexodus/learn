## Key Performance Metrics

<syllabot_broad_topic/>

### Overview

Performance metrics translate the qualitative goals of a robotic tooling system ("fast," "precise," "dependable") into numbers that can be specified, measured, compared, and verified. For end-effectors, four metric families dominate design and procurement decisions:

1. **Payload:** how much mass and moment the tool-plus-part combination imposes on the manipulator, and how much the tool may weigh.
2. **Cycle time:** how long the tool takes to perform its functions and how that time contributes to overall throughput.
3. **Repeatability (and accuracy):** how consistently and how correctly the tool positions or holds a part or process point.
4. **Reliability:** how long and how dependably the tool performs without failure, and how quickly it can be restored when it fails.

These metrics are **coupled**. Reducing tool mass improves payload margin and cycle time but may reduce stiffness and therefore repeatability under load. Adding sensing improves reliability through detection but adds mass and time. Effective tooling engineering treats them as a joint optimization rather than four independent targets.

**Key Points**

- A metric is only meaningful with its **test conditions**: load, speed, temperature, supply pressure, number of samples, and measurement method.
- Datasheet values are typically measured under favorable, standardized conditions; application values are usually worse, so derate deliberately.
- Robot-level performance definitions (for example, ISO 9283 for pose accuracy and repeatability) apply to the manipulator; tool-level performance must be characterized on the tool itself and then combined with the robot in an error budget.
- Always separate **capability** (what the tool can do) from **requirement** (what the application needs), and track the margin between them.

```mermaid
flowchart TD
    KPM[Key Performance Metrics] --> PL[Payload]
    KPM --> CT[Cycle Time]
    KPM --> RP[Repeatability and Accuracy]
    KPM --> RL[Reliability]

    PL --> PL1[Tool mass and CG]
    PL --> PL2[Part mass]
    PL --> PL3[Inertia and moments]
    PL --> PL4[Load diagram compliance]

    CT --> CT1[Actuation time]
    CT --> CT2[Motion time]
    CT --> CT3[Sensing and settling]
    CT --> CT4[Tool change time]

    RP --> RP1[Positional repeatability]
    RP --> RP2[TCP accuracy]
    RP --> RP3[In-grasp shift]
    RP --> RP4[Changer repeatability]

    RL --> RL1[MTBF / MTTF / B10]
    RL --> RL2[Availability]
    RL --> RL3[Maintainability MTTR]
    RL --> RL4[Failure modes and diagnostics]

    PL -. mass affects .-> CT
    CT -. speed affects .-> RP
    RP -. stiffness vs mass .-> PL
    RL -. sensing adds mass/time .-> CT
```

---

### Payload

#### Definition and Scope

**Payload** is the mass that the manipulator carries at its wrist. In tooling engineering it is used in several related ways:

| Term | Meaning |
| --- | --- |
| **Rated payload** | Maximum mass the robot manufacturer allows at the wrist, valid only within a stated center-of-gravity (CoG) envelope and under stated conditions |
| **Tool mass** | Mass of the end-effector, adapter plates, fingers, sensors, and dress-pack portion carried by the wrist |
| **Part (workpiece) mass** | Mass of the object being handled |
| **Total wrist load** | Tool plus part (plus any process media such as adhesive or coolant carried on the tool) |
| **Payload margin** | Reserve between rated payload and total wrist load |
| **Payload ratio** | Ratio of handled part mass to tool mass (a design-efficiency indicator for grippers) |

#### Mass, Center of Gravity, and Inertia

The combined mass and CoG of tool and part determine wrist loading:

$$m_{\text{total}} = m_{\text{tool}} + m_{\text{part}}$$



$$\mathbf{r}_{\text{cg}} = \frac{m_{\text{tool}}\,\mathbf{r}_{\text{tool}} + m_{\text{part}}\,\mathbf{r}_{\text{part}}}{m_{\text{total}}}$$

where $\mathbf{r}_{\text{tool}}$ and $\mathbf{r}_{\text{part}}$ are the CoG position vectors of tool and part in the flange frame. The inertia tensor of the combined body about the combined CoG follows from the parallel-axis theorem applied to each body:

$$\mathbf{I}_{\text{total}} = \sum_{k \in \{\text{tool, part}\}} \left[\mathbf{I}_k + m_k\left(\|\mathbf{d}_k\|^2 \mathbf{E}_3 - \mathbf{d}_k\mathbf{d}_k^\top\right)\right]$$

with $\mathbf{d}_k = \mathbf{r}_k - \mathbf{r}_{\text{cg}}$ and $\mathbf{E}_3$ the $3\times3$ identity matrix.

Wrist loading has three components that each have their own limit in the robot's specification:

- **Mass** (force on the flange, dominated by gravity and acceleration).
- **Static and dynamic moment** (mass times lever arm, plus inertial reaction).
- **Moment of inertia** about the wrist axes (limits angular acceleration of the wrist joints).

A quick static moment check:

$$M_{\text{static}} = m_{\text{total}}\,g\,d_{\perp} \le M_{\text{rated}}$$

where $d_{\perp}$ is the perpendicular distance from the wrist axis to the combined CoG. The manufacturer's **load diagram** is the authoritative source; it usually plots allowable mass against CoG distance along and perpendicular to the flange axis.

**Key Points**

- Exceeding the payload or inertia rating typically produces reduced accuracy, faster gearbox wear, drive overload alarms, or protective stops, though the precise behavior varies by robot model.
- Incorrect payload parameters in the controller (wrong mass or CoG) degrade path accuracy and can cause false collision detection even when the physical load is within limits.

#### Payload Budgeting

The allowable tool mass is what remains after accounting for the part and a margin:

$$m_{\text{tool,max}} = m_{\text{rated}}(\mathbf{r}_{\text{cg}}) - m_{\text{part,max}} - m_{\text{margin}}$$

Note that $m_{\text{rated}}$ depends on the CoG position, so the calculation is iterative when tool geometry changes.

#### Payload Efficiency Metric for Grippers

A common comparison metric is the **payload-to-tool-mass ratio**:

$$\eta_{m} = \frac{m_{\text{part,max}}}{m_{\text{tool}}}$$

A higher ratio indicates a more mass-efficient tool. Values are only comparable when the parts and grip conditions (friction, acceleration) are comparable. [Inference: ratios in datasheets sometimes use the rated gripper "recommended workpiece weight" rather than a dynamic case, so conclusions about handling capacity should be checked against actual acceleration.]

**Example**

A robot is rated 8 kg at a CoG distance of 100 mm from the flange. The proposed tool is 2.4 kg (gripper 1.6 kg, adapter 0.4 kg, fingers 0.4 kg), with part mass up to 1.5 kg, and a required 20% margin on rated payload (1.6 kg).

$$m_{\text{tool,max}} = 8 - 1.5 - 1.6 = 4.9\ \text{kg}$$

Tool mass 2.4 kg is below the 4.9 kg limit. Check the CoG: with tool CoG at 60 mm and part CoG at 130 mm from the flange:

$$r_{\text{cg}} = \frac{2.4 \times 60 + 1.5 \times 130}{3.9} = \frac{144 + 195}{3.9} \approx 86.9\ \text{mm}$$

**Output**

Combined mass is 3.9 kg with CoG at about 87 mm, inside the 100 mm reference of the rating, so the assumed 8 kg rating applies with substantial margin. The payload ratio is $1.5 / 2.4 \approx 0.63$. Verify against the actual load diagram and the inertia limit before finalizing.

#### Practical Payload Guidance

- Include **all** wrist-carried mass: cables and hoses hanging from the tool, tool-changer plate, sensors, covers, and fluids in the tool (for example, adhesive cartridges).
- Account for **variable payload**: a gripper that is loaded on the outbound leg and empty on return has different dynamics per leg, and some controllers support switching payload parameters during the program.
- Consider **dynamic payload capability**: high accelerations effectively multiply the load. Many robots publish reduced rated speed or acceleration at heavier loads.
- For **collaborative** robots, payload includes safety-related behavior: heavier loads can lower allowable speeds under power-and-force limiting.

---

### Cycle Time

#### Definition and Decomposition

**Cycle time** is the elapsed time to complete one full operation sequence (for example, pick, transfer, place, return). Tool-related contributions must be separated from robot motion time so that improvement effort is directed correctly.

$$T_{\text{cycle}} = T_{\text{move}} + T_{\text{act}} + T_{\text{settle}} + T_{\text{sense}} + T_{\text{tc}} + T_{\text{wait}}$$

| Component | Description | Tool Influence |
| --- | --- | --- |
| $T_{\text{move}}$ | Robot motion between waypoints | Tool mass and inertia limit acceleration; long tools reduce reachable speed near limits |
| $T_{\text{act}}$ | Tool actuation (close, open, vacuum on/off, dispense start) | Directly determined by tool design and utilities |
| $T_{\text{settle}}$ | Time for vibration or oscillation to decay before contact | Depends on tool stiffness and damping |
| $T_{\text{sense}}$ | Verification (part-present check, vision, force check) | Sensor response and processing time |
| $T_{\text{tc}}$ | Tool change (if applicable) | Changer lock/unlock plus travel to and from rack |
| $T_{\text{wait}}$ | Waiting on external equipment | Not tool-driven, but tool speed may reduce waiting if it enables parallel operation |

#### Gripper Actuation Time

For a gripper, the practical figure is the **open/close time** under stated load and supply conditions. Total actuation time includes command latency, valve or drive response, motion, and confirmation:

$$T_{\text{act}} = T_{\text{cmd}} + T_{\text{valve/drive}} + T_{\text{stroke}} + T_{\text{confirm}}$$

For a pneumatic gripper, the stroke time depends on cylinder volume, flow capacity of the supply path, and load; long or narrow hoses add lag. For an electric gripper, the profile is governed by velocity limits, force limits, and controller update rates.

A first-order pneumatic estimate of stroke time for a cylinder of volume $V$ filling through an effective flow conductance can be written as a time constant:

$$\tau_{\text{pneu}} \approx \frac{V}{C\,\rho_0\,a_0}$$

but real behavior is nonlinear (choked flow, valve dynamics, load), so this is only suitable for order-of-magnitude intuition. [Speculation: exact stroke-time prediction generally requires supplier data or measurement.]

#### Motion Contribution and Tool Mass

Because wrist joints have small torque budgets, tool inertia constrains angular acceleration:

$$\alpha_{\max} \approx \frac{\tau_{\max}}{I_{\text{wrist,eff}} + I_{\text{tool}}}$$

so reducing $I_{\text{tool}}$ (through lighter tools and shorter offsets) yields faster wrist reorientation. Time optimal trajectories are constrained by joint torque, speed, and thermal limits, and the tool contributes to each.

#### Throughput and OEE Relationship

Cycle time links to throughput and to overall equipment effectiveness:

$$\text{Throughput} = \frac{3600}{T_{\text{cycle}}}\ \ \text{parts/hour}$$



$$\text{OEE} = A \times P \times Q$$

where $A$ is availability (uptime fraction), $P$ is performance (ratio of actual to ideal cycle rate), and $Q$ is quality (fraction of good parts). Tool reliability influences $A$, tool speed influences $P$, and tool precision and grasp stability influence $Q$.

**Example**

A cell targets 200 parts per hour. What is the maximum cycle time, and what tool actuation budget remains?

$$T_{\text{cycle,max}} = \frac{3600}{200} = 18\ \text{s}$$

Suppose robot motion requires 14.2 s, sensing and settling 0.8 s, and a 5% schedule margin (0.9 s) is reserved:

$$T_{\text{act,budget}} = 18 - 14.2 - 0.8 - 0.9 = 2.1\ \text{s}$$

With two actuation events per cycle (grasp and release):

$$T_{\text{act,each}} \le \frac{2.1}{2} = 1.05\ \text{s}$$

**Output**

Each open or close event must complete within about 1.05 s including confirmation, which is easily met by most industrial grippers. If the target were 300 parts per hour (12 s), the budget would tighten to a negative value at the same motion time, showing that the constraint would then be robot motion and layout rather than the gripper.

#### Reducing Tool-Related Cycle Time

| Strategy | Mechanism | Trade-off |
| --- | --- | --- |
| Lighter tool, shorter offsets | Higher acceleration capability | May reduce stiffness or capacity |
| Faster actuation (bigger valves, shorter hoses, tool-mounted ejectors) | Lower $T_{\text{act}}$ | Cost, exhaust noise, air consumption |
| Pre-positioning fingers (partial stroke) | Reduces stroke travel | Requires knowing part width in advance |
| Overlapping actuation with motion (start closing before final contact, within safe limits) | Hides $T_{\text{act}}$ in $T_{\text{move}}$ | Risk of missed grasp or part disturbance |
| Multi-part or dual grippers | Handle two parts per trip | Added mass and complexity |
| Reduced sensing wait through faster sensors or parallel processing | Lower $T_{\text{sense}}$ | Sensor cost and integration effort |
| Tool-change avoidance (multi-function tools) | Lower $T_{\text{tc}}$ | Larger, heavier tool |

---

### Repeatability

#### Definitions

Precision-related terms are frequently confused. Distinguish them explicitly:

| Term | Meaning |
| --- | --- |
| **Accuracy** | Closeness of achieved pose to the commanded or true target pose |
| **Repeatability** | Closeness of agreement among poses achieved by repeatedly commanding the same target under the same conditions |
| **Resolution** | Smallest increment that can be commanded or detected |
| **Precision** | Colloquial; often used to mean repeatability, but should be avoided in specifications without definition |
| **Positioning error** | Difference between commanded and achieved position |

```mermaid
flowchart LR
    A[Target point] --> B[Accurate and repeatable: cluster centered on target]
    A --> C[Repeatable but inaccurate: tight cluster offset from target]
    A --> D[Accurate on average but not repeatable: scattered around target]
    A --> E[Neither: scattered and offset]
```

Robot-level repeatability is often characterized following procedures such as those in ISO 9283, which specifies test conditions (load, speed, poses) and statistical treatment. The result is quoted for the manipulator, typically at the flange or a defined test point, not for the tool tip under process loads.

#### Statistical Formulation

Repeatability is expressed statistically. For $n$ trials reaching a nominal position, with measured positions $\mathbf{p}_j$ and mean position $\bar{\mathbf{p}}$:

$$\bar{\mathbf{p}} = \frac{1}{n}\sum_{j=1}^{n}\mathbf{p}_j$$



$$\ell_j = \|\mathbf{p}_j - \bar{\mathbf{p}}\|, \qquad \bar{\ell} = \frac{1}{n}\sum_{j=1}^{n}\ell_j$$



$$S_\ell = \sqrt{\frac{1}{n-1}\sum_{j=1}^{n}(\ell_j - \bar{\ell})^2}$$



$$RP_{\text{pos}} = \bar{\ell} + 3\,S_\ell$$

This $RP_{\text{pos}}$ form (mean radial deviation plus three sample standard deviations) follows the style of ISO 9283 position repeatability. Other conventions (for example, quoting $\pm$ of a range, or 2-sigma values) exist; always confirm which convention a datasheet uses. The **accuracy** counterpart uses the offset of the mean from the commanded target:

$$AP_{\text{pos}} = \|\bar{\mathbf{p}} - \mathbf{p}_{\text{cmd}}\|$$

#### Tool-Level Repeatability Contributions

The tool contributes to overall repeatability through several mechanisms:

| Contributor | Mechanism | Typical Mitigation |
| --- | --- | --- |
| **Mounting repeatability** | Flange or tool-changer relocation error each mount cycle | Precision dowels; high-repeatability changers; recalibration after change |
| **Finger and jaw play** | Clearance in guides and linkages | Preloaded guides, zero-backlash mechanisms |
| **In-grasp part shift** | Part slides or rotates during grasp, acceleration, or release | Form-closure features, self-centering, grip force margin |
| **Compliance** | Deflection under process or inertial load | Stiffer structure, force compensation |
| **Thermal drift** | Expansion of tool and mounting | Materials with low expansion, warm-up routine, in-process measurement |
| **TCP calibration uncertainty** | Error in the tool offset transform | Multi-point calibration, laser or vision-based verification |
| **Wear** | Progressive change of contact surfaces | Inspection intervals, replaceable wear parts |

#### Error Budget Combination

For independent random error sources, contributions combine by root-sum-square (RSS), while known systematic offsets add algebraically:

$$\varepsilon_{\text{rep,total}} = \sqrt{\varepsilon_{\text{robot}}^2 + \varepsilon_{\text{mount}}^2 + \varepsilon_{\text{grasp}}^2 + \varepsilon_{\text{fixture}}^2}$$

A conservative worst-case alternative sums the magnitudes:

$$\varepsilon_{\text{wc}} = \varepsilon_{\text{robot}} + \varepsilon_{\text{mount}} + \varepsilon_{\text{grasp}} + \varepsilon_{\text{fixture}}$$

RSS assumes independence and approximately Gaussian behavior. Where parts must always assemble (tight fits), worst-case or statistically derived capability indices are preferable. [Inference: the choice depends on the acceptable failure rate of the process.]

**Example**

Robot repeatability 0.03 mm; changer repeatability 0.01 mm; in-grasp shift 0.04 mm; fixture location repeatability 0.02 mm.

RSS:

$$\varepsilon_{\text{rep,total}} = \sqrt{0.03^2 + 0.01^2 + 0.04^2 + 0.02^2} = \sqrt{0.0009 + 0.0001 + 0.0016 + 0.0004} = \sqrt{0.0030} \approx 0.055\ \text{mm}$$

Worst case:

$$\varepsilon_{\text{wc}} = 0.03 + 0.01 + 0.04 + 0.02 = 0.10\ \text{mm}$$

**Output**

The RSS estimate is about 0.055 mm and the worst-case stack is 0.10 mm. In-grasp shift is the dominant term, so the most effective improvement would be a self-centering or form-closure finger design rather than a more repeatable robot.

#### TCP Sensitivity to Orientation Error

Angular repeatability of the tool multiplies with lever arm length $L$:

$$\delta p \approx L\,\delta\theta$$

For a 250 mm tool with 0.02 degrees ($\approx 3.5 \times 10^{-4}$ rad) angular repeatability, the tip position varies by about $250 \times 3.5\times10^{-4} \approx 0.087$ mm, which can exceed the robot's own positional repeatability. Long tools therefore demand tighter angular control.

#### Measurement Methods

| Method | Use | Notes |
| --- | --- | --- |
| Laser tracker or interferometer | High-accuracy pose measurement | Costly; excellent for characterization |
| Coordinate measuring machine (CMM) on placed parts | Verifies process outcome | Measures the whole chain, not the tool alone |
| Dial indicators, touch probes | Local repeatability checks | Simple, limited dimensionality |
| Vision-based measurement | In-line verification | Depends on calibration and resolution |
| Repeated mount tests on a fixture with displacement sensors | Tool changer repeatability | Define number of cycles and conditions |

Sample size matters: statistics from a handful of trials have wide uncertainty, so standard-style tests specify a minimum number of repeated cycles and defined measurement poses.

---

### Reliability

#### Definitions

**Reliability** is the probability that a tool performs its required function under stated conditions for a stated time or number of cycles. Related concepts:

| Term | Meaning |
| --- | --- |
| **MTTF (Mean Time To Failure)** | Expected operating time to first failure for non-repairable items |
| **MTBF (Mean Time Between Failures)** | Expected operating time between failures for repairable items |
| **MTTR (Mean Time To Repair)** | Expected time to restore function after failure |
| **Availability** | Fraction of time the tool is ready to operate |
| **Failure rate $\lambda$** | Expected failures per unit time or per cycle |
| **B10 life** | Number of cycles by which 10% of a population is expected to have failed (common for pneumatic and electromechanical components) |
| **Service life / rated life** | Cycle count or time to which the manufacturer guarantees specified performance under stated conditions |
| **Maintainability** | Ease and speed of restoring function |
| **Durability** | Ability to withstand wear and environment over life |

#### Core Reliability Mathematics

Assuming a constant failure rate (the "useful life" region of the bathtub curve), reliability follows the exponential model:

$$R(t) = e^{-\lambda t}, \qquad \text{MTBF} = \frac{1}{\lambda}$$

For wear-out failures, the **Weibull distribution** is more appropriate:

$$R(t) = \exp\!\left[-\left(\frac{t}{\eta}\right)^{\beta}\right]$$

where $\eta$ is the characteristic life (63.2% failed) and $\beta$ is the shape parameter: $\beta < 1$ indicates early failures, $\beta \approx 1$ random failures, and $\beta > 1$ wear-out. The B10 life follows from setting $R = 0.9$:

$$B_{10} = \eta\,\left(-\ln 0.9\right)^{1/\beta} \approx \eta\,(0.1054)^{1/\beta}$$

Inherent availability combines failure and repair characteristics:

$$A_{\text{inh}} = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

```mermaid
flowchart LR
    subgraph BATHTUB[Failure Rate over Life]
        E[Early life: infant mortality, beta less than 1] --> U[Useful life: random failures, beta near 1] --> W[Wear-out: beta greater than 1]
    end
    E --> M1[Mitigate: burn-in, quality control, commissioning tests]
    U --> M2[Mitigate: design margins, diagnostics, spares]
    W --> M3[Mitigate: preventive replacement at B10 or scheduled intervals]
```

#### System Reliability of a Tool

A tool is a system of components. If any single component failure causes tool failure (series structure):

$$R_{\text{tool}}(t) = \prod_{i=1}^{N} R_i(t), \qquad \lambda_{\text{tool}} = \sum_{i=1}^{N}\lambda_i$$

Adding components (sensors, couplings, valves) therefore tends to lower series reliability unless the added parts provide redundancy or detection that prevents downstream failure. Redundant (parallel) structures raise reliability:

$$R_{\text{par}}(t) = 1 - \prod_{i=1}^{N}\bigl(1 - R_i(t)\bigr)$$

**Example**

A gripper comprises a guide (failure rate $2 \times 10^{-7}$ per cycle), a piston seal ($5 \times 10^{-7}$), a position sensor ($1 \times 10^{-7}$), and a valve ($3 \times 10^{-7}$). Assume series structure and constant rates per cycle:

$$\lambda_{\text{tool}} = (2 + 5 + 1 + 3) \times 10^{-7} = 1.1 \times 10^{-6}\ \text{failures/cycle}$$



$$\text{MTBF}_{\text{cycles}} = \frac{1}{1.1\times10^{-6}} \approx 9.1 \times 10^{5}\ \text{cycles}$$

At 200 cycles per hour, 16 hours per day:

$$\text{MTBF}_{\text{days}} = \frac{9.1\times10^{5}}{200 \times 16} \approx 284\ \text{days}$$

**Output**

The tool would be expected to fail roughly once every 284 operating days on average. The piston seal (largest contribution, about 45%) is the priority for redesign, higher-grade material, or scheduled replacement. These rates are illustrative; real values come from supplier data, life tests, or field data, and constant-rate assumptions do not capture wear-out.

#### Failure Modes of End-Effectors

| Category | Examples | Detection / Mitigation |
| --- | --- | --- |
| **Mechanical wear** | Finger pad wear, guide wear, gear backlash growth | Inspection, wear indicators, scheduled replacement |
| **Fatigue** | Cracked fingers, broken springs, dress-pack cable breakage | Design for fatigue life, strain relief, cycle counting |
| **Sealing and leakage** | Pneumatic leaks, vacuum cup degradation | Vacuum/pressure monitoring, leak tests |
| **Contamination** | Chips, dust, oil in mechanisms and sensors | Sealing, wipers, air purge, cleaning schedule |
| **Electrical / electronic** | Connector wear, sensor drift, motor overheating | Diagnostics, temperature monitoring, connector strain relief |
| **Grasp failure** | Missed pick, slip, part drop | Grip verification, force or width monitoring |
| **Collision damage** | Bent fingers, damaged flange | Collision protection devices, soft-stop limits |
| **Calibration drift** | TCP change, thermal drift | Periodic re-calibration, in-process checks |
| **Software / configuration** | Wrong parameters after a tool change | Tool ID and parameter tables, verification steps |

#### Design Practices for Reliability

- **Derate:** operate components well within ratings (pressure, current, temperature, load).
- **Fail-safe design:** define the behavior on loss of air, power, or signal (hold or release, per the risk assessment).
- **Diagnostics and condition monitoring:** count cycles, monitor motor current, vacuum level, temperature, and stroke time trends to predict wear before failure.
- **Protection:** collision or overload devices, sealing, covers, and hose or cable strain relief.
- **Maintainability:** quick finger swap, standardized wear parts, accessible service points, clear inspection intervals.
- **Spare strategy:** stock critical wear parts and consider a hot-swappable spare tool.
- **Failure Mode and Effects Analysis (FMEA):** systematically rank failure modes by severity, occurrence, and detectability to prioritize design actions.

#### Reliability Testing

| Test Type | Purpose | Notes |
| --- | --- | --- |
| **Cycle life test** | Estimate wear-out life under nominal load | Run to a defined cycle count or failure; record degradation (force, time, backlash) |
| **Accelerated life test** | Compress test time via higher load or cycle rate | Requires a valid acceleration model; may introduce non-representative failure modes |
| **Environmental test** | Verify function under temperature, humidity, contaminants | Aligned to IP rating and operating environment |
| **Fault-injection test** | Verify fail-safe behavior (power or air loss, sensor failure) | Confirms safety requirements |
| **Field data analysis** | Refine MTBF and identify systematic issues | Requires structured failure logging |

Confidence in a demonstrated MTBF depends on total test time and failure count. For a zero-failure test of total operating time $T_{\text{tot}}$ under the exponential model, a one-sided lower confidence bound on MTBF at confidence $C$ is:

$$\text{MTBF}_{\text{lower}} = \frac{T_{\text{tot}}}{-\ln(1 - C)}$$

For example, $T_{\text{tot}} = 10^6$ cycles with zero failures gives a 90% confidence lower bound of $10^6 / 2.303 \approx 4.3 \times 10^5$ cycles. Small test durations therefore support only modest reliability claims.

---

### Interactions and Trade-offs Among the Four Metrics

| Change | Payload | Cycle Time | Repeatability | Reliability |
| --- | --- | --- | --- | --- |
| Lighter tool structure | Improves margin | Improves (higher acceleration) | May worsen (lower stiffness) | May worsen (fatigue) if overly thin |
| Add force/vision sensing | Adds mass | Adds sensing time | Improves (correction) | Improves (detection) or worsens (more parts) |
| Higher grip force | Larger actuator mass | Possibly slower stroke | Improves grasp stability | May increase wear or damage parts |
| Faster actuation | Larger valves or motors | Improves | May cause impact and bounce | Higher wear from impact |
| Tool changer added | Adds mass and height | Adds $T_{\text{tc}}$ | Adds mount error | Adds a wear interface |
| Compliance device added | Adds mass | Adds settle time | Absorbs misalignment, may worsen absolute accuracy | Reduces collision damage risk |

```mermaid
flowchart TD
    A[Optimization Problem] --> B[Define objective: throughput at required quality]
    B --> C[Constraints: payload limit, accuracy budget, reliability target, cost]
    C --> D[Explore design space: mass, stiffness, actuation, sensing]
    D --> E[Evaluate metrics with models and tests]
    E --> F{All requirements met with margin?}
    F -->|No| G[Adjust design or relax requirement with stakeholder approval]
    G --> D
    F -->|Yes| H[Freeze design and document assumptions]
```

---

### Specifying and Verifying Metrics

Good practice is to state each metric with a value, tolerance, condition, and verification method.

| Metric | Example Specification | Verification |
| --- | --- | --- |
| Payload | Total tool mass $\le$ 4.9 kg; combined CoG within the robot load diagram | Weighing; CoG calculation; controller payload identification |
| Cycle time | Gripper close time $\le$ 0.4 s at 6 bar with 1.5 kg part; total cycle $\le$ 18 s | Instrumented timing over 100 cycles; report mean and maximum |
| Repeatability | Part placement position repeatability $\le$ 0.06 mm (mean radial plus 3 sigma) over 30 cycles | CMM or displacement sensor measurement following a defined protocol |
| Accuracy | TCP calibration error $\le$ 0.10 mm | Independent measurement (laser tracker, touch probe) |
| Reliability | Rated life $\ge$ 5 million cycles at nominal load with less than 10% force degradation; availability $\ge$ 99% | Cycle life test; field monitoring |
| Maintainability | Finger change $\le$ 2 minutes without special tools | Timed maintenance trial |

Practices that improve the credibility of metrics:

- Report **mean, spread, and worst case**, not just a single best number.
- Specify **sample size** and **confidence level** for statistical claims.
- Record **environmental and supply conditions** (temperature, pressure, voltage).
- Re-verify after design changes, collisions, and at defined maintenance intervals.

---

### Worked Example: Integrated Metric Assessment

**Scenario:** An electric parallel gripper on a six-axis robot handles molded housings (1.2 kg maximum) at 240 parts per hour.

**Given**

- Robot rated payload 6 kg at the operating CoG; required margin 25% of rating (1.5 kg).
- Tool mass: gripper 1.1 kg, adapter 0.3 kg, fingers 0.25 kg, total 1.65 kg.
- Robot motion time 12.6 s per cycle (of a maximum cycle of $3600/240 = 15$ s).
- Gripper close and open times 0.30 s each including confirmation; sensing 0.2 s.
- Component repeatabilities: robot 0.03 mm, changer none (fixed tool), in-grasp shift 0.03 mm, fixture 0.02 mm.
- Estimated failure rate: $8 \times 10^{-7}$ per cycle, 16 h/day operation.

**Payload check**

$$m_{\text{tool,max}} = 6 - 1.2 - 1.5 = 3.3\ \text{kg} \quad \Rightarrow \quad 1.65\ \text{kg} \le 3.3\ \text{kg} \ \checkmark$$

Payload ratio: $\eta_m = 1.2 / 1.65 \approx 0.73$.

**Cycle-time check**

$$T_{\text{tool}} = 0.30 + 0.30 + 0.2 = 0.80\ \text{s}, \qquad T_{\text{cycle}} = 12.6 + 0.80 = 13.4\ \text{s} \le 15\ \text{s} \ \checkmark$$

Reserve: $15 - 13.4 = 1.6$ s (about 11%).

**Repeatability check (RSS)**

$$\varepsilon = \sqrt{0.03^2 + 0.03^2 + 0.02^2} = \sqrt{0.0009 + 0.0009 + 0.0004} = \sqrt{0.0022} \approx 0.047\ \text{mm}$$

**Reliability estimate**

Cycles per day: $240 \times 16 = 3840$. Then:

$$\text{MTBF}_{\text{cycles}} = \frac{1}{8\times10^{-7}} = 1.25\times10^{6}, \qquad \text{MTBF}_{\text{days}} = \frac{1.25\times10^{6}}{3840} \approx 325\ \text{days}$$

With a mean repair time of 45 minutes (0.75 h) and operating hours per MTBF interval $= 325 \times 16 = 5200$ h:

$$A_{\text{inh}} = \frac{5200}{5200 + 0.75} \approx 0.99986$$

**Output**

| Metric | Result | Requirement | Status |
| --- | --- | --- | --- |
| Payload | 1.65 kg tool, 1.65 of 3.3 kg allowed | Within budget | Pass, 50% margin |
| Cycle time | 13.4 s | at most 15 s | Pass, 11% reserve |
| Repeatability (RSS) | about 0.047 mm | at most 0.06 mm | Pass, thin margin; in-grasp shift and robot terms dominate |
| Reliability | MTBF about 325 days; inherent availability about 99.99% | Availability at least 99% | Pass on paper; validate with life testing |

Because the repeatability margin is comparatively thin and reliability values are estimates from assumed rates, the follow-up actions are a self-centering finger design to reduce in-grasp shift and a cycle-life test to confirm the failure-rate assumption. The specific numbers depend on the assumptions listed and must be validated against measurement.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Quoting robot repeatability as tool-tip performance | Underestimated process error | Build a full error budget including tool, TCP, and part contributions |
| Ignoring dynamic loads in payload checks | Overloaded wrist despite passing a static check | Include acceleration, inertia, and load diagram limits |
| Using datasheet cycle times without load and supply conditions | Missed cycle targets | Measure under application conditions; add margin |
| Confusing accuracy with repeatability | Wrong corrective action (calibration versus mechanical fix) | Distinguish bias from scatter in measurements |
| Applying MTBF to wear-out failures | Unexpected failures near end of life | Use B10 or Weibull analysis; schedule preventive replacement |
| Adding sensors without reliability accounting | Lower series reliability | Weigh detection benefit against added failure modes |
| Small-sample repeatability tests | Unreliable statistics | Follow protocols with adequate sample size and report confidence |
| Optimizing one metric in isolation | Degrades others | Treat metrics as a coupled optimization with explicit trade-offs |

---

### Conclusion

Payload, cycle time, repeatability, and reliability form the core quantitative language of end-effector performance. Payload governs what the manipulator can carry and how fast it can move; cycle time determines throughput and is shaped by tool mass, actuation speed, and sensing; repeatability and accuracy set process quality through a stacked error budget dominated by the largest contributors; and reliability determines sustained uptime through failure rates, wear-out behavior, diagnostics, and maintainability. Because the metrics are coupled, sound tooling engineering states each one with conditions and verification methods, budgets them jointly, validates them by test, and revisits the assumptions as field data accumulates.

### Related Topics

- Robot load diagrams and payload identification procedures
- Inertia effects on wrist joint dynamics and acceleration limits
- ISO 9283 performance criteria and test methods
- Error budgets and tolerance stack-up analysis
- TCP calibration methods and verification
- Weibull analysis, B10 life, and life-test planning
- FMEA and fault-tree analysis for tooling
- Condition monitoring and predictive maintenance for grippers
- Overall Equipment Effectiveness (OEE) and throughput modeling
- Tool changer repeatability and locking mechanisms
- Statistical process control for robotic placement accuracy
- Design for maintainability and spare-part strategy