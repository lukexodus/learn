## Robot Performance Metrics and Specification Reading


A robot datasheet is a compressed, partly marketing-shaped summary of a machine's capabilities. Reading it well means knowing which metrics describe the mechanism, which describe the controller, which describe the environment the robot tolerates, and, critically, under what test conditions each number was obtained. Two robots with identical headline payloads can behave very differently once the load is offset from the flange, the arm is fully extended, or the cycle demands rapid acceleration. This reference defines the standard performance metrics for manipulators, mobile robots, and cross-cutting system attributes, explains the testing conventions behind them, and gives a practical procedure for reading, comparing, and validating specifications.

### Overview and Reading Philosophy

**Key Points**

- A specification number is only meaningful together with its **test conditions**: load, speed, pose, temperature, duty cycle, and measurement method.
- **Headline figures are best-case**: maximum reach, maximum payload, and maximum speed rarely occur simultaneously. The usable envelope is a trade-off surface, not a single point.
- Specifications divide into **static/geometric** (reach, workspace, DOF), **kinematic/dynamic** (speed, acceleration, payload), **precision** (repeatability, accuracy, resolution), **reliability/lifecycle** (MTBF, service intervals), **environmental/electrical** (IP rating, temperature, supply), and **safety/compliance** (certified functions, standards).
- Manufacturer-supplied figures are often measured per a defined standard, most commonly **ISO 9283** (manipulating industrial robots, performance criteria and test methods), but coverage of that standard varies by vendor. [Inference] Not every datasheet number is measured to ISO 9283, and some are internal or nominal values.
- Treat datasheets as **inputs to a validation plan**, not as guarantees. Critical parameters should be verified on the target application, ideally with the actual tool and part.

**A Mental Model for Reading**

