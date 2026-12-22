## ISO 10218 Industrial Robot Safety


### Overview

ISO 10218, *Robotics: Safety requirements*, is the Type C (machine-specific) safety standard for industrial robots and the systems built around them. It has two parts that address two different parties.

| Part | Addressed to | Scope |
| --- | --- | --- |
| ISO 10218-1 | Robot manufacturers | The industrial robot itself (manipulator and controller): design, built-in safety functions, and information for use |
| ISO 10218-2 | System integrators and users | Robot systems, robot applications, and robot cell integration: layout, safeguarding, collaborative applications, validation |

The 2025 editions were published in February 2025. Part 1:2025 is the third edition and replaces the 2011 edition, and Part 2:2025 is the second edition. ISO/TC 299 "Robotics" maintains them. CEN published EN ISO 10218-1:2025 in March 2025, and the US adopted both parts as ANSI/A3 R15.06-2025. Always confirm which edition your contract, customer, or certification body cites, because many installed robots and many vendor documents still refer to the 2011 editions.

**Where ISO 10218 sits.** **ISO 12100** is the Type A basic machinery standard. It defines the iterative process of determining limits, identifying hazards, estimating and evaluating risk, and reducing risk through inherently safe design, then safeguarding, then information for use. ISO 10218 is a Type C standard that applies that process to robots. Where a Type C standard covers a hazard, its specific requirements take precedence over the general Type A and B standards. **ISO 13849-1** (Performance Level, PL a to e) and **IEC 62061** (Safety Integrity Level, SIL 1 to 3) are the two functional safety standards used to specify and verify the reliability of safety-related control functions. ISO 10218 draws on both.

```mermaid
flowchart TD
    A["ISO 12100: risk assessment and risk reduction process"] --> B["ISO 10218-2: robot application risk assessment"]
    B --> C["Select safeguarding and operating modes"]
    C --> D["ISO 10218-1: robot built-in safety functions"]
    C --> E["Safeguarding: guards, interlocks, presence sensing"]
    C --> F["Collaborative application: HGC, SSM, PFL, SMS"]
    D --> G["Functional safety: ISO 13849-1 or IEC 62061"]
    E --> G
    F --> G
    G --> H["Verification and validation"]
    H --> I{"Risk adequately reduced?"}
    I -- "No" --> B
    I -- "Yes" --> J["Information for use, handover, periodic re-validation"]
```

**Scope limits.** The standard covers industrial manipulators and their applications. Service and personal care robots are covered by other standards (for example ISO 13482), driverless industrial trucks by ISO 3691-4, and complete integrated manufacturing systems by additional machinery standards. Mobile manipulators (a manipulator on an AMR or AGV) combine hazards from two domains. [Unverified: how far the 2025 editions address mobile platforms; check the scope clause.]

### Key Changes in the 2025 Editions

The 2025 revision is substantial. The main changes reported across independent summaries are listed below. Treat clause numbers quoted by commentators with caution, because they differ between sources.

| Area | 2011 editions | 2025 editions |
| --- | --- | --- |
| Collaborative requirements | Brief clauses in Part 1 and Part 2, with detail in the separate technical specification ISO/TS 15066:2016 | Most of ISO/TS 15066 was incorporated into Part 2, and collaboration is treated as a property of the application |
| Terminology | "Collaborative robot", "collaborative operation" | Those terms no longer appear. "Collaborative application" is used instead, because only the actual use of the robot can be designed, tested, and confirmed as collaborative |
| Unit of risk assessment | Robot system (robot, end-effector, sensors) | "Robot application": a complete machine including workpiece geometry, hazards, robot program, and associated machinery |
| Robot classes | None | Two classes, with different functional safety requirements |
| Functional safety | PL d with Category 3, or SIL 2 with HFT 1, applied broadly | The blanket requirement was largely dropped. An informative annex in Part 2 lists safety functions with a default required PL or SIL for each |
| Named safety functions | Four | Vendor summaries report 15 explicitly defined functions with testable criteria |
| Parameters, communication, EMC | Largely implicit | New requirements for parameterisation of safety functions, safety communication categories, and EMC, aligned with ISO 13849-1:2023 and IEC 62061:2021 |
| Cybersecurity | Not addressed | Cybersecurity requirements pertaining to robot safety were added |
| Manual reduced speed | Ambiguities in handling | Handling of speeds in manual reduced speed mode was clarified |

