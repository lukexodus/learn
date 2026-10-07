## Residual Magnetism and Part Release


### Overview

Residual magnetism (remanence) is the magnetization that remains in a ferromagnetic material after the external magnetizing field has been removed. In magnetic gripping, it appears in two places: in the **workpiece**, which may retain magnetization after being held in the gripper's field, and in the **gripper's own yoke, pole pieces, and wear plates**, which may retain flux after an electromagnet is switched off or a switchable magnet is turned to OFF. Both cause the same practical problem: **the part does not release cleanly**, clings to the tool, sticks to adjacent parts, attracts chips and debris, or is placed with unpredictable position and orientation.

Part release is therefore not simply "turn the field off." It is a controlled process that combines magnetic demagnetization, mechanical separation, and verification.

**Key Points**

- Residual force after switch-off arises from **hysteresis**: the material follows a B-H loop and returns to a non-zero flux density (remanence $B_r$) at zero applied field ($H = 0$).
- Harder (higher coercivity) materials such as tool steels, high-carbon steels, and hardened alloys retain more magnetization than soft low-carbon steel.
- Even a "fully OFF" switchable permanent magnet has a small **OFF-state leakage field**, which is different from remanence but produces a similar symptom.
- Release strategies fall into four groups: **electrical demagnetization**, **mechanical separation** (strippers, lift-off, shear), **circuit design** (soft yoke materials, air-gap breaks), and **process control** (release verification, part-cleaning, downstream demagnetizers).
- Release must be **verified**; assuming the part left the tool is a common cause of collisions and double-part placement.

### Physical Basis

#### Hysteresis and Remanence

When a ferromagnetic material is magnetized and the applied field $H$ is removed, the flux density $B$ does not return to zero:

$$B = \mu_0 (H + M), \qquad B(H = 0) = B_r = \mu_0 M_r$$

where $M$ is magnetization and $M_r$ is remanent magnetization. To bring $B$ back to zero, a reverse field of magnitude $H_c$ (the **coercivity**) must be applied.

| Property | Symbol | Meaning | Effect on Release |
| --- | --- | --- | --- |
| Remanence | $B_r$ | Flux density retained at zero field | Higher $B_r$ gives stronger residual attraction |
| Coercivity | $H_c$ | Reverse field needed to zero the flux | Higher $H_c$ makes demagnetization harder |
| Saturation flux density | $B_{sat}$ | Maximum achievable flux density | Sets the maximum starting magnetization |
| Permeability | $\mu_r$ | Ease of magnetization | Soft materials magnetize and demagnetize easily |

[Unverified] Typical coercivity for soft low-carbon steel is on the order of tens to a few hundred A/m, while hardened tool and high-carbon steels can be many times higher; values vary strongly with composition and heat treatment.

#### Residual Force Between Part and Gripper

Once the applied field is off, the remaining attraction still follows the magnetic force relation:

$$F_{res} = \frac{B_{res}^2 A}{2\mu_0}$$

where $B_{res}$ is the residual gap flux density and $A$ is the contact area. Because force scales with $B^2$, a residual flux at 5 % of the working value corresponds to only about 0.25 % of the working force **in an ideal circuit**, but in practice the residual force can be a much larger fraction, because the residual field acts through a near-zero gap on a thin, lightweight part.

**Example**

Compare residual force to part weight for a small steel part.

Given: pole contact area $A = 4 \times 10^{-4}\ \text{m}^2$, residual gap flux density $B_{res} = 0.05\ \text{T}$, part mass $m = 0.05\ \text{kg}$.

1. Residual force: $F_{res} = \frac{(0.05)^2 \times 4 \times 10^{-4}}{2 \times 4\pi \times 10^{-7}} \approx 0.40\ \text{N}$
2. Part weight: $W = 0.05 \times 9.81 \approx 0.49\ \text{N}$
3. Ratio: $F_{res} / W \approx 0.81$

**Conclusion**

