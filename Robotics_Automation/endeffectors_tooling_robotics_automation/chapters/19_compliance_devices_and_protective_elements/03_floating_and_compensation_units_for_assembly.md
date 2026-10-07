## Floating and Compensation Units for Assembly


### Overview

**Floating and compensation units** are compliant mechanisms mounted between the robot flange and the tool, or built into the fixture on the part side. They absorb position and orientation errors that arise when a robot presents a part to a mating feature. They work by letting the tool or part move in one or more degrees of freedom (DOF) under contact load, and by returning it to a defined neutral position afterwards.

The terms are used as follows:

- **Floating unit**: a device that allows free or lightly restrained motion in a plane, usually lateral (X and Y) and often rotation about the tool axis (θ).
- **Compensation unit**: a broader term covering floating units plus **axial (Z) compensation**, **angular (tilt) compensation**, tool-length compensation, and constant-force units.
- **Lockable or centering units**: variants with a pneumatic or mechanical mechanism that locks the unit centered during fast transport and releases it during mating.

**Remote Center Compliance (RCC)**, for reference, is a passive device whose elastic structure places a *center of compliance* near the mating point, so a lateral force there produces pure translation and a moment produces pure rotation. Floating units are simpler and cheaper than an RCC, but they generally have no remote center. That difference governs where each is the better choice.

**Key Points**

- Floating units correct **small, repeatable position errors** at low cost and with no sensors, controller, or software.
- They are typically **stiff in the axial and tilt directions** and compliant only in the intended DOF, which keeps the insertion push predictable.
- Unlike an RCC, a floating unit does not decouple translation from rotation. A lateral contact force at a lever arm below the float plane produces a moment that the unit reacts, and this can cause binding or wedging on deep insertions.
- Centering, locking, and breakaway force determine whether the unit stays put during robot motion and returns to neutral afterwards.

### Terminology

| Term | Definition |
| --- | --- |
| **Float travel $\delta_{max}$** | Maximum displacement of the floating member from center in a compliant direction |
| **Breakaway force $F_0$** | Lateral force at which a centered, preloaded unit begins to move |
| **Centering stiffness $k$** | Restoring force per unit displacement once the unit has moved off center |
| **Equivalent friction coefficient $\mu_f$** | Ratio of friction force on the floating member to its normal load, for example on a ball-plate stage |
| **Centering repeatability** | Position scatter of the unit's neutral pose after release, for example ±0.02 mm |
| **Chamfer** | Angled lead-in at a hole entrance or peg tip that converts axial push into lateral guidance |
| **Clearance $c$** | Hole diameter minus peg diameter, $c = D - d$ |
| **Capture range** | Largest lateral error from which the peg tip can still reach the hole entrance |
| **Wedging** | Insertion stalls because a tilted peg is locked in two-point contact with the hole |
| **Jamming** | Insertion stalls because contact forces and friction balance the applied push, even when aligned |
| **Lever arm $L$** | Distance from the float plane to the contact point along the tool axis |
| **Tool-side float** | Floating unit mounted between robot and tool |
| **Part-side float** | Floating fixture, pallet, or nest on which the part rests |

### Error Budget

An assembly cell accumulates independent position errors between the robot's programmed pose and the true mating pose. Typical sources are robot repeatability, part-to-part variation, fixture location, part pose in the gripper, and vision or calibration error. For error contributions $e_i$ along one axis, two common bounds are

$$e_{wc} = \sum_i |e_i|, \qquad e_{rss} = \sqrt{\sum_i e_i^2}$$

The worst-case sum is conservative. The root-sum-square (RSS) value is a statistical estimate that assumes independent, random errors, so it underestimates when errors are correlated or biased.

The design error $e_{des}$ (worst-case or a chosen statistical bound) must satisfy two conditions:

1. **Capture**: the tip must reach the chamfer or hole. With clearance $c$ and radial chamfer width $w$, the capture range is

