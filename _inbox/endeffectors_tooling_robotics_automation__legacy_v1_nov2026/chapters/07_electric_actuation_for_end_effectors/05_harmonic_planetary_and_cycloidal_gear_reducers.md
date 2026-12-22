## Harmonic, planetary, and cycloidal gear reducers


### Overview

A **gear reducer** (speed reducer, gearhead) sits between a high-speed, low-torque electric motor and the output flange of a joint, wrist, rotary tool, or gripper mechanism. It trades speed for torque, reflects the load inertia to the motor shaft at a much smaller value, and sets the stiffness, backlash, and backdrivability of the joint. Three compact, coaxial reducer families dominate robotic end-effectors and tooling:

- **Planetary reducers** share load across several planet gears orbiting a sun gear inside a ring gear.
- **Harmonic (strain wave) reducers** deform a thin flexible gear with an elliptical cam so that two sets of teeth with slightly different counts mesh in only two zones.
- **Cycloidal reducers** roll an eccentrically driven lobed disc against stationary pins, so load passes through rolling contacts.

In end-effectors these reducers appear in wrist roll and pitch joints, rotary tool heads (A/B/C axes), rotary grippers and indexers, screw-driving and nutrunner heads, tool-changer actuation, and the finger or palm joints of dexterous hands.

**Key Points**

- Every reducer changes the effective load inertia seen by the motor by $1/N^2$, where $N$ is the reduction ratio. This is usually the main reason to use one.
- Planetary reducers offer the best cost, input-speed capability, and efficiency per stage. Their backlash is the largest of the three families, and single-stage ratios are limited to about 3:1 to 10:1.
- Harmonic reducers offer very high single-stage ratio, near-zero backlash, and low mass and axial length. They have a nonlinear, relatively compliant torsional response, and efficiency that varies strongly with load and temperature.
- Cycloidal reducers offer high stiffness, high shock tolerance, and low backlash. They are heavier and larger than harmonic units of similar torque.
- Compare reducers on the same basis: ratio, rated and peak torque, torsional stiffness, lost motion, efficiency, backdriving torque, mass, and bearing capacity. Catalog definitions differ by manufacturer.

### Role of a Reducer in an End-Effector Joint

#### Torque, Speed, and Efficiency

For an ideal reducer with ratio $N$ (input revolutions per output revolution):

$$\omega_{out} = \frac{\omega_{in}}{N}, \qquad T_{out} = \eta\,N\,T_{in}$$

where $\eta$ is the efficiency when the motor drives the load. Power lost in the reducer becomes heat:

$$P_{loss} = P_{in}\,(1-\eta)$$

When the load back-drives the motor (for example, during deceleration), the efficiency in that direction is generally different. A simple constant-friction model gives

$$\eta_{bd} \approx 2 - \frac{1}{\eta}$$

[Inference: this simplified model assumes Coulomb-type losses and ignores speed, temperature, and load dependence; real reducers deviate]. It implies that a reducer with $\eta \le 0.5$ self-locks. The reducers in this topic are normally back-drivable in principle, but at high ratio the backdriving torque can still be large.

#### Inertia Reflection and Ratio Selection

The load inertia $J_L$ seen at the motor shaft is

$$J_{L,refl} = \frac{J_L}{N^2}$$

For maximum load acceleration with a given motor, the inertia-matched ratio is

$$N_{opt} = \sqrt{\frac{J_L}{J_M}}$$

where $J_M$ is the motor rotor inertia (including any reducer input inertia). This is a guide, not a hard rule. Practical designs often accept a reflected-inertia ratio $J_{L,refl}/J_M$ somewhere between about 1 and 10, depending on stiffness, backlash, and control bandwidth [Inference: acceptable ratios depend on the controller and mechanical compliance].

#### Torsional Compliance and Resonance

If a reducer has torsional stiffness $k_t$ (N·m/rad) between a motor-side inertia $J_{M}N^2$ (reflected to the output) and a load inertia $J_L$, the joint behaves as a two-mass system:

$$f_{ar} = \frac{1}{2\pi}\sqrt{\frac{k_t}{J_L}}, \qquad f_{res} = f_{ar}\sqrt{1 + \frac{J_L}{J_M N^2}}$$

Here $f_{ar}$ is the anti-resonance and $f_{res}$ the resonance seen from motor torque to motor velocity. The position-loop bandwidth should stay well below $f_{res}$, or notch filtering must be used. The angular deflection of the output under torque $T$ is $\theta = T/k_t$ for a linear reducer, but harmonic reducers need a piecewise model (see below).

#### Reducer Performance Terms

| Term | Meaning |
| --- | --- |
| Rated (nominal) torque | Torque for which the catalog life is quoted at a reference speed |
| Average torque limit | Allowed value of the load-cycle average torque (see sizing below) |
| Peak (acceleration/deceleration) torque | Allowed torque during short start/stop events |
| Momentary (emergency-stop, collision) torque | Allowed torque for rare overloads; exceeding it can damage teeth or cause tooth skipping |
| Backlash | Free angular movement at the output with the input locked, measured at very low torque |
| Lost motion | Angular error measured at a small specified torque, including backlash and the soft part of compliance |
| Hysteresis loss | Difference in output angle on the loading versus unloading branch of the torque–windup curve |
| Torsional stiffness $k_t$ | Torque per unit windup, often quoted as N·m/rad or N·m/arcmin |
| Transmission (kinematic) error | Deviation of the output angle from the ideal $\theta_{in}/N$ over a revolution |
| No-load running torque, starting torque, backdriving torque | Input-side torque needed to turn the reducer unloaded, to start it, or to turn it from the output |
| Efficiency $\eta$ | Output power divided by input power, load-, speed-, and temperature-dependent |
| Moment, radial, and axial load capacity | Limits of the integrated output bearing, when present |
| Maximum input speed | Limited by lubrication, wave-generator or bearing dynamics, and heat |