A residual flux density of only 0.05 T can hold about 80 % of the part's weight, which is enough to cause hesitation, skewed placement, or occasional carry-back on the tool, especially with light parts or added friction and vibration. [Unverified] The numbers are illustrative; actual residual flux depends on materials, geometry, and the previous field history.

### Sources of Residual Attraction

| Source | Mechanism | Typical Symptom |
| --- | --- | --- |
| Workpiece remanence | Hard or alloyed steel retains magnetization after exposure to the gripper field | Part clings to tool, to neighboring parts, and to chips |
| Yoke and pole-piece remanence | Gripper iron retains flux after electromagnet switch-off | Delayed or incomplete release, chip pick-up |
| OFF-state leakage in switchable permanent magnets | Flux not fully shunted inside the housing | Thin or small parts pull off supports or remain stuck |
| Magnetized wear plates or tooling | Steel wear plates become magnetized over time | Persistent chip and debris collection |
| Adhesion from oil or coolant | Surface tension and viscous films, not magnetism | Part resists lift-off but is not magnetic |
| Burr interlock and stack nesting | Mechanical engagement between sheets | Double pick that looks like magnetic sticking |
| Static or electrostatic cling | Charge on thin films or foils | Sticking of non-metal layers |
| Suction under flat parts | Air displacement or trapped fluid between flat surfaces | Parts resist lifting from smooth supports |

**Key Points**

- Diagnosing the cause matters: demagnetization does not help if adhesion or suction is responsible, and stripping does not fix a magnetized stack. A gaussmeter check of the part and tool separates the cases quickly.
- Magnetization builds with **repeated exposure**, such as long holds, high excitation, and contact with strong permanent-magnet fields, and can accumulate in the tooling over time.

### Factors That Influence Remanence

| Factor | Effect |
| --- | --- |
| Material grade | High-carbon, tool, and alloy steels retain more than low-carbon steel; some stainless grades (martensitic, ferritic) retain significant magnetization |
| Heat treatment and hardness | Hardened, quenched, and cold-worked material has higher coercivity and higher retention |
| Field strength and history | Higher peak field and DC exposure leave more remanence; AC or reversing fields leave less |
| Part geometry | Long, slender parts (bars, tubes) retain more axial magnetization; thin sheet in closed loops retains less |
| Air gap during switch-off | A larger gap at the moment of turn-off lets the field collapse without holding flux in the part |
| Temperature | Elevated temperature reduces coercivity and remanence; cooling does not restore it |
| Vibration and shock | Mechanical shock can reduce remanence slightly (magnetic "tapping" effect) |
| Time | Some residual magnetization decays slowly, but the decay is generally insufficient to depend on |

### Electrical Demagnetization (Electromagnetic and Electro-Permanent Grippers)

#### Decaying Alternating-Polarity Sequence

The standard method drives the coil with reversing current whose amplitude decreases step by step, tracing successively smaller hysteresis loops that spiral toward zero remanence:

$$I_k = (-1)^k I_0\, r^k, \qquad 0 < r < 1$$

where $I_0$ is the initial amplitude, $r$ is the decay ratio, and $k = 0, 1, 2, \dots$ is the pulse index.

- **Initial amplitude $I_0$** should be at least equal to the excitation that produced the magnetization, so that the first reversal overcomes the coercivity of the part or yoke.
- **Decay ratio $r$** is typically in the range of about 0.6 to 0.9. A ratio close to 1 gives a finer demagnetization at the cost of more pulses and time.
- **Pulse width** must be long enough for flux to penetrate the part and yoke, so it must exceed several coil time constants $\tau = L/R$. Thick or solid parts experience eddy currents that slow the flux, so longer pulses or lower frequencies are required.
- **Number of pulses**: continue until amplitude falls below a residual-field threshold.

$$k_{min} = \left\lceil \frac{\ln(I_{end}/I_0)}{\ln r} \right\rceil$$

**Example**

Compute the number of reversing pulses required to decay from $I_0 = 4\ \text{A}$ to $I_{end} = 0.05\ \text{A}$ with $r = 0.75$.

