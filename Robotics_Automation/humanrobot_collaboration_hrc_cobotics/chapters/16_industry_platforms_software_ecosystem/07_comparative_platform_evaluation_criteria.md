## Comparative Platform Evaluation Criteria


### Overview

Selecting a collaborative robot (cobot) platform is a multi-criteria decision problem that combines **mechanical performance**, **safety architecture**, **software and integration capability**, **ecosystem maturity**, **commercial factors**, and **long-term risk**. No platform is best in every dimension, so a structured, weighted, and evidence-based evaluation produces more defensible outcomes than brand preference or datasheet headline numbers.

This reference defines the evaluation dimensions, the metrics and measurement methods behind each, a weighted decision-matrix method, validation procedures, and common failure modes of platform selection. It applies to collaborative platforms from any vendor, including established industrial cobots (for example the ABB GoFa, FANUC CRX, and Universal Robots e-Series), research-oriented arms (for example Franka Research 3 and KUKA LBR iiwa), and emerging manufacturers.

**Key Points**

- Evaluation should start from **application requirements**, not from platform features. Features that do not map to a requirement should carry little or no weight.
- **Datasheet values are conditional**. Payload, speed, and repeatability are specified under stated test conditions that may not match the target application.
- Evaluation evidence has tiers: vendor claims, third-party test data, and **in-house measurement on the target task**. Higher tiers should override lower ones.
- Specific figures and certifications change with product revisions. [Unverified] Verify all vendor-specific values against current manufacturer documentation and certification records.

### Evaluation Process

The evaluation follows a staged funnel, so that inexpensive filters run first and expensive measurements run only on the remaining candidates.

```mermaid
flowchart TD
    A[Define Application Requirements] --> B[Set Hard Constraints - pass or fail]
    B --> C[Long List of Candidate Platforms]
    C --> D{Meets all hard constraints?}
    D -- No --> X[Eliminate]
    D -- Yes --> E[Define Weighted Criteria]
    E --> F[Score with Documentation and Vendor Data]
    F --> G[Short List of 2 to 3 Platforms]
    G --> H[On-Site Trial or Proof of Concept]
    H --> I[Measure Task Performance and Integration Effort]
    I --> J[Risk Assessment and Safety Validation Review]
    J --> K[Total Cost of Ownership Analysis]
    K --> L[Sensitivity Analysis of Weights]
    L --> M[Final Decision and Documented Rationale]
```

#### Step 1: Requirements Definition

Capture requirements in a structured form so each can be traced to a criterion.

| Requirement Category | Example Questions |
| --- | --- |
| **Task** | What is the process (tending, assembly, screwdriving, inspection, palletizing, research)? |
| **Workpiece and tool** | What are the part mass, tool mass, geometry, and center of gravity? |
| **Workspace** | What reach, mounting orientation, and obstacles apply? |
| **Cycle time** | What throughput is required, and what is the acceptable variance? |
| **Precision** | What positional accuracy is required at the point of operation? |
| **Human interaction** | How often, how closely, and by whom (trained operators or the public)? |
| **Environment** | What dust, liquid, temperature, cleanroom, or hygiene conditions apply? |
| **Integration** | Which PLC, fieldbus, MES, and vision systems must connect? |
| **Users** | What programming skill do operators and maintainers have? |
| **Lifecycle** | What is the expected service life, and what are the support expectations? |

#### Step 2: Hard Constraints

Hard constraints are pass/fail filters applied before any scoring. Typical examples:

- Payload including tool and workpiece with a margin.
- Minimum reach to all required points, verified in simulation.
- Required ingress protection rating for the environment.
- Required certifications for the deployment region.
- Required fieldbus or communication protocol support.
- Regulatory or procurement restrictions (for example approved-vendor lists or regional trade limitations). [Unverified] Verify applicable regulations for the deployment region.

### Evaluation Dimensions

#### Dimension 1: Mechanical and Performance Criteria