One arcminute equals $2.909\times10^{-4}$ rad, and $1\ \mathrm{N\cdot m/arcmin} \approx 3438\ \mathrm{N\cdot m/rad}$.

### Planetary Gear Reducers

#### Construction and Operation

A **planetary (epicyclic) stage** has a central **sun gear**, several **planet gears** meshing with the sun and with an internal-tooth **ring gear**, and a **carrier** holding the planet pins. In a typical gearhead, the motor drives the sun, the ring is fixed to the housing, and the carrier is the output. Because several planets share the load and the forces are balanced around the axis, a planetary stage gives high torque density and low bearing side loads.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Simple Planetary Stage, Front View (svg_diagram)</text>
<circle cx="200" cy="200" r="115" fill="none" stroke="#8e9aa6" stroke-width="30" />
<circle cx="200" cy="130" r="30" fill="#e07a5f" stroke="#333333" />
<circle cx="260.6" cy="235" r="30" fill="#e07a5f" stroke="#333333" />
<circle cx="139.4" cy="235" r="30" fill="#e07a5f" stroke="#333333" />
<circle cx="200" cy="200" r="70" fill="none" stroke="#1f4e79" stroke-width="1.5" stroke-dasharray="5 4" />
<circle cx="200" cy="130" r="5" fill="#1f4e79" />
<circle cx="260.6" cy="235" r="5" fill="#1f4e79" />
<circle cx="139.4" cy="235" r="5" fill="#1f4e79" />
<circle cx="200" cy="200" r="40" fill="#f2c14e" stroke="#333333" />
<text x="200" y="208" text-anchor="middle" font-size="22" font-weight="bold" fill="#111111">S</text>
<text x="200" y="92" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">R</text>
<text x="200" y="293" text-anchor="middle" font-size="16" font-weight="bold" fill="#1f4e79">C</text>
<text x="200" y="144" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">P</text>
<text x="260.6" y="249" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">P</text>
<text x="139.4" y="249" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">P</text>
<text x="370" y="104" font-size="13" fill="#111111">S Sun gear: input from the motor shaft</text>
<text x="370" y="132" font-size="13" fill="#111111">P Planet gears: ride on carrier pins</text>
<text x="370" y="160" font-size="13" fill="#111111">R Ring gear: internal teeth, fixed to housing</text>
<text x="370" y="188" font-size="13" fill="#111111">C Carrier: output; dashed circle = pin circle</text>
<text x="370" y="236" font-size="13" font-weight="bold" fill="#111111">Ring fixed, sun in, carrier out:</text>
<text x="370" y="260" font-size="13" fill="#111111">N = 1 + Zr / Zs</text>
<text x="370" y="284" font-size="13" fill="#111111">Zr = Zs + 2 · Zp (coaxial condition)</text>
<text x="370" y="334" font-size="12" fill="#555555">Tooth profiles omitted for clarity.</text>
</svg>

#### Kinematics

The **Willis (tabular) relation** links the angular speeds of sun ($\omega_s$), ring ($\omega_r$), and carrier ($\omega_c$) for a simple stage with $Z_s$ sun teeth and $Z_r$ ring teeth:

$$\frac{\omega_s - \omega_c}{\omega_r - \omega_c} = -\frac{Z_r}{Z_s}$$

| Configuration | Fixed | Input | Output | Ratio (input/output) |
| --- | --- | --- | --- | --- |
| Standard gearhead | Ring | Sun | Carrier | $1 + Z_r/Z_s$ |
| Reduction from ring | Sun | Ring | Carrier | $1 + Z_s/Z_r$ |
| Star arrangement (reverses direction) | Carrier | Sun | Ring | $-Z_r/Z_s$ |

The standard configuration gives the common single-stage range of roughly 3:1 to 10:1, set by how large the ring can be relative to the sun. With ring fixed and ideal gears, the torque relationships are $T_c = N\,T_s$ at the carrier, and $(N-1)\,T_s$ is the reaction torque on the ring and housing.

#### Geometric Conditions

For a stage with $n_p$ equally spaced planets of equal size:

- **Coaxiality**: $Z_r = Z_s + 2Z_p$ for standard (unmodified) tooth geometry.
- **Assembly**: $(Z_s + Z_r)/n_p$ must be an integer so that all planets can mesh simultaneously.
- **Neighbor clearance**: planet tip circles must not collide, which requires $(Z_s + Z_p)\sin(\pi/n_p) > Z_p + 2$ for standard addendum.

The ideal tangential force at each sun–planet mesh, assuming equal load sharing, is

$$F_t = \frac{2\,T_s}{n_p\,d_s}$$

where $d_s$ is the sun pitch diameter. Real stages use a load-sharing factor $K_\gamma > 1$ because manufacturing errors cause unequal planet loading. Floating the sun or carrier, or using flexible planet pins, improves sharing.

#### Performance Characteristics

[Inference: ranges below are typical catalog-level values and vary by manufacturer and series.]

- **Efficiency**: roughly 94 to 98 percent per stage under load. Multiple stages multiply (three stages at 0.96 each give about 0.88).
- **Backlash**: about 3 to 15 arcmin or more for standard and precision gearheads, with specialty low-backlash series reaching lower values. Backlash grows with each added stage and with wear.
- **Stiffness**: moderate, and it drops with added stages. The stiffness curve is close to linear above a small low-torque soft region.
- **Input speed**: high, since the sun and planets are well supported and lubrication is straightforward. This lets small, fast motors be used.
- **Backdrivability**: good at low ratios, decreasing with each stage.
- **Noise**: helical gears reduce noise compared with spur gears.

