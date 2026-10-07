## Sensor and Safety System Integration


Sensor and safety system integration is the engineering discipline of combining perception hardware (safety scanners, cameras, force/torque sensors, proximity devices), safety logic (safety controllers, safety relays, safety-rated robot functions), and actuators (robot drives, brakes, grippers, tooling) into a single verified system that keeps people safe while preserving productivity in a Human-Robot Collaboration (HRC) cell. Integration is where most real-world safety defects originate: individual components may be certified, yet the assembled system fails to meet its required safety performance because of wiring errors, incorrect parameterization, unaccounted response times, sensor blind spots, or unvalidated software changes. This reference covers sensor technologies, safety architectures, functional safety calculation, sensor fusion, integration workflow, validation, and operational lifecycle management.

### Safety Function Architecture: Sensor, Logic, Actuator

Every safety function is a chain of three subsystems. The achieved safety performance is limited by the chain as a whole, not by its best component.

```mermaid
flowchart LR
    subgraph SENSE[Input Subsystem]
        S1[Safety laser scanner]
        S2[Light curtain]
        S3[E-stop and enabling device]
        S4[Safety camera / radar]
    end
    subgraph LOGIC[Logic Subsystem]
        L1[Safety controller / safety PLC / safety relay]
    end
    subgraph ACT[Output Subsystem]
        A1[Safe torque off STO]
        A2[Safe stop SS1 / SS2]
        A3[Safely limited speed SLS]
        A4[Brake control SBC]
    end
    S1 --> L1
    S2 --> L1
    S3 --> L1
    S4 --> L1
    L1 --> A1
    L1 --> A2
    L1 --> A3
    L1 --> A4
    A1 --> R[Robot drives and brakes]
    A2 --> R
    A3 --> R
    A4 --> R
```

**Key Points**

- A **safety function** is a specified behavior, such as "when a person enters zone 1, the robot stops before the person can reach the hazard."
- Safety functions are identified by risk assessment (ISO 12100) and each is assigned a required Performance Level (PLr, ISO 13849-1) or Safety Integrity Level (SIL, IEC 62061 / IEC 61508).
- Robot-side safety functions defined in IEC 61800-5-2 include STO (safe torque off), SS1/SS2 (safe stop 1/2), SOS (safe operating stop), SLS (safely limited speed), SLP (safely limited position), SBC (safe brake control), and SDI (safe direction). Availability varies by robot vendor.

### Safety-Rated Sensor Technologies

| Sensor | Principle | Strengths | Limitations | Typical HRC Role |
| --- | --- | --- | --- | --- |
| **2D safety laser scanner** | Time-of-flight scan in a plane; configurable protective and warning fields | Wide coverage, mature, certified (Type 3 per IEC 61496-3 commonly) | Planar detection; low-lying or overhead objects can be missed; reflective/dusty environments affect performance | Floor-level area monitoring for SMS and SSM |
| **Safety light curtain / grid** | Multiple infrared beams between emitter and receiver | Precise boundary, fast response | Fixed geometry; alignment; needs mounting on both sides | Access openings, handover windows |
| **3D safety camera (stereo / time-of-flight)** | Volumetric depth sensing with safety-rated evaluation | Monitors volumes, flexible dynamic zones | Higher cost; lighting, surface reflectivity, and calibration dependence | Dynamic SSM, complex cells |
| **Safety radar** | Radio-frequency reflection and Doppler | Robust to dust, smoke, and light | Lower spatial resolution | Harsh or dirty environments |
| **Safety mat / floor sensor** | Pressure or contact detection | Simple presence detection | Wear; floor plane only | Zone presence detection |
| **Capacitive / proximity skin** | Electric-field change near conductive body | Detects approach before contact, on the robot surface | Range in the centimeter range; environmental sensitivity | Close-range slowdown, collision avoidance |
| **Force/torque sensor** | Strain-based multi-axis load measurement | Contact detection and hand-guiding | Non-safety-rated unless specifically certified; drift and temperature effects | PFL contact monitoring, hand guiding |
| **Joint torque / current monitoring** | Motor current or joint torque sensors | Integrated, no external hardware | Detects contact only after it occurs | Power and force limiting |
| **Safety-rated encoders** | Dual-channel position feedback | Enables SLS, SLP, SOS | Requires certified drive/encoder combination | Speed and position monitoring |
| **Enabling device / e-stop** | Three-position switch, mushroom-head stop | Direct human control | Human factors: defeat and misuse | Manual operation and emergency stopping |

**Key Points**

