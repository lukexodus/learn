## End-Effector Terminology and Industry Standards Overview


### Overview

Robotic tooling spans mechanical engineering, controls, safety engineering, and process technology. Each discipline has developed its own vocabulary, and vendors add proprietary names on top. Precise terminology prevents specification errors (for example, confusing the *flange frame* with the *tool frame*), and standards give teams a shared, auditable basis for interfaces, performance testing, and safety.

This reference covers three layers:

1. **Core vocabulary:** the terms used to describe end-effectors, interfaces, frames, and performance.
2. **Standards landscape:** the international (ISO/IEC), regional (ANSI/RIA, CEN/EN), and industry-specific documents that govern robot tooling.
3. **Practical application:** how terminology and standards translate into specification sheets, risk assessments, and integration documentation.

**Key Points**

- Terminology is anchored primarily by **ISO 8373** (robotics vocabulary); many other documents reference it.
- Standards evolve. Edition years, clause numbers, and even document scope change; always confirm the current edition before citing a requirement in a design or compliance document.
- Robot safety standards apply to the **complete application** (arm, end-effector, workpiece, and environment), not to the bare manipulator alone.
- Vendor datasheets use standard terms inconsistently; verify test conditions behind any quoted number.

---

### Standards Landscape

```mermaid
flowchart TD
    ROOT[Standards Affecting End-Effectors] --> VOC[Vocabulary]
    ROOT --> INT[Mechanical and Interface]
    ROOT --> PERF[Performance and Testing]
    ROOT --> SAF[Safety]
    ROOT --> ELEC[Electrical and Controls]
    ROOT --> PROC[Process-Specific]

    VOC --> V1[ISO 8373]
    INT --> I1[ISO 9409-1 flange plates]
    INT --> I2[ISO 9409-2 shaft flanges]
    INT --> I3[ISO 14539 grasp-type grippers]
    PERF --> P1[ISO 9283 performance criteria]
    PERF --> P2[ISO/TR 13309 test methods]
    SAF --> S1[ISO 10218-1 robots]
    SAF --> S2[ISO 10218-2 systems and integration]
    SAF --> S3[ISO/TS 15066 collaborative operation]
    SAF --> S4[ISO 12100 risk assessment]
    SAF --> S5[ISO 13849-1 control system safety]
    SAF --> S6[ISO 13855 safeguard positioning]
    ELEC --> E1[IEC 60204-1 machinery electrical]
    ELEC --> E2[IEC 61508 functional safety]
    ELEC --> E3[IEC 61131 PLC programming]
    ELEC --> E4[IO-Link IEC 61131-9]
    PROC --> R1[ISO 14555 arc welding related]
    PROC --> R2[ATEX / IECEx for explosive atmospheres]
    PROC --> R3[Laser safety IEC 60825-1]
```

#### Core Standards Reference

| Standard | Title / Scope (summary) | Relevance to End-Effectors |
| --- | --- | --- |
| **ISO 8373** | Robotics vocabulary | Defines *end-effector*, *mechanical interface*, *tool center point*, *payload*, *robot system*, and related terms |
| **ISO 9409-1** | Manipulating industrial robots: mechanical interfaces, Part 1: Plates | Standardizes the tool flange (pitch-circle diameter, bolt pattern, pilot, locating pin) |
| **ISO 9409-2** | Mechanical interfaces, Part 2: Shafts | Shaft-type interface for certain robots and tools |
| **ISO 14539** | Manipulating industrial robots: object handling with grasp-type grippers, vocabulary and presentation of characteristics | Standardizes how gripper characteristics and grasp types are described and reported |
| **ISO 9283** | Manipulating industrial robots: performance criteria and related test methods | Pose accuracy and repeatability, path accuracy; defines how robot-level performance is measured (relevant to tool-mounted measurement setups) |
| **ISO 10218-1** | Safety requirements for industrial robots, Part 1: Robots | Robot-level safety; addresses tool-related aspects such as tool changer and end-effector power loss considerations |
| **ISO 10218-2** | Safety requirements for industrial robots, Part 2: Robot systems and integration | Requires the integrator to assess the end-effector and workpiece as part of the robot system |
| **ISO/TS 15066** | Collaborative robots | Body-region contact force and pressure guidance affecting tool geometry and grip force limits (the technical specification content has been incorporated or referenced in later revisions of the ISO 10218 series; confirm current status) |
| **ISO 12100** | Safety of machinery: general principles for design, risk assessment and risk reduction | Methodological basis for hazard identification on the tool |
| **ISO 13849-1** | Safety-related parts of control systems | Performance Level (PL) for safety functions such as grip-hold, tool power-off |
| **IEC 60204-1** | Electrical equipment of machines | Wiring, protection, and emergency stop requirements |
| **IEC 61508** | Functional safety of electrical/electronic/programmable systems | Safety integrity levels (SIL) framework |
| **IEC 60825-1** | Safety of laser products | Classification and controls for laser-processing tools |
| **ANSI/RIA R15.06** | US national adoption of ISO 10218-1/-2 (with US-specific notes) | North American robot safety compliance |
| **RIA TR R15.306 / TR R15.606** | Technical reports on task-based risk assessment and collaborative robots | Guidance used in US collaborative cell assessments |
| **EN ISO versions (CEN)** | European adoption, for example EN ISO 10218-1/-2 | Presumption of conformity under the EU Machinery Directive/Regulation route |