#### Variants

| Variant | Description | Typical use in end-effectors |
| --- | --- | --- |
| Inline, shaft output | Standard gearhead with keyed or smooth shaft | Rotary drives, indexing, tool spindles |
| Flange or table output | Large output bearing, pilot flange | Rotary tool heads, wrist modules |
| Right-angle | Bevel or hypoid input stage plus planetary | Compact wrist and tool geometries |
| Precision, low-backlash | Tight tolerances, preloaded or split-carrier designs | Positioning, servo joints |
| Ring-output or hollow | Ring gear is the output, large through-hole | Cable-through designs |
| Compound planetary | Planets with two gear sections for higher ratio | Higher single-stage ratio in a smaller envelope |

**Strengths and Limitations**

- Strengths: low cost, good efficiency, robust, high input speed, balanced forces, wide supplier availability.
- Limitations: the highest backlash of the three families, ratio per stage limited, multi-stage units are long and have lower stiffness, and backlash can cause limit cycles in position and force control.

### Harmonic (Strain Wave) Gear Reducers

#### Construction and Operation

A **harmonic reducer** (also called a strain wave gear; "Harmonic Drive" is a manufacturer trademark) has three parts:

- **Wave generator (WG)**: an elliptical cam with a thin, flexible ball bearing around it. It is usually the input.
- **Flexspline (FS)**: a thin-walled, flexible cup or ring with external teeth. It is deformed into an ellipse by the wave generator.
- **Circular spline (CS)**: a rigid ring with internal teeth, with two more teeth than the flexspline.

Teeth mesh only near the two ends of the ellipse's major axis, so each wave-generator revolution moves the flexspline relative to the circular spline by a small amount (the difference in tooth counts).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Harmonic Drive Components, Front View (svg_diagram)</text>
<circle cx="200" cy="200" r="125" fill="none" stroke="#8e9aa6" stroke-width="20" />
<circle cx="200" cy="200" r="112" fill="none" stroke="#333333" stroke-width="5" stroke-dasharray="3 3" />
<ellipse cx="200" cy="200" rx="110" ry="92" fill="none" stroke="#6aa84f" stroke-width="5" />
<ellipse cx="200" cy="200" rx="104" ry="86" fill="#c3ccd5" stroke="#333333" />
<circle cx="200" cy="200" r="14" fill="#1f4e79" />
<circle cx="90" cy="200" r="12" fill="none" stroke="#c0392b" stroke-width="2" />
<circle cx="310" cy="200" r="12" fill="none" stroke="#c0392b" stroke-width="2" />
<rect x="370" y="92" width="18" height="12" fill="#c3ccd5" stroke="#333333" />
<text x="396" y="103" font-size="13" fill="#111111">WG Wave generator: elliptical cam + thin bearing (input)</text>
<line x1="370" y1="128" x2="388" y2="128" stroke="#6aa84f" stroke-width="5" />
<text x="396" y="132" font-size="13" fill="#111111">FS Flexspline: thin flexible cup, external teeth</text>
<rect x="370" y="148" width="18" height="12" fill="#8e9aa6" stroke="#333333" />
<text x="396" y="159" font-size="13" fill="#111111">CS Circular spline: rigid ring, internal teeth</text>
<circle cx="379" cy="184" r="7" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="396" y="188" font-size="13" fill="#111111">Tooth-mesh zones on the major axis</text>
<text x="370" y="236" font-size="13" font-weight="bold" fill="#111111">CS fixed, WG in, FS out:</text>
<text x="370" y="260" font-size="13" fill="#111111">N = −Zf / (Zc − Zf)</text>
<text x="370" y="284" font-size="13" fill="#111111">Zc = Zf + 2 (two-lobe wave generator)</text>
<text x="370" y="334" font-size="12" fill="#555555">Teeth and bearing balls omitted; ellipticity exaggerated.</text>
</svg>

#### Kinematics

For each wave-generator revolution, the flexspline lags the circular spline by $Z_c - Z_f$ teeth, which equals 2 for a two-lobe wave generator. The ratio depends on which member is fixed:

| Configuration | Fixed | Input | Output | Ratio |
| --- | --- | --- | --- | --- |
| Standard | CS | WG | FS | $-Z_f/(Z_c - Z_f)$ (output reverses) |
| Alternate | FS | WG | CS | $Z_c/(Z_c - Z_f)$ (same direction) |
| Differential | none | WG | FS and CS | Both CS and FS may move; used for speed summing |

With $Z_c - Z_f = 2$, the standard ratio magnitude is $Z_f/2$, which makes ratios from about 30:1 to 320:1 possible in a single stage, with 50, 80, 100, 120, and 160 being common catalog choices.

#### Torsional Behavior and Windup

Strain wave gears show a **nonlinear, three-region torque–windup curve**. Typical datasheets give breakpoints $T_1$ and $T_2$ and stiffnesses $K_1$, $K_2$, and $K_3$ for low, medium, and high torque regions. The windup angle at output torque $T$ is

$$\theta(T) = \begin{cases} \dfrac{T}{K_1}, & T \le T_1 \\[2mm] \dfrac{T_1}{K_1} + \dfrac{T - T_1}{K_2}, & T_1 < T \le T_2 \\[2mm] \dfrac{T_1}{K_1} + \dfrac{T_2 - T_1}{K_2} + \dfrac{T - T_2}{K_3}, & T > T_2 \end{cases}$$

