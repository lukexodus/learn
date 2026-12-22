## Robot Cell Layout and Safeguarding


### Overview

A robot cell is a defined work area containing one or more industrial robots, end-of-arm tooling (EOAT), part-handling equipment, process equipment, and the safeguards that keep people away from hazardous motion. In a PLC-centered automation system, the **cell layout** determines where hazards and people can be, and the **safeguarding system** determines what happens when a person approaches or enters. The PLC, safety PLC, and robot controller exchange both safety-rated signals and standard handshake signals to coordinate this.

This reference covers:

- Spatial definitions (maximum, restricted, operating, and safeguarded space).
- Layout and clearance principles.
- Safeguarding device selection and safety-distance calculations.
- Collaborative operation modes.
- Functional safety design (Performance Level, categories, SIL).
- Robot-to-PLC safety integration with illustrative Structured Text.
- Validation and common design errors.

Clause numbers, limits, and terminology vary between standard editions and jurisdictions. Behavior of robot-controller safety features varies by manufacturer. Always confirm against the edition legally applicable to your project and the manufacturer's manuals.

### Standards and Regulatory Landscape

| Standard / Regulation | Scope | Relevance to the cell |
| --- | --- | --- |
| ISO 10218-1 | Safety requirements for the robot itself | Robot controller safety functions, enabling device, modes, limiting devices |
| ISO 10218-2 | Safety requirements for robot systems, integration, and cells | Layout, safeguarding, verification and validation, information for use |
| ANSI/A3 R15.06 | North American adoption of ISO 10218 | US requirements (adoption of the 2025 editions should be confirmed) [Unverified] |
| ISO/TS 15066 | Collaborative robot systems | Speed and separation monitoring, power and force limiting, body-region limits (the 2025 revisions of ISO 10218 are reported to absorb much of this content) [Unverified] |
| ISO 12100 | Risk assessment and risk reduction | Hazard identification, risk estimation, the 3-step method |
| ISO 13849-1 / -2 | Safety-related control parts, Performance Level (PL) | Designing and validating safety functions |
| IEC 62061, IEC 61508 | Functional safety, Safety Integrity Level (SIL) | Alternative to ISO 13849-1, safety PLC certification basis |
| IEC 61131-6 | Functional safety for PLCs | Safety PLC requirements |
| IEC 60204-1 | Electrical equipment of machines | Stop categories 0/1/2, e-stop circuits, enabling switch wiring |
| ISO 13855 | Positioning of safeguards with respect to approach speeds | Safety distance for light curtains and scanners |
| ISO 13857 | Safety distances to prevent reaching danger zones | Fence height, opening sizes, reach-over/through |
| ISO 13854 | Minimum gaps to avoid crushing | Clearances between moving parts and structures |
| ISO 14119 | Interlocking devices associated with guards | Gate switches, coding level, guard locking, defeat resistance |
| ISO 14120 | General requirements for guards | Fence construction, mounting, strength |
| ISO 13850 | Emergency stop function | E-stop design and placement |
| IEC 61496-1/-2/-3 | Electro-sensitive protective equipment (ESPE) | Light curtains (Type 2/4), area scanners |
| IEC 60947-5-8 | Three-position enabling switches | Teach pendant enabling device |
| ISO 3691-4 | Driverless industrial trucks | Relevant when mobile platforms enter the picture |
| OSHA 29 CFR 1910.147 (US), local equivalents | Control of hazardous energy (lockout/tagout) | Maintenance and servicing inside the cell |
| EU Machinery Directive 2006/42/EC → Regulation (EU) 2023/1230 | EU legal framework | The Regulation applies from 20 January 2027 |

### Hazards in a Robot Cell

Hazard identification precedes layout. Typical hazard groups:

- **Mechanical motion:** impact, crushing, and shearing by the arm, wrist, EOAT, and workpiece. Unexpected motion can occur during teaching, fault recovery, or a program restart.
- **Ejection:** dropped or thrown workpieces, tool failure, broken grippers, welding spatter, machining chips.
- **EOAT-specific:** loss of grip when air or power fails, pinch points in gripper jaws, tool changer release, sharp tools.
- **Peripheral equipment:** turntables, shuttle tables, conveyors, press or machine-tool doors, positioners, pallet exchange systems.
- **Process hazards:** arc flash and fumes (welding), laser radiation, dispensing materials, noise, heat.
- **Stored energy:** pneumatic and hydraulic pressure, gravity-loaded axes when brakes release, capacitors, spring-loaded mechanisms.
- **Electrical:** high-voltage servo drives, cabinet access.
- **Human factors:** unexpected entry, defeat of interlocks, being trapped inside after the gate closes, restart while someone is inside, confusion over modes.

### Risk Assessment Workflow

ISO 12100 defines an iterative approach:

1. **Determine limits** of the system: intended use, foreseeable misuse, space limits, time limits (lifecycle), and all tasks (production, teaching, setup, cleaning, maintenance, fault recovery).
2. **Identify hazards** for every task and every person.
3. **Estimate risk** (severity of harm, frequency and duration of exposure, probability of the hazardous event, possibility of avoidance).
4. **Evaluate risk** and decide whether risk reduction is needed.
5. **Reduce risk** using the 3-step method: (1) inherently safe design (layout, speed, force), (2) safeguarding and complementary protective measures, (3) information for use (signs, manuals, training).
6. **Re-assess** until risk is acceptable. Repeat whenever the layout, program, tooling, or product changes.

The assessment outputs the required safety functions and the required **PL** (a Performance Level from a to e) or **SIL** for each.

### Robot Spaces

These spatial definitions come from the ISO 10218 family and are the foundation for placing fences:

| Term | Definition | Practical meaning |
| --- | --- | --- |
| **Maximum space** | Volume the robot's moving parts can sweep, plus the volume swept by the EOAT and workpiece, with all axes at their travel limits | The theoretical danger envelope |
| **Restricted space** | Portion of the maximum space limited by limiting devices that establish limits that will not be exceeded | The envelope after hard stops or safety-rated axis limiting are applied |
| **Operating space** | Portion of the restricted space actually used by the program | The envelope of normal motion |
| **Safeguarded space** | Space enclosed by the perimeter safeguards | The fenced or detected area |

