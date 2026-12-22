## Tool Stands, Docking Stations, and Parking Fixtures


### Purpose and Scope

A robot that swaps end-effectors needs a safe place to leave the tool it is not using and a repeatable way to get it back. **Tool stands**, **docking stations** and **parking fixtures** provide that place. They hold the tool, bring it to a position the robot can reach every time, and often provide services such as cleaning, charging, calibration or presence verification.

This reference covers:

- The relationship between the stand and the robot tool changer.
- Stand and station families, and how tools are supported, located and retained.
- Approach, docking and release sequences.
- Sensing, identification and interlock logic.
- Service functions of docking stations.
- Structural, thermal and alignment calculations.
- Layout, environment, safety, failure modes, commissioning and maintenance.

> Figures in this reference are representative. Capture ranges, friction coefficients, forces and life vary by tool changer model, tool design, materials, contamination and duty cycle. Size and validate against the tool changer datasheet and the real cell.

### Terminology

| Term | Meaning |
| --- | --- |
| **Tool changer (quick-change coupling)** | A two-part coupling: a master unit on the robot and a tool unit on the end-effector. It locks mechanically (commonly with pneumatically actuated locking balls or pistons, or electric or manual variants) and passes air, signals and power across the interface. |
| **Tool stand** | A frame or rack that stores one or more tools between uses. |
| **Slot (station)** | One storage position in a stand, usually dedicated to one tool. |
| **Tool nest (cradle)** | The shaped support that receives and locates a tool in a slot. |
| **Parking fixture** | A single-position fixture used to leave a tool, gripper, finger set or workpiece carrier at a known pose. |
| **Docking station** | A station where the tool or robot mates with fixed equipment to receive a service (cleaning, charging, purging, calibration, consumable change). |
| **Staging point (pre-dock point)** | A robot pose on the approach axis, clear of the stand, from which a straight-line approach starts. |
| **Approach axis** | The line along which the master plate moves to and from the tool unit. It is normally the tool flange Z axis. |
| **Capture envelope** | The lateral, angular and axial misalignment the tool changer tolerates while its locating features still engage. |
| **Float (compliance)** | Intentional freedom of movement in a nest or tool, so the changer can pull the tool into exact alignment. |
| **Over-constraint** | Constraining a body at more points than needed, so the constraints fight each other. |
| **Retention** | The force that keeps a parked tool in its slot while the master releases and retracts. |
| **Separation resistance** | Force opposing master retraction from the tool unit: seal drag in pneumatic ports, connector friction, residual coupling effects. |
| **Home slot** | A slot permanently assigned to one tool. |
| **TCP** | Tool center point, the reference point at the working end of the tool. |
| **Dummy (calibration) tool** | A precision artifact that mimics a tool unit and is used to teach or check slot positions. |
| **Kinematic coupling** | A location scheme using the minimum six contacts needed to constrain a rigid body, for example cone, vee groove and flat. |

### How a Stand Works with a Robot Tool Changer

A tool change consists of two mirrored operations:

- **Park:** the robot carries the tool to its slot, seats it, unlocks the master, and retracts empty.
- **Pick:** the robot approaches a parked tool with an empty master, the master plate engages the tool unit, the coupling locks, and the robot retracts with the tool.

The stand has a narrow job. It must deliver the tool to the master within the tool changer's capture envelope, and it must hold the tool still while the master couples or decouples. The changer's own locating features (pins, bushings, tapered faces) then do the precise registration. The stand therefore needs repeatability, not absolute precision.

Two design rules follow from this.

1. **Do not over-constrain the parked tool.** When the changer locks, it pulls the tool unit into exact alignment with the master. If the stand holds the tool rigidly in a slightly different pose, the two fight, causing binding, uneven coupling loads, or false lock-sensor readings. Parked tools should sit in nests with a controlled amount of float or with compliant retention.
2. **Do not let the stand carry loads through the tool changer's sealing or contact faces.** Support the tool body, a purpose-made bracket, or load-bearing areas of the tool unit, and keep hoses, cables and utility ports free of load.

The coupled tool is only as repeatable as the changer. The stand adds a position error between the robot and the tool unit at pick time, and the sum of all errors must stay inside the capture envelope with margin. [Inference] Capture envelopes are often a few tenths of a millimeter to about a millimeter or two laterally and under a degree or so angularly, depending on size and model. Read the datasheet value for the changer in use.

### Functions of a Stand or Station

| Function | What it provides |
| --- | --- |
| **Storage** | A defined place for every tool, within the robot's reach, outside the process zone. |
| **Support** | A load path for the tool's weight and moment that does not damage the tool. |
| **Location** | A repeatable pose within the capture envelope. |
| **Retention** | Holding the tool while the master unlocks and retracts, and through vibration or bumps. |
| **Protection** | Shielding the tool unit faces, ports and electrical contacts from spatter, dust, coolant and impact. |
| **Presence and identity** | Sensing whether a slot is occupied and which tool is in it. |
| **Services** | Cleaning, purging, charging, presetting, calibration, consumable replacement. |
| **Error-proofing** | Keyed slots, color coding and ID checks that prevent wrong-tool pickup. |
| **Calibration reference** | A fixed, measurable frame that can be re-taught after service or relocation. |
| **Ergonomics and safety** | Safe, interlocked access for manual tool swaps and maintenance. |

### Stand and Station Families

| Type | Description | Strengths | Limitations | Typical use |
| --- | --- | --- | --- | --- |
| **Open cradle or hook** | A shaped pad or hook that the tool rests on by gravity | Simple, cheap, fast | Weak retention, relies on gravity direction | Light tools, horizontal approach |
| **Cantilever-arm rack** | Horizontal arms from a column, one per tool | Flexible, easy to expand | Arm deflection adds to error stack | Mixed gripper sets |
| **Wall or rail rack** | Slots on a wall plate or T-slot rail | Saves floor space, rigid mount | Reach and clearance limits | Compact cells |
| **Nest with cones and stop** | Locating cones, a vee or bushings, and a positive axial stop | Good repeatability | Needs tool-side features | Heavy or precision tools |
| **Floating nest** | A nest plate on springs or elastomer mounts | Accepts changer pull-in | More parts, tuning required | Tight-tolerance changers |
| **Latched stand** | Spring or air-operated clamp around the tool | Strong retention, any orientation | Needs release logic | Vertical approach, vibrating cells |
| **Rotary magazine (carousel)** | Tools on a rotating frame that brings the wanted tool to a fixed pick position | Compact, one pick pose | Adds an axis, mass and cost | High tool counts |
| **Linear shuttle or drawer** | A slide that moves the tool out of a guarded or sealed enclosure | Protects tools, supports manual swaps | Slower, more mechanisms | Clean or hazardous cells |
| **Docking (service) station** | A station with fixed equipment that mates with the tool | Combines storage and service | Extra utilities, more interlocks | Welding, dispensing, battery tools |
| **Finger or jaw rack** | Storage for interchangeable gripper fingers | Lets one gripper serve many parts | Needs a precise finger interface | Flexible gripping |
| **Manual tool cart** | A wheeled cart with keyed slots | No fixed installation | Needs operator handling and locking | Changeovers, low-volume cells |
| **Parking posts on mobile manipulators** | Posts or trays on an AGV or AMR | Tools travel with the robot | Larger position errors from vehicle stopping accuracy | Mobile manipulation |