- **Certification matters.** Only sensors certified to the relevant product standard (for example IEC 61496 for electro-sensitive protective equipment, IEC 62061/ISO 13849 compatible data) may be used as the input of a safety function. General-purpose sensors, even accurate ones, are not safety devices.
- **Diagnostic coverage (DC)** and **response time** are declared in the sensor's safety data sheet and feed directly into the calculation of the overall safety function.
- **Diversity**: combining different sensing principles (for example a scanner plus a radar) reduces common-cause failure exposure.

### Safety Controllers and Logic Options

| Option | Description | Best For | Considerations |
| --- | --- | --- | --- |
| **Safety relay / module** | Fixed-function hardwired logic with force-guided contacts | Simple cells with few safety functions | Limited flexibility; wiring grows with complexity |
| **Configurable safety controller** | Programmable safety logic with dual-channel I/O and function blocks | Cells with multiple zones, muting, and modes | Requires certified engineering tool and validated configuration |
| **Safety PLC (F-CPU)** | Safety-rated PLC integrated with standard PLC platform | Line-level integration with safety fieldbus | Safety and standard programs must remain separated; checksums and password control |
| **Robot-integrated safety controller** | Safety logic inside the robot controller (configurable safety I/O, safety planes, speed limits) | Cobots with built-in safety configuration | Parameter set must be validated and protected by checksum; capabilities vary by vendor |
| **Safety-rated networked I/O** | Distributed safety I/O over PROFIsafe, CIP Safety, or FSoE | Large cells, reduced wiring | Correct F-addressing, watchdog times, and black-channel parameterization |

**Key Points**

- Two-channel (1oo2) architectures with cross-monitoring are typical for PL d and above. Single-channel architectures are rarely sufficient for HRC functions.
- Safety logic should be **as simple as the risk assessment permits**. Every additional condition is more to specify, test, and maintain.
- Keep **safety logic separate from standard control logic**, with a clearly defined and minimal exchange of non-safety status information from the safety controller to the PLC.

### Functional Safety Calculation

#### Performance Level (ISO 13849-1)

A safety function's achieved Performance Level depends on architecture category (B, 1, 2, 3, 4), mean time to dangerous failure ($MTTF_d$), diagnostic coverage ($DC_{avg}$), and common cause failure (CCF) measures. For a series chain of subsystems, the resulting dangerous failure rate can be estimated by summing the subsystem contributions:

$$PFH_d = \sum_{i=1}^{n} PFH_{d,i}$$

where $PFH_{d,i}$ is the probability of dangerous failure per hour of subsystem $i$ (sensor, logic, actuator). The mapping from $PFH_d$ to a Performance Level follows the standard's table; commonly cited bands are:

| PL | Average probability of dangerous failure per hour (1/h) |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

**Example**

A speed and separation monitoring function uses a scanner, a safety controller, and the robot's safe stop function with declared values:

| Subsystem | $PFH_d$ (1/h) |
| --- | --- |
| Safety laser scanner | $2.0 \times 10^{-8}$ |
| Safety controller | $1.5 \times 10^{-8}$ |
| Robot safe stop (STO/SS1 path) | $3.0 \times 10^{-8}$ |

$$PFH_d = 2.0 \times 10^{-8} + 1.5 \times 10^{-8} + 3.0 \times 10^{-8} = 6.5 \times 10^{-8}$$

**Output**

$6.5 \times 10^{-8}$ per hour falls in the PL e band ($\geq 10^{-8}$ to $< 10^{-7}$). These values are illustrative only. Real values must come from manufacturer safety data sheets, and PL assignment also requires meeting the architecture, diagnostic coverage, and systematic capability requirements of the standard, not the $PFH_d$ number alone.

#### Response Time Budget

The total response time of a sensor-based safety function bounds the protective separation distance. For a safety function stopping the robot on detection:

$$T_{total} = T_{sensor} + T_{logic} + T_{network} + T_{robot,react} + T_{stop}$$

where $T_{sensor}$ is the sensor's output switching time (including any configured filtering or multiple-sample settings), $T_{logic}$ is the safety controller cycle and processing time, $T_{network}$ is any safety-bus delay including the safety watchdog budget, $T_{robot,react}$ is the robot's internal reaction latency, and $T_{stop}$ is the mechanical stopping time.

**Example**

| Element | Time (ms) |
| --- | --- |
| Scanner response (declared) | 100 |
| Safety controller processing | 20 |
| Safety bus transit | 10 |
| Robot reaction latency | 15 |
| Robot stopping time (worst case) | 250 |

$$T_{total} = 100 + 20 + 10 + 15 + 250 = 395\ \text{ms}$$

**Output**

The total response is 395 ms. This total feeds directly into the separation distance calculation, since the human is assumed to keep approaching during this interval. The figures are illustrative; each term must be taken from device documentation or measured.