Using only $K_3$ understates windup at moderate torque, which matters for positioning accuracy and for resonance calculations. The curve also shows **hysteresis**, so the output angle differs between loading and unloading.

#### Characteristic Behaviors

- **Backlash**: usually described as near zero for the tooth mesh, because the teeth are pre-engaged by the wave generator. Lost motion from hysteresis and soft-wind compliance remains [Inference: values vary by size and series].
- **Kinematic error**: periodic, with a dominant component commonly at twice the wave-generator rotation frequency. It can cause low-amplitude velocity ripple at the output [Inference: manufacturer-dependent].
- **Efficiency**: strongly dependent on load, speed, temperature, and ratio, and can drop considerably at light load, low temperature, and high ratio. Catalog efficiency curves should be used at the actual operating point.
- **Starting and no-load running torque**: higher than for planetary units of similar size, especially in cold conditions.
- **Torque density and mass**: among the highest torque-to-mass ratios of any compact reducer, with short axial length.
- **Overload**: exceeding the momentary torque limit can cause **ratcheting** (the flexspline teeth skipping over the circular spline teeth), which damages the gear and displaces the output position.
- **Fatigue**: the flexspline flexes continuously, so its fatigue limit sets the life. Wave-generator bearing life also matters.
- **Input speed**: limited by wave-generator bearing and lubrication dynamics, so high-speed motors may need derating.

#### Variants and Installation

| Variant | Description |
| --- | --- |
| Cup (cup-type flexspline) | Closed flexspline with a flange or output shaft; long and compact |
| Silk hat | Open-ended, shorter flexspline with larger bore options |
| Pancake / flat | Very short axial length for thin joint modules |
| Hollow-shaft unit with output bearing | Integrated cross-roller bearing carries moment loads, large through-hole for cables, air, or vacuum |
| Component set | Bare WG, FS, CS for custom integration into a joint housing |

Installation guidelines:

- Keep concentricity and perpendicularity within the manufacturer's tolerances. Misalignment causes uneven tooth loading and bearing wear.
- Use the specified lubricant and fill quantity, and follow the stated re-lubrication or replacement interval.
- Avoid side loads on the wave generator input, typically by coupling through an Oldham-type or other compensating coupling.
- Do not use the reducer itself to carry large external moment loads unless it has an integrated output bearing rated for them.

**Strengths and Limitations**

- Strengths: single-stage ratios from about 30:1 to 320:1, very low backlash, compact and light, hollow-shaft options, high positioning accuracy.
- Limitations: nonlinear and relatively compliant torsional response, efficiency variability, flexspline fatigue, limited shock tolerance compared with cycloidal units, and kinematic error.

### Cycloidal Reducers

#### Construction and Operation

A **cycloidal reducer** uses an **eccentric cam** on the input shaft to drive one or more **cycloidal discs**. Each disc has a lobed profile derived from a cycloidal curve and engages **ring pins** (often with rolling sleeves) fixed in the housing. The disc has one fewer lobe than there are pins. As the eccentric turns, the disc wobbles and walks around the pins, rotating slowly in the opposite direction to the input. **Output pins** (or rollers) pass through holes in the disc and convert the disc's slow rotation, without its wobble, into rotation of the output flange. Two discs 180° apart (or three discs 120° apart) balance the eccentric mass and share the load.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Cycloidal Stage Layout, Front View (svg_diagram)</text>
<circle cx="200" cy="200" r="145" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="6 4" />
<circle cx="320" cy="200" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="303.9" cy="260" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="260" cy="303.9" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="200" cy="320" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="140" cy="303.9" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="96.1" cy="260" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="80" cy="200" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="96.1" cy="140" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="140" cy="96.1" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="200" cy="80" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="260" cy="96.1" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="303.9" cy="140" r="9" fill="#8e9aa6" stroke="#333333" />
<circle cx="210" cy="200" r="101" fill="#f2c14e" fill-opacity="0.85" stroke="#333333" />
<circle cx="248.9" cy="238.9" r="18" fill="#ffffff" stroke="#333333" />
<circle cx="171.1" cy="238.9" r="18" fill="#ffffff" stroke="#333333" />
<circle cx="171.1" cy="161.1" r="18" fill="#ffffff" stroke="#333333" />
<circle cx="248.9" cy="161.1" r="18" fill="#ffffff" stroke="#333333" />
<circle cx="210" cy="200" r="28" fill="#c3ccd5" stroke="#333333" />
<circle cx="238.9" cy="238.9" r="7" fill="#e07a5f" stroke="#333333" />
<circle cx="161.1" cy="238.9" r="7" fill="#e07a5f" stroke="#333333" />
<circle cx="161.1" cy="161.1" r="7" fill="#e07a5f" stroke="#333333" />
<circle cx="238.9" cy="161.1" r="7" fill="#e07a5f" stroke="#333333" />
<circle cx="200" cy="200" r="10" fill="#1f4e79" />
<circle cx="379" cy="98" r="7" fill="#8e9aa6" stroke="#333333" />
<text x="396" y="102" font-size="13" fill="#111111">Housing ring pins (stationary, dashed = housing)</text>
<rect x="372" y="122" width="14" height="14" fill="#f2c14e" stroke="#333333" />
<text x="396" y="134" font-size="13" fill="#111111">Cycloidal disc, shifted by eccentricity e</text>
<circle cx="379" cy="158" r="7" fill="#c3ccd5" stroke="#333333" />
<text x="396" y="162" font-size="13" fill="#111111">Eccentric cam on the input shaft (dark center)</text>
<circle cx="379" cy="184" r="6" fill="#e07a5f" stroke="#333333" />
<text x="396" y="188" font-size="13" fill="#111111">Output pins in oversized disc holes</text>
<text x="370" y="236" font-size="13" font-weight="bold" fill="#111111">Housing fixed, eccentric in, output pins out:</text>
<text x="370" y="260" font-size="13" fill="#111111">N = −Zd</text>
<text x="370" y="284" font-size="13" fill="#111111">Zp = Zd + 1 (Zd disc lobes, Zp ring pins)</text>
<text x="370" y="334" font-size="12" fill="#555555">Disc outline simplified as a circle; real disc has cycloidal lobes. e exaggerated.</text>
</svg>