### Tool Seating: Support, Location and Retention

The side view in (svg_diagram) shows a parked tool on a cantilever arm, with the master plate approaching along the tool axis.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" role="img" aria-labelledby="tsTitle tsDesc">
<title id="tsTitle">Tool Stand Side View with Cradle, Cones, Latch and Sensor (svg_diagram)</title>
<desc id="tsDesc">Side view of a floor-anchored column with a cantilever arm carrying a parked tool. Numbered callouts mark cones, wear pad, spring latch, presence sensor, tool body, tool plate, master plate, structure and base. The master plate approaches from the right along the tool axis.</desc>
<rect x="0" y="0" width="760" height="520" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Tool Stand Side View (svg_diagram)</text>
<text x="380" y="44" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Tool parked, master plate approaching along the tool axis</text>
<line x1="40" y1="380" x2="720" y2="380" stroke="#444444" stroke-width="2" />
<rect x="100" y="360" width="230" height="20" fill="#d9d9d9" stroke="#444444" stroke-width="1.5" />
<rect x="125" y="355" width="10" height="40" fill="#666666" />
<rect x="295" y="355" width="10" height="40" fill="#666666" />
<rect x="190" y="130" width="30" height="230" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<polygon points="220,350 220,310 290,310" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<rect x="220" y="290" width="330" height="20" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<rect x="452" y="292" width="14" height="12" fill="#e0a800" stroke="#7f6000" stroke-width="1" />
<line x1="459" y1="292" x2="459" y2="284" stroke="#7f6000" stroke-width="1.5" stroke-dasharray="2 2" />
<rect x="395" y="284" width="150" height="6" fill="#ffe599" stroke="#7f6000" stroke-width="1" />
<rect x="400" y="164" width="140" height="120" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<polygon points="417,284 433,284 429,272 421,272" fill="#e69138" stroke="#7f6000" stroke-width="1" />
<polygon points="492,284 508,284 504,272 496,272" fill="#e69138" stroke="#7f6000" stroke-width="1" />
<rect x="350" y="262" width="10" height="28" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1" />
<polyline points="360,268 364,262 368,274 372,262 376,274 382,268" fill="none" stroke="#990000" stroke-width="1.5" />
<rect x="382" y="246" width="18" height="44" fill="#ea9999" stroke="#990000" stroke-width="1.5" />
<rect x="540" y="164" width="16" height="120" fill="#fce5cd" stroke="#b45f06" stroke-width="1.5" />
<rect x="600" y="164" width="30" height="120" fill="#d9d9d9" stroke="#444444" stroke-width="1.5" />
<rect x="630" y="184" width="80" height="80" fill="#b7b7b7" stroke="#444444" stroke-width="1.5" />
<line x1="700" y1="124" x2="566" y2="124" stroke="#333333" stroke-width="2" marker-end="url(#tsArr)" />
<text x="633" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Approach and retract axis</text>
<line x1="459" y1="317" x2="459" y2="304" stroke="#555555" stroke-width="1" />
<circle cx="462" cy="256" r="9" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="462" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1</text>
<circle cx="565" cy="298" r="9" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="565" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2</text>
<circle cx="391" cy="230" r="9" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="391" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3</text>
<circle cx="459" cy="326" r="9" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="459" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">4</text>
<circle cx="470" cy="190" r="9" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="470" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">5</text>
<circle cx="548" cy="150" r="9" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="548" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">6</text>
<circle cx="615" cy="150" r="9" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="615" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">7</text>
<circle cx="205" cy="200" r="9" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="205" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">8</text>
<circle cx="215" cy="370" r="9" fill="#ffffff" stroke="#333333" stroke-width="1.5" />
<text x="215" y="374" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">9</text>
<text x="40" y="424" font-family="Arial, sans-serif" font-size="12" fill="#111111">1 Locating cones (lead-in tapers into tool bushings)</text>
<text x="40" y="444" font-family="Arial, sans-serif" font-size="12" fill="#111111">2 Wear pad (UHMW or bronze) supporting the tool body</text>
<text x="40" y="464" font-family="Arial, sans-serif" font-size="12" fill="#111111">3 Spring latch (retention while the master retracts)</text>
<text x="40" y="484" font-family="Arial, sans-serif" font-size="12" fill="#111111">4 Tool-present sensor (flush inductive, under the pad)</text>
<text x="40" y="504" font-family="Arial, sans-serif" font-size="12" fill="#111111">5 Parked tool body</text>
<text x="400" y="424" font-family="Arial, sans-serif" font-size="12" fill="#111111">6 Tool plate (tool side of the changer)</text>
<text x="400" y="444" font-family="Arial, sans-serif" font-size="12" fill="#111111">7 Master plate (robot side of the changer)</text>
<text x="400" y="464" font-family="Arial, sans-serif" font-size="12" fill="#111111">8 Column, brace and cantilever arm</text>
<text x="400" y="484" font-family="Arial, sans-serif" font-size="12" fill="#111111">9 Base plate with floor anchors</text>
</svg>

#### Support (Load Path)

- Carry the tool weight $W = m g$ through pads or cradle surfaces placed near the tool's center of gravity (CoG), so the tool does not tilt and load its coupling faces.
- Use wide, soft-faced pads (UHMW, polyurethane, bronze) rather than point contacts on tool bodies. Point loads can dent housings or damage sensors and tubing.
- Do not support the tool by its hoses, cables or by the tool unit's utility-module faces.
- For tools with a large overhang, support at two points (or on a plane) plus a positive stop, so the tool cannot pivot about a single pad.

#### Location (Exact Constraint and Float)

A rigid body has six degrees of freedom. Exact constraint uses six contacts, as in the 3-2-1 principle (three points on a primary plane, two on a secondary plane, one on a tertiary), or a cone-vee-flat kinematic coupling. Tool nests often use a partial scheme:

- **Support plane** (vertical, three degrees of freedom removed in effect): pads under the tool.
- **Cones or pins** engaging tool-side bushings or slots (lateral location, with controlled float).
- **Axial hard stop** that the robot presses against so the tool seats at a repeatable depth.

The pin-to-bushing clearance sets how much float the tool has. [Inference] A few tenths of a millimeter of float is common, and the right value depends on the changer's capture envelope and the stand's error stack.

#### Lead-in and Capture