#### Minimum Distance to a Detection Device (ISO 13855)

For electro-sensitive protective equipment positioned to stop hazardous motion before a person reaches the hazard, ISO 13855 gives a general form:

$$S = (K \cdot T) + C$$

where $S$ is the minimum distance from the detection zone to the hazard (mm), $K$ is the approach speed (commonly 1600 mm/s for walking approach, 2000 mm/s in some cases; verify the value required for the application), $T$ is the total stopping response time (s), and $C$ is an additional distance depending on the detection capability and possible reach into the protective field.

**Example**

Using $K = 1600$ mm/s, $T = 0.395$ s, and an assumed $C = 850$ mm (illustrative value used for certain detection-capability cases):

$$S = (1600 \times 0.395) + 850 = 632 + 850 = 1482\ \text{mm}$$

**Output**

The protective field edge would need to be about 1.48 m from the hazard. The $C$ term and $K$ value depend on the detection capability (for example, 30 mm vs. 70 mm resolution) and the installation geometry, so the standard's exact provisions must be consulted for a real design. Reducing $T$ (faster sensor, lower robot speed, better brakes) directly reduces the required distance.

### Sensor Placement and Coverage Design

#### Geometric Considerations

- **Field of view and blind spots**: identify areas the sensor cannot see due to occlusion by the robot, workpiece, fixtures, or the operator's own body.
- **Mounting height**: a 2D scanner mounted low (commonly 150 to 300 mm above the floor, depending on detection capability and the applicable standard) detects legs and feet but can miss crawling or reaching bodies; higher or additional scanners may be needed.
- **Angled or overhead mounting** for 3D sensing to cover the workspace volume.
- **Overlapping fields** between sensors to avoid unmonitored gaps and to provide redundancy.
- **Reflectivity and environment**: shiny surfaces, sunlight, dust, and steam can degrade optical sensors; assess under worst-case conditions.

```mermaid
flowchart TD
    A[Define hazard zones from risk assessment] --> B[Select sensing principle per zone]
    B --> C[Model geometry and occlusions]
    C --> D{All approach paths covered?}
    D -- No --> E[Add or reposition sensors / add diversity]
    E --> C
    D -- Yes --> F[Calculate protective distance from total response time]
    F --> G[Configure fields and speed zones]
    G --> H[Validate with test objects and worst-case approach]
    H --> I{Meets requirements?}
    I -- No --> C
    I -- Yes --> J[Document and lock configuration]
```

#### Protective and Warning Fields

Safety scanners typically support multiple field sets that can be switched by the safety controller depending on robot mode and position:

| Field | Purpose | Reaction |
| --- | --- | --- |
| **Warning field** | Early awareness | Slow robot (via non-safety or safety-rated speed reduction), light/sound indicators |
| **Protective field 2 (outer)** | Speed reduction boundary | Safely limited speed (SLS) activated |
| **Protective field 1 (inner)** | Stopping boundary | Protective stop (SS1/SS2 or STO) |

Field switching (simultaneous monitoring cases) must itself be safety-rated and use dual-channel or encoded inputs, with defined transition times so no unmonitored interval occurs.

### Integration Patterns for Collaborative Modes

| Collaborative Mode | Sensors and Safety Functions | Integration Notes |
| --- | --- | --- |
| **Safety-rated monitored stop** | Scanner or light curtain input to protective stop of the robot | Define automatic vs. manual restart; ensure the robot's monitored standstill (SOS) is safety-rated |
| **Hand guiding** | Enabling device, hand-guiding handle with force sensing, safely limited speed | Handle force sensing must be part of a safety function or supervised by the safe speed limit; require deliberate activation |
| **Speed and separation monitoring** | Scanner/3D camera zone data, safely limited speed, protective stop, calculated separation distance | Zone switching synchronized with robot speed; verify stopping distance at worst-case payload |
| **Power and force limiting** | Joint torque/current monitoring, safe speed and force limits, compliant tooling | Contact force and pressure validated by measurement at each credible contact location |

### Sensor Fusion and Non-Safety Perception

Collaborative applications often add non-safety perception (vision, force sensing, intent prediction) to improve productivity. These layers can assist but must not replace certified safety functions.

#### Layered Approach

1. **Safety layer**: certified sensors and safety controller, deterministic, minimal, validated. Always has final authority to stop.
2. **Performance layer**: non-safety sensors (vision, LiDAR, wearable trackers) that shape robot behavior for smoother operation, higher throughput, and better legibility.
3. **Application layer**: task planning, human-intent prediction, and adaptive scheduling.

**Key Points**

