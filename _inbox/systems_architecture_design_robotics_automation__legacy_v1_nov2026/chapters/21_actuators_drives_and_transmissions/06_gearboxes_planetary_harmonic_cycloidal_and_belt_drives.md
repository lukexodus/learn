## Gearboxes: Planetary, Harmonic, Cycloidal and Belt Drives


Gearboxes and transmissions convert the high-speed, low-torque output of an electric motor into the low-speed, high-torque motion that robot joints and automation axes need. In Systems Architecture & Design for Robotics & Automation, the choice of transmission determines joint stiffness, backlash, backdrivability, efficiency, payload capacity, mass, cost, and the achievable control bandwidth of the whole axis. This reference covers four widely used families: planetary gearheads, harmonic (strain wave) drives, cycloidal drives, and belt drives.

### 1. Fundamentals of Speed Reduction

**Key Points**

- A transmission with reduction ratio $N$ (also written $i$ or $G$) scales speed down and torque up:

$$\omega_{out} = \frac{\omega_{in}}{N}, \qquad \tau_{out} = \eta \, N \, \tau_{in}$$

where $\eta$ is the mechanical efficiency (0 to 1).

- Reflected inertia: the motor-side rotor inertia $J_m$ appears at the output multiplied by $N^2$. The total inertia seen by the motor is:

$$J_{reflected} = J_m + \frac{J_{load}}{N^2}$$

Reflected load inertia shrinks with $N^2$, which is why high ratios make a joint easier to control against a varying load, but also make the joint harder to backdrive, since the reflected motor inertia at the output is $N^2 J_m$.

- Inertia matching: for best acceleration of a load, the optimal ratio for a given motor is $N_{opt} = \sqrt{J_{load}/J_m}$ (ignoring friction and torque-speed limits).
- Backlash is angular play between meshing members, usually quoted in arcminutes (1 arcmin = 1/60 degree). It degrades positioning accuracy, causes limit cycles in feedback loops, and limits achievable bandwidth.
- Torsional stiffness is torque per unit angular deflection, usually in Nm/arcmin or Nm/rad. Low stiffness lowers the first resonant frequency of the joint: $f_n = \frac{1}{2\pi}\sqrt{k/J}$.
- Backdrivability describes how easily the output can drive the input. It matters for collaborative robots, force control, and legged robots, where low-impedance joints are required.
- Hysteresis and lost motion are related to backlash but include elastic windup, which appears even in zero-backlash designs.

**Comparison of the Four Families (typical ranges; vary by manufacturer and size)**

| Property | Planetary | Harmonic (Strain Wave) | Cycloidal | Belt Drive |
| --- | --- | --- | --- | --- |
| Single-stage ratio | 3:1 to 10:1 | 30:1 to 320:1 | 6:1 to 120:1 | 1:1 to ~10:1 |
| Backlash | 1 to 15 arcmin (precision grades under ~3) | Near zero (typically under 1 arcmin) | Low (typically 0.5 to 2 arcmin) | Near zero for synchronous belts, but compliant |
| Torsional stiffness | High | Moderate (nonlinear, softer at low torque) | Very high | Low (belt stretch and tooth deformation) |
| Efficiency | 90 to 98% per stage | 60 to 85% | 80 to 95% | 94 to 98% |
| Backdrivability | Good at low ratios | Poor | Moderate to poor at high ratios | Excellent |
| Shock load tolerance | Good | Limited (flexspline fatigue) | Excellent | Moderate (slip or tooth skip risk) |
| Torque density | Moderate | High | High | Low |
| Relative cost | Low to moderate | High | Moderate to high | Low |

[Inference] The values above are representative orders of magnitude; actual figures depend on vendor, frame size, preload, and lubrication, and should be verified on datasheets.

### 2. Planetary Gearboxes

**Principle of Operation**

A planetary (epicyclic) gearset has a central sun gear, several planet gears mounted on a rotating carrier, and an outer ring (annulus) gear. Load is shared across multiple planets (typically 3 to 5), which gives high torque density and a coaxial input and output.

For a simple planetary set with sun teeth $Z_s$, ring teeth $Z_r$, and planet teeth $Z_p$, the geometry requires $Z_r = Z_s + 2Z_p$. The Willis (tabular) equation relates the angular velocities:

$$\omega_s Z_s + \omega_r Z_r = \omega_c (Z_s + Z_r)$$

Common configurations (one member fixed, one input, one output):

| Fixed | Input | Output | Ratio |
| --- | --- | --- | --- |
| Ring | Sun | Carrier | $1 + Z_r/Z_s$ |
| Sun | Ring | Carrier | $1 + Z_s/Z_r$ |
| Carrier | Sun | Ring | $-Z_r/Z_s$ (reversing) |

The ring-fixed, sun-input, carrier-output arrangement is the standard robotic gearhead.

```mermaid
flowchart LR
    M[Motor shaft] --> S[Sun gear]
    S --> P[Planet gears on carrier]
    R[Fixed ring gear] --- P
    P --> C[Carrier]
    C --> O[Output flange]
```

**Design Considerations**

- Stage cascading: a single stage is limited to roughly 3:1 to 10:1 because the sun gear must remain large enough to mesh with the planets. Higher ratios are obtained by stacking stages, so a 2-stage unit gives roughly 15:1 to 100:1, with the total ratio equal to the product of stage ratios and the efficiency equal to the product of stage efficiencies.
- Backlash classes: standard grades run about 8 to 15 arcmin, precision grades about 1 to 5 arcmin. Backlash is reduced by tighter tolerances, helical gearing with preload, or split-gear anti-backlash designs.
- Load sharing: manufacturing errors cause unequal planet loading. Floating sun gears or floating carriers improve load equalization.
- Gear type: spur planets are cheaper, while helical planets are quieter and have higher load capacity but generate axial thrust that bearings must handle.
- Output bearing: robot joints often need integrated cross-roller or angular-contact bearings that handle radial, axial, and moment loads without an external bearing stack.
- Lubrication: grease is typical for sealed units, with oil bath for high-power industrial gearboxes. Thermal limits constrain continuous torque.

**Example: Selecting a Planetary Reducer for a Mobile Robot Drive Axle**

Given: wheel torque requirement of 20 Nm continuous at 60 RPM, motor rated 0.3 Nm continuous at 4000 RPM, and an efficiency of 0.92.

1. Required ratio from speed: $N = 4000/60 \approx 66.7$.
2. Required motor torque: $\tau_m = \dfrac{20}{N \cdot 0.92} = \dfrac{20}{66.7 \times 0.92} \approx 0.326$ Nm. This slightly exceeds the 0.3 Nm rating.
3. Options: use a ratio near 75:1 (two stages, for example 5:1 x 15:1 or 8:1 x 9:1), or choose a larger motor. At $N = 75$, motor speed becomes 4500 RPM (check the motor limit) and motor torque becomes about 0.29 Nm, which is within the rating.

**Output**

A two-stage planetary of ratio about 75:1, with the continuous output torque rating of the gearbox exceeding 20 Nm and the peak torque rating exceeding the stall or acceleration torque with margin.

**Strengths and Weaknesses**

- Strengths: coaxial layout, good efficiency, high torque density per cost, mature supply chain, good backdrivability at low ratios, moderate backlash options.
- Weaknesses: limited ratio per stage, backlash not as low as strain wave or cycloidal designs, noise at high speed, stage stacking adds length.

### 3. Harmonic (Strain Wave) Drives

**Principle of Operation**

A harmonic drive has three components: a wave generator (an elliptical cam with a thin-walled bearing), a flexspline (a thin, flexible cup with external teeth), and a circular spline (a rigid ring with internal teeth). The elliptical wave generator deforms the flexspline so that its teeth engage the circular spline at two diametrically opposite zones. As the wave generator rotates, the engagement zones travel around the circumference.

The flexspline has fewer teeth than the circular spline, typically by 2 (one per engagement zone): $Z_c = Z_f + 2$. With the circular spline fixed, the wave generator as input, and the flexspline as output, the ratio is:

$$N = -\frac{Z_f}{Z_c - Z_f}$$

The negative sign indicates that the output rotates opposite to the input. For example, with $Z_f = 200$ and $Z_c = 202$, $N = -100$.

Alternative configurations: fixing the flexspline and taking output from the circular spline gives a positive ratio $N = Z_c / (Z_c - Z_f)$, and the wave generator can also be output for speed-increasing use.