1. $\ln(0.05/4) = \ln(0.0125) \approx -4.382$
2. $\ln(0.75) \approx -0.2877$
3. $k_{min} = \lceil 4.382 / 0.2877 \rceil = \lceil 15.23 \rceil = 16$ pulses

**Conclusion**

Sixteen pulses reach the target amplitude. If each pulse lasts about 20 ms, the demagnetization takes approximately 0.32 s, which is usually acceptable in automated cycles but adds to cycle time; a smaller $r$ (faster decay) shortens the sequence at the cost of less thorough demagnetization.

#### Simple Reverse Pulse

A single short reverse-polarity pulse cancels the bulk of remanence quickly, and is common where cycle time is critical.

**Key Points**

- Too strong a reverse pulse **re-magnetizes** the part in the opposite direction. Amplitude and duration are tuned empirically for the material and thickness.
- A single pulse is usually less complete than a decaying sequence; [Inference] it is most effective on soft, low-carbon steel where remanence is modest.
- Electro-permanent magnets use a controlled pulse to switch the magnetic state, and the same drive electronics can add a tuning pulse for release quality.

#### Drive Electronics for Release

- An **H-bridge** provides bipolar current so the sequence can reverse polarity.
- **Active current regulation** shapes each pulse amplitude.
- A **flyback diode alone slows current decay** and delays release, so pair it with a clamp (a transient voltage suppressor or active reverse-voltage forcing) to reduce turn-off time.
- **Timing control** ties the sequence to robot motion: the tool should be at the placement support, stationary, before demagnetization starts.

```mermaid
flowchart TD
    A[Part placed on support; robot stationary] --> B[Ramp coil current to zero]
    B --> C[Apply reverse pulse: amplitude I0]
    C --> D[Apply next pulse: reversed, amplitude I0 x r]
    D --> E{Amplitude below threshold?}
    E -- No --> D
    E -- Yes --> F[Coil off]
    F --> G[Lift tool a short distance]
    G --> H{Part stayed on support?}
    H -- No --> I[Stripper, re-place, or alarm]
    H -- Yes --> J[Release verified; continue]
```

### Release with Switchable Permanent Magnet Grippers

Switchable permanent magnets cannot apply a reverse decaying field by electrical means, so release depends on the design of the OFF state and on mechanical assistance.

- **Complete shunting**: the OFF geometry closes flux inside the housing; better designs leave less leakage. [Unverified] Residual OFF-state force varies by product and is rarely specified precisely.
- **Full switch travel**: incomplete rotation or slide leaves partial flux; confirm ON and OFF with position or Hall sensors and treat a missing OFF confirmation as a fault.
- **Actuator force margin**: contamination, wear, and pneumatic pressure drops can prevent the mechanism from reaching the OFF detent.
- **Yoke material**: soft, low-remanence steel in the yoke and pole pieces reduces retained flux.
- **Lift-off geometry**: a small gap created quickly reduces the residual force sharply, since force falls steeply with gap.

### Mechanical Release Methods

| Method | Description | Best For | Cautions |
| --- | --- | --- | --- |
| Strippers (fixed or actuated) | Plates or pins push the part off the face as the tool retracts | Small parts, thin sheet, light components | Marking, wear, added mass; contact position must be repeatable |
| Ejector pins | Spring-loaded or pneumatic pins in the pole face | Small parts and fasteners | Reduces the pole area |
| Lift-off (peel) motion | Tool tilts or pulls away from one edge, peeling off the part | Sheet and plate | Needs clearance; repeatable tilt geometry |
| Shear release (slide-off) | Tool slides part sideways over an edge or stop | Parts where lateral clearance exists | Risk of scratching and misplacement |
| Set-down on a stop | Part sits against a fixed stop while the tool retracts | Positioning tasks | Requires support geometry |
| Air blast or blow-off | Pulse of air breaks oil films and pushes light parts | Oily parts, thin foil, lightweight parts | Does not overcome strong magnetic residual force; can scatter parts |
| Vibration or tapping | Brief vibration reduces stiction and remanence | Sticky small parts | Can misplace parts |
| Non-magnetic wear plate | Adds gap that reduces residual force | Chronic residual attraction | Also lowers working force; a compromise |

