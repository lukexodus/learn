## Press Line Tooling and Tri-Axis Transfer Systems


### Overview

A **press line** is a sequence of stamping operations (draw, trim, pierce, flange, restrike) performed in successive dies. Parts must move from one die to the next automatically and precisely, in step with the press stroke. The hardware that does this is **press line tooling**, meaning transfer bars, finger rails, fingers, vacuum and magnetic grippers, and crossbars. A **tri-axis transfer system** is the most common mechanism for this task in transfer presses and large press lines.

A tri-axis transfer moves a pair of parallel transfer bars along three independent axes:

- **X (feed / advance):** longitudinal motion along the press line, one die pitch forward and back.
- **Y (clamp / unclamp):** lateral motion that closes the bars on the part and opens them to release it.
- **Z (lift / lower):** vertical motion that raises the part out of a die and sets it into the next.

**Key Points**

- Tri-axis transfers carry every part simultaneously from station to station in a single coordinated "box motion" per press stroke.
- Throughput is limited by the time window in which the die is open and the slide is clear of the tooling envelope.
- Tooling (fingers, rails, cups) must be designed together with the dies, because the part geometry, die opening, and finger relief all constrain each other.
- Values, ratings, and speeds in this reference are representative. Actual behavior varies by press manufacturer, tooling design, and part, so confirm against OEM documentation.

### Press Line Architectures

| Architecture | Part Movement | Typical Use | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Tandem line | Individual presses linked by robots or crossbar feeders | Large body panels (doors, hoods, side frames) | Each press and die set can be tuned independently; flexible | More floor space; slower overall rate; more handling devices |
| Crossbar line | Crossbar feeders with vacuum or magnetic tooling between presses | High-volume automotive panels | Fast press-to-press transfer; lower cost than robots | Tooling per die set is large; limited reorientation |
| Transfer press | Single large press with multiple stations and an internal tri-axis transfer | Structural parts, mid-size panels, deep draws | Compact; all stations share one slide and bolster; consistent timing | Fixed station pitch; large, heavy moving tooling |
| Progressive die press | Part stays on a carrier strip through all stations | Small parts, connectors, brackets | Highest stroke rates; no part-gripping tooling between stations | Strip carrier wastes material; limited part size and draw depth |

```mermaid
flowchart LR
    A["Blank Stack or Coil"] --> B["Destacker and Double-Blank Check"]
    B --> C["Washer and Oiler"]
    C --> D["Centering Station"]
    D --> E["Op 10: Draw"]
    E --> F["Op 20: Trim and Pierce"]
    F --> G["Op 30: Flange and Form"]
    G --> H["Op 40: Restrike and Pierce"]
    H --> I["Exit Conveyor and Pack-Off"]
    T["Tri-Axis Transfer Bars"] -. "carry parts between stations" .-> E
```

### Part Handling Methods Between Operations

- **Manual loading:** used only for low volume or prototype runs. It is limited by operator safety and cycle time.
- **Press-to-press robots (tandem lines):** six-axis robots or dedicated gantry robots pick a part from one press and place it in the next.
- **Crossbar feeders:** a servo-driven crossbar carries a tooling frame with vacuum cups or magnets. The cups hold the panel from above, so the crossbar moves it from die to die.
- **Tri-axis finger transfer:** parallel bars with fingers clamp the part at its edges or at pierced features.
- **Strip carrier (progressive dies):** the part remains attached to the strip until the final cut-off.

### Tri-Axis Transfer Kinematics

