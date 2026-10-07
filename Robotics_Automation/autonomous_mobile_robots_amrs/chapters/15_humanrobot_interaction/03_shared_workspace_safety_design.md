## Shared Workspace Safety Design


### Overview

A **shared workspace** is any area where people and Autonomous Mobile Robots (AMRs) can occupy the same floor space at the same time, such as warehouse aisles, factory lines, hospital corridors, and retail back-of-house. **Shared workspace safety design** is the engineering discipline of ensuring that a moving machine can operate among people without causing injury. It combines hazard analysis, layout design, safety-rated sensing and stopping functions, verification, and operating procedures.

Three features make AMRs harder to make safe than fixed machinery:

- **The machine moves through the hazard area.** A fixed guard cannot enclose a moving vehicle, so protection relies on detection, speed control, and stopping.
- **The environment is not fully controlled.** Layouts change, loads vary, floors get wet, and untrained visitors walk in.
- **Autonomy is probabilistic.** Perception and planning software can be wrong in ways a hardwired interlock cannot, so safety cannot depend on it.

**Key Points**

- Safety is a **systematic engineering process** (risk assessment, then risk reduction, then verification), not a feature added at the end.
- Protective functions such as personnel detection, emergency stop, and speed limiting must be implemented in **independent, safety-rated hardware and controllers** designed to the applicable standards. The navigation and fleet software is not the safety system.
- Risk is reduced in a fixed order: **inherently safe design first**, then **safeguarding**, then **information for use** (signs, training, procedures).
- Layout, speed, and mass are risk-reduction tools as powerful as any sensor, because they reduce the **energy** and **exposure** involved.
- Every claim of safety needs **validation evidence**: measured stopping distances, detection tests, and fault-injection results.
- Standards, performance-level targets, and regulations vary by region, application, and edition, so verify all cited documents with a qualified safety professional. This content is a technical reference and not a compliance determination.

### Core Vocabulary

| Term | Meaning |
| --- | --- |
| Hazard | A potential source of harm (for example, a moving 400 kg vehicle) |
| Hazardous situation | A circumstance in which a person is exposed to a hazard |
| Risk | Combination of the severity of harm and the probability of its occurrence |
| Safeguarding | Protective measures (guards, sensors, interlocks) that reduce risk without relying on human behavior |
| Safety function | A function whose failure would increase risk, such as "stop when a person enters the protective field" |
| Performance Level (PL a to e) | ISO 13849-1 measure of the reliability of a safety function, expressed as a probability of dangerous failure per hour |
| Safety Integrity Level (SIL 1 to 3) | IEC 61508 and IEC 62061 counterpart to PL |
| ESPE | Electro-Sensitive Protective Equipment, such as a safety laser scanner or light curtain (IEC 61496) |
| Protective stop | A stop triggered automatically by a safeguard, usually with automatic restart once the condition clears |
| Safe state | A condition in which the hazard is not present, typically stopped with the brakes applied |
| STO, SS1, SS2, SLS, SBC | Drive safety functions from IEC 61800-5-2: Safe Torque Off, Safe Stop 1, Safe Stop 2, Safely-Limited Speed, Safe Brake Control |
| Foreseeable misuse | Use not intended by the designer but likely from predictable human behavior |

### Standards and Regulatory Landscape

Applicable documents depend on robot type, region, and industry. The list below covers commonly cited references. **Verify current editions and legal applicability** with a compliance specialist.

| Document | Scope (summary) |
| --- | --- |
| ISO 12100 | General principles of risk assessment and risk reduction for machinery |
| ISO 3691-4 | Safety requirements and verification for driverless industrial trucks and their systems |
| ANSI/A3 R15.08 series | North American safety standard for industrial mobile robots (parts cover the robot, the system, and user requirements) |
| ISO 13849-1 / -2 | Safety-related parts of control systems (PL, categories) and their validation |
| IEC 62061 / IEC 61508 | Functional safety (SIL) for machinery and electrical, electronic, and programmable systems |
| IEC 61496 (parts 1 to 3) | ESPE, including active opto-electronic protective devices responsive to diffuse reflection such as safety laser scanners |
| IEC 60204-1 | Electrical equipment of machines, including stop categories 0, 1, and 2 |
| ISO 13850 | Emergency stop function |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 13854 | Minimum gaps to avoid crushing of body parts |
| ISO 13856-3 | Pressure-sensitive bumpers, plates, and similar devices |
| IEC 61800-5-2 | Safety functions in power drive systems (STO, SS1, SLS, SBC) |
| ISO 10218, ISO/TS 15066 | Industrial robot and collaborative operation requirements, relevant to mobile manipulators [Unverified: some content of ISO/TS 15066 has been folded into newer editions of ISO 10218, so check the current documents] |
| IEC 62443 | Industrial cybersecurity |
| IEC 62619, UL 1973 | Safety of lithium-ion batteries in industrial and stationary applications (verify applicability) |
| UL 3100 | Automated mobility platforms (verify applicability to your product class) |
| EU Machinery Directive 2006/42/EC, Regulation (EU) 2023/1230 | EU legal framework and CE marking [Unverified: the Regulation is scheduled to apply from 20 January 2027, so confirm timing and transitional provisions] |