**Key Points**

- Combining methods works best: for example, decaying-pulse demagnetization plus a small lift-off tilt and a verification sensor.
- Mechanical release forces must not exceed what the part or the placement fixture can withstand.
- Strippers must be sized against residual force $F_{res}$ with a safety margin, and must not pinch or deform thin sheet.

### Release Verification

- **Part-presence sensor on the tool face** (inductive or proximity): confirms the part left the tool.
- **Weight or force-torque check** at the wrist: a drop in load confirms release.
- **Vision check**: camera confirms the part sits in the intended pose.
- **Flux sensor (Hall element)** in the pole face: measures residual field directly and can trigger an additional demagnetization pulse if above threshold.
- **Coil inductance or current-rise self-sensing** (electromagnetic grippers): a change in inductance indicates the presence or absence of the part; [Inference] it requires calibration for each tool.
- **State sensors** on switchable magnets: confirm OFF position, not only the command.

**Example**

Pseudocode for a release sequence on an electromagnetic gripper with verification:

```plaintext
1. Confirm robot stationary, part on support (position and force-torque check)
2. Ramp coil current down to zero at controlled rate
3. Run decaying reverse-polarity sequence: I0, r, threshold from recipe
4. Coil OFF; read Hall flux sensor at pole face
5. If flux > limit: repeat demagnetization once; if still above limit, alarm
6. Lift tool 2 to 5 mm with a slight tilt (recipe-defined)
7. Read load at wrist and part-presence sensor
8. If part still on tool: command stripper or blow-off; retry lift
9. If still stuck after retry: stop, alarm, and hold for operator
10. Retract and log release quality (flux reading, retries)
```

### Downstream Effects of Residual Magnetism

- **Part-to-part clinging**: magnetized parts cling in bins, stacks, and conveyors, causing double picks and feed jams.
- **Chip and swarf attraction**: magnetized parts and tools collect ferrous debris, which contaminates machined surfaces, fixtures, and coolant systems.
- **Welding arc blow**: residual fields deflect the arc during welding, causing spatter and poor weld quality. [Unverified] Sensitivity depends on the process and field strength; some welding specifications set limits on residual field.
- **Machining and measurement**: magnetized parts attract chips during machining, disturb sensitive instruments, and can affect Hall-based or magnetic-encoder measurement.
- **Coating and painting**: particles attracted to magnetized parts create surface defects.
- **Bearings and precision assemblies**: magnetized components attract wear debris and can reduce service life.
- **Regulated products**: some industries (aerospace, medical, and precision mechanics) specify maximum residual field levels for delivered parts, commonly stated in gauss or millitesla. [Unverified] Limits are specification-specific; confirm the applicable requirement.

### Part-Level Demagnetization Stations

When the gripper alone cannot leave the parts within specification, a dedicated demagnetization step follows the handling operation.

| Method | Principle | Notes |
| --- | --- | --- |
| AC demagnetizing tunnel or coil | Part passes through an alternating field that decays with distance as it moves away | Common inline solution; effective on many parts; penetration depends on frequency and part thickness |
| Decaying-current pulse coil | Coil energized with a programmed decaying reversing sequence | Suits fixed-position, batch, or robot-fed stations |
| Thermal demagnetization | Heating above the Curie point | Not practical for most production parts |
| Handheld demagnetizers | Manual AC coils for small parts and tools | Workshop use, tool maintenance |

**Key Points**

- For **thick or solid parts**, use lower frequency so the field penetrates (skin depth grows as frequency falls).
- The part should be **withdrawn slowly and smoothly** from the AC field along a consistent path; a sudden removal near a high-field zone can leave residual magnetization.
- **Orientation**: long parts should pass through the coil along their long axis to avoid closing residual flux in a way that traps magnetization.
- Verify with a **gaussmeter** at defined measurement points after treatment.

