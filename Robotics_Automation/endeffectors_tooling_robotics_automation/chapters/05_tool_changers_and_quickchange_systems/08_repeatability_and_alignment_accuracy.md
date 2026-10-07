## Repeatability and Alignment Accuracy


### Overview

A robotic **tool changer** (quick-change system) couples a **master plate** on the robot flange to a **tool plate** on the end-effector. Every time a tool is mounted, the tool plate must return to the same position and orientation relative to the master plate. Any deviation shifts the **tool center point (TCP)** and directly affects pick location, insertion accuracy, weld seam tracking, dispensing paths, and inspection results.

Two related but distinct concepts govern this behavior:

- **Repeatability**: how closely the tool plate returns to the same pose over many mate/unmate cycles under the same conditions. It is a statistical spread, not an absolute error.
- **Alignment accuracy**: how closely the mated tool plate matches its nominal (designed) pose relative to the master plate, including systematic offsets from manufacturing tolerances, wear, and mounting errors.

A changer can be highly repeatable yet inaccurate (it always lands at the same wrong place), and that error can often be calibrated out. A changer that is not repeatable cannot be calibrated out, because the error changes each cycle. Manufacturers publish repeatability values (commonly on the order of a few hundredths of a millimeter to a few thousandths, depending on model and class), but definitions and test conditions vary, so always confirm the vendor's test method, load, and pressure conditions on the data sheet.

**Key Points**

- Repeatability is random spread; accuracy includes systematic offset. They are managed differently.
- Published repeatability applies at the changer interface, not at the TCP; lever arm amplifies angular error.
- Total TCP error is a stack-up of changer, adapter plates, tooling, and robot contributions.
- Repeatability is a function of alignment geometry, clamping preload, wear, and contamination.

### Definitions and Metrics

| Term | Meaning | Typical expression |
| --- | --- | --- |
| Repeatability | Spread of returned pose over $n$ cycles | $\pm$ value, or $3\sigma$, or max deviation |
| Accuracy | Difference between mean returned pose and nominal | Offset vector |
| Positional error | Translation error in $X, Y, Z$ | mm |
| Angular error | Rotation error about $X, Y, Z$ | mrad, arcmin, or degrees |
| Reproducibility | Repeatability across different tool plates or master plates | mm |
| Interchangeability | Ability of any tool plate to mate with any master plate within spec | Tolerance class |

A statistical description from $n$ measured cycles with measured positions $x_i$:

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i, \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2}$$

Here $\bar{x}$ is the mean pose (its offset from nominal is the accuracy error) and $s$ is the sample standard deviation (repeatability). Repeatability is often quoted as $\pm 3s$, but the convention differs by vendor, so verify it. For a combined 3D positional spread, the radial deviation from the mean is:

$$r_i = \sqrt{(x_i-\bar{x})^2 + (y_i-\bar{y})^2 + (z_i-\bar{z})^2}$$

### Sources of Misalignment

The repeatability of the mated pose is limited by the **locating features** and how the lock preloads them.

**Locating features**

- **Dowel pins and bushings**: cylindrical pins in precision bores constrain lateral translation and rotation about the tool axis. A clearance fit is needed for insertion, and that clearance sets a lower bound on the repeatability unless the lock removes it.
- **Tapered pins and bushings**: conical engagement removes clearance as the plates are drawn together, improving repeatability and self-centering.
- **Ball-and-groove or kinematic locating** (three V-grooves with three balls): constrains all six degrees of freedom exactly, with high repeatability; the design principle is **exact constraint**, avoiding over-constraint that causes distortion.
- **Precision-ground mating faces**: control axial position (Z) and tilt, and their flatness and parallelism limit angular repeatability.
- **Ball-lock and wedge locking**: preload the plates against the locating features so that clearance is taken up in a consistent direction.

**Error contributors**

| Source | Effect |
| --- | --- |
| Fit clearance (pin-to-bushing) | Lateral play unless preloaded or tapered |
| Manufacturing tolerances | Systematic offset, plate-to-plate variation |
| Flatness and parallelism of faces | Tilt errors, angular repeatability |
| Clamping force variation | Elastic deflection differences between cycles |
| Wear of pins, bushings, and locking elements | Growing clearance, repeatability degradation over life |
| Contamination (chips, spatter, dust, coolant) | Seating error, tilt, or incomplete engagement |
| Thermal expansion | Dimensional shift and differential growth between plates |
| Misalignment at approach | Pin engagement under side load, scoring, or galling |
| Utility module loads | Spring or seal forces that bias the seated position |
| Payload and process loads | Elastic deflection of the interface under load |