- The performance layer may **reduce speed earlier** or **plan around** a person, but the safety layer independently guarantees protection if the performance layer fails.
- Fusing non-safety sensor data into a safety decision requires that the fused subsystem meet the required PL/SIL as a whole, which is typically demanding and requires certified components and validated algorithms.
- [Inference] Machine-learning-based perception (for example, neural network person detection) is generally difficult to certify for safety functions because of verification and systematic-capability challenges; treating it as a performance-layer aid is the common conservative design.

#### Simple Fusion Estimate for Human Position

A non-safety Kalman-style estimator can fuse a scanner and camera position measurement. For two independent measurements $z_1, z_2$ of the same position with variances $\sigma_1^2, \sigma_2^2$, the minimum-variance combined estimate is:

$$\hat{x} = \frac{\sigma_2^2 z_1 + \sigma_1^2 z_2}{\sigma_1^2 + \sigma_2^2}, \qquad \sigma_{\hat{x}}^2 = \frac{\sigma_1^2 \sigma_2^2}{\sigma_1^2 + \sigma_2^2}$$

**Example**

Scanner reads $z_1 = 1.20$ m with $\sigma_1 = 0.05$ m; camera reads $z_2 = 1.28$ m with $\sigma_2 = 0.10$ m.

$$\hat{x} = \frac{(0.01)(1.20) + (0.0025)(1.28)}{0.0025 + 0.01} = \frac{0.012 + 0.0032}{0.0125} = 1.216\ \text{m}$$



$$\sigma_{\hat{x}}^2 = \frac{(0.0025)(0.01)}{0.0125} = 0.002\ \text{m}^2,\quad \sigma_{\hat{x}} \approx 0.0447\ \text{m}$$

**Output**

The fused estimate is 1.216 m with standard deviation about 4.5 cm, tighter than either sensor alone. This improves smoothness of non-safety speed modulation but does not change the safety-rated protective distances.

**Illustrative Code: Performance-Layer Speed Scaling with Independent Safety Layer**

The following is illustrative logic. The safety layer must be implemented in certified safety hardware/software; only the performance layer belongs in general-purpose code.

```python
import numpy as np

def fuse(z1, s1, z2, s2):
    """Minimum-variance fusion of two scalar distance measurements."""
    w1, w2 = 1/s1**2, 1/s2**2
    x = (w1*z1 + w2*z2) / (w1 + w2)
    s = (1/(w1 + w2))**0.5
    return x, s

def performance_speed_limit(dist_m, sigma_m, s_p_m, v_max=1.0, v_min=0.1, margin_sigma=3.0):
    """
    Non-safety speed suggestion. Conservative: subtract margin_sigma * sigma from distance.
    s_p_m: protective separation distance computed and validated by the safety design.
    """
    effective = dist_m - margin_sigma * sigma_m
    if effective <= s_p_m:
        return 0.0                       # request stop; safety layer remains the authority
    span = 1.5                           # ramp-up distance (m) beyond s_p
    scale = min(1.0, (effective - s_p_m) / span)
    return max(v_min, v_max * scale)

x, s = fuse(1.20, 0.05, 1.28, 0.10)
v = performance_speed_limit(x, s, s_p_m=0.88)
print(f"fused distance = {x:.3f} m, sigma = {s:.3f} m, suggested speed = {v:.2f} m/s")
```

**Output**



```
fused distance = 1.216 m, sigma = 0.045 m, suggested speed = 0.22 m/s
```

The suggested speed is a productivity aid only. The certified safety function independently enforces the safely limited speed and protective stop.

### Safety Communication and Networking

When sensors and logic are distributed, safety data travels over a **black channel**: the standard network is treated as untrusted, and the safety protocol layer detects corruption, loss, repetition, insertion, incorrect sequence, delay, and masquerading.

| Protocol | Network | Key Mechanisms |
| --- | --- | --- |
| **PROFIsafe** | PROFINET, PROFIBUS | Consecutive number, CRC, F-watchdog, F-source/destination addresses |
| **CIP Safety** | EtherNet/IP, DeviceNet | Safety network number, time stamps, CRC, connection watchdog |
| **FSoE** | EtherCAT | Connection ID, sequence number, CRC, watchdog |
| **openSAFETY** | POWERLINK, others | Safety domain, CRC, time-based supervision |

**Key Points**

- The safety watchdog time must exceed worst-case network delay plus jitter but be as short as the application allows, since it contributes directly to $T_{network}$.
- Every safety device needs a unique safety address; address duplication or misconfiguration is a classic commissioning error.
- After device replacement, safety parameters and addresses must be re-verified and the function revalidated as required by the procedure.
- Non-safety network faults (congestion, cable defects) should lead to safe-state transitions via the protocol timeouts, not to undefined behavior. Test this explicitly.