**Limiting devices** reduce the maximum space to the restricted space:

- **Adjustable mechanical stops** on primary axes (typically axes 1 to 3). They physically stop the arm and can deform or need replacement after an impact.
- **Electro-mechanical limit switches** that remove drive power.
- **Safety-rated soft limiting** (dual-channel, monitored position or "safe axis range"). It is commonly implemented in the robot's integrated safety controller, with the safety category and PL required by the risk assessment.

The fence is placed around the **restricted space** only when the limiting devices are of adequate integrity. If the restricted space is used, the limiting device's performance must match the risk assessment, and its settings must be locked against unauthorized change.

### Cell Layout Principles

#### Design Sequence

1. Start from the process: part flow, cycle time, number of operator interactions per hour.
2. Choose a layout archetype (table below).
3. Place the robot, pedestal, and process equipment so the operator workstation is outside the reachable envelope wherever possible. Eliminating the exposure is more reliable than detecting it.
4. Compute the restricted space and confirm that no loading station or access point lies inside it.
5. Define the perimeter safeguarding and the entry points, then minimize their number.
6. Verify clearances, safety distances, visibility, and egress.
7. Simulate offline (reach, collision, stopping distance, safe zones) before building.

#### Layout Archetypes

| Archetype | Description | Typical safeguarding |
| --- | --- | --- |
| Fully fenced single station | Robot, process, and operator access through a gate | Fixed guards, interlocked gate with guard locking |
| Dual-station shuttle or turntable | Operator loads one fixture while the robot works on the other | Fixed guards, light curtain or shield at the operator side, turntable pinch protection |
| Conveyor-fed cell | Parts enter and leave on conveyors | Tunnel guarding, or light curtain with muting at the opening |
| Palletizing cell | Robot builds pallets, with pallet exchange | Fence plus light curtain or area scanner at the pallet opening, muting for pallet entry |
| Machine tending | Robot loads a CNC or press | Fence, machine door interlocks, safe handshake with the machine |
| Collaborative workcell | Robot shares space with the operator, no full fence | Speed and separation monitoring, power and force limiting, hand guiding, safety-rated monitored stop |
| Mobile manipulator | Arm mounted on an autonomous mobile base | Area scanners, safe speed zones, risk assessment beyond the robot standards |

#### Minimum Gaps to Prevent Crushing (ISO 13854)

Where a body part could be caught between a moving robot part and a fixed structure (a fence post, a column, a fixture), the gap must be at least:

| Body part | Minimum gap (mm) |
| --- | --- |
| Body | 500 |
| Head (least favorable position) | 300 |
| Leg | 180 |
| Foot | 120 |
| Toes | 50 |
| Arm | 120 |
| Hand, wrist, fist | 100 |
| Finger | 25 |

If the gap cannot meet the dimension for the relevant body part, prevent access to that area instead (a fixed guard or a reduced restricted space).

#### Fence and Guard Layout

- Use fixed guards per ISO 14120 and openings per ISO 13857. Fence height and distance to the hazard depend on the risk level and the reach-over rules in ISO 13857. Cell fences are commonly 1.8 to 2.2 m or taller, but confirm with the ISO 13857 tables for your risk level.
- Keep mesh openings small enough for the distance between fence and hazard (the tables relate the opening size and shape to the minimum distance).
- Prevent crawling under and climbing over. Check the bottom gap and ensure top edges do not create handholds.
- Guards must contain foreseeable ejected parts where the risk assessment shows such a hazard.
- Fixed guards must need a tool to remove. Interlocked movable guards (gates) open outward where possible.
- Position the **reset device** outside the cell, with a clear view of the entire safeguarded space (so the person resetting can see that no one is inside).
- Provide **interior lighting**, an unobstructed **walking path** inside for teaching and maintenance (commonly 600 mm or more, to be confirmed against local requirements), and **egress** that never depends on a key or tool.
- Add **floor markings**, **warning signs** (ISO 7010 symbols), and signal lights showing cell state.