### Translating Angular Error to TCP Error

Published repeatability is measured at the interface. The TCP is located some distance $L$ from the interface, so a small angular error is amplified:

$$\delta_{TCP} \approx \delta_{interface} + L \cdot \theta$$

where $\delta_{interface}$ is the translational error, $L$ is the distance from the interface center to the TCP, and $\theta$ is the angular error in radians (small-angle approximation). For angular errors about two axes:

$$\theta = \sqrt{\theta_x^2 + \theta_y^2}$$

**Example**

A changer is specified with a lateral repeatability of $\pm 0.015\ \text{mm}$ and an angular repeatability of $0.05\ \text{mrad}$ (hypothetical values for illustration). A gripper places its TCP $L = 300\ \text{mm}$ from the interface.

Angular contribution at the TCP:

$$L\theta = 300\ \text{mm} \times 0.05 \times 10^{-3} = 0.015\ \text{mm}$$

Worst-case linear sum:

$$\delta_{TCP} \approx 0.015 + 0.015 = 0.030\ \text{mm}$$

Statistical (root-sum-square) combination, assuming independent errors:

$$\delta_{TCP,\,RSS} = \sqrt{0.015^2 + 0.015^2} \approx 0.021\ \text{mm}$$

**Output**

| Quantity | Value |
| --- | --- |
| Lateral repeatability at interface | 0.015 mm |
| Angular contribution at 300 mm | 0.015 mm |
| Worst-case TCP error | 0.030 mm |
| RSS TCP error | approx. 0.021 mm |

This shows that a long tool can make angular repeatability dominate, and that a longer tool of the same changer will worsen the TCP error linearly.

### Error Stack-Up Across the Tool Chain

The TCP position relative to the robot flange is the combined result of several stages.

```mermaid
flowchart LR
    A[Robot flange] --> B[Master plate to flange adapter]
    B --> C[Master plate]
    C -- changer interface repeatability --> D[Tool plate]
    D --> E[Tool plate to tool adapter]
    E --> F[End-effector body]
    F --> G[Tool tip / TCP]
```

Each stage contributes tolerance and repeatability error. For independent random contributions $e_1, e_2, \ldots, e_k$ the RSS estimate is:

$$e_{total} = \sqrt{\sum_{j=1}^{k} e_j^2}$$

The worst-case (arithmetic) stack is:

$$e_{total,\,max} = \sum_{j=1}^{k} |e_j|$$

RSS assumes independence and roughly normal distributions, so it can underestimate systematic errors. [Inference] For safety-critical or very tight tolerances, use worst-case stacking or verify by measurement.

**Contributors beyond the changer**

- **Adapter plates**: each added interface introduces flatness, perpendicularity, and dowel tolerances.
- **End-effector construction**: finger backlash, cup deflection, and tool wear affect the final TCP.
- **Robot repeatability**: the robot's own pose repeatability (for example $\pm 0.02$ to $\pm 0.1\ \text{mm}$ for many industrial arms, model-dependent) frequently exceeds the changer's, and it adds to the total.
- **Robot absolute accuracy**: distinct from repeatability and generally worse; calibrated arms improve it.

### Accuracy vs. Repeatability: Calibration Strategy

Because accuracy errors are systematic, they can be compensated, while repeatability limits how well compensation works.

**Approaches**

| Strategy | Description | Limitation |
| --- | --- | --- |
| Tool TCP calibration | Measure TCP once per tool with a touch probe, pointer, or laser and store it | Good only if the tool plate re-seats repeatably |
| Per-mount recalibration | Re-measure TCP after each tool change (vision, touch probe, laser) | Adds cycle time but removes the changer repeatability error |
| Vision-guided correction | Camera observes the part and compensates the actual tool pose | Requires calibrated hand-eye transform |
| Fiducial or datum touch-off | Robot touches a fixed reference after mounting to update the offset | Requires accessible reference and time |
| Dedicated master/tool pairing | Use a matched plate pair, avoiding reproducibility variation | Reduces interchangeability |
| Compensation tables | Store calibration per tool and per master | Needs disciplined data management |

The choice depends on the required tolerance relative to the stack-up. If the process tolerance $T$ is comfortably larger than the total predicted error, a stored TCP suffices; if not, use per-mount correction or measurement.