**Robot classes.** Class I is determined from the maximum capability of the manipulator without relying on robot safety functions: manipulator mass up to 10 kg, maximum tool centre point (TCP) speed up to 250 mm/s, and a maximum force limit. The numeric force limit is set in the standard and is not reproduced here, so verify it in the published text. Robots that exceed these capabilities are Class II. For Class I, the safety functions need at least PL b or SIL 1, which a single-channel architecture without monitoring can reach.

**Functional safety minimums.** Under the 2011 edition, Category 3 at PL d was mandatory. Under the new edition, Category 3 is no longer mandatory as long as the PFHd is sufficiently low. In practice, most Class II robots from major vendors still ship with PL d, Category 3 certified safety functions. Individual safety functions under the new edition are assigned PL values ranging from PL b to PL d per function. Verify the required level for each function in your application rather than assuming PL d everywhere.

**Status of ISO/TS 15066.** The collaborative content moved into ISO 10218-2, but a secondary source reports that the technical specification has not been formally withdrawn, was flagged for revision in June 2025, and has a successor project (ISO/AWI 15066-1) in development. [Unverified: confirm the status in the ISO catalogue before citing it in project documents.] Guidance in the form of a technical report (ISO/TR 20218-3) is under development to support the use of Part 2.

### Hazards Specific to Industrial Robot Applications

The standard asks for hazard identification across all life-cycle phases and tasks, in the manner of ISO 12100. Robot applications typically involve the following.

| Hazard source | Examples |
| --- | --- |
| Unexpected motion | Start-up commanded by a networked controller or PLC, program fault, restart after a stop, brake release, motion on power recovery |
| Kinematic hazards | Crushing between arm and fixed structure, impact, shearing at joints, entanglement with cables or tooling |
| Gravity-driven motion | Axis drop on loss of power or brake failure, especially vertical axes |
| Singularities and high-speed joint motion | Large joint velocity for small Cartesian motion near singular configurations |
| End-effector and tool | Sharp tools, welding torch, laser head, loss of grip or vacuum, ejection of workpieces |
| Workpiece and process | Hot parts, spatter, dust, chemicals, noise, heavy loads |
| Integration hazards | Conveyors, positioners, presses, machine tools, pallet exchange stations, other robots |
| Human interaction | Teaching in the work envelope, jam clearing, maintenance, collaborative contact, hand guiding |
| Control system and cyber | Failure of safety functions, corrupted safety parameters, malicious or accidental modification |
| Reasonably foreseeable misuse | Defeating a gate interlock, reaching over a guard, entering during a "pause" instead of an isolated stop |

Non-production tasks (teaching, program verification, tool change, fault recovery, cleaning, maintenance) usually carry higher exposure than normal automatic operation and need explicit treatment.

### Part 1: Robot Manufacturer Requirements

Part 1 requires the robot to provide the safety functions that integrators rely on, with defined behaviour and defined integrity. The functional categories include the following.

| Safety function | Purpose | Notes |
| --- | --- | --- |
| Emergency stop | Stop all hazardous motion and remove energy as required | Output as stop category 0 or 1 (stop categories are defined in IEC 60204-1: 0 is an uncontrolled stop by removing power, 1 is a controlled stop then power removal, 2 is a controlled stop with power maintained) |
| Protective stop | Stop in response to a protective device or interlock | Typically category 1 or 2 so that deceleration is controlled |
| Enabling function | Permit motion only while a deliberately held device is in the enabling position | Used during teaching and manual modes |
| Mode selection | Select automatic, manual reduced speed, or other modes | Mode change must not itself start motion |
| Reduced speed | Limit speed in manual mode | A default limit no greater than 250 mm/s applies for the reduced speed parameter |
| Safety-rated monitored stop | Keep the robot stopped but powered, and stop on any motion | Used for collaborative and interlock-based approaches |
| Safety-rated speed and position monitoring | Limit joint or TCP speed and position | Includes software axis limiting and space limiting (software-based axis and space limiting) |
| Power and force limiting | Keep contact forces and pressures below limits | Supported by robot monitoring of force, speed, and power |
| Hand guiding control | Allow motion by direct manual guidance | A dedicated configurable speed limit applies |
| Single point of control | Only one source commands motion at a time | For example, the teach pendant or an external controller, never both |
| Safe brake control and brake test | Ensure holding brakes work, especially on vertical axes | Often combined with periodic testing |