$$e_{max} \approx \frac{c}{2} + w, \qquad e_{des} \leq e_{max}$$

2. **Float travel**: the unit must be able to move far enough to absorb the error, so

$$\delta_{max} \geq e_{des} + \text{margin}$$

A floating unit only *transfers* the correction to the compliant DOF. It does not enlarge the capture range of the tip. Chamfers, lead-in geometry, and vision correction remain part of the design.

### Unit Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" role="img" aria-label="Floating unit architecture (svg_diagram)">
<rect x="0" y="0" width="720" height="340" fill="#ffffff" stroke="#999999" />
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Floating Unit Architecture (svg_diagram)</text>
<line x1="360" y1="34" x2="360" y2="330" stroke="#bbbbbb" stroke-dasharray="4 3" />

<text x="180" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">XY ball-plate floating unit (side section)</text>
<rect x="80" y="60" width="200" height="14" fill="#bbbbbb" stroke="#333333" />
<text x="74" y="71" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">Robot-side</text>
<text x="74" y="83" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">housing</text>
<rect x="80" y="74" width="6" height="52" fill="#bbbbbb" stroke="#333333" />
<rect x="274" y="74" width="6" height="52" fill="#bbbbbb" stroke="#333333" />
<circle cx="135" cy="81" r="6" fill="#888888" stroke="#333333" />
<circle cx="180" cy="81" r="6" fill="#888888" stroke="#333333" />
<circle cx="225" cy="81" r="6" fill="#888888" stroke="#333333" />
<text x="292" y="84" font-family="sans-serif" font-size="10" fill="#111111">Balls</text>
<rect x="112" y="87" width="136" height="14" fill="#999999" stroke="#333333" />
<text x="180" y="98" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Floating plate</text>
<polyline points="86,94 90,88 94,100 98,88 102,100 106,94 112,94" fill="none" stroke="#e0a060" stroke-width="2" />
<polyline points="248,94 254,94 258,88 262,100 266,88 270,100 274,94" fill="none" stroke="#e0a060" stroke-width="2" />
<text x="180" y="120" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Orange: centering springs</text>
<rect x="155" y="101" width="50" height="26" fill="#999999" stroke="#333333" />
<text x="180" y="118" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Gripper</text>
<rect x="173" y="127" width="14" height="70" fill="#c9d6ea" stroke="#333333" />
<rect x="122" y="197" width="49" height="32" fill="#d9c7a3" stroke="#333333" />
<rect x="189" y="197" width="49" height="32" fill="#d9c7a3" stroke="#333333" />
<line x1="130" y1="170" x2="168" y2="170" stroke="#222222" stroke-width="1.5" marker-end="url(#flArrow)" />
<text x="126" y="174" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">F</text>
<line x1="205" y1="212" x2="205" y2="140" stroke="#666666" stroke-dasharray="2 3" />
<text x="212" y="176" font-family="sans-serif" font-size="10" fill="#111111">L</text>
<text x="180" y="250" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Part with chamfered hole</text>
<text x="180" y="270" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Contact force F moves the plate on balls</text>
<text x="180" y="286" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Lever arm L produces a moment on the bearing</text>
<text x="180" y="302" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">No remote center of compliance</text>