### Integration Workflow

```mermaid
flowchart TD
    A[Risk assessment and hazard identification ISO 12100] --> B[Define safety functions and required PL / SIL]
    B --> C[Safety requirements specification SRS]
    C --> D[Select certified sensors, logic, and actuators]
    D --> E[Design architecture and calculate PFH_d and response time]
    E --> F[Design layout, wiring, and network]
    F --> G[Implement safety configuration and logic]
    G --> H[Verification: review, simulation, checks against SRS]
    H --> I[Commissioning tests and validation]
    I --> J{All safety functions pass?}
    J -- No --> K[Correct design or configuration]
    K --> G
    J -- Yes --> L[Technical file, sign-off, and release]
    L --> M[Operation, periodic testing, change management]
    M -->|change in tool, payload, layout, or software| A
```

**Key Steps in Detail**

1. **Safety Requirements Specification (SRS).** For each safety function record: the triggering event, the required safe state, response time limit, required PL/SIL, operating modes in which it applies, reset behavior, and fault reaction.
2. **Component selection.** Verify certifications, environmental ratings (temperature, IP rating, vibration), mounting requirements, and declared safety data. Confirm compatibility between sensors and controllers (for example, OSSD output type and testing pulses).
3. **Architecture and calculation.** Produce the safety function block diagram, compute $PFH_d$ and PL or SIL, and compute response times and protective distances.
4. **Wiring and installation.** Follow IEC 60204-1 for electrical equipment, separate safety wiring from power cables to limit EMC coupling, use shielded and correctly terminated cables, and apply anti-tamper mounting.
5. **Configuration.** Use the certified engineering tool. Document the parameter set, record checksums, and protect configuration with passwords and role access.
6. **Verification and validation.** Verification confirms the implementation matches the specification; validation confirms the system achieves the safety goals in the real application.

### Validation and Testing

#### Functional Test Matrix (Example)

| Test | Method | Pass Criterion |
| --- | --- | --- |
| Protective field detection | Move standard test piece (for example a cylinder of the declared detection capability) through field edges at multiple heights and angles | Robot stops each time within the calculated distance |
| Warning/speed zone transitions | Approach at walking speed from multiple directions | Speed reduced before protective field; no unmonitored gap during field switching |
| Response time measurement | Instrument the sensor output and the robot stop with a scope or logger | Measured $T_{total}$ does not exceed the value used in the distance calculation |
| Stopping distance and time | Measure at maximum payload, tool mass, speed, and worst-case posture | Values within those used in design; margin documented |
| E-stop and enabling device | Actuate each device individually and in combination | Correct stop category; robot cannot restart without deliberate reset |
| Fault injection | Disconnect one sensor channel, short channels, remove safety bus cable, power cycle | System enters or remains in safe state; fault reported |
| Restart behavior | Clear protective stop with and without reset | Restart only as specified (manual reset where required) |
| Muting or bypass (if used) | Trigger with valid and invalid sequences | Bypass only in defined conditions; time-limited; indicated |
| Contact force and pressure (PFL) | Measurement device at each credible contact point | Values within the body-region limits from the applicable standard |
| Configuration integrity | Compare checksum against documented value | Match; unauthorized changes detected |

**Key Points**

- Test with the **worst-case** configuration: heaviest payload, fastest speed, longest tool, and hottest or coldest operating condition, since these lengthen stopping times.
- Test **as installed**, not just on the bench; mounting, reflections, and cabling matter.
- Record all test results with instrument identification, date, tester, and software/parameter versions in the technical file.

#### Test Objects and Detection Capability

Electro-sensitive protective equipment is specified with a **detection capability** (the smallest object reliably detected, such as 30 mm for finger/hand, 40 mm, 70 mm for leg/body per typical classes). Validation uses a test piece of the declared diameter positioned at boundary locations, since a device configured for body detection will not detect a hand-sized object and must not be used where hand protection is required.

### Human Factors and Anti-Tampering

- **Foreseeable misuse** (ISO 12100): plan for operators who tape over sensors, wedge doors, bypass zones, or bump into reflective surfaces to speed up work. Frequent nuisance stops raise the incentive to defeat safeguards.
- **Reduce nuisance trips** through careful field sizing from measured distances, sensor placement that avoids passing traffic, and clear operator guidance, instead of oversized fields.
- **Indicators**: use clear, consistent status indication (beacon colors, floor markings, projected zone boundaries), with conventions varying by site and standard.
- **Tamper resistance**: tamper-proof fasteners, sealed configuration, sensor position monitoring (some scanners detect misalignment or contamination and can trigger a safe state).
- **Restart design**: automatic restart is acceptable only where the risk assessment permits and the operator can see that the hazardous zone is clear; otherwise require a deliberate manual reset from a location with a good view of the zone.