#### Kinematics

For a single-disc stage with $Z_d$ lobes and $Z_p = Z_d + 1$ ring pins, one input revolution advances the disc by one pin spacing, which is $1/Z_p$ of a revolution relative to the housing, minus the wobble component that the output pins remove:

| Configuration | Fixed | Input | Output | Ratio |
| --- | --- | --- | --- | --- |
| Standard | Housing (pins) | Eccentric | Output pins | $-Z_d$ (output reverses) |
| Alternate | Disc (via output pins) | Eccentric | Housing | $Z_p/(Z_p - Z_d) = Z_p$ (same direction) |

#### Architectures

- **Disc-type (eccentric bearing, output pins)**: a single input eccentric with one to three discs and an output pin plate, as in the layout above. Single-stage ratios commonly range from about 6:1 up to a few hundred to 1, depending on the lobe count.
- **RV-type (two-stage)**: a first-stage spur or planetary reduction drives crankshafts carrying the cycloidal discs, and the output is a carrier with integrated main bearings. This gives high ratio, high stiffness, and strong moment capacity in a compact housing. The exact overall-ratio formula depends on the architecture, so use the manufacturer's definition [Inference].
- **Variations in pin type**: housing pins with rolling sleeves reduce friction and wear, while fixed pins are simpler and cheaper.

#### Performance Characteristics

[Inference: ranges are catalog-typical and vary by series.]

- **Backlash and lost motion**: commonly about 1 arcmin or lower in precision series.
- **Stiffness**: high, because many pins are in simultaneous rolling contact and the discs are thick. Torsional stiffness is typically linear over most of the load range.
- **Shock tolerance**: high, since loads are carried through rolling contacts. Momentary-torque limits are commonly a larger multiple of the rated torque than for harmonic reducers.
- **Efficiency**: typically in the range of about 80 to 95 percent, depending on ratio, series, speed, and temperature.
- **Torque ripple**: low, due to many teeth in contact, though disc and crank bearing runout can introduce periodic errors.
- **Size and mass**: heavier and larger in diameter than a harmonic reducer of similar rated torque, though axial length is competitive with planetary units.
- **Input speed**: moderate to high, but the eccentric masses and bearings limit it. Check the maximum input speed on the datasheet.
- **Backdrivability**: lower than that of planetary units at the same ratio. High ratios can have a large backdriving torque.

**Strengths and Limitations**

- Strengths: high stiffness, high shock and overload capacity, low backlash, long life, good moment capacity in RV-type units.
- Limitations: higher mass than harmonic reducers, higher cost, more complex manufacturing, and weight and inertia that matter at the distal end of a robot arm.

### Comparison

[Inference: the values below are typical catalog-level ranges and vary widely by manufacturer, size, and series.]

| Attribute | Planetary | Harmonic | Cycloidal |
| --- | --- | --- | --- |
| Typical single-stage ratio | 3:1 to 10:1 | 30:1 to 320:1 | About 6:1 to 200:1 or more (RV-type about 30:1 to 200:1) |
| Backlash | About 3–15 arcmin or more (precision and specialty series lower) | Near zero at the teeth; lost motion about 1 arcmin class | About 1 arcmin or lower |
| Torsional stiffness | Moderate, falls with stages | Moderate, nonlinear with soft-wind region and hysteresis | High, near linear |
| Efficiency | About 94–98 % per stage | Highly variable, often about 70–90 % under load | About 80–95 % |
| Torque density by mass | Moderate | Very high | High, below harmonic |
| Axial length | Moderate to long, increases with stages | Very short | Short to moderate |
| Shock and overload tolerance | Good | Limited (ratcheting, fatigue) | Very good |
| Input speed capability | High | Moderate | Moderate to high |
| Backdrivability | Good, decreasing with stages | Moderate, load- and temperature-dependent | Lower at high ratio |
| Hollow-shaft option | Available (ring-output, hollow units) | Common | Common (RV-type hollow) |
| Relative cost | Low | Medium to high | Medium to high |

```mermaid
flowchart TD
    A["Define joint requirements: torque, speed, accuracy, size, mass"] --> B{"Is near-zero backlash with minimal mass and length required?"}
    B -- "Yes" --> C{"Are heavy shock loads or very high stiffness required?"}
    B -- "No" --> D{"Is cost and high input speed the priority at moderate accuracy?"}
    C -- "Yes" --> E["Cycloidal reducer, RV-type"]
    C -- "No" --> F["Harmonic strain wave reducer"]
    D -- "Yes" --> G["Planetary reducer"]
    D -- "No" --> H{"Is a high ratio in one stage needed?"}
    H -- "Yes" --> F
    H -- "No" --> G
```

### Selection and Sizing Methodology

1. **Define the load cycle**: output torque, speed, and duration for each phase (acceleration, cruise, deceleration, dwell), plus emergency-stop and collision torques.
2. **Compute peak and average torque**. For acceleration of load inertia $J_L$ at $\alpha$ plus a process torque $T_{proc}$, the peak is $T_{peak} = J_L\alpha + T_{proc}$. The load-cycle average torque is commonly computed as a power mean weighted by output revolutions:

$$T_{avg} = \left(\frac{\sum_i n_i\,t_i\,|T_i|^{p}}{\sum_i n_i\,t_i}\right)^{1/p}$$

where $n_i$ is the output speed and $t_i$ the duration of phase $i$. The exponent $p = 10/3$ is common for roller-bearing-based life models, and other values may be used by some manufacturers, so follow the specific vendor's formula.

3. **Choose ratio $N$** from the maximum output speed, motor speed limit, and inertia matching ($N_{opt}$).
4. **Check ratings**: $T_{avg}$ against the average-torque limit, $T_{peak}$ against the peak limit, and collision torque against the momentary limit.
5. **Check input speed** (average and maximum) against the reducer's limits.
6. **Check accuracy**: windup at peak torque, lost motion, and kinematic error against the positioning budget.
7. **Check dynamics**: resonance $f_{res}$ against the intended control bandwidth.
8. **Check the output bearing**: radial, axial, and moment loads from the tool and process forces, for example $M = F_r L$ for a radial force $F_r$ at lever arm $L$, against the manufacturer's combined-load limits.
9. **Check thermal limits**: $P_{loss} = P_{in}(1-\eta)$ and housing temperature at duty cycle.
10. **Check mounting, sealing, and integration**: hollow bore, lubricant, brake, encoder placement, and environmental requirements (cleanroom, washdown, vacuum).

**Example**

The script below verifies the ratio equations and geometric conditions for each reducer family.

```python
import math

def planetary(zs, zp, zr, n_p):
    """Ratios and geometric checks for a simple planetary stage."""
    return {
        "coaxial (Zr = Zs + 2 Zp)": zr == zs + 2 * zp,
        "assembly ((Zs+Zr)/n integer)": (zs + zr) % n_p == 0,
        "no planet-tip interference": (zs + zp) * math.sin(math.pi / n_p) > zp + 2,
        "sun in, carrier out, ring fixed": 1 + zr / zs,
        "ring in, carrier out, sun fixed": 1 + zs / zr,
        "sun in, ring out, carrier fixed": -zr / zs,
    }

def strain_wave(zf, zc, lobes=2):
    """Strain wave gear with a two-lobe wave generator."""
    assert zc - zf == lobes
    return {
        "WG in, FS out, CS fixed": -zf / (zc - zf),
        "WG in, CS out, FS fixed": zc / (zc - zf),
    }

def cycloidal(z_lobes, z_pins):
    """Single-disc-stage kinematics (eccentric input)."""
    assert z_pins == z_lobes + 1
    return {
        "eccentric in, output pins out, housing fixed": -z_lobes,
        "eccentric in, housing out, disc fixed": z_pins / (z_pins - z_lobes),
    }

print("PLANETARY  Zs=18 Zp=27 Zr=72, 3 planets")
for k, v in planetary(18, 27, 72, 3).items():
    print(f"  {k:36s}: {v}")
stages = [5.0, 5.0, 4.0]
print(f"  3-stage ratio {stages} -> {math.prod(stages):.0f}:1")

print("HARMONIC  Zf=200 Zc=202")
for k, v in strain_wave(200, 202).items():
    print(f"  {k:36s}: {v:.2f}")

print("CYCLOIDAL  Zd=39 lobes, Zp=40 pins")
for k, v in cycloidal(39, 40).items():
    print(f"  {k:45s}: {v:.2f}")
```

**Output**



```
PLANETARY  Zs=18 Zp=27 Zr=72, 3 planets
  coaxial (Zr = Zs + 2 Zp)            : True
  assembly ((Zs+Zr)/n integer)        : True
  no planet-tip interference          : True
  sun in, carrier out, ring fixed     : 5.0
  ring in, carrier out, sun fixed     : 1.25
  sun in, ring out, carrier fixed     : -4.0
  3-stage ratio [5.0, 5.0, 4.0] -> 100:1
HARMONIC  Zf=200 Zc=202
  WG in, FS out, CS fixed             : -100.00
  WG in, CS out, FS fixed             : 101.00
CYCLOIDAL  Zd=39 lobes, Zp=40 pins
  eccentric in, output pins out, housing fixed : -39.00
  eccentric in, housing out, disc fixed        : 40.00
```

**Example**

A worked comparison for a wrist-roll joint of a heavy finishing tool. The load inertia is $0.35\ \mathrm{kg\cdot m^2}$, the peak acceleration $40\ \mathrm{rad/s^2}$, the process torque 8 N·m, and the cruise speed 20 rpm at the output. The reducer parameters are illustrative values for comparison, not vendor data.