| Criterion | Definition | Notes |
| --- | --- | --- |
| **Payload** | Maximum mass the flange can carry | Must include tool mass and account for center-of-gravity offset |
| **Reach and workspace** | Volume the tool center point can access | Verify with a simulated cell, including singularities and joint limits |
| **Repeatability** | Ability to return to the same taught pose | Specified per ISO 9283; different from accuracy |
| **Absolute accuracy** | Difference between commanded and achieved pose in space | Often much worse than repeatability unless calibrated; matters for offline programming and vision-guided work |
| **Speed and acceleration** | Maximum TCP and joint speeds | Collaborative-mode speeds are typically much lower than the datasheet maximum |
| **Degrees of freedom** | Number of controllable joints | A 7-DoF arm provides kinematic redundancy for null-space motion |
| **Stiffness and vibration** | Deflection and settling behavior under load | Affects process quality in screwdriving, polishing, and insertion |
| **Mass and footprint** | Arm and base size | Affects mobile-base integration and mounting structure |
| **Duty cycle and durability** | Rated continuous operation and service intervals | Vendor life claims depend on stated load and duty conditions |
| **Ingress protection** | Dust and liquid protection rating | Applies to specific arm regions and may exclude the tool |

**Key Points**

- **Repeatability is not accuracy.** A robot with 0.02 mm repeatability may have absolute errors of a millimeter or more without calibration. [Unverified] Magnitudes vary widely by model, pose, and load.
- Payload derates with reach and orientation on many platforms, so the nominal payload may not be available at full extension.

The effective payload requirement should include tool and workpiece mass with a safety margin:

$$m_{req} = (m_{tool} + m_{part}) \cdot (1 + \gamma)$$

where $m_{tool}$ is the end-effector mass, $m_{part}$ is the heaviest carried workpiece, and $\gamma$ is a margin factor (for example 0.1 to 0.25) chosen to cover measurement uncertainty and future tool changes.

The cycle-time budget can be checked as:

$$t_{cycle} = t_{motion} + t_{process} + t_{wait} + t_{handshake}$$

where $t_{motion}$ is the total move time (which depends on the collaborative speed limits actually in force), $t_{process}$ is the process time, $t_{wait}$ is idle time, and $t_{handshake}$ covers communication with external equipment.

#### Dimension 2: Safety Architecture

| Criterion | What to Verify |
| --- | --- |
| **Collaborative modes supported** | Safety-rated monitored stop, hand guiding, speed and separation monitoring, power and force limiting |
| **Contact detection method** | Joint torque sensors, motor-current estimation, or skin sensors; each has different sensitivity and dependence on correct payload data |
| **Safety-rated functions** | Safety-rated speed limits, zones, tool orientation limits, safe stops, and their performance levels |
| **Safety controller** | Dual-channel architecture, safety I/O count, integration with external safety devices |
| **Certification evidence** | Third-party test reports or certificates for ISO 10218-1, ISO 13849-1 performance level, and ISO/TS 15066 related testing |
| **Stopping performance** | Stopping time and distance at various speeds, loads, and postures |
| **Safety-function licensing** | Whether needed functions require additional paid options |
| **Configuration security** | Protection of safety parameters by checksum and password |

**Key Points**

- A robot is **not** "safe" in isolation. Safety is a property of the **complete application**: tool geometry, workpiece, speeds, layout, and human behavior. The application-level risk assessment (ISO 12100 process, ISO 10218-2 integration requirements) remains mandatory whichever platform is chosen.
- Contact-force and pressure limits for human body regions are defined in ISO/TS 15066. The permissible speed for a contact scenario depends on effective mass and the body region.

A commonly used simplified relation for the maximum permissible relative speed under power and force limiting, for a given body-region force limit, is:

$$v_{max} = \frac{F_{max}}{\sqrt{k \, \mu}}$$

where $F_{max}$ is the allowable contact force for the body region, $k$ is the effective spring constant of that body region, and $\mu$ is the reduced mass of the robot-and-human system.

[Unverified] Body-region values for $F_{max}$ and $k$ must be taken from the current edition of ISO/TS 15066, not from this reference. Confirm the applicable standard edition and any successor documents.

For speed and separation monitoring, the minimum protective separation distance follows the form:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance the human moves during the system reaction and stopping time, $S_r$ is the robot's movement during the reaction time, $S_s$ is the robot's stopping distance, $C$ is an intrusion-distance allowance, and $Z_d$ and $Z_r$ are position uncertainties of the human detection and the robot.