The transfer bars execute a rectangular "box" trajectory once per press stroke. The X–Z side view of one cycle and the Y clamp view are shown below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Tri-Axis Transfer Cycle (svg_diagram)</title>
<rect x="0" y="0" width="820" height="440" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#111111">Tri-Axis Transfer Cycle: X/Z Side View and Y Clamp View (svg_diagram)</text>
<rect x="20" y="44" width="520" height="376" fill="#fafafa" stroke="#999999" />
<text x="32" y="64" font-weight="bold" fill="#111111">Side view (X advance, Z lift)</text>
<line x1="50" y1="140" x2="100" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arrowK)" />
<text x="106" y="144" fill="#111111">X</text>
<line x1="50" y1="140" x2="50" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arrowK)" />
<text x="44" y="82" fill="#111111">Z</text>
<rect x="90" y="350" width="120" height="50" fill="#cfd8dc" stroke="#455a64" />
<text x="150" y="380" text-anchor="middle" fill="#111111">Die n</text>
<rect x="390" y="350" width="120" height="50" fill="#cfd8dc" stroke="#455a64" />
<text x="450" y="380" text-anchor="middle" fill="#111111">Die n+1</text>
<rect x="115" y="342" width="70" height="8" fill="#8d6e63" />
<rect x="415" y="342" width="70" height="8" fill="none" stroke="#8d6e63" stroke-dasharray="3 2" />
<line x1="150" y1="334" x2="150" y2="206" stroke="#1f4e79" stroke-width="3" marker-end="url(#arrowB)" />
<line x1="150" y1="200" x2="444" y2="200" stroke="#1f4e79" stroke-width="3" marker-end="url(#arrowB)" />
<line x1="450" y1="206" x2="450" y2="330" stroke="#1f4e79" stroke-width="3" marker-end="url(#arrowB)" />
<line x1="446" y1="334" x2="156" y2="334" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrowR)" />
<circle cx="120" cy="322" r="11" fill="#ffffff" stroke="#333333" />
<text x="120" y="326" text-anchor="middle" font-weight="bold" fill="#111111">1</text>
<circle cx="128" cy="268" r="11" fill="#ffffff" stroke="#333333" />
<text x="128" y="272" text-anchor="middle" font-weight="bold" fill="#111111">2</text>
<circle cx="300" cy="184" r="11" fill="#ffffff" stroke="#333333" />
<text x="300" y="188" text-anchor="middle" font-weight="bold" fill="#111111">3</text>
<circle cx="472" cy="268" r="11" fill="#ffffff" stroke="#333333" />
<text x="472" y="272" text-anchor="middle" font-weight="bold" fill="#111111">4</text>
<circle cx="480" cy="322" r="11" fill="#ffffff" stroke="#333333" />
<text x="480" y="326" text-anchor="middle" font-weight="bold" fill="#111111">5</text>
<circle cx="300" cy="354" r="11" fill="#ffffff" stroke="#333333" />
<text x="300" y="358" text-anchor="middle" font-weight="bold" fill="#111111">6</text>

<text x="300" y="166" text-anchor="middle" font-size="12" fill="`#111111`">Carry path (fingers clamped)</text>

<text x="300" y="224" text-anchor="middle" font-size="12" fill="`#111111`">Station pitch p</text>

<text x="160" y="248" font-size="11" fill="`#111111`">lift height h</text>

<text x="300" y="380" text-anchor="middle" font-size="11" fill="`#111111`">Return (fingers open)</text>

<rect x="560" y="44" width="240" height="176" fill="#fafafa" stroke="#999999" />
<text x="572" y="64" font-weight="bold" fill="#111111">Front view (Y clamp)</text>
<rect x="640" y="140" width="80" height="8" fill="#8d6e63" />
<rect x="618" y="120" width="22" height="48" fill="#90a4ae" stroke="#37474f" />
<rect x="720" y="120" width="22" height="48" fill="#90a4ae" stroke="#37474f" />
<rect x="574" y="120" width="22" height="48" fill="none" stroke="#37474f" stroke-dasharray="3 2" />
<rect x="762" y="120" width="22" height="48" fill="none" stroke="#37474f" stroke-dasharray="3 2" />
<line x1="600" y1="144" x2="616" y2="144" stroke="#1f4e79" stroke-width="2" marker-end="url(#arrowB)" />
<line x1="760" y1="144" x2="744" y2="144" stroke="#1f4e79" stroke-width="2" marker-end="url(#arrowB)" />
<text x="680" y="132" text-anchor="middle" font-size="11" fill="#111111">blank</text>
<text x="680" y="196" text-anchor="middle" font-size="12" fill="#111111">Y: close = clamp, open = unclamp</text>
<rect x="560" y="232" width="240" height="188" fill="#fafafa" stroke="#999999" />
<text x="572" y="252" font-weight="bold" fill="#111111">Cycle sequence</text>
<circle cx="580" cy="270" r="9" fill="#ffffff" stroke="#333333" /><text x="580" y="274" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">1</text>
<text x="596" y="274" font-size="12" fill="#111111">Clamp: Y closes on part</text>
<circle cx="580" cy="294" r="9" fill="#ffffff" stroke="#333333" /><text x="580" y="298" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">2</text>
<text x="596" y="298" font-size="12" fill="#111111">Lift: Z raises bars</text>
<circle cx="580" cy="318" r="9" fill="#ffffff" stroke="#333333" /><text x="580" y="322" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">3</text>
<text x="596" y="322" font-size="12" fill="#111111">Advance: X moves one pitch</text>
<circle cx="580" cy="342" r="9" fill="#ffffff" stroke="#333333" /><text x="580" y="346" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">4</text>
<text x="596" y="346" font-size="12" fill="#111111">Lower: Z sets part in next die</text>
<circle cx="580" cy="366" r="9" fill="#ffffff" stroke="#333333" /><text x="580" y="370" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">5</text>
<text x="596" y="370" font-size="12" fill="#111111">Unclamp: Y opens</text>
<circle cx="580" cy="390" r="9" fill="#ffffff" stroke="#333333" /><text x="580" y="394" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">6</text>
<text x="596" y="394" font-size="12" fill="#111111">Return: X back, press closes</text>
</svg>