**Rule of thumb**: [Inference] a process is often considered robust when the total expected error is a small fraction of the process tolerance (a commonly cited guideline is about one quarter to one third of the tolerance band), but the correct margin depends on process capability requirements.

### Alignment During Coupling

Good repeatability requires that the plates engage cleanly. Approach errors can damage locating features and degrade repeatability over time.

**Compliance and capture range**

- **Lead-in chamfers and tapers** on pins and bushings give a **capture range**: the maximum misalignment the pins can absorb during approach. Vendors specify lateral and angular tolerances for the approach.
- **Remote center compliance (RCC) or floating tool stands** accommodate misalignment between the robot pose and the tool stand.
- **Tool stand accuracy**: the storage rack positions the tool plate; poor stand alignment causes side loads on the pins during mating.

**Approach strategy**

1. Approach along the tool axis ($Z$) at moderate speed, stopping just before contact.
2. Slow to a controlled engagement speed for pin entry.
3. Confirm the tool is fully seated (a tool-present sensor) before locking.
4. Lock, and confirm locked state before releasing the stand or moving the robot.

**Consequences of poor approach**

- Side loading scores pins and bushings, and creates burrs and wear that grow clearance.
- Partially seated locking can cause tilt, permanent distortion, or unlock risk.
- Repeated crash-style engagement shortens life of locating features.

### Effect of Load, Preload, and Pressure

The seated pose can shift under load, and preload determines how well clearance is eliminated.

- **Clamping (preload) force**: greater preload firmly seats the plates and reduces play. For pneumatic units, preload depends on supply pressure, so operate at or above the minimum rated pressure. Below it, repeatability and stiffness may degrade.
- **Interface stiffness**: under bending moment $M$ and axial load, the plates deflect elastically. The angular deflection is approximately:

$$\theta_{def} = \frac{M}{k_\theta}$$

where $k_\theta$ is the rotational stiffness of the coupling (from vendor data or test). This deflection adds to TCP error under load and is distinct from repeatability of the unloaded seating.

- **Load-dependent hysteresis**: some interfaces show a small shift between loading and unloading, which affects tasks with variable forces.
- **Process forces**: pressing, drilling, or deburring produce reaction loads that deflect the interface. For precision processes, check the stiffness rather than only the repeatability.

**Example**

A deburring tool applies a lateral process force of $F_p = 50\ \text{N}$ at $L = 0.25\ \text{m}$ from the interface, producing a moment $M = 12.5\ \text{N·m}$. If the changer's rotational stiffness is $k_\theta = 2.5 \times 10^{5}\ \text{N·m/rad}$ (hypothetical), then:

$$\theta_{def} = \frac{12.5}{2.5 \times 10^{5}} = 5.0 \times 10^{-5}\ \text{rad} = 0.05\ \text{mrad}$$



$$\delta_{def} = L\,\theta_{def} = 250 \times 5.0 \times 10^{-5} = 0.0125\ \text{mm}$$

This adds roughly 0.0125 mm of tip deflection at the TCP, comparable to the repeatability contribution, and should be included in the error budget for precision work.

### Wear, Contamination, and Environment

Repeatability is not constant over the changer's life.

| Factor | Mechanism | Mitigation |
| --- | --- | --- |
| Wear of pins and bushings | Clearance grows with cycles | Hardened or coated materials, replace at recommended cycle count |
| Wear of locking elements | Changing preload geometry | Scheduled inspection and replacement |
| Debris on mating faces | Prevents full seating, causes tilt | Air blow-off, wipers, covers, sealed designs |
| Weld spatter and dust | Adheres to faces and pins | Protective covers, spatter-resistant coatings |
| Coolant and oil films | Alter seating and can carry chips | Drainage, blow-off, cleaning |
| Thermal expansion | Dimensional drift, differential growth | Thermal soak time, temperature compensation, matched materials |
| Corrosion | Roughens fits and faces | Stainless or coated components |
| Fretting under cyclic load | Micromotion wears contacts | Adequate preload, correct load sizing |

**Thermal effect**: a temperature change $\Delta T$ across a length $L$ of material with coefficient of thermal expansion $\alpha$ changes the dimension by:

$$\Delta L = \alpha \, L \, \Delta T$$

For example, steel ($\alpha \approx 12 \times 10^{-6}\ \text{1/K}$) over $L = 200\ \text{mm}$ and $\Delta T = 10\ \text{K}$ gives $\Delta L \approx 0.024\ \text{mm}$, which can exceed the changer repeatability, so thermal drift matters for tight-tolerance work.

### Measurement and Verification