- A **two-stage lead-in** is common: a coarse funnel or ramp that guides large errors, then a fine cone or chamfer.
- Lead-in tapers must be long enough that the worst-case error stack (see Structural and Dynamic Design) still lands inside the taper, not on the flat face beside it.
- A floating nest plate can absorb residual lateral error, with lateral correction force $F_{lat} = k_l e$, where $k_l$ is the nest's lateral stiffness and $e$ is the offset. Keep $k_l$ low enough that correction forces stay far below the robot's and tool's force limits.
- Angular error at the tool plate becomes lateral error at the engagement features: $e = r\,\Delta\theta$ for lever arm $r$ and angle $\Delta\theta$ in radians. For example, 0.2° (0.00349 rad) over 150 mm produces about 0.52 mm. Angular alignment of the nest is often a bigger risk than lateral alignment.

#### Retention

The tool must stay put after the master unlocks and retracts, and through vibration or bumps from nearby motion.

| Method | How it holds | Notes |
| --- | --- | --- |
| **Gravity only** | The tool rests in a cradle with the approach axis horizontal | Works if separation resistance is small, but any upward or sideways pull can lift the tool |
| **Friction or ball detent** | Spring-loaded balls or pads grip the tool | Simple. Retention degrades with wear and contamination |
| **Spring latch** | A latch arm presses on or hooks the tool | Reliable and passive. Release geometry must let the changer pull the tool out |
| **Robot-motion-operated latch** | A cam or ramp opens as the master pushes in | No actuator or wiring needed |
| **Air-released, spring-applied clamp** | Spring holds, air releases | Fail-safe on air loss. Needs valves, sensors and interlocks |
| **Magnets** | Permanent magnet holds a ferrous tool | Attracts swarf and can disturb magnetic sensors. Use with care |
| **Hook or positive geometry** | Tool hangs on a hook or sits in a shaped pocket | Strong when loaded in the right direction |

Design rule: retention must exceed the separation resistance with a safety factor, but remain well below the changer's pull-in capability so the changer can still extract the tool. The retention force from a clamp with two friction jaws is:

$$F_{ret} = 2\mu N$$

where $\mu$ is the friction coefficient and $N$ is the clamp force per jaw. Separation resistance combines pneumatic port seals and connector friction:

$$F_{sep} = n_p f_p + F_{conn}$$

with $n_p$ pneumatic ports at $f_p$ each, plus connector separation force $F_{conn}$. Require $F_{ret} \ge SF \cdot F_{sep}$.

A **self-locking taper** holds by friction when $\tan\alpha \le \mu$ for half-angle $\alpha$. Locating cones in stands are usually steeper than the self-locking limit, so they guide without gripping.

#### Tool-Plate Orientation

| Orientation of the tool plate in the stand | Advantages | Risks |
| --- | --- | --- |
| **Facing sideways (vertical plate)** | Face is shielded from falling debris, the robot approaches horizontally, gravity seats the tool | Needs side-approach reach |
| **Facing up** | Easy to place a cover, tool sits stably | Debris, coolant and spatter settle on the coupling faces |
| **Facing down** | Faces are shielded from settling debris | Needs retention against gravity during retract, a harder approach |

In all cases, protect the coupling faces, locating bores and pneumatic and electrical modules with covers, caps or air purge when parked.

### Approach, Docking and Release Sequence

A reliable cycle uses a straight-line approach along the tool axis, a slow final approach, a verified seat, then unlock and a slow initial retract. The reverse applies when picking up.

```mermaid
sequenceDiagram
    participant PLC as Cell Controller
    participant R as Robot
    participant TC as Tool Changer
    participant S as Stand Slot
    PLC->>R: Park tool A in slot 3
    R->>S: Move to staging point, linear approach
    S-->>PLC: Slot reserved and empty
    R->>S: Slow final approach to hard stop
    S-->>PLC: Tool-present sensor on, ID matches
    PLC->>TC: Unlock command
    TC-->>PLC: Unlocked sensor on
    R->>R: Retract along tool axis in slow zone
    S-->>PLC: Tool still seated
    R->>S: Move to slot 5 staging point
    S-->>PLC: Slot 5 occupied, ID matches tool B
    R->>S: Slow final approach to tool B
    PLC->>TC: Lock command
    TC-->>PLC: Locked sensor on
    R->>R: Pull-test retract, verify tool captured
    PLC-->>R: Load data for tool B, release to process
```

Key practices:

1. **Stage first.** Approach from a point on the tool axis, far enough back that the master plate clears all stand features.
2. **Move linearly along the axis** for the last stretch. Lateral motion with the locating pins engaged damages pins and bushings.
3. **Slow down near the stand.** [Inference] Final approach speeds in the range of tens of millimeters per second are common. Use the changer vendor's guidance.
4. **Seat against a positive stop**, and confirm seating with a sensor before unlocking.
5. **Never unlock in free air.** Unlock only when the tool is seated, held by the stand and sensed as present.
6. **Retract slowly until clear** of the locating features, then speed up.
7. **Verify the tool remained** in the slot before leaving.
8. **At pick-up, verify the lock sensor and the tool ID** before moving away at speed. A slow pull-test retract (and a force or motion check) confirms capture.
9. **Switch load data** (mass, CoG, inertia) and tool frame in the robot controller as part of the pick.
10. **Return tools to their home slot** after use, so the controller always knows where each tool is.

### Sensing, Identification and Interlocks

#### Sensors and Identification

| Need | Typical device | Notes |
| --- | --- | --- |
| Tool seated in slot | Flush inductive proximity sensor, mechanical limit switch, reed or Hall sensor with a magnet on the tool | Place sensors where they detect full seating, not mere contact |
| Slot occupied (coarse) | Photoelectric or capacitive sensor | Can be fooled by dirt, so use for supervision, not interlocks |
| Tool identity | RFID tag and reader, barcode, IO-Link ID, binary-coded sense pins through the changer's signal pass-through | Verify before pick-up and after coupling |
| Changer locked or unlocked | Sensors integral to the changer | Treat as safety-relevant signals, with redundancy where the risk assessment requires it |
| Latch or clamp state | Position sensors on the latch or clamp | Confirms released before pick-up, applied after park |
| Master approach (proximity) | Sensor in the changer or stand | Shows the master is close enough to lock |
| Air pressure | Pressure switch or transducer | Locking and clamp circuits need pressure monitoring |
| Cover or shield state | Limit switch | Confirms caps are open before docking |

#### Slot State Tracking

The controller should hold an explicit state for every slot and refuse commands that do not match it.

```mermaid
stateDiagram-v2
    [*] --> Unknown
    Unknown --> Empty : sensor off and no tag read
    Unknown --> Occupied : sensor on and tag read
    Empty --> Reserved : park request accepted
    Reserved --> Occupied : seated and ID confirmed
    Occupied --> Released : pick request accepted
    Released --> Empty : tool removed and sensor off
    Occupied --> Fault : ID mismatch or sensor conflict
    Empty --> Fault : sensor on without tag
    Fault --> Unknown : operator clear and recheck
```