The schematic below illustrates these concepts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 950 660" width="950" height="660" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Robot Cell Top-View Layout (svg_diagram)</title>
<rect width="950" height="660" fill="#ffffff" />
<text x="475" y="28" text-anchor="middle" font-size="16" font-weight="bold">Robot Cell Top-View Layout (svg_diagram)</text>
<text x="475" y="46" text-anchor="middle" font-size="11" fill="#555555">Schematic, not to scale</text>
<g transform="translate(50,0)">
<rect x="100" y="70" width="520" height="380" fill="#f5a623" fill-opacity="0.08" />
<circle cx="380" cy="260" r="160" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="8 5" />
<circle cx="380" cy="260" r="135" fill="none" stroke="#e67e22" stroke-width="2" stroke-dasharray="4 3" />
<circle cx="380" cy="260" r="100" fill="none" stroke="#2980b9" stroke-width="2" stroke-dasharray="2 3" />
<text x="380" y="94" text-anchor="middle" font-size="11" fill="#c0392b">Maximum space</text>
<text x="380" y="119" text-anchor="middle" font-size="11" fill="#e67e22">Restricted space</text>
<text x="380" y="154" text-anchor="middle" font-size="11" fill="#2980b9">Operating space</text>
<circle cx="380" cy="260" r="20" fill="#7f8c8d" />
<text x="380" y="264" text-anchor="middle" font-size="11" fill="#ffffff">R1</text>
<g stroke="#333333" stroke-width="6" stroke-linecap="butt">
<line x1="100" y1="70" x2="620" y2="70" />
<line x1="100" y1="450" x2="620" y2="450" />
<line x1="100" y1="70" x2="100" y2="210" />
<line x1="100" y1="310" x2="100" y2="450" />
<line x1="620" y1="70" x2="620" y2="210" />
<line x1="620" y1="310" x2="620" y2="450" />
</g>
<text x="360" y="62" text-anchor="middle" font-size="11">Fixed guard (fence)</text>
<line x1="100" y1="210" x2="100" y2="310" stroke="#27ae60" stroke-width="6" />
<text x="88" y="255" text-anchor="end" font-size="11">Interlocked gate</text>
<text x="88" y="270" text-anchor="end" font-size="11">+ guard lock (G1)</text>
<line x1="620" y1="210" x2="620" y2="310" stroke="#d63031" stroke-width="3" />
<rect x="614" y="198" width="12" height="12" fill="#d63031" />
<rect x="614" y="310" width="12" height="12" fill="#d63031" />
<rect x="520" y="220" width="100" height="80" fill="#dfe9f5" stroke="#34495e" />
<text x="570" y="264" text-anchor="middle" font-size="11">Fixture B</text>
<rect x="620" y="220" width="110" height="80" fill="#dfe9f5" stroke="#34495e" />
<text x="675" y="264" text-anchor="middle" font-size="11">Fixture A</text>
<text x="675" y="340" text-anchor="middle" font-size="11">Shuttle table (2 fixtures)</text>
<line x1="540" y1="190" x2="620" y2="190" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowStart)" marker-end="url(#arrowEnd)" />
<text x="580" y="176" text-anchor="middle" font-size="11">S ≥ K·T + C</text>
<circle cx="790" cy="258" r="9" fill="#555555" />
<line x1="790" y1="267" x2="790" y2="300" stroke="#555555" stroke-width="4" />
<text x="790" y="322" text-anchor="middle" font-size="11">Operator</text>
<circle cx="80" cy="330" r="9" fill="#e74c3c" stroke="#990000" />
<text x="80" y="334" text-anchor="middle" font-size="11" fill="#ffffff">E</text>
<circle cx="760" cy="360" r="9" fill="#e74c3c" stroke="#990000" />
<text x="760" y="364" text-anchor="middle" font-size="11" fill="#ffffff">E</text>
<circle cx="80" cy="185" r="9" fill="#2980b9" />
<text x="80" y="189" text-anchor="middle" font-size="11" fill="#ffffff">R</text>
<rect x="50" y="372" width="36" height="24" fill="#ffffff" stroke="#333333" />
<text x="68" y="388" text-anchor="middle" font-size="11">TP</text>
<rect x="104" y="420" width="22" height="22" fill="#f39c12" />
<text x="115" y="435" text-anchor="middle" font-size="10">PS</text>
<rect x="300" y="490" width="160" height="56" fill="#ecf0f1" stroke="#333333" />
<text x="380" y="512" text-anchor="middle" font-size="11">Control cabinet</text>
<text x="380" y="527" text-anchor="middle" font-size="11">Safety PLC + standard PLC</text>
<text x="380" y="540" text-anchor="middle" font-size="11">+ robot controller</text>
<g font-size="11">
<line x1="40" y1="590" x2="80" y2="590" stroke="#c0392b" stroke-width="2" stroke-dasharray="8 5" />
<text x="88" y="594">Maximum space</text>
<line x1="240" y1="590" x2="280" y2="590" stroke="#e67e22" stroke-width="2" stroke-dasharray="4 3" />
<text x="288" y="594">Restricted space (stops / safe axis limits)</text>
<line x1="560" y1="590" x2="600" y2="590" stroke="#2980b9" stroke-width="2" stroke-dasharray="2 3" />
<text x="608" y="594">Operating space</text>
<line x1="40" y1="612" x2="80" y2="612" stroke="#333333" stroke-width="6" />
<text x="88" y="616">Fixed guard</text>
<line x1="240" y1="612" x2="280" y2="612" stroke="#27ae60" stroke-width="6" />
<text x="288" y="616">Interlocked gate + guard locking</text>
<line x1="560" y1="612" x2="600" y2="612" stroke="#d63031" stroke-width="3" />
<text x="608" y="616">Light curtain (ESPE)</text>
<text x="40" y="640">E = emergency stop R = manual reset (outside, view of cell) PS = floor presence scanner TP = teach pendant</text>
</g>
</g>
</svg>

*Figure: a fenced dual-fixture cell. The operator loads Fixture A while the robot works on Fixture B. The light curtain at the shuttle opening is placed at distance S from the nearest hazard. Gate G1 is used for maintenance and teaching access.*

### Safeguarding Measures

#### Safeguard Selection

| Safeguard | Standard basis | Typical use | Key considerations |
| --- | --- | --- | --- |
| Fixed guard (fence, panel) | ISO 14120, ISO 13857 | Perimeter of the cell | Height, openings, strength, tool-only removal |
| Interlocked movable guard (gate) | ISO 14119 | Regular access | Coding level (defeat resistance), dual-channel, positive-mode actuation |
| Guard locking | ISO 14119 | Gates where stopping time exceeds access time, or process hazards remain | Spring-locked (power to release) is the fail-safe form; escape release for trapped persons |
| Light curtain | IEC 61496, ISO 13855 | Loading openings, pallet exchange | Type 4 for high risk, resolution (14/30/40 mm), safety distance, anti-reach-around |
| Area scanner | IEC 61496-3 | Floor presence detection, open sides, mobile equipment | Protective vs. warning fields, restart interlock, reflective surfaces |
| Safety mat | ISO 13856-1 | Floor presence detection inside or at entries | Coverage, wear, drainage and debris |
| Two-hand control | ISO 13851 | Rare in robot cells (station loading) | Type IIIC, actuation timing |
| Enabling device (3-position) | IEC 60947-5-8, ISO 10218-1 | Teach pendant | Released or squeezed fully → stop, pendant also has an e-stop |
| Emergency stop | ISO 13850 | At every operator position and entry | Reach from all work positions, mushroom head, latching |
| Mode selector | ISO 10218-1 | Switch between Automatic and Manual reduced-speed (T1) | Key or code protected, safety-evaluated |
| Safe speed / safe position monitoring | ISO 10218-1, ISO 13849 | Teaching (T1), safe zone enforcement | Dual-channel, parameter checksum, change protection |
| Trapped-key / transferred-key system | ISO 14119 | Gate access with lockout | Key is held by the person inside, so restart is prevented |

#### Operating Modes

- **Automatic:** all safeguards active. Robot motion follows the program.
- **Manual reduced speed (T1):** a person may be inside the safeguarded space with the enabling device held. Tool center point (TCP) speed is limited, commonly to 250 mm/s. The e-stop remains active.
- **Manual high speed (T2):** only where permitted by the risk assessment, with strict conditions. Many cells disallow it.

The robot's own controller enforces the speed limit in T1, and the safety PLC confirms that the robot reports "reduced speed active" before permitting motion with the gate open.

#### Interlocking Rules for Gates

- Opening the gate must produce a protective stop through a safety-rated path.
- Closing the gate must **not** restart the robot. A deliberate reset and a start command are required.
- Use at least two independent channels, with discrepancy monitoring.
- Choose the coding level (low, medium, high) according to how easily the device could be defeated, as ISO 14119 describes. Mount switches so they cannot be bypassed with a simple object.
- If the stopping time is longer than the time needed to reach the hazard, add guard locking.

#### Muting

For parts or pallets passing through a light-curtain opening, **muting** temporarily suspends the protective function using a validated sequence of sensors, so that the sensors distinguish material from a person. Use two or more independent muting sensors, time limits, and an override that is safe by design. The muting arrangement itself requires verification (conveyor speed, spacing, sensor geometry).

### Safety Distance Calculations

#### ISO 13855 Minimum Distance

For an electro-sensitive protective device approached perpendicular to the detection plane:

$$S = (K \times T) + C$$



$$T = t_1 + t_2$$

- $S$ is the minimum distance (mm) from the detection zone to the nearest hazard.
- $K$ is the approach speed (mm/s), 2000 for distances up to 500 mm, otherwise 1600.
- $T$ is the total stopping time (s): $t_1$ is the response time of the sensor and safety logic, $t_2$ is the stopping time of the machine (including the robot) after the stop signal.
- $C$ is the intrusion distance, which depends on the detection capability $d$ (mm). For $d \le 40$:

$$C = 8\,(d - 14)$$

where $C$ is never less than 0. Larger detection capabilities and single-beam devices use different values from the standard.

**Example**

A light curtain has a 30 mm resolution. The curtain and safety PLC respond in 30 ms ($t_1 = 0.030$ s). The measured robot stopping time at the worst-case speed and payload is 350 ms ($t_2 = 0.350$ s).

1. $T = 0.030 + 0.350 = 0.380$ s
2. $C = 8\,(30 - 14) = 128$ mm
3. First pass with $K = 2000$: $S = 2000 \times 0.380 + 128 = 888$ mm. Because this exceeds 500 mm, repeat with $K = 1600$.
4. Second pass: $S = 1600 \times 0.380 + 128 = 736$ mm. This exceeds 500 mm, so 736 mm is the minimum distance.

**Output:** the light curtain must be at least 736 mm from the nearest point the robot (or its EOAT and workpiece) can reach. Any later increase in stopping time (different payload, worn brakes) requires recalculation. In practice, add a margin and re-measure the stopping time at commissioning.

Horizontal detection planes (such as area scanners over the floor) and angled approaches use other formulas that depend on the mounting height and geometry. Use the relevant parts of the standard for these arrangements.

#### Stopping Time and Distance

The robot manufacturer's data gives stopping time and distance by axis, speed, load, and extension, usually for stop category 0, 1, or 2 (the stop category definitions follow IEC 60204-1):

- **Category 0:** immediate removal of drive power, so the stop is uncontrolled.
- **Category 1:** controlled stop, with power removed once standstill is reached.
- **Category 2:** controlled stop, with power maintained and standstill monitored.

Many robot systems use a category 1 stop for the emergency stop and a category 2 stop for safeguard stops, but confirm this from the manufacturer's manual. Measure actual stopping time on the commissioned cell, including the signal path and any gate lock delay, and use that value as the input to the calculation.

#### Guard Locking Decision

Estimate the time a person needs to reach the hazard after opening the gate:

$$t_{access} = \frac{D_{hazard}}{K_h}$$

where $D_{hazard}$ is the distance from the gate opening to the nearest hazard and $K_h = 1600$ mm/s is a typical hand and body approach speed. If $t_{access} < T_{stop}$, the robot is still moving when a person could arrive, so guard locking (or a longer path) is needed.

**Example**

- Gate 1.2 m from the hazard: $t_{access} = 1200 / 1600 = 0.75$ s, and with a stopping time of 0.35 s the criterion does not require locking.
- Gate 0.4 m from the hazard: $t_{access} = 400 / 1600 = 0.25$ s, which is less than 0.35 s, so guard locking is required.

Many designs lock the gate in either case, to prevent nuisance stops and to hold the robot safe while someone is inside.

### Collaborative Operation

Where a fence is omitted or the operator shares the workspace, ISO 10218 and ISO/TS 15066 describe four collaborative modes. These can be combined within a single application.

| Mode | Principle | Key design elements |
| --- | --- | --- |
| Safety-rated monitored stop | Robot stops and holds standstill while a person is in the collaborative space; it resumes automatically when the person leaves | Safety-rated sensing, monitored standstill |
| Hand guiding | The operator moves the robot by hand using a guiding device | Enabling device and e-stop on the guiding device, safety-rated speed limiting |
| Speed and separation monitoring (SSM) | The robot slows and stops depending on the separation distance | Presence sensing, calculated protective separation distance |
| Power and force limiting (PFL) | Contact is allowed as long as forces and pressures stay below body-region limits | Force and pressure limits per body region, tool design, speed limiting |

#### SSM Protective Separation Distance

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

with the component terms:

$$S_h = \int_{t_0}^{t_0+T_r+T_s} v_h(t)\,dt, \qquad S_r = \int_{t_0}^{t_0+T_r} v_r(t)\,dt, \qquad S_s = \int_{t_0+T_r}^{t_0+T_r+T_s} v_s(t)\,dt$$

- $S_h$ is the distance the person travels during the reaction time $T_r$ and the robot stopping time $T_s$. A commonly used human speed is 1600 mm/s.
- $S_r$ is the distance the robot travels during the reaction time.
- $S_s$ is the robot's stopping distance.
- $C$ is the intrusion distance from the sensor's detection capability.
- $Z_d$ and $Z_r$ are the position uncertainties of the person-detection system and the robot.

**Example**

Reaction time 0.1 s, robot stopping time 0.3 s, robot speed toward the person 500 mm/s, stopping distance 80 mm, $C = 120$ mm, $Z_d = 50$ mm, $Z_r = 20$ mm.

- $S_h = 1600 \times (0.1 + 0.3) = 640$ mm
- $S_r = 500 \times 0.1 = 50$ mm
- $S_p = 640 + 50 + 80 + 120 + 50 + 20 = 960$ mm

**Output:** the robot must begin its protective stop when a person is detected within roughly 960 mm of it. If the robot slows with distance, the stop is triggered at a smaller range, and the calculation is repeated at each speed level.

#### PFL Speed Limiting

For transient contact, ISO/TS 15066 relates the permitted relative speed to a body-region force limit:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{k\,\mu}}, \qquad \frac{1}{\mu} = \frac{1}{m_H} + \frac{1}{M}, \qquad M = \frac{m_R}{2} + m_L$$