### Diagnostics, Maintenance, and Lifecycle

| Activity | Purpose | Typical Trigger |
| --- | --- | --- |
| Startup self-test / proof test | Verify sensors and safety outputs function | Each power-up or shift start, per procedure |
| Periodic functional test | Detect degradation not covered by automatic diagnostics | Interval defined by risk assessment, manufacturer data, and local rules |
| Brake and stopping-distance check | Detect brake wear that lengthens $T_{stop}$ | Scheduled; after collisions or maintenance |
| Sensor cleaning and alignment check | Prevent contamination-induced false detection or failure to detect | Scheduled per environment |
| Configuration audit | Confirm safety parameters and checksums unchanged | After any service, software update, or incident |
| Revalidation | Reestablish safety after a change | New tool, payload, layout change, sensor replacement, firmware update |

**Key Points**

- Any change that affects the risk profile requires reassessment and revalidation. Firmware updates to safety devices can alter timing or behavior and are a frequently overlooked change.
- Log safety events (protective stops, resets, mode changes, faults) with timestamps for root-cause analysis and trend detection. Time-synchronize devices.
- Track **stopping-distance drift** over time, since increasing values silently erode the protective distance margin.
- Maintain spares of safety-critical devices and controlled procedures for their replacement and reparameterization.

### Example: Integrated Cell with Scanner, Robot Safety, and Safety Bus

**Scenario.** A cobot performs machine tending beside an operator. A safety laser scanner covers the approach side; a light curtain guards the loading opening; an e-stop and enabling device are provided. A safety PLC connects to the robot via PROFIsafe, and the robot's internal safety controller handles safely limited speed and protective stop.

**Safety Function List**

| ID | Function | Trigger | Safe State | Target PL |
| --- | --- | --- | --- | --- |
| SF1 | Emergency stop | E-stop pressed | STO / stop category 0 or 1 (per risk assessment) | e |
| SF2 | Protective stop on inner scanner field | Person enters field 1 | SS1/SS2 protective stop | d |
| SF3 | Safely limited speed on outer field | Person enters field 2 | SLS active | d |
| SF4 | Loading opening guard | Light curtain beam interrupted | Robot stops motion in loading zone | d |
| SF5 | Manual mode | Enabling device held in middle position | Reduced speed with hold-to-run | d |

The PL targets above are illustrative; real targets come from the project's risk assessment.

**Wiring and Signal Overview**

| Signal | From | To | Type |
| --- | --- | --- | --- |
| Scanner OSSD 1/2 (field 1) | Scanner | Safety PLC dual-channel input | Hardwired OSSD |
| Scanner field-set select | Safety PLC | Scanner | Dual-channel encoded inputs |
| Light curtain OSSD 1/2 | Curtain | Safety PLC | Hardwired OSSD |
| E-stop chain | E-stop devices | Safety PLC and robot safety input | Dual-channel, cross-monitored |
| SLS request | Safety PLC | Robot safety input (or PROFIsafe) | Safety-rated |
| Protective stop request | Safety PLC | Robot safety input (or PROFIsafe) | Safety-rated |
| Robot safety status | Robot | Safety PLC | Safety-rated feedback (e.g., safety outputs) |
| Non-safety status | Safety PLC | Standard PLC | Standard fieldbus bits (not safety-relevant) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" width="720" height="440" font-family="Arial, Helvetica, sans-serif">
<title>Sensor and Safety Integration Signal Flow (svg_diagram)</title>
<rect width="720" height="440" fill="#ffffff" />
<text x="360" y="26" font-size="16" font-weight="bold" text-anchor="middle">Sensor and Safety Integration Signal Flow (svg_diagram)</text>

<rect x="30" y="60" width="150" height="50" rx="6" fill="#e8daef" stroke="#7d3c98" stroke-width="1.5" />
<text x="105" y="82" font-size="12" font-weight="bold" text-anchor="middle">Safety Laser Scanner</text>
<text x="105" y="99" font-size="10" text-anchor="middle">OSSD1/2, field sets</text>
<rect x="30" y="130" width="150" height="50" rx="6" fill="#e8daef" stroke="#7d3c98" stroke-width="1.5" />
<text x="105" y="152" font-size="12" font-weight="bold" text-anchor="middle">Light Curtain</text>
<text x="105" y="169" font-size="10" text-anchor="middle">Loading opening</text>
<rect x="30" y="200" width="150" height="50" rx="6" fill="#e8daef" stroke="#7d3c98" stroke-width="1.5" />
<text x="105" y="222" font-size="12" font-weight="bold" text-anchor="middle">E-stop / Enabling</text>
<text x="105" y="239" font-size="10" text-anchor="middle">Dual channel</text>
<rect x="30" y="270" width="150" height="50" rx="6" fill="#ebedef" stroke="#566573" stroke-width="1.5" />
<text x="105" y="292" font-size="12" font-weight="bold" text-anchor="middle">Vision / F/T Sensor</text>
<text x="105" y="309" font-size="10" text-anchor="middle">Non-safety performance</text>