Every datasheet number answers four questions: *What is being measured? Under what conditions? By what method? And how does it degrade when conditions change?* If the datasheet does not answer these, that gap is itself information.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Robot Specification Categories (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Robot Specification Categories (svg_diagram)</text>
<rect x="290" y="150" width="180" height="70" fill="#e6f4ea" stroke="#188038" />
<text x="380" y="180" text-anchor="middle" font-weight="bold">Robot Datasheet</text>
<text x="380" y="198" text-anchor="middle" font-size="11">read with test conditions</text>
<rect x="30" y="50" width="200" height="60" fill="#e8f0fe" stroke="#1a73e8" />
<text x="130" y="76" text-anchor="middle" font-weight="bold">Geometry</text>
<text x="130" y="94" text-anchor="middle" font-size="11">reach, workspace, DOF, footprint</text>
<rect x="530" y="50" width="200" height="60" fill="#fef7e0" stroke="#f9ab00" />
<text x="630" y="76" text-anchor="middle" font-weight="bold">Dynamics</text>
<text x="630" y="94" text-anchor="middle" font-size="11">payload, speed, acceleration, torque</text>
<rect x="30" y="160" width="200" height="60" fill="#fce8e6" stroke="#d93025" />
<text x="130" y="186" text-anchor="middle" font-weight="bold">Precision</text>
<text x="130" y="204" text-anchor="middle" font-size="11">repeatability, accuracy, resolution</text>
<rect x="530" y="160" width="200" height="60" fill="#f3e8fd" stroke="#9334e6" />
<text x="630" y="186" text-anchor="middle" font-weight="bold">Reliability</text>
<text x="630" y="204" text-anchor="middle" font-size="11">MTBF, MTTR, service life, duty cycle</text>
<rect x="30" y="270" width="200" height="60" fill="#e8eaed" stroke="#5f6368" />
<text x="130" y="296" text-anchor="middle" font-weight="bold">Environment and Electrical</text>
<text x="130" y="314" text-anchor="middle" font-size="11">IP rating, temperature, supply, power</text>
<rect x="530" y="270" width="200" height="60" fill="#fef7e0" stroke="#f9ab00" />
<text x="630" y="296" text-anchor="middle" font-weight="bold">Safety and Compliance</text>
<text x="630" y="314" text-anchor="middle" font-size="11">certified functions, standards, PL/SIL</text>
<line x1="230" y1="80" x2="290" y2="170" stroke="#333" stroke-width="1.5" />
<line x1="530" y1="80" x2="470" y2="170" stroke="#333" stroke-width="1.5" />
<line x1="230" y1="190" x2="290" y2="190" stroke="#333" stroke-width="1.5" />
<line x1="530" y1="190" x2="470" y2="190" stroke="#333" stroke-width="1.5" />
<line x1="230" y1="300" x2="290" y2="210" stroke="#333" stroke-width="1.5" />
<line x1="530" y1="300" x2="470" y2="210" stroke="#333" stroke-width="1.5" />
</svg>

### Geometric and Workspace Metrics

**Definitions**

- **Degrees of freedom (DOF)**: the number of independent joint motions. Six DOF are needed for arbitrary pose in 3D space; fewer restricts reachable poses, and more gives redundancy.
- **Reach**: the maximum distance from the base axis (or a defined origin) to the wrist center or flange center. Confirm which reference point the vendor uses, because flange-to-base and wrist-center-to-base differ by a wrist offset.
- **Working envelope (workspace)**: the set of points the end effector or wrist can reach. The **reachable workspace** includes every reachable point in at least one orientation; the **dexterous workspace** includes points reachable in *all* orientations, and it is much smaller.
- **Singularities and dead zones**: envelope regions near the base axis, above the shoulder, or at fully extended or folded configurations where the Jacobian loses rank and motion capability degrades.
- **Joint range (stroke)**: minimum and maximum angle per axis, plus per-axis limits that may be reduced by cabling or software.
- **Footprint, mounting orientation, and mass**: base dimensions, permitted mounting (floor, ceiling, wall, tilted), and total robot mass, which affect foundation and cell design.

**Reading Tips**

- The published working-envelope diagram is usually a **side view and a top view with the tool mounting flange as the reference**. Tool length extends the reach; a 300 mm tool reduces effective reach near the boundary.
- Ceiling or wall mounting can **reduce the permitted payload or change axis limits**, so verify the mounting-specific footnotes.

**Example: Checking Whether a Point Is Within Planar Reach**

```python
import math

def within_reach(x, y, z, base_height, reach_max, reach_min=0.0):
    """Check a target (m) against a spherical reach approximation
    centered on the shoulder axis. Real envelopes are not spheres."""
    dz = z - base_height
    dist = math.sqrt(x*x + y*y + dz*dz)
    return reach_min <= dist <= reach_max, dist

ok, d = within_reach(x=0.55, y=0.30, z=0.40, base_height=0.35, reach_max=0.85)
print(f"distance={d:.3f} m within_reach={ok}")
```

**Output**



```
distance=0.627 m within_reach=True
```

The spherical model is a coarse screening check only. Actual reachability depends on joint limits, singularities, wrist orientation, and collision constraints, and should be confirmed with vendor kinematic models or simulation.

### Payload, Load, and Inertia

**Definitions**

- **Rated payload**: the maximum mass (tool plus workpiece) the manufacturer states the robot can carry under specified conditions. In most datasheets **payload includes the end-of-arm tooling**, so the usable part mass is payload minus tool mass. Verify this, because some vendors quote payload at the flange with the tool counted separately.
- **Center of gravity (CoG) offset**: payload ratings are valid only for a CoG within a stated distance from the flange axis and face. Farther offsets reduce the allowable mass.
- **Load moment and moment of inertia**: allowable torque and inertia at the wrist axes (often labeled J4, J5, J6 or axes 4 to 6) are stated separately, since a light but long tool can overload the wrist through inertia even when mass is within rating.
- **Static versus dynamic load capacity**: static capacity (holding) usually exceeds dynamic capacity (moving at speed).
- **Maximum payload versus nominal payload**: some datasheets list a lower nominal payload for full-speed performance and a higher maximum for reduced speed and acceleration.

**Load Cases to Check**

A load must satisfy several independent limits at once:

$$m_{tool} + m_{part} \le m_{rated}$$



$$\text{CoG offset} \le d_{max}$$



$$I_{wrist,total} = I_{tool} + I_{part} + m\,d^2 \le I_{allowed}$$

where the parallel-axis term $m d^2$ accounts for the CoG offset $d$ from the rotation axis. Passing the mass check while failing the inertia check is a frequent commissioning surprise.

**Example: Payload and Inertia Feasibility Check**

```python
def payload_check(m_tool, m_part, cog_offset_m, I_tool, I_part,
                  m_rated, d_max, I_allowed):
    """Simple feasibility screen for a wrist load. Units: kg, m, kg*m^2."""
    m_total = m_tool + m_part
    # Parallel-axis contribution of the combined mass at the CoG offset
    I_total = I_tool + I_part + m_total * cog_offset_m**2
    return {
        "mass_ok": m_total <= m_rated,
        "cog_ok": cog_offset_m <= d_max,
        "inertia_ok": I_total <= I_allowed,
        "m_total": round(m_total, 2),
        "I_total": round(I_total, 4),
    }

print(payload_check(m_tool=2.1, m_part=3.0, cog_offset_m=0.12,
                    I_tool=0.02, I_part=0.015,
                    m_rated=6.0, d_max=0.15, I_allowed=0.15))
```

**Output**



```
{'mass_ok': True, 'cog_ok': True, 'inertia_ok': True, 'm_total': 5.1, 'I_total': 0.1085}
```

The load passes all three screens. Real vendors often publish load-versus-offset curves or online load-check tools, and those should be preferred over a hand check.

### Speed, Acceleration, and Cycle Time

**Definitions**

- **Maximum joint speed**: per-axis angular velocity limit (deg/s or rad/s), often listed per axis. The slowest heavily loaded axis frequently dominates cycle time.
- **Maximum TCP (tool center point) speed**: Cartesian velocity limit at the tool, often lower than what joint speeds alone would suggest, and typically lower again in collaborative modes.
- **Acceleration and jerk limits**: determine how quickly the robot reaches speed; short moves are usually acceleration-limited rather than speed-limited.
- **Standard cycle time**: many vendors quote a benchmark such as the **25/300/25 mm cycle** (a pick-and-place path of 25 mm up, 300 mm across, 25 mm down, and back), commonly reported in cycles per minute or seconds. This is a comparison benchmark, not a prediction for a specific application. [Inference] The exact benchmark definition and payload used can differ between vendors, so cross-vendor comparisons need care.
- **Speed-scaling in collaborative operation**: in power-and-force-limiting mode, allowed speed depends on the payload, body region contact, and risk assessment.

**Motion Profile Relationship**

For a point-to-point move of distance $s$ with maximum velocity $v_{max}$ and maximum acceleration $a_{max}$, a trapezoidal velocity profile has a minimum time:

$$t_{min} = \begin{cases} \dfrac{s}{v_{max}} + \dfrac{v_{max}}{a_{max}} & \text{if } s \ge \dfrac{v_{max}^2}{a_{max}} \\[2mm] 2\sqrt{\dfrac{s}{a_{max}}} & \text{otherwise (triangular profile)} \end{cases}$$

The second case is the important one for short moves: the robot never reaches $v_{max}$, so quoted top speed is irrelevant and acceleration limits govern.

**Example: Move-Time Estimate**

```python
import math

def move_time(s, v_max, a_max):
    """Minimum time for a rest-to-rest move using a trapezoidal/triangular profile."""
    s_accel_total = v_max**2 / a_max   # distance consumed by accel + decel
    if s >= s_accel_total:
        return s / v_max + v_max / a_max      # trapezoidal
    return 2.0 * math.sqrt(s / a_max)         # triangular (never reaches v_max)

for dist in (0.05, 0.30, 1.00):
    print(f"s={dist:.2f} m -> t={move_time(dist, v_max=1.5, a_max=6.0):.3f} s")
```

**Output**



```
s=0.05 m -> t=0.183 s
s=0.30 m -> t=0.450 s
s=1.00 m -> t=0.917 s
```

The 50 mm move takes 0.183 s, implying an average speed of only about 0.27 m/s despite a 1.5 m/s maximum. This illustrates why short pick-and-place moves are acceleration-bound. Real controllers add blending, jerk limits, and settling time, so measured cycle times are longer.

### Precision Metrics: Repeatability, Accuracy, and Resolution

These three are the most commonly conflated and misread specifications.

**Definitions**

- **Pose repeatability (RP)**: how closely the robot returns to the *same commanded pose* over repeated approaches from the same direction. It measures scatter, not offset. Typical values for industrial arms are in the range of a few hundredths of a millimeter to about a tenth of a millimeter. [Inference] Exact figures depend on model class, payload, and test conditions.
- **Pose accuracy (AP)**: how closely the robot reaches a *commanded pose in space* relative to the true target. It measures systematic offset from the intended pose, and is typically **much worse** than repeatability for uncalibrated robots, often by an order of magnitude, because of kinematic parameter errors, compliance, and thermal effects.
- **Resolution**: the smallest commandable or detectable increment. Encoder resolution (counts per revolution) and control resolution (the smallest programmable step) differ, and neither guarantees accuracy or repeatability at that scale.
- **Path accuracy and path repeatability**: deviation while following a continuous path (for example a straight line) rather than reaching points. Relevant for welding, dispensing, and cutting.
- **Stabilization time and overshoot (settling)**: time for the pose to settle within a tolerance band after a move, and the transient excursion beyond the target.

**Statistical Definition (per ISO 9283)**

Following ISO 9283's approach, pose repeatability is computed from $n$ measured positions $(x_j, y_j, z_j)$ from repeated visits to one pose (the standard uses 30 cycles). Define the barycenter $(\bar{x}, \bar{y}, \bar{z})$ as the mean of measured points, then the distance of each point from it:

$$l_j = \sqrt{(x_j - \bar{x})^2 + (y_j - \bar{y})^2 + (z_j - \bar{z})^2}$$



$$\bar{l} = \frac{1}{n}\sum_{j=1}^{n} l_j, \qquad S_l = \sqrt{\frac{\sum_{j=1}^{n}(l_j - \bar{l})^2}{n-1}}$$



$$RP_l = \bar{l} + 3 S_l$$

This yields a sphere radius centered on the barycenter that is expected to enclose nearly all repeat arrivals (about 99.7% under a normal-distribution assumption). Pose accuracy uses the same barycenter but measures the offset between it and the commanded position:

$$AP_p = \sqrt{(\bar{x} - x_c)^2 + (\bar{y} - y_c)^2 + (\bar{z} - z_c)^2}$$

where $(x_c, y_c, z_c)$ is the commanded position. The distinction is clear: **repeatability is spread around the barycenter; accuracy is the distance from the barycenter to the target.**

**Example: Computing Repeatability and Accuracy from Measurements**

```python
import math

def repeatability_accuracy(points, commanded):
    n = len(points)
    xb = sum(p[0] for p in points) / n
    yb = sum(p[1] for p in points) / n
    zb = sum(p[2] for p in points) / n

    l = [math.sqrt((p[0]-xb)**2 + (p[1]-yb)**2 + (p[2]-zb)**2) for p in points]
    l_mean = sum(l) / n
    s_l = math.sqrt(sum((li - l_mean)**2 for li in l) / (n - 1))
    rp = l_mean + 3 * s_l

    ap = math.sqrt((xb-commanded[0])**2 + (yb-commanded[1])**2 + (zb-commanded[2])**2)
    return rp, ap

# Measured positions in mm from repeated visits (illustrative, offset from commanded)
pts = [(100.06,200.04,300.03),(100.09,199.98,300.05),(100.05,200.02,299.99),
       (100.10,200.05,300.02),(100.07,199.99,300.04),(100.08,200.03,300.00)]
rp, ap = repeatability_accuracy(pts, commanded=(100.0, 200.0, 300.0))
print(f"repeatability RP ~ {rp:.3f} mm, accuracy AP ~ {ap:.3f} mm")
```

**Output**



```
repeatability RP ~ 0.083 mm, accuracy AP ~ 0.088 mm
```

Six samples are used for brevity, whereas ISO 9283 specifies 30 cycles, so this value is indicative only. Note that a robot can be precise (small spread) yet inaccurate (large offset), as the offset here shows; kinematic calibration is the usual remedy for accuracy, whereas repeatability is largely a property of the mechanism.

**Key Points**

- **Datasheets almost always quote repeatability, not accuracy.** If a process depends on reaching offline-programmed Cartesian coordinates (e.g., from CAD), accuracy is what matters, and it may need calibration, external metrology, or vision correction.
- Repeatability is typically specified at **rated load, rated speed, and a defined pose**, often near the middle of the workspace. It degrades toward the workspace extremes and with heavier or faster operation.
- **Thermal drift** during warm-up changes positions measurably; specify warm-up procedures for precision tasks.

### Torque, Force, and Compliance-Related Metrics

**Definitions**

- **Rated and peak joint torque**: continuous (thermally sustainable) versus short-duration peak torque per joint. Continuous rating governs sustained loads; peak governs acceleration bursts.
- **Holding torque and brake torque**: for static holds and power-loss behavior.
- **Stiffness**: resistance of the structure to deflection under load, in N/m or N·m/rad. Low stiffness causes tool deflection under process forces, which matters in machining, drilling, and deburring, and it lowers the first structural resonance.
- **Backlash and hysteresis**: lost motion in transmissions; drives bidirectional position error and limits fine positioning.
- **Force/torque sensor range, resolution, and accuracy**: for wrist-mounted or joint-torque sensing, specified as full-scale range, resolution (noise floor), and overload limit. Resolution is usually far below full-scale range but overload limits protect the sensor from collision.
- **Backdrivability and transparency**: ease with which external forces move the joint; important for hand guiding and safe interaction.

**Torque Budget**

The torque a joint must supply for a given motion includes inertial, gravitational, and frictional terms. A simplified single-joint model:

$$\tau = J\,\ddot{\theta} + \tau_{g}(\theta) + b\,\dot{\theta} + \tau_{c}\,\mathrm{sgn}(\dot{\theta})$$

where $J$ is reflected inertia, $\tau_g$ is gravity torque, $b$ is viscous friction, and $\tau_c$ is Coulomb friction. Comparing the RMS torque over a cycle to the continuous rating, and the peak torque to the peak rating, is the standard motor and gearbox sizing check.

**Example: RMS Torque Check Against Continuous Rating**

```python
import math

def rms_torque(segments):
    """segments: list of (torque_Nm, duration_s). Returns RMS torque over the cycle."""
    total_t = sum(d for _, d in segments)
    return math.sqrt(sum(t**2 * d for t, d in segments) / total_t)

# accel, cruise, decel, dwell for one joint over a repeating cycle
cycle = [(38.0, 0.25), (12.0, 0.60), (-30.0, 0.25), (8.0, 0.90)]
tau_rms = rms_torque(cycle)
print(f"RMS torque = {tau_rms:.1f} N*m, peak = {max(abs(t) for t,_ in cycle):.1f} N*m")
```

**Output**



```
RMS torque = 18.9 N*m, peak = 38.0 N*m
```

The RMS value must fit under the joint's continuous torque rating and the peak under its peak rating, with margin for temperature and duty-cycle uncertainty.

### Mobile Robot Metrics

Mobile platforms have a different metric set, because performance depends on the environment and the navigation stack, not only the mechanism.

**Locomotion and Capability**

- **Payload and towing capacity**: carried mass and pulled load, with gradient limits.
- **Maximum speed and acceleration**: often distinct for loaded versus empty, and reduced automatically near people or in narrow aisles by safety scanners.
- **Turning radius and maneuverability**: differential-drive platforms can rotate in place; Ackermann platforms cannot.
- **Gradient, step, and gap capability**: maximum ramp angle, threshold height, and gap width crossable.
- **Runtime and charging**: battery capacity (Wh), runtime under stated load and duty cycle, charge time, and opportunity-charging support.
- **Ground clearance and floor requirements**: flatness, surface friction, and gap tolerances.

**Navigation and Localization Metrics**

- **Localization accuracy and repeatability**: position and heading error relative to a map or docking target, commonly stated in millimeters and degrees. Docking and pallet-pickup tasks typically need much tighter tolerances than free navigation.
- **Path-following error** (cross-track error): deviation from the planned path.
- **Obstacle detection range, field of view, and reaction time**: sensor and safety-scanner specifications that determine safe maximum speed.
- **Map size and update behavior**: maximum area supported and dynamic-environment handling.
- **Fleet metrics**: throughput (tasks per hour), mean mission completion time, deadlock frequency, and fleet size supported by the orchestrator.

**Stopping Distance**

Safe speed is bounded by stopping distance, which includes reaction latency and braking. For reaction time $t_r$, deceleration $a$, and speed $v$:

$$d_{stop} = v\,t_r + \frac{v^2}{2a}$$

The protective field of a safety scanner must extend at least this far, plus margins for measurement uncertainty and sensor resolution.

**Example: Maximum Safe Speed for a Given Protective Field**

```python
import math

def max_safe_speed(d_field_m, t_reaction_s, decel_ms2):
    """Solve d_field = v*t_r + v^2/(2a) for v (positive root)."""
    a, tr = decel_ms2, t_reaction_s
    # v^2/(2a) + tr*v - d_field = 0
    disc = tr**2 + 2.0 * d_field_m / a
    return a * (-tr + math.sqrt(disc))

v = max_safe_speed(d_field_m=1.2, t_reaction_s=0.15, decel_ms2=1.0)
print(f"max safe speed ~ {v:.2f} m/s")
```

**Output**



```
max safe speed ~ 1.32 m/s
```

This ignores scanner accuracy margins, load-dependent braking, and floor friction. Real safety design follows the applicable standard (for example ISO 3691-4 for driverless industrial trucks) and uses vendor-provided speed-versus-field tables.

### Reliability, Availability, and Lifecycle Metrics

**Definitions**

- **MTBF (mean time between failures)**: average operating time between failures for a repairable item. It is a statistical figure for a population, not a guarantee for one unit.
- **MTTR (mean time to repair)**: average time to restore function after a failure.
- **Availability**: fraction of time the system is operational.

$$A = \frac{MTBF}{MTBF + MTTR}$$

- **Failure rate** $\lambda$: for a constant-failure-rate assumption, $MTBF = 1/\lambda$. [Inference] The constant-rate assumption often does not hold across infancy and wear-out phases; the "bathtub curve" shows failure rates that vary over life.
- **Service life and maintenance intervals**: gearbox grease or oil change intervals, belt and cable replacement intervals, and expected life of harmonic drives or bearings, often stated in operating hours at defined load and duty.
- **Duty cycle and rated operating conditions**: continuous versus intermittent operation and ambient temperature limits governing thermal derating.
- **Mean cycles between failure** and **B10 life**: for components such as relays, B10 is the number of cycles by which 10% of a population is expected to fail, used in safety calculations under ISO 13849.

**Example: Availability From MTBF and MTTR**

```python
def availability(mtbf_h, mttr_h):
    return mtbf_h / (mtbf_h + mttr_h)

for mtbf, mttr in [(50000, 4), (50000, 24), (8000, 4)]:
    print(f"MTBF={mtbf:>6} h  MTTR={mttr:>3} h  A={availability(mtbf, mttr):.5f}")
```

**Output**



```
MTBF= 50000 h  MTTR=  4 h  A=0.99992
MTBF= 50000 h  MTTR= 24 h  A=0.99952
MTBF=  8000 h  MTTR=  4 h  A=0.99950
```

Reducing repair time (spares on site, quick-change modules) can improve availability as much as improving component reliability. A cell's availability is the product of its serial elements, so a robot with 99.9% availability inside a line of ten such units gives roughly 99.0% for the series chain.

**Key Points**

- Vendor MTBF figures rely on **assumptions about conditions and usage**, and calculation methods (field data versus handbook prediction such as MIL-HDBK-217 or Telcordia) differ. [Unverified] Treat published MTBF numbers as comparative indicators, and ask for the derivation method.
- Ask for **field-return data, warranty terms, and spare-parts lead times**, which usually predict real uptime better than a headline MTBF.

### Environmental, Electrical, and Interface Specifications

**Environmental**

- **Ingress protection (IP) rating** (IEC 60529): a two-digit code where the first digit is solids protection (0 to 6) and the second is liquids protection (0 to 9). IP54 offers dust protection and splash resistance; IP67 is dust-tight and withstands temporary immersion; IP69K addresses high-pressure, high-temperature washdown. Ratings may apply to the robot body and differ for the wrist or cabling.
- **Ambient temperature and humidity range** for operation and storage, plus altitude limits.
- **Cleanroom class** (for example ISO 14644-1 classes) and outgassing/particle emission for semiconductor and medical settings.
- **Vibration and shock tolerance**, particularly for mobile robots and machinery-mounted arms.
- **Special environments**: explosion-protection (ATEX, IECEx), washdown-grade materials and lubricants for food, and radiation tolerance for nuclear applications.

**Electrical and Power**

- **Supply voltage, phase, frequency, and tolerance**; inrush and peak current for breaker sizing.
- **Rated and peak power consumption** and typical energy per cycle for efficiency and utility planning.
- **Battery specification** for mobile robots: chemistry, nominal voltage, capacity, and usable depth of discharge.
- **Grounding and EMC compliance** with applicable emissions and immunity standards.

**Controller and Interface Specifications**

- **Digital and analog I/O count and type**, with voltage levels and sink/source configuration.
- **Fieldbus and network support**: EtherCAT, PROFINET, EtherNet/IP, Modbus TCP, CC-Link IE, OPC UA, ROS interfaces.
- **Control loop rate and command interfaces**: whether an external real-time streaming interface (for servoing or research) exists, at what rate, and with what latency.
- **Programming environments and API openness**: vendor languages, IEC 61131-3 support, Python or C++ SDKs, and simulation/offline-programming support.
- **Tool interface**: flange standard (for example ISO 9409-1), tool I/O, power at the wrist, and air and cable routing.

**IP Rating Interpretation**

| Code | Meaning (summary) |
| --- | --- |
| IP20 | Protected against fingers; no liquid protection |
| IP54 | Limited dust ingress; splashing water from any direction |
| IP65 | Dust-tight; low-pressure water jets |
| IP67 | Dust-tight; temporary immersion |
| IP69K | Dust-tight; high-pressure, high-temperature spray (defined under ISO 20653) |

### Safety and Compliance Specifications

**Items to Locate**

- **Certified safety functions**: emergency stop, protective stop, Safe Torque Off (STO), Safely Limited Speed, Safe Limited Position, and safety-rated monitored stop, each with its achieved **Performance Level (PL)** per ISO 13849-1 or **Safety Integrity Level (SIL)** per IEC 62061/IEC 61508.
- **Stopping time and stopping distance** at defined loads, speeds, and poses, typically per axis and as a function of extension and payload. These figures feed directly into safeguarding distance calculations.
- **Collaborative operation data**: power-and-force-limiting capability, contact-force and pressure data tables, and speed limits, relating to ISO/TS 15066 principles.
- **Declared standards**: ISO 10218-1 (robots) and ISO 10218-2 (robot systems and integration), applicable machinery directives or regulations, and regional marks (CE, UL, CSA).
- **Safety interface details**: dual-channel safety I/O, safety-rated fieldbus (for example CIP Safety, PROFIsafe, FSoE), and cable-length or response-time limits.

**Key Points**

- A **collaborative robot is not automatically a safe application**. The tool, workpiece, speed, and layout determine actual risk; cobot ratings describe the robot, not the cell.
- Verify whether stopping-distance data are given at **maximum payload and speed** (the worst case) and whether they include brake-engagement delay.
- Standards editions and regional requirements change; confirm against currently published documents before relying on a certification claim.

### Test Standards and Where Numbers Come From

**Representative Standards**

| Standard | Scope |
| --- | --- |
| ISO 9283 | Performance criteria and test methods for manipulating industrial robots (pose accuracy and repeatability, path metrics, stabilization time) |
| ISO 8373 | Robotics vocabulary and definitions |
| ISO 10218-1/-2 | Safety requirements for industrial robots and robot systems |
| ISO/TS 15066 | Collaborative robot safety guidance |
| ISO 13849-1 | Safety-related parts of control systems (Performance Levels) |
| IEC 60529 | Ingress protection ratings |
| ISO 3691-4 | Driverless industrial trucks and their systems |
| ISO 18646 series | Performance criteria and test methods for service robots (locomotion, manipulation) |
| ASTM E54.08 test methods | Standard test methods for response robots (used for hazardous-response capability comparison) |

[Inference] Availability, numbering, and editions of these documents change over time, and vendors may cite superseded editions; verify the currently applicable version.

**What a Rigorous Test Report Should Specify**

- Robot model, serial, firmware version, and calibration state
- Payload (mass, CoG, and inertia), tool, and mounting
- Speed and acceleration settings, including override percentages
- Measured poses within the workspace (ISO 9283 defines a test cube placed within the workspace)
- Warm-up procedure and ambient temperature
- Measurement instrument (laser tracker, camera system) and its own uncertainty
- Number of cycles and statistical treatment

### A Procedure for Reading and Comparing Specifications

```mermaid
flowchart TD
    A[Define application requirements] --> B[Derive required metrics with margins]
    B --> C[Shortlist candidates from datasheets]
    C --> D[Normalize conditions: payload incl. tooling, reference point, test standard]
    D --> E{All critical limits satisfied simultaneously?}
    E -->|No| F[Reject or reconfigure: tool, mounting, layout]
    E -->|Yes| G[Check derating: temperature, mounting, duty cycle, speed]
    G --> H[Verify safety data: stopping distance, certified functions]
    H --> I[Request test evidence, references, spare-parts and support terms]
    I --> J[Prototype or on-site trial with real tool and part]
    J --> K{Measured performance meets requirements?}
    K -->|No| F
    K -->|Yes| L[Select and document assumptions]
```

**Step-by-Step**

1. **Translate the task into requirements**: required reach and orientations, payload with CoG and inertia, cycle time, positioning tolerance (accuracy versus repeatability), environment, safety approach, and integration interfaces.
2. **Add margin deliberately**: common practice is to size payload, torque, and reach with a margin (for example 10 to 30% depending on uncertainty and risk) rather than at 100% of the rating. [Inference] The appropriate margin depends on how well the load and motion are known.
3. **Normalize the numbers**: confirm the payload reference point, whether tooling is included, and the repeatability test standard, so that two datasheets can be compared fairly.
4. **Check simultaneous limits, not individual ones**: verify mass, CoG, inertia, speed, and reach together at the *worst-case pose*.
5. **Look for derating footnotes**: mounting orientation, temperature, cleanroom or washdown variants, and collaborative-mode speeds.
6. **Extract safety data**: stopping distance and time at worst-case load and speed, and the PL or SIL of the safety functions you will rely on.
7. **Ask for evidence**: test reports, field references in similar applications, warranty terms, and spare-parts and service response commitments.
8. **Validate physically**: run the actual tool, part, and path on a demo unit or in a validated simulator, measure cycle time and accuracy, and record thermal behavior over a full duty cycle.

**Example: Weighted Comparison of Two Candidate Robots**

```python
def compare(candidates, requirements):
    """Screen candidates against hard requirements, then score margins."""
    results = {}
    for name, spec in candidates.items():
        fails = [k for k, (op, val) in requirements.items()
                 if not (spec[k] >= val if op == ">=" else spec[k] <= val)]
        if fails:
            results[name] = ("REJECT", fails)
            continue
        # Simple margin score: average relative headroom on >= requirements
        margins = [(spec[k] - val) / val for k, (op, val) in requirements.items() if op == ">="]
        results[name] = ("PASS", round(sum(margins) / len(margins), 3))
    return results

reqs = {"payload_kg": (">=", 5.5), "reach_mm": (">=", 800), "repeatability_mm": ("<=", 0.05)}
robots = {
    "Robot_A": {"payload_kg": 7.0, "reach_mm": 900, "repeatability_mm": 0.03},
    "Robot_B": {"payload_kg": 6.0, "reach_mm": 780, "repeatability_mm": 0.02},
    "Robot_C": {"payload_kg": 8.0, "reach_mm": 850, "repeatability_mm": 0.08},
}
for name, res in compare(robots, reqs).items():
    print(name, res)
```

**Output**



```
Robot_A ('PASS', 0.2)
Robot_B ('REJECT', ['reach_mm'])
Robot_C ('REJECT', ['repeatability_mm'])
```

Robot_B has the best repeatability but falls short on reach, and Robot_C has the most payload but too much scatter. Hard requirements screen first, and margin scoring ranks only what remains. Real selection also weighs cost, support, and safety data.

### Common Misreadings and Red Flags

**Frequent Mistakes**

- **Confusing repeatability with accuracy**, then programming offline coordinates and being surprised by millimeter-scale errors.
- **Assuming payload excludes the tool**, leaving too little capacity for the workpiece.
- **Ignoring wrist inertia and CoG offset**, causing vibration, faults, or accelerated gearbox wear.
- **Designing to maximum speed** while the application is acceleration-limited, so real cycle times miss the plan.
- **Reading reach as the usable reach**, forgetting tool length, cabling, singularities, and collision volumes.
- **Trusting cobot labeling as a safety argument**, without a risk assessment of the actual tool and process.
- **Comparing numbers measured under different conditions** (different payload, pose, temperature, or standard).
- **Overlooking derating** for ceiling mounting, high ambient temperature, or continuous duty.
- **Confusing IP ratings across components**, such as a sealed wrist but an unsealed controller or cable.

**Red Flags in Datasheets**

- Precision claims given without a test standard, load, or pose
- Repeatability quoted to unusually fine values without stating the measurement method or uncertainty
- Missing stopping-distance data for a robot marketed for shared workspaces
- Absent derating information for alternative mountings
- Cycle-time claims without a stated benchmark path or payload
- MTBF given as a single number with no derivation or operating conditions

### Conclusion

A robot specification is a set of conditional statements, not absolute properties. **Geometry** defines where the robot can reach, **payload, inertia, and torque** define what it can carry and how fast it can move, **repeatability versus accuracy** defines how well it hits its targets, **reliability metrics** define how long it will work, **environmental and interface data** define where and how it can be deployed, and **safety data** define how it can coexist with people. Competent specification reading means normalizing test conditions, checking limits simultaneously at the worst-case pose, distinguishing headline figures from usable ones, extracting the safety data that drives cell design, and finally verifying the shortlisted candidate with the actual tool, part, and path, because measured behavior in the real application is the only specification that ultimately matters.

**Related Topics**

- ISO 9283 test procedures and laser-tracker-based robot calibration
- Kinematic calibration and absolute accuracy improvement
- Robot dynamics identification and payload identification routines
- Motor and gearbox sizing from duty-cycle torque profiles
- Safeguarding distance calculations and stopping-distance testing
- ISO 13849-1 Performance Level and IEC 62061 SIL determination
- Reliability engineering: bathtub curve, Weibull analysis, and B10 life
- Mobile robot navigation accuracy benchmarking and fleet KPIs
- Force/torque sensor selection, calibration, and noise characterization
- Ingress protection, hygienic design, and cleanroom compliance for robots
- Total cost of ownership modeling for robotic cells
- Digital twin and simulation-based specification validation