<text x="540" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Lockable centering: two states</text>
<text x="540" y="70" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Locked (transport)</text>
<rect x="514" y="78" width="12" height="20" fill="#e0a060" stroke="#333333" />
<polygon points="514,98 526,98 520,110" fill="#e0a060" stroke="#333333" />
<rect x="440" y="98" width="64" height="14" fill="#999999" stroke="#333333" />
<rect x="536" y="98" width="64" height="14" fill="#999999" stroke="#333333" />
<polygon points="504,98 536,98 520,112" fill="#ffffff" stroke="#333333" stroke-opacity="0.4" />
<polygon points="514,98 526,98 520,110" fill="#e0a060" stroke="#333333" />
<text x="540" y="130" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Cone pin seats in the notch, plate is centered</text>
<text x="540" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Unlocked (mating)</text>
<rect x="514" y="176" width="12" height="14" fill="#e0a060" stroke="#333333" transform="translate(0 -36)" />
<rect x="452" y="200" width="64" height="14" fill="#999999" stroke="#333333" />
<rect x="548" y="200" width="64" height="14" fill="#999999" stroke="#333333" />
<polygon points="516,200 548,200 532,214" fill="#ffffff" stroke="#333333" stroke-opacity="0.4" />
<line x1="492" y1="228" x2="530" y2="228" stroke="#222222" stroke-width="1.5" marker-end="url(#flArrow)" />
<text x="486" y="232" text-anchor="end" font-family="sans-serif" font-size="10" fill="#111111">shift</text>
<text x="540" y="250" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Pin retracts, plate is free to shift laterally</text>
<text x="540" y="290" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Air pressure or spring sets the lock state</text>
<text x="540" y="306" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Normally-locked units stay centered on air loss</text>
</svg>

### Unit Families

| Unit type | Compliant DOF | Principle | Typical use | Limitations |
| --- | --- | --- | --- | --- |
| **Lateral (XY) floating unit** | X, Y | Hardened plates on balls or cross-roller slides, spring or pin centering | Bolt and pin insertion, bushing pressing, connector mating | No remote center, friction limits centering |
| **XYθ floating unit** | X, Y, rotation about tool axis | Adds a rotational bearing | Multi-pin connectors, bolt-pattern alignment, gear meshing | More friction and mass, rotational travel limited |
| **Angular (tilt) compensation** | Two tilts | Spherical seat, gimbal, or flexure with restoring spring | Seating flat faces, aligning parallel surfaces | Tilt pivot location fixed, may add lateral shift |
| **Axial (Z) spring compensation** | Z | Spring plunger or bellows with defined stroke | Pressing with limited force, surface following | Force rises with stroke as $F = F_0 + kz$, not constant |
| **Constant-force (pneumatic) Z unit** | Z | Regulated cylinder pressure sets force | Polishing contact, force-limited pressing, pick with soft landing | Needs regulated air, seal friction and weight affect force |
| **Lockable float or centering unit** | X, Y (locked or free) | Cone-pin or piston lock re-centers and holds | Fast transport with compliant mating phase | Added valve, sensing, and lock repeatability |
| **Multi-axis compensation unit** | Several of X, Y, θ, tilts | Stacked or combined mechanisms | Complex mating features | Larger stack height and mass |
| **Elastomer or flexure compliant unit (RCC type)** | X, Y, tilts | Elastic elements with a remote center | Close-tolerance deep insertions | Fixed center distance and stiffness, finite travel |
| **Floating fixture or pallet (part-side float)** | X, Y (θ) | Part nest floats on balls or springs | Robot tool stays rigid, part self-aligns to the tool | Fixture complexity, part must be constrained after alignment |
| **Tool-length or wear compensation** | Z | Spring plunger, adjustable stop, or sensing | Screwdriving, dispensing, suction stroke | Adds height, limited force range |

Typical travel is on the order of ±0.5 to ±5 mm laterally and a few degrees angularly, with centering repeatability from a few hundredths of a millimeter to a few tenths, depending on unit and vendor [Unverified].

**Key Points**

- Tool-side units keep the fixture simple, but the tool carries the extra mass and stack height.
- Part-side floating keeps tool mass low, which suits fast robots, but the fixture must still hold the part firmly once it is aligned.
- Lockable units allow **high transport acceleration** and **compliant mating** in the same tool, which a purely passive unit with light centering cannot do.

### Construction and Mechanisms

#### Ball-Plate Floating Stage

Two hardened, ground plates separated by a ball layer let the floating member translate in a plane with low friction. Friction is much lower than a plain sliding surface. It depends on preload, ball size, and plate condition, and the equivalent coefficient $\mu_f$ is often small, on the order of 0.01 to 0.05 [Unverified]. Rolling-element stages can stick-slip at very low forces, so centering springs are added.