The return stroke (step 6) can run with the fingers open and beside the part, because the Y axis has widened the finger gap. This is why a three-axis arrangement allows a faster return than a two-axis arrangement. In a two-axis transfer the fingers must lift clear of the part before returning.

```mermaid
flowchart TD
    S0["Home: fingers open, bars retracted"] --> S1["1 Clamp: Y closes"]
    S1 --> S2["2 Lift: Z rises"]
    S2 --> S3["3 Advance: X moves one pitch"]
    S3 --> S4["4 Lower: Z descends"]
    S4 --> S5["5 Unclamp: Y opens"]
    S5 --> S6["6 Return: X moves back"]
    S6 --> S0
    PW["Press slide above die-clear angle"] -. "enables" .-> S1
    S5 -. "must finish before die closes" .-> PC["Press slide descends into die"]
```

**Key Points**

- Steps 1 to 5 must complete inside the **transfer window**, the span of crank angle during which the die is open enough for the fingers and part to move freely.
- Step 6 (return) can overlap with the press working stroke, as long as the fingers are clear of the die before the slide descends.
- Z lift height must exceed the deepest feature that the part must clear. For a drawn part, this is the die cavity depth plus a safety margin.

### Drive Technologies for Transfer Motion

| Drive Type | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Mechanical (cam or linkage) | Transfer motions derived from the press main drive through cams and linkages | Inherently synchronized to the press; robust; no separate motion controller | Motion profile fixed by cam geometry; adjusting pitch or lift requires mechanical changes |
| Servo (independent axes) | Each axis (X, Y, Z) driven by its own servo motor and controlled by an electronic cam or motion controller | Programmable pitch, lift, and clamp per die; optimized profiles; can be jogged independently for setup | Higher cost; control and safety complexity |
| Hybrid | Mechanical feed with servo clamp or lift (or the reverse) | Balanced cost and flexibility | More mechanical parts than full servo |

### Transfer Bars, Rails, and Finger Tooling

#### Transfer Bars

Transfer bars are long beams that run the length of the press bolster. They are guided and driven at their ends and sometimes at intermediate supports. Because they are long and carry fingers and parts, their stiffness and mass directly set the achievable acceleration.

For a simplified simply supported bar of span $L$ carrying a uniformly distributed load $w$, the midspan deflection is:

$$\delta = \frac{5wL^4}{384EI}$$

The first natural frequency of a simply supported uniform beam is:

$$f_1 = \frac{\pi}{2L^2}\sqrt{\frac{EI}{\rho A}}$$

where $E$ is Young's modulus, $I$ is the second moment of area, $\rho$ is density, and $A$ is cross-sectional area. As a general design guideline, $f_1$ should be well above the dominant frequency content of the commanded motion profile. Otherwise the bar rings after each acceleration phase and fingers oscillate at the die. The required margin varies by application.

#### Finger Rails and Tooling Mounts

Finger rails attach to the bars and carry the fingers. They are designed to be changed with each die set, and many presses use quick-clamp docking so that the rails can be exchanged with the die on a moving bolster.

#### Finger Types

| Finger Type | Principle | Typical Application | Limitation |
| --- | --- | --- | --- |
| Rigid pocket finger | Part edge sits in a shaped pocket and is held by geometry | Rigid, stable parts with defined edges | Needs part-specific geometry; edges must be accessible |
| Spring-loaded pivot finger | Spring closes the finger on the part; part pushes it aside on entry | Parts with some dimensional variation | Spring wear; limited holding force |
| Pneumatic clamp finger | Cylinder actuates the clamp | Heavier or less stable parts that need a defined hold | Air lines on moving tooling; response time |
| Vacuum cup finger | Suction cup on a support arm | Large flat or gently curved panels | Oil and surface condition reduce grip; needs vacuum supply |
| Magnetic finger | Permanent or electro-permanent magnet | Ferrous sheet metal | Does not work on aluminum; stray magnetic fields; double-blank pickup risk |
| Pin or spear finger | Pin engages a pierced hole | Parts with a reliable locating hole | Requires a hole at the right location; wear on the hole edge |