<rect x="270" y="110" width="170" height="130" rx="6" fill="#fadbd8" stroke="#c0392b" stroke-width="1.5" />
<text x="355" y="135" font-size="13" font-weight="bold" text-anchor="middle">Safety PLC</text>
<text x="355" y="155" font-size="10" text-anchor="middle">Zone logic, muting, modes</text>
<text x="355" y="171" font-size="10" text-anchor="middle">Dual-channel cross-check</text>
<text x="355" y="187" font-size="10" text-anchor="middle">PROFIsafe F-Host</text>
<text x="355" y="203" font-size="10" text-anchor="middle">Checksummed configuration</text>

<rect x="530" y="110" width="170" height="130" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="615" y="135" font-size="13" font-weight="bold" text-anchor="middle">Robot Controller</text>
<text x="615" y="155" font-size="10" text-anchor="middle">Safety I/O and SLS/SS1/STO</text>
<text x="615" y="171" font-size="10" text-anchor="middle">Safe brake control</text>
<text x="615" y="187" font-size="10" text-anchor="middle">Safe encoder feedback</text>
<text x="615" y="203" font-size="10" text-anchor="middle">Drives and brakes</text>

<rect x="270" y="300" width="170" height="60" rx="6" fill="#fdebd0" stroke="#b9770e" stroke-width="1.5" />
<text x="355" y="325" font-size="13" font-weight="bold" text-anchor="middle">Standard PLC</text>
<text x="355" y="343" font-size="10" text-anchor="middle">Sequencing (non-safety)</text>

<line x1="180" y1="85" x2="270" y2="140" stroke="#c0392b" stroke-width="2" />
<line x1="180" y1="155" x2="270" y2="160" stroke="#c0392b" stroke-width="2" />
<line x1="180" y1="225" x2="270" y2="190" stroke="#c0392b" stroke-width="2" />

<line x1="180" y1="295" x2="270" y2="325" stroke="#566573" stroke-width="2" stroke-dasharray="5,3" />

<line x1="440" y1="160" x2="530" y2="160" stroke="#c0392b" stroke-width="3" />
<text x="485" y="150" font-size="10" fill="#c0392b" text-anchor="middle">Safety bus</text>
<line x1="530" y1="200" x2="440" y2="200" stroke="#c0392b" stroke-width="2" />
<text x="485" y="215" font-size="10" fill="#c0392b" text-anchor="middle">Safe status</text>

<line x1="355" y1="240" x2="355" y2="300" stroke="#b9770e" stroke-width="2" stroke-dasharray="5,3" />
<text x="367" y="272" font-size="10" fill="#b9770e">Status only</text>

<line x1="440" y1="330" x2="615" y2="330" stroke="#b9770e" stroke-width="2" stroke-dasharray="5,3" />
<line x1="615" y1="330" x2="615" y2="240" stroke="#b9770e" stroke-width="2" stroke-dasharray="5,3" />
<text x="530" y="322" font-size="10" fill="#b9770e" text-anchor="middle">Standard fieldbus</text>

<line x1="40" y1="385" x2="80" y2="385" stroke="#c0392b" stroke-width="3" />
<text x="88" y="389" font-size="10">Safety-rated path</text>
<line x1="220" y1="385" x2="260" y2="385" stroke="#b9770e" stroke-width="2" stroke-dasharray="5,3" />
<text x="268" y="389" font-size="10">Non-safety path</text>
</svg>

### Configuration Management and Documentation

Safety systems depend as much on records as on hardware. A complete integration package includes:

- Risk assessment and risk reduction records
- Safety requirements specification and safety function list with target PL/SIL
- Architecture diagrams, $PFH_d$ / PL calculations, and response time and distance calculations
- Component certificates and safety data sheets
- Wiring diagrams and I/O lists with safety classification
- Safety controller program, parameter sets, checksums, and version identifiers
- Network safety addressing tables (F-addresses, watchdog times)
- Validation and commissioning reports with instrument and test-piece details
- Operating, maintenance, and periodic test procedures
- Change log and revalidation records

**Key Points**