#### Centering Elements

- **Coil or leaf springs** return the member toward center. Without a hard stop, friction leaves a residual offset (see Mechanics).
- **Centering pins with cones or spherical seats** push the member to a defined center against a hard stop, giving good repeatability and a breakaway force $F_0$ from preload.
- **Elastomer rings or O-rings** add centering and damping, but stiffness varies with temperature and aging.

#### Locking and Release

- A **pneumatic piston** with a conical tip seats in a matching cone in the floating member. Air pressure retracts (or drives) the pin, so the unit can be unlocked for insertion.
- **Normally-locked** designs remain centered if air is lost, which is generally safer for transport of heavy or expensive parts. **Normally-unlocked** designs can drift and may need mechanical stops.
- Lock and unlock timing adds to the cycle time. Unlock only shortly before contact and re-lock after release.

#### Angular and Rotational Compensation

Rotation about the tool axis accommodates bolt-pattern or connector orientation errors. For a feature circle of radius $R_p$ and a lateral capture tolerance $\delta$, the allowable angular error before the outermost feature misses is approximately

$$\Delta\theta_{max} \approx \frac{\delta}{R_p}$$

Tilt compensation uses a spherical or gimbal pivot with restoring springs. The pivot location relative to the mating point matters, because a pivot far from the contact converts angular motion into lateral shift.

#### Axial Compensation

A spring plunger gives a force that rises with stroke:

$$F_z = F_0 + k_z\,z$$

where $F_0$ is preload, $k_z$ is spring rate, and $z$ is compression. A pneumatic unit gives a nearly constant force

$$F_z \approx p\,A_{eff}, \qquad A_{eff} = \frac{\pi d^2}{4}$$

where $p$ is the gauge pressure and $d$ is the effective piston diameter. Weight of the moving mass, seal friction, and orientation shift the actual value, so the force should be measured on the installed unit.

### Mechanics of Floating Insertion

#### Resistance of the Floating Member

For a unit with preload $F_0$, centering stiffness $k$, and moving mass $m$ (floating plate plus tool plus part), with the tool axis vertical so the float plane is horizontal, the lateral force needed to hold a displacement $e$ is

$$F_{res}(e) = F_0 + k\,e + \mu_f\,m\,g$$

For a horizontal tool axis the float plane is vertical, and gravity acts within it. The preload must then carry the weight or the unit sags:

$$F_0 \geq SF \cdot m\,g, \qquad \text{otherwise } \delta_g \approx \frac{m\,g}{k}$$

#### Chamfer Force Available

A chamfer surface inclined at half-angle $\alpha$ from the peg axis, with friction coefficient $\mu$ between peg and chamfer, converts an axial push $F_z$ into a lateral force. Resolving the normal and friction forces on the contact gives

$$F_x = F_z\,\frac{1 - \mu\tan\alpha}{\tan\alpha + \mu}, \qquad \mu\tan\alpha < 1$$

For a 45° chamfer ($\tan\alpha = 1$) this reduces to $F_x = F_z(1-\mu)/(1+\mu)$. Steeper chamfers (smaller $\alpha$ from the axis) give more lateral force per unit push.

#### Minimum Insertion Force

The unit floats only if the chamfer lateral force exceeds the resistance:

$$F_x \geq F_{res}(e) \;\Rightarrow\; F_z \geq F_{res}(e)\,\frac{\tan\alpha + \mu}{1 - \mu\tan\alpha}$$

The robot's push must exceed this value but stay within the robot's and part's force limits.

#### Residual Offset After Release

If the unit is centered only by springs, without a hard stop, friction stops the return when the spring force equals the friction force. The residual offset is approximately

$$\delta_{res} \approx \frac{\mu_f\,m\,g}{k}$$

Cone-pin centering removes this offset by forcing the member onto a hard center.