### The Safety Design Process

Risk reduction follows an iterative loop defined in ISO 12100. The hazard analysis is repeated whenever the layout, payload, speed, or software changes.

```mermaid
flowchart TD
    A["Determine limits: use, misuse, modes, users, environment"] --> B["Identify hazards and hazardous situations"]
    B --> C["Estimate risk: severity, exposure, avoidance"]
    C --> D{"Risk acceptable?"}
    D -->|"no"| E["Step 1: inherently safe design"]
    E --> F["Step 2: safeguarding and complementary measures"]
    F --> G["Step 3: information for use"]
    G --> H["Verify and validate measures"]
    H --> B
    D -->|"yes"| I["Document safety case and release"]
    I --> J["Monitor in operation and manage change"]
    J -->|"layout, payload, speed, or software change"| B
```

#### Defining limits

The risk assessment starts by fixing the boundaries of the analysis:

- **Intended use:** payloads, speeds, routes, environments (indoor, outdoor, ramps, elevators, doors).
- **Operating modes:** automatic, manual (joystick or pendant), remote assistance, commissioning, maintenance, charging, and recovery after a fault.
- **People:** trained staff, untrained visitors, delivery drivers, children or patients in public or clinical settings, people with reduced mobility, and people using carts or wheelchairs.
- **Foreseeable misuse:** riding on the vehicle, standing on forks or platforms, blocking sensors, deliberately triggering stops, defeating safeguards to save time, and tailgating through doors.
- **Time limits:** service life, brake wear, and inspection intervals.

#### Hazard identification

| Hazard | Typical causes | Typical measures |
| --- | --- | --- |
| Impact with a person | Person enters the path, blind corner, sensor miss, excessive speed | Personnel detection, speed limits, layout, signaling, low mass and energy |
| Crushing or pinning against fixed objects | Narrow gaps, racks, doors, docking stations | Minimum clearances, bumpers, reduced speed in narrow zones, interlocks at fixed stations |
| Foot run-over | Low obstacles below the sensor plane | Low-mounted sensing, skirts, bumpers, wheel guards |
| Load fall or overhang strike | Acceleration, unstable loads, payload wider than the base | Load securing, acceleration limits, fields that follow the loaded footprint, top-level sensing |
| Tipping | Ramps, high center of gravity, hard braking | Center-of-gravity and slope limits, deceleration limits |
| Unexpected start | Automatic restart, remote command, maintenance | Restart logic, pre-motion warnings, lockout/tagout |
| Failure of a safety function | Sensor fault, wiring fault, communication loss | Redundancy, diagnostics, safe-state reaction |
| Entrapment at interfaces | Conveyors, lifts, docking, elevators | Interface safeguarding and interlocks |
| Battery and charging hazards | Thermal events, live contacts, ventilation | Certified batteries and management systems, touch-safe contacts, separated charging areas |
| Cyber-physical tampering | Altered safety parameters, malicious commands | Access control, integrity checks, change management |

#### Risk estimation and the required performance level

ISO 13849-1 provides a risk graph that turns three judgments into a **required performance level (PLr)**: severity of injury (S1 slight and reversible, S2 serious and irreversible), frequency and duration of exposure (F1 rare or short, F2 frequent or long), and possibility of avoiding the hazard (P1 possible under specific conditions, P2 scarcely possible). The graph maps the combinations to PLr a through e.

**Example**

```python
RISK_GRAPH = {
    ("S1", "F1", "P1"): "a", ("S1", "F1", "P2"): "b",
    ("S1", "F2", "P1"): "b", ("S1", "F2", "P2"): "c",
    ("S2", "F1", "P1"): "c", ("S2", "F1", "P2"): "d",
    ("S2", "F2", "P1"): "d", ("S2", "F2", "P2"): "e",
}


def required_pl(severity: str, frequency: str, avoidance: str) -> str:
    return RISK_GRAPH[(severity, frequency, avoidance)]


scenarios = [
    ("slow light AMR in segregated cell, rare entry", "S1", "F1", "P1"),
    ("mid-size AMR in shared aisle, frequent exposure", "S2", "F2", "P1"),
    ("heavy AMR near blind corners, hard to avoid", "S2", "F2", "P2"),
]
for name, s, f, p in scenarios:
    print(f"{name}: {s}{f}{p} -> PLr {required_pl(s, f, p)}")
```

**Output**

```text
slow light AMR in segregated cell, rare entry: S1F1P1 -> PLr a
mid-size AMR in shared aisle, frequent exposure: S2F2P1 -> PLr d
heavy AMR near blind corners, hard to avoid: S2F2P2 -> PLr e
```