**Key Points**

- The ISO 10218 series and ISO/TS 15066 have been under revision; edition dates and consolidation status change. [Unverified: exact current edition years and whether clause content has been merged; consult the standards body catalog for present status.]
- Standards typically **require** what must be achieved (for example, safe behavior on power loss) but do not prescribe a single tool design.

---

### Core Vocabulary

#### Robot and Kinematic Terms

| Term | Definition |
| --- | --- |
| **Manipulator** | The arm mechanism (links and joints) that positions and orients the end-effector |
| **End-effector** | A device designed for attachment to the mechanical interface to enable the robot to perform its task (ISO 8373 sense) |
| **Tooling** | The end-effector plus supporting hardware: adapters, tool changers, compliance units, fingers, couplings |
| **Wrist** | The distal joint group of the manipulator that orients the tool |
| **Mechanical interface (tool flange)** | The connection surface at the wrist where the tool mounts, typically per ISO 9409-1 |
| **Degrees of freedom (DOF)** | Independent motion parameters; distinguishes robot DOF from *gripper* DOF or hand DOF |
| **Payload** | Maximum mass (tool plus workpiece) that the manipulator can carry at the wrist under rated conditions, with load distribution (center of gravity) limits |
| **Rated load / load diagram** | Manufacturer's chart showing allowable payload versus center-of-gravity offset from the flange |
| **Workspace / work envelope** | Volume reachable by the wrist or TCP; depends on tool geometry |
| **Singularity** | Configuration where the manipulator loses one or more instantaneous DOF; tool orientation influences proximity to singularities |

#### Frames and Points

| Term | Definition |
| --- | --- |
| **Base frame $\{B\}$** | Coordinate frame fixed to the robot base |
| **Flange frame (mechanical interface frame) $\{F\}$** | Frame attached to the tool flange |
| **Tool frame $\{T\}$** | Frame attached to the working point of the tool |
| **Tool Center Point (TCP)** | Origin of the tool frame; the point whose position and orientation the controller commands |
| **Tool offset** | Homogeneous transform from flange to tool frame |
| **Workpiece / user frame** | Frame defined on the part or fixture, used for programming relative motions |
| **Pose** | Combined position and orientation of a frame, typically 6 parameters |

The TCP pose in the base frame is:

$${}^{B}\mathbf{T}_{T} = {}^{B}\mathbf{T}_{F}(\mathbf{q})\;{}^{F}\mathbf{T}_{T}$$

where $\mathbf{q}$ is the joint vector, ${}^{B}\mathbf{T}_{F}(\mathbf{q})$ is the forward kinematics of the arm, and ${}^{F}\mathbf{T}_{T}$ is the calibrated tool offset.

Some vendors distinguish *TCP* (position only) from the full *tool frame* (position and orientation), while others use TCP for both. Confirm usage in the controller manual.

#### Gripper Terminology

