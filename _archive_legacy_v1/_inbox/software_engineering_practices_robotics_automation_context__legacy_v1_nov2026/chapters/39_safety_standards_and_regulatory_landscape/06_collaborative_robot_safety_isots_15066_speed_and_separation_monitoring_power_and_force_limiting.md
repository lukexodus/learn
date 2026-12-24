## Collaborative Robot Safety (ISO/TS 15066, Speed and Separation Monitoring, Power and Force Limiting)


### Overview

Collaborative robot safety covers the design, risk assessment, and validation of robot applications where people and robots share space and may touch. Conventional industrial robots are separated from people by fences, interlocks, and presence-sensing devices. A collaborative application replaces or reduces that physical separation with a combination of robot design, sensing, and monitored behaviour. The harm then comes mainly from contact, so contact itself must be controlled.

**ISO/TS 15066:2016**, *Robots and robotic devices: Collaborative robots*, was the technical specification that supplied the collaboration rules. It supported ISO 10218-1 and ISO 10218-2 (the 2011 editions of the industrial robot safety standards, which describe the robot and the robot system respectively). It added the speed and separation formulation and the biomechanical limits for body regions. **ISO 12100** is the basic machinery standard that defines the risk assessment and risk reduction process, and all collaborative safety work starts from it.

**Status of the documents (verify before citing in a project):**

- The 2025 editions of ISO 10218-1 and ISO 10218-2 were published in February 2025. Most of the requirements of ISO/TS 15066 on collaborative applications were incorporated into Part 2.
- The terms "collaborative robot" and "collaborative operation" are no longer used in the revised standard. "Collaborative application" is used instead, because only the actual use of the robot can be designed, tested, and confirmed as collaborative.
- The four collaborative methods are retained under changed names. ISO/TS 15066 itself is reported as not formally withdrawn, flagged for revision in June 2025, with a successor project (ISO/AWI 15066-1) in development. [Unverified: confirm the status in the ISO catalogue.]
- A secondary source states that the body region data from the technical specification were incorporated into ISO 10218-2:2025 without changes to the limit values, and that the 12-region, 29-area body model and the spring constants remain the same. [Unverified: confirm against the published Part 2 annex.]
- Guidance in the form of ISO/TR 20218-3 is under development for the use of ISO 10218-2, second edition.

This article uses the technical specification terminology (SMS, HGC, SSM, PFL) because it remains the common vocabulary in vendor documents, tools, and legacy projects, and notes where the 2025 terminology differs.

### The Four Collaborative Methods

A collaborative application is built from one or more of four methods. Methods can be combined in one cell, for example SSM while approaching and PFL for incidental contact at the workstation.

| Method | Principle | Contact with person | Key safety functions | Typical application |
| --- | --- | --- | --- | --- |
| Safety-rated monitored stop (SMS) | Robot stops, stays powered, and any motion triggers a protective stop. Motion resumes when the person leaves. | Not intended while the robot moves | Safety-rated monitored stop, presence detection | Part loading while the robot waits |
| Hand guiding (HGC) | The operator moves the robot by direct manual input through a guiding device | Intentional | Enabling device on the guide, safety-rated speed limit, emergency stop at the guide | Teaching, lifting assistance |
| Speed and separation monitoring (SSM) | The robot slows or stops so the separation distance to the person always exceeds a protective separation distance | Avoided | Safety-rated sensing, speed and position monitoring, protective stop | Larger robots sharing open workspace |
| Power and force limiting (PFL) | Contact is allowed, and forces and pressures are kept below body-region limits | Permitted, limited | Force, speed, and power monitoring, safe stop | Cobots in close collaboration |

```mermaid
flowchart TD
    A["Define the robot application: tasks, tool, workpiece, layout, users"] --> B["ISO 12100 hazard identification for each task and mode"]
    B --> C{"Can contact with a person occur?"}
    C -- "Never in the shared space" --> D["Safety-rated monitored stop or SSM"]
    C -- "Intentional guiding" --> E["Hand guiding with enabling device and speed limit"]
    C -- "Incidental contact accepted" --> F["Power and force limiting"]
    D --> G["Check tool and workpiece hazards: sharp edges, heavy parts, process hazards"]
    E --> G
    F --> G
    G --> H{"Hazard from tool or workpiece too high?"}
    H -- "Yes" --> I["Change design or add guarding, then re-assess"]
    H -- "No" --> J["Specify safety functions and required PL or SIL"]
    J --> K["Verify, then validate by measurement and testing"]
    K --> L["Document residual risk and information for use"]
```

