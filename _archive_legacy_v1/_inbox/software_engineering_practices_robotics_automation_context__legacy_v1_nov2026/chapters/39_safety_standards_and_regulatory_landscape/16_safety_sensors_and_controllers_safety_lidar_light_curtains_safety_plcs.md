## Safety Sensors and Controllers (Safety Lidar, Light Curtains, Safety PLCs)


### Overview

Safety sensors and safety controllers are the detecting and deciding parts of a machine's safety function. A **safety function** is a protective action, for example "stop the robot when a person enters the cell." It is built as a chain of three subsystems: an input device that detects a hazardous condition, a logic device that evaluates it, and a final element that removes the hazard.

- **Safety lidar** (safety laser scanner) detects people in a configurable area by measuring distance with infrared light. Its standardized name is an active opto-electronic protective device responsive to diffuse reflection (AOPDDR).
- **Light curtains** (and light grids) detect objects that interrupt a plane of infrared beams. They are a classic access and point-of-operation safeguard.
- **Safety PLCs** (safety controllers) are programmable controllers with redundant, self-diagnosing hardware that evaluate safety inputs and drive safety outputs, such as Safe Torque Off (STO) on servo drives.

In robotics and automation these devices protect robot cells, palletizers, press and assembly lines, and mobile robots (AMRs and AGVs). Their selection, placement, and integration are governed by machinery safety standards. A device certified for use in safety functions is not enough on its own. The installer must also prove that it is positioned correctly, that the machine stops in time, and that the complete safety function reaches its required integrity.

**Key Points**

- A safety function is only as strong as its weakest subsystem. Sensors, logic, and final elements are all verified against a target Performance Level (PL, ISO 13849-1) or Safety Integrity Level (SIL, IEC 62061 and IEC 61508).
- Electro-sensitive protective equipment (ESPE) is classified as Type 2, 3, or 4 by IEC 61496-1. The type sets the fault tolerance and test requirements.
- The separation distance between the detection zone and the hazard (ISO 13855) depends on the total system response time, so the stopping time of the machine is part of the sensor calculation.
- Safety PLCs combine redundant processing, safe I/O with fault detection, and safety-rated communication, and they require a controlled safety program life cycle.
- Standard (non-safety) lidar, such as navigation or mapping lidar, must never be used as the safeguard. Only devices certified to the relevant safety standards are suitable.
- The standards for safety lidar and safeguard positioning were revised recently, so projects should check the edition they apply.

### The Safety Chain

(svg_diagram) The figure below shows the typical architecture of a safety function that uses these devices.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 370" width="800" height="370" role="img" aria-label="Safety function chain (svg_diagram)">
<title>Safety Function Chain: Sensors, Controller, Final Elements (svg_diagram)</title>
<rect width="800" height="370" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Safety Function Chain: Sensors, Controller, Final Elements (svg_diagram)</text>
<text x="125" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Input subsystem</text>
<text x="400" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Logic subsystem</text>
<text x="675" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Output subsystem</text>
<rect x="20" y="70" width="210" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="125" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Light curtain</text>
<text x="125" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ESPE Type 4, OSSD outputs</text>
<rect x="20" y="140" width="210" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="125" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety lidar</text>
<text x="125" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">AOPDDR, protective fields</text>
<rect x="20" y="210" width="210" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="125" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">E-stop, interlocks,</text>
<text x="125" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">enabling device</text>
<rect x="300" y="80" width="200" height="170" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="400" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Safety controller</text>
<text x="400" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Dual-channel logic</text>
<text x="400" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safe I/O, safe fieldbus</text>
<text x="400" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Diagnostics, EDM,</text>
<text x="400" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">restart interlock, muting</text>
<rect x="570" y="70" width="210" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="675" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Servo drive</text>
<text x="675" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safe Torque Off (STO)</text>
<rect x="570" y="140" width="210" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="675" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safety contactors,</text>
<text x="675" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">holding brakes</text>
<rect x="570" y="210" width="210" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="675" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Robot, AMR, machine</text>
<text x="675" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(reaches safe state)</text>
<line x1="230" y1="95" x2="298" y2="120" stroke="#333333" stroke-width="1.5" marker-end="url(#sarr)" />
<line x1="230" y1="165" x2="298" y2="165" stroke="#333333" stroke-width="1.5" marker-end="url(#sarr)" />
<line x1="230" y1="235" x2="298" y2="210" stroke="#333333" stroke-width="1.5" marker-end="url(#sarr)" />
<line x1="500" y1="120" x2="568" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#sarr)" />
<line x1="500" y1="165" x2="568" y2="165" stroke="#333333" stroke-width="1.5" marker-end="url(#sarr)" />
<line x1="500" y1="210" x2="568" y2="235" stroke="#333333" stroke-width="1.5" marker-end="url(#sarr)" />
<line x1="675" y1="190" x2="675" y2="208" stroke="#333333" stroke-width="1.5" marker-end="url(#sarr)" />
<text x="400" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Response time: T = t(sensor) + t(controller) + t(machine stopping)</text>
<text x="400" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Integrity: PFHd,total = sum of PFHd of the subsystems (each subsystem must also meet the target PL or SIL)</text>
<text x="400" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Solid arrows: safety signals. The safe state is normally de-energized.</text>
</svg>