Verify repeatability and alignment in the actual configuration, not just from the data sheet.

**Methods**

- **Dial indicators or LVDTs**: measure plate displacement at defined points over repeated mate cycles.
- **Laser tracker or laser displacement sensors**: measure the 3D TCP pose relative to a fixed reference.
- **Touch probe or ball-bar**: robot touches a reference sphere or cone to measure the TCP.
- **Vision-based measurement**: camera observes a fiducial on the tool.
- **Coordinate measuring machine (CMM)**: characterizes plate geometry and locating features offline.

**Procedure**

1. Mount the tool and record the pose reading (baseline).
2. Unlock, retract, and remount the same tool under the same conditions, and record again.
3. Repeat for $n$ cycles (commonly 10 to 30 or more, depending on required confidence).
4. Compute the mean offset (accuracy) and standard deviation (repeatability), using the equations above.
5. Repeat for different tool plates and masters to assess reproducibility.
6. Repeat under load, at minimum pressure, and at temperature extremes if relevant.

```mermaid
flowchart TD
    A[Define process tolerance T] --> B[Build error budget: changer, adapters, tool, robot]
    B --> C{Total error well below T?}
    C -- Yes --> D[Use stored TCP calibration]
    C -- No --> E{Dominated by systematic offset?}
    E -- Yes --> F[Calibrate and store per-tool offset]
    E -- No --> G[Add per-mount measurement or vision correction]
    D --> H[Verify by cycle test]
    F --> H
    G --> H
    H --> I{Meets tolerance under load, pressure, temperature?}
    I -- No --> J[Improve seating, stiffness, or cleanliness; reselect changer]
    J --> B
    I -- Yes --> K[Release with periodic recheck]
```

### Design Guidance for High-Precision Applications

- **Select the locating principle for the requirement**: tapered pins or kinematic locating for the tightest repeatability; simple parallel dowels where moderate accuracy suffices.
- **Minimize lever arm**: keep the TCP as close to the interface as practical, since angular error scales with $L$.
- **Limit adapter interfaces**: each additional plate adds tolerance and stack-up; prefer integrated designs where possible.
- **Match materials** to reduce differential thermal growth between plates and tooling.
- **Use the specified operating pressure** with margin, and monitor it, because preload affects repeatability.
- **Protect mating surfaces**: covers, blow-off, and wipers in dirty environments.
- **Design tool stands for accuracy**: precise, rigid stands with compliance where needed to avoid side loading.
- **Confirm stiffness**: check deflection under process load, not only unloaded repeatability.
- **Plan calibration**: define whether TCP is stored, measured per mount, or corrected by vision, and document it.
- **Track cycles and inspect** locating features on a schedule, since repeatability degrades with wear.

### Common Mistakes

- Treating published interface repeatability as TCP repeatability without accounting for lever arm.
- Confusing repeatability with accuracy, and expecting calibration to fix a random error.
- Ignoring the robot's own repeatability and absolute accuracy in the budget.
- Stacking many adapter plates without budgeting their tolerances.
- Operating at low air pressure, reducing preload and seating consistency.
- Neglecting contamination, and so seating on debris.
- Not accounting for elastic deflection under process load.
- Using RSS stack-ups where systematic or worst-case errors dominate.
- Failing to recheck repeatability as wear accumulates.
- Comparing data sheets that use different repeatability definitions ($\pm$, $3\sigma$, max deviation).

**Key Points**

- Repeatability is a random spread and accuracy is a systematic offset; the first limits calibration, the second can often be calibrated out.
- Angular error amplifies with tool length, so TCP error depends on geometry as well as the changer rating.
- Build a full error budget across changer, adapters, tool, and robot, using RSS or worst-case stacking as appropriate.
- Preload, stiffness, cleanliness, wear, and temperature all influence real-world repeatability.
- Verify by measurement in the actual configuration, and choose calibration strategy from the tolerance-to-error ratio.
- Confirm all values and definitions against the manufacturer data sheet.

### Related Topics

- Locking mechanisms (ball-lock, cam, wedge, piston) and clamping preload
- Payload ratings, moment capacity, and safety factors
- Tool center point (TCP) calibration methods and hand-eye calibration
- Tool stands, storage racks, and compliant mating fixtures
- Robot repeatability, absolute accuracy, and kinematic calibration
- Kinematic couplings and exact-constraint design
- Geometric dimensioning and tolerancing (GD&T) for interface design
- Predictive maintenance, cycle counting, and wear monitoring