The achieved PL of a safety function depends on the control architecture category (B, 1, 2, 3, or 4), the mean time to dangerous failure of components (MTTFd), the diagnostic coverage (DC), and protection against common-cause failure (CCF). The resulting average probability of dangerous failure per hour (PFHd) bands are:

| PL | PFHd range (per hour) | Approximate SIL |
| --- | --- | --- |
| a | 1e-5 up to below 1e-4 | none |
| b | 3e-6 up to below 1e-5 | none |
| c | 1e-6 up to below 3e-6 | SIL 1 |
| d | 1e-7 up to below 1e-6 | SIL 2 |
| e | 1e-8 up to below 1e-7 | SIL 3 |

Product standards may prescribe a minimum PL for specific functions (personnel detection, for example, is commonly required at PL d), and that prescription overrides a lower graph outcome. If the graph yields PLr e, the usual response is to **reduce the underlying risk** (lower speed, lower mass, more separation) rather than to chase an extremely demanding architecture [Inference: this is common engineering practice, not a rule].

### Workspace Classification and Layout Design

Layout is the first and cheapest risk-reduction lever. It reduces how often people and robots meet.

| Strategy | Description | Residual risk |
| --- | --- | --- |
| **Segregate** | AMRs and people in physically separate areas (fenced cells, dedicated robot aisles) with controlled entry points | Low, concentrated at access points and maintenance |
| **Partition by lane** | Marked robot lanes and pedestrian walkways in the same hall, with defined crossings | Moderate, concentrated at crossings and lane violations |
| **Fully mixed** | AMRs and people share open floor without partitions | Highest, and safety depends most on detection, speed, and energy limits |

Layout rules that generally reduce risk:

- **Minimize mixed traffic** and choose robot routes that avoid high-traffic pedestrian areas and workstations.
- **Provide dedicated pedestrian crossings** where robot routes must intersect walkways, with marked floors, visible sight lines, and reduced robot speed.
- **Remove blind corners** by widening turns, adding convex mirrors, or moving racking. Where they remain, force a slow-down zone.
- **Allocate clearances.** Keep aisles wide enough that a person and a robot can pass without either being pinned. ISO 13854 gives body-part crushing gaps commonly quoted as 500 mm for the whole body, 300 mm for the head, 180 mm for the leg, and 120 mm for the foot or arm [Unverified: confirm current values and how your applicable product standard requires them to be applied].
- **Define zones** with different rules: no-go for robots, no-go for people, one-way, speed-limited, pedestrian priority, charging, parking, and maintenance.
- **Treat doors, elevators, and gates as interfaces** with their own pinch, entrapment, and right-of-way hazards.
- **Place charging and battery-swap areas** away from routes, with ventilation and clear access.
- **Plan for degraded operation,** such as where a stopped robot can safely wait, and how an evacuation or fire alarm changes robot behavior.

#### Energy and mass as design levers

The kinetic energy of a vehicle and its payload is $E_k = \tfrac{1}{2}mv^2$, where $m$ is total moving mass including payload and $v$ is speed. Because energy grows with the square of speed, small speed reductions produce large reductions in impact severity.

| Total mass (kg) | Speed 1.0 m/s | Speed 1.5 m/s |
| --- | --- | --- |
| 150 | 75 J | 169 J |
| 300 | 150 J | 338 J |
| 600 | 300 J | 675 J |
| 1000 | 500 J | 1125 J |

Halving the speed cuts the energy to a quarter. Speed limits in pedestrian zones therefore directly reduce injury severity, shorten stopping distance, and shrink the protective field that must be monitored. Contact force and pressure limits for specific body regions come from biomechanical studies referenced in collaborative-robot guidance. Their applicability to large mobile vehicles is limited, so treat energy tables as a relative comparison tool and follow your product standard for contact requirements [Unverified].

### Safety Architecture

#### Separation of safety and autonomy

AMR software stacks perform localization, mapping, planning, and obstacle avoidance. Those functions make the robot **effective** but are not designed or certified to prevent injury. The safety architecture places a **separate, independent safety layer** between the autonomy stack and the actuators:

- The autonomy layer requests motion. The safety layer can **override** it by stopping or limiting speed.
- The safety layer does not trust the autonomy layer's perception, localization, or commands.
- Failures in the autonomy layer must not be able to disable or reconfigure safety functions.

```mermaid
flowchart LR
    SC["Safety laser scanners: protective and warning fields"] --> SP["Safety controller: dual-channel logic and diagnostics"]
    ES["Emergency stop and bumper inputs"] --> SP
    SE["Safe speed and direction inputs"] --> SP
    SP -->|"field set select"| SC
    SP --> STO["Drive safety functions: STO, SS1, SLS"]
    SP --> BR["Safe brake control"]
    STO --> M["Traction motors"]
    BR --> M
    NAV["Navigation and fleet software, non-safety"] -.->|"speed and mission requests"| DRV["Drive controller"]
    DRV --> M
    SP -.->|"status only"| NAV
```