### Standards Landscape

| Standard | Subject | Refresher |
| --- | --- | --- |
| ISO 12100 | Risk assessment and risk reduction for machinery | The process that identifies hazards and decides which safety functions are needed |
| ISO 13849-1 (2023 edition) | Safety-related parts of control systems | Defines Performance Level (PL a to e), categories, MTTFd, DC, and CCF |
| IEC 62061 | Functional safety of machinery control systems | SIL-based alternative to ISO 13849-1 (SIL 1 to 3) |
| IEC 61508 | Generic functional safety | Parent standard for SIL, hardware, and software requirements |
| IEC 61496-1 (2020 edition) | ESPE general requirements and tests | Defines ESPE Types 2, 3, 4 and general test requirements |
| IEC 61496-2 | Active opto-electronic protective devices (AOPD), such as light curtains | Particular requirements for light curtains and light grids |
| IEC 61496-3 (2025 edition) | AOPDDR, safety laser scanners and 3D lidar | Particular requirements for safety lidar |
| IEC/TS 61496-4-x | Vision-based protective devices (VBPD) | Camera-based protective equipment, including stereoscopic systems |
| IEC/TS 62998 series | Safety-related sensors used for protection of persons | Guidance on sensor technologies and algorithms |
| ISO 13855 (2024 edition) | Positioning of safeguards with respect to the approach of the human body | Separation distance calculations |
| IEC 61131-6 | Functional safety for programmable controllers | Safety PLC requirements |
| IEC 61784-3 series | Functional safety fieldbus profiles | Safety communication profiles (for example PROFIsafe, CIP Safety, FSoE) |
| EN 50159 | Safety-related communication in transmission systems | Threat model for safety messages |
| IEC 60204-1 | Electrical equipment of machines | Stop categories, emergency stop, wiring and verification rules |
| IEC 60825-1 | Safety of laser products | Eye safety classification of the scanner's emitter |
| ISO 10218-1/-2 | Industrial robot safety | Type C standards for robots and robot systems [Unverified: confirm the current editions] |
| ISO 3691-4 | Driverless industrial trucks | Type C standard for AGVs and AMRs with personnel detection |

**Recent revisions that matter.**