**Default integrity examples.** An informative annex in Part 2 gives default required PL or SIL values per function. Examples reported by a secondary source: emergency stop mandatory at PL c or SIL 1, protective stop mandatory at PL d or SIL 2, enabling function conditional at PL d or SIL 2, and reduced speed mandatory at PL d or SIL 2. The annex presents these as defaults, and the actual required level should come from the application's risk assessment. [Unverified: exact table values should be taken from the published annex.]

**Safety parameters.** The 2025 editions place requirements on safety-related configuration data. Reported requirements include changes only by authorised persons, restart after a change, logged changes using something like a checksum, and no parameter changes during automatic operation. Safety-relevant payload mass and centre of gravity are treated by at least one vendor as safety parameters used as boundaries within safety functions, not as safety functions themselves.

**Communication.** For safety signals crossing a network, the black channel principle applies (the safety protocol layer detects corruption, delay, repetition, loss, insertion, and masquerade, so the underlying network needs no safety rating). The 2025 text defines transmission network categories 1 to 3 according to IEC 62280 and requires countermeasures against data corruption, delay, and message masking.

**Information for use.** The manufacturer must provide the limits of the robot, stopping times and distances (at various speeds, loads, and extensions), the safety function descriptions and integrity data, the safe use of parameters, and the intended installation environment. Integrators depend on this data to calculate safety distances.

### Part 2: Integrator and User Requirements

Part 2 treats the **robot application** as the unit of safety. The integrator is responsible for the robot application's risk assessment, the design of the cell, and validation.

#### Design Workflow

1. Define the limits of the application: tasks, operating modes, space, users, tooling, workpieces, and foreseeable misuse.
2. Identify hazards for each task and phase, including hazards created by the end-effector, workpiece, and surrounding equipment.
3. Estimate and evaluate risk using an ISO 12100-compatible method.
4. Select protective measures in priority order: inherently safe design, safeguarding, then information for use.
5. Specify safety functions (trigger, action, safe state, response time, required PL or SIL) and implement them.
6. Verify and validate the implementation, then document residual risk and information for use.

#### Layout and Safeguarding

| Measure | Role in the robot cell | Key considerations |
| --- | --- | --- |
| Fixed guards and fencing | Prevent access to the restricted space | Reach-over and reach-through distances (ISO 13857), mesh opening sizes, no gaps for fingers or arms |
| Interlocked movable guards | Allow access for loading or maintenance, stop the robot when opened | Interlock type, coding level, and anti-defeat measures (ISO 14119), dual channel monitoring |
| Light curtains and laser scanners | Detect presence at openings or around the cell | Safety distance from the hazard depends on stopping time, detection capability, and approach speed (ISO 13855) |
| Pressure-sensitive mats and edges | Detect presence on the floor or contact | Mat coverage, edge cases around the perimeter |
| Restricted space and axis limiting | Limit where the robot can move | Mechanical stops for the highest integrity limiting, safety-rated software limits otherwise |
| Emergency stop devices | Allow anyone to stop the cell | Reachable from all access points, stop category selected for the hazard (ISO 13850) |
| Reset and restart | Prevent automatic restart after a protective stop | Manual reset located outside the hazardous area, with a clear view of the area |
| Energy isolation | Support safe maintenance | Lockout of electrical, pneumatic, and hydraulic energy, release of stored energy |
| Release of trapped persons | Allow rescue | Brake release procedures, manual axis movement means, protection against gravity drop |
| Markings and signals | Communicate residual risk and state | Floor marking, beacons, signage, mode indicators |

#### Light Curtain Safety Distance

The generic safety distance relation in ISO 13855 for a protective device is

$$S = K \cdot T + C$$

where $S$ is the minimum distance from the detection zone to the hazard, $K$ is the approach speed (commonly 2000 mm/s for walking toward the zone, or 1600 mm/s for the lower-speed case where the standard allows it), $T$ is the total stopping time (sensor response, control response, and robot stopping time), and $C$ is an intrusion allowance depending on the detection capability of the device. Use the equation and values from the edition of ISO 13855 you apply. For collaborative speed and separation monitoring, the separation distance is derived with a dynamic version of this idea, described below.

### Collaborative Applications

Collaborative applications allow people and robots to share space under defined protective measures. The four collaborative methods reported across summaries are the following.