```mermaid
flowchart LR
    WG[Wave generator - elliptical cam] -->|deforms| FS[Flexspline - thin cup]
    FS -->|engages at two zones| CS[Circular spline - rigid ring]
    CS -.fixed.-> G[Housing]
    FS --> OUT[Output]
    MOTOR[Motor] --> WG
```

**Key Points**

- Many teeth are engaged simultaneously (commonly around 10 to 30% of the teeth), which averages manufacturing errors and yields very low effective backlash and high positional accuracy.
- Compact and lightweight for the achievable ratio, which is why harmonic drives are common in robot arm wrist joints, collaborative robot joints, satellites, and surgical robots.
- Torsional stiffness is nonlinear: soft at low torque (the "soft windup" region), then stiffening as load rises. Control designs often model this with a piecewise or cubic stiffness curve.
- Efficiency depends strongly on load, speed, temperature, and ratio, and is poor at light load and low temperature.
- Kinematic error and torque ripple: the elliptical deformation causes a periodic transmission error at twice the wave generator frequency (a "2x" component), which can excite vibration. [Inference] Magnitude depends on model and manufacturing quality, and should be checked in vendor data.
- Fatigue: the flexspline undergoes cyclic bending and is the life-limiting component. Rated torque tables include limits for repeated peak torque, momentary peak torque, and average torque, and all three must be checked.
- Poor backdrivability at high ratios, so the joint behaves as a nearly rigid, non-backdrivable actuator, which complicates force control and impact safety unless a torque sensor is added.

**Design and Integration Notes**

- Component sets (wave generator, flexspline, circular spline) suit direct integration into a robot joint housing, saving mass and space, but require tight tolerances on housing concentricity and mounting.
- Unit-type packages include a housing with output bearing, which simplifies assembly.
- Hollow-shaft versions pass cables through the joint, which is important for multi-axis arms.
- Lubrication is critical, since the wave generator bearing and tooth contact are sensitive to grease selection and fill quantity.
- Avoid overloading during collisions: add torque limiting, series elastic elements, or clutches where unexpected impacts are likely.

**Example: Joint Stiffness and First Resonance**

Given: a joint with torsional stiffness $k = 5 \times 10^4$ Nm/rad at the operating point, and a load inertia $J = 0.5$ kg·m².

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{J}} = \frac{1}{2\pi}\sqrt{\frac{5 \times 10^4}{0.5}} = \frac{1}{2\pi}\sqrt{10^5} \approx 50.3 \text{ Hz}$$

**Conclusion**: the position loop bandwidth should be kept well below about 50 Hz (a common rule of thumb is one-third to one-fifth of the resonance), or a notch filter or active vibration damping should be added.

### 4. Cycloidal Drives

**Principle of Operation**

A cycloidal drive uses an eccentric input shaft that drives one or two cycloidal discs. The discs have lobed (epitrochoidal) profiles that mesh with stationary ring pins (rollers) arranged around a housing. Because the disc has one fewer lobe than there are ring pins, each full input revolution advances the disc by one lobe in the opposite direction, which gives a large reduction in one stage. The disc's slow rotation is then extracted by output pins or rollers that pass through holes in the disc and connect to the output flange, cancelling out the eccentric wobble.

With $N_p$ ring pins and $N_p - 1$ disc lobes, the ratio is:

$$N = -(N_p - 1)$$

For example, 40 ring pins and 39 lobes give a ratio of $-39$.

Two discs are normally mounted 180 degrees out of phase to cancel the dynamic imbalance caused by the eccentric motion.

```mermaid
flowchart LR
    IN[Input shaft] --> E[Eccentric cam]
    E --> D1[Cycloidal disc A]
    E --> D2[Cycloidal disc B - 180 deg offset]
    RP[Fixed ring pins in housing] --- D1
    RP --- D2
    D1 --> OP[Output pins / rollers]
    D2 --> OP
    OP --> OUT[Output flange]
```

**Key Points**