#### Interlock Rules

- **Unlock only if** the robot is at the slot pose within tolerance, the tool-seated sensor is on, the slot is reserved for this tool, no workpiece is in the tool (if the tool must be empty to park), and the changer reports locked.
- **Lock only if** the master is at the slot pose, the slot is occupied, the ID matches the required tool, and the latch or clamp (if any) is released.
- **Do not move away at speed** until the changer reports locked and the pull test passes.
- **Never command two tools into one slot**, and never accept a pick from an empty slot.
- **Fail-safe on power or air loss.** The changer lock and any stand clamp should hold the tool on loss of power or air (spring-applied or mechanical lock designs). Verify this behavior in commissioning.
- **Use redundant or safety-rated signals** where a dropped tool or an unexpected tool release is a hazard, and design to the performance level the risk assessment requires.
- **Treat sensors as supervision, not proof.** Combine tool-seated, ID and motion checks. A single sensor can be fouled by chips or dust.

### Docking Station Services

A docking station adds fixed equipment next to or around the parked tool. The robot either parks the tool in the station or presents a working tool to the station and then continues. The station should provide the service without requiring the robot to deviate from the approach, release, or retract sequence.

| Service | Typical hardware | Notes |
| --- | --- | --- |
| **Torch cleaning (arc welding)** | Reamer to remove spatter from the nozzle, anti-spatter fluid spray, wire cutter | Needs spray containment, extraction and fluid-level monitoring |
| **TCP checking** | Light-beam or laser break-beam unit, touch probe | Detects tool bending after a collision and updates TCP offsets |
| **Tool presetting** | Touch probe or laser measuring tool length and runout | Updates length offset in the controller |
| **Gripper cleaning or blow-off** | Air nozzles, brushes, extraction | Keeps pads, fingers and cups free of debris |
| **Vacuum cup test** | A sealed test plate and a vacuum sensor | Measures leak rate and cup condition |
| **Dispensing tip care** | Purge cup, wipe, humid or capped parking pocket | Prevents curing or drying in nozzles. Details depend on the material |
| **Finger or jaw change** | A rack of fingers with a precise quick-change interface | Lets a single gripper serve many parts |
| **Abrasive disc or bit change** | Magazine with disc or bit stock, a stripper and loader | Needs force or position verification after loading |
| **Charging** | Contact or inductive charging for battery-powered or wireless tools | Requires charge control, thermal protection and safe-state docking |
| **Purge, lubrication or coolant fill** | Fixed ports mated to the tool | Needs alignment, sealing and leak detection |
| **ID read and write** | RFID or IO-Link reader and writer | Records tool usage and wear counters |
| **Thermal conditioning** | Heating or cooling pockets | Keeps process tools at working temperature |

When a service needs mating accuracy tighter than the changer's capture envelope (for example probe contact), add its own lead-in or floating adapter and re-teach it separately.

### Calibration and Frames

- **Define a stand frame.** Teach it from three points (origin, a point on one axis, a point in the plane), or from fiducials or a probe, so that a relocated or bumped stand only needs one re-teach.
- **Define each slot as a fixed offset** from the stand frame (position and orientation), taken from the CAD or from machined features. Avoid re-teaching each slot by hand.
- **Use a dummy tool** (a precision artifact with a defined tool-plate interface and datum features) to teach and verify slot poses without a real tool.
- **Re-calibrate after** collisions, stand relocation, major temperature changes, robot repair or recalibration, and tool changer replacement.
- **Consider active correction.** A vision, touch-probe or laser measurement at the stand can update the stand frame automatically if drift is a problem.
- **Keep a tool frame (TCP) per tool** and verify it after a pick. A tool coupled slightly differently, or a bent tool, changes the TCP.

### Structural and Dynamic Design

#### Loads on a Stand

| Load | Source |
| --- | --- |
| **Static** | Tool weight $W = m g$ at its CoG offset |
| **Insertion and extraction forces** | Approach push, separation resistance, latch release forces |
| **Misalignment forces** | Lateral correction when cones engage, with float or without |
| **Shock** | Robot collision or over-travel against a hard stop |
| **Manual loads** | Operators hanging tools or leaning on stands |
| **Thermal** | Dimensional drift with temperature |

[Inference] Many designs apply a dynamic factor (for example 2 or more) to the static tool weight to cover insertion impact, and size anchors for collision loads rather than only the tool weight. Use project risk assessment and the robot's stopping and force data to set it.

#### Cantilever Arm Deflection and Stress

For a cantilever arm of rectangular section (width $b$, height $h$), length $L$, elastic modulus $E$, loaded at the tip with force $F$:

$$I = \frac{b h^3}{12}$$



$$\delta = \frac{F L^3}{3 E I}$$



$$\sigma = \frac{F L (h/2)}{I}$$

Deflection moves the tool relative to the taught pose and adds directly to the error stack, so stiffness often matters more than strength.

#### Tipping and Anchoring

For a free-standing stand with tool weight $W$ at horizontal distance $x_t$ beyond the tipping edge, stand mass $m_s$ with its center of mass a distance $x_s$ behind the tipping edge, and a lateral force $F_h$ applied at height $h_h$:

$$M_{ot} = W x_t + F_h h_h$$



$$M_{rest} = m_s g x_s$$



$$SR = \frac{M_{rest}}{M_{ot}}$$

If anchors a distance $a$ from the tipping edge resist the net moment, the total anchor tension is:

$$T = \frac{\max(M_{ot} - M_{rest},\,0)}{a}$$

Even where $SR$ looks comfortable under static load, anchor stands to the floor or a rigid frame in robot cells, because lateral forces from misapproach or collision are not captured by the static check. Verify anchor capacity and base-plate flatness for the actual load case.

#### Thermal Drift

A stand that changes temperature changes length:

$$\Delta L = \alpha L \Delta T$$

For example, aluminum ($\alpha \approx 23.1\times10^{-6}\ \text{K}^{-1}$) over 0.5 m and a 15 K swing drifts about 0.173 mm, and steel ($\alpha \approx 12\times10^{-6}\ \text{K}^{-1}$) about 0.090 mm. Differential expansion between a stand and the robot base or floor adds to this.

#### Error Stack and Capture Margin

List each independent contributor $e_i$ to radial misalignment at the engagement point (robot repeatability, teach error, thermal drift, deflection under load, fit clearance and coupling float). Two common summaries are:

$$e_{RSS} = \sqrt{\sum_i e_i^2}$$



$$e_{wc} = \sum_i |e_i|$$

The root-sum-square value is a statistical estimate for independent random errors, and the worst-case sum is a bound if all errors line up. Define a margin against the capture limit $e_{cap}$:

$$M = \frac{e_{cap}}{e_{RSS}}$$