| Method | Principle | Key safety functions | Typical use |
| --- | --- | --- | --- |
| Safety-rated monitored stop (SMS) | Robot stops (powered) when a person enters the collaborative space, resumes when they leave | Safety-rated monitored stop, presence detection | Loading a part while the robot waits |
| Hand guiding (HGC) | The operator moves the robot by hand through a guiding device | Enabling device on the guide, speed limit, safe stop | Teaching, assisting heavy lifts |
| Speed and separation monitoring (SSM) | Robot slows or stops as the person gets closer, keeping a protective separation distance | Safety-rated sensing, speed and position monitoring, protective stop | Larger robots sharing open workspace |
| Power and force limiting (PFL) | Contact is allowed, but forces and pressures are kept below body-region limits | Force and speed monitoring, power limiting, safe stop | Cobots in close collaboration |

The 2025 editions keep all four collaborative modes, though under changed names. Some summaries describe three types (hand-guided control, speed and separation monitoring, and power and force limiting), so the naming of safety-rated monitored stop varies by source. Check the exact terms in the text you apply.

```mermaid
flowchart TD
    A["Collaborative task identified in risk assessment"] --> B{"Is contact with a person possible in normal operation?"}
    B -- "No, person only nearby" --> C{"Is the space shared while the robot moves?"}
    C -- "Yes" --> D["Speed and separation monitoring"]
    C -- "No, robot idle when person present" --> E["Safety-rated monitored stop"]
    B -- "Yes, intentional guiding" --> F["Hand guiding with enabling device and speed limit"]
    B -- "Yes, incidental contact" --> G["Power and force limiting"]
    D --> H["Check end-effector, workpiece, and sharp edges"]
    G --> H
    F --> H
    E --> H
    H --> I{"Hazard from tool or workpiece remains?"}
    I -- "Yes" --> J["Add guarding or change the design, then re-assess"]
    I -- "No" --> K["Validate with measurement and document"]
```

#### Speed and Separation Monitoring Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img">

<title>Speed and separation monitoring zones (svg_diagram)</title>

<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Speed and Separation Monitoring Zones (svg_diagram)</text>

<rect x="30" y="80" width="110" height="130" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="85" y="140" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Robot</text>

<text x="85" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">speed vr</text>

<rect x="140" y="80" width="200" height="130" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />

<text x="240" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Protective stop zone</text>

<text x="240" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">person inside Sp:</text>

<text x="240" y="164" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">robot stopped or safe</text>

<rect x="340" y="80" width="200" height="130" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="2,4" />

<text x="440" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Speed-scaled zone</text>

<text x="440" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">allowed speed falls</text>

<text x="440" y="164" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">as distance falls</text>

<text x="620" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Free zone</text>

<text x="620" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">full programmed speed</text>

<circle cx="690" cy="115" r="12" fill="none" stroke="currentColor" stroke-width="2" />

<line x1="690" y1="127" x2="690" y2="175" stroke="currentColor" stroke-width="2" />

<line x1="690" y1="140" x2="672" y2="160" stroke="currentColor" stroke-width="2" />

<line x1="690" y1="140" x2="708" y2="160" stroke="currentColor" stroke-width="2" />

<line x1="690" y1="175" x2="676" y2="205" stroke="currentColor" stroke-width="2" />

<line x1="690" y1="175" x2="704" y2="205" stroke="currentColor" stroke-width="2" />

<line x1="140" y1="240" x2="338" y2="240" stroke="currentColor" stroke-width="2" marker-start="url(#arr4b)" marker-end="url(#arr4)" />

<text x="240" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Sp = Sh + Sr + Ss + C + Zd + Zr</text>

<text x="380" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Zone boundaries move dynamically with robot speed and direction toward the person</text>

</svg>

The protective separation distance in the form used by ISO/TS 15066 is

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance the person can travel during the system's reaction and stopping time, $S_r$ is the distance the robot travels during the reaction time, $S_s$ is the robot's stopping distance, $C$ is an intrusion distance for the sensing device, $Z_d$ is the position uncertainty of the person from the sensor, and $Z_r$ is the position uncertainty of the robot. A simplified constant-speed form uses $S_h = K(T_r + T_s)$ and $S_r = v_r T_r$, where $K$ is the human approach speed, $T_r$ is the reaction time, and $T_s$ is the stopping time. A walking-speed figure of 1.6 m/s is commonly used for the person's approach in separation calculations. [Unverified: the formulation and constants in the 2025 text of Part 2 may differ from the 2016 technical specification.]

#### Power and Force Limiting Physics

