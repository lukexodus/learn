## Automated Fiber Placement and Tape Laying Heads


### Overview

Automated Fiber Placement (AFP) and Automated Tape Laying (ATL) are CNC- or robot-driven processes that build composite laminates ply by ply. Unidirectional, resin-impregnated fiber (prepreg) is placed directly on a tool surface. The end-effector, called the **head**, is the process-critical subsystem. It meters material, controls tension, cuts and restarts it, heats it, and compacts it against the substrate, all while the machine moves along a programmed path.

- **AFP** places multiple narrow slit tows (strips of prepreg) in parallel. Each tow can be cut and restarted independently, so AFP suits contoured parts and fiber steering.
- **ATL** places a single wide unidirectional tape with a backing paper. It reaches very high deposition rates on flat or gently curved surfaces.

### Process Fundamentals

**Terminology**

- **Tow**: a narrow strip of prepreg, typically slit to 3.2, 6.35, or 12.7 mm (1/8, 1/4, 1/2 in) wide.
- **Course (band)**: one pass of the head, made of $n$ tows laid side by side.
- **Ply**: a full layer of the laminate, built from adjacent courses at one nominal fiber angle.
- **Steering**: laying a course along a curved path, so the fiber angle varies across the part.
- **Tow drop/add**: starting or stopping individual tows within a course to control gaps and overlaps.
- **Tack**: the stickiness of prepreg that holds a tow to the substrate. It depends on temperature, humidity, resin state, and out-time.
- **Out-time**: cumulative time prepreg spends above its storage temperature, which is limited by the material specification.

**Material Forms**

| Material form | Bonding mechanism | Typical heating role | Downstream step |
| --- | --- | --- | --- |
| Thermoset prepreg tow (epoxy, BMI) | Tack plus compaction | Mild heating (roughly 30–60 °C, material-dependent) to raise tack | Autoclave or out-of-autoclave cure |
| Thermoplastic towpreg or tape (PEEK, PEKK, PPS, PA) | Melt bonding (in-situ consolidation) | Heat to near or above melt (PEEK melts near 343 °C) | Often none, or a secondary consolidation |
| Dry fiber tow with binder | Binder activation plus compaction | Activate binder to hold the preform | Resin infusion |

**AFP vs ATL**

| Attribute | AFP | ATL |
| --- | --- | --- |
| Material | Slit tows, 8 to 32+ per head | One wide tape, commonly 75, 150, or 300 mm |
| Cutting | Per-tow cut, clamp, restart | Whole-tape cut, usually ultrasonic, at the ply angle |
| Surface suitability | Double curvature, concave, tight contours | Flat or mildly contoured (near-developable) surfaces |
| Fiber steering | Supported (differential tow feed) | Very limited |
| Course ends | Stepped edges from per-tow stagger | Straight or angled cut edge |
| Deposition rate on flat surfaces | Lower | Higher |
| Typical parts | Fuselage barrels, ducts, spars, stringers, contoured skins | Wing and stabilizer skins, flat panels |

**Key Points**

- Head design is a trade-off. Wider bands deposit faster but conform less, and more tows give more steering flexibility but add mechanical complexity.
- Process quality depends on four variables at the nip (the contact line between compaction roller and substrate): temperature, compaction force, speed, and tow tension.
- Numerical values in this document are typical ranges. Actual behavior varies by machine vendor, material system, and engineering specification.