#### Typical safety functions

| Safety function | Purpose | Notes |
| --- | --- | --- |
| Emergency stop | Immediate manual stop | Hardwired, latching, on the vehicle and reachable; never software-only |
| Personnel detection stop | Stop before contact when a person enters the protective field | Safety-rated sensor plus safety controller, commonly PL d [Unverified: confirm the target in your standard] |
| Speed limitation (SLS) | Cap speed in zones or in manual mode | Speed must be measured by a safety-rated source |
| Safe field switching | Select protective field by speed, steering, and zone | Selection signals must be safety-rated or the fallback must be the largest field |
| Safe braking and parking brake | Stop and hold the vehicle, including on slopes and at power loss | Spring-applied, electrically released brakes are typical, with brake testing |
| Contact detection | Stop on physical contact | Bumpers or safety edges as a last resort behind non-contact sensing |
| Restart interlock | Prevent unexpected motion after a stop | Manual reset after emergency stop, and defined logic after protective stops |
| Enabling device | Permit motion only while held in manual or maintenance mode | Hold-to-run, reduced speed |
| Load-handling safeguards | Protect against lift, tilt, or fork hazards | Specific to the payload interface |
| Safe communication and watchdogs | Detect loss of safety-relevant links | Loss must cause a safe-state reaction |

**Stop categories.** IEC 60204-1 defines stop category 0 (immediate removal of drive power, as with STO), category 1 (controlled deceleration, then power removal, as with SS1), and category 2 (controlled stop with power maintained, as with SS2). Personnel-detection stops on vehicles commonly use controlled braking with the brake applied at standstill, but the stop category must follow the risk assessment [Inference].

### Personnel Detection and Protective Fields

#### Sensor technologies

| Technology | Role | Strengths | Limits |
| --- | --- | --- | --- |
| Safety laser scanner (2D, IEC 61496, commonly Type 3) | Primary personnel detection | Certified, configurable fields, long range, fast response | Single plane, so it can miss objects above or below the scan height, reflective and glass surfaces can affect it, and the optical window needs monitoring |
| 3D safety sensing (safety-rated cameras or radar, where certified) | Volume coverage, overhanging loads, ramps | Detects beyond one plane | Fewer certified options, range and cost trade-offs [Inference: availability varies by vendor] |
| Bumpers and safety edges (ISO 13856-3) | Contact detection as a last line | Detects contact at any height covered | Only after contact begins, so speed must keep the force acceptable |
| Non-safety perception (AI cameras, standard LiDAR) | Smooth navigation, early slowdown, classification | Rich semantics, longer look-ahead | Not certified, so it may reduce speed or inform planning but cannot replace the protective function |