A common design target is a margin of about 2 or more on the RSS value, with the worst-case sum at or below the capture limit. [Inference] This is a design heuristic, not a standard requirement, and the contributors are treated as independent radial errors for simplicity.

#### Natural Frequency

Treat the arm and tool as a spring-mass system with stiffness $k = W/\delta$ and mass $m$:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

Keep $f_n$ well above the frequencies the robot and neighboring equipment excite, so the tool does not ring after seating. [Inference] The estimate ignores column and base compliance and so overstates the real frequency.

#### Rack Geometry

For $n$ slots, a pitch $p = w + c$ (largest tool width $w$ plus clearance $c$ that covers swept envelope and error stack), the rack length is:

$$L_{rack} = (n-1)\,p + w$$

#### Cycle Time and Wear Exposure

The time per tool change is the sum of its steps:

$$t_{change} = \sum_i t_i$$

With $n_c$ changes per hour, the fraction of the hour spent changing tools is $n_c t_{change}/3600$. The number of insertions per year, $N_{yr} = n_c\,h\,d$ (hours per day $h$, days per year $d$), sets the wear-part life requirement for pins, bushings, pads and latches.

### Layout and Cell Integration

- **Reach and dexterity.** Place stands where the robot can approach along the tool axis with comfortable joint margins, away from wrist singularities and joint limits, and where the final approach does not require awkward wrist angles.
- **Approach clearance.** Leave room for the staging point and the straight-line approach, including the master plate's full outline and any hoses or cables.
- **Pitch and spacing.** Use the pitch formula, with enough clearance that a tool's swept volume and misapproach do not hit its neighbors.
- **Orientation.** Align the approach axis with a robot axis where possible. A horizontal axis lets gravity seat the tool and minimizes retention loads.
- **Position in the cell.** Keep stands outside process zones (spatter, coolant, dust, laser or robot paths). Use shields or covers where this is not possible.
- **Operator access.** Provide a safe, interlocked way to load and unload tools manually, with a lift assist or cart for heavy tools. Manual handling limits are covered by ergonomic standards such as ISO 11228-1 and local regulations.
- **Safeguarding.** The stand sits inside the safeguarded space. Consider safety-rated speed or position monitoring near the stand where operators may enter for tool changes.
- **Error-proofing.** Use keyed slots, color coding, labels and ID checks so the wrong tool cannot be inserted or picked.
- **Modularity.** Leave spare slots and a mounting method (for example a T-slot rail) that allows adding or rearranging slots.
- **Dedicated home slots versus random storage.** Dedicated slots are simple and robust. Random storage needs reliable ID tracking and is only worth it if slot count is tight.
- **Sequence planning.** Group operations to minimize tool changes, since each change costs seconds of cycle time and one wear cycle on the stand.

### Environment, Materials and Contamination Control

| Concern | Measures |
| --- | --- |
| **Weld spatter and heat** | Shields, covers, spatter-resistant finishes, distance from the arc |
| **Dust, chips, coolant mist** | Covers, caps on coupling faces, positive air purge, drip trays |
| **Washdown or food-grade areas** | Stainless steel, sealed enclosures, IP-rated sensors (IEC 60529), sloped surfaces |
| **Cleanroom** | Low-particle materials, covered mechanisms, enclosed drawers |
| **ESD-sensitive tools** | Dissipative materials and grounding |
| **Explosive atmospheres** | Certified equipment and non-sparking materials per the applicable zone rules (ATEX or IECEx) |
| **Corrosion** | Stainless steel, anodized aluminum, coated steel |
| **Wear** | Hardened steel pins and bushings, replaceable wear pads |
| **Compressed air quality** | Filtered, dry air for latch cylinders and purge (ISO 8573-1 purity classes) |
| **Temperature** | Account for drift, seal materials and sensor ratings |

Material notes:

- **Structure:** welded or bolted steel for stiffness and dimensional stability, aluminum extrusions for light, modular racks.
- **Contact surfaces:** soft, low-wear pads (UHMW, polyurethane, bronze) where the tool body rests, and hardened steel for locating pins and stops.
- **Coating:** pick finishes that tolerate cleaning agents and avoid shedding flakes into the cell.

### Selection Workflow

```mermaid
flowchart TD
    A["Define tools: mass, CoG, size, utilities, count"] --> B{"Manual swap or automatic?"}
    B -->|Manual| C["Tool cart or lift-assisted rack with keyed slots"]
    B -->|Automatic| D{"Services needed while parked?"}
    D -->|No| E{"Tools heavy or cantilevered?"}
    D -->|Yes| F["Docking station with cleaning, charging, purge or calibration"]
    E -->|No| G["Open cradle with gravity seat and wear pads"]
    E -->|Yes| H["Cantilever or nest with locating cones and positive stop"]
    G --> I{"Approach vertical or retract against gravity?"}
    H --> I
    F --> I
    I -->|Yes| J["Add spring latch or air-released clamp"]
    I -->|No| K["Gravity plus detent may suffice"]
    J --> L["Check error stack against changer capture envelope"]
    K --> L
    L --> M{"RSS margin meets design target?"}
    M -->|No| N["Stiffen, use steel, add float, or add re-teach scheme"]
    M -->|Yes| O["Add sensors, ID, interlocks, guarding"]
    N --> L
    O --> P["Commission, calibrate frames, schedule maintenance"]
```

### Worked Example: Six-Tool Rack with a Cantilever Cradle

**Requirements**

| Item | Value |
| --- | --- |
| Tool count | 6, each up to 15 kg and 180 mm wide |
| Approach | Horizontal, tool plate facing the robot |
| Arm | 40 mm × 40 mm solid section, 0.35 m long (aluminum or steel) |
| Free-standing check | Base 0.40 m × 0.40 m, stand mass 25 kg, tool CoG 0.15 m beyond the front tipping edge |
| Lateral load | 150 N at 0.60 m height (assumed misapproach load) |
| Anchor lever | 0.40 m from the front tipping edge to the rear anchors |
| Thermal swing | 15 K over a 0.50 m dimension |
| Capture limit | ±0.50 mm radial (assumed for this example) |
| Changer separation resistance | 6 pneumatic ports at 8 N each plus 20 N connector (assumed) |
| Latch friction coefficient | 0.25 (assumed), two friction jaws |
| Cycle | 40 changes per hour, 16 h per day, 250 days per year |

**Calculation**