**Important principle.** A robot is not collaborative by itself. The collaboration types are hand-guided control, speed and separation monitoring, and power and force limiting. A robot marketed as a cobot can still produce a hazardous application with a sharp tool, a heavy workpiece, a trapping point, or a high programmed speed. The unit that is assessed and validated is the **robot application**.

### Collaborative Risk Assessment

The assessment follows the ISO 12100 sequence: determine limits, identify hazards, estimate risk, evaluate, and reduce. Collaborative applications add the following questions.

| Question | Why it matters |
| --- | --- |
| Which persons can be in the shared space (trained operators, maintenance staff, visitors, vulnerable people)? | Determines acceptable contact and avoidance ability |
| Which body regions can be contacted, and by which part of the robot or tool? | Selects the limit values and the worst-case contact point |
| Is the contact transient (free to rebound) or quasi-static (clamping or trapping)? | Quasi-static contact is more dangerous, and the permitted limits differ |
| Can the person be trapped between the robot and a fixed or moving object? | Clamping needs separate prevention, such as gap design or stop on detection |
| What is the actual tool, payload, and workpiece geometry? | Sharp edges, small contact areas, and projecting parts raise contact pressure |
| Which speeds, accelerations, and stopping distances can the application reach, including in fault conditions? | Drives the SSM distance and the PFL limit |
| Which non-production tasks involve people (teaching, recovery, cleaning, maintenance)? | Often the highest exposure |
| What foreseeable misuse exists (leaning in, stepping over, defeating a sensor)? | Misuse can invalidate collaborative assumptions |

**Design measures that reduce collaborative risk before safety functions are added** (inherently safe design is the first step of the ISO 12100 hierarchy):

- Choose the smallest robot, payload, and reach that does the job.
- Round edges, cover the tool, add padding, and avoid projecting parts.
- Avoid pinch and clamping points by design, using minimum gaps for body parts (ISO 13854 defines minimum gaps to avoid crushing).
- Keep heavy or hot workpieces away from the shared space, or handle them in a separate zone.
- Orient and mount the robot so that likely contact points are the least vulnerable body regions.

### Speed and Separation Monitoring

#### Principle

SSM keeps a protective separation distance between the person and the hazardous parts of the robot. The distance must be large enough that, if the person approaches at their maximum speed and the system reacts and stops, the robot stops before contact. Because the required distance depends on the robot's own speed, SSM naturally implements **dynamic speed scaling**: the farther away the person, the faster the robot can go.

The protective separation distance in the ISO/TS 15066 formulation is

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

| Term | Meaning |
| --- | --- |
| $S_h$ | Distance the person can travel toward the robot during the reaction time and stopping time |
| $S_r$ | Distance the robot travels toward the person during the reaction time |
| $S_s$ | Distance the robot travels while stopping |
| $C$ | Intrusion distance: how far a body part can reach into the detection zone without being detected, derived from the detection capability of the sensor |
| $Z_d$ | Position uncertainty of the person as measured by the sensing system |
| $Z_r$ | Position uncertainty of the robot |

In a constant-speed form used by an educational calculator for the specification, $S_h = v_h (T_r + T_s)$, $S_r = v_r T_r$, and $S_s = v_r^2 / (2a)$ with $T_s = v_r / a$, where $v_h$ is the human approach speed, $v_r$ is the robot speed toward the person, $T_r$ is the total reaction time (sensing, latency, supervision cycle, actuation), $T_s$ is the stopping time, and $a$ is the braking deceleration. Substituting gives a quadratic in $v_r$:

$$S_p(v_r) = v_h T_r + v_r\left(\frac{v_h}{a} + T_r\right) + \frac{v_r^2}{2a} + C + Z_d + Z_r$$

This can be inverted to find the highest robot speed that still satisfies a measured distance $d$:

$$v_{r,max} = \frac{-b + \sqrt{b^2 - 4 c\, q}}{2c}, \quad c = \frac{1}{2a},\ b = \frac{v_h}{a} + T_r,\ q = v_h T_r + C + Z_d + Z_r - d$$

If $q > 0$, even a stationary robot would not meet the distance, so the robot must be stopped.

**Typical educational defaults** from an open teaching calculator (not normative, and not a substitute for measured values on a real system):

| Parameter | Default | Note |
| --- | --- | --- |
| $v_h$ (approach speed) | 1.6 m/s | The value used in the ISO 13855 form, also cited as a walking-speed figure for separation maths |
| Sensor scan period | 40 ms | Range 40 to 100 ms |
| Sensor latency | 100 ms | Range 20 to 400 ms |
| Supervisor cycle | 20 ms | Safety controller |
| Actuation (servo) cycle | 10 ms | Drive |
| Total reaction time $T_r$ | 170 ms | Sum of the above |
| $C$ | 200 mm | Depends on sensor detection capability |
| $Z_d$ | 50 mm | Sensor position uncertainty |
| $Z_r$ | 10 mm | Robot position uncertainty |
| Braking deceleration $a$ | 2.81 m/s² (3 kg load) | Must be measured for the real robot, payload, and configuration |

#### Speed Scaling Zones and Runtime Behaviour

```mermaid
stateDiagram-v2
    [*] --> FreeZone
    FreeZone --> ScaledSpeed: person detected inside outer zone
    ScaledSpeed --> FreeZone: person leaves outer zone
    ScaledSpeed --> ProtectiveStop: distance below Sp for current speed
    ProtectiveStop --> ScaledSpeed: distance above Sp plus margin and hysteresis
    ProtectiveStop --> SafeStopLatched: stop not achieved or sensor fault
    SafeStopLatched --> FreeZone: manual reset after cause removed
    ScaledSpeed --> SafeStopLatched: dangerous sensor or communication fault
```

Practical elements of an SSM implementation:

- **Sensing.** Safety laser scanners, safety-rated 3D vision, radar, and light curtain arrangements are used. Sensors need appropriate safety certification for person detection. Relevant standard families include IEC 61496 (electro-sensitive protective equipment) and IEC 62998 (safety-related sensors used for protection of persons). [Inference: certification status varies by sensor technology, and radar and 3D camera products differ in what they claim.]
- **Safety-rated speed monitoring.** The robot must monitor its own speed (and ideally the component of speed toward the person) with safety integrity, so that exceeding the allowed speed causes a protective stop.
- **Directional or relative speed.** Using only the speed component directed toward the person reduces needed distance. It requires reliable position and direction tracking of both the person and the robot.
- **Margin and hysteresis.** Resuming only after the distance exceeds the requirement plus a margin prevents chatter near the boundary.
- **Stop behaviour.** The stopping distance $S_s$ must be measured under worst-case conditions (maximum payload, extension, speed, and wear), because it changes with configuration.
- **Restart.** Automatic resumption after the person leaves may be acceptable if the risk assessment allows it and the person can be seen to have left the zone. Otherwise a manual reset is needed. [Inference: this decision belongs to the application risk assessment.]

#### Sensitivity of the Distance

Reaction time is a major lever. Each additional 100 ms of reaction time adds about $(v_h + v_r)\times 0.1$ m to the required distance, so at a robot speed of 1 m/s the cost is 0.26 m per 100 ms. Reducing scanner latency or choosing a faster safety path is often more effective than reducing the robot's speed.

### Power and Force Limiting

#### Principle

PFL accepts that contact can happen and designs the robot and application so contact never exceeds biomechanical limits. It relies on a combination of robot properties (low mass, rounded geometry, compliance, torque sensing) and safety-rated monitoring (force, speed, and power limits that trigger a protective stop).

The specification divides contact into two types:

- **Transient contact:** the body part can recoil or move away, and the contact lasts a short time.
- **Quasi-static contact:** the body part is clamped or trapped between the robot and another object, and the force persists. This is more dangerous, so it needs lower limits and, preferably, design measures that remove clamping.

A transient allowance of two times the quasi-static value applies for the listed body regions.