- The fourth edition of IEC 61496-3 replaces the third edition of 2018 and is a technical revision that moved some requirements and test procedures into IEC 61496-1:2020. It was published on 14 August 2025. [ansi](https://webstore.ansi.org/standards/iec/iec61496ed2025)[iec](https://webstore.iec.ch/en/publication/109182)
- The European adoption, EN IEC 61496-3:2025, was approved by CENELEC on 18 September 2025, supersedes the 2019 edition, and has a conflicting-national-standards withdrawal date of 31 October 2028. [gov](https://normy.normoff.gov.sk/norma/141548/nahlad)
- Among the changes, the minimum probability of detection and fault detection requirements for Type 2 AOPDDR were changed, and using the AOPDDR as a trip device is described as an optional function in an annex. [ansi](https://webstore.ansi.org/standards/iec/iec61496eden2025)
- The 2025 edition of IEC 61496-3 references the 2024 edition of ISO 13855 and the technical specification IEC/TS 62998-3:2023. National adoptions of ISO 13855 are already in use, for example DIN EN ISO 13855 of October 2025. [gov](https://normy.normoff.gov.sk/norma/141548/nahlad)[dguv](https://publikationen.dguv.de/widgets/pdf/download/article/5235)
- Companion standards in national catalogs include EN IEC 61496-1:2020, EN ISO 13849-1:2023, and EN 60204-1:2018+A1:2025. [evs](https://www.evs.ee/et/evs-en-iec-61496-3-2025)

Edition status differs by region and contract. Confirm which editions your certification route cites before design freeze.

### Functional Safety Metrics

A safety function must reach a required integrity level. For high-demand or continuous operation, the target is expressed as an average probability of dangerous failure per hour.

| PL (ISO 13849-1) | $PFH_d$ (per hour) | SIL equivalent (IEC 62061 / IEC 61508, high demand) |
| --- | --- | --- |
| a | $10^{-5}$ to $< 10^{-4}$ | none |
| b | $3 \times 10^{-6}$ to $< 10^{-5}$ | SIL 1 band begins ($10^{-6}$ to $< 10^{-5}$) |
| c | $10^{-6}$ to $< 3 \times 10^{-6}$ | SIL 1 |
| d | $10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| e | $10^{-8}$ to $< 10^{-7}$ | SIL 3 |

The PL-to-SIL correspondence is approximate. The two standards also differ in architecture and software requirements, so equating them is a rough guide only.

ISO 13849-1 defines the following parameters to achieve a PL:

- **Category** (B, 1, 2, 3, 4): the structural architecture. Category 3 tolerates a single fault with detection. Category 4 tolerates single faults and fault accumulation.
- **MTTFd** (mean time to dangerous failure of a channel): low, medium, or high.
- **DC** (diagnostic coverage): none, low, medium, or high.
- **CCF** (common cause failure) measures: the standard requires a minimum score on its scoring table (65 points) for redundant categories.

Subsystems in series combine by adding their dangerous failure rates:

$$PFH_{d,total} = \sum_{i=1}^{n} PFH_{d,i}$$

This sum is necessary but not sufficient. Every subsystem must also satisfy the architectural and systematic requirements of the target PL or SIL.

**Mapping ESPE types to integrity.** IEC 61496-1 defines three ESPE types, which relate to the achievable integrity as follows:

| ESPE Type | Fault behavior | Typical Category | Typical PL | Typical SIL |
| --- | --- | --- | --- | --- |
| Type 2 | Periodic test detects faults between tests, and a fault between tests can cause loss of the safety function | 2 | c | 1 |
| Type 3 | A single fault does not lose the safety function, although accumulation of faults may | 3 | d | 2 |
| Type 4 | A single fault does not lose the safety function, and fault accumulation is also covered | 4 | e | 3 |

### Light Curtains

#### Principle and Parameters

A light curtain consists of an emitter and a receiver. Pulsed, coded infrared beams are transmitted between them. When an opaque object breaks one or more beams, the receiver switches its safety outputs off. These outputs are called Output Signal Switching Devices (OSSDs). They are a redundant pair of semiconductor outputs with test pulses, and they are connected to the safety controller.

| Parameter | Meaning | Design Impact |
| --- | --- | --- |
| Detection capability (resolution) | Smallest object that is reliably detected anywhere in the field, such as 14, 20, 30, or 40 mm for finger and hand protection | Determines the reach-through term in the separation distance |
| Protected height | Height of the detection plane | Must cover all reachable access paths |
| Beam spacing and number of beams | For body access, 2, 3, or 4 beams at defined heights | Used for access detection where the person's body must be detected |
| Range | Maximum distance between emitter and receiver | Drops when deflection mirrors are used |
| Response time | Time from beam interruption to OSSD switch-off (typically in the range of milliseconds to tens of milliseconds, datasheet-dependent) | Contributes to the total response time $T$ |
| Type, PL, PFHd | Safety classification and failure rate from the datasheet and certificate | Enter into the PL or SIL calculation |

#### Functions

- **External device monitoring (EDM):** The controller checks that the contactor or drive reacts to the safety output, for example by monitoring normally closed feedback contacts. It detects welded contacts.
- **Start and restart interlock:** After the protective field is cleared, the machine does not restart automatically. A deliberate reset action, taken from a position with a full view of the hazard area, is required.
- **Muting:** A temporary, automatic suspension of the protective function while a defined object, such as a pallet, passes through. It needs multiple muting sensors in a defined sequence, a limited muting time, and an indicator lamp. A badly designed muting arrangement is a typical bypass route.
- **Blanking:** Fixed blanking ignores a defined area where an object is permanently present, such as a fixture. Floating blanking allows a limited object to move through the field. Blanking increases the effective detection capability around the blanked area, so the separation distance must be recalculated.
- **Cascading:** Several curtains are chained to one set of outputs. Cascading adds response time, and the combined failure rate must be included in the calculation.
- **Beam coding:** Different codes prevent interference between adjacent curtains.

#### Typical Installation Issues

- **Reflective surfaces** next to the field can bounce light around an object and make it undetected. The standard installation guidance sets minimum distances to reflective surfaces.
- **Reach-around:** A person must not be able to reach over, under, or around the curtain to the hazard. The separation distance and the geometry of the surrounding guarding must close these paths.
- **Mounting position:** Incorrect orientation or a loose mount shifts the field and invalidates the calculation.

### Safety Lidar

#### Principle

A safety laser scanner emits short infrared pulses, typically over a rotating mirror, and measures the time of flight of the light reflected diffusely from objects. This yields distance and angle. The device compares the measured contour against configured protective fields, and it switches its OSSDs or safe network outputs when an object of at least the specified size is in a protective field.

IEC 61496-3 covers devices whose detection zone is two-dimensional (AOPDDR-2D) or three-dimensional (AOPDDR-3D), with emission wavelengths in the range 820 nm to 1 100 nm and a minimum detectable object size from 30 mm to 200 mm, and it excludes simple one-dimensional proximity sensors. It is limited to equipment that detects objects entering or present in a detection zone without human intervention, and it does not address complex classification of the detected object or outdoor applications. [ansi](https://webstore.ansi.org/standards/iec/iec61496ed2025)[ansi](https://webstore.ansi.org/standards/iec/iec61496eden2025)

The last point matters for autonomy. AI-based person classification, or a camera system that differentiates people from objects, is outside what this standard certifies. Such functions are normally treated as non-safety functions, with the safety-rated detection layer providing the protection.

#### Fields and Configuration

| Element | Description |
| --- | --- |
| Protective field | The area that triggers the safety stop. Its size comes from the separation distance calculation. |
| Warning field | A larger area that triggers a non-safety reaction such as slowing down or an alarm. It is not part of the safety function. |
| Field sets (monitoring cases) | Multiple field geometries switched by safe inputs, a safe network message, or speed from a safe encoder. A mobile robot uses larger fields at higher speed and when turning. |
| Reference contour monitoring | Monitors a boundary (for example a wall or door frame) as a reference, to detect a shifted or manipulated scanner. |
| Detection capability | The configured resolution of object detection (for example 30, 40, 50, or 70 mm). Finer values reduce range or increase response time. |
| Multiple sampling | The device requires an object to be detected in several consecutive scans before it trips. This reduces false trips from dust but adds response time. |
| Restart interlock | Manual or automatic restart logic with the same principles as for light curtains. |

#### Performance Characteristics

- Safety lidar usually reaches Type 3, Category 3, PL d, SIL 2. Type 2 variants exist in the standard.
- The device must detect specified test objects with low reflectance (dark materials), because black clothing is the worst case for a diffuse-reflection sensor. Datasheets state the range for a specified reflectance. [Unverified] The standard's exact reflectance factor for the test body should be confirmed in the text.
- Response times, protective field ranges, and angular coverage vary by product. Typical values are tens of milliseconds to over a hundred milliseconds for response times, and ranges of a few meters for the protective field and many meters for the warning field. Always use the datasheet and certificate values for the actual device and configuration.
- Ambient light, dust, fog, steam, direct sunlight, and strongly reflective or retro-reflective surfaces can affect detection or availability. Safety devices must fail safe, so these conditions usually cause stops, not missed detections.
- Several scanners facing each other can interfere. Manufacturers specify interference immunity and mounting recommendations.

#### 3D Safety Lidar and Camera Systems

3D systems monitor a volumetric space. This allows a detection zone that follows the shape of the hazard, such as a cylinder around a robot. The adaptation of ISO 13855 rules to 3D detection zones is described in guidance from the German accident insurance (DGUV), which points to Annex AA of IEC 61496-3 and to IEC/TS 61496-4-3 for supplemental distance factors for stereo camera systems. [dguv](https://publikationen.dguv.de/widgets/pdf/download/article/5235)

### Technology Comparison

| Aspect | Light Curtain | Safety Lidar (2D) | 3D Safety Lidar or Camera |
| --- | --- | --- | --- |
| Detection geometry | Planar beam grid between two units | Planar fan in a single plane | Volume |
| Typical use | Machine access, point of operation, palletizing cell opening | Floor-level area protection, AGV/AMR protection, cell perimeter | Robot-centered zones, collaborative workspaces |
| Detection capability | Fine (finger, hand, or body) | Typically leg or body, finer options exist | Depends on the technology, standard covers 30 to 200 mm |
| Flexibility | Fixed geometry | Switchable field sets | Highly flexible zones |
| Sensitivity to reflections | Moderate | Reduced, but reflectance and dust matter | Technology-dependent |
| Integration complexity | Low | Medium | Higher, with configuration and validation effort |

### Positioning of Safeguards (ISO 13855)

The protective device must be far enough from the hazard that the hazardous motion has stopped before a person can reach it. The general separation distance formula in the 2024 edition is:

$$S = (K \cdot T) + D_{DT} + Z$$

- $S$ is the separation distance. It is the calculated minimum distance between the ESPE position and the hazard zone, and it replaces the older term "minimum distance". [dguv](https://publikationen.dguv.de/widgets/pdf/download/article/5235)
- $K$ is the approach speed of the body or body part. The walking speed assumed by the standard is 1 600 mm/s. [Unverified] Older editions also used 2 000 mm/s for short distances and set a minimum distance of 500 mm. Confirm how the applicable edition treats these cases before reusing old calculations. [dguv](https://publikationen.dguv.de/widgets/pdf/download/article/5235)
- $T$ is the overall system response time, the sum of the sensor response time and the machine (including controller and stopping) response time:

$$T = t_1 + t_2$$

- $D_{DT}$ is the reaching distance through the detection zone. It corresponds to the old intrusion distance $C$, and it depends on the effective detection capability $d_e$. [dguv](https://publikationen.dguv.de/widgets/pdf/download/article/5235)
- $Z$ is a supplemental distance factor for application-dependent effects. It includes measurement errors of the ESPE and the machine (position uncertainties), errors from retro-reflectors near the ESPE, a supplement for lack of ground clearance of moving machinery, and a supplement for decreasing braking torque of moving machinery. [dguv](https://publikationen.dguv.de/widgets/pdf/download/article/5235)

**Reaching distance through the detection zone.** For a detection capability above 40 mm and up to 55 mm, the reaching distance is calculated as 12 times (d_e minus 40) plus 208 mm. For a detection capability above 55 mm up to 120 mm, a reaching distance of 850 mm applies, because an arm cannot be detected reliably. [dguv](https://publikationen.dguv.de/widgets/pdf/download/article/5235)

$$D_{DT} = \begin{cases} 8\,(d_e - 14) & d_e \le 40\ \text{mm} \\ 12\,(d_e - 40) + 208 & 40 < d_e \le 55\ \text{mm} \\ 850 & 55 < d_e \le 120\ \text{mm} \end{cases}$$

The first branch carries over the established finger-and-hand rule of the older edition [Inference: continuity with the second branch at 208 mm supports it, but verify the exact clause]. The other two branches follow the DGUV guidance cited above.

**Ground clearance.** When the ESPE only detects whole-body access, the height of the detection zone above the floor must not exceed 200 mm, and 300 mm is allowed only if the risk assessment shows it is sufficient, because a person can crawl under a detection zone of that height. The DGUV field study cited the same guidance, finding that almost all test subjects could crawl beneath 300 mm. [dguv](https://publikationen.dguv.de/widgets/pdf/download/article/5235)

**Approach angle.** An approach direction with an angle of more than 30 degrees to the detection zone is treated as orthogonal. Orthogonal and parallel approach use different calculation methods. [dguv](https://publikationen.dguv.de/widgets/pdf/download/article/5235)

```mermaid
flowchart TD
    A["Risk assessment: hazard, access paths, required PL or SIL"] --> B["Select safeguard and detection capability d_e"]
    B --> C["Determine total response time T = sensor + controller + machine stopping time"]
    C --> D["Choose approach speed K and reaching distance D_DT"]
    D --> E["Add supplemental factors Z (measurement errors, reflectors, vehicle braking and clearance)"]
    E --> F["Calculate S = K x T + D_DT + Z"]
    F --> G{"Can a person reach over, under, or around the safeguard?"}
    G -- "Yes" --> H["Add guarding or extend the zone, recheck S and ground clearance"]
    H --> F
    G -- "No" --> I["Install, measure actual stopping time, verify by test piece"]
    I --> J{"Measured T <= design T?"}
    J -- "No" --> K["Increase S or reduce stopping time"]
    K --> F
    J -- "Yes" --> L["Document and validate the safety function"]
```

### Safety Controllers

#### Types

| Type | Description | Typical Use |
| --- | --- | --- |
| Safety relay | Fixed-function device with forced-guided relay contacts or electronic outputs, hardwired logic | One or few safety functions, simple cells |
| Configurable safety module | Safety controller programmed by parameters or a graphical editor with limited logic | Mid-size machines, standard function blocks |
| Safety PLC | Programmable safety controller using a safety program (often IEC 61131-3 languages) and safe I/O, usually networked | Complex cells, mixed sensors, multiple operating modes, robot and AMR integration |
| Integrated safety controller in a robot or drive | Safety functions embedded in the robot controller or servo drive, such as safe limited speed | Robot-internal safety, coordinated with external safety PLC |

#### Hardware Architecture

Safety PLCs achieve high integrity through redundancy and self-testing. The common architectures are:

- **1oo2 (one out of two) with cross-comparison:** Two independent processing channels run the same or diverse code. A discrepancy between them drives the system to the safe state.
- **2oo3 (two out of three) voting:** Three channels vote. This tolerates one failure without a stop, which improves availability.
- **Diverse channels:** Different processors or software implementations reduce common-cause failures.

Typical diagnostic measures include CPU instruction tests, RAM and ROM tests with checksums, clock and watchdog monitoring, supply voltage monitoring, communication monitoring, and periodic output tests.

#### Safe Inputs and Outputs

- **Dual-channel inputs** are evaluated for agreement. A discrepancy time defines how long the two channels may disagree, for example during switching of a two-channel contact. A longer discrepancy indicates a fault.
- **Test pulses** on the outputs of safety sensors, or on the controller's own supply lines, detect short circuits between channels and to 24 V or 0 V. Cross-circuit detection is needed for fault tolerance of wiring.
- **OSSD inputs** accept the redundant semiconductor outputs of light curtains and scanners, and tolerate their test pulses.
- **Safe outputs** are usually redundant, with a read-back of the actual output state. They de-energize to reach the safe state. Examples are dual-channel STO outputs to drives.
- **EDM inputs** read the feedback contacts of contactors or the STO feedback of drives.

#### Safety Software

The safety application program is developed under a controlled lifecycle. ISO 13849-1 calls the application-specific part safety-related application software (SRASW) and the manufacturer's firmware safety-related embedded software (SRESW). Key practices:

- A V-model lifecycle with specification, design, implementation, verification, and validation steps.
- Use of certified function blocks and a restricted language subset, with limited complexity.
- Separation of safety and non-safety program parts, with defined interfaces.
- A program **signature** (a checksum or identifier of the verified program) that is recorded at validation. A changed signature shows that the program was modified.
- Access protection (passwords, authorization levels) for changes, and re-verification after any change.
- Documentation of the safety function specification, with test cases that cover each function, each fault reaction, and each operating mode.

PLCopen Safety defines standardized function blocks. Commonly used blocks (vendor libraries may differ in names and parameters) include emergency stop evaluation, ESPE evaluation, guard monitoring, two-hand control, muting, external device monitoring, enabling switches, and drive-related blocks for safe stop, safely limited speed, and brake control.

```mermaid
flowchart TD
    A["Safety function specification (inputs, logic, outputs, safe state, response time, PL or SIL)"] --> B["Safety program design (architecture, certified function blocks)"]
    B --> C["Implementation in the vendor's safety engineering tool"]
    C --> D["Verification: static checks, simulation, review"]
    D --> E["Download to the safety CPU, record program signature"]
    E --> F["Validation on the real machine: all functions, fault injection, stopping time measurement"]
    F --> G{"All tests pass?"}
    G -- "No" --> H["Correct, re-verify, new signature"]
    H --> D
    G -- "Yes" --> I["Release with documentation and access protection"]
    I --> J["Operation: periodic tests, change management, re-validation after any change"]
    J --> H
```

#### Safe Communication

Safety PLCs exchange safety data with remote safe I/O, drives, and other controllers over standard industrial networks. They use the **black channel** principle: the safety protocol layer detects every communication error, so the underlying network does not need to be safe. Protocol profiles are defined in the IEC 61784-3 series, and common examples are PROFIsafe, CIP Safety, and Fail Safe over EtherCAT (FSoE). [Unverified] Confirm the exact part numbers for each profile in the standard series.

The communication threats that the safety layer must handle are those listed in EN 50159:

| Threat | Typical Countermeasure |
| --- | --- |
| Corruption | CRC over safety data |
| Repetition | Sequence number or counter |
| Deletion | Sequence number |
| Insertion | Unique connection or address identifiers, authentication |
| Re-sequencing | Sequence number |
| Delay | Time expectation (watchdog) |
| Masquerade | Authenticity check, unique addresses |

On a loss or error, the safe I/O drives its outputs to the safe state after the watchdog time. That watchdog time contributes to the system response time and must be included in $T$.

Safety communication is also a cybersecurity concern. A safety protocol protects against random errors, not against deliberate manipulation. Network segmentation, access control, and secure engineering workstations are needed, with guidance from IEC 62443 and IEC TR 63074 for the interaction of safety and security [Unverified: confirm the document number].

### Worked Example: Robot Cell With Light Curtain, Safety Lidar, and Safety PLC

A robot cell has an operator loading opening protected by a Type 4 light curtain with a 30 mm detection capability. A safety lidar protects the cell's open side and is configured with a detection capability of 70 mm for a 3D zone. A safety PLC evaluates both devices and an emergency stop, and it commands the robot drives through dual-channel STO. The design checks two things: the separation distance for each device and the PFHd of the loading-opening safety function.

**Timing and parameters (illustrative values; use datasheet and measured values in practice):**

- Light curtain response time $t_1$ = 12 ms
- Safety PLC reaction time = 20 ms
- Drive STO plus brake stopping time of the robot (measured) = 180 ms
- Total $T$ = 0.212 s
- Subsystem failure rates: light curtain $1.0 \times 10^{-8}$ per hour, safety PLC path (input, logic, output) $3.0 \times 10^{-9}$ per hour, drive STO $4.0 \times 10^{-9}$ per hour

```python
import math

def ddt_mm(de_mm: float) -> float:
    """Reaching distance through a detection zone (see formula above)."""
    if de_mm <= 40:
        return max(0.0, 8.0 * (de_mm - 14.0))
    if de_mm <= 55:
        return 12.0 * (de_mm - 40.0) + 208.0
    if de_mm <= 200:
        return 850.0
    raise ValueError("detection capability outside covered range")

def separation_mm(k_mm_s: float, t_s: float, de_mm: float, z_mm: float = 0.0) -> float:
    """S = K*T + DDT + Z"""
    return k_mm_s * t_s + ddt_mm(de_mm) + z_mm

def pl_from_pfhd(pfhd: float) -> str:
    bands = [(1e-7, "e"), (1e-6, "d"), (3e-6, "c"), (1e-5, "b"), (1e-4, "a")]
    for limit, pl in bands:
        if pfhd < limit:
            return pl
    return "below PL a"

def sil_from_pfhd(pfhd: float) -> str:
    if pfhd < 1e-7:
        return "SIL 3"
    if pfhd < 1e-6:
        return "SIL 2"
    if pfhd < 1e-5:
        return "SIL 1"
    return "none"

def amr_protective_field_m(v_ms, t_resp_s, decel_ms2, z_m, k_ms=1.6):
    """Simplified, conservative field length for a vehicle: person approach and vehicle motion
    during the response time, plus braking distance, plus supplements. Illustrative only."""
    braking = v_ms ** 2 / (2.0 * decel_ms2)
    return (v_ms + k_ms) * t_resp_s + braking + z_m

if __name__ == "__main__":
    t = 0.012 + 0.020 + 0.180
    print(f"T = {t:.3f} s")
    print(f"Light curtain (de = 30 mm): DDT = {ddt_mm(30):.0f} mm")
    print(f"S with K=2000 mm/s: {separation_mm(2000, t, 30):.0f} mm")
    print(f"S with K=1600 mm/s: {separation_mm(1600, t, 30):.0f} mm")

    for de in (55, 70, 200):
        s = separation_mm(1600, 0.3, de, z_mm=50 + de)  # Z = ZP (50 mm) + d
        print(f"3D lidar de={de} mm: S = {s:.0f} mm")

    total = 1.0e-8 + 3.0e-9 + 4.0e-9
    print(f"PFHd total: {total:.2e} per hour -> PL {pl_from_pfhd(total)} band, {sil_from_pfhd(total)} band")

    length = amr_protective_field_m(1.5, 0.15, 1.0, 0.2)
    print(f"AMR protective field length: {length:.2f} m")
```

**Output**

```text
T = 0.212 s
Light curtain (de = 30 mm): DDT = 128 mm
S with K=2000 mm/s: 552 mm
S with K=1600 mm/s: 467 mm
3D lidar de=55 mm: S = 973 mm
3D lidar de=70 mm: S = 1450 mm
3D lidar de=200 mm: S = 1580 mm
PFHd total: 1.70e-08 per hour -> PL e band, SIL 3 band
AMR protective field length: 1.79 m
```

**Interpretation**

- The light curtain result depends on which approach speed the applicable edition prescribes. Use the edition that applies to the project, and take any minimum distance rule from its text.
- The 3D lidar values reproduce the published DGUV example, which uses $K$ = 1 600 mm/s, $T$ = 0.3 s, a position uncertainty supplement of 50 mm, and a supplemental factor equal to the effective detection capability. The 55 mm result is much smaller than the 70 mm result because the detection capability below 55 mm allows only the forearm to be assumed instead of the outstretched arm.
- The PFHd sum places the combined function in the PL e / SIL 3 band numerically. The architecture (Category 4 or equivalent for PL e), diagnostic coverage, CCF measures, and software requirements must still be satisfied for each subsystem before PL e is claimed.
- The AMR field length is a simplified conservative estimate that adds the vehicle's and the person's motion during the response time to the braking distance. The braking deceleration must be the worst case (maximum payload, worst floor friction, end of brake life). ISO 3691-4 and Annex AA of IEC 61496-3 give the detailed method for vehicles.

### Safety Function Behavior in a Safety PLC Program

The following IEC 61131-3 Structured Text sketch shows how an emergency stop and a light curtain feed a drive's STO through PLCopen-style safety function blocks, with a manual reset and output monitoring. Function block names and parameters follow the PLCopen Safety convention, and vendor libraries may name or parameterize them differently. Safety programs are developed and signed in the vendor's certified engineering tool.

```iecst
PROGRAM SafetyCell
VAR
    (* Safe inputs, already processed by the safe I/O driver *)
    S_EStop_In    : SAFEBOOL;   (* Two-channel E-stop *)
    S_LC_OSSD_In  : SAFEBOOL;   (* Light curtain OSSD pair *)
    S_Reset_In    : SAFEBOOL;   (* Reset button *)
    S_STO_FB_In   : SAFEBOOL;   (* Drive STO feedback for external device monitoring *)

    (* Safe output *)
    S_STO_Out     : SAFEBOOL;   (* Dual-channel STO command, de-energized means safe *)

    (* PLCopen Safety function blocks *)
    fbEStop       : SF_EmergencyStop;
    fbLC          : SF_ESPE;
    fbEDM         : SF_EDM;

    S_Enable      : SAFEBOOL;
END_VAR

fbEStop(
    Activate     := TRUE,
    S_EStopIn    := S_EStop_In,
    S_StartReset := S_Reset_In,
    S_AutoReset  := FALSE,          (* Manual reset required *)
    Reset        := FALSE);

fbLC(
    Activate     := TRUE,
    S_ESPE_In    := S_LC_OSSD_In,
    S_StartReset := S_Reset_In,
    S_AutoReset  := FALSE,          (* Restart interlock *)
    Reset        := FALSE);

S_Enable := fbEStop.S_EStopOut AND fbLC.S_ESPE_Out;

fbEDM(
    Activate       := TRUE,
    S_OutControl   := S_Enable,
    S_EDM1         := S_STO_FB_In,
    S_EDM2         := S_STO_FB_In,
    MonitoringTime := T#200ms,
    S_StartReset   := S_Reset_In,
    Reset          := FALSE);

S_STO_Out := fbEDM.S_EDM_Out;
END_PROGRAM
```

**Expected behavior (design intent):**

| Event | Result |
| --- | --- |
| Normal operation, curtain clear, E-stop released, reset done | STO released, robot may move |
| Beam interrupted | Enable drops, STO output de-energizes |
| Beam cleared | STO stays de-energized until a deliberate reset |
| E-stop pressed | STO de-energizes, stays off until released and reset |
| Drive STO feedback does not follow the command within the monitoring time | External device monitoring fault, outputs stay in the safe state |

### Commissioning and Periodic Verification

| Check | Purpose |
| --- | --- |
| Measure the actual stopping time under worst-case conditions | Confirms the $T$ used in the separation distance |
| Check detection with test pieces at the positions defined in the manual | Confirms the field detects the specified object size |
| Verify mounting, alignment, and surroundings for reflective surfaces | Prevents undetected reach-around or reflection errors |
| Verify the field geometry and field set switching | Confirms that the configured fields match the calculation |
| Verify wiring faults: short circuits between channels, to 24 V and to 0 V | Confirms that faults lead to the safe state |
| Test each fault reaction, including network loss and EDM faults | Confirms that the safe state is reached |
| Record the safety program signature and configuration checksum | Supports later change detection |
| Periodically retest the safety functions and re-measure stopping time | Brakes and contactors wear, so $T$ drifts |

### Robotics and Automation Considerations

- **Industrial robot cells.** ISO 10218-2 and the robot's own Type C requirements usually require a safety function PL of d with Category 3 as the default target unless the risk assessment justifies otherwise [Unverified: confirm in the current edition]. Light curtains, door interlocks, and scanners commonly implement the perimeter protection.
- **Collaborative applications.** Speed and separation monitoring uses a safety lidar or 3D sensor to measure the human-robot distance, and a safety controller slows or stops the robot based on that distance and the robot's speed. The protective separation distance must include the robot's stopping behavior and the sensor's measurement uncertainty.
- **Mobile robots (AMRs and AGVs).** Safety lidar is the standard personnel detection device. The field set changes with speed and direction. ISO 3691-4 and the supplements for ground clearance and braking in ISO 13855 and IEC 61496-3 govern the field design. The brake's performance degrades over time and with load, so the braking supplements need margin.
- **Navigation lidar versus safety lidar.** A SLAM or mapping lidar with excellent perception may not be used for protection of persons. Where a mobile robot uses both, the safety lidar is an independent certified device with its own safety function.
- **Perception and AI.** Machine learning for person detection can improve productivity and warnings, but it does not replace a certified detection layer. Standards for AOPDDR do not cover complex classification, so safety claims rest on the certified detection function.
- **Software-defined architectures.** Keep the safety function on certified controllers and drives. ROS 2 or other general-purpose software can configure, monitor, and log, but it should not sit in the safety path.
- **Cybersecurity and updates.** Firmware updates, configuration tools, and remote access can change safety behavior. Control them as part of the safety lifecycle with re-validation after changes.

### Common Pitfalls

- Calculating the separation distance with a catalog stopping time instead of the measured, worst-case stopping time, and not repeating the measurement as brakes wear.
- Using the wrong edition or approach speed for the separation distance, or reusing older calculations without checking how detection capability and supplemental distance factors are now treated.
- Ignoring blanking, cascading, muting, or mirrors, which each change the detection capability, response time, or range.
- Allowing access paths over, under, or around the detection zone, including crawl-under heights above the permitted ground clearance.
- Using a non-safety lidar, or a safety device below the required Type, PL, or SIL.
- Forgetting external device monitoring, so welded contactors or a stuck STO go undetected.
- Allowing automatic restart where the operator cannot see the whole hazardous area.
- Adding PFHd values without checking each subsystem's architecture, diagnostic coverage, CCF, and software requirements.
- Neglecting the contribution of safety network watchdog times and cascaded devices to the response time.
- Changing a safety program or scanner configuration without re-verification, and without recording the new signature.
- Underestimating environmental effects on safety lidar, such as dust, sunlight, reflective surfaces, or interference from other scanners, which cause nuisance stops and then bypass behavior.
- Neglecting the human factor: zones that are hard to see or that interfere with normal work tempt people to bypass them.

### Compliance Evidence Checklist

| Area | Evidence |
| --- | --- |
| Risk assessment | Hazards, access paths, required PL or SIL, safety function list |
| Device selection | Certificates, datasheets with Type, PL or SIL, PFHd, response time, detection capability |
| Positioning | Separation distance calculations with inputs, assumptions, edition, and supplemental factors |
| Stopping time | Measurement reports at worst-case conditions |
| Architecture | Safety function block diagrams, category, MTTFd, DC, CCF scoring, PFHd summation |
| Safety software | Specification, design, verification records, program signature, access control |
| Communication | Safety protocol configuration, watchdog times, network segmentation |
| Wiring and electrical | Conformance to the machine's electrical standard, fault exclusion or detection records |
| Validation | Test plan and report covering functions, fault reactions, field detection, and EDM |
| Operation | Operating and maintenance manual, periodic test schedule, change management procedure |

**Conclusion**

Safety light curtains, safety lidar, and safety PLCs are the sensing and logic core of most protective measures in robotic and automated systems. Their value depends on correct classification and use. Devices must be certified to the right ESPE type and integrity level, placed at a distance computed from the full system response time, and connected through a safety controller with diagnosed I/O, controlled software, and monitored final elements. The most recent revisions to the safety lidar and safeguard positioning standards add 3D detection zones, supplemental distance factors, and clearer ground clearance rules, so teams should verify the editions that apply to them. For mobile and collaborative robots, the sensor configuration changes dynamically, so the verification must cover every field set and operating mode, and the evidence must be maintained through the machine's lifetime.

**Related Topics**

- ISO 13849-1 Performance Level calculation: categories, MTTFd, diagnostic coverage, CCF
- IEC 62061 SIL-based functional safety design for machinery
- IEC 61496-1/-2/-3 ESPE requirements and test methods
- Vision-based protective devices (IEC/TS 61496-4 series) and 3D safety cameras
- Speed and separation monitoring and power and force limiting in collaborative robotics
- ISO 3691-4 and mobile robot safety field design
- Safe motion functions in drives: STO, SS1, SS2, SLS, SDI (IEC 61800-5-2)
- PLCopen Safety function blocks and safety program development practices
- Safety fieldbus profiles (PROFIsafe, CIP Safety, FSoE) and the black channel principle
- Muting, blanking, and bypass design for material flow
- Safety and cybersecurity interaction (IEC 62443, IEC TR 63074)
- Periodic testing, proof test intervals, and change management for safety functions
- Machine electrical equipment rules for emergency stop and stop categories (IEC 60204-1)