where $F_{max}$ is the permitted force, $k$ is the effective spring constant of the body region, $m_H$ is the effective mass of the body region, $m_R$ is the robot's effective moving mass, and $m_L$ is the payload. The body-region values come from the technical specification's tables. Validate them by measuring contact force and pressure with a calibrated measuring device, because sharp edges, EOAT shape, and clamping situations can invalidate a calculated speed.

### Functional Safety Design

#### Concepts

- A **safety function** is a defined protective action (for example, "when the gate opens, stop the robot and hold it").
- **Performance Level (PL a to e)** expresses the reliability of a safety function in terms of the probability of dangerous failure per hour, $PFH_D$. PL d corresponds to $10^{-7} \le PFH_D < 10^{-6}$, and PL e to $10^{-8} \le PFH_D < 10^{-7}$.
- **Safety Integrity Level (SIL)** is the equivalent measure under IEC 62061 and IEC 61508. SIL 2 and SIL 3 correspond to the same $PFH_D$ ranges as PL d and PL e respectively.
- **Categories (B, 1, 2, 3, 4)** describe the structure: Category 3 tolerates a single fault with detection, and Category 4 tolerates fault accumulation.
- Other inputs include the mean time to dangerous failure ($MTTF_D$), diagnostic coverage ($DC$), and the protection against common cause failures ($CCF$).