[Unverified] Use the definitions and constants given in the current standard when computing real separation distances.

#### Dimension 3: Software, Programming, and Usability

| Criterion | What to Assess |
| --- | --- |
| **Programming paradigms** | Icon/block programming, hand guiding, script languages, offline programming |
| **Learning curve** | Time for the target operators to build and modify a program |
| **Language expressiveness** | Support for variables, data structures, multitasking, error handling, and interrupts |
| **Simulation and offline tools** | Quality of the virtual controller and the fidelity of its timing |
| **Debugging and diagnostics** | Logging, error messages, breakpoints, and remote access |
| **Program portability** | Ability to move programs between robots and software versions |
| **Update policy** | Frequency, backward compatibility, and rollback capability |
| **Multi-robot management** | Fleet configuration, backup, and version control |

**Key Points**

- Ease of first-program creation and ease of long-term maintenance are different qualities. A block-based interface that is quick to start can become unwieldy for complex logic.
- Vendor-specific languages (proprietary scripting) create lock-in, whereas Python-based or ROS-based approaches improve portability at the cost of extra integration work.

#### Dimension 4: Integration and Interfaces

| Interface Type | Examples | Evaluation Questions |
| --- | --- | --- |
| **Fieldbus** | PROFINET, EtherNet/IP, EtherCAT, Modbus TCP | Is it natively supported or an option? What is the cycle time and I/O size? |
| **Digital and analog I/O** | Controller and flange I/O | How many points, what voltage, and is there safety-rated I/O? |
| **Tool interface** | Flange connector, tool changer, power supply | What voltage, current, and communication (for example RS-485) is available at the wrist? |
| **External motion interfaces** | Real-time streaming, servo modes | What update rate and latency, and is a licensed option required? |
| **Web and REST APIs** | Read/write of state and I/O | Is authentication supported, and what is the security model? |
| **Socket and script interfaces** | TCP command servers | Is the protocol documented and stable across versions? |
| **ROS / ROS 2 drivers** | Community or vendor drivers | Is it maintained, and which ROS distributions are supported? |
| **Vision integration** | Built-in or external camera systems | What calibration workflow applies, and what latency does the system have? |

**Key Points**

- A real-time external control interface is essential for research, sensor-guided, and teleoperation use, and it often carries a separate license on industrial platforms.
- Communication determinism matters: latency, jitter, and update rate directly affect the achievable control performance.

The stability of a delayed impedance-controlled loop degrades as latency $\tau_d$ grows relative to the control bandwidth. A common rule of thumb is to keep round-trip delay well below the shortest closed-loop time constant. [Inference] This heuristic should be validated experimentally for each platform and controller configuration.

#### Dimension 5: Ecosystem and Third-Party Support

| Criterion | What to Assess |
| --- | --- |
| **Accessory availability** | Grippers, force/torque sensors, tool changers, cameras, mounting plates |
| **Certified plug-in marketplace** | Availability of pre-integrated peripheral kits |
| **Integrator network** | Number and skill of qualified integrators in the region |
| **Community and documentation** | Forums, tutorials, sample code, and language availability |
| **Training resources** | Vendor courses, academies, and certification programs |
| **Research adoption** | Publication presence and reproducibility of results on the platform |

#### Dimension 6: Commercial and Lifecycle Factors

| Criterion | What to Assess |
| --- | --- |
| **Purchase price** | Arm, controller, pendant, and required software options |
| **Integration cost** | Engineering hours, safety hardware, fixtures, and commissioning |
| **Operating cost** | Energy, maintenance, spare parts, and consumables |
| **Support quality** | Local presence, response time, and availability of spare parts |
| **Warranty and service terms** | Duration, coverage, and exclusions |
| **Vendor viability** | Financial stability, product roadmap, and history of product-line continuity |
| **Long-term availability** | Guaranteed spares and support horizon |
| **Resale and reuse** | Ability to redeploy the robot to a different application |

Total cost of ownership over the planned service life can be expressed as:

$$TCO = C_{acq} + C_{int} + \sum_{t=1}^{T} \frac{C_{op,t} + C_{maint,t} + C_{down,t}}{(1+r)^t} - V_{res}$$