For PFL, a contact event is modelled as an energy transfer between the robot and a body region treated as a spring. The energy stored in the body region at maximum deflection equals the kinetic energy of the two-body system:

$$\frac{F^2}{2k} = \frac{1}{2}\mu v^2 \quad\Rightarrow\quad v_{max} = \frac{F_{max}}{\sqrt{k\,\mu}}$$

with the two-body reduced mass

$$\mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}, \qquad M = \frac{m_R}{2} + m_L$$

where $F_{max}$ is the permitted contact force for the body region, $k$ is the effective spring constant of that body region, $m_H$ is its effective mass, $m_R$ is the moving mass of the robot, and $m_L$ is the payload (tool plus workpiece). The standard gives body-region tables with permitted forces and pressures, and distinguishes **transient** contact (free to rebound) from **quasi-static** contact (clamping). A transient allowance of two times the quasi-static value applies for the listed body regions. This calculation is only a screening estimate. Real validation requires measured contact force and pressure on the actual application, because geometry, sharp edges, and tool shape govern pressure.

#### Example: SSM and PFL Calculators

The values below are illustrative. The body-region constants are recalled from the 2016 technical specification annex and are not verified against the 2025 edition. [Unverified: confirm the force, spring constant, and effective mass values before any real use.]

```python
import math


def ssm_separation(K, Tr, Ts, vr, Ss, C, Zd, Zr):
    """Protective separation distance in metres (constant-speed form)."""
    s_h = K * (Tr + Ts)   # person travel during reaction + stopping time
    s_r = vr * Tr         # robot travel toward the person during reaction time
    total = s_h + s_r + Ss + C + Zd + Zr
    return total, {"S_h": s_h, "S_r": s_r, "S_s": Ss, "C": C, "Zd": Zd, "Zr": Zr}


def pfl_max_speed(f_max, k, m_h, m_r, m_l):
    """Screening speed limit (m/s) from the two-body energy model."""
    big_m = m_r / 2.0 + m_l
    mu = 1.0 / (1.0 / m_h + 1.0 / big_m)
    return f_max / math.sqrt(k * mu), big_m, mu


if __name__ == "__main__":
    sp, parts = ssm_separation(K=1.6, Tr=0.10, Ts=0.30, vr=0.50,
                               Ss=0.08, C=0.10, Zd=0.05, Zr=0.03)
    print(f"Protective separation distance Sp = {sp:.3f} m")
    for name, value in parts.items():
        print(f"  {name} = {value:.3f} m")

    regions = {
        "hand_and_fingers": dict(f_max=280.0, k=75000.0, m_h=0.6),
        "chest":            dict(f_max=280.0, k=25000.0, m_h=40.0),
    }
    for name, p in regions.items():
        v, big_m, mu = pfl_max_speed(p["f_max"], p["k"], p["m_h"], m_r=18.0, m_l=2.0)
        print(f"{name}: M = {big_m:.1f} kg, mu = {mu:.3f} kg, v_max = {v:.3f} m/s")
```

**Output:**

```text
Protective separation distance Sp = 0.950 m
  S_h = 0.640 m
  S_r = 0.050 m
  S_s = 0.080 m
  C = 0.100 m
  Zd = 0.050 m
  Zr = 0.030 m
hand_and_fingers: M = 11.0 kg, mu = 0.569 kg, v_max = 1.355 m/s
chest: M = 11.0 kg, mu = 8.627 kg, v_max = 0.603 m/s
```

The person's own travel term $S_h$ dominates the separation distance (0.64 m of 0.95 m), so reducing reaction and stopping time ($T_r$, $T_s$) is the most effective lever. In the PFL calculation, the stiffer and lighter body region (hand and fingers) yields a higher permitted speed in this simplified model, but real limits are tighter in practice because pressure, tool geometry, and possible clamping often govern. The result is a screening estimate and does not replace measurement.

### Functional Safety Integration

ISO 10218 does not invent a separate reliability method. It points to ISO 13849-1 and IEC 62061 and adds robot-specific requirements.