- Rolling contact (pins and lobes) rather than sliding contact gives high efficiency, high shock-load tolerance (often quoted at several times rated torque for momentary peaks), and long life.
- High torsional stiffness and low lost motion, because a large fraction of the ring pins is in contact at once.
- Backlash is low, and is set by manufacturing precision of the disc profile, pin tolerances, and preload.
- Compared with a harmonic drive, a cycloidal drive is typically heavier and larger for the same ratio but is far more robust to overload and shock, and generally has a higher stiffness at low torque.
- Compared with a planetary, it achieves a much higher ratio in a single stage with low backlash.
- Torque ripple is moderate and depends on lobe count and profile quality.
- Output side: the pin-and-hole mechanism removes eccentric motion, but the pin/hole clearance and bearing selection influence backlash and noise.

**Design Considerations**

- Disc profile quality (grinding accuracy, profile modification for lubrication and manufacturing tolerance) strongly affects noise, efficiency, and life.
- Bearing loads are significant because eccentric forces reach the input and output bearings, and many commercial units integrate heavy-duty bearings to resist these loads and external moments.
- Efficiency is generally good (often above 85%) but falls at low speed or low load because of friction and seal drag.
- Applications: heavy industrial robot axes (base, shoulder, elbow), positioners, machine tool rotary tables, and legged-robot joints requiring shock tolerance.
- [Inference] Newer hollow or flat "pancake" cycloidal designs, including many open-source or low-cost actuator designs for legged robots, trade some precision for lower cost and compactness, and quality varies widely.

**Example: Comparing a Harmonic and Cycloidal Option for a Robot Shoulder Joint**

Requirement: 100:1 ratio, peak torque 300 Nm during emergency stops, with occasional external collisions.

- Harmonic: compact and light with near-zero backlash, but the collision and stop peaks must stay within the repeated and momentary peak torque limits of the flexspline, which can force a larger frame size.
- Cycloidal: heavier, but handles the shock without exceeding limits at a smaller safety margin, and has high stiffness for a higher control bandwidth.

**Conclusion**: choose harmonic when mass and size dominate and loads are well controlled, and cycloidal when shock tolerance and stiffness dominate.

### 5. Belt Drives

**Principle of Operation**

A belt drive transmits power through a flexible band wrapped around two or more pulleys. For robotics and automation, the main types are synchronous (toothed) belts, flat belts, and V-belts (rare in precision work), plus steel or composite tendon-like belts for specialized actuators.

For two pulleys with pitch diameters $d_1$ (input) and $d_2$ (output), or tooth counts $z_1$ and $z_2$:

$$N = \frac{d_2}{d_1} = \frac{z_2}{z_1}$$

Belt length and center distance relate through geometry. For an open belt drive, an approximate belt length is:

$$L \approx 2C + \frac{\pi}{2}(d_1 + d_2) + \frac{(d_2 - d_1)^2}{4C}$$

where $C$ is the center distance.

**Key Points**

- Synchronous belts (HTD, GT2, GT3, STD, and similar tooth profiles) engage like gears, so there is no slip in normal operation and the ratio is exact. Flat and V-belts rely on friction and can slip.
- Belts are efficient (commonly 94 to 98%), quiet, lightweight, need no lubrication, and tolerate misalignment better than gears.
- Low backlash is possible with a properly tensioned belt and tooth profile (for example, modern curvilinear profiles), but belts are compliant, so torsional stiffness is low compared with gear-based reducers.
- Belt compliance: stiffness depends on tensile cord material (fiberglass, aramid, steel) and free span length, and is approximated by $k_{belt} = \frac{E A}{L_{span}}$ where $E A$ is the tensile modulus times cross-section of the tensile cords. Longer spans are softer.
- Belt drives are naturally backdrivable and are widely used for cable-friendly, low-impedance actuators in cobots and exoskeletons.
- Typical use: linear axes (belt-driven gantries, 3D printers, pick-and-place), final-stage ratio increase after a gearbox, motor offset mounting, and transmitting power to joints away from the motor to reduce moving mass.
- Tension control: too little tension causes tooth jump and backlash, too much shortens belt and bearing life. Use tensioners, adjustable centers, or idlers.
- Limitations: low torque density for the volume, dimensional drift from wear, stretch, and temperature, plus possible resonance of the free span ("belt flutter") that can induce vibration.

**Example: Belt-Driven Linear Axis Sizing**

Given: a gantry carriage of 5 kg moving horizontally, peak acceleration 5 m/s², GT2 belt with a 20-tooth pulley (2 mm pitch).