```python
import math

ARCMIN = math.pi / (180 * 60)   # rad per arcmin
RPM = 2 * math.pi / 60          # rad/s per rpm

# ---- Task: wrist-roll joint of a heavy finishing tool ----
J_L    = 0.35        # kg m^2 tool + payload inertia about the joint axis
alpha  = 40.0        # rad/s^2 peak output acceleration
T_proc = 8.0         # N m process torque during motion
T_hold = 2.0         # N m gravity/hold torque at dwell
w_out  = 20 * RPM    # rad/s cruise output speed (20 rpm)
J_M    = 2.0e-5      # kg m^2 motor rotor + reducer input inertia (illustrative)
Kt     = 0.06        # N m/A motor torque constant (illustrative)

T_acc = J_L * alpha
# (|T_out| N m, mean output speed rpm, duration s)
cycle = [(T_acc + T_proc, 10.0, 0.4),
         (T_proc,         20.0, 1.2),
         (abs(T_proc - T_acc), 10.0, 0.4),
         (T_hold,          0.0, 1.0)]

def avg_torque(cycle, p=10 / 3):
    """Power-mean average torque weighted by output revolutions."""
    num = sum(n * t * T**p for T, n, t in cycle)
    den = sum(n * t for T, n, t in cycle)
    return (num / den) ** (1 / p)

T_peak, T_avg = max(T for T, _, _ in cycle), avg_torque(cycle)

# Illustrative parameters, not vendor data
candidates = {
    "Planetary x3": dict(N=100, eta=0.88, lost_arcmin=8.0, k=1.2e4),
    "Harmonic":     dict(N=100, eta=0.80, lost_arcmin=1.0,
                         tiers=((4.0, 1.0e4), (12.0, 1.5e4), 2.0e4)),
    "Cycloidal":    dict(N=105, eta=0.85, lost_arcmin=1.0, k=6.0e4),
}

def windup_rad(c, T):
    if "tiers" in c:
        (T1, k1), (T2, k2), k3 = c["tiers"]
        th = min(T, T1) / k1
        if T > T1:
            th += (min(T, T2) - T1) / k2
        if T > T2:
            th += (T - T2) / k3
        return th
    return T / c["k"]

print(f"T_acc={T_acc:.1f} N m  T_peak={T_peak:.1f} N m  T_avg(p=10/3)={T_avg:.2f} N m")
print(f"Inertia-matched ratio sqrt(J_L/J_M) = {math.sqrt(J_L / J_M):.0f}")
print(f"{'Reducer':13s}{'N':>4s}{'rpm_m':>8s}{'T_m,pk':>8s}{'I_pk A':>8s}"
      f"{'Jr/Jm':>7s}{'wind′':>7s}{'tot′':>7s}{'f_ar Hz':>9s}{'f_res Hz':>9s}")
for name, c in candidates.items():
    N, eta = c["N"], c["eta"]
    rpm_m = N * w_out / RPM
    T_m = T_peak / (N * eta) + J_M * N * alpha
    J_refl = J_L / N**2
    th = windup_rad(c, T_peak)
    k_sec = T_peak / th
    f_ar = math.sqrt(k_sec / J_L) / (2 * math.pi)
    f_res = f_ar * math.sqrt(1 + J_L / (J_M * N**2))
    wind_arcmin = th / ARCMIN
    total = wind_arcmin + c["lost_arcmin"]
    print(f"{name:13s}{N:4d}{rpm_m:8.0f}{T_m:8.3f}{T_m / Kt:8.2f}"
          f"{J_refl / J_M:7.2f}{wind_arcmin:7.2f}{total:7.2f}{f_ar:9.1f}{f_res:9.1f}")

# Single-slope vs piecewise windup for the harmonic candidate
h = candidates["Harmonic"]
th3 = T_peak / h["tiers"][2] / ARCMIN
thp = windup_rad(h, T_peak) / ARCMIN
print(f"Harmonic windup at {T_peak:.0f} N m: K3-only {th3:.2f} arcmin vs three-slope {thp:.2f} arcmin")
```

**Output**



```
T_acc=14.0 N m  T_peak=22.0 N m  T_avg(p=10/3)=12.51 N m
Inertia-matched ratio sqrt(J_L/J_M) = 132
Reducer         N   rpm_m  T_m,pk  I_pk A  Jr/Jm  wind′   tot′  f_ar Hz f_res Hz
Planetary x3  100    2000   0.330    5.50   1.75   6.30  14.30     29.5     48.9
Harmonic      100    2000   0.355    5.92   1.75   4.93   5.93     33.3     55.3
Cycloidal     105    2100   0.330    5.51   1.59   1.26   2.26     65.9    106.0
Harmonic windup at 22 N m: K3-only 3.78 arcmin vs three-slope 4.93 arcmin
```

Interpretation:

- The peak motor torque and current are similar for all three (about 0.33–0.36 N·m and 5.5–5.9 A at the assumed motor constant). The lower harmonic efficiency raises its motor torque slightly.
- All three have reflected-load inertia ratios of about 1.6 to 1.75, which is comfortably near the inertia-matched ratio $N_{opt} \approx 132$.
- The planetary stack has the largest total angular error (about 14 arcmin), dominated by its 8 arcmin backlash. The harmonic unit is limited mainly by compliance (about 4.9 arcmin of windup at peak). The cycloidal unit is best (about 2.3 arcmin) because of its high stiffness.
- Using only $K_3$ for the harmonic reducer understates the windup at 22 N·m by about 1.2 arcmin compared with the three-slope model.
- The cycloidal option's higher stiffness raises its resonance to about 106 Hz, which allows higher servo bandwidth than the other two.

Results depend on the assumed stiffness, efficiency, and inertia values, and real catalog numbers and operating conditions will differ.

### Control and Integration Considerations

#### Dual-Encoder Joint Control

A **dual-encoder architecture** uses a motor-side encoder for fast velocity and current loops and an output-side encoder for the outer position loop. It removes the effect of backlash, windup, and kinematic error from the position measurement and supports active damping of the resonance.

```mermaid
flowchart LR
    CMD["Joint command: position, torque, or impedance"] --> OUT["Outer loop using output encoder"]
    OUT --> VEL["Motor velocity loop"]
    ENCM["Motor encoder"] --> VEL
    VEL --> CUR["Current loop"]
    FF["Feedforward: friction, windup, gravity"] --> CUR
    CUR --> MOT["Motor"]
    MOT --> GR["Reducer: planetary, harmonic, or cycloidal"]
    GR --> LOAD["Output flange and tool"]
    LOAD --> ENCO["Output encoder"]
    ENCO --> OUT
    MOT --> ENCM
```

#### Joint Torque Estimation