| Term | Definition |
| --- | --- |
| **Gripper** | End-effector that holds or handles an object |
| **Finger / jaw** | Contact member of a mechanical gripper; base jaws are the actuated carriers, and fingers are the application-specific attachments |
| **Stroke** | Total travel of the jaws (often specified per jaw or in total) |
| **Grip force** | Force applied by the fingers on the part; specifications may quote total, per-jaw, or at a stated finger offset |
| **Holding force** | Force maintained to retain the part, which may be sustained by self-locking or by supply pressure |
| **Grasp (grip) type** | Manner in which the object is held (external, internal, form closure, force closure) |
| **Form closure** | Constraint of the part's motion by contact geometry alone, independent of friction |
| **Force closure** | Ability of contact forces (including friction) to resist arbitrary external wrenches |
| **Grasp stability** | Ability to maintain a grasp under disturbances |
| **Compliance** | Deflection of the tool or part in response to applied force; can be passive or actively controlled |
| **Underactuated** | Fewer actuators than joints; mechanical coupling distributes motion |
| **Part-present sensing** | Detection that an object is held or in the gripping zone |
| **Grip-loss (fail-safe) behavior** | Behavior of the gripper on loss of air, power, or signal (hold, release, or spring-held) |

#### Performance Terms

| Term | Definition |
| --- | --- |
| **Accuracy** | Closeness of achieved pose to the commanded pose |
| **Repeatability** | Closeness of agreement of repeated poses under the same commands and conditions |
| **Resolution** | Smallest commandable or measurable increment |
| **Cycle time** | Time to complete one full operation sequence |
| **Open/close time** | Time for a gripper to traverse its stroke; quoted under specified load and pressure |
| **Rated service life** | Number of cycles under specified conditions before performance degrades beyond a defined limit |
| **Moment capacity** | Allowable static and dynamic moments (Mx, My, Mz) on a tool changer or gripper guide |
| **Repeat (locating) accuracy of changer** | Positional repeatability of the tool after each changer lock/unlock cycle |

**Key Points**

- A gripper's **grip force** may be quoted at the *jaw* or at a *finger length offset*; force typically decreases with offset from the jaw. Compare like with like.
- **Accuracy and repeatability** are distinct: a tool can be highly repeatable but inaccurate if the TCP calibration is wrong.

#### Interface and Support Terms

| Term | Definition |
| --- | --- |
| **Tool changer (quick-change)** | Two-part coupling (master on robot, tool plate on tool) enabling automatic tool exchange |
| **Master plate / tool plate** | The robot-side and tool-side halves of a changer |
| **Utility (pass-through) modules** | Modules carrying air, electrical power, signal, and fluids across the changer |
| **Dress pack** | Cable and hose harness routed along the arm to the tool |
| **Compliance device** | Component allowing controlled lateral or angular deflection (for example, Remote Center of Compliance) |
| **Collision sensor / breakaway** | Overload protection between flange and tool |
| **Remote Center of Compliance (RCC)** | Device that places the center of compliance near the tool tip so misalignments self-correct during insertion |
| **Tool stand / rack** | Storage and presentation fixture for tools awaiting exchange |
| **Tool ID** | Electronic or mechanical identifier that lets the controller recognize the mounted tool |

---

### Terminology Pitfalls

```mermaid
flowchart LR
    A[Common Confusions] --> B[Flange vs Tool Frame]
    A --> C[TCP as Point vs Full Frame]
    A --> D[Payload: Tool Only vs Tool + Part]
    A --> E[Accuracy vs Repeatability]
    A --> F[Grip Force: Total vs Per Jaw vs At Offset]
    A --> G[Holding Force vs Grip Force]
    A --> H[Cobot-Rated Robot vs Cobot Application]

    B --> B1[Programming errors: wrong reference frame]
    C --> C1[Orientation lost when only position stored]
    D --> D1[Overloaded wrist, payload fault]
    E --> E1[Wrong tool chosen for tolerance]
    F --> F1[Undersized gripper]
    G --> G1[Confusion in fail-safe design]
    H --> H1[Safety gap from tool hazards]
```

Notable examples:

- **"Collaborative" is a property of the application, not just the arm.** A collaborative-rated robot fitted with a sharp or high-force tool may not support collaborative operation. The end-effector and workpiece must be included in the risk assessment.
- **Payload rating:** Manufacturer payload usually includes the tool. Subtracting tool mass from the rated payload yields the usable part mass, and only within the specified center-of-gravity envelope.
- **Repeatability figures** are measured under standardized conditions (for example, following ISO 9283 procedures) that may not match the user's tool, load, and speed.

---

### Standards Applied to End-Effector Design

#### 1. Mechanical Interface Conformity (ISO 9409-1)

Flange designations encode geometry. For a designation such as `ISO 9409-1-50-4-M6`:

- `50` is the pitch-circle diameter in mm.
- `4` is the number of fastener holes.
- `M6` is the thread size.

Matching the tool plate to the robot flange ensures interchangeability across vendors. Adapter plates handle mismatched patterns but add mass, height, and compliance.