- **PL and SIL.** A PL is a discrete level (a to e) tied to the average probability of dangerous failure per hour (PFHd), the category (architecture), mean time to dangerous failure (MTTFd), diagnostic coverage (DC), and common cause failure (CCF) measures. A SIL (1 to 3 for machinery) is tied to PFH, hardware fault tolerance, safe failure fraction, and systematic capability. An approximate PL to SIL correspondence is PL c to SIL 1 and PL d to SIL 2. PL d with Category 3 is described by one vendor as corresponding to SIL 2 in terms of performance, though the methodologies differ.
- **Chain of components.** The safety function PFHd is the sum across series subsystems (sensor, logic, final element, network). The robot's built-in functions, the safety PLC, safety sensors, and any safety network each contribute.
- **Software.** Safety-rated application software should use certified function blocks in limited variability languages, with a lifecycle (specification, review, test) scaled to the required PL.
- **Cybersecurity.** The new clauses address protection of safety functions against malicious modification and are said to align with expectations in the EU Machinery Regulation 2023/1230. [Inference: in practice, integrators commonly apply the IEC 62443 series for the industrial control system context; check which security standard your customer requires.]

**Example safety function matrix for a robot cell:**

```yaml
robot_application:
  id: RC-21
  description: Palletising cell with pallet exchange station and maintenance door
  standard_basis: [ISO 10218-1:2025, ISO 10218-2:2025, ISO 12100, ISO 13849-1:2023]
  robot_class: II
  modes: [automatic, manual_reduced_speed, teach]
  safety_functions:
    - id: SF-01
      name: Emergency stop
      trigger: any_estop_pressed
      action: stop_category_1_then_remove_power
      required_integrity: {method: iso13849_1, plr: d}   # from this cell's risk assessment
      response_time_ms: 150
    - id: SF-02
      name: Protective stop on maintenance door
      trigger: door_open_or_discrepancy
      action: protective_stop_then_STO
      required_integrity: {method: iso13849_1, plr: d}
      restart: manual_reset_outside_cell
    - id: SF-03
      name: Pallet exchange presence sensing
      trigger: light_curtain_interrupted
      action: protective_stop
      safety_distance_calc: ISO_13855
      required_integrity: {method: iso13849_1, plr: d}
    - id: SF-04
      name: Reduced speed in manual mode
      trigger: mode_selector_manual
      action: limit_tcp_speed
      parameter: {tcp_speed_max_mm_s: 250}
      required_integrity: {method: iso13849_1, plr: d}
    - id: SF-05
      name: Safety parameter protection
      requirement: change_only_by_authorised_user_with_checksum_log
  safety_network:
    black_channel_protocol: vendor_safety_protocol
    pfhd_budget_per_hour: 1.0e-7
  verification_and_validation:
    - stopping_time_and_distance_measurement
    - safety_function_functional_tests
    - fault_injection_on_interlocks_and_sensors
    - parameter_checksum_verification
  residual_risk_communicated_via: [signage, manual_section_7, operator_training]
```

### Verification and Validation

Verification confirms the design meets its specification. Validation confirms the installed application achieves the required risk reduction in the real environment, including foreseeable misuse and non-production tasks.

| Activity | Purpose | Evidence |
| --- | --- | --- |
| Stopping time and distance measurement | Confirm the stop completes within the safety distance used in layout | Measurements at worst-case speed, payload, extension, and mode |
| Safety function functional tests | Each function triggers and reaches the safe state | Test protocol per function, including reset and restart behaviour |
| Fault injection | Diagnostics detect representative faults (wire break, short, stuck contact, discrepancy, lost communication) | Fault lists and results |
| Safety parameter verification | Parameters match the approved configuration and cannot be silently changed | Checksum or identifier recorded at commissioning |
| Presence sensing coverage | No undetected access path, no unprotected gaps | Walk tests with test pieces, review of mounting and reflective surfaces |
| SSM validation | Separation distance is sufficient across speeds and approach directions | Calculation plus measured response time of sensing and robot |
| PFL validation | Contact force and pressure are within limits for each relevant body region and contact scenario | Measurements with a calibrated force and pressure measuring device on the actual application, including tool and workpiece |
| Brake and gravity checks | Holding brakes hold the load and the test works | Brake test records |
| Review of residual risk and information for use | Remaining risks are documented and communicated | Manual, markings, training records |
| Re-validation after change | Any change to tooling, payload, speed, layout, or software invalidates earlier results | Change records, impact analysis, repeated tests |

### Regulatory Context