A series arrangement of subsystems adds their failure rates:

$$PFH_{D,SF} = PFH_{sensor} + PFH_{logic} + PFH_{actuator}$$

The robot standards have traditionally required safety functions of **PL d with Category 3** (or SIL 2 with hardware fault tolerance of 1) unless the risk assessment shows otherwise. Treat this as a baseline and check the exact requirement in the edition you apply [Unverified for the latest editions].

#### Typical Safety Functions

| Safety function | Sensor / input | Logic | Final action |
| --- | --- | --- | --- |
| Emergency stop | Dual-channel e-stop buttons | Safety PLC or safety relay | Robot e-stop input, removal of power to hazardous peripherals |
| Gate monitoring and guard locking | Dual-channel interlock switch, lock monitoring | Safety PLC | Robot safeguard stop, lock solenoid |
| Presence sensing (opening) | Light curtain (OSSD outputs) | Safety PLC | Robot safeguard stop, turntable inhibit |
| Teach mode with enabling device | 3-position switch, mode selector | Safety PLC + robot controller | Allow reduced-speed motion only while enabled |
| Reduced-speed monitoring | Robot encoder and safety controller | Robot safety controller | Stop if the TCP speed exceeds the limit |
| Safe zone enforcement | Robot position monitoring | Robot safety controller | Stop or inhibit if the robot enters a protected zone |
| Safe standstill for access | Robot safe-stop output | Safety PLC | Release of guard lock |

The PL values depend on the risk assessment. The table lists functions, not required levels.

#### Design Practices

- Use dual-channel inputs with **discrepancy monitoring** and separate cabling where practical, to limit common-cause faults.
- Use **external device monitoring (EDM)** for contactors and drive safe-torque-off (STO) feedback.
- Keep standard (non-safety) logic from interfering with safety functions. A standard PLC should only **request** safety actions, such as an unlock request, and should not directly drive safety outputs.
- Protect safety configuration with passwords and checksums. Record the configuration signature at validation, and re-validate after any change.
- Use certified safe field networks (for example PROFIsafe, CIP Safety, FSoE) where the safety PLC and robot controller exchange safety data over a network.

#### Safety Signal Architecture

```mermaid
flowchart LR
    ES["E-stops (dual channel)"] --> SPLC["Safety PLC or safety relay"]
    GATE["Interlock switch + guard lock"] --> SPLC
    LC["Light curtain or area scanner (OSSD)"] --> SPLC
    EN["Enabling device + mode selector"] --> SPLC
    SPLC -->|"Dual-channel safe outputs"| RC["Robot controller safety inputs"]
    SPLC -->|"Safe output"| LOCK["Guard-lock solenoid"]
    SPLC -->|"Safe outputs or STO"| PERIPH["Hazardous peripherals: turntable, conveyors, tool power"]
    RC -->|"Safe standstill and zone signals"| SPLC
    SPLC <-->|"Non-safety status"| PLC["Standard PLC"]
    PLC <-->|"Handshake I/O or fieldbus"| RC
```

### Robot Controller Safety Interface and PLC Integration

#### Safety Signals

Robot controllers typically provide dual-channel safety inputs such as:

- **Emergency stop** input (and output to chain other devices).
- **Safeguard / protective stop** input, often with automatic resume permitted in Automatic mode only if a reset is configured.
- **Enabling device** inputs (when using an external pendant or enabling switch).
- **Mode** signals, and **reduced speed** or **safe limited speed** activation.
- Safe outputs such as **safe standstill**, **robot in reduced mode**, **safe zone status**.

Several robot manufacturers provide integrated safety functions (examples include FANUC Dual Check Safety, ABB SafeMove, KUKA SafeOperation, Yaskawa Functional Safety Unit, and Universal Robots safety I/O). Terminology, available functions, and certification levels vary. Consult the manufacturer's safety manual.

#### Standard Handshake Signals

These are non-safety signals between the standard PLC and the robot controller for coordination:

| Direction | Signal | Purpose |
| --- | --- | --- |
| PLC → Robot | Cycle start / resume | Start the program once permissives are met |
| PLC → Robot | Program or recipe select | Choose the part program |
| PLC → Robot | Motors-on request, fault reset | Recover from stops |
| PLC → Robot | Hold / finish-cycle request | Ask the robot to complete the current cycle and park |
| PLC → Robot | Part present, fixture clamped | Release the robot to pick or place |
| PLC → Robot | Zone free | Permission to enter a shared zone |
| Robot → PLC | Ready / program loaded | Cell ready indication |
| Robot → PLC | In home / at park position | Condition for access |
| Robot → PLC | In cycle, running | State display and interlocking |
| Robot → PLC | Fault / alarm code | Diagnostics |
| Robot → PLC | Operating mode (Auto, T1) | Mode-dependent logic |
| Robot → PLC | Zone request (entering a shared zone) | Coordination between robots or with a turntable |
| Robot → PLC | Gripper closed, part held | Process interlocks |

Never use a standard handshake signal as the sole means of implementing a safety function. If a function protects people, it belongs in the safety-rated path.

#### Interference Zones

When two robots or a robot and a moving machine share space, use **interference zones** with request/grant handshakes. These prevent collisions of equipment. If the zone also protects people (for example a turntable with a pinch hazard), the interlock needs a safety-rated implementation.

### Access Procedure and Restart

#### State Sequence

```mermaid
stateDiagram-v2
    [*] --> Auto_Run
    Auto_Run --> Access_Requested: Operator presses access request
    Access_Requested --> Robot_Parking: Finish cycle and go to park position
    Robot_Parking --> Safe_Standstill: Safe stop monitored
    Safe_Standstill --> Gate_Unlocked: Safety PLC releases guard lock
    Gate_Unlocked --> Personnel_Inside: Gate opened
    Personnel_Inside --> T1_Manual: Mode selector in T1 with enabling device held
    T1_Manual --> Personnel_Inside: Enabling device released
    Personnel_Inside --> Gate_Closed: Personnel leave and gate closed and locked
    Gate_Closed --> Reset_Required
    Reset_Required --> Auto_Run: Manual reset outside, cell-clear check, start command
```

#### Reset and Restart Rules

- The reset device must be outside the safeguarded space and positioned so that the whole space is visible, or supplemented by a floor presence sensor or a procedural check.
- Closing a gate or clearing a light curtain must never restart motion automatically in a way that could surprise a person inside. A person could be inside the cell, out of sight of the gate, so a **cell-clear** confirmation or a floor scanner check is used.
- Provide a **personnel trap prevention** measure: an internal gate release that works without tools or keys, and an e-stop reachable from inside.
- With **transferred-key** or **lockout** systems, the person entering takes a key or a personal lock, so that restart is not possible while someone is inside.

#### Energy Isolation

For maintenance, use lockout/tagout (OSHA 29 CFR 1910.147 or the local equivalent) to isolate electrical power, pneumatic and hydraulic sources, and release stored energy. Consider vertical axes held by brakes (support or block before brake release), accumulators, and EOAT with spring or gravity loads. A pneumatic dump valve or a lockable isolating device is typically fitted to the cell's air supply.

### Programming Example

The following is illustrative only. It uses PLCopen Safety style function blocks for the safety program and plain IEC 61131-3 Structured Text for the standard program. Function block names, parameters, and safe data types vary by vendor, and safety logic must run on a certified safety CPU with the vendor's safety library. Behavior depends on the platform.

#### Safety Program