### Design Guidelines

1. **Select yoke and pole materials** with low coercivity and low remanence (soft magnetic steels, laminated or specially annealed grades where practical) to minimize tool retention.
2. **Provide bipolar drive capability** for electromagnetic and electro-permanent grippers, so a decaying sequence can be run.
3. **Tune the release recipe** per material and thickness by measuring residual field and release success on real parts; store recipes in the controller.
4. **Add a mechanical assist** (stripper, lift-off tilt, or shear stop) for thin, light, or high-coercivity parts.
5. **Limit hold excitation** to the level actually needed, since lower peak field leaves less remanence.
6. **Instrument the release**: state sensors, part-presence, and where justified, flux sensing.
7. **Manage debris**: wipers, blow-off, and cleaning schedules to prevent chips accumulating on magnetized faces.
8. **Plan for downstream requirements**: identify residual-field limits for welding, machining, or delivery, and add demagnetization stations if needed.
9. **Protect and maintain wear plates**: replace worn plates that have become magnetized or roughened.
10. **Document safety**: unintended pick-up and release scenarios, and the fail-safe state for suspended loads.

### Safety Considerations

- **Unexpected carry-back**: a part that fails to release can be lifted from its support and dropped or collided with fixtures; verify release before rapid retraction.
- **Unintended attraction** of tools, fasteners, and debris to a magnetized face is a pinch and projectile risk during maintenance.
- **Strong fields near people with implants** (pacemakers, defibrillators): define exclusion distances and signage per site policy and applicable guidance.
- **Reverse-pulse hazards**: high-voltage transients on inductive loads; use rated components, clamps, and shielding.
- **Robot-cell standards**: apply ISO 10218 and ISO 13849 for safety-related control functions where release verification is a safety function; lifting attachments may fall under additional standards (for example EN 13155). Verify current versions and regional requirements.

### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Part sticks to tool after switch-off | Remanence in part or yoke | Run decaying reverse-polarity sequence, add lift-off or stripper, use softer yoke material |
| Part released but skewed or shifted | Residual pull during retraction | Demagnetize before lift, tilt-and-peel, reduce residual field |
| Small or thin parts remain stuck | OFF-state leakage in switchable magnet or oil adhesion | Add stripper or blow-off, verify full switch travel, clean parts |
| Reverse pulse re-magnetizes part | Amplitude too high or pulse not decaying | Reduce reverse amplitude, use decaying sequence, tune empirically |
| Slow release on electromagnetic gripper | Flyback diode-only turn-off | Use active reverse voltage or TVS clamp |
| Chips accumulate on tool face | Magnetized pole faces or wear plate | Demagnetize tool, install wipers, blow-off, replace worn plate |
| Parts cling together after handling | Workpiece remanence | Use inline demagnetizing tunnel, reduce hold excitation |
| Release works in tests but fails in production | Different material grade, hardness, or surface | Retune recipe with production material; add residual-field monitoring |
| Sudden increase in residual force | Tool magnetized by nearby strong field or damaged wear plate | Demagnetize tool, inspect environment, replace plate |
| Welding arc deflection on handled parts | Residual field in part | Add demagnetization station, verify against the welding specification |
| Unreliable release sensing | Sensor drift or misalignment | Recalibrate sensors, verify with a gaussmeter |

### Related Topics

- Hysteresis loops, coercivity, and remanence of engineering steels
- Electro-permanent magnet pulse control and switching electronics
- Electromagnetic gripper drive design and inductive turn-off
- Switchable permanent magnet OFF-state leakage and shunt design
- Inline AC demagnetizing tunnels and residual-field measurement
- Gaussmeter and Hall-probe measurement techniques
- Stripper, ejector, and lift-off mechanism design
- Fanning magnets, destacking, and double-pick prevention
- Safety standards for magnetic lifting attachments and robotic end-effectors