- **From motor current**: $\hat{T}_{out} \approx N\,\eta\,K_t\,i$. The uncertainty is large because $\eta$ depends on speed, temperature, and load direction, and because friction in the reducer is not known precisely. This is poor for accurate force control.
- **From windup**: with a motor encoder and an output encoder, $\hat{T}_{out} \approx k_t\left(\theta_m/N - \theta_o\right)$, which uses the reducer as a torque sensor. For harmonic reducers, this needs the nonlinear three-slope model and hysteresis compensation, and it degrades at low torque. [Inference: achievable accuracy depends on encoder resolution, calibration, and temperature.]
- **Dedicated torque sensor**: a strain-gauge sensor at the output flange gives better force-control accuracy at the cost of added length, mass, and cost.

#### Compensation Techniques

- **Planetary**: backlash can cause limit cycles with integral action, so use dual encoders, anti-backlash preload (for example, split gears or dual motors), or reduce integral gain near zero velocity.
- **Harmonic**: compensate the nonlinear stiffness, hysteresis, and periodic kinematic error with look-up tables or feedforward, and avoid exciting the resonance.
- **Cycloidal**: friction is usually well modeled by Coulomb plus viscous terms, and feedforward friction compensation improves low-speed tracking.
- **All types**: friction, efficiency, and stiffness change with temperature, so warm-up behavior should be characterized.

#### Mechanical and Environmental Integration

- **Hollow bore**: lets cables, air lines, or vacuum tubing pass through the joint, which is a significant packaging advantage for rotary tool heads and wrist roll joints.
- **Output bearing**: if the reducer lacks an integrated bearing, add a separate one rated for the tool's moment and axial loads.
- **Brakes and holding**: because a back-drivable reducer will not hold a load at power loss, a motor-side brake is often added. Size it against the static load torque divided by the ratio, taking the reducer efficiency into account.
- **Lubrication and sealing**: grease or oil type, fill amount, and seals must suit speed, temperature, and cleanliness requirements. Food, medical, and cleanroom environments may require specific lubricants and sealed housings.
- **Thermal**: heat from the reducer adds to the motor heat, which affects the tool temperature and accuracy. Check the housing temperature at the duty cycle.
- **Safety**: for collaborative applications, the torque limiting and safe-stop functions of the joint must be evaluated under relevant standards, for example ISO 10218 and ISO/TS 15066 for robot systems and ISO 13849-1 for safety-related control performance. The reducer's own momentary-torque limit is a mechanical rating, not a safety function.
- **Overload protection**: torque-limiting couplings, shear pins, or electronic torque limits can protect the reducer against collision torques above the momentary limit.

### Lubrication, Maintenance, and Failure Modes

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Increasing backlash (planetary) | Tooth wear, bearing wear, lubricant degradation | Replace worn parts, restore lubrication, reduce overload events |
| Loss of position accuracy after a collision (harmonic) | Ratcheting (tooth skip) or flexspline damage | Replace the unit, add torque limiting, check collision logic |
| Flexspline cracking | Fatigue from overload, misalignment, or contaminated lubricant | Correct alignment, verify torque limits, replace flexspline set |
| Increased running torque and heat | Insufficient or degraded lubricant, overfill, or contamination | Follow lubrication interval and quantity, check seals |
| Noise or vibration (planetary) | Uneven load sharing, bearing wear, resonance | Check alignment, preload, and operating speed range |
| Low-frequency ripple in velocity (harmonic) | Kinematic error, wave-generator runout | Use feedforward compensation or change operating speed |
| Rough motion or pitting (cycloidal) | Pin or roller wear, crank bearing wear, contaminated lubricant | Replace pins and bearings, service per manufacturer schedule |
| Fretting at the output when making small repeated moves | Lubricant starvation in the same contact zones | Add occasional larger-amplitude motions, check lubricant |
| Resonance or poor tracking | Control bandwidth near $f_{res}$, soft joint | Add notch filters, use dual-encoder control, select a stiffer reducer |
| Tool drops when power is removed | No brake or counterbalance | Add a brake or mechanical hold |

Catalog L10 life ratings commonly span several thousand to tens of thousands of hours, depending on type, size, and the load profile used in the rating [Inference]. Compare them only on a consistent basis.

**Conclusion**

Planetary, harmonic, and cycloidal reducers all multiply motor torque and reduce reflected load inertia, but they differ in the properties that matter most to an end-effector joint. Planetary reducers are the economical, efficient, high-speed choice, with backlash as the main compromise. Harmonic reducers provide the highest ratio and torque density in the smallest, lightest package, at the expense of nonlinear compliance, variable efficiency, and limited shock tolerance. Cycloidal reducers provide high stiffness, low backlash, and high overload capacity, at the expense of mass and cost. A sound selection starts from the load cycle, checks average, peak, and momentary torque against ratings, verifies accuracy and resonance against the control requirements, and then confirms bearing, thermal, and environmental fit. Control design should account for the reducer's real behavior, using dual encoders and compensation where accuracy or force quality matters.

**Related Topics**

- Direct-drive and quasi-direct-drive joints for end-effectors
- Voice coil and linear motor actuators
- Series elastic and variable-stiffness actuators
- Torque sensing in robot joints and flange-mounted force/torque sensors
- Cross-roller and output bearings for rotary tool heads
- Motor sizing, frameless motors, and integrated joint modules
- Brakes, torque limiters, and overload protection for tooling
- Servo drive tuning, notch filters, and resonance suppression
- Friction, hysteresis, and kinematic-error compensation
- Lubricants, sealing, and thermal management for geared actuators
- Cable and fluid routing through hollow-shaft joints
- Functional safety for collaborative end-effectors