- **Tool weight:** $W = 15 \times 9.81 = 147.15\ \text{N}$.
- **Arm section:** $I = 0.04 \times 0.04^3/12 = 2.133\times10^{-7}\ \text{m}^4$.
- **Aluminum arm (E = 69 GPa):** deflection $\delta \approx 0.143\ \text{mm}$, bending stress about 4.83 MPa.
- **Steel arm (E = 200 GPa):** deflection $\delta \approx 0.049\ \text{mm}$, same bending stress about 4.83 MPa. Stress is far below typical yield strength (aluminum 6061-T6 roughly 240 MPa, vendor-dependent), so stiffness and fatigue under repeated insertion govern, not static strength.
- **Tipping:** $M_{ot} = 147.15 \times 0.15 + 150 \times 0.60 = 112.07\ \text{N·m}$ versus $M_{rest} = 25 \times 9.81 \times 0.20 = 49.05\ \text{N·m}$. Without the lateral load the static ratio is $SR \approx 2.22$. With the lateral load the stand tips unless anchored, and the net moment of 63.0 N·m needs a total anchor tension of about 157.6 N (about 79 N per rear bolt for two bolts). Anchor hardware should be sized well beyond this, for collision and installation loads.
- **Thermal drift:** aluminum 0.173 mm, steel 0.090 mm.
- **Error stack** (robot repeatability 0.05 mm, teach error 0.10 mm, thermal drift, deflection, coupling fit and float 0.05 mm):

| Stand | RSS (mm) | Worst case (mm) | Margin vs 0.50 mm |
| --- | --- | --- | --- |
| Aluminum arm | 0.256 | 0.516 | 1.95 |
| Steel arm | 0.160 | 0.339 | 3.13 |

(svg_diagram) compares the contributors.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-labelledby="ebTitle ebDesc">
<title id="ebTitle">Docking Alignment Error Budget: Aluminum vs Steel Stand (svg_diagram)</title>
<desc id="ebDesc">Grouped horizontal bars comparing radial error contributions for an aluminum stand and a steel stand against a 0.50 millimeter capture limit.</desc>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Docking Alignment Error Budget (svg_diagram)</text>
<rect x="200" y="32" width="14" height="10" fill="#1155cc" />
<text x="220" y="42" font-family="Arial, sans-serif" font-size="12" fill="#111111">Aluminum stand</text>
<rect x="340" y="32" width="14" height="10" fill="#e69138" />
<text x="360" y="42" font-family="Arial, sans-serif" font-size="12" fill="#111111">Steel stand</text>
<line x1="283.3" y1="60" x2="283.3" y2="385" stroke="#e5e5e5" stroke-width="1" />
<line x1="366.7" y1="60" x2="366.7" y2="385" stroke="#e5e5e5" stroke-width="1" />
<line x1="450" y1="60" x2="450" y2="385" stroke="#e5e5e5" stroke-width="1" />
<line x1="533.3" y1="60" x2="533.3" y2="385" stroke="#e5e5e5" stroke-width="1" />
<line x1="700" y1="60" x2="700" y2="385" stroke="#e5e5e5" stroke-width="1" />
<line x1="200" y1="60" x2="200" y2="385" stroke="#333333" stroke-width="1.5" />
<line x1="200" y1="385" x2="700" y2="385" stroke="#333333" stroke-width="1.5" />
<text x="190" y="84" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Robot repeatability</text>
<text x="190" y="137" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Teach error</text>
<text x="190" y="190" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Thermal drift (15 K)</text>
<text x="190" y="243" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Deflection under load</text>
<text x="190" y="296" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">Coupling fit and float</text>
<text x="190" y="349" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">RSS total</text>
<rect x="200" y="66" width="41.7" height="16" fill="#1155cc" />
<text x="246" y="78" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.050</text>
<rect x="200" y="86" width="41.7" height="16" fill="#e69138" />
<text x="246" y="98" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.050</text>
<rect x="200" y="119" width="83.3" height="16" fill="#1155cc" />
<text x="288" y="131" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.100</text>
<rect x="200" y="139" width="83.3" height="16" fill="#e69138" />
<text x="288" y="151" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.100</text>
<rect x="200" y="172" width="144.4" height="16" fill="#1155cc" />
<text x="349" y="184" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.173</text>
<rect x="200" y="192" width="75" height="16" fill="#e69138" />
<text x="280" y="204" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.090</text>
<rect x="200" y="225" width="119.1" height="16" fill="#1155cc" />
<text x="324" y="237" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.143</text>
<rect x="200" y="245" width="41.1" height="16" fill="#e69138" />
<text x="246" y="257" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.049</text>
<rect x="200" y="278" width="41.7" height="16" fill="#1155cc" />
<text x="246" y="290" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.050</text>
<rect x="200" y="298" width="41.7" height="16" fill="#e69138" />
<text x="246" y="310" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.050</text>
<rect x="200" y="331" width="213.2" height="16" fill="#1155cc" />
<text x="418" y="343" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">0.256</text>
<rect x="200" y="351" width="133.2" height="16" fill="#e69138" />
<text x="338" y="363" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">0.160</text>
<line x1="616.7" y1="60" x2="616.7" y2="385" stroke="#cc0000" stroke-width="2" stroke-dasharray="6 4" />
<text x="612" y="56" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#cc0000">Assumed capture limit 0.50 mm</text>
<text x="200" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.0</text>
<text x="283.3" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.1</text>
<text x="366.7" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.2</text>
<text x="450" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.3</text>
<text x="533.3" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.4</text>
<text x="616.7" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.5</text>
<text x="700" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0.6</text>
<text x="450" y="424" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Radial error contribution (mm)</text>
</svg>

- **Retention:** $F_{sep} = 6 \times 8 + 20 = 68\ \text{N}$. With a safety factor of 2, the required retention is 136 N. For two friction jaws at $\mu = 0.25$, the clamp force per jaw is $136 / (2 \times 0.25) = 272\ \text{N}$. If retention comes from a spring latch rather than friction jaws, check the latch's holding force in the pull-out direction and the force the changer must overcome to extract the tool.
- **Self-locking check:** a taper holds by friction only if $\tan\alpha \le \mu$. For $\mu = 0.15$ the limit is 8.53° half-angle, and for $\mu = 0.30$ it is 16.70°. Locating cones steeper than these guide without gripping.
- **Natural frequency:** the aluminum arm gives stiffness about 1.03 MN/m and $f_n \approx 41.7\ \text{Hz}$. The steel arm gives about 2.99 MN/m and $f_n \approx 71.0\ \text{Hz}$.
- **Rack geometry:** with $w = 180\ \text{mm}$ and $c = 40\ \text{mm}$, the pitch is 220 mm, and six slots need $L_{rack} = 5 \times 220 + 180 = 1280\ \text{mm}$.
- **Cycle time:** steps of 0.8, 0.6, 0.3, 0.4, 1.2, 0.8, 0.6, 0.3, 0.2 and 0.5 s (approach, slow dock, unlock, retract, travel, approach, slow dock, lock, verify, retract) total 5.70 s. At 40 changes per hour that is 228 s per hour, about 6.3% of the time. Annual insertions are $40 \times 16 \times 250 = 160{,}000$.

**Decision.** The aluminum arm passes on RSS (margin 1.95) but fails the worst-case check (0.516 mm against 0.50 mm), and thermal drift and deflection dominate its budget. A steel arm, or a deeper aluminum section, restores margin. In either case anchor the stand, fit a latch or clamp sized against the separation resistance, add tool-present and ID sensing, and plan wear-part inspection around the 160,000 insertions per year.