Material choice matters for moving mass. Aluminum alloys are common for finger bodies. Composite (carbon fiber) bars and additively manufactured (3D-printed) finger parts are also used to reduce weight. [Unverified] Weight savings relative to steel depend heavily on the design and are not universal.

#### Part-Presence and Process Sensing

- Inductive or photoelectric sensors verify that a part is present at each station.
- Vacuum sensors confirm that cups have achieved the required vacuum level.
- Double-blank detectors at the destacker prevent two blanks from entering the die.
- Some presses also use finger-mounted proximity sensors to confirm that the clamp has closed on a part.

### Die Design Considerations for Transfer

- **Station pitch:** the distance between successive die centers. It is normally fixed by the bolster layout and sets the X travel.
- **Feed line (pass line) height:** the height at which the part rests in each die when the fingers pick it up. Consistent pass-line heights across stations simplify tooling.
- **Finger relief:** dies need clearance pockets so that the fingers can enter the die opening without interfering with it.
- **Idle stations:** empty die stations (or stations without an active operation) pass the part through. They keep the pitch consistent, so the same transfer can serve different part families.
- **Part orientation:** draw operations often produce a part that is inverted relative to the next operation. Dies and transfer tooling may include a turnover or rotation device between stations.
- **Locating:** each die includes locating pins or gauges, because the fingers place the part approximately and the die must register it exactly.
- **Die opening:** the available opening between upper and lower die must exceed the part height plus lift height plus clearance:

$$H_{open} \ge h_{part} + h_{lift} + c$$

where $c$ is the required clearance margin.

### Timing, Motion Profiles, and Interference

#### Transfer Window

The die is open, and the fingers can move, only during a portion of the press crank rotation. If $\theta_w$ is the transfer window in degrees and $SPM$ is strokes per minute, the available time is:

$$t_w = \frac{\theta_w}{360}\cdot\frac{60}{SPM}$$

The forward carry time $t_{fwd}$ (clamp, lift, advance, lower, unclamp) must satisfy $t_{fwd} \le t_w$. The maximum stroke rate is therefore:

$$SPM_{max} = \frac{\theta_w}{360}\cdot\frac{60}{t_{fwd}}$$

#### Trapezoidal Move Time

For a move of distance $d$ with maximum velocity $v_{max}$ and constant acceleration/deceleration $a$, the profile reaches full speed only if $d \ge v_{max}^2/a$. In that case:

$$t = \frac{d}{v_{max}} + \frac{v_{max}}{a}$$

Otherwise the profile is triangular and:

$$t = 2\sqrt{\frac{d}{a}}$$

Jerk-limited (S-curve) profiles are commonly used on real transfers to reduce vibration. They take somewhat longer than a trapezoidal profile for the same $v_{max}$ and $a$.

#### Interference Curves

An **interference curve** (or clearance diagram) plots the position of the moving tooling and the position of the upper die or slide against crank angle. The two must not overlap in space at the same crank angle. Designers use this to find the earliest crank angle at which the fingers can enter and the latest crank angle at which they must exit. Modern line engineering normally verifies this with simulation before the die set is built.

**Example**

Consider a transfer press with the following parameters:

- Press rate: 20 SPM (period 3.0 s)
- Transfer window: $\theta_w = 200°$
- Clamp and unclamp: 0.15 s each
- Lift and lower: $h = 0.12$ m, $v_{max}=1.0$ m/s, $a=12$ m/s²
- Advance and return: $d = 1.2$ m, $v_{max}=2.0$ m/s, $a=15$ m/s²

```python
import math

def trapezoid_time(d, v_max, a):
    """Return (total_time, peak_velocity) for a trapezoidal or triangular move."""
    d_ramp = v_max**2 / a            # distance used by accel + decel
    if d >= d_ramp:
        return d / v_max + v_max / a, v_max
    v_peak = math.sqrt(d * a)
    return 2 * v_peak / a, v_peak

spm = 20.0
window_deg = 200.0
t_clamp = t_unclamp = 0.15

t_lift, _ = trapezoid_time(0.12, 1.0, 12.0)
t_adv, _ = trapezoid_time(1.2, 2.0, 15.0)

t_fwd = t_clamp + t_lift + t_adv + t_lift + t_unclamp
period = 60.0 / spm
t_window = (window_deg / 360.0) * period
t_return_avail = period - t_window
spm_max = (window_deg / 360.0) * 60.0 / t_fwd

print(f"Forward carry time : {t_fwd:.3f} s")
print(f"Window available   : {t_window:.3f} s")
print(f"Margin             : {t_window - t_fwd:.3f} s")
print(f"Return time        : {t_adv:.3f} s (available {t_return_avail:.3f} s)")
print(f"Max SPM (forward)  : {spm_max:.1f}")
```