#### Inertial Drift During Transport

A lateral acceleration $a$ applies an inertial force $m\,a$ to the floating member. An unlocked unit keeps its center only while

$$F_0 \geq SF\cdot m\,a \;\Rightarrow\; a_{max} = \frac{F_0}{SF\cdot m}$$

For light preloads this limit is low, so fast robot moves require a locked state, a higher preload, or a part-side float instead.

#### Dynamics

The lateral natural frequency of a spring-centered floating member, ignoring damping and coupling, is

$$f_n \approx \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

Motion profiles with content near $f_n$ can excite oscillation after stops. Damping from elastomers or friction helps, and locking during transit avoids the issue.

#### Moment, Tilt Coupling, and Wedging

A lateral contact force $F_x$ at lever arm $L$ below the float plane produces a moment

$$M = F_x\,L$$

which the bearing structure must react. Preloaded ball plates resist this with little tilt, but the added normal load raises friction, so the effective $\mu_f$ grows with $L$ and with the contact force [Inference]. Keep $L$ small by mounting the unit close to the part.

For a peg inserted to depth $l$, the tilt tolerance before two-point wedging is approximately

$$\theta_{max} \approx \frac{c}{l}$$

Tilt tolerance shrinks with insertion depth. A lateral-only floating unit does not correct tilt, so deep or close-fit insertions with any tilt error tend to jam. In that case an RCC or an angular compensation unit is normally added.

#### Floating Unit versus RCC

| Aspect | XY floating unit | RCC (remote center compliance) |
| --- | --- | --- |
| **Compliant DOF** | Lateral, sometimes rotation | Lateral and tilt, coupled through a remote center |
| **Tilt correction** | None in a rigid-tilt XY unit | Yes, tilt aligns about the remote center |
| **Stiffness** | Preload plus spring, adjustable by centering elements | Fixed by elastomer or flexure design |
| **Best suited to** | Shallow insertion, lateral offset errors, large travel | Deep, close-tolerance insertions with tilt and offset |
| **Locking** | Widely available | Available in some designs |

### Worked Example

**Example**

A lockable XY floating unit carries a 1.2 kg moving mass (floating plate, gripper, and part) with the tool axis vertical. The unit has preload $F_0 = 2.0\ \text{N}$, centering stiffness $k = 3.0\ \text{N/mm}$, and an equivalent friction coefficient $\mu_f = 0.02$. A 12 mm peg enters a 12.1 mm hole with a radial chamfer of 1.5 mm at $\alpha = 30^\circ$ from the axis, and peg-chamfer friction $\mu = 0.15$. The lateral error contributions are 0.10 mm (robot), 0.40 mm (part), 0.30 mm (fixture), and 0.20 mm (vision and other). The lever arm is $L = 40\ \text{mm}$.

Error budget and capture:

$$e_{wc} = 0.10+0.40+0.30+0.20 = 1.00\ \text{mm}, \qquad e_{rss} = \sqrt{0.10^2+0.40^2+0.30^2+0.20^2} \approx 0.548\ \text{mm}$$



$$e_{max} = \frac{0.1}{2} + 1.5 = 1.55\ \text{mm} \geq e_{wc}$$

Resistance at the worst-case offset:

$$F_{res} = 2.0 + 3.0\times 1.0 + 0.02\times 1.2\times 9.81 \approx 5.235\ \text{N}$$

Chamfer ratio and minimum axial push:

$$\frac{F_x}{F_z} = \frac{1 - 0.15\tan 30^\circ}{\tan 30^\circ + 0.15} \approx 1.256, \qquad F_z \geq \frac{5.235}{1.256} \approx 4.17\ \text{N}$$

Moment on the bearing and residual offset if there were no centering stop:

$$M = 5.235 \times 0.040 \approx 0.209\ \text{N·m}, \qquad \delta_{res} \approx \frac{0.02\times1.2\times9.81}{3000} \approx 0.078\ \text{mm}$$