- **European Union.** Under the Machinery Directive 2006/42/EC, conformity with harmonised standards gives a presumption of conformity with the corresponding essential health and safety requirements. Regulation (EU) 2023/1230 replaces the Directive with application from 20 January 2027, with stronger provisions on software and cybersecurity. [Unverified: whether and when EN ISO 10218:2025 is cited in the Official Journal as a harmonised standard; check the current list.]
- **United States.** ANSI/A3 R15.06-2025 is the US national adoption of ISO 10218-1:2025 and ISO 10218-2:2025. OSHA relies on general duty and recognised consensus standards for enforcement context.
- **Contractual practice.** Customers frequently require compliance with a named edition. When a project began under the 2011 editions, agree explicitly which edition applies and how a change of edition is handled.

### Common Pitfalls

- Treating a robot's datasheet PL, such as PL d Category 3, as the integrity of the whole safety function, which is a chain that includes sensors, logic, network, and final elements.
- Calling an application "collaborative" because the robot is marketed as a cobot. Collaboration is a property of the validated application, including the tool, workpiece, layout, and speeds.
- Applying PFL force limits without measurement, or ignoring pressure on small contact areas, sharp tools, and workpiece edges.
- Calculating an SSM or light curtain distance with the datasheet stopping time at one speed, while the worst case occurs at maximum payload and extension.
- Using blanket PL d for every function without deriving the level from the risk assessment, or using a lower level than the annex default without justification.
- Allowing the standard (non-safety) controller to change safety parameters, or leaving default passwords in place.
- Skipping non-production tasks in the risk assessment, such as teaching inside the envelope, jam clearing, and tool changes.
- Restart located where the operator cannot see the whole hazardous area, or automatic restart after a protective stop.
- Ignoring the hazard from the end-effector (gripper release, vacuum loss, laser, welding) because the robot itself is rated as safe.
- Not re-validating after a change of tool, payload, speed, program, firmware, or safety parameters.
- Relying on information for use (signs, training) in place of design or safeguarding measures.
- Citing superseded clause numbers or default PL tables from the 2011 edition or from secondary summaries without checking the 2025 text.

**Key Points**

- ISO 10218-1 addresses the robot manufacturer, and ISO 10218-2 addresses the integrator and the robot application. Both build on the ISO 12100 risk assessment process.
- The 2025 editions (Part 1 third edition, Part 2 second edition) introduce robot classes, a robot application concept, explicit safety function definitions, safety parameter protection, safety communication and EMC requirements, and cybersecurity.
- Most of ISO/TS 15066 was moved into Part 2, and the vocabulary changed from "collaborative robot" to "collaborative application".
- The blanket PL d, Category 3 requirement was replaced by robot-class and function-specific requirements with default required levels in an informative annex, although PL d Category 3 remains common practice for Class II robots.
- Collaborative methods (safety-rated monitored stop, hand guiding, speed and separation monitoring, power and force limiting) each need specific safety functions and measurement-based validation.
- Safety distances depend on measured stopping time and distance, so these must come from the manufacturer's data and be verified in the installed cell.
- Validation must cover all tasks and modes, and any change to the application triggers re-assessment.

**Conclusion**

ISO 10218 turns the generic risk assessment process into concrete robot-specific obligations: what the robot must provide, how the application must be designed, safeguarded, and validated, and how collaborative operation is justified. For robotics and automation engineers, the 2025 revision shifts attention from robot-level labels toward the validated application, with function-specific integrity, protected safety parameters, and measured evidence. A reliable project keeps a traceable chain from hazard to safety function, integrity target, design calculation, verification test, and validation record.

**Related Topics**

- ISO 12100 machinery risk assessment and the three-step risk reduction method
- ISO 13849-1 and IEC 62061: PL, categories, SIL, PFH budgets, and calculation tools
- ISO 13855 and ISO 13857: safety distances for protective devices, reach-over, and reach-through
- ISO 14119 and ISO 13850: interlocking devices and emergency stop
- IEC 60204-1: electrical equipment of machines and stop categories
- IEC 61800-5-2: safe drive functions (STO, SS1, SS2, SLS, SBC)
- Safety communication: PROFIsafe, FSoE, CIP Safety, and the black channel principle
- ISO/TS 15066 and its successor work, and the guidance report ISO/TR 20218-3
- ISO 11161 and integrated manufacturing system safety
- Mobile manipulators and AMRs: ISO 3691-4 and ISO 13482 considerations
- Biomechanical contact testing: force and pressure measurement devices and test procedures
- Cybersecurity for robot safety: IEC 62443 and EU Machinery Regulation 2023/1230
- ANSI/A3 R15.06-2025 and regional adoptions of ISO 10218