1. Pulley pitch circumference: $20 \times 2 \text{ mm} = 40 \text{ mm}$, so pitch radius $r = 40/(2\pi) \approx 6.37$ mm.
2. Peak belt force (ignoring friction): $F = m a = 5 \times 5 = 25$ N.
3. Peak pulley torque: $\tau = F r = 25 \times 0.00637 \approx 0.159$ Nm.
4. Add friction and efficiency margin (for example, 20%), giving about 0.19 Nm at the pulley. A motor with a direct-drive pulley must provide this peak, or an additional reducer can be inserted.

**Output**

A motor of at least about 0.2 Nm peak torque, a belt with working tension rating comfortably above 25 N (checked against the manufacturer's rating tables), and a first-pass belt-span stiffness check against the required control bandwidth.

### 6. Selection Guidelines

**Key Points**

- Step 1: derive the load profile (speed, torque, duty cycle) and compute RMS torque and average speed over the cycle.
- Step 2: check peak torque (acceleration, collision, emergency stop) against the peak ratings.
- Step 3: choose the ratio, considering motor speed limits and inertia matching.
- Step 4: confirm accuracy needs (backlash, lost motion, positioning repeatability) and stiffness needs (bandwidth, resonance).
- Step 5: check size, mass, hollow-shaft needs, backdrivability, thermal behavior, and cost.

Rough decision matrix:

| Priority | Suggested Option |
| --- | --- |
| Lowest cost, moderate accuracy, high speed | Planetary |
| Lowest mass and size, high precision, moderate shock | Harmonic |
| Highest stiffness, shock loads, heavy axes | Cycloidal |
| Low impedance, long travel, offset motor mounting | Belt |
| Backdrivable proprioceptive actuators (legged robots) | Low-ratio planetary (roughly 6:1 to 10:1) |

[Inference] Many practical designs combine types, for example a planetary stage followed by a belt stage, or a belt stage in front of a harmonic drive, to balance cost, size, and compliance.

### 7. Common Pitfalls

- Ignoring backlash and compliance in the controller model, leading to limit cycles or instability.
- Selecting by nominal rated torque alone and overlooking peak, repeated-peak, and momentary-peak limits.
- Neglecting reflected inertia and the effect of the $N^2$ factor on backdrivability.
- Under-estimating thermal limits during continuous duty (especially for harmonic drives at low efficiency).
- Poor housing concentricity or mounting tolerance for harmonic component sets.
- Over-tensioning belts or ignoring belt stretch over lifetime.
- Behavior, ratings, and life estimates vary with manufacturer, lubrication, temperature, and operating conditions, so always confirm with datasheets and, where possible, bench testing.

### 8. Integration into the Joint Architecture

A complete joint actuator typically combines a motor (often a frameless brushless motor), a reducer, an output bearing, encoders, and a brake. Encoder placement affects control:

- Motor-side encoder only: precise motor position, but gearbox compliance, backlash, and hysteresis are invisible to the controller.
- Output-side encoder as well (dual-encoder): the controller can compensate for deflection and lost motion, and can damp resonances using the difference between motor and load position.
- Joint torque sensing (strain gauge or elastic element): enables impedance and force control, which is important for human-robot collaboration.

```mermaid
flowchart LR
    CTRL[Joint controller] --> DRV[Motor drive]
    DRV --> MOT[Motor]
    MOT --> RED[Reducer: planetary / harmonic / cycloidal / belt]
    RED --> LOAD[Load]
    ENC1[Motor encoder] --> CTRL
    MOT --- ENC1
    ENC2[Output encoder] --> CTRL
    LOAD --- ENC2
    TS[Torque sensor] --> CTRL
    RED --- TS
```

**Related Topics**

- Backlash modeling and compensation in servo control
- Series elastic actuators and variable stiffness actuators
- Quasi-direct-drive and proprioceptive actuator design
- Torque ripple and transmission error analysis
- Gear tooth contact mechanics and lubrication (Hertzian stress, EHL)
- Thermal modeling of motor-gearbox assemblies
- Ball screws, lead screws, and rack-and-pinion linear transmissions
- Cable-driven and tendon transmissions
- Gearbox failure modes, condition monitoring, and predictive maintenance
- Joint-level system identification and resonance suppression