### Head Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="100%" role="img" font-family="sans-serif" font-size="13">
<title>AFP head side-view schematic (svg_diagram)</title>
<text x="20" y="26" font-size="16" font-weight="bold" fill="currentColor">AFP Head Schematic, Side View (svg_diagram)</text>
<rect x="190" y="50" width="330" height="235" rx="10" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<text x="205" y="68" font-size="11" font-style="italic" fill="currentColor">Head frame</text>
<rect x="20" y="75" width="120" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="55" cy="110" r="15" fill="none" stroke="currentColor" />
<circle cx="105" cy="110" r="15" fill="none" stroke="currentColor" />
<circle cx="30" cy="63" r="10" fill="none" stroke="currentColor" />
<text x="30" y="67" text-anchor="middle" font-size="12" fill="currentColor">1</text>
<circle cx="175" cy="105" r="7" fill="none" stroke="currentColor" />
<circle cx="232" cy="105" r="7" fill="none" stroke="currentColor" />
<circle cx="204" cy="130" r="10" fill="none" stroke="currentColor" />
<text x="204" y="134" text-anchor="middle" font-size="12" fill="currentColor">2</text>
<rect x="270" y="125" width="80" height="60" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<path d="M318,128 L322,128 L320,152 z" fill="currentColor" />
<text x="310" y="203" text-anchor="middle" font-size="11" fill="currentColor">Cut / clamp / restart</text>
<circle cx="310" cy="112" r="10" fill="none" stroke="currentColor" />
<text x="310" y="116" text-anchor="middle" font-size="12" fill="currentColor">3</text>
<circle cx="440" cy="95" r="18" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="440" cy="95" r="4" fill="currentColor" />
<circle cx="440" cy="64" r="10" fill="none" stroke="currentColor" />
<text x="440" y="68" text-anchor="middle" font-size="12" fill="currentColor">4</text>
<path d="M345,155 L424,104" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<polygon points="455,249 495,249 405,297" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-dasharray="3 3" />
<rect x="440" y="225" width="70" height="24" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="475" y="241" text-anchor="middle" font-size="11" fill="currentColor">Heater</text>
<circle cx="475" cy="212" r="10" fill="none" stroke="currentColor" />
<text x="475" y="216" text-anchor="middle" font-size="12" fill="currentColor">5</text>
<circle cx="400" cy="272" r="28" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="400" cy="272" r="5" fill="currentColor" />
<circle cx="472" cy="284" r="10" fill="none" stroke="currentColor" />
<text x="472" y="288" text-anchor="middle" font-size="12" fill="currentColor">6</text>
<path d="M140,105 L230,105 L290,155 L345,155 L372,272 A28,28 0 0 0 400,300" fill="none" stroke="currentColor" stroke-width="3" />
<line x1="240" y1="297" x2="400" y2="297" stroke="currentColor" stroke-width="4" />
<text x="260" y="288" font-size="11" fill="currentColor">Laid course</text>
<rect x="240" y="300" width="480" height="26" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="250" y="318" font-size="12" fill="currentColor">Tool / substrate (previous plies)</text>
<circle cx="690" cy="288" r="10" fill="none" stroke="currentColor" />
<text x="690" y="292" text-anchor="middle" font-size="12" fill="currentColor">7</text>
<line x1="560" y1="365" x2="660" y2="365" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="420" y="369" font-size="12" fill="currentColor">Head travel direction</text>
<circle cx="555" cy="80" r="9" fill="none" stroke="currentColor" /><text x="555" y="84" text-anchor="middle" font-size="11" fill="currentColor">1</text><text x="572" y="84" font-size="12" fill="currentColor">Creel (spools)</text>
<circle cx="555" cy="105" r="9" fill="none" stroke="currentColor" /><text x="555" y="109" text-anchor="middle" font-size="11" fill="currentColor">2</text><text x="572" y="109" font-size="12" fill="currentColor">Guides and tensioners</text>
<circle cx="555" cy="130" r="9" fill="none" stroke="currentColor" /><text x="555" y="134" text-anchor="middle" font-size="11" fill="currentColor">3</text><text x="572" y="134" font-size="12" fill="currentColor">Cut / clamp / restart unit</text>
<circle cx="555" cy="155" r="9" fill="none" stroke="currentColor" /><text x="555" y="159" text-anchor="middle" font-size="11" fill="currentColor">4</text><text x="572" y="159" font-size="12" fill="currentColor">Backing-paper take-up</text>
<circle cx="555" cy="180" r="9" fill="none" stroke="currentColor" /><text x="555" y="184" text-anchor="middle" font-size="11" fill="currentColor">5</text><text x="572" y="184" font-size="12" fill="currentColor">Heater (IR / laser / gas)</text>
<circle cx="555" cy="205" r="9" fill="none" stroke="currentColor" /><text x="555" y="209" text-anchor="middle" font-size="11" fill="currentColor">6</text><text x="572" y="209" font-size="12" fill="currentColor">Compaction roller</text>
<circle cx="555" cy="230" r="9" fill="none" stroke="currentColor" /><text x="555" y="234" text-anchor="middle" font-size="11" fill="currentColor">7</text><text x="572" y="234" font-size="12" fill="currentColor">Tool / substrate</text>
</svg>

#### Creel and Material Supply

- Spools of slit prepreg feed the head. Creels are either **on-head** (compact, short tow path, limited capacity) or **remote** (large spool capacity, longer tow paths, tows routed through a feed path or umbilical).
- Thermoset prepreg is stored frozen (commonly around -18 °C) and thawed before use, so creels are often temperature-controlled to limit out-time and keep tack manageable.
- Spool changes are a major source of downtime, so many designs support splicing or quick-change spools.

#### Tow Path, Tension, and Backing Removal

- Tows pass over low-friction guide rollers or ceramic and PTFE-coated guides. Tension is held low and controlled, typically in the single-digit newton range per tow, set per material qualification [Unverified: machine- and material-specific].
- The backing paper or film is peeled just before the nip and wound onto a take-up spool or fed to waste. Peeling must be clean, because residual backing under a tow is a foreign-object defect.
- Guides should avoid sharp bends, which cause fiber damage, resin transfer, and fuzz.

#### Cut-Clamp-Restart (CCR) Unit

- Each tow has its own blade-and-anvil cutter (pneumatic or servo), a clamp, and a feed roller pair. This lets tows start and stop independently within a course.
- The **minimum course length** is roughly the distance from the cutter to the nip plus a safety margin, commonly tens of millimetres [Unverified: head-specific].
- ATL heads cut the whole tape with an ultrasonic knife that severs the prepreg but not the backing paper. The head rotates so the cut lies along the programmed ply angle.

#### Heating Subsystem

| Technology | Strengths | Limitations | Typical use |
| --- | --- | --- | --- |
| Infrared (halogen or IR lamps) | Low cost, broad heating zone | Slower response, less selective | Thermoset tack enhancement |
| Hot gas torch | Simple, inexpensive | Slow thermal response, gas handling | Thermoplastic placement |
| Diode laser | Fast response, high power density, precise zones | Class 4 laser safety, reflection modelling needed | Thermoplastic in-situ consolidation, thermoset |
| Flash lamp (xenon) | Very short, high-intensity pulses | Pulse timing and cooling design | Thermoplastic, research and production variants |

Heaters run in closed loop with a pyrometer or thermal camera so nip temperature stays on target as speed changes.

#### Compaction Subsystem

| Roller type | Characteristics | Best for |
| --- | --- | --- |
| Single conformable roller (silicone or elastomer) | Simple, conforms to modest curvature | General thermoset AFP |
| Segmented compaction (independent shoes or rings) | Each tow band conforms independently | Concave and convex shapes, tow drops |
| Rigid metal roller | High pressure, defined contact patch | Thermoplastic in-situ consolidation |
| Dual roller (pre-roller plus main roller) | Staged compaction | Specialty processes |

Force is applied by pneumatic cylinders or servo actuators. Force control keeps pressure constant as the laminate builds up thickness and the surface changes.

#### Sensing

- Tow presence and splice detection
- Tension (load cell or dancer position)
- Compaction force or pressure
- Nip temperature (pyrometer or thermal camera)
- Post-lay inspection (laser line scanner or vision system)

#### Structure, Compliance, and Utilities

- A rigid frame carries all subsystems, and a **compliance mechanism** lets the roller follow surface deviations.
- A tool changer or quick-change interface may allow head swaps (for example between tow widths).
- An umbilical delivers compressed air, electrical power, data, cooling, and optionally laser fiber.

### Machine Configurations and Kinematics

**Configurations**

- **Gantry**: the head moves along X, Y, Z over a stationary tool. It is typical for large flat or mildly contoured parts such as wing skins.
- **Robot on a rail or column**: a 6-axis industrial robot carries the head, often with an additional external axis.
- **Rotating mandrel**: the part rotates (for example a fuselage barrel) while the head translates and tilts, effectively adding a rotary axis.
- **Multi-head and dual-head cells**: more than one head runs concurrently to raise throughput on large structures.

**Head Orientation**

The head must keep the roller axis perpendicular to the tow direction and the roller normal aligned with the local surface normal. Typical axes are X, Y, Z plus three rotations (A, B, C) and, where used, a mandrel axis. The controller drives the tool center point (TCP) along the programmed path while holding orientation to the surface.

**Steering Kinematics**

When a band of $n$ tows, each of width $w$, follows a path with centerline steering radius $R_s$, the tow at lateral offset $r_i$ from the centerline travels a different path length. Positive $r_i$ is toward the outside of the turn. To avoid pulling the tow or building up slack, each tow's feed speed must differ:

$$v_i = v_c\left(1 + \frac{r_i}{R_s}\right)$$

where $v_c$ is the centerline speed. Tows individually fed with independent drives can do this. Rigidly coupled tows cannot.

A single tow bending to radius $R_s$ also develops edge strain:

$$\varepsilon_{edge} = \pm\frac{w}{2R_s}$$

For example, with $w = 6.35$ mm and $R_s = 635$ mm, $\varepsilon_{edge} = \pm0.5\%$. Excessive compressive edge strain causes buckling, wrinkling, or fiber waviness at the inner edge. Minimum steering radii on the order of several hundred millimetres to about a metre are commonly cited for 1/4 in thermoset tows, but the actual limit depends on material, head design, and specification [Unverified].

**Gaps and Overlaps**

With steered courses, adjacent courses cannot stay perfectly parallel. Tow drop/add controls the resulting gap and overlap. The allowable limits are set by the engineering specification, commonly on the order of about 1 mm [Unverified: specification-dependent].

### Cut-Clamp-Restart Cycle

```mermaid
stateDiagram-v2
    [*] --> Clamped
    Clamped --> Restart: restart command at lead distance
    Restart --> Laying: tow tip reaches nip and is compacted
    Laying --> Cut: end of course position reached
    Cut --> Clamped: stub clamped and feed stopped
    Laying --> Fault: tension or splice alarm
    Fault --> Clamped: operator reset
```

Key timing constraints in the cycle:

- The restart command must be issued early enough that the tow tip arrives at the nip exactly when the head reaches the course start. This requires coordination between feed speed and TCP speed.
- The cut must occur far enough upstream that the cut tow tail still reaches the nip and is compacted over its full length.
- Position accuracy of tow starts and ends is typically specified at roughly the millimetre level, depending on the part specification.

### Deposition Rate and Productivity

The theoretical deposition rate for a band of $n$ tows, each of width $w$ and thickness $t$, with material density $\rho$ at lay-down speed $v$, is:

$$\dot{m}_{theory} = n\,w\,t\,\rho\,v$$

The effective rate includes a utilization factor $\eta$ that accounts for course turnarounds, cuts and restarts, spool changes, inspection, and head repositioning:

$$\dot{m}_{eff} = \eta\,\dot{m}_{theory}$$

**Practical Factors**

- Lay-down speed is limited by heating capacity, tack and consolidation physics, and machine dynamics.
- Short courses (small parts, many tow drops) lower $\eta$ sharply, because cut-restart overhead dominates.
- Wider bands increase $\dot{m}$ but reduce conformity and increase scrap risk on contoured parts.

### Compaction, Heating, and Bond Formation

**Nip Pressure and Dwell**

For a roller of radius $R_r$ pressed a depth $\delta$ into the surface, the contact length can be approximated geometrically as:

$$L_c \approx 2\sqrt{2R_r\delta}$$

This holds for a rigid roller on a flat surface. For a compliant elastomer roller, the true contact patch is larger and is usually determined experimentally or by finite element analysis. Nip pressure is then:

$$p = \frac{F}{n\,w\,L_c}$$

and the dwell time under the roller is:

$$t_d = \frac{L_c}{v}$$

**Thermoset Tack**

Thermoset placement relies on controlled tack. A modest temperature rise at the nip increases resin mobility and tack. Too little leads to tow pull-up or bridging, while too much can advance cure or make the tow stick to the roller. Cleanliness, humidity, and out-time all shift the optimal process window.

**Thermoplastic In-Situ Consolidation (ISC)**

ISC forms a finished bond at the nip with no downstream consolidation. Two mechanisms act in sequence:

1. **Intimate contact**: surface asperities flatten under pressure and heat until the tow and substrate touch across the full area, described by a degree of intimate contact $D_{ic}$.
2. **Autohesion (healing)**: polymer chains diffuse across the interface. A reptation-based model gives:

$$D_{au} = \left(\frac{t}{t_w}\right)^{1/4}, \quad t \le t_w$$

where $t$ is time above the healing threshold and $t_w$ is the welding time for full healing. The overall bond degree is $D_b = D_{ic}\,D_{au}$. Because dwell times at production speeds are tens of milliseconds, ISC needs high interfacial temperature, high pressure, and rapid, controlled cooling to set crystallinity and limit residual stress.

**Heating Power Estimate**

A baseline energy balance for heating just the incoming tow is:

$$P_{req} = \frac{\dot{m}\,c_p\,(T_{process} - T_0)}{\eta_{abs}}$$

where $\dot{m}$ is the tow mass flow, $c_p$ is the specific heat, and $\eta_{abs}$ is the fraction of heater power absorbed. This excludes substrate heating and losses, so real requirements are higher.

### Calculation Example

**Example**

The calculations below cover three cases.

1. **Differential tow feed**: a 16-tow band, 6.35 mm tows, steered at $R_s = 1000$ mm with centerline speed 500 mm/s.
2. **Deposition rate**: the same band, with $t = 0.19$ mm, $\rho = 1.58$ g/cm³, and $\eta = 0.3$.
3. **Compaction and heating (hand calculation)**:
   - Compaction: $F = 400$ N over $n\,w = 101.6$ mm and $L_c = 20$ mm gives $A = 2032$ mm² and $p = 400/2032 \approx 0.20$ MPa. At $v = 0.5$ m/s the dwell time is $t_d = 20/500 = 0.04$ s (40 ms).
   - Thermoplastic heating: an 8-tow band of 6.35 mm tows, $t = 0.14$ mm, $\rho = 1.6$ g/cm³, $v = 0.1$ m/s, $c_p \approx 1300$ J/(kg·K), and $\Delta T = 355$ K gives $\dot{m} \approx 1.14$ g/s, so tow-only heating is $\approx 525$ W. At $\eta_{abs} = 0.6$ the laser power is $\approx 875$ W, before substrate heating and losses.

```python
import numpy as np

def tow_feed_speeds(n_tows, tow_width_mm, steer_radius_mm, v_center_mm_s):
    """Per-tow feed speed for a band steered about its centerline.
    Positive offset = outside of the turn (larger radius)."""
    offsets = (np.arange(n_tows) - (n_tows - 1) / 2) * tow_width_mm
    if np.abs(offsets).max() >= steer_radius_mm:
        raise ValueError("Steering radius smaller than band half-width")
    speeds = v_center_mm_s * (steer_radius_mm + offsets) / steer_radius_mm
    return offsets, speeds

def deposition_rate_kg_h(n, w_mm, t_mm, rho_g_cm3, v_mm_s, eta=1.0):
    area_cm2 = (n * w_mm * t_mm) / 100.0       # mm^2 -> cm^2
    g_per_s = area_cm2 * (v_mm_s / 10.0) * rho_g_cm3 * eta
    return g_per_s * 3.6                        # g/s -> kg/h

offsets, speeds = tow_feed_speeds(16, 6.35, 1000.0, 500.0)
for o, s in zip(offsets, speeds):
    print(f"{o:.3f} {s:.2f}")

print(round(deposition_rate_kg_h(16, 6.35, 0.19, 1.58, 500.0, eta=0.3), 1))
```

**Output**

```text
-47.625 476.19
-41.275 479.36
-34.925 482.54
-28.575 485.71
-22.225 488.89
-15.875 492.06
-9.525 495.24
-3.175 498.41
3.175 501.59
9.525 504.76
15.875 507.94
22.225 511.11
28.575 514.29
34.925 517.46
41.275 520.64
47.625 523.81
16.5
```

The first column is lateral offset (mm) and the second is tow feed speed (mm/s). The outermost tow runs about 4.8% faster than the centerline and the innermost about 4.8% slower. The final line is the effective deposition rate of about 16.5 kg/h. The theoretical rate is about 54.9 kg/h, and $\eta = 0.3$ reduces it to the effective value.

### Controls and Digital Thread

```mermaid
flowchart TD
    A["Part CAD and ply book"] --> B["Ply definition and fiber angle fields"]
    B --> C["Course generation: tow paths, drops, gaps"]
    C --> D["Process and kinematic simulation"]
    D --> E{"Collisions, steering, reach OK?"}
    E -- "No" --> C
    E -- "Yes" --> F["Post-processor to machine NC"]
    F --> G["AFP cell execution"]
    G --> H["In-process sensing: force, temperature, tension"]
    H --> G
    G --> I["Post-ply inspection: laser profile scan"]
    I --> J{"Defects within spec?"}
    J -- "Yes" --> K["Next ply"]
    J -- "No" --> L["Rework or engineering disposition"]
    L --> K
    K --> G
```

**Control Loops**

| Loop | Sensor | Actuator | Purpose |
| --- | --- | --- | --- |
| Compaction force | Load cell or pressure sensor | Servo or pneumatic regulator | Constant nip pressure as thickness builds |
| Nip temperature | Pyrometer or thermal camera | Heater power (IR lamp, laser) | Hold the thermal window across speed changes |
| Tow tension | Load cell or dancer position | Spool brake or motor | Prevent slack and stretching |
| Tow feed synchronization | Encoders | Feed rollers (electronic gearing to TCP speed) | Match tow speed to path and steering |
| Path position | Encoders, laser tracker (calibration) | Machine axes | Placement accuracy |

**Illustrative NC Fragment**

The syntax below is illustrative only. Real AFP controllers use vendor-specific macros and M-codes.

```text
N100 G01 X1200.0 Y350.0 Z45.0 A12.0 B-3.5 C88.0 F30000
N110 M_TOW_ENABLE MASK=0xFFFF     ; enable tows 1-16
N120 M_COMPACT FORCE=400          ; compaction force in N
N130 M_HEAT SETPOINT=55           ; nip temperature in deg C
N140 G01 X1800.0 Y355.0 Z45.0 A12.0 B-3.5 C88.0 F30000
N150 M_TOW_CUT MASK=0x0003        ; cut tows 1 and 2 (tow drop)
N160 G01 X1820.0 Y355.5 Z45.0 A12.0 B-3.5 C88.0 F30000
```

**Software Chain**

CAD and ply definition (for example CATIA Composites or Fibersim) feeds course generation and CAM, then process and kinematic simulation, then a post-processor that emits machine NC. Simulation catches reach limits, collisions, minimum-radius violations, and minimum-course-length violations before the head ever touches a tool.

### Defects, Inspection, and Process Control

| Defect | Typical cause | Mitigation |
| --- | --- | --- |
| Gap | Tow drop, misregistration, steering | Adjust course spacing, use tow drop/add, verify calibration |
| Overlap | Over-coverage in steered or curved regions | Course shifting, tow drop strategy |
| Twist or fold | Excess tension, misaligned guides, steering radius too small | Reduce tension, realign tow path, increase radius |
| Wrinkle or pucker | Compressive edge strain during steering | Increase radius, differential feed tuning |
| Bridging | Low tack, insufficient compaction on concave areas | Raise heat, increase force, use segmented compaction |
| Pull-up at tow start | Weak initial bond at restart | Improve start-up heating and compaction, adjust lead distance |
| Missing tow | Splice, break, or feed fault | Splice detection, tension monitoring |
| Foreign object (backing paper, debris) | Incomplete backing removal, resin or fiber fuzz | Tune peel geometry, clean tow path, vision inspection |
| Tow end position error | Cut timing or feed synchronization drift | Re-time cut command, recalibrate feed |

**Inspection**

- **Laser profilometry** or machine vision is performed after each ply to measure gaps, overlaps, tow edges, and missing tows.
- **Thermography** can reveal non-uniform bonding in some systems.
- **Ultrasonic NDI** is performed after cure or consolidation to check porosity and delamination.
- Detected defects are logged and often marked on the part, with a projector or marker, for disposition.

### Tooling Interface, Calibration, and Maintenance

**Tooling**

- Layup tools are typically Invar or composite to match thermal expansion to the part.
- The tool coordinate system must be registered to the machine, commonly with a laser tracker.
- Tool surface cleanliness and temperature affect tack on the first plies.

**Calibration**

- TCP calibration and head-to-roller geometry
- Roller alignment (tilt and parallelism)
- Tow lateral registration across the band
- Test lay-ups on a flat plate to verify tow width, spacing, gap, and cut position before production

**Maintenance**

- Cutter blades wear on abrasive carbon and are replaced on a cut-count or condition basis.
- Rollers are cleaned to remove resin build-up, and replaced when worn or dimensionally out of tolerance.
- The tow path (guides, rollers) is cleaned to prevent resin and fiber transfer.
- Sensors (load cells, pyrometers) are verified on schedule.

### Safety and Environment

- **Laser safety**: laser heaters are Class 4 and require interlocked enclosures per IEC 60825-1 and ISO 11553-1, with attention to reflections off the tool.
- **Robot and machine safety**: robot cells follow ISO 10218-1 and ISO 10218-2.
- **Fire**: heated carbon prepreg can smoke or ignite under fault conditions, so thermal monitoring and fire suppression are common.
- **Carbon fiber dust** is electrically conductive and can harm unprotected electronics, so enclosures and filtration are typical.
- **Material handling**: frozen storage, out-time tracking, and controlled humidity and temperature in the layup area.

### Applications

- Commercial airliner fuselage barrels and panels, wing covers, spars, and stringers (publicly reported examples include the Boeing 787 fuselage sections and Airbus A350 structures, using AFP and ATL)
- Defense aircraft skins and complex ducts
- Rocket interstages, motor cases, and composite pressure vessels or cryogenic tanks
- Wind turbine components and other large-structure composites
- Thermoplastic stiffened structures that use ISC to avoid the autoclave

### Emerging Developments

- **Thermoplastic ISC**: laser-assisted placement aims to remove autoclave consolidation, but speed, crystallinity control, and void content remain active development areas.
- **Dry fiber placement**: binder-bearing dry tows for resin infusion preforms.
- **In-process monitoring**: thermal and vision data fed to defect-detection models, with closed-loop correction. [Inference: broad industrial maturity varies by vendor and application.]
- **Multi-robot and large-cell systems**: several heads working a single structure to raise throughput. [Inference]
- **Alternative steering methods**: for example continuous tow shearing, which research efforts propose to reduce steering-related defects.

**Conclusion**

AFP and ATL heads combine material feed, cutting, heating, and compaction into one end-effector, and their design determines placement accuracy, laminate quality, and throughput. AFP heads trade higher mechanical complexity for the ability to steer and conform to contoured parts, while ATL heads maximize deposition rate on flatter surfaces. Reliable results depend on controlling four nip variables (temperature, force, speed, tension), on correct differential tow feeding during steering, and on a digital thread that links design, simulation, machine execution, and inspection.

**Related Topics**

- Compaction roller design and elastomer materials
- Laser heating systems and thermal modelling for thermoplastic placement
- Thermoplastic in-situ consolidation process windows
- Dry fiber placement and binder activation
- Fiber steering and variable-stiffness laminate design
- Course generation, tow drop strategies, and CAM for composites
- In-process inspection and machine-vision defect detection
- Composite tooling materials and thermal expansion matching
- Robot cell safety and laser safety standards