```iecst
(* Illustrative safety logic for Cell01. Names and parameters vary by vendor library. *)
PROGRAM Safety_Cell01
VAR
    fbEStopEq   : SF_Equivalent;       // dual-channel e-stop evaluation
    fbEStop     : SF_EmergencyStop;
    fbGateEq    : SF_Equivalent;       // dual-channel gate switch evaluation
    fbGate      : SF_GuardMonitoring;
    fbLC        : SF_ESPE;             // light curtain, OSSD pair already evaluated
    fbEnable    : SF_EnableSwitch;     // teach pendant 3-position switch
    fbMode      : SF_ModeSelector;     // Automatic / T1

    AutoPermit      : BOOL;
    T1Permit        : BOOL;
    RobotRelease    : BOOL;
    LockRelease     : BOOL;
END_VAR

// Dual-channel evaluation with discrepancy time
fbEStopEq(S_ChannelA := EStop_ChA, S_ChannelB := EStop_ChB, DiscrepancyTime := T#100MS);
fbGateEq (S_ChannelA := Gate_ChA,  S_ChannelB := Gate_ChB,  DiscrepancyTime := T#500MS);

// Safety functions with manual reset (S_AutoReset FALSE), reset required at start-up
fbEStop(S_EStopIn := fbEStopEq.S_EquivalentOut,
        S_StartReset := TRUE, S_AutoReset := FALSE, Reset := SafetyReset_PB);

fbGate (S_GuardSwitch1 := fbGateEq.S_EquivalentOut,
        S_GuardSwitch2 := fbGateEq.S_EquivalentOut,   // simplified for illustration
        DiscrepancyTime := T#500MS,
        S_StartReset := TRUE, S_AutoReset := FALSE, Reset := SafetyReset_PB);

fbLC   (S_ESPE_In := LC_OSSD_OK,
        S_StartReset := TRUE, S_AutoReset := FALSE, Reset := SafetyReset_PB);

fbEnable(S_EnableSwitchCh1 := Enable_ChA, S_EnableSwitchCh2 := Enable_ChB,
         S_StartReset := FALSE, S_AutoReset := FALSE, Reset := SafetyReset_PB);

fbMode  (S_Mode0 := Mode_Auto, S_Mode1 := Mode_T1,
         S_UnlockIn := ModeKey_Unlock, Reset := SafetyReset_PB);

// Automatic: all protective devices healthy
AutoPermit := fbEStop.S_EStopOut
              AND fbGate.S_GuardMonitoring
              AND fbLC.S_ESPE_Out
              AND fbMode.S_ModeOut0;   // Automatic selected

// T1: gate may be open, but the enabling device is held and
// the robot confirms reduced speed monitoring is active
T1Permit := fbEStop.S_EStopOut
            AND fbMode.S_ModeOut1
            AND fbEnable.S_EnableSwitchOut
            AND Robot_ReducedSpeedActive;   // safe signal from robot

RobotRelease := AutoPermit OR T1Permit;

// Dual-channel safe outputs to the robot's safeguard stop inputs
SafeOut_RobotSG_A := RobotRelease;
SafeOut_RobotSG_B := RobotRelease;

// Guard-lock release (power to release): only on request AND robot confirmed at safe standstill
LockRelease := UnlockRequest_FromStdPLC
               AND Robot_SafeStandstill        // safe signal from robot
               AND NOT Periph_HazardActive;    // safe status of turntable, conveyors
SafeOut_GateLockRelease := LockRelease;
```

#### Standard Access Sequence

```iecst
(* Non-safety coordination. The safety program independently decides whether the lock may release. *)
TYPE E_AccessState :
(
    IDLE_AUTO := 0,
    REQUESTED,
    UNLOCK_ENABLED,
    ACCESS_OPEN,
    WAIT_CLEAR,
    RESTART_READY
);
END_TYPE

PROGRAM Cell01_AccessSequence
VAR
    eState        : E_AccessState := IDLE_AUTO;
    tParkTimeout  : TON;
    xAlarmParkTimeout : BOOL;
END_VAR

tParkTimeout(IN := (eState = REQUESTED), PT := T#60S);

// Default outputs each scan
xUnlockRequest  := FALSE;
xStartPermitted := FALSE;
xCycleStopRequest := (eState <> IDLE_AUTO) AND (eState <> RESTART_READY);
xLampAccess := (eState = ACCESS_OPEN);

CASE eState OF
    IDLE_AUTO:
        IF xAccessReq_PB THEN
            xAlarmParkTimeout := FALSE;
            eState := REQUESTED;
        END_IF;

    REQUESTED:
        // Wait for the robot to finish its cycle and reach the park position
        IF xRobotAtPark AND NOT xRobotInCycle THEN
            eState := UNLOCK_ENABLED;
        ELSIF tParkTimeout.Q THEN
            xAlarmParkTimeout := TRUE;      // cancel the request
            eState := IDLE_AUTO;
        END_IF;

    UNLOCK_ENABLED:
        xUnlockRequest := TRUE;             // request only; the safety PLC decides
        IF xGateOpenFb THEN
            eState := ACCESS_OPEN;
        END_IF;

    ACCESS_OPEN:
        IF xGateClosedLockedFb THEN
            eState := WAIT_CLEAR;
        END_IF;

    WAIT_CLEAR:
        // Manual reset outside the cell plus operator confirmation that the cell is clear
        IF xSafetyResetDone AND xCellClearConfirm THEN
            eState := RESTART_READY;
        END_IF;

    RESTART_READY:
        xStartPermitted := TRUE;
        IF xCycleStart_PB THEN
            eState := IDLE_AUTO;
        END_IF;
END_CASE;
```

**Output**

Expected behavior of the sequence:

1. The operator presses the access request. The standard PLC asks the robot to finish the current cycle and move to the park position.
2. When the robot is at park and not in cycle, the PLC raises the unlock request.
3. The safety program releases the guard lock only if the robot also reports a safe standstill through the safe signal and peripherals are safe.
4. When the gate opens, the robot cannot move in Automatic mode, because the gate monitoring function removes the robot's safeguard stop release.
5. After the gate is closed and locked, a manual reset outside the cell and a cell-clear confirmation are required before the start command is accepted.
6. If the robot does not park within 60 s, the request is canceled and an alarm flag is set.

### End-of-Arm Tooling and Process Hazards

- **Grippers:** fail-safe holding on loss of air or power (spring-loaded jaws, check valves, or a vacuum reservoir), pinch guards, and release interlocks that prevent the part from dropping at the wrong time.
- **Tool changers:** positive locking verification, with a safe interlock that prevents release while the tool is loaded or in motion.
- **Welding:** screens or curtains for arc flash, fume extraction, protection from spatter and hot parts.
- **Laser processing:** enclosures and interlocks according to the applicable laser safety standards, with the laser interlocked to the cell perimeter.
- **Dispensing, painting, and chemical processes:** ventilation, explosion protection if required, and exclusion of ignition sources in classified areas.
- **Machine tending:** interlock the robot with the machine's door and spindle state through safety-rated handshakes. The robot enters the machine only when the machine is safe, and the machine cannot start while the robot is inside.

### Special Layouts

#### Palletizing and Conveyor Openings

Provide either a tunnel guard or a light curtain or scanner at each opening. With muting, define the sensor arrangement, geometry, and timing so a person cannot be mistaken for a pallet. Where a person could step into the space after a pallet passes, add presence detection or a restart interlock.

#### Collaborative Cells

Document the intended **collaborative workspace**, the mode used in each phase of the cycle, and the speeds in each. Remove or cover sharp edges, pinch points, and unguarded tooling. Check the worker's body regions most likely to be contacted (for example the head and face often have restrictions or exclusions in the specification), and validate contact forces by measurement.