where $C_{acq}$ is acquisition cost, $C_{int}$ is integration cost, $C_{op,t}$, $C_{maint,t}$, and $C_{down,t}$ are operating, maintenance, and downtime costs in year $t$, $r$ is the discount rate, $T$ is the service horizon, and $V_{res}$ is residual value.

**Key Points**

- Integration, safety hardware, and tooling often exceed the arm's purchase price in a full deployment. [Unverified] The proportion varies widely by application and region.
- Downtime cost is frequently underestimated, so support responsiveness and spare-part availability deserve explicit weight.

### Weighted Decision Matrix Method

A weighted-sum model converts the multi-criteria problem into a comparable score while keeping assumptions explicit.

#### Procedure

1. List criteria $j = 1 \ldots n$ that trace to requirements.
2. Assign each criterion a weight $w_j$ with $\sum_j w_j = 1$.
3. Score each platform $i$ on each criterion using a defined scale (for example 1 to 5) with **written scoring anchors**.
4. Compute the total score.

$$S_i = \sum_{j=1}^{n} w_j \, s_{ij}$$

where $s_{ij}$ is the normalized score of platform $i$ on criterion $j$.

For quantitative criteria (for example payload or cycle time), normalize to a common scale, for instance min-max normalization for a "higher is better" criterion:

$$s_{ij} = \frac{x_{ij} - x_j^{min}}{x_j^{max} - x_j^{min}}$$

and the reverse form for a "lower is better" criterion:

$$s_{ij} = \frac{x_j^{max} - x_{ij}}{x_j^{max} - x_j^{min}}$$

where $x_{ij}$ is the measured value for platform $i$ on criterion $j$.

#### Example Decision Matrix (Illustrative)

| Criterion | Weight | Platform A | Platform B | Platform C |
| --- | --- | --- | --- | --- |
| Payload and reach fit | 0.15 | 4 | 5 | 3 |
| Safety features and certification | 0.20 | 5 | 4 | 3 |
| Programming usability | 0.15 | 4 | 3 | 5 |
| Integration and interfaces | 0.15 | 4 | 4 | 3 |
| Ecosystem and accessories | 0.10 | 5 | 3 | 3 |
| Support and service | 0.10 | 4 | 3 | 3 |
| Total cost of ownership | 0.15 | 3 | 4 | 5 |
| **Weighted score** | 1.00 | **4.15** | **3.85** | **3.55** |

The weighted score for Platform A is computed as:

$$S_A = 0.15(4) + 0.20(5) + 0.15(4) + 0.15(4) + 0.10(5) + 0.10(4) + 0.15(3) = 4.15$$

[Unverified] The platforms, weights, and scores above are hypothetical and are provided only to demonstrate the method. They do not represent real product comparisons.

#### Sensitivity Analysis

A weighted-sum ranking can be fragile. Test how robust the ranking is to weight changes.

- **One-at-a-time sweeps**: vary each weight by ±20% to ±50%, renormalize, and observe rank changes.
- **Monte Carlo weighting**: sample weights from a distribution around the nominal values and count how often each platform ranks first.
- **Break-even analysis**: compute the weight at which two platforms tie.

**Example: Monte Carlo weight sensitivity (Python)**

```python
import numpy as np

rng = np.random.default_rng(seed=42)

criteria = ["payload", "safety", "usability", "integration",
            "ecosystem", "support", "tco"]
nominal_w = np.array([0.15, 0.20, 0.15, 0.15, 0.10, 0.10, 0.15])

# Rows = platforms A, B, C; columns = criteria (illustrative scores 1-5)
scores = np.array([
    [4, 5, 4, 4, 5, 4, 3],
    [5, 4, 3, 4, 3, 3, 4],
    [3, 3, 5, 3, 3, 3, 5],
], dtype=float)

n_trials = 10_000
wins = np.zeros(scores.shape[0], dtype=int)

for _ in range(n_trials):
    # Dirichlet sampling centered on nominal weights; higher alpha = tighter spread
    w = rng.dirichlet(nominal_w * 50.0)
    total = scores @ w
    wins[np.argmax(total)] += 1

for name, count in zip(["A", "B", "C"], wins):
    print(f"Platform {name}: ranked first in {100 * count / n_trials:.1f}% of trials")
```