### Calculator Script

**Example**

```python
import math

G = 9.81

def tool_weight(mass_kg):
    return mass_kg * G

def cantilever(F, L, E, b, h):
    I = b * h**3 / 12.0
    delta = F * L**3 / (3.0 * E * I)
    sigma = F * L * (h / 2.0) / I
    return delta, sigma

def overturning(w_tool, x_tool, m_stand, x_stand, f_h, h_h, bolt_arm):
    m_ot = w_tool * x_tool + f_h * h_h
    m_rest = m_stand * G * x_stand
    tension = max(m_ot - m_rest, 0.0) / bolt_arm
    return m_ot, m_rest, tension

def thermal_drift(alpha, length_m, d_t):
    return alpha * length_m * d_t

def error_stack(terms_mm):
    rss = math.sqrt(sum(t**2 for t in terms_mm))
    return rss, sum(terms_mm)

def clamp_force_per_jaw(f_sep, sf, mu, jaws=2):
    return sf * f_sep / (mu * jaws)

def self_lock_angle_deg(mu):
    return math.degrees(math.atan(mu))

def natural_freq_hz(k, m):
    return math.sqrt(k / m) / (2.0 * math.pi)

def rack_length(n, pitch, width):
    return (n - 1) * pitch + width

W = tool_weight(15.0)
b = h = 0.040
print(f"Tool weight = {W:.2f} N")

for name, E in (("Aluminum 6061", 69e9), ("Steel", 200e9)):
    d, s = cantilever(W, 0.35, E, b, h)
    print(f"{name}: deflection = {d * 1000:.3f} mm, bending stress = {s / 1e6:.2f} MPa")

m_ot, m_rest, T = overturning(W, 0.15, 25.0, 0.20, 150.0, 0.60, 0.40)
print(f"Overturning = {m_ot:.2f} N*m, restoring = {m_rest:.2f} N*m, anchor tension = {T:.1f} N")
print(f"Static stability ratio (no lateral load) = {m_rest / (W * 0.15):.2f}")

for name, alpha in (("Aluminum", 23.1e-6), ("Steel", 12.0e-6)):
    print(f"{name} drift over 0.50 m, 15 K = {thermal_drift(alpha, 0.5, 15) * 1000:.3f} mm")

common = [0.05, 0.10, 0.05]
al = common + [thermal_drift(23.1e-6, 0.5, 15) * 1000, cantilever(W, 0.35, 69e9, b, h)[0] * 1000]
st = common + [thermal_drift(12.0e-6, 0.5, 15) * 1000, cantilever(W, 0.35, 200e9, b, h)[0] * 1000]
for name, terms in (("Aluminum stand", al), ("Steel stand", st)):
    rss, worst = error_stack(terms)
    print(f"{name}: RSS = {rss:.3f} mm, worst case = {worst:.3f} mm, margin vs 0.50 mm = {0.5 / rss:.2f}")

f_sep = 6 * 8.0 + 20.0
n_jaw = clamp_force_per_jaw(f_sep, 2.0, 0.25)
print(f"Separation resistance = {f_sep:.0f} N, clamp force per jaw = {n_jaw:.0f} N")

for mu in (0.15, 0.30):
    print(f"mu = {mu:.2f}: self-locking half-angle = {self_lock_angle_deg(mu):.2f} deg")

for name, E in (("Aluminum", 69e9), ("Steel", 200e9)):
    d, _ = cantilever(W, 0.35, E, b, h)
    print(f"{name}: stiffness = {W / d / 1e6:.2f} MN/m, f_n = {natural_freq_hz(W / d, 15.0):.1f} Hz")

print(f"Rack length for 6 stations at 220 mm pitch = {rack_length(6, 220, 180)} mm")

steps = [0.8, 0.6, 0.3, 0.4, 1.2, 0.8, 0.6, 0.3, 0.2, 0.5]
t = sum(steps)
print(f"Tool change time = {t:.2f} s, 40 changes/h = {40 * t:.0f} s/h ({100 * 40 * t / 3600:.1f}% of the hour)")
print(f"Insertions per year at 40 changes/h, 16 h/day, 250 days = {40 * 16 * 250}")
```

**Output**

```text
Tool weight = 147.15 N
Aluminum 6061: deflection = 0.143 mm, bending stress = 4.83 MPa
Steel: deflection = 0.049 mm, bending stress = 4.83 MPa
Overturning = 112.07 N*m, restoring = 49.05 N*m, anchor tension = 157.6 N
Static stability ratio (no lateral load) = 2.22
Aluminum drift over 0.50 m, 15 K = 0.173 mm
Steel drift over 0.50 m, 15 K = 0.090 mm
Aluminum stand: RSS = 0.256 mm, worst case = 0.516 mm, margin vs 0.50 mm = 1.95
Steel stand: RSS = 0.160 mm, worst case = 0.339 mm, margin vs 0.50 mm = 3.13
Separation resistance = 68 N, clamp force per jaw = 272 N
mu = 0.15: self-locking half-angle = 8.53 deg
mu = 0.30: self-locking half-angle = 16.70 deg
Aluminum: stiffness = 1.03 MN/m, f_n = 41.7 Hz
Steel: stiffness = 2.99 MN/m, f_n = 71.0 Hz
Rack length for 6 stations at 220 mm pitch = 1280 mm
Tool change time = 5.70 s, 40 changes/h = 228 s/h (6.3% of the hour)
Insertions per year at 40 changes/h, 16 h/day, 250 days = 160000
```

All inputs are illustrative and must be replaced with tool changer datasheet values and measured application data.

### Safety and Standards

Relevant standards and frameworks (confirm editions and applicability for the project):

- **ISO 12100:** general principles of risk assessment and risk reduction.
- **ISO 10218-1 and ISO 10218-2:** safety of industrial robots and robot systems.
- **ISO/TR 20218-1:** safety design for end-effectors, including tool changers and gripping on power loss.
- **ISO 13849-1:** safety-related parts of control systems, relevant to changer-lock and stand interlock signals.
- **ISO 14119:** interlocking devices associated with guards, for stand-area access doors.
- **ISO 14120 and ISO 13857:** guards and safety distances.
- **ISO 13854:** minimum gaps to avoid crushing parts of the human body.
- **ISO 14118:** prevention of unexpected start-up.
- **IEC 60204-1:** electrical equipment of machines.
- **ISO 4414:** pneumatic fluid power safety requirements.
- **ISO 11228-1:** ergonomics of manual lifting and carrying.
- **ISO 9409-1:** robot mechanical interface (flange).
- **IEC 60529:** ingress protection ratings.
- **IEC 60825-1:** laser product safety, for laser-based TCP or presetting units.
- **Hazardous-location rules (ATEX, IECEx):** where explosive atmospheres exist.

Hazards to control:

- **Dropped tool.** The most serious stand-related hazard is unlocking the master without a seated, held tool, or a latch failing. Interlock the unlock command to seated, ID and position checks, and keep the changer lock fail-safe on power and air loss.
- **Unexpected tool release or pickup.** A wrong-tool or half-locked tool can fall or behave unexpectedly. Verify ID and lock state, and use the pull test.
- **Pinch and crush points.** The gap between master plate and tool unit, latches, rotating magazines and drawers create crush hazards. Guard them and respect minimum gaps.
- **Stored energy.** Parked tools with springs or pressurized components should be stored in a safe, vented state. Latch and clamp cylinders need safe pressure-loss behavior.
- **Manual tool swap.** Provide interlocked access, lockout, lift assist and clear procedures. The robot must be in a safe state, with tools secured, before a person enters.
- **Heavy loads and tipping.** Anchor stands, and rate anchors for the highest credible load.
- **Hot or sharp tools.** Parked welding torches, cutters and abrasive tools may remain hot or sharp. Guard them or add cooling time and warnings.
- **Service hazards.** Spray, fumes, lasers, rotating brushes and lithium batteries in docking stations each need their own controls.
- **Collaborative cells.** Parked tools, protruding pins and latches are contact hazards. Evaluate them against the cell risk assessment.

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Master will not couple to a parked tool | Error stack exceeds the capture envelope, angular misalignment, over-constrained nest, debris in the locating bores | Re-teach, check stand deflection and tilt, add float, clean the bores, fit covers |
| Tool binds in the slot or sticks on pick-up | Over-constraint, worn or damaged cones, too much retention | Increase float, replace pins, reduce clamp or detent force |
| Tool drops or lifts during retract | Retention below separation resistance, latch worn, wrong approach direction | Re-size retention, replace the latch, add a positive stop or hook |
| Locked signal never arrives | Misalignment, low lock pressure, dirty changer faces | Check alignment and air pressure, clean the faces |
| Wrong tool picked | Slot mix-up, ID not checked, tag misread | Add keyed slots and ID checks, verify ID after coupling |
| Slot shows occupied when empty (or the reverse) | Fouled sensor, wrong sensor position, EMI | Clean or reposition the sensor, add redundancy, check shielding |
| Position drifts over the shift | Thermal drift, loose anchors, base shifting | Use steel or a stiffer arm, retighten anchors, re-teach or use probe correction |
| Pins or bushings wear quickly | High insertion cycles, side loading, contamination | Use hardened parts, add lead-in, reduce lateral approach, add covers |
| Coupling faces contaminated | Open faces in a dirty area, missing covers | Use covers, caps or air purge, relocate the stand |
| Stand rocks or tips | Missing or loose anchors | Anchor the base and verify anchor torque |
| Tool rings after seating | Low stand stiffness, low natural frequency | Stiffen the arm, shorten it, add damping |
| Service station failure (cleaning, charging, calibration) | Contamination, worn consumables, misaligned docking features | Replace consumables, re-teach, add a local lead-in or float |
| Nuisance trips in the interlock | Sensor chatter, timing mismatch | Add filtering or debounce, correct the sequence timing, verify wiring |

### Commissioning and Maintenance

1. **Mechanical inspection:** verify stand levelness, anchor torque, slot pitch, clearances, covers and guards.
2. **Define frames:** teach the stand frame, load slot offsets from the design, and check them with a dummy tool.
3. **Dry run without tools:** run each approach and retract at reduced speed with the master empty, checking path clearance and lead-in engagement.
4. **Slow-speed trial with each tool:** park and pick each tool, checking seating, latch action, sensor states, ID reads and pull-test behavior.
5. **Verify retention:** measure or estimate the force needed to extract each parked tool and compare it with the separation resistance and the changer's pull-in capability.
6. **Fail-safe tests:** check behavior on loss of air, loss of power, emergency stop and controlled stop, with tools in the slot and in hand.
7. **Alignment verification:** measure the error stack with indicators, probe or vision, and compare with the capture envelope. Record the baseline.
8. **Raise speed in steps** while watching force, noise, sensor stability and cycle time.
9. **Load data and TCP:** confirm per-tool mass, CoG, inertia and TCP after each pick.
10. **Preventive maintenance:** inspect and replace pins, bushings, pads, latches and sensors based on insertion count. Clean coupling faces and stand pockets. Check anchors, covers, air filters, reamers, brushes and consumables on a schedule.
11. **Condition indicators:** trend coupling time, retry counts, approach forces, sensor fault rates, position drift against the baseline and lock-pressure readings.
12. **Records:** keep slot assignments, calibration data, part replacement dates and any modification history.

### Best Practices Summary

**Key Points**

- Treat the stand as the first half of the tool changer's alignment chain. It must deliver the tool inside the capture envelope with margin and hold it still during coupling and decoupling.
- Do not over-constrain a parked tool. Give it controlled float so the changer can pull it into exact alignment.
- Support the tool body or a designated bracket, never the coupling faces, hoses or cables.
- Size retention against separation resistance with a safety factor, while staying well below the changer's pull-in capability.
- Budget the error stack, including thermal drift, deflection, teach error and angular misalignment, and favor stiff, dimensionally stable structures.
- Anchor stands, and size anchors for lateral and collision loads, not only for tool weight.
- Interlock unlock and lock commands to seated, ID, position and lock-state signals, keep locks fail-safe, and track slot state explicitly.
- Protect coupling faces from spatter, dust and coolant, and keep stands out of process zones.
- Use dedicated home slots, keyed slots and ID checks to prevent wrong-tool pickup.
- Define a stand frame, slot offsets and a dummy-tool check so recalibration after service is fast and repeatable.
- Plan wear-part maintenance around the insertion count, and include the stand and its stored-energy and crush hazards in the cell risk assessment.

**Conclusion**

Tool stands, docking stations and parking fixtures are the physical counterpart of the robot tool changer: they decide whether tool changes are fast, repeatable and safe. A good stand starts from the changer's capture envelope and the tool's mass properties, then builds an alignment chain with enough stiffness, thermal stability and compliance to stay inside that envelope. Retention, sensing and interlock logic turn that mechanical chain into a dependable process, while docking services add value without disturbing the park and pick sequence. Careful layout, protection from the environment, clear safety controls and disciplined calibration and maintenance keep the system reliable over hundreds of thousands of cycles.

**Related Topics**

- Robot tool changer selection, capture envelopes and locking mechanisms
- Utility pass-through modules for air, signals and power
- Collision protection and breakaway devices for tools
- Tool identification with RFID and IO-Link
- Payload, center of gravity and inertia verification for tools
- Cell safeguarding, interlocked access and lockout for tool changes
- Welding torch service stations (reamers, spray and wire cutters)
- Automatic finger and jaw changing systems for grippers
- TCP calibration and tool presetting methods
- Mobile manipulator tool parking and docking