Safety scanners are typically validated against dark, low-reflectance test targets, which represent worst-case clothing, and detect a specified test piece size at a specified height [Unverified: confirm the detection capability and test piece in your scanner's certification]. Scanners mounted low see legs and feet but not a raised arm, an overhanging load, or a person lying on the floor above the scan height.

#### Protective and warning fields

A safety scanner monitors two kinds of configurable fields:

- The **protective field** triggers the safety-rated stop. Its size is derived from the stopping distance.
- The **warning field** is larger and triggers non-safety-critical behavior such as slowing down, signaling, or replanning. It gives the vehicle a chance to avoid protective stops, which improves productivity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 335" width="100%" role="img">
<title>Protective and Warning Fields, Top View (svg_diagram)</title>
<rect x="0" y="0" width="900" height="335" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Protective and Warning Fields, Top View (svg_diagram)</text>
<rect x="260" y="100" width="460" height="140" fill="#fff4e0" stroke="#c98a1b" stroke-width="2" stroke-dasharray="6,4" />
<rect x="260" y="115" width="250" height="110" fill="#fdeaea" stroke="#b03a3a" stroke-width="2" />
<rect x="120" y="120" width="140" height="100" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="190" y="158" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">AMR</text>
<line x1="140" y1="190" x2="245" y2="190" stroke="#555555" stroke-width="2" marker-end="url(#pfArr)" />
<text x="385" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Protective field (stop)</text>
<text x="615" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Warning field (slow, signal)</text>
<circle cx="420" cy="170" r="10" fill="#7a4fa3" />
<text x="420" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">person: protective stop</text>
<circle cx="620" cy="170" r="10" fill="#7a4fa3" />
<text x="620" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">person: slow and warn</text>
<line x1="260" y1="240" x2="260" y2="290" stroke="#999999" stroke-width="1" stroke-dasharray="3,3" />
<line x1="510" y1="225" x2="510" y2="290" stroke="#999999" stroke-width="1" stroke-dasharray="3,3" />
<line x1="720" y1="240" x2="720" y2="290" stroke="#999999" stroke-width="1" stroke-dasharray="3,3" />
<line x1="262" y1="280" x2="508" y2="280" stroke="#555555" stroke-width="2" marker-start="url(#pfArrS)" marker-end="url(#pfArr)" />
<line x1="512" y1="280" x2="718" y2="280" stroke="#555555" stroke-width="2" marker-start="url(#pfArrS)" marker-end="url(#pfArr)" />
<text x="385" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">L_pf (speed-dependent)</text>
<text x="615" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">warning extension</text>
<text x="450" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Fields are sized from stopping distance and enforced by the safety-rated scanner, not by the navigation stack.</text>
</svg>

#### Sizing the protective field

The protective field must be long enough that the vehicle can stop before it reaches a person who is detected at the field's edge. A conservative model for a person approaching along the vehicle's path has these terms:

- **Response time** $t_r$: the sum of scanner response time, safety controller cycle time, drive or contactor reaction, and brake engagement delay.
- **Worst-case deceleration** $a$: the minimum guaranteed deceleration under the worst payload, slope, floor condition, and brake wear.
- **Person approach speed** $v_h$: ISO 13855 commonly uses 1.6 m/s for walking approach.
- **Margin** $Z$: measurement tolerance, scanner mounting error, and a safety allowance.

The vehicle's stopping distance at speed $v$ is

$$d_{stop} = v\,t_r + \frac{v^2}{2a}$$

The total stopping time is $t_{stop} = t_r + v/a$, and a person walking toward the vehicle covers $v_h\,t_{stop}$ during it. The protective field length is then

$$L_{pf} = v\,t_r + \frac{v^2}{2a} + v_h\left(t_r + \frac{v}{a}\right) + Z$$

The equation is a simplified head-on model. It ignores turning geometry, lateral approach, blind corners, person acceleration, and vehicle sway, and it is more conservative than some standard-based approaches. A real design must follow the method required by the applicable standard and be verified by measurement.

**Example**

```python
import math


def stopping_distance(v: float, t_r: float, a: float) -> float:
    return v * t_r + v * v / (2.0 * a)


def protective_field_length(v: float, t_r: float, a: float,
                            v_h: float = 1.6, z: float = 0.15) -> float:
    t_stop = t_r + v / a
    return stopping_distance(v, t_r, a) + v_h * t_stop + z


def max_speed_for_field(l_max: float, t_r: float, a: float,
                        v_h: float = 1.6, z: float = 0.15) -> float:
    """Largest v such that protective_field_length(v) <= l_max."""
    qa = 1.0 / (2.0 * a)
    qb = t_r + v_h / a
    qc = v_h * t_r + z - l_max
    return (-qb + math.sqrt(qb * qb - 4.0 * qa * qc)) / (2.0 * qa)


T_R, A = 0.25, 0.8   # response time (s), worst-case deceleration (m/s^2)
for v in (0.5, 0.8, 1.2, 1.6, 2.0):
    print(f"v={v:.1f} m/s  d_stop={stopping_distance(v, T_R, A):.2f} m  "
          f"L_pf={protective_field_length(v, T_R, A):.2f} m")
for l_max in (3.0, 4.0, 5.5):
    print(f"usable field {l_max:.1f} m -> v_max={max_speed_for_field(l_max, T_R, A):.2f} m/s")
```

**Output**

```text
v=0.5 m/s  d_stop=0.28 m  L_pf=1.83 m
v=0.8 m/s  d_stop=0.60 m  L_pf=2.75 m
v=1.2 m/s  d_stop=1.20 m  L_pf=4.15 m
v=1.6 m/s  d_stop=2.00 m  L_pf=5.75 m
v=2.0 m/s  d_stop=3.00 m  L_pf=7.55 m
usable field 3.0 m -> v_max=0.88 m/s
usable field 4.0 m -> v_max=1.16 m/s
usable field 5.5 m -> v_max=1.54 m/s
```

Two design insights follow. The person-approach term dominates at higher speeds, and the achievable speed is bounded by the largest protective field the scanner can reliably supply. The values above are illustrative inputs, so replace them with measured response times and worst-case decelerations. Safety scanner protective field ranges differ by model, so use the manufacturer's certified data.

#### Field switching

A single large field would force constant nuisance stops at low speed in tight spaces. Real vehicles switch among pre-validated **field sets** based on speed, steering direction, and zone. The safe pattern is:

- Choose the **smallest field set that still covers the current speed plus a measurement margin**.
- If the speed signal is invalid, missing, or above the highest validated set, **fall back to the safest behavior**, which is a stop (or the largest field).
- The switching signals must come from safety-rated sources with dual-channel or safe-bus transmission, because a wrong field is a dangerous failure.

**Example**

This illustrates the selection logic. In a real system it runs in the certified safety controller with redundant, safety-rated speed inputs, not in application software.

```python
import math

# (max_speed_mps, field_length_m), each validated against the sizing analysis
FIELD_SETS = [(0.5, 2.0), (0.8, 3.0), (1.2, 4.5), (1.6, 6.0)]


def select_field(speed, margin=0.05):
    if speed is None or math.isnan(speed):
        return None                       # invalid input -> safe stop
    s = abs(speed) + margin
    for vmax, length in FIELD_SETS:
        if s <= vmax:
            return vmax, length
    return None                           # above validated range -> safe stop


for sp in (0.0, 0.40, 0.60, 0.79, 1.30, 1.58, float("nan")):
    sel = select_field(sp)
    text = f"field {sel[1]:.1f} m (set up to {sel[0]:.1f} m/s)" if sel else "SAFE STOP"
    print(f"speed={sp:4.2f} m/s -> {text}")
```

**Output**

```text
speed=0.00 m/s -> field 2.0 m (set up to 0.5 m/s)
speed=0.40 m/s -> field 2.0 m (set up to 0.5 m/s)
speed=0.60 m/s -> field 3.0 m (set up to 0.8 m/s)
speed=0.79 m/s -> field 4.5 m (set up to 1.2 m/s)
speed=1.30 m/s -> field 6.0 m (set up to 1.6 m/s)
speed=1.58 m/s -> SAFE STOP
speed= nan m/s -> SAFE STOP
```

Field shapes must also follow the **swept path** of the vehicle. When the vehicle steers or turns, the protective field is skewed toward the turn direction so that the area the vehicle will actually sweep is covered.

#### Speed and separation monitoring (concept)

Collaborative-robot guidance defines **speed and separation monitoring**, where the robot keeps a protective separation distance from people that depends on their speeds and the robot's stopping behavior:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

Here $S_h$ is the distance a person travels during the system's reaction and stopping time, $S_r$ the distance the robot travels during its reaction time, $S_s$ the robot's stopping distance, $C$ the intrusion distance, and $Z_d$ and $Z_r$ the position uncertainties of the person and the robot. The protective field equation above is a simplified relative of this idea. Use it as a mental model, and follow the formal procedure in the standard that applies to your product.

#### Coverage and detection pitfalls

- **Blind zones:** corners, areas behind pillars, regions beside the vehicle where scanners have no coverage, and gaps between scanners. Mount scanners so their fields overlap and cover the full swept path, including the sides during turns.
- **Reversing and sideways motion:** a vehicle that drives backward or laterally needs detection in that direction.
- **Overhanging or elevated loads:** a scan plane near the floor does not see a shelf edge or arm that sticks out at chest height. Add sensors or design the load envelope accordingly.
- **Ramps and floor slope:** a tilted scan plane can hit the floor or miss legs. Use tilt compensation, ramp-specific field sets, or lower speeds.
- **Fallen or crouching persons and small people:** confirm that detection covers them, particularly in hospitals, retail, and public areas.
- **Reflective, transparent, and dark surfaces:** glass, polished floors, and black clothing can degrade performance, so validate on the real site.
- **Contamination:** dust or condensation on the scanner window reduces detection. Use scanners with window contamination monitoring and schedule cleaning.
- **Nuisance stops:** overly large fields or poorly tuned zones cause frequent stops that tempt operators to bypass safeguards. Track the protective stop rate as a safety-relevant metric, since bypass attempts are a foreseeable misuse.

### Stopping, Braking, and Safe States

**Drive safety functions.** Modern drives include integrated functions from IEC 61800-5-2: STO removes torque, SS1 decelerates in a controlled way and then triggers STO, SLS enforces a speed limit, and SBC controls the brake safely. A protective stop typically combines controlled deceleration with brake application at standstill.

**Deceleration must be guaranteed, not nominal.** The value used for $a$ in the field calculation is the **worst-case achievable deceleration**, which depends on:

- payload (mass and center of gravity),
- floor friction (dry, wet, dusty, sealed concrete),
- slope (downhill braking),
- brake wear and temperature,
- battery state, if regenerative braking contributes (regeneration cannot be relied on if power fails).

**Deceleration also has an upper limit.** Braking too hard can shift or tip the load or the vehicle. A load resting on the vehicle by friction slides if deceleration exceeds $\mu_s g$, where $\mu_s$ is the static friction coefficient. The vehicle tips over its front edge if deceleration exceeds roughly $g\,x/h$, where $x$ is the horizontal distance from the center of gravity to the tipping edge and $h$ is the center-of-gravity height. The safe stopping deceleration is therefore bounded from above and below. The design must guarantee a stopping distance short enough to protect people and gentle enough to keep loads and the vehicle stable.

**Loss of power and loss of control.** The safe state after power loss should be **brakes applied** (spring-applied, electrically released). Loss of communication with a safety component, a scanner fault, or a controller fault must drive the system to the safe state and not leave it running on stale data.

**Brake testing.** Brake capability degrades silently. Periodic automatic brake tests (holding torque checks at startup or on a schedule) are widely used to detect degradation before it invalidates the stopping-distance assumption.

**Restart behavior.** Restart logic is a safety decision:

- After an emergency stop, restart requires a **deliberate manual reset** at the vehicle or a controlled location.
- After a protective stop from personnel detection, automatic restart is common once the field is clear, often with a short delay and a visible or audible pre-motion warning.
- After bumper contact or a safety fault, a manual acknowledgement is commonly required [Unverified: check the exact restart rules in the applicable standard].

### Passive Design and Contact Mitigation

Passive measures work even when every electronic safeguard fails.

- **Low mass and low center of gravity** reduce energy and tipping risk.
- **Rounded edges, soft covers, and shrouded wheels** reduce injury from unavoidable contact.
- **No exposed pinch points** between body, load, and wheels.
- **Bumpers and safety edges** stop the vehicle on contact and reduce crushing force. A bumper must detect contact quickly enough and the vehicle must stop within the bumper's travel [Inference: verify the bumper's over-travel against measured stopping distance].
- **Skirts and low-level sensing** protect feet.
- **Load envelopes:** define the maximum allowed payload footprint and height, and verify that the fields and sensors cover it.
- **Visual conspicuity:** contrasting colors and lighting help people see the vehicle.