[Unverified] The concentration parameter (50.0) controls how far sampled weights deviate from nominal values. Choose it to reflect the genuine uncertainty in stakeholder preferences.

**Key Points**

- Weighted-sum scoring assumes criteria are independent and compensatory (a strong score in one criterion offsets a weak one). Safety-critical criteria should be **hard constraints**, not compensatory weights.
- Avoid double counting: for example, counting both "ease of programming" and "training time" for the same underlying factor.
- Alternative methods such as the **Analytic Hierarchy Process (AHP)**, **TOPSIS**, and **outranking methods** can address weight elicitation and non-compensatory trade-offs, at the cost of complexity. [Inference] For most cobot selections, a transparent weighted matrix with sensitivity analysis is adequate.

### Measurement and Validation Methods

Documentation-based scoring should be confirmed with measurements on the shortlisted platforms.

| Property | Measurement Approach |
| --- | --- |
| **Pose repeatability** | Repeated returns to a set of poses measured with a dial indicator, laser tracker, or external camera, following ISO 9283 principles |
| **Absolute accuracy** | Compare commanded and tracked poses across the workspace, with and without calibration |
| **Cycle time** | Run the actual task at the intended collaborative speed settings and log statistics over many cycles |
| **Contact force and pressure** | Use a calibrated force and pressure measurement device on representative body-region locations and measure at realistic speeds and postures |
| **Stopping time and distance** | Trigger the protective stop at various speeds, loads, and poses and measure stopping behavior |
| **Communication latency and jitter** | Timestamp round-trip messages over the intended interface and collect the distribution, not only the mean |
| **Thermal drift** | Measure position over a warm-up period since accuracy may drift as joints heat up |
| **Long-run reliability** | Run extended cycle tests and log faults, error codes, and interventions |
| **Usability** | Timed tasks with representative operators programming a defined sample job |

**Example: Computing repeatability statistics from measured poses (Python)**

```python
import numpy as np

# measured_positions: N x 3 array of measured TCP positions (mm) after repeated
# returns to the same commanded pose (values illustrative)
measured_positions = np.array([
    [500.012, 200.005, 300.008],
    [500.018, 200.002, 300.011],
    [500.009, 200.007, 300.004],
    [500.015, 200.001, 300.010],
    [500.011, 200.006, 300.007],
])

barycenter = measured_positions.mean(axis=0)
distances = np.linalg.norm(measured_positions - barycenter, axis=1)

l_bar = distances.mean()
s = distances.std(ddof=1)           # sample standard deviation
repeatability = l_bar + 3.0 * s     # ISO 9283-style position repeatability form

print(f"Mean radial deviation: {l_bar:.4f} mm")
print(f"Std deviation:         {s:.4f} mm")
print(f"Repeatability (RP):    {repeatability:.4f} mm")
```

[Unverified] ISO 9283 defines specific test poses, load conditions, and sample counts. This snippet illustrates the statistical form only. Follow the standard's procedure for a formal test.

**Key Points**

- Measure the **distribution** (percentiles and worst-case) rather than only averages, because safety and quality often depend on the tail.
- Test at the **actual payload, speed, orientation, and temperature** of the application.
- Record the software and firmware version used in each test, since behavior can change with updates.

### Application-Profile Weighting Guidance

Different application classes warrant different emphasis. The following table is a starting point for setting weights, not a fixed rule.

| Application Profile | Criteria to Weight Heavily | Criteria to Weight Lightly |
| --- | --- | --- |
| **Machine tending** | Reach, payload, ingress protection, PLC integration, uptime and support | Ultra-high precision, open low-level control |
| **Small-parts assembly** | Repeatability, tool interface, vision, low mass and dexterity | Long reach, very high payload |
| **Palletizing** | Payload, reach, safety zoning with scanners, cycle time | Fine accuracy, force control |
| **Screwdriving and insertion** | Stiffness, torque-tool interface, accuracy, force sensing | Very long reach |
| **Inspection and metrology** | Absolute accuracy, thermal stability, sensor integration | High payload |
| **Research and learning from demonstration** | Real-time low-level control, torque access, ROS 2 support, documentation openness | Vendor safety certification breadth, turnkey operator interfaces |
| **Education and prototyping** | Price, ease of use, community resources | Ultra-high durability, certification breadth |
| **Mobile manipulation** | Mass, power consumption, footprint, communication interfaces | Maximum payload |
| **Human-shared workspace with frequent contact** | Contact detection quality, safety-rated functions, certification evidence, low effective mass | Maximum speed |