Transport limits if the unit were unlocked (with $SF = 1.5$) and its centering frequency:

$$a_{max} = \frac{2.0}{1.5\times 1.2} \approx 1.11\ \text{m/s}^2, \qquad f_n = \frac{1}{2\pi}\sqrt{\frac{3000}{1.2}} \approx 7.96\ \text{Hz}$$

**Output**

- The capture range (1.55 mm) exceeds the worst-case error (1.00 mm), so the tip reaches the chamfer. The unit needs at least about ±1.0 mm of travel, so a ±1.5 mm unit leaves margin.
- The robot must push at least about 4.2 N axially to shift the floating member 1.0 mm. The RSS error (0.55 mm) would need less, but the worst-case value is used for safety.
- Unlocked, the unit would start drifting at only about 1.1 m/s² lateral acceleration, which is why the lockable version stays locked during transport and unlocks just before the insertion.
- A spring-only centering scheme would leave about 0.078 mm of residual offset, so the cone-pin lock, which forces the member to a hard center, is used.
- The 0.21 N·m moment shows why the lever arm should be short. Larger $L$ raises bearing load and friction.

### Selection Logic

```mermaid
flowchart TD
    A[Task: mating feature, error budget, insertion depth, cycle time] --> B{Dominant error: lateral offset only?}
    B -- Yes --> C{Insertion shallow and tilt small?}
    C -- Yes --> D[XY floating unit]
    C -- No --> E[Add angular compensation or use an RCC]
    B -- No --> F{Rotation about tool axis matters?}
    F -- Yes --> G[XYθ floating unit]
    F -- No --> H{Tilt is the dominant error?}
    H -- Yes --> I[Angular / gimbal compensation or RCC]
    H -- No --> J{Axial height or force varies?}
    J -- Yes --> K[Z spring or constant-force unit]
    J -- No --> L[Check whether a rigid tool with vision correction suffices]
    D --> M{Fast transport moves?}
    E --> M
    G --> M
    I --> M
    K --> M
    M -- Yes --> N[Lockable unit or part-side float]
    M -- No --> O[Passive spring-centered unit]
    N --> P[Validate travel, breakaway, insertion force, centering repeatability]
    O --> P
    L --> P
```

### Example Code: Floating Unit Sizing

The sketch reproduces the calculations above. Real units show nonlinear stiffness, friction that varies with preload and contamination, and load-dependent behavior, so results should be validated by measurement.