**Output**



```
Forward carry time : 1.440 s
Window available   : 1.667 s
Margin             : 0.227 s
Return time        : 0.733 s (available 1.333 s)
Max SPM (forward)  : 23.1
```

**Conclusion**

At 20 SPM the cycle fits with 0.227 s of margin. The forward carry limits the line to about 23 SPM unless the motion profile, window, or part clamp times are improved.

### Grip Force Sizing

#### Friction Clamp Fingers

For fingers that hold a part by friction on both faces of the sheet, the total friction force must exceed the inertial and gravitational load with a safety factor $SF$:

$$n \cdot 2\mu F_c \ge SF \cdot m(g + a)$$

where $n$ is the number of finger pairs, $\mu$ is the friction coefficient, $F_c$ is the clamp force per finger, $m$ is part mass, $g$ is gravitational acceleration, and $a$ is the peak acceleration. Adding $g$ and $a$ linearly is conservative, since the true load is the vector resultant.

**Example**

An 8 kg blank, peak horizontal acceleration $a = 20$ m/s², $SF = 2$, $\mu = 0.2$ (oiled steel), and $n = 2$ finger pairs:

- Required friction: $2 \times 8 \times (9.81 + 20) = 477$ N
- Friction capacity per unit clamp force: $2 \times 2 \times 0.2 = 0.8$
- Required clamp force per finger: $F_c \ge 477/0.8 \approx 596$ N

In practice, stamped parts held only by friction on oiled sheet are marginal at high accelerations. Pocket or notch fingers that form-lock the part edge are common, and friction acts as a secondary hold.

#### Vacuum Cups

For a cup of diameter $d$ at gauge vacuum $\Delta P$ with an efficiency factor $\eta$ (to account for seal losses and surface condition):

$$F_{cup} = \eta\,\Delta P\,A, \qquad A = \frac{\pi d^2}{4}$$

Two separate checks apply. The normal (lifting) check is:

$$N\,F_{cup} \ge SF \cdot m(g + a_z)$$

The shear (sliding) check is:

$$\mu\,N\,F_{cup} \ge SF \cdot m\,a_x$$

**Example**

A 15 kg panel, $SF = 2$, $\Delta P = 60$ kPa, $\eta = 0.7$, $\mu = 0.3$, $a_z = 5$ m/s², $a_x = 10$ m/s²:

- 50 mm cup: $A = 1.963\times10^{-3}$ m², $F_{cup} \approx 82.5$ N
  - Normal check: $2 \times 15 \times 14.81 = 444$ N, so 6 cups are enough
  - Shear check: $2 \times 15 \times 10 = 300$ N, so $N \ge 300/(0.3 \times 82.5) \approx 12.1$, which means 13 cups
- 80 mm cup: $A = 5.027\times10^{-3}$ m², $F_{cup} \approx 211$ N
  - 6 cups give 1267 N normal. Shear capacity is $0.3 \times 1267 \approx 380$ N, which exceeds the 300 N required.

**Conclusion**

Shear, not lift, governs this vacuum design. Larger cups, stoppers that mechanically support the panel edge, or a lower acceleration limit all reduce the required cup count.

### Servo Axis Sizing

For preliminary sizing, the peak mechanical power of an axis is approximately:

$$P_{peak} = \frac{F_{peak}\,v}{\eta_d}$$

where $F_{peak}$ is the peak force at the end of acceleration, $v$ is the velocity at that instant, and $\eta_d$ is drive-train efficiency. Final motor selection uses the RMS torque over the full cycle:

$$T_{rms} = \sqrt{\frac{1}{T}\int_0^T T(t)^2\,dt}$$

as well as peak torque, speed, and thermal limits.

**Example**

- **X axis:** effective moving mass 400 kg (bars, fingers, parts), $a = 15$ m/s², end-of-acceleration velocity 2.0 m/s, $\eta_d = 0.9$
  - $F = 400 \times 15 = 6000$ N, so $P_{peak} = 6000 \times 2.0 / 0.9 \approx 13.3$ kW