### Risk Register for Platform Selection

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Vendor lock-in** | Proprietary language and interfaces make migration expensive | Abstract robot-specific code behind an interface layer; prefer open protocols |
| **Product-line discontinuation** | Vendor stops the platform or changes strategy | Assess roadmap; negotiate long-term spare-part commitments |
| **Software regression** | Updates change behavior | Version-lock production systems; maintain a test procedure before upgrades |
| **Overstated specifications** | Datasheet conditions differ from use | Measure on the target task |
| **Under-scoped safety** | Missing safety-rated functions found late | Confirm required safety functions and their licensing early |
| **Integration underestimation** | Interfaces harder than expected | Prototype the interface during the trial phase |
| **Skills gap** | Team lacks the platform's programming skills | Include training cost and time in the evaluation |
| **Regulatory change** | Standards or regional rules change | Track standards revisions; design margins into the risk assessment |
| **Cybersecurity exposure** | Default credentials, open services | Include network security configuration in the acceptance criteria |

### Documentation of the Decision

A defensible selection record includes:

1. Requirements and hard constraints with their sources.
2. The candidate list and reasons for elimination.
3. Criteria, weights, scoring anchors, and the people who set them.
4. Raw evidence for each score (datasheet reference, test report, or measurement log).
5. Sensitivity analysis results.
6. TCO model with assumptions.
7. Risk register and mitigation plan.
8. The risk assessment plan and safety validation approach for the chosen platform.
9. Date and software versions evaluated.

### Common Pitfalls

- Choosing on **headline specifications** such as maximum payload and speed without checking the collaborative-mode limits actually available.
- Confusing **repeatability with accuracy**, then discovering large absolute errors in offline-programmed or vision-guided applications.
- Treating "collaborative" or a certification badge as a **substitute for the application risk assessment**.
- Setting weights **after** viewing platform scores, which biases the outcome toward a preferred choice.
- Using **compensatory scoring for safety-critical requirements** that should be pass/fail.
- Ignoring **integration and lifecycle costs**, which often dominate arm price.
- Relying on **vendor demonstrations** in ideal conditions rather than a proof of concept on real parts, real lighting, and real fixtures.
- Overlooking **licensing** of required options (real-time interface, safety functions, vision), which can change total cost and feasibility.
- Neglecting **network security** and default credentials during evaluation of web and socket interfaces.
- Not **version-locking** the tested configuration, so acceptance results do not carry to the production software.

### Conclusion

A rigorous comparative evaluation starts from application requirements, applies hard constraints before scoring, uses weighted criteria with explicit scoring anchors, and confirms documentation-based scores with measurements on the target task. Safety-critical requirements belong in the pass/fail stage, sensitivity analysis tests the stability of the ranking, and total cost of ownership and lifecycle risk are weighed alongside performance. Because specifications, certifications, and product lines change over time, the decision record should capture the evidence and software versions used, and the final deployment still requires an application-specific risk assessment and safety validation.

**Related Topics**

- ISO 9283 performance criteria and test methods for manipulating industrial robots
- ISO 10218-1/-2 and ISO/TS 15066 conformity assessment
- Application-level risk assessment methodology (ISO 12100)
- Analytic Hierarchy Process (AHP) and TOPSIS for multi-criteria decisions
- Total cost of ownership and return-on-investment modeling for automation
- Robot calibration methods for absolute accuracy improvement
- Contact force and pressure measurement devices and procedures
- Communication latency and jitter measurement for real-time robot interfaces
- Vendor lock-in mitigation through abstraction layers and open middleware
- Proof-of-concept design and acceptance testing for robot cells
- Cybersecurity practices for industrial robot controllers