### Mobile Manipulators and Special Payloads

An AMR carrying a robot arm adds the hazards of a manipulator: a reach envelope, joint speeds, pinch points, and gripper forces. Design guidance includes:

- Treat the **arm's reachable volume as a separate hazard zone** with its own detection and stopping.
- **Stow the arm** in a safe, compact posture while driving.
- Use **safety-rated monitoring** of joint positions, speeds, and forces, and disable arm motion when a person is inside the reach envelope unless a collaborative mode has been assessed for that scenario.
- Follow industrial robot and collaborative-operation standards (ISO 10218 and related guidance) in addition to mobile robot standards [Unverified: check how your applicable standards divide responsibility between the base and the arm].

Other special payloads include tugged carts (their swept path and length change the field geometry), forklift-style AMRs (fork tips and lifted loads), and open trays (spill hazards). Each requires its own hazard analysis.

### Operating Modes and Special Situations

| Situation | Safety design points |
| --- | --- |
| Manual driving (joystick or pendant) | Deliberate mode entry, visible mode indicator, reduced speed, hold-to-run enabling device, and safeguards stay active unless the assessment allows otherwise |
| Remote assistance or teleoperation | Local protective functions must continue to operate independently of the remote link, and the remote operator cannot override safety-rated stops |
| Maintenance and service | Lockout/tagout, stored-energy release, a safe maintenance mode with restricted motion, and prevention of remote start |
| Commissioning and mapping | Reduced speed, restricted zones, trained staff only, and safety parameters locked until validated |
| Charging and battery swap | Touch-safe contacts, ventilation, separation from routes, and protection against thermal events |
| Elevators and doors | Door pinch protection, occupancy rules for elevators, and communication between vehicle, door, and elevator controllers that fails safe |
| Fire alarm or evacuation | Defined behavior (stop, or move to designated safe parking), with no blocking of escape routes |
| Power loss or network loss | Brakes hold, safety functions remain active on local power, and the vehicle does not depend on the network for safety |
| Mixed traffic with manual vehicles | Intersection rules, visibility, speed limits, and explicit right-of-way conventions |
| Outdoor or ramp operation | Weather effects on sensors and friction, slope-specific field sets, and speed limits |