#### 2. Gripper Characterization (ISO 14539)

ISO 14539 provides a common vocabulary for grasp types and a structure for presenting gripper characteristics, so that datasheets from different suppliers can be compared on consistent terms. It encourages reporting parameters such as grip force, stroke, mass, time, and operating conditions.

#### 3. Safety Requirements at the Tool Level

Hazard categories the integrator considers, framed with ISO 12100-style risk assessment and ISO 10218-2 integration requirements:

| Hazard | Typical Mitigation |
| --- | --- |
| **Part drop on power/air loss** | Spring-loaded or self-locking grip, vacuum reservoir with check valve, mechanical detents |
| **Crushing or clamping by fingers** | Force/stroke limits, rounded geometry, guarding, monitored speed |
| **Unexpected tool release during changeover** | Interlocked changer with lock-position sensing; verified lock before motion |
| **Sharp edges or hot surfaces** | Covers, shrouds, thermal guards |
| **Process emissions (arc, laser, spray, dust)** | Enclosures, interlocks, optical filters, extraction |
| **Stored energy** (compressed air, springs) | Depressurization, lockout provisions |
| **Cable and hose entanglement** | Dress-pack design, strain relief, limit-of-motion analysis |

#### 4. Safety-Rated Control of Tool Functions

Safety functions on tools (for example, "keep gripping when emergency stop is active", or "disable laser on door open") are evaluated by required performance level under ISO 13849-1:

$$\text{PL}_r \in \{a, b, c, d, e\}$$

The required level $\text{PL}_r$ derives from risk graph parameters (severity, frequency of exposure, possibility of avoidance). The achieved PL depends on architecture category, mean time to dangerous failure, diagnostic coverage, and common-cause failure measures. Alternatively, IEC 61508 and IEC 62061 express requirements through Safety Integrity Levels (SIL).

**Example**

Assessing a vacuum gripper on a palletizing cell:

1. Hazard: loaded case dropped onto personnel-accessible area if vacuum is lost.
2. Mitigation options: vacuum reservoir with check valve, monitored vacuum switch, robot stop on vacuum-loss signal, and area guarding.
3. The vacuum-monitoring safety function is assigned a PL_r based on the risk graph; the integrator selects components and architecture to meet or exceed that PL.

**Output**

A documented risk assessment entry linking hazard, severity, chosen safeguards, the derived PL_r, and verification/validation evidence. The specific PL_r value depends on the site-specific severity and exposure assessment and is not universal for all vacuum grippers.

#### 5. Collaborative Operation Considerations

For power-and-force-limiting operation, ISO/TS 15066 (and later consolidated guidance) provides body-region-specific limits on contact force and pressure. Tool design implications:

- Minimize contact pressure with larger radii and compliant covers.
- Limit grip force to the lowest value that securely holds the part with margin.
- Consider the **workpiece** hazards (sharp part edges) as part of the tool hazard.
- Validate actual contact forces and pressures with a measurement device rather than relying on nominal values only.

Peak contact force in a transient collision can be approximated by a simple spring-mass model for estimation purposes:

$$F_{\max} \approx v_{\text{rel}} \sqrt{k_{\text{eff}}\, m_{\text{eff}}}$$

where $v_{\text{rel}}$ is relative approach speed, $k_{\text{eff}}$ is the combined effective stiffness of the body region and the contact surface, and $m_{\text{eff}}$ is the effective moving mass. [Inference: this is a first-order estimation model; ISO/TS 15066-style validation uses measured data rather than this approximation.]

---

### Standards for Communication and Electrical Interfaces

| Interface | Role | Notes |
| --- | --- | --- |
| **Digital I/O (24 V DC)** | Simple open/close and sensor signals | Still very common on pneumatic grippers |
| **IO-Link (IEC 61131-9)** | Point-to-point digital communication for sensors and actuators | Provides parameterization, diagnostics, and tool identification at the tool level |
| **Industrial Ethernet (EtherNet/IP, PROFINET, EtherCAT, Modbus TCP)** | Fieldbus integration for smart grippers and tools | Selection depends on the robot controller and PLC ecosystem |
| **Tool-flange electrical interface (robot-side)** | Power and signals available at the wrist, for example RS-485, 24 V, digital I/O | Vendor-specific pinouts; check controller documentation |
| **ISO 9409 tool-side connection** | Mechanical only | Electrical pass-through is not defined by ISO 9409-1 |