- Store safety programs and configurations under **version control** with immutable identifiers and access control.
- Compare the deployed checksum against the documented value at audits and after any service action.
- Use a formal **management of change** process for anything touching sensors, safety logic, robot tooling, payload, or layout.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using non-safety-rated sensors in safety functions | Non-compliant, unreliable protection | Use certified devices and a safety controller |
| Calculating distance from datasheet-only stopping time | Underestimated protective distance | Measure stopping time and distance at worst case and add margin |
| Ignoring safety bus and controller latency in the budget | Optimistic response time | Include $T_{logic}$ and $T_{network}$ explicitly |
| Sensor blind spots from occlusion or mounting | Undetected approach paths | Model geometry, add overlapping or diverse sensors, test with test pieces |
| Field switching gaps | Momentarily unmonitored zone | Use safety-rated switching with defined overlap and verified transition |
| Wrong detection capability for the hazard | Hand or arm enters undetected | Match detection capability to body part protected |
| Safety and standard logic mixed | Unclear responsibility, hidden dependencies | Separate architectures and strictly limit interfaces |
| Duplicate or wrong safety addresses/watchdogs | Comms faults or nuisance trips | Address plan, parameter review, commissioning checks |
| Failing to revalidate after firmware or tool changes | Silent degradation of safety performance | Management-of-change with mandatory revalidation triggers |
| Nuisance stops causing tampering | Bypassed safeguards | Tune fields from measurement, improve layout, train operators |
| Relying on ML perception as a safety input without certification | Unverifiable protection | Keep ML in the performance layer; safety layer remains certified |
| Insufficient fault-injection testing | Undetected unsafe failure modes | Test cable removal, channel shorts, power loss, and network loss |

### Emerging Directions

- **Safety-rated 3D sensing and radar** are increasing volumetric coverage and enabling dynamic, position-dependent zones. Certification status and applicable standards vary by product and region, so declared safety data must be checked.
- **Safety over converged networks (TSN)**: safety protocols continue to run on the black-channel principle while sharing infrastructure with control and IT traffic. [Inference] Deterministic multi-vendor behavior should be validated in the target system rather than assumed.
- **Digital twins and virtual commissioning** allow modeling of sensor coverage, stopping distances, and zone logic before hardware exists. Simulation fidelity limits apply and do not replace physical validation.
- **Revised standards**: the ISO 10218 series has been revised, with collaborative-application requirements integrated more directly; clause structures and terminology may differ from earlier editions and ISO/TS 15066, so the applicable edition must be confirmed for each project.
- **Wearables and RTLS for human localization** (UWB tags, IMU-based systems) can enrich non-safety awareness; using them as safety inputs demands rigorous evaluation of failure modes such as tag loss or battery depletion.
- **AI-assisted diagnostics** for predictive maintenance of safety components (for example detecting scanner contamination or brake wear trends) can support, but not replace, scheduled proof tests. [Speculation] Regulatory acceptance of such techniques as substitutes for periodic testing is likely to be limited in the near term.

### Conclusion

Sensor and safety system integration turns certified components into a verified protective system. The essential disciplines are: derive each safety function from a documented risk assessment; choose certified sensors, logic, and actuators whose declared data support the required PL or SIL; compute the end-to-end response time and protective distances from measured, worst-case values; cover all approach paths with well-placed, diverse sensing; keep safety logic separate from standard control and use black-channel safety protocols correctly; validate as installed with fault injection and measurement; and preserve safety over the lifecycle through configuration control, periodic testing, and disciplined revalidation after every relevant change. Non-safety perception and sensor fusion can improve productivity and human-aware behavior but should sit above, not inside, the certified safety layer. Standard editions, numerical thresholds, and certification requirements vary by jurisdiction and over time, so all design values should be confirmed against the applicable standards, manufacturer safety documentation, and a qualified safety professional before deployment.

**Related Topics**

- Risk assessment and hazard analysis under ISO 12100 and required PL/SIL determination
- ISO 13849-1 and IEC 62061 calculation methods, architecture categories, and diagnostic coverage
- Speed and separation monitoring, protective separation distance, and ISO 13855 positioning
- Power and force limiting measurement instrumentation and body-region limits
- Safety laser scanner configuration, field sets, and simultaneous monitoring cases
- Safety fieldbus parameterization (PROFIsafe, CIP Safety, FSoE) and black-channel principle
- Robot safety functions per IEC 61800-5-2 (STO, SS1, SS2, SLS, SLP, SBC)
- 3D safety vision and radar for dynamic zone monitoring
- Human position estimation, sensor fusion, and intent prediction as performance-layer aids
- Virtual commissioning and digital twins for safety validation
- Management of change, periodic testing, and safety lifecycle documentation