### Fleet, Communication, and Cybersecurity

- **Safety must not depend on the fleet manager, the network, or the cloud.** Fleet software can improve traffic flow and avoid conflicts, but every safety function must work locally when the network is down.
- **Wireless emergency stop** systems, when used, need safety-rated communication with monitoring and a defined reaction to link loss. They supplement, and do not replace, the vehicle-mounted emergency stop.
- **Safety-rated communication** between safety devices uses certified safety protocols (for example, CIP Safety, PROFIsafe, or FSoE) that detect corruption, delay, and repetition [Inference: choose per your controller platform].
- **Protect safety parameters.** Field geometry, speed limits, and thresholds should be write-protected, versioned, and verified with checksums or signatures. Any change to them is a **modification of a safety function** that requires re-validation.
- **Cybersecurity** affects safety when an attacker or a mistaken update could alter behavior. IEC 62443 gives an industrial framework, and further guidance exists on the interaction of security and functional safety (verify the current documents).
- **Communicate intent to nearby people** with lights, sounds, and consistent signals. These cues improve cooperation and reduce nuisance stops but never replace protective functions.

### Verification and Validation

Validation demonstrates that the safety functions achieve the required performance in the real installation. ISO 13849-2 and the applicable product standard describe the process, and test methods are documented in the safety case.