```python
import math

G = 9.81  # m/s^2

def worst_case(errors):
    return sum(abs(e) for e in errors)

def rss(errors):
    return math.sqrt(sum(e * e for e in errors))

def capture_range(clearance, chamfer_w):
    return clearance / 2.0 + chamfer_w

def chamfer_ratio(alpha_deg, mu):
    """Fx/Fz for a chamfer at half-angle alpha from the peg axis."""
    t = math.tan(math.radians(alpha_deg))
    if mu * t >= 1.0:
        raise ValueError("Chamfer self-locks: mu * tan(alpha) >= 1")
    return (1.0 - mu * t) / (t + mu)

def float_resistance(f0, k, e, mass, mu_f):
    """Lateral force needed to hold offset e (m); float plane horizontal."""
    return f0 + k * e + mu_f * mass * G

def min_insertion_force(f_res, alpha_deg, mu):
    return f_res / chamfer_ratio(alpha_deg, mu)

def residual_offset(mass, mu_f, k):
    """Offset left by friction when no hard centering stop is used."""
    return mu_f * mass * G / k

def max_lateral_accel(f0, mass, sf=1.5):
    return f0 / (sf * mass)

def natural_freq(k, m):
    return math.sqrt(k / m) / (2.0 * math.pi)

def spring_z_force(f0, k, z):
    return f0 + k * z

def pneumatic_force(d_m, p_pa):
    return p_pa * math.pi * d_m ** 2 / 4.0

errors_mm = [0.10, 0.40, 0.30, 0.20]
mass, f0, k, mu_f = 1.2, 2.0, 3000.0, 0.02
alpha, mu = 30.0, 0.15
e = 1.0e-3  # worst-case offset, m

res = float_resistance(f0, k, e, mass, mu_f)
print(f"Worst-case error: {worst_case(errors_mm):.3f} mm; RSS error: {rss(errors_mm):.3f} mm")
print(f"Capture range: {capture_range(0.1, 1.5):.2f} mm")
print(f"Float resistance at 1.0 mm offset: {res:.3f} N")
print(f"Chamfer lateral ratio Fx/Fz: {chamfer_ratio(alpha, mu):.3f}")
print(f"Minimum axial insertion force: {min_insertion_force(res, alpha, mu):.3f} N")
print(f"Moment at 40 mm lever arm: {res * 0.040:.3f} N*m")
print(f"Residual offset without centering stop: {residual_offset(mass, mu_f, k) * 1e3:.3f} mm")
print(f"Spring-centering frequency: {natural_freq(k, mass):.2f} Hz")
print(f"Max lateral acceleration if unlocked (SF 1.5): {max_lateral_accel(f0, mass):.2f} m/s^2")
print(f"Z spring force at 6 mm: {spring_z_force(10.0, 2000.0, 0.006):.1f} N")
print(f"Pneumatic constant force (32 mm, 0.5 bar): {pneumatic_force(0.032, 50000):.1f} N")
```

**Output**

```plaintext
Worst-case error: 1.000 mm; RSS error: 0.548 mm
Capture range: 1.55 mm
Float resistance at 1.0 mm offset: 5.235 N
Chamfer lateral ratio Fx/Fz: 1.256
Minimum axial insertion force: 4.169 N
Moment at 40 mm lever arm: 0.209 N*m
Residual offset without centering stop: 0.078 mm
Spring-centering frequency: 7.96 Hz
Max lateral acceleration if unlocked (SF 1.5): 1.11 m/s^2
Z spring force at 6 mm: 22.0 N
Pneumatic constant force (32 mm, 0.5 bar): 40.2 N
```

### Specification Parameters

| Parameter | Meaning | Design consideration |
| --- | --- | --- |
| **Float travel** | Lateral and angular range from center | Must exceed the design error plus margin, and stay within the chamfer capture range |
| **Breakaway force $F_0$** | Force to begin motion of a preloaded unit | Must resist inertial and gravity loads, but not exceed the available chamfer force |
| **Centering stiffness $k$** | Restoring force per displacement | Sets insertion force at large offsets and the natural frequency |
| **Centering repeatability** | Position scatter of the neutral pose | Determines pickup and next-cycle accuracy |
| **Locking method and state on air loss** | Pneumatic, mechanical, normally locked or unlocked | Decides behavior during faults and transport |
| **Payload and moment capacity** | Allowed tool mass and offset load | Includes gripper, part, and dynamic loads, and the moment $F_x L$ |
| **Axial stiffness** | Resistance to push along the tool axis | High values keep insertion push predictable |
| **Stack height and mass** | Added length and weight | Raises lever arm $L$ and reduces robot payload margin |
| **Friction and stick-slip** | Behavior of bearing surfaces at low force | Affects fine positioning and centering accuracy |
| **Environment** | Dust, coolant, temperature, washdown | Influences bearing life and seal choice, and elastomer stiffness drift |
| **Sensing options** | Locked, unlocked, and centered proximity sensors | Confirms state before the next move |

### Sensing and Integration