#### Body Model

The body model has 12 regions and 29 specific areas, and the permitted force and pressure are listed per area. A region-level summary, reported by a research paper that summarises the specification, gives the following screening values for quasi-static force limits, spring constants, and effective masses. The standard's own table is the authority, and these values are for study. [Unverified: confirm every value against the published annex before using them for design.]

| Body region | Quasi-static force $F_{qs}$ (N) | Spring constant $k$ (N/mm) | Effective mass $m_H$ (kg) |
| --- | --- | --- | --- |
| Skull and forehead | 130 | 150 | 4.4 |
| Face | 65 | 75 | 4.4 |
| Neck | 150 | 50 | 1.2 |
| Back and shoulders | 210 | 35 | 40 |
| Chest | 140 | 25 | 40 |
| Abdomen | 110 | 10 | 40 |
| Pelvis | 180 | 25 | 40 |
| Upper arms and elbow joints | 150 | 30 | 3 |
| Lower arms and wrist joints | 160 | 40 | 2 |
| Hands and fingers | 140 | 75 | 0.6 |
| Thighs and knees | 220 | 50 | 75 |
| Lower legs | 130 | 60 | 75 |

Design practice is to avoid contact with the head regions (skull, forehead, face), and the technical specification reportedly treats such contact as something to avoid by design. [Unverified: confirm the exact wording and any permitted exceptions in the text.]

**Pressure limits** are also defined per body area and matter as much as force. A force that is acceptable over a large flat contact area can exceed the pressure limit when applied through a small edge or tool tip. The pressure limit values are not reproduced here; take them from the standard annex.

#### Two-Body Contact Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img">

<title>Two-body contact model for power and force limiting (svg_diagram)</title>

<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Two-Body Contact Model for Power and Force Limiting (svg_diagram)</text>

<rect x="40" y="75" width="170" height="90" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="125" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Robot side</text>

<text x="125" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">mR = M/2 + mL</text>

<text x="125" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">tool and payload included</text>

<line x1="60" y1="55" x2="190" y2="55" stroke="currentColor" stroke-width="2" marker-end="url(#arr5)" />

<text x="125" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">approach speed v</text>

<polyline points="210,120 235,120 245,95 265,145 285,95 305,145 325,95 345,145 355,120 400,120" fill="none" stroke="currentColor" stroke-width="2" />

<text x="305" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">body region stiffness k</text>

<rect x="400" y="75" width="190" height="90" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="495" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Body region</text>

<text x="495" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">effective mass mH</text>

<text x="495" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">limit Fmax (force and pressure)</text>

<text x="380" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">mu = 1 / (1/mH + 1/mR) F = v * sqrt(k * mu)</text>

<text x="380" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">v_max = Fmax / sqrt(k * mu)</text>

<text x="380" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Screening estimate only: validate by measurement on the real application</text>

</svg>

The model assumes all the kinetic energy of the two-body system converts to elastic energy in the body-region spring at maximum deflection:

$$\frac{F^2}{2k} = \frac{1}{2}\mu v^2 \quad\Rightarrow\quad F = v\sqrt{k\,\mu}$$

Solving for the highest permitted relative speed gives

$$v_{rel,max} = \frac{F_{max}}{\sqrt{k\,\mu}}, \qquad \mu = \left(\frac{1}{m_H} + \frac{1}{m_R}\right)^{-1}, \qquad m_R = \frac{M}{2} + m_L$$

where $M$ is the total mass of the robot's moving parts and $m_L$ is the effective payload (tool plus workpiece). The $M/2$ form is the conservative method from the specification, and a configuration-dependent effective mass (derived from the robot's inertia matrix and the contact direction) can give a less conservative, more accurate value. Units must stay consistent, so convert $k$ from N/mm to N/m. In this screening use, $F_{max}$ is the transient limit, which is the quasi-static value multiplied by the transient allowance.

**Limits of the model:**

- It applies to the **relative speed** at the point of contact. If the person moves toward the robot, the permitted robot speed reduces accordingly. [Inference: implementations typically take a conservative combined speed.]
- It gives a speed limit from force only. The **pressure** limit can be more restrictive for sharp or small contact areas.
- It ignores robot compliance, padding, and torque-sensing reaction, which reduce real force. It also ignores clamping, which needs the quasi-static limits.
- It uses a single effective mass and spring constant, and real bodies vary.
- The worst contact point and body region of the application, not the most favourable, governs the speed.