- **Z axis:** moving mass 450 kg, $a = 12$ m/s², velocity 1.0 m/s
  - Without counterbalance: $F = 450 \times (9.81 + 12) \approx 9814$ N, so about 9.8 kW before drive losses
  - With counterbalance (pneumatic or spring) carrying the weight: $F = 450 \times 12 = 5400$ N, so about 5.4 kW before drive losses

**Conclusion**

Counterbalancing the vertical axis significantly reduces the peak power and thermal load on the Z drive. On loss of power or air, a holding brake or mechanical lock is also needed so that the bars do not fall.

### Control and Synchronization

The transfer must stay locked to the press. A common architecture uses the press crank angle as a master reference. An **electronic cam** (a lookup table or function mapping master angle to slave axis position) generates the X, Y, and Z commands from that angle. Per-die **recipes** store pitch, lift, clamp timing, and window angles.

```mermaid
flowchart LR
    PE["Press Encoder: Master Angle"] --> EC["Electronic Cam Generator"]
    REC["Die Recipe: pitch, lift, windows"] --> EC
    EC --> X["X Servo Drive"]
    EC --> Y["Y Servo Drive"]
    EC --> Z["Z Servo Drive"]
    SAF["Safety PLC: STO, SLS, interlocks"] --> X
    SAF --> Y
    SAF --> Z
    SENS["Part presence and vacuum sensors"] --> EC
```

Typical control features include:

- **Recipe management:** the die ID selects the stored transfer profile.
- **Contour or position monitoring:** the controller compares actual axis positions to the commanded cam and stops the press on excessive deviation.
- **Press-independent setup mode:** servo axes can be jogged for tooling setup while the press is stationary.
- **Fault response:** sensor faults (part missing, vacuum low) trigger a controlled stop before the die closes.

### Safety and Standards

- Press safety is covered by standards such as ISO 16092 (machine tools, presses) and, in the United States, ANSI B11.1 and OSHA 29 CFR 1910.217 for mechanical power presses.
- Safety-related control functions, such as safe torque off, safely limited speed, and interlocks, are normally designed to ISO 13849-1.
- Where robots tend the line, ISO 10218 applies to the robot and its integration.
- Standards are revised periodically, so confirm current editions and local regulations.
- Lockout/tagout, guarding, and safe die-change procedures are mandatory around transfer tooling. Stored energy in gas springs, counterbalance cylinders, and raised bars must be considered.

### Troubleshooting

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Part dropped during advance | Insufficient clamp force, worn finger pads, vacuum loss | Check clamp pressure, replace pads, inspect cups and vacuum supply |
| Part skewed on arrival in die | Acceleration too high, part sliding in fingers, bar oscillation | Reduce acceleration, add stoppers or form-locking geometry, stiffen bar |
| Finger-to-die collision | Timing drift, wrong recipe, finger relief missing | Verify recipe against die, recheck interference curve, add relief |
| Double blank at first station | Destacker magnet or separator fault | Service the separator, verify double-blank detector |
| Vacuum loss mid-cycle | Oil on cups, worn cup lips, leak in line | Clean or replace cups, check hoses, verify ejector supply |
| Transfer timing drifts from press | Encoder fault, cam table error, drive tuning | Check master signal, reload cam, retune servo |
| Drive overtemperature | Moving mass too high, acceleration too aggressive, insufficient counterbalance | Review RMS torque, reduce acceleration, service counterbalance |

### Design Checklist

1. Define part geometry, mass, material, and surface condition for every station.
2. Select grip type per station (pocket, clamp, vacuum, magnetic) and size it for friction and shear.
3. Verify finger relief and die opening against the lift height.
4. Build the interference curve and set the transfer window.
5. Compute move times and verify $t_{fwd} \le t_w$ at the target SPM.
6. Size servo axes for peak and RMS loads, with counterbalance on the Z axis where appropriate.
7. Check bar stiffness and first natural frequency against the motion profile.
8. Define recipes, sensors, and fault responses.
9. Complete the safety assessment and validate with dry-run and try-out.

**Related Topics**

- Crossbar feeder tooling and vacuum cup layout design
- Tandem line press-to-press robot tooling
- Destacking, blank washing, and centering stations
- Electronic cam design and jerk-limited motion profiles
- Quick die change systems and moving bolsters
- Vacuum generation (ejectors versus pumps) and magnetic gripper selection
- Press line simulation and virtual commissioning
- Safety functions and risk assessment for press automation