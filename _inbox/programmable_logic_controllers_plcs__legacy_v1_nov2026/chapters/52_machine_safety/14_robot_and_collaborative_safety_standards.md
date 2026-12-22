## Robot and Collaborative Safety Standards


### Introduction and Purpose

Industrial robots combine large moving masses, high speed, a wide reach envelope, and unpredictable tool or workpiece hazards. Collaborative operation adds a further requirement: a person and a moving robot may share a workspace during production, so contact must be controlled, not only prevented.

Robot safety standards define:

- Which safety functions a robot must provide (robot manufacturer responsibility).
- How robots are integrated into cells and applications, and how collaborative tasks are validated (integrator responsibility).
- How the safety functions are built from PLC and safety-controller technology to a defined Performance Level (PL) or Safety Integrity Level (SIL).

This topic covers the standards landscape and the technical content of the robot and collaborative operation requirements. It also covers how a safety PLC, safety sensors, and the robot controller work together to implement them.

The previous edition of ISO 10218 had been in force since 2011 before the 2025 update. Treat any project based on 2011-era documents as legacy and confirm which edition applies. [mitsubishielectric](https://es-fa.mitsubishielectric.com/fa/news/blog/avoid-getting-into-trouble-with-safety)

### Foundational Terms

| Term | Concise Definition |
| --- | --- |
| Industrial robot | Automatically controlled, reprogrammable manipulator with three or more axes, per ISO 8373 vocabulary. |
| Robot system | Robot plus its end effector and any equipment needed for the robot to perform its task. |
| Robot application / robot cell | The robot system integrated with its workpieces, fixtures, safeguarding, and surrounding equipment. |
| Partly completed machinery | A robot supplied without final safeguarding or application tooling. Under the EU framework it is supplied with a declaration of incorporation, not a CE declaration of conformity. |
| Collaborative task | A robot sequence where the robot application and a person share the same protective space. |
| Collaborative application | An application containing one or more collaborative tasks. The edition-2025 standard no longer uses "collaborative robot" as a category and speaks of collaborative tasks and applications instead. |
| Restricted (limited) space | The part of the robot's maximum space that the robot is limited to by safety-rated limiting devices or functions. |
| Safeguarded space | The space protected by perimeter safeguards (guards, light curtains, scanners). |
| Collaborative workspace | A defined space within the safeguarded space where the robot and a person can work at the same time. |
| Protective stop | An automatic stop of the robot triggered by a safeguard when a person is detected, as distinct from an emergency stop. |
| Enabling device | A three-position device that permits motion only in its middle position. Releasing it or squeezing it fully stops motion. |
| Hand guiding | Moving the robot by manual force applied to a guiding device near the end effector. |
| Tool Center Point (TCP) | The reference point at the end effector used to define robot position and speed. |
| PL / SIL / PFH | Performance Level (a to e, ISO 13849-1), Safety Integrity Level (1 to 3 for machinery, IEC 62061), and Probability of dangerous Failure per Hour. |
| Safely-Limited Speed (SLS) | A drive or robot safety function that monitors speed against a limit and triggers a fault reaction on violation. |
| Safe Operating Stop (SOS) | Monitored standstill with torque still available. |
| Safe Stop 1 / Safe Stop 2 (SS1 / SS2) | A controlled deceleration followed by Safe Torque Off (SS1), or followed by monitored standstill (SS2). |
| Safe Torque Off (STO) | A function that prevents the drive from supplying energy that can generate torque. |
| ESPE | Electro-Sensitive Protective Equipment (safety light curtain, laser scanner, vision-based protective device), per IEC 61496. |
| Biomechanical limits | Body-region-specific limits on force and pressure that a contact must not exceed. |
| Quasi-static contact | Sustained contact where the body part can be clamped between the robot and a fixed object. |
| Transient contact | Short contact where the body part is struck and can recoil. [mitsubishielectric](https://se-fa.mitsubishielectric.com/fa/news/blog/avoid-getting-into-trouble-with-safety) |

### Standards Landscape

Always verify the edition, regional adoption, and regulatory status of every document for the project.

| Standard | Relevance |
| --- | --- |
| ISO 10218-1:2025 | Robot design requirements for robot manufacturers. Defines robot classes, required safety functions, and the information to supply to integrators. |
| ISO 10218-2:2025 | Requirements for robot applications and cells, aimed at integrators. Annex C classifies safety functions as required, optional, or conditional. |
| ISO/TS 15066:2016 | The former technical specification for collaborative robots. Its requirements have been incorporated into ISO 10218. [Unverified] Its formal status (withdrawn or superseded) should be confirmed. |
| ISO 8373 | Robot vocabulary. |
| ISO 12100 | Risk assessment and risk reduction principles for machinery. |
| ISO 13849-1 / -2 | Safety-related parts of control systems and validation. Used to verify PL claims. |
| IEC 62061 | Functional safety of machinery control systems (SIL-based). |
| IEC 61508 | Generic functional safety basis for certified safety hardware and software. |
| IEC 61800-5-2 | Safety functions of adjustable speed drive systems (STO, SS1, SS2, SOS, SLS, SDI, SLP, SBC). |
| ISO 13855 | Positioning of safeguards with respect to approach speeds and stopping time. |
| ISO 13857 | Safety distances to prevent reaching danger zones. |
| ISO 14119 | Interlocking devices associated with guards. |
| ISO 13850 | Emergency stop function. |
| ISO 14118 | Prevention of unexpected start-up. |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines, including stop categories and enabling devices. |
| IEC 60947-5-8 | Three-position enabling switches. |
| IEC 61496-1/-2/-3/-4 | ESPE requirements: light curtains, laser scanners, and vision-based protective devices. |
| ISO/TR 20218-1 | Safety of end effectors for manipulating industrial robots. [Unverified] Confirm current edition and part numbers. |
| ISO 11161 | Integrated manufacturing systems, which covers multi-machine cells that include robots. |
| IEC 62443 series | Industrial automation and control system cybersecurity. ISO 10218 now requires protection against unauthorised access, tampering, and network attacks, and points to IEC 62443. |
| IEC TS 63074 | Security aspects related to functional safety of safety-related control systems. |
| ANSI/A3 R15.06 | North American adoption of the robot safety requirements. [Unverified] Confirm the edition that adopts the 2025 ISO texts. |
| ANSI/A3 R15.08 family | Industrial mobile robots, relevant when robots move on platforms. |
| CSA Z434 | Canadian robot safety standard. |
| ISO 3691-4 | Driverless industrial trucks, relevant where a robot is mounted on an automated guided vehicle. |
| EU Machinery Directive 2006/42/EC and Machinery Regulation (EU) 2023/1230 | EU regulatory framework. The Machinery Regulation applies from January 2027. |
| OSHA 29 CFR 1910.212 and 1910.147 | US general machine guarding and energy control requirements. [MITSUBISHI ELECTRIC Changes for the Better +3](https://se-fa.mitsubishielectric.com/fa/news/blog/avoid-getting-into-trouble-with-safety) |

```mermaid
flowchart TD
    A["ISO 12100 risk assessment and risk reduction"] --> B["ISO 10218-1: robot design and robot safety functions"]
    A --> C["ISO 10218-2: application, cell, and collaborative requirements"]
    B --> D["Functional safety: ISO 13849-1 or IEC 62061"]
    C --> D
    C --> E["Safeguarding: ISO 13855, ISO 13857, ISO 14119, IEC 61496"]
    D --> F["Safety PLC, safe I/O, safety networks, drive safety IEC 61800-5-2"]
    E --> F
    C --> G["Cybersecurity: IEC 62443"]
    F --> H["Validation and verification"]
    G --> H
    H --> I["Technical file, declaration, user information"]
```

### Responsibilities and Scope

| Role | Primary Responsibility |
| --- | --- |
| Robot manufacturer | Design the robot to ISO 10218-1. Part 1 addresses robot manufacturers and covers the robot as partly completed machinery. Provide the safety functions, their PL or SIL data, and integration information. |
| Integrator | Design the cell to ISO 10218-2. Part 2 addresses system integrators and covers integration of the robot into machines and systems. Perform the application risk assessment, select safeguards, and validate. |
| End user (operating entity) | Maintain the safeguards, enforce procedures, train staff, and manage changes. [sick](https://www.sick.com/kr/ko/w/blog-robotic-norm-iso10218)[sick](https://www.sick.com/kr/ko/w/blog-robotic-norm-iso10218) |

Responsibility for safety does not transfer completely. A compliant robot can still be unsafe in a poor application, and a compliant cell can be defeated by poor operating practice.

### Robot Classes

ISO 10218-1:2025 distinguishes two robot classes, reflecting the difference between large industrial robots and small, low-energy ones. [sick](https://www.sick.com/kr/ko/w/blog-robotic-norm-iso10218)

| Class | Indicative Parameters (reported) | Implication |
| --- | --- | --- |
| Class I | Mass up to 10, maximum force up to 50 N, and maximum speed up to 250 mm/s | Lower inherent hazard, so simplified safeguarding may be justified if the whole application remains low risk. |
| Class II | Above the Class I parameters | Higher potential hazard, with the full set of required safeguards and functions. [mitsubishielectric](https://es-fa.mitsubishielectric.com/fa/news/blog/avoid-getting-into-trouble-with-safety) |

[Unverified] The thresholds above come from secondary commentary, and the exact definition, measurement basis, and units must be taken from the standard itself. The classification applies to the robot's design parameters, not to the application. A Class I robot can still be dangerous in a poor working setup, so the application risk assessment remains mandatory. [mitsubishielectric](https://es-fa.mitsubishielectric.com/fa/news/blog/avoid-getting-into-trouble-with-safety)

### Risk Assessment for Robot Applications

Robot risk assessment follows ISO 12100 and is task-based. For each task (production, teaching, programming, changeover, cleaning, maintenance, fault recovery), identify hazards, estimate risk, and select protective measures.

| Hazard Source | Examples | Typical Protective Measures |
| --- | --- | --- |
| Robot arm motion | Impact, crushing against fixtures or the floor | Perimeter guarding, restricted space, speed limits |
| End effector | Sharp tools, hot tools, welding, grippers, laser, vacuum failure | Tool design, guarding of the tool, force limits, hold-on-power-loss |
| Workpiece | Dropped, ejected, or sharp parts | Secure gripping, shields, hold-on-power-loss grippers |
| Pinch and clamp points | Robot against fixture, between axes, between robot and operator station | Clearances, force limiting, guarding |
| Unexpected start | Reset or restart with a person inside | Reset outside the cell with visibility, restart interlock |
| Mode transitions | Teach mode left active, mode switching with person inside | Safety-rated mode selector, mode-dependent function sets |
| Control failure | Dangerous failure in speed, position, or stop control | Required PL, redundancy, diagnostics |
| Secondary robot motion | Brake release with gravity, coast-down | Brakes, safe brake control, stopping distance analysis |
| Network and security events | Tampered safety parameters, remote command injection | Access control, segmentation, parameter checksums |
| Ergonomics and psychology | Startle, unintended contact in shared space | Workspace layout, indicators, training |

[Inference] A good collaborative risk assessment also considers foreseeable misuse such as reaching over a sensor, entering with a tool, or leaning into the space between a robot and a fixture.

```mermaid
flowchart TD
    A["Define limits of the robot application: tasks, space, users, lifecycle"] --> B["Identify hazards per task"]
    B --> C["Estimate and evaluate risk"]
    C --> D{"Risk acceptable?"}
    D -- "No" --> E["Apply protective measures: design, safeguarding, information"]
    E --> F["Assign safety functions and required PL or SIL"]
    F --> B
    D -- "Yes" --> G["Validate and document"]
    G --> H{"Change in task, layout, or software?"}
    H -- "Yes" --> A
    H -- "No" --> I["Operate and maintain"]
```

### Operating Modes and Safeguarding

#### Operating Modes

| Mode | Typical Use | Key Safety Provisions |
| --- | --- | --- |
| Automatic | Production | Perimeter safeguarding or collaborative measures active, no person in the restricted space unless a collaborative mode applies. |
| Manual reduced speed (commonly called T1) | Teaching and programming near the robot | Speed limited at the TCP (commonly 250 mm/s), enabling device, local control, emergency stop on the pendant. |
| Manual high speed (commonly called T2) | Program verification at higher speed | Additional conditions are required, and it is often restricted or excluded. [Unverified] Check the exact conditions in the applicable edition. |
| Hand guiding | Lead-through teaching or part handling | Guiding device with enabling and emergency stop, monitored speed, restricted force. |
| Collaborative | Shared-space production | One or more of the four collaborative operation types, described later. |

The mode selector is itself a safety function. Selecting a mode must not cause motion, and mode changes with persons inside the cell must be controlled. The speed limit in a manual mode and the speed limit in collaborative operation need to be safety-rated monitoring, not just standard-controller limits.

#### Perimeter Safeguarding

| Safeguard | Notes |
| --- | --- |
| Fixed guards | Preferred where access is not needed. Dimension per ISO 13857. |
| Interlocked guards with or without locking | Use guard locking when the robot's run-down time is longer than the access time (ISO 14119). Unlocking by a standstill signal such as a safe speed monitor, not by a fixed timer shorter than the stopping time. |
| Light curtains | Detection resolution and distance from ISO 13855. A restart interlock is needed if a person can stand behind the plane. |
| Laser scanners | Horizontal protective fields for floor-level detection, for zone-based slow-down and stop. |
| Safety mats | Floor-level presence detection, typically with manual reset. |
| Vision-based protective devices | 3D detection of a person in a volume. Three-dimensional vision systems and electro-sensitive devices on the end effector allow new approaches to protect against residual tool and workpiece risks. [sick](https://www.sick.com/br/en/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218) |

### Robot Safety Functions

#### Classification

ISO 10218-2:2025 classes safety functions as required, optional, or conditional. Examples reported in secondary commentary: emergency stop is required, speed reduction near an operator is optional, and monitored standstill is conditional on application scenarios such as manual loading or close access zones. [mitsubishielectric](https://es-fa.mitsubishielectric.com/fa/news/blog/avoid-getting-into-trouble-with-safety)[mitsubishielectric](https://es-fa.mitsubishielectric.com/fa/news/blog/avoid-getting-into-trouble-with-safety)

[Inference] The table below groups typical functions by purpose. The authoritative classification and parameters are in the standard's annexes.

| Function | Principle |
| --- | --- |
| Emergency stop | Category 0 or 1 stop (ISO 13850, IEC 60204-1). Never bypassable. |
| Protective stop (safeguard stop) | Stop initiated by a safeguard, with a defined restart condition. |
| Enabling device | Three-position device used in manual modes. |
| Mode selection | Safe selection and indication of operating mode. |
| Safely-limited speed | Monitored TCP speed or axis speed limit, for manual modes, hand guiding, and collaborative operation. |
| Axis and space limiting | Safe position limits that restrict the robot to its restricted space. |
| Safe operating stop | Monitored standstill with torque available, for collaborative stops. |
| Safe stops (SS1, SS2) | Controlled deceleration to torque-off or to monitored standstill. |
| Safe tool and orientation monitoring | Limits on tool position, orientation, or force where the end effector is hazardous. [Inference] Availability varies by robot. |
| Force and torque limiting | Safe limitation of contact force, for power and force limiting. |
| Safe brake control and testing | Safe application and periodic verification of axis brakes. |
| Safe I/O and safe communication | Dual-channel or safety-fieldbus interfaces between robot controller and cell safety logic. |

#### Required Integrity

In the 2011 edition, a blanket requirement of PL d with Category 3 (or an equivalent SIL 2 with hardware fault tolerance of 1) applied to most robot safety functions. The 2025 edition instead lets the actual risk drive an application-specific PL for each safety function, such as emergency stop, safe speed monitoring, or safe position limitation. [sick](https://www.sick.com/jp/ja/w/blog-robotic-norm-iso10218)[sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)

| PL (ISO 13849-1) | PFH range (1/h) | Approximate SIL |
| --- | --- | --- |
| a | $10^{-5} \le PFH < 10^{-4}$ | none |
| b | $3\times10^{-6} \le PFH < 10^{-5}$ | none |
| c | $10^{-6} \le PFH < 3\times10^{-6}$ | SIL 1 |
| d | $10^{-7} \le PFH < 10^{-6}$ | SIL 2 |
| e | $10^{-8} \le PFH < 10^{-7}$ | SIL 3 |

The PL and SIL correspondence is approximate. A PL claim also depends on Category, MTTFd, diagnostic coverage, and common cause failure measures.

For a safety function made of subsystems in series, the PFH values add:

$$PFH_{total} = \sum_{i} PFH_i$$

**Example**

A protective stop function uses a safety laser scanner, a safety PLC, and a robot safe-stop input. Illustrative values: $PFH_{scanner} = 8.0\times10^{-9}$, $PFH_{PLC} = 3.0\times10^{-9}$, $PFH_{robot} = 5.0\times10^{-9}$.

$$PFH_{total} = 8.0\times10^{-9} + 3.0\times10^{-9} + 5.0\times10^{-9} = 1.6\times10^{-8}\ \text{1/h}$$

**Output**

$PFH_{total} = 1.6\times10^{-8}$ lies in the PL e / SIL 3 band. The Category, diagnostic coverage, and common cause requirements must also be met, and the values are illustrative, not from any product.

### Stopping Performance and Safe Distance

Stopping performance is central to every robot safeguarding calculation. The robot continues to move after a protective stop is triggered, and the distance depends on speed, payload, pose, and stop type.

| Stop Type | Description |
| --- | --- |
| Category 0 (STO) | Power removed immediately and the robot coasts or the brakes apply. Stopping distance can be large for heavy loads. |
| Category 1 (SS1) | Controlled deceleration, then power removal. Typically gives the shortest and most predictable distance for high-energy robots. |
| Category 2 (SS2 then SOS) | Controlled deceleration and monitored standstill with power retained. Allows fast, automatic resumption. |

The total stopping time that enters a safe distance calculation for a perimeter safeguard is

$$T = t_{sensor} + t_{logic} + t_{robot}$$

and the minimum distance per ISO 13855 is

$$S = K \cdot T + C$$

where $K$ is the approach speed (commonly 2000 mm/s when the result is up to 500 mm, otherwise 1600 mm/s with a minimum $S$ of 500 mm) and $C$ is an additional distance that depends on detection capability. For a light curtain with resolution $d$ up to 40 mm, $C = 8(d-14)$ mm.

**Example**

Light curtain resolution $d = 30\ \text{mm}$, sensor response 20 ms, safety logic 10 ms, robot protective stop time 250 ms (all illustrative).

$$T = 0.020 + 0.010 + 0.250 = 0.280\ \text{s}$$



$$C = 8 \cdot (30 - 14) = 128\ \text{mm}$$



$$S = 1600 \cdot 0.280 + 128 = 576\ \text{mm}$$

**Output**

$S = 576\ \text{mm}$ exceeds 500 mm, so using $K = 1600\ \text{mm/s}$ is consistent. The robot's stopping distance (the travel of the arm after the stop begins) must also be checked against the clearance between the safeguard and the nearest hazard, using measured values at maximum speed and payload. Verify the applicable ISO 13855 edition for the exact conditions.

### Collaborative Operation

#### Four Collaborative Operation Types

Collaborative applications are built from one or more of four operation types. The requirements that previously lived in ISO/TS 15066 now sit in ISO 10218. [mitsubishielectric](https://se-fa.mitsubishielectric.com/fa/news/blog/avoid-getting-into-trouble-with-safety)

| Type | Principle | Typical Safety Functions |
| --- | --- | --- |
| Safety-rated monitored stop (SRMS) | The robot stops when a person enters the collaborative workspace and remains stopped while the person is there. | SOS or SS2, protective stop, safe presence detection |
| Hand guiding (HG) | The person moves the robot by hand through a guiding device. | Enabling device, emergency stop, SLS, force or motion monitoring |
| Speed and separation monitoring (SSM) | The robot slows or stops so that a protective separation distance is always maintained. | Safe sensing of person and robot position, SLS, SS1 or SS2, speed-dependent distance calculation |
| Power and force limiting (PFL) | Contact is allowed, but force, pressure, and energy are limited to body-region limits. | Safe force or torque limiting, SLS, collision detection, design of the end effector and layout |

These types are often combined in one application, for example SSM while the person is far away and SRMS or PFL when the person is close.

```mermaid
flowchart TD
    A["Task needs person and robot in the same space"] --> B{"Can the robot stand still while the person works?"}
    B -- "Yes" --> C["SRMS: monitored stop, automatic resume if justified"]
    B -- "No" --> D{"Does the person need to direct the robot by hand?"}
    D -- "Yes" --> E["HG: enabling device, speed monitoring, limited force"]
    D -- "No" --> F{"Can the robot keep moving while separation is measured and enforced?"}
    F -- "Yes" --> G["SSM: speed-dependent separation distance"]
    F -- "No" --> H{"Can contact force and pressure be kept below body-region limits?"}
    H -- "Yes" --> I["PFL: force, pressure, and speed limits with validated measurements"]
    H -- "No" --> J["Redesign task, use guarding, or separate human and robot work"]
```

#### No Inherently Safe Cobot

Safety belongs to the application, not to a robot model. Even a robot designed for collaboration can injure a person through a sharp tool, a heavy workpiece, a pinch point against a fixture, or incorrectly configured limits. This is the main reason the edition-2025 text speaks of collaborative applications and tasks.

#### Safety-Rated Monitored Stop (SRMS)

- The robot stops (typically SS2 followed by SOS) when a person enters the collaborative workspace.
- While the person is inside, the standstill is monitored. A violation triggers a fault reaction such as STO or SS1.
- Automatic resume when the person leaves is allowed only if the risk assessment shows that no person can remain undetected in the hazardous zone. Otherwise a manual reset from outside the zone, with a clear view of the zone, is required.
- SOS keeps torque available, so a malfunction can still produce movement. That is why standstill is monitored.

#### Hand Guiding (HG)

- A hand-guiding device is located close to the end effector, and it includes an enabling device and an emergency stop.
- The robot is typically under safety-rated monitored speed, and it is only guided while the enabling device is held in its middle position.
- Before hand guiding begins, the robot must be in a safe state, and all other safeguards relevant to the task must remain active.
- Hand guiding speeds are limited by the risk assessment. A commonly seen figure is 250 mm/s, but the limit must come from the standard and the application.

#### Speed and Separation Monitoring (SSM)

The robot is allowed to move only while the distance between person and robot exceeds a protective separation distance $S_p$. The distance accounts for how far the person can move, how far the robot moves before it reacts, and the robot's stopping distance.

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

with the following contributions:

$$S_h = \int_{t_0}^{t_0+T_r+T_s} v_h(t)\,dt$$



$$S_r = \int_{t_0}^{t_0+T_r} v_r(t)\,dt$$



$$S_s = \int_{t_0+T_r}^{t_0+T_r+T_s} v_s(t)\,dt$$

| Symbol | Meaning |
| --- | --- |
| $S_h$ | Distance the person moves toward the robot during the robot's reaction and stopping time. |
| $S_r$ | Distance the robot moves toward the person during the reaction time. |
| $S_s$ | Robot stopping distance. |
| $T_r$ | Reaction time of sensing, logic, and stop initiation. |
| $T_s$ | Robot stopping time. |
| $C$ | Intrusion distance, which covers the part of the body that can enter the protective field before detection. |
| $Z_d$ | Position uncertainty of the person as measured by the sensor. |
| $Z_r$ | Position uncertainty of the robot. |
| $v_h$, $v_r$, $v_s$ | Speed of the person, speed of the robot toward the person, and robot speed during stopping. |

With a constant assumed person speed $K_h$ (commonly 1600 mm/s in the legacy technical specification [Unverified: confirm the value in the 2025 text]), a simplified form is

$$S_p = K_h \cdot (T_r + T_s) + v_r \cdot T_r + S_s + C + Z_d + Z_r$$

**Example**

Illustrative values: $K_h = 1600\ \text{mm/s}$, $T_r = 0.10\ \text{s}$, $T_s = 0.25\ \text{s}$, $v_r = 500\ \text{mm/s}$ toward the person, $S_s = 120\ \text{mm}$, $C = 200\ \text{mm}$, $Z_d = 100\ \text{mm}$, $Z_r = 50\ \text{mm}$.

$$S_h = 1600 \cdot (0.10 + 0.25) = 560\ \text{mm}$$



$$S_r = 500 \cdot 0.10 = 50\ \text{mm}$$



$$S_p = 560 + 50 + 120 + 200 + 100 + 50 = 1080\ \text{mm}$$

**Output**

At 500 mm/s the protective separation distance is about 1080 mm. In a speed-dependent design, the safety function recomputes $S_p$ as the robot speed changes and limits $v_r$ so that the measured distance never falls below $S_p$. Lower speeds shrink $S_r$ and $S_s$, which allows the robot to work closer to the person. Values are illustrative and must come from measured stopping behavior and the actual sensor specification.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="800" height="430" role="img" aria-label="Speed and Separation Monitoring Zones (svg_diagram)">
<title>Speed and Separation Monitoring Zones (svg_diagram)</title>
<rect width="800" height="430" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Speed and Separation Monitoring Zones (svg_diagram)</text>
<circle cx="250" cy="220" r="190" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" stroke-dasharray="8 5" />
<circle cx="250" cy="220" r="130" fill="#fff8e1" stroke="#ef6c00" stroke-width="2" stroke-dasharray="8 5" />
<circle cx="250" cy="220" r="70" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<circle cx="250" cy="220" r="22" fill="#cfd8dc" stroke="#37474f" stroke-width="2" />
<text x="250" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#263238">Robot</text>
<text x="250" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b71c1c">Stop zone</text>
<text x="250" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#e65100">Reduced speed zone</text>
<text x="250" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b5e20">Full speed zone</text>
<circle cx="620" cy="220" r="14" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<line x1="620" y1="234" x2="620" y2="270" stroke="#1565c0" stroke-width="3" />
<line x1="600" y1="248" x2="640" y2="248" stroke="#1565c0" stroke-width="3" />
<line x1="620" y1="270" x2="606" y2="296" stroke="#1565c0" stroke-width="3" />
<line x1="620" y1="270" x2="634" y2="296" stroke="#1565c0" stroke-width="3" />
<text x="620" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">Person</text>
<line x1="590" y1="205" x2="450" y2="205" stroke="#37474f" stroke-width="2" marker-end="url(#arrSsm)" />
<text x="520" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#37474f">Approach</text>
<line x1="272" y1="378" x2="606" y2="378" stroke="#6a1b9a" stroke-width="2" marker-start="url(#arrSsm)" marker-end="url(#arrSsm)" />
<text x="440" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#6a1b9a">Measured separation distance compared with S_p</text>
<text x="400" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Zone radii are set from S_p at each permitted robot speed. Values are application-specific.</text>
</svg>

```mermaid
stateDiagram-v2
    [*] --> Stopped: power-up
    Stopped --> ReducedSpeed: reset accepted and protective zone clear
    ReducedSpeed --> FullSpeed: reduced-speed zone clear
    FullSpeed --> ReducedSpeed: person enters reduced-speed zone
    ReducedSpeed --> ProtectiveStop: person enters stop zone
    FullSpeed --> ProtectiveStop: person enters stop zone
    ProtectiveStop --> ReducedSpeed: zone clear, delay elapsed, auto-resume justified
    ProtectiveStop --> Stopped: zone clear but manual reset required
    ReducedSpeed --> Stopped: sensor fault or mode change
    FullSpeed --> Stopped: sensor fault or mode change
    ProtectiveStop --> Stopped: sensor fault or mode change
```

Design considerations for SSM:

- **Safety-rated sensing:** The sensing path (scanners, 3D safety cameras, radar, or others) must meet the integrity required for the function and must report its own faults.
- **Zone switching:** Speed limits must be in force before the person reaches the corresponding distance. The entry into a reduced-speed state must be monitored, with a fault reaction if the speed is not reached in time.
- **Occlusion and shadowing:** Sensors that cannot see a person behind equipment must be complemented by other sensors or geometry.
- **Restart behavior:** Automatic resume after the person leaves is subject to the same conditions as SRMS.
- **Robot stopping data:** The stopping time and distance must come from measurements at the worst-case speed, payload, and pose, not from catalog averages.

#### Power and Force Limiting (PFL)

PFL allows physical contact. The principle is that the energy transferred in a contact must remain below the tolerance of the body region involved.

Two contact types are distinguished:

- **Quasi-static contact**, with sustained loading where the body can be clamped. Limits are on force and pressure.
- **Transient contact**, where the body part can recoil. [Unverified] Limits are often allowed to be higher than the quasi-static limits, and the contact duration that separates the two types is of the order of half a second in the legacy specification.

The 2025 edition provides biomechanical limits for permissible force and pressure and defines the measurement procedures for validating them. [sick](https://www.sick.com/kr/ko/w/blog-robotic-norm-iso10218)[sick](https://www.sick.com/jp/ja/w/blog-robotic-norm-iso10218)

Illustrative body-region force limits (the format of the legacy ISO/TS 15066 annex, to be confirmed against the 2025 edition [Unverified]):

| Body Region | Quasi-static Force Limit (approx.) |
| --- | --- |
| Hand and fingers | 140 N |
| Chest | 140 N |
| Upper arm and elbow | 150 N |
| Abdomen | 110 N |
| Thighs and knees | 220 N |
| Skull, forehead, and face | Contact should be avoided by design |

Pressure limits also apply, and the lower of the force and the pressure criterion governs. For a contact area $A$,

$$p = \frac{F}{A}$$

##### Allowable Speed from a Two-Body Model

A common design approach models the human body region as a spring of stiffness $k$ and the robot as an effective mass $m_R$. For a collision of effective masses $m_H$ (body region) and $m_R$, the reduced mass is

$$\mu = \left(\frac{1}{m_H} + \frac{1}{m_R}\right)^{-1}$$

Equating the kinetic energy of the relative motion to the energy stored in the compressed spring at the permissible force gives

$$\frac{1}{2}\mu v_{rel}^2 = \frac{F_{max}^2}{2k}$$



$$v_{rel,max} = \frac{F_{max}}{\sqrt{\mu\,k}}$$

The robot's effective mass is often approximated as

$$m_R = \frac{M}{2} + m_L$$

where $M$ is the moving robot mass and $m_L$ the payload including end effector.

**Example**

All values are assumed for illustration, not taken from the standard. $M = 20\ \text{kg}$, $m_L = 3\ \text{kg}$, so $m_R = 10 + 3 = 13\ \text{kg}$. Body-region effective mass $m_H = 2.0\ \text{kg}$, stiffness $k = 75\,000\ \text{N/m}$, permissible force $F_{max} = 140\ \text{N}$.

$$\mu = \left(\frac{1}{2.0} + \frac{1}{13}\right)^{-1} = 1.733\ \text{kg}$$



$$v_{rel,max} = \frac{140}{\sqrt{1.733 \cdot 75\,000}} = \frac{140}{360.6} = 0.388\ \text{m/s}$$

**Output**

The permissible relative speed for this case is about 388 mm/s. The result is only a design estimate. The actual contact force, pressure, and the true contact geometry must be measured on the built application, and the sharpest or smallest contact area (which maximizes pressure) often governs.

##### Practical PFL Considerations

- Rounded edges, padding, and compliant covers reduce pressure and increase contact time.
- The end effector and workpiece are part of the contact analysis. A gripper holding a sharp or heavy part can turn a collaborative robot into a hazardous one.
- Pinch points against fixtures and between robot links are assessed for quasi-static loading.
- Head and face contact is avoided by layout, speed limits, or sensing.
- Force-limit settings and collision detection thresholds need integrity and parameter protection suited to the claimed function.

### Collaborative Workspace and End-Effector Design

| Topic | Consideration |
| --- | --- |
| Layout | Keep fixtures, tables, and walls clear of pinch geometries, or provide sufficient clearance. |
| Workspace marking | Mark the collaborative workspace on the floor and with indicators so persons know where the robot may move. |
| Gripper design | Limit gripping force, and prevent finger pinching. Hold the workpiece on power loss or air loss, or guard against its release. |
| Tool hazards | Guard sharp, hot, or energetic tools, or use only in non-collaborative tasks. |
| Tool changing | Interlock tool changers so a tool cannot be released while loaded. |
| Payload variation | Re-check stopping data and contact calculations when payload changes. |
| Operator posture | Allow the operator to reach the task without leaning into robot paths. |
| Indicators | Use lights or displays that show robot state (stopped, reduced speed, active). |

### Safety System Architecture with PLCs

In a robot cell, the safety PLC or safety relay logic supervises the safeguards and commands the robot's safety interface. The robot controller also contains its own safety functions (for example monitored speed and position limits) that are certified by the robot manufacturer.

| Interface Signal | Direction | Typical Implementation |
| --- | --- | --- |
| Emergency stop chain | Both | Dual-channel contact or OSSD circuit, with feedback, per ISO 13850. |
| Protective (safeguard) stop | Safety PLC to robot | Dual-channel safe input, and automatic or manual reset behavior as risk requires. |
| Enabling device | Pendant to robot | Dual-channel three-position device (IEC 60947-5-8). |
| Mode selector | Safety-rated | Dual-channel selector, read by both the robot and the cell safety logic. |
| Reduced-speed or zone select | Safety PLC to robot | Dual-channel safe inputs that select a monitored speed or space limit set. |
| Robot safe state outputs | Robot to safety PLC | Safe outputs indicating standstill, speed below limit, or axis within zone. |
| Safeguard status | Sensors to safety PLC | OSSD pairs from scanners and curtains, with external device monitoring. |
| Safety fieldbus | Between safety PLC and robot | PROFIsafe, CIP Safety, or Safety over EtherCAT telegrams carrying the same functions with less wiring. |

Design principles:

- The standard (non-safety) PLC never performs a safety function. It may only supervise, log, and sequence.
- Safety parameters in the robot, scanner, and safety PLC are protected by passwords or checksums, and each change requires revalidation.
- Reset functions are monitored manual resets that act on the falling edge and sit outside the danger zone with a clear view of it.
- Restoring a safeguard must never restart the robot by itself. A fresh start command is required unless the risk assessment justifies automatic resumption.
- Muting, bypass, and override of a robot safeguard follow the same principles as other machines, and they are time-limited and supervised.

#### Illustrative Structured Text for SSM Zone Logic

The following is a teaching sketch of the zone logic only. Production implementations must use certified safety function blocks on a certified safety controller, and the robot's own monitored speed limit and stop function must be configured and validated on the robot. Behavior varies by vendor, sensor type, and standard.

```pascal
FUNCTION_BLOCK FB_SSM_ZoneLogic
VAR_INPUT
    ScannerOK         : BOOL;  // scanner healthy (no internal fault)
    ProtZoneClear     : BOOL;  // TRUE = stop zone free (from scanner OSSD)
    SlowZoneClear     : BOOL;  // TRUE = reduced speed zone free
    ModeCollab        : BOOL;  // safety-rated mode: collaborative operation selected
    AutoResumeAllowed : BOOL;  // cell constant from the risk assessment
    ResetPB           : BOOL;  // validated reset pulse (monitored reset done elsewhere)
END_VAR
VAR_OUTPUT
    RunPermit     : BOOL;      // TRUE = robot safeguard-stop input released
    SpeedLimitReq : BOOL;      // TRUE = robot must run under the reduced speed limit
    ResetRequired : BOOL;      // drive a flashing reset lamp
END_VAR
VAR
    State  : INT := 0;         // 0 Stopped, 1 Full speed, 2 Reduced speed, 3 Protective stop
    tClear : TON;
    rReset : R_TRIG;
END_VAR
VAR CONSTANT
    T_CLEAR_DELAY : TIME := T#1s;  // zone must stay clear before any resume
END_VAR

rReset(CLK := ResetPB);
tClear(IN := (State = 3) AND ProtZoneClear, PT := T_CLEAR_DELAY);

CASE State OF
    0: // Stopped: safe state after power-up, fault, or mode change
        RunPermit     := FALSE;
        SpeedLimitReq := TRUE;
        ResetRequired := ScannerOK AND ProtZoneClear AND ModeCollab;
        IF ScannerOK AND ProtZoneClear AND ModeCollab AND rReset.Q THEN
            State := 2;        // always restart under the reduced speed limit
        END_IF;

    1: // Full speed
        RunPermit     := TRUE;
        SpeedLimitReq := FALSE;
        ResetRequired := FALSE;
        IF (NOT ScannerOK) OR (NOT ModeCollab) THEN
            State := 0;
        ELSIF NOT ProtZoneClear THEN
            State := 3;
        ELSIF NOT SlowZoneClear THEN
            State := 2;
        END_IF;

    2: // Reduced speed: robot must confirm the speed limit is active (monitored in the robot)
        RunPermit     := TRUE;
        SpeedLimitReq := TRUE;
        ResetRequired := FALSE;
        IF (NOT ScannerOK) OR (NOT ModeCollab) THEN
            State := 0;
        ELSIF NOT ProtZoneClear THEN
            State := 3;
        ELSIF SlowZoneClear THEN
            State := 1;
        END_IF;

    3: // Protective stop
        RunPermit     := FALSE;
        SpeedLimitReq := TRUE;
        ResetRequired := FALSE;
        IF (NOT ScannerOK) OR (NOT ModeCollab) THEN
            State := 0;
        ELSIF tClear.Q THEN
            IF AutoResumeAllowed THEN
                State := 2;    // automatic resume, justified by the risk assessment
            ELSE
                State := 0;    // manual reset required
            END_IF;
        END_IF;
END_CASE;
```

Points the sketch deliberately leaves to the certified platform: dual-channel evaluation, discrepancy monitoring, feedback that the robot actually entered the reduced-speed state, and a monitored reset with timing windows.

### Restart, Reset, and Mode Changes

| Situation | Required Behavior |
| --- | --- |
| Emergency stop released | Reset clears the latched stop only. A separate start command is required. |
| Perimeter guard closed | Closing a guard must not restart the robot by itself. |
| Light curtain or scanner cleared (non-collaborative) | Restart interlock with manual reset from outside the zone with a view of it, if a person can remain inside. |
| Collaborative protective stop cleared | Automatic resume only if no person can remain undetected and the stop type allows it. |
| Mode change | Moving between manual and automatic modes must not cause motion. Safeguards for the new mode become active immediately. |
| Power-up | The robot starts in a safe state, and a reset and start are required. |
| Safety fault | The cause is removed, the diagnostic is verified, and a reset is performed before restart. |

### Cybersecurity and Safety

The updated robot standards require protection against unauthorised access, tampering, and network attacks, referring to IEC 62443 and related guidance such as ISO/TR 22100-4 and IEC TS 63074. In practice for PLC-based cells: [mitsubishielectric](https://se-fa.mitsubishielectric.com/fa/news/blog/avoid-getting-into-trouble-with-safety)

- Segment the safety network from the enterprise and internet-facing networks.
- Restrict write access to safety parameters, and require authentication and a recorded checksum.
- Disable unused services and ports on robot controllers and safety PLCs.
- Control remote access and maintenance connections, with logging.
- Treat firmware changes as safety-relevant changes that require revalidation.
- Make sure a compromised standard PLC cannot alter safety logic, safety I/O, or robot safety configuration.

### Verification and Validation

Validation covers the robot, the safeguards, the safety logic, and for collaborative tasks, the measured contact values. It is performed at commissioning and after relevant changes.

| Area | Test | Expected Result |
| --- | --- | --- |
| Emergency stop | Trigger from every station while the robot moves | Robot stops with the specified stop category, and a separate start is required. |
| Protective stop | Interrupt each safeguard | Robot stops and does not restart until the restart condition is met. |
| Stopping performance | Measure stopping time and distance at worst-case speed, payload, and pose | Values match the data used in safe distance calculations. |
| Perimeter distance | Compare actual distances with the ISO 13855 calculation | Distances meet or exceed the calculated minimum. |
| Guard locking | Open a locked guard at speed | The guard stays locked until standstill is confirmed. |
| Enabling device | Release and squeeze fully | Motion stops in both cases. |
| Mode selection | Switch modes in each state | No motion is caused by the switch, and mode-specific functions apply. |
| Speed limits | Exceed the limit in manual or collaborative mode under test conditions | Fault reaction occurs. |
| SSM | Approach at specified speeds from different directions | Speed reduction and stop occur at distances not below $S_p$, with no sensor blind spots. |
| SRMS | Enter and leave the collaborative workspace | Robot stops and monitored standstill is maintained, and resume follows the defined rule. |
| Hand guiding | Release the enabling device or exceed the speed limit | Robot stops. |
| PFL | Measure force and pressure at critical contact points with calibrated devices | Values are below the limits for the body regions concerned. |
| Fault injection | Disconnect a sensor, short channels, remove a signal | Fault is detected and the safe state is reached. |
| Cybersecurity | Attempt unauthorized parameter change | Change is rejected and logged. |

Document test results, instruments, software versions, and parameter checksums, and repeat the affected tests after any change to hardware, software, layout, payload, or tooling.

### Common Design Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Treating a "cobot" as inherently safe | Unassessed tool, workpiece, or pinch hazards | Assess the whole application and each task. |
| Using catalog stopping data instead of measurement | Safe distance too short | Measure at worst-case conditions. |
| Standard PLC limiting speed in a collaborative mode | No safety integrity | Use safety-rated monitored speed in the robot or safety controller. |
| Ignoring end-effector hazards | Injury from tool or dropped workpiece | Assess and guard the tool, and hold workpieces on power loss. |
| Automatic resume after SRMS without justification | Restart with a person in the hazard zone | Require manual reset or prove detection is complete. |
| Sensor blind spots in SSM | Person undetected | Add sensors, change geometry, or restrict access. |
| Speed limit not active before the person arrives | Contact at full speed | Monitor speed-limit entry with a fault reaction. |
| Force limits set from a single contact assumption | Higher pressure on small contact areas | Measure at the real contact geometries. |
| Reset reachable from inside the cell | Restart with a person inside | Move the reset outside, with a view of the whole cell. |
| Safety parameters unprotected | Silent weakening of limits | Use passwords, checksums, and change control. |
| Unlocking guard on a short fixed timer | Access to a moving robot | Use a standstill signal or a timer longer than the worst-case run-down. |
| Applying the 2011 blanket PL to a new project without risk analysis | Over- or under-designed functions | Assign an application-specific PL per function and justify it. |
| Not revalidating after payload or tool change | Contact limits exceeded | Include payload and tooling in the change management process. |

### Regulatory and Conformity Notes

- **EU:** A robot is typically supplied as partly completed machinery with a declaration of incorporation, and the integrator takes responsibility for the whole cell, including CE marking. The Machinery Regulation applies from January 2027 and replaces the Machinery Directive. [Unverified] Harmonized standard listings and transition rules for the 2025 editions need to be checked at the time of use. [sick](https://www.sick.com/br/en/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- **Significant modification:** A significant change to an existing robot system may require a new conformity assessment.
- **United States:** There is no single federal robot standard. OSHA enforces machine guarding and energy control rules, and national consensus standards (the A3 R15.06 adoption of ISO 10218) are used as the recognized state of the art.
- **Other regions:** Canada (CSA Z434) and other regions maintain their own adoptions.

### Documentation and Lifecycle

- Record the application risk assessment, including each task, hazard, and the chosen protective measure.
- Document each safety function with its description, required PL or SIL, response time, and fault reaction.
- Retain robot manufacturer safety data, certificates, and integration instructions that apply to the installed model and firmware.
- Record safeguard distance calculations, stopping measurements, $S_p$ calculations, and PFL contact measurements.
- Store safety parameter backups with checksums and the validation date.
- Provide operating and maintenance instructions covering modes, restart rules, and collaborative workspace rules.
- Define inspection and proof test intervals, including brake tests and sensor function tests.
- Apply management of change to hardware, software, layout, payload, tooling, and network changes.
- Train operators and maintenance staff in the meaning of indicators, zones, and restart procedures.

**Key Points**

- Robot safety is governed by the two parts of ISO 10218, with Part 1 for robot manufacturers and Part 2 for integrators, supported by ISO 12100, ISO 13849-1, IEC 62061, ISO 13855, and IEC 61496.
- The 2025 edition introduces robot classes, a classification of safety functions as required, optional, or conditional, application-specific performance levels, cybersecurity requirements, and the incorporation of the former ISO/TS 15066 content.
- There are four collaborative operation types: safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting. Several can be combined in one application.
- A collaborative application, not a robot model, is what is assessed as safe, so tools, workpieces, and pinch points must be part of the risk assessment.
- SSM depends on the protective separation distance $S_p$, built from human movement, robot reaction, robot stopping distance, intrusion distance, and position uncertainties.
- PFL depends on measured force and pressure compared with body-region limits, and the two-body relation $v_{rel,max} = F_{max}/\sqrt{\mu k}$ gives only a design estimate.
- Stopping time and distance must be measured on the real robot at worst-case conditions and used in the safe distance calculations.
- The safety PLC, safeguards, and robot safety functions form one safety function chain whose integrity adds across subsystems.
- Restoring a safeguard must never restart the robot automatically unless a risk assessment justifies it, and reset must be outside the danger zone with a clear view.
- Validation uses functional tests, fault injection, and calibrated contact measurements, and it is repeated after changes.

**Conclusion**

Robot and collaborative safety standards turn a general risk assessment into concrete requirements for robot design, cell integration, and human-robot interaction. The 2025 revision consolidates collaborative requirements into the main robot standards, replaces blanket integrity levels with risk-based ones, and adds cybersecurity expectations. For PLC and safety-system engineers, the practical work is to select the right operation type for each task, calculate and measure stopping and separation behavior, implement the safeguards and monitored functions in certified safety hardware, and validate contact limits where contact is allowed. Verify all parameters, clause references, thresholds, and regulatory status against the current editions of the standards and the specific robot and sensor documentation for the application.

**Related Topics**

- Task-based risk assessment methods for robot cells (ISO 12100 and sector guidance)
- Safety-rated monitored speed and position functions in robot controllers
- Safe Torque Off and drive-integrated safety functions (IEC 61800-5-2)
- Safe distance calculation and safeguard positioning (ISO 13855, ISO 13857)
- Safety laser scanners, 3D safety cameras, and radar for person detection (IEC 61496)
- Interlocked guards with guard locking and standstill release (ISO 14119)
- Emergency stop circuit design and stop categories (ISO 13850, IEC 60204-1)
- Muting, bypass, and reset function design for robot cells
- Gripper and end-effector safety design (ISO/TR 20218-1)
- Biomechanical limit measurement devices and PFL validation procedures
- Mobile manipulators and AGV-mounted robots (ISO 3691-4, ANSI/A3 R15.08)
- Industrial cybersecurity for safety systems (IEC 62443, IEC TS 63074)
- Performance Level determination and verification (ISO 13849-1) and SIL (IEC 62061)
- EU Machinery Regulation conformity and technical file preparation