| Test | Purpose | Notes |
| --- | --- | --- |
| Stopping distance and time | Confirm the assumptions behind field sizing | Test at maximum speed with worst-case payload, slope, floor condition, and brake wear, and repeat to capture variance |
| Detection capability | Confirm the scanner detects the specified test pieces | Test at several distances, angles, heights, speeds, and with low-reflectance targets |
| Field switching | Confirm the right field is active for every speed and direction | Include transitions and invalid-input cases |
| Fault injection | Confirm safe-state reaction to faults | Disconnect scanner cables, block or contaminate windows, drop communication, corrupt speed signals, and remove power |
| Emergency stop | Confirm each device stops the vehicle | Test every button and the wireless E-stop, if fitted |
| Restart behavior | Confirm no unexpected motion | Test after each stop type |
| Environmental robustness | Confirm performance under real conditions | Lighting, reflective floors, glass, dust, temperature, EMC, and vibration |
| Human-in-the-loop trials | Confirm that people can interpret and work with the system | Include untrained users and realistic distractions |
| Periodic proof tests | Confirm continued performance | Brake tests, scanner cleaning and function checks, and regular re-verification of safety parameters |

**Management of change.** Revalidate when any of the following changes: layout or routes, payloads, speeds, floor surface, software or firmware affecting safety functions, or hardware components. Log every change with an owner and an approval.

**Documentation** (the safety case) typically includes the risk assessment, the safety requirements specification, architecture and component certificates, calculations (PL or SIL, field sizing), validation reports, operating instructions, and maintenance plans.

**Operational metrics** to monitor after deployment:

| Metric | Why it matters |
| --- | --- |
| Protective stops per operating hour or per kilometer | High rates signal poor layout or tuning and encourage bypass |
| Near-miss and incident reports | Feed back into the risk assessment |
| Safeguard bypass or tamper events | Indicate design or procedure problems |
| Stopping-distance margin trend | Detects brake or floor degradation |
| Time spent in mixed zones | Measures exposure |
| Safety-parameter integrity checks | Detects unauthorized change |

### Common Pitfalls

- **Treating the navigation stack as a safety system** and letting perception or planning errors bypass a protective function.
- **Using the nominal deceleration instead of the worst case,** which yields a protective field that is too short.
- **Ignoring the person's motion** during the stopping time.
- **Coverage gaps:** blind sides, rear, overhanging loads, and ramps.
- **Non-safety-rated inputs to safety functions,** such as field selection from an unverified localization estimate.
- **Software-only emergency stop.**
- **Frequent nuisance stops,** which lead to defeated safeguards.
- **Skipping revalidation** after changing layout, payload, speed, or firmware.
- **Untested fault reactions,** where the design assumes a safe-state reaction that was never verified.
- **Ignoring foreseeable misuse,** such as riding on vehicles or blocking sensors.
- **Relying on training and signage alone** where a physical or engineered measure is feasible.
- **Assuming compliance transfers between sites,** since floors, lighting, traffic, and workers differ.

**Key Points**

- Shared workspace safety is a lifecycle process: define limits, identify hazards, estimate risk, reduce risk in the order of inherently safe design, safeguarding, and information for use, then verify and manage change.
- Safety functions run in an independent, safety-rated layer that can override the autonomy stack, and they fail into a defined safe state.
- Layout, speed, and mass are primary risk-reduction tools. Kinetic energy scales with $v^2$.
- Protective field length comes from response time, worst-case deceleration, person approach speed, and margin, and it limits the safe speed for a given scanner range.
- Field switching must use safety-rated inputs and fall back to the most conservative behavior when inputs are invalid.
- Emergency stop, brakes, and restart logic are hardware-level responsibilities and never depend on the network or the fleet software.
- Validation requires measured stopping distances, detection tests, fault injection, and periodic proof tests, and any change to safety-relevant parameters requires revalidation.
- Numeric values, PL targets, and regulatory dates in this content vary by standard edition, region, and application, so verify them with a qualified safety engineer.

**Conclusion**

Safe human-AMR coexistence comes from layered, independent measures: a layout that limits exposure, a vehicle that limits energy, safety-rated detection and stopping that limit contact, and procedures and evidence that keep those measures effective over time. The design depends on realistic assumptions, particularly worst-case stopping behavior and foreseeable human behavior, and on validating the assumptions in the actual installation. Because standards, thresholds, and legal requirements differ by jurisdiction and edition, every safety concept should be reviewed against current documents and approved by qualified safety professionals before deployment.

**Related Topics**

- Functional safety fundamentals (PL, SIL, categories, diagnostic coverage, and common-cause failure)
- Safety-rated sensing and certification of laser scanners, 3D sensors, and radar
- Robot-to-human communication signals for intent and awareness
- Human-aware and socially compliant navigation
- Speed and separation monitoring and power-and-force limiting for mobile manipulators
- Fault detection and anomaly monitoring for safety-relevant sensors
- Interface design for operators and alarm management
- Traffic management, intersection control, and fleet coordination
- Lockout/tagout and maintenance safety for mobile robots
- Cybersecurity for industrial robots (IEC 62443) and safety-security interaction