#### Mobile Manipulators

When a robot arm rides on an autonomous mobile platform, the platform moves, and the arm's reach and the platform's footprint combine. Risk assessment must address the combined motion, with area scanners, safe speed zones, and defined docking and manipulation states (for example, the arm may move only when the base is stopped). ISO 10218 does not fully address the mobile combination, and ISO 3691-4 covers the driverless truck aspects.

### Validation, Commissioning, and Maintenance

#### Verification and Validation Checklist

| Check | Method | Acceptance |
| --- | --- | --- |
| Spaces and limits | Compare the maximum, restricted, and operating spaces with the layout drawings | Limits set, locked, and documented |
| Stopping time and distance | Measure with the robot loaded at worst-case speed, extension, and payload | Value is within the data used in the safety-distance calculation |
| Safety distance | Measure the installed distance from the detection zone to the hazard | At least the calculated $S$ with margin |
| Light curtain detection | Insert a test piece at the border and the center of the field | Output switches off and the robot stops |
| Gate interlock | Open the gate in Automatic and during motion | Robot stops, no restart on closing |
| Guard locking | Attempt to open the gate while the robot moves | Gate stays locked until safe standstill |
| Escape release | Operate from the inside | Opens without tools or keys |
| Emergency stops | Operate each e-stop | Stop at the expected category, all hazardous energy removed |
| Enabling device and T1 | Release and fully press the enabling switch | Stop in both cases, T1 speed limit enforced |
| Safe zone and speed limits | Command motion beyond the limit | Safety controller stops the robot |
| Fault injection | Disconnect one channel, short channels, cause a discrepancy | Fault detected, safe state entered, reset required |
| Reset and restart | Test reset from each location | Reset only from the designated place, no automatic restart |
| Lockout | Apply lockout procedure | Energy isolated and verified |
| Documentation | Review the risk assessment, circuit diagrams, safety configuration checksum, and manuals | Complete and matches the installed system |
| Signs and training | Inspect signs and confirm training records | Present and understood |

For safety-related control parts, also validate against the verification requirements of ISO 13849-2 (or the IEC 62061 equivalent), including analysis, testing, and fault lists.

#### Periodic Testing

- Test gate switches, locks, e-stops, and light curtains at defined intervals (at least those the component manufacturer and risk assessment require).
- Re-measure stopping times periodically and after brake or drive maintenance.
- Re-validate after any change to the layout, robot program, payload, tooling, speeds, or safety configuration.
- Keep change control for safety parameters, with signed checksum records.

### Common Design Errors

| Error | Consequence | Remedy |
| --- | --- | --- |
| Safety distance calculated from nominal, not measured, stopping time | Robot reaches the person before it stops | Measure at worst-case conditions, add margin |
| Gate closing restarts the robot | Unexpected motion | Manual reset and start required |
| Reset button inside the cell or without a view of the space | Person trapped and exposed | Place outside with visibility, add floor presence sensing |
| Standard PLC output used to release the guard lock | Safety function not rated | Route unlock through the safety PLC with a safe standstill condition |
| Light curtain too close, or open to reaching around | Person reaches the hazard undetected | Increase distance, add guards at the sides and top |
| Space between the curtain and the hazard large enough to stand in | Undetected person when restarting | Restart interlock and presence detection |
| Restricted space reduced by limits that are only software, non-safety | Limits can be exceeded after a fault | Use safety-rated limiting or mechanical stops |
| Muting sensors that can be triggered by a person | Protective function bypassed | Redesign the muting geometry and sequence, add time limits |
| Single-channel e-stop or gate wiring | A fault goes undetected | Dual-channel with discrepancy monitoring |
| No escape release inside | Trapped person | Fit a no-tool internal release |
| Ignoring EOAT and workpiece in the envelope | Fence too close | Include tool and part in the maximum space |
| Safety parameters left unprotected | Unintended changes | Password, checksum, change control |

**Key Points**

- Define the maximum, restricted, operating, and safeguarded spaces first, and size the perimeter from them (including the EOAT and workpiece).
- Prefer designs that keep people out of the reachable envelope, then add safeguards for the entries that remain.
- Place fixed guards per ISO 14120 and ISO 13857, keep crushing gaps per ISO 13854, and give interlocked gates a manual reset and no automatic restart.
- Calculate safety distances with $S = (K \times T) + C$ using **measured** stopping time, and re-measure after changes.
- Use guard locking when the stopping time exceeds the access time to the hazard.
- Implement safety functions in a safety-rated path (safety PLC, safety relays, or the robot's integrated safety controller) with the PL or SIL from the risk assessment. The standard PLC should only request actions.
- For collaborative work, calculate protective separation or contact limits, and validate with measurements.
- Verify, validate, and periodically test, and re-validate after every change.

**Conclusion**

Robot cell layout and safeguarding is a system design discipline. The layout determines where hazards and people can be, safeguards and distances prevent harm, and a properly designed safety-rated control path ensures that the protective actions work and that faults are detected. The PLC's role is coordination: sequencing access, handshaking with the robot, and presenting status, while safety-rated devices own the protective functions. A cell built on a documented risk assessment, measured stopping data, validated safety functions, and disciplined change control is far easier to certify, operate, and maintain.

**Related Topics**

- ISO 12100 risk assessment techniques and documentation
- ISO 13849-1 Performance Level calculation (SISTEMA-style analysis)
- Safety PLC programming with PLCopen Safety function blocks
- Safety fieldbus protocols (PROFIsafe, CIP Safety, FSoE)
- Robot-integrated safety functions (safe zones, safe speed, safe tool orientation)
- Collaborative robot applications and body-region contact measurements
- Muting design and verification
- Machine-tending and press-line interlocking
- Mobile manipulators and AMR safety (ISO 3691-4)
- Lockout/tagout procedures for robot cells
- Safety configuration management and cybersecurity for safety systems
- EU Machinery Regulation 2023/1230 conformity process