- **Lock-state sensors** confirm that the unit is locked before fast moves and unlocked before contact, and prevent a move with the wrong state.
- **Centered-state sensor** verifies the unit has returned to neutral before pickup or the next cycle. An uncentered unit shifts the tool center point and can cause missed grasps.
- **Air supply monitoring** (pressure switch) detects loss of pressure, which is important for normally-unlocked designs.
- **Force or depth monitoring** on the robot detects jams during insertion, since the floating unit itself gives no force feedback.
- **Timing**: unlock as late as practical before contact and re-lock right after release, so transport moves happen with the unit locked.
- **Tool center point (TCP) definition**: the TCP is defined with the unit locked and centered, and should be re-verified after any crash or maintenance.

### Failure Modes and Remedies

| Failure mode | Typical cause | Remedy |
| --- | --- | --- |
| Wedging or jamming during insertion | Tilt error, deep insertion, lateral-only unit with no tilt correction | Add angular compensation or an RCC, improve chamfers, reduce tilt at the robot |
| Peg does not center | Insertion push below the required $F_z$, high unit friction | Steeper chamfer, lower breakaway force, lubricate, increase push within limits |
| Tool drifts during transport | Preload too low for the acceleration | Lockable unit, higher preload, part-side float, or slower motion |
| Unit sags with horizontal tool axis | Preload or stiffness below tool weight | Preload $\geq SF\cdot m\,g$, or a locked state during carry |
| Ringing after stops | Motion content near $f_n$ | Lock during transit, add damping, smooth the profile |
| Uncentered pick after release | Friction stops return before center, no hard stop | Cone-pin centering, sensor check for centered state |
| Bottoming out at end of travel | Error exceeds the float range | Improve fixturing or vision, use a larger-travel unit |
| Increased friction over time | Contamination, worn balls or plates | Seals, cleaning schedule, scheduled replacement |
| Lock fails to release or re-engage | Air supply fault, sticking piston, debris | Pressure monitoring, filtration, maintenance |
| Excess moment on the bearing | Long lever arm, large lateral force | Shorten the tool, mount the unit closer to the part, use a unit rated for the moment |

### Selection Workflow

1. **Define the mating task**: clearance, chamfer geometry, insertion depth, part mass, and friction.
2. **Build the error budget**: robot repeatability, fixture and part tolerances, part pose in the gripper, and calibration errors. Choose worst-case or a statistical bound.
3. **Check capture and travel**: verify the capture range and pick a unit whose float travel exceeds the design error with margin.
4. **Choose the DOF**: lateral only, plus rotation, plus tilt, or plus axial compensation, according to the dominant errors.
5. **Size resistance and preload**: compute the required insertion force, check the available push, and check inertial drift and gravity sag.
6. **Decide on locking**: use a lockable unit or a part-side float if fast transport is needed.
7. **Check the moment and tilt**: keep the lever arm short and use an RCC or angular unit if insertion depth and tilt make wedging likely.
8. **Add sensing and monitoring**: lock state, centered state, air pressure, and insertion force or depth.
9. **Validate on production parts** at cycle speed with worst-case tolerance stacks and after wear.

**Conclusion**

Floating and compensation units give a robot cell tolerance to small position and orientation errors through simple mechanics. A ball-plate or spring-centered floating member absorbs lateral offset once a chamfer converts axial push into lateral force. Angular, rotational, and axial units cover other error directions, and lockable versions combine fast transport with compliant mating. Success depends on matching float travel and capture range to the error budget, sizing preload and stiffness against insertion force, inertial loads, and gravity, and keeping the lever arm short so that moment and tilt do not cause binding. When insertion is deep or tilt errors are significant, an RCC or added angular compensation is usually the better choice than a lateral-only unit.

**Related Topics**

- Remote Center Compliance (RCC) device design and center-distance matching
- Lockable and pneumatically centered compliance units
- Chamfer and lead-in design for peg-in-hole assembly
- Jamming and wedging analysis for rigid and compliant parts
- Constant-force and force-controlled axial units for polishing and deburring
- Floating fixtures, pallets, and part nests
- Overload and breakaway protection devices with trip sensing
- Active compliance and force-guided insertion
- Tool center point calibration and verification after compliance-unit installation
- Electric gripper finger compliance and soft finger design