**Example**

A typical parameterization of an IO-Link electric gripper, shown as a generic illustrative structure (not a specific vendor API):

```python
gripper_config = {
    "tool_id": "GRP-EL-050",
    "stroke_mm": 50.0,
    "grip_force_n": 60.0,
    "speed_mm_s": 80.0,
    "fail_safe": "hold_on_power_loss",   # design intent; verify with hardware behavior
    "part_present_sensing": True,
}
```

**Output**

A configuration object that a cell program or PLC could load when the tool ID is detected, standardizing tool parameters (TCP, mass, force limits) at changeover. Actual parameter names and value ranges depend on the vendor.

---

### Documentation and Specification Practice

Applying terminology consistently in engineering documents:

1. **State frames explicitly.** Specify which frame a coordinate or offset refers to (flange, tool, base, user).
2. **Give complete payload data.** Tool mass, part mass, center of gravity, and inertia tensor.
3. **Quote conditions with performance figures.** Force at which finger offset, cycle time at which load, life at which pressure.
4. **Reference standards with edition years** and indicate what portion (clauses or annexes) drives each requirement.
5. **Trace requirements to verification.** Each safety or performance requirement maps to a test, measurement, or inspection.

A minimal end-effector specification checklist:

| Item | Content |
| --- | --- |
| Identification | Model, revision, serial, tool ID |
| Mechanical | Mass, CG, inertia, flange standard, envelope dimensions |
| Functional | Stroke, force, speed, cycle time, part family |
| Environment | Temperature, IP rating, cleanliness, chemical exposure, ATEX/IECEx if applicable |
| Utilities | Air pressure/flow, voltage/current, signal type |
| Safety | Fail-safe behavior, guarding, PL/SIL evidence, applicable standards |
| Control | Interface type, I/O map, parameter set, TCP definition |
| Maintenance | Service interval, wear parts, calibration schedule |

---

### Regional and Regulatory Context

```mermaid
flowchart LR
    ISO[ISO / IEC Standards] --> EU[EU: EN ISO adoption]
    ISO --> US[US: ANSI/RIA adoption]
    ISO --> OTH[Other regions: national adoptions]
    EU --> MD[Machinery Directive / Regulation compliance route]
    EU --> CE[CE marking with Declaration of Conformity]
    US --> OSHA[OSHA general duty and workplace requirements]
    US --> NRTL[NRTL certification, for example UL 1740 references]
    MD --> INT[System integrator responsibility for the complete cell]
    CE --> INT
    OSHA --> INT
    NRTL --> INT
```

- In the **EU**, harmonized EN ISO standards give a presumption of conformity with essential health and safety requirements; the applicable legal framework has been transitioning from the Machinery Directive toward a Machinery Regulation. [Unverified: exact transition dates and applicability; consult current EU publications.]
- In the **US**, ANSI/RIA R15.06 adopts ISO 10218 content, and workplace compliance also involves OSHA rules and, often, third-party certification (for example, UL 1740, which addresses robots and robotic equipment).
- **System integrators** typically carry responsibility for the safety of the completed robot system, including custom end-effectors, even when individual components carry manufacturer certifications.

---

### Conclusion

Terminology and standards form the backbone of reliable end-effector engineering. Core vocabulary such as flange, TCP, payload, grip force, and compliance must be used precisely because small ambiguities translate directly into programming faults, undersized tools, and safety gaps. Standards such as ISO 8373 (vocabulary), ISO 9409-1 (mechanical interface), ISO 14539 (gripper characterization), the ISO 10218 series and ISO/TS 15066 (safety), and supporting machinery-safety and electrical standards provide a common framework. Because editions, scopes, and regional adoption evolve, practitioners should verify current versions, state test conditions alongside every performance figure, and treat the end-effector and workpiece as integral parts of the robot system in every risk assessment.

### Related Topics

- ISO 8373 robotics vocabulary in depth
- ISO 9409-1 flange dimensions and adapter plate design
- ISO 14539 gripper characteristic reporting
- TCP calibration and tool frame definition
- Payload identification and load diagram interpretation
- Risk assessment methodology per ISO 12100
- Performance Level determination per ISO 13849-1
- Collaborative operation limits and contact force validation
- IO-Link and fieldbus integration for smart tools
- ATEX/IECEx and cleanroom requirements for tooling
- Tool changer selection: moment capacity, utility modules, and safety locking
- Documentation and verification practices for tooling safety