#### Worked Example: Calculators

This script implements the SSM distance and its inversion, plus the PFL screening estimate. The numbers are illustrative inputs, and the PFL parameters are the region-level screening values above.

```python
import math


def ssm_distance(vh, vr, Tr, a, C, Zd, Zr):
    """Protective separation distance components in metres (constant human speed model)."""
    Ts = vr / a
    parts = {
        "Sh": vh * (Tr + Ts),
        "Sr": vr * Tr,
        "Ss": vr ** 2 / (2.0 * a),
        "C": C,
        "Zd": Zd,
        "Zr": Zr,
    }
    return sum(parts.values()), parts


def max_speed_for_distance(d, vh, Tr, a, C, Zd, Zr):
    """Largest robot speed (m/s) whose Sp does not exceed d. Solves a quadratic in vr."""
    qa = 1.0 / (2.0 * a)
    qb = vh / a + Tr
    qc = vh * Tr + C + Zd + Zr - d
    if qc > 0:
        return 0.0  # even a stationary robot needs more room than d
    return (-qb + math.sqrt(qb * qb - 4.0 * qa * qc)) / (2.0 * qa)


REGIONS = {  # name: (quasi-static force N, k in N/mm, effective mass kg)
    "Hands and fingers": (140.0, 75.0, 0.6),
    "Lower arms and wrists": (160.0, 40.0, 2.0),
    "Upper arms and elbows": (150.0, 30.0, 3.0),
    "Chest": (140.0, 25.0, 40.0),
    "Abdomen": (110.0, 10.0, 40.0),
}


def pfl_max_speed(f_qs, k_n_per_mm, m_h, m_moving, m_payload, transient_factor=2.0):
    m_r = m_moving / 2.0 + m_payload          # conservative robot effective mass
    mu = 1.0 / (1.0 / m_h + 1.0 / m_r)        # two-body reduced mass
    k = k_n_per_mm * 1000.0                   # N/mm -> N/m
    return transient_factor * f_qs / math.sqrt(k * mu), m_r, mu


if __name__ == "__main__":
    args = dict(vh=1.6, Tr=0.170, a=2.81, C=0.200, Zd=0.050, Zr=0.010)
    sp, parts = ssm_distance(vr=1.0, **args)
    print(f"SSM at vr = 1.0 m/s: Sp = {sp:.3f} m")
    print("  " + ", ".join(f"{k} = {v:.3f}" for k, v in parts.items()))
    print("Separation needed per robot speed:")
    for vr in (0.25, 0.5, 1.0, 1.5):
        print(f"  vr = {vr:.2f} m/s -> Sp = {ssm_distance(vr=vr, **args)[0]:.3f} m")
    print("Allowed robot speed per measured distance:")
    for d in (0.8, 1.2, 1.6):
        print(f"  d = {d:.1f} m -> vr_max = {max_speed_for_distance(d, **args):.3f} m/s")

    print("PFL screening, robot moving mass 18 kg, payload 2 kg:")
    for name, (f, k, mh) in REGIONS.items():
        v, m_r, mu = pfl_max_speed(f, k, mh, 18.0, 2.0)
        print(f"  {name:<22} mu = {mu:5.3f} kg  v_max = {v:5.3f} m/s")
```

**Output:**

```text
SSM at vr = 1.0 m/s: Sp = 1.449 m
  Sh = 0.841, Sr = 0.170, Ss = 0.178, C = 0.200, Zd = 0.050, Zr = 0.010
Separation needed per robot speed:
  vr = 0.25 m/s -> Sp = 0.728 m
  vr = 0.50 m/s -> Sp = 0.946 m
  vr = 1.00 m/s -> Sp = 1.449 m
  vr = 1.50 m/s -> Sp = 2.041 m
Allowed robot speed per measured distance:
  d = 0.8 m -> vr_max = 0.335 m/s
  d = 1.2 m -> vr_max = 0.763 m/s
  d = 1.6 m -> vr_max = 1.135 m/s
PFL screening, robot moving mass 18 kg, payload 2 kg:
  Hands and fingers      mu = 0.569 kg  v_max = 1.355 m/s
  Lower arms and wrists  mu = 1.692 kg  v_max = 1.230 m/s
  Upper arms and elbows  mu = 2.357 kg  v_max = 1.128 m/s
  Chest                  mu = 8.627 kg  v_max = 0.603 m/s
  Abdomen                mu = 8.627 kg  v_max = 0.749 m/s
```

**Reading the result.**

- The person's own travel term $S_h$ (0.841 m of 1.449 m) dominates the SSM distance, so reaction and stopping time are the strongest levers. The required distance grows about 2.7 times when the robot speed rises from 0.25 m/s to 1.5 m/s, which is why dynamic speed scaling pays off.
- In the PFL screening, the chest (heavy body region with moderate stiffness) limits the speed to 0.603 m/s, even though hands and fingers would permit 1.355 m/s in this simplified model. When several body regions can be reached at one location, the **lowest** limit governs. In practice the pressure limit on a small contact area at the tool tip often governs before the force-based speed does.

### Hand Guiding

Hand guiding lets an operator move the robot directly, for teaching points or assisting with a load. Requirements include:

- A **hand-guiding device** near the end-effector, with an **enabling device** and an **emergency stop** within reach of the operator.
- A **safety-rated speed limit** during guiding. The 2025 editions give hand guiding a dedicated configurable speed limit.
- Protection against unexpected motion on activation, and a safe stop when the enabling device is released.
- Attention to crushing and shearing between the robot and fixtures as the operator pushes the robot, because the operator is by definition close to the moving mass.
- Clarity about which source commands motion. The new robot standard reportedly requires a single point of control, so only one source (for example the pendant or an external controller) can command motion at any time.

### Safety-Rated Monitored Stop

SMS suits cells where the person enters a shared station while the robot waits.

- The robot stops with a controlled stop and stays powered.
- A safety-rated monitor detects any motion during the stop and triggers a protective stop.
- Resumption can be automatic when the person leaves, if the risk assessment accepts it.

The risk of using SMS is that a person can still be exposed to the robot restarting while they are in a poorly visible part of the space. Presence detection coverage and the restart rule are therefore central.

### Functional Safety for Collaborative Safety Functions

Collaborative safety functions are safety-related control functions, so their reliability must be specified and verified with functional safety standards. A brief refresher: **ISO 13849-1** expresses integrity as a Performance Level (PL a to e) based on category (architecture), mean time to dangerous failure, diagnostic coverage, and common cause measures. **IEC 62061** expresses integrity as a Safety Integrity Level (SIL 1 to 3) using hardware fault tolerance, safe failure fraction, and probability of dangerous failure per hour (PFH).

| Safety function in a collaborative application | Typical elements in the chain |
| --- | --- |
| Emergency stop and protective stop | Devices, safety controller, drive safe torque off |
| Safety-rated speed and position monitoring | Robot safety controller and encoders |
| Presence detection and distance measurement for SSM | Safety sensor, tracking logic, safety controller |
| Force or torque limit monitoring for PFL | Joint or flange torque sensing, safety controller |
| Safety parameter protection | Controlled access, checksums, change logging |

Points specific to the current editions:

- Many robot vendors certify their collaborative safety functions to PL d, Category 3. Under the new edition, Category 3 is no longer a mandatory requirement as long as the PFHd is sufficiently low. The required level for each function should come from the application risk assessment and the default values in the standard's annex.
- The 2025 robot classes differentiate functional safety requirements, with Class I robots (limited mass, speed, and force capability) needing at least PL b or SIL 1.
- Safety parameters need protection. Reported requirements include changes only by authorised persons, a restart after a change, logged changes using something like a checksum, and no changes during automatic operation. This matters for collaborative work, because SSM zones, speed limits, and PFL limits are safety parameters.
- The safety function PFH is the **sum** across the series chain, so the sensor, network, safety controller, and drives all count.

### Verification and Validation

Verification confirms each element was built to specification. Validation confirms the installed application meets the required risk reduction. For collaborative applications, validation relies heavily on measurement.

| Activity | Purpose | Evidence |
| --- | --- | --- |
| Stopping time and distance measurement | Provide $T_s$ and $S_s$ for the SSM calculation and for presence sensing | Measurements at worst-case speed, payload, extension, and wear state |
| Sensor performance test | Confirm detection of the specified test objects, at the specified positions and speeds | Test protocol, including reflective surfaces and clothing variations |
| End-to-end reaction time | Verify $T_r$ from detection to start of braking | Timing measurement |
| SSM functional test | Confirm speed scaling, stop, resume, and fault behaviour | Test records |
| PFL force and pressure measurement | Confirm contact force and pressure are within limits for each relevant body region and contact scenario | Calibrated measurement device records on the real application, with tool and workpiece |
| Clamping scenarios | Confirm quasi-static limits or confirm the clamping hazard is absent by design | Measurements or design evidence |
| Hand guiding test | Confirm enabling, speed limit, and stop | Test records |
| Safety parameter verification | Confirm the configuration matches the approved set, with a recorded checksum | Commissioning record |
| Fault injection | Confirm safe state on sensor loss, communication loss, and discrepancy | Fault list and results |
| Re-validation after change | New tool, payload, speed, program, layout, or firmware | Impact analysis and repeated tests |

Measurement of PFL contact needs a measuring device whose stiffness represents the relevant body region, a defined measurement protocol (averaging and peak treatment depend on whether the contact is transient or quasi-static), and measurements at multiple positions and directions, including the worst-case contact point. Follow the exact protocol in the standard or its guidance report, because a poorly set up measurement can pass an unsafe application. [Unverified: the specific averaging windows should be taken from the published text.]

### Example: Collaborative Application Record

```yaml
collaborative_application:
  id: CA-07
  description: Screw-driving workstation with shared bench and robot tool access
  standard_basis: [ISO 10218-1:2025, ISO 10218-2:2025, ISO 12100, ISO 13849-1]
  methods: [SSM_outer_zone, PFL_at_bench, HGC_for_teaching]
  persons_exposed: [operator_seated_or_standing, maintenance_technician]
  tool_and_workpiece:
    tool: screwdriver_with_rounded_cover
    payload_kg: 2.0
    sharp_edges: false
    heavy_or_hot_workpiece: false
  contact_scenarios:
    - id: CS-1
      body_region: hands_and_fingers
      contact_type: transient
      verification: force_pressure_measurement_FP-011
    - id: CS-2
      body_region: chest
      contact_type: transient
      verification: force_pressure_measurement_FP-012
    - id: CS-3
      body_region: forearm
      contact_type: quasi_static_clamping_possible
      mitigation: gap_design_and_stop_on_contact
  ssm:
    human_speed_m_s: 1.6
    reaction_time_s: 0.170
    braking_deceleration_m_s2: 2.81   # measured, worst-case payload
    intrusion_distance_C_m: 0.200
    sensor_uncertainty_Zd_m: 0.050
    robot_uncertainty_Zr_m: 0.010
    resume_rule: automatic_after_clear_plus_margin
  pfl:
    speed_limit_m_s: 0.60            # governed by chest in screening, confirmed by measurement
    monitored_by: safety_controller
  safety_functions:
    - {id: SF-10, name: SSM distance and speed supervision, required_plr: d}
    - {id: SF-11, name: PFL speed and force limit, required_plr: d}
    - {id: SF-12, name: Enabling device in hand guiding, required_plr: d}
    - {id: SF-13, name: Safety parameter protection, requirement: checksum_and_access_control}
  validation:
    - stopping_distance_test_SD-021
    - sensor_detection_test_SN-004
    - force_pressure_measurements_FP-011_to_FP-014
    - fault_injection_FIT-030
  residual_risk_communication: [floor_marking, signage, operator_training_TM-12]
```

### Common Pitfalls

- Assuming a "collaborative robot" makes the application collaborative. The tool, workpiece, speed, layout, and tasks decide the risk.
- Validating PFL with force only, and ignoring contact pressure on small areas, sharp tool tips, or edges.
- Ignoring clamping or trapping, where quasi-static limits apply or the hazard must be removed by design.
- Using the robot's datasheet stopping distance at one speed, rather than the worst case for payload, extension, and wear.
- Treating the sensor's nominal response time as the total reaction time, and omitting network, safety controller, and drive delays.
- Using the most favourable body region when several can be reached, rather than the one with the lowest limit.
- Leaving the safety parameters (zones, limits) editable from the standard controller or an unprotected interface.
- Not accounting for foreseeable misuse, such as leaning over the sensing plane, wearing reflective or dark clothing that the sensor handles poorly, or carrying objects into the zone.
- Allowing automatic restart where the person cannot be seen to have left.
- Skipping re-validation after a tool, payload, program, or speed change.
- Relying on information for use (signs, training) as the main measure instead of design and safety functions.
- Using the 2016 specification text or vendor summaries without checking which edition and values the project contract requires.

**Key Points**

- Collaborative operation replaces separation by fences with controlled behaviour, so the whole application (robot, tool, workpiece, layout, tasks) must be assessed and validated.
- The four methods are safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting. Under the 2025 terminology, the unit is the collaborative application.
- SSM requires $S_p = S_h + S_r + S_s + C + Z_d + Z_r$, so reaction time, stopping distance, and sensing uncertainty directly set the required distance.
- PFL limits contact using body-region force and pressure limits and the two-body model $v_{rel,max} = F_{max}/\sqrt{k\mu}$. It is only a screening estimate, and measurement on the real application is required.
- The lowest limit among the reachable body regions governs, and pressure often limits before force does.
- Safety functions need appropriate integrity (often PL d), protected safety parameters, and a verified chain from sensor to drive.
- ISO/TS 15066 content was largely absorbed into ISO 10218-2:2025, but the specification and its successor work still exist as separate documents, so confirm which edition applies.

**Conclusion**

Collaborative robot safety is an engineering discipline of quantified contact. SSM answers "how far apart must we stay for a given speed", and PFL answers "how hard may we touch". Both depend on measured parameters (reaction time, stopping distance, effective mass, contact geometry) and on validation with real instruments, not on the label of the robot. A sound project connects a documented risk assessment to specified safety functions, calculated and measured limits, protected parameters, and a re-validation rule for every change.

**Sources**

- [Collaborative Robot Safety Standards: ISO 10218 and R15.06-2025](https://www.inmotion.global/resources/cobot-safety/collaborative-robot-safety-standards/)
- [ISO/TS 15066 Body Region Force and Pressure Limits](https://www.inmotion.global/resources/cobot-safety/iso-ts-15066-body-region-force-limits/)
- [Safe Physical Human-Robot Interaction through Variable Impedance Control based on ISO/TS 15066](https://arxiv.org/pdf/2311.13814)
- [Collaborative Robot Speed and Separation: Instructions](https://apmonitor.com/apps/cobot-safety/instructions.php)
- [Updated ISO 10218: FAQs](https://www.automate.org/robotics/blogs/updated-iso-10218-faq)
- [ISO 10218-2:2025 Revision Guide](https://en.doc.safetics.io/insight-10218-2/)

**Related Topics**

- ISO 10218-1 and ISO 10218-2:2025: robot classes, safety functions, and integration requirements
- ISO 12100 risk assessment applied to collaborative tasks and foreseeable misuse
- ISO 13849-1 and IEC 62061: PL, SIL, and PFH budgeting for SSM and PFL functions
- ISO 13855 and ISO 13857: approach speeds, safety distances, and reach distances
- ISO 13854: minimum gaps to avoid crushing of body parts
- IEC 61496 and IEC 62998: safety sensors and electro-sensitive protective equipment for person detection
- Safety laser scanners, radar, and 3D vision: certification, detection capability, and field set-up
- Biomechanical contact testing: force and pressure measuring devices, calibration, and protocols
- ISO/TR 20218-3 and the successor work to ISO/TS 15066
- Dynamic SSM and control barrier function approaches for speed scaling
- Mobile manipulators in shared spaces: ISO 3691-4 and combined hazards
- Cybersecurity for safety parameters: IEC 62443 and EU Machinery Regulation 2023/1230
- ANSI/A3 R15.06-2025 and regional adoptions of ISO 10218