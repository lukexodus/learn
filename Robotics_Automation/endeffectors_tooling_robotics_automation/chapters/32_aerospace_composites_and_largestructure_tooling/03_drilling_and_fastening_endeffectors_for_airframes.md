## Drilling and Fastening End-Effectors for Airframes


### Overview

Airframe structures (fuselage barrels, wing boxes, empennage, floor grids, nacelles) are joined mostly by mechanical fasteners: solid rivets, lockbolts, blind fasteners, and threaded pin-and-collar or nut-and-bolt systems. Large transport aircraft use on the order of hundreds of thousands to millions of fasteners [Unverified: varies strongly by aircraft type]. Every fastener needs a precisely located, near-perpendicular hole of controlled diameter, usually a countersink, a fastener of the correct grip length (often sealed), and a correctly formed or torqued closure.

A **drilling and fastening end-effector** integrates some or all of these functions into one head carried by a gantry, a robot, a crawler, or a flexible-track carriage. Typical functions are:

- **Locate and orient**: find the hole position and align the tool axis to the surface normal.
- **Clamp up**: press the stack layers together so chips and burrs cannot enter the interface.
- **Drill and countersink**: cut the hole through dissimilar materials (aluminum, titanium, CFRP) in a single operation.
- **Measure**: verify hole diameter, countersink depth, and stack thickness (grip length).
- **Seal, insert, and close**: apply sealant, insert the fastener, and install the collar, swage, upset the rivet tail, or pull the stem.
- **Record**: write per-hole process data to the quality record.

**Key Points**

- **One-up assembly** means drilling and fastening a stack that is already clamped in its final configuration, without separating it to deburr and reassemble. It saves large amounts of handling but demands burr-free, chip-free drilling, which makes clamp-up and chip extraction central design elements.
- Robots are repeatable but less accurate than machine tools, so airframe drilling cells rely on calibration, external metrology, vision, and on-head normality sensing to close the accuracy gap.
- The material stack drives the process. Titanium needs low speed and heat control, CFRP needs sharp wear-resistant tools and thrust control to avoid delamination, and aluminum is easy but produces long chips.
- Numerical values in this document are typical or illustrative. Actual limits come from the airframer's process specifications and the qualified tooling.

### Process Chain and Terminology

| Term | Meaning |
| --- | --- |
| Stack | The set of layers drilled together (for example skin, sealant layer, frame flange) |
| Faying surface | The contact surface between two layers, often coated with sealant |
| Normality | Perpendicularity of the tool axis to the local surface, expressed as an angular error |
| Clamp-up | Force that presses layers together during drilling and fastening |
| Grip length | The stack thickness a fastener is designed to join, matched to a fastener length |
| Countersink | Conical recess that lets a flush-head fastener sit at or just below the surface |
| Wet installation | Installing a fastener coated with sealant to prevent corrosion and leakage |
| Interference fit | The fastener shank is slightly larger than the hole, which improves fatigue life |
| Pintail / stem | The sacrificial portion of a pull-type fastener that breaks off after installation |

**Typical per-hole sequence**

| Step | Function | Main subsystem |
| --- | --- | --- |
| 1 | Position and vision correction | Robot or gantry, camera, metrology |
| 2 | Normality measurement and correction | Distance sensors, wrist axes |
| 3 | Clamp-up | Pressure foot |
| 4 | Drill and countersink | Spindle, feed axis, cutter |
| 5 | Measure hole and stack | Probes, depth sensors |
| 6 | Select fastener by grip length | Controller, fastener feed |
| 7 | Apply sealant | Dispenser, nozzle |
| 8 | Insert fastener | Insertion unit |
| 9 | Install collar, swage, upset, or torque | Closure tool |
| 10 | Verify and record | Sensors, data logging |

### Fastener Families

| Family | Installation action | Access | Notes |
| --- | --- | --- | --- |
| Solid rivet (protruding or flush head) | Upset the tail with a hammer, squeeze, or electromagnetic force | Two-sided | Aluminum alloy rivets are common. Titanium and other alloys are used in harder structure. |
| Lockbolt (swage type) | Collar swaged onto grooves on the pin | Two-sided | High clamp-up, consistent preload, good fatigue performance |
| Lockbolt (pull type) | Tool pulls the pintail, swages the collar, and breaks the pintail off | Two-sided, collar-side tool | Fast installation, defined breakaway |
| Threaded pin with break-off collar | Collar wrenched to a preset torque, then the drive section shears off | Two-sided, with the pin held by a hex key | Torque-controlled closure |
| Nut and bolt | Nut run to a specified torque | Two-sided | Used where disassembly or high preload is needed |
| Blind fastener | Stem pulled to form a blind-side head, then the stem breaks off | One-sided | Used where the far side is inaccessible, with performance limits relative to lockbolts |

**Fit categories**

- **Clearance fit**: the fastener slides in with a small gap. It is easiest to automate but gives lower fatigue benefit.
- **Interference fit**: the interference is $I = d_{fastener} - d_{hole}$, commonly tens of micrometres [Unverified: fastener and specification specific]. Higher insertion force makes hole size and surface quality more critical.

### Machine Platforms

| Platform | Strengths | Limitations |
| --- | --- | --- |
| Gantry or CNC machine with C-frame | High stiffness and accuracy, inside and outside tools mechanically linked | Limited to the machine envelope, large capital cost |
| Industrial robot on rail or column | Flexible reach, lower cost, reusable | Lower absolute accuracy and stiffness, needs compensation |
| Dual robots (outside and inside) | Two-sided access, coordinated clamp-up and closure | Synchronization and relative-pose accuracy are demanding |
| Flexible-track or crawler carriage | Attaches directly to the structure, so a small machine covers a large surface | Slow repositioning, track attachment, lower payload |
| Parallel-kinematic (hexapod) head | High stiffness and positioning accuracy | Smaller workspace |
| Mobile platform with robot | Flexible factory layout | Needs metrology to re-locate to the structure after each move |

### End-Effector Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="100%" role="img" font-family="sans-serif" font-size="13">
<title>Drilling and fastening head side view (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Drilling and Fastening Head, Side View (svg_diagram)</text>
<rect x="330" y="36" width="100" height="22" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="380" y="51" text-anchor="middle" font-size="11" fill="currentColor">Tool changer</text>
<circle cx="452" cy="47" r="9" fill="none" stroke="currentColor" /><text x="452" y="51" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<rect x="300" y="58" width="160" height="44" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="380" y="84" text-anchor="middle" font-size="11" fill="currentColor">Spindle and Z axis</text>
<circle cx="285" cy="80" r="9" fill="none" stroke="currentColor" /><text x="285" y="84" text-anchor="middle" font-size="11" fill="currentColor">2</text>
<rect x="355" y="102" width="50" height="28" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="380" y1="130" x2="380" y2="256" stroke="currentColor" stroke-width="3" />
<polygon points="376,256 384,256 380,264" fill="currentColor" />
<rect x="336" y="102" width="12" height="66" fill="none" stroke="currentColor" />
<rect x="412" y="102" width="12" height="66" fill="none" stroke="currentColor" />
<polygon points="352,168 408,168 420,250 340,250" fill="currentColor" fill-opacity="0.1" stroke="currentColor" stroke-width="1.5" />
<circle cx="440" cy="186" r="9" fill="none" stroke="currentColor" /><text x="440" y="190" text-anchor="middle" font-size="11" fill="currentColor">4</text>
<rect x="262" y="196" width="36" height="14" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="462" y="196" width="36" height="14" rx="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="298" y1="203" x2="346" y2="203" stroke="currentColor" />
<line x1="462" y1="203" x2="414" y2="203" stroke="currentColor" />
<line x1="280" y1="210" x2="280" y2="250" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="480" y1="210" x2="480" y2="250" stroke="currentColor" stroke-dasharray="4 3" />
<circle cx="280" cy="178" r="9" fill="none" stroke="currentColor" /><text x="280" y="182" text-anchor="middle" font-size="11" fill="currentColor">3</text>
<line x1="343" y1="232" x2="300" y2="232" stroke="currentColor" stroke-width="2" marker-end="url(#arrdf)" />
<circle cx="318" cy="220" r="9" fill="none" stroke="currentColor" /><text x="318" y="224" text-anchor="middle" font-size="11" fill="currentColor">8</text>
<rect x="110" y="108" width="56" height="30" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="138" y="127" text-anchor="middle" font-size="10" fill="currentColor">Camera</text>
<line x1="166" y1="123" x2="300" y2="123" stroke="currentColor" />
<polygon points="122,138 154,138 200,250 76,250" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-dasharray="4 3" />
<circle cx="96" cy="100" r="9" fill="none" stroke="currentColor" /><text x="96" y="104" text-anchor="middle" font-size="11" fill="currentColor">5</text>
<text x="480" y="56" font-size="11" fill="currentColor">Shuttle axis</text>
<rect x="460" y="62" width="200" height="10" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<rect x="540" y="72" width="80" height="64" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="580" y="108" text-anchor="middle" font-size="11" fill="currentColor">Insert/swage</text>
<rect x="570" y="136" width="20" height="44" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="642" cy="100" r="9" fill="none" stroke="currentColor" /><text x="642" y="104" text-anchor="middle" font-size="11" fill="currentColor">6</text>
<path d="M705,36 C660,36 630,50 612,72" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="728" cy="36" r="9" fill="none" stroke="currentColor" /><text x="728" y="40" text-anchor="middle" font-size="11" fill="currentColor">7</text>
<rect x="90" y="250" width="282" height="16" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<rect x="388" y="250" width="272" height="16" fill="currentColor" fill-opacity="0.15" stroke="currentColor" />
<rect x="90" y="266" width="282" height="16" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<rect x="388" y="266" width="272" height="16" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="100" y="262" font-size="11" fill="currentColor">Skin layer</text>
<text x="100" y="278" font-size="11" fill="currentColor">Substructure layer</text>
<circle cx="690" cy="266" r="9" fill="none" stroke="currentColor" /><text x="690" y="270" text-anchor="middle" font-size="11" fill="currentColor">9</text>
<rect x="60" y="284" width="640" height="16" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="100" y="296" font-size="11" fill="currentColor">Support fixture or inside tooling</text>
<text x="40" y="336" font-size="12" fill="currentColor">1 Tool changer and flange</text>
<text x="40" y="356" font-size="12" fill="currentColor">2 Spindle and feed (Z) axis</text>
<text x="40" y="376" font-size="12" fill="currentColor">3 Normality distance sensors</text>
<text x="40" y="396" font-size="12" fill="currentColor">4 Pressure foot (clamp-up)</text>
<text x="40" y="416" font-size="12" fill="currentColor">5 Vision camera</text>
<text x="400" y="336" font-size="12" fill="currentColor">6 Fastener insertion and collar or swage unit</text>
<text x="400" y="356" font-size="12" fill="currentColor">7 Fastener feed tube</text>
<text x="400" y="376" font-size="12" fill="currentColor">8 Chip and dust extraction</text>
<text x="400" y="396" font-size="12" fill="currentColor">9 Workpiece stack</text>
</svg>

#### Subsystems

- **Spindle and feed axis**: a high-speed spindle (often several thousand to over ten thousand rpm for 4 to 8 mm tools) on a servo-driven Z axis. The feed axis gives position-controlled drilling with measured depth, and spindle current and thrust are logged.
- **Pressure foot**: a nose around the drill that clamps the stack, closes interlayer gaps, provides the datum for depth measurement, and carries the vacuum extraction port.
- **Normality sensors**: three or more distance sensors (laser or contact probes) around the foot measure the surface orientation.
- **Vision and metrology**: a camera finds reference holes, fiducials, or edges, and external metrology such as a laser tracker supports global calibration.
- **Fastener insertion and closure unit**: usually on a shuttle axis that swaps in for the drill after the hole is complete, or on a separate head on the opposite side of the structure.
- **Fastener feed**: hopper or cassette, escapement, and blow-feed tubes deliver the right fastener, collar, or washer to the insertion unit.
- **Sealant system**: a metered dispenser applies sealant to the fastener shank, the hole, or the head.
- **Chip and dust extraction**: vacuum through the foot captures titanium chips, aluminum chips, and carbon dust.
- **Coolant or lubricant system**: minimum quantity lubrication (MQL), flood, or air blast, depending on the material and the process specification.
- **Tool changer and tool magazine**: automatic exchange of drills and countersink cutters by hole count or condition.

### Drilling Mechanics and Parameters

#### Material-Driven Process Choices

| Material | Challenges | Typical practice |
| --- | --- | --- |
| Aluminum alloys | Long chips, built-up edge, interlayer burrs | High speed, sharp tools, chip breaking, clamp-up |
| Titanium (for example Ti-6Al-4V) | Low thermal conductivity, heat at the cutting edge, tool wear, fire risk of fine chips | Low surface speed (commonly about 15 to 40 m/min [Unverified]), generous cooling or MQL, peck or controlled feed |
| CFRP | Abrasive fibers, delamination, fiber pull-out, thermal damage to resin | Diamond-coated or diamond-like carbon (DLC) tooling, high speed (commonly about 60 to 150 m/min or more [Unverified]), thrust control at exit |
| Hybrid stack (CFRP over titanium) | Different optimal parameters per layer | Multi-stage drilling with programmed speed and feed changes at the layer interface, or orbital drilling |

#### Basic Relations

Spindle speed from cutting speed $v_c$ (m/min) and drill diameter $D$ (mm):

$$n = \frac{1000\,v_c}{\pi D}$$

Feed rate from feed per revolution $f$ and drilling time for a layer of thickness $t$:

$$v_f = n f, \qquad t_{drill} = \frac{t}{v_f}$$

An approximate drilling torque from the specific cutting force $k_c$ (N/mm²), ignoring the chisel edge contribution:

$$T \approx \frac{k_c\,f\,D^2}{8}$$

Here $T$ comes out in N·mm when $f$ is in mm/rev and $D$ is in mm. The power is $P = T\omega$ with $\omega = 2\pi n/60$.

#### Peck, Continuous, and Orbital Drilling

- **Continuous drilling** with a controlled feed is the fastest approach for aluminum and CFRP.
- **Peck drilling** retracts periodically to clear chips and reduce heat, which is common in titanium at the cost of cycle time.
- **Orbital drilling (helical milling)** rotates the tool about its own axis while its axis orbits around the hole center as it advances. The hole diameter is

$$D_h = d_t + 2e$$

where $d_t$ is the tool diameter and $e$ is the orbit offset (eccentricity). One tool can produce a range of hole sizes, and thrust and heat are lower with better chip evacuation. The cost is a longer cycle and more complex tooling and control.

#### Delamination in CFRP

At drill exit, the uncut laminate beneath the tool acts like a plate pushed outward by thrust. A classical estimate of the critical thrust force for push-out delamination is

$$F_{crit} = \pi\sqrt{\frac{8\,G_{IC}\,E\,h^3}{3\,(1-\nu^2)}}$$

where $G_{IC}$ is the mode-I interlaminar fracture energy, $E$ the laminate modulus, $\nu$ Poisson's ratio, and $h$ the remaining uncut thickness. The cubic dependence on $h$ explains why thrust must drop as the tool approaches the exit. The formula treats the laminate as an isotropic plate, so use it for trends and parameter comparison, not as an exact limit [Inference]. Backing support from the stack below (the substructure layer) or from the clamp-up condition raises the effective exit stiffness.

#### Tools and Wear

- Carbide drills dominate. CFRP work uses diamond coatings or DLC, while titanium uses coatings suited to heat resistance.
- Tool life is tracked in holes drilled per tool. Wear raises thrust, torque, burr height, and delamination risk, so spindle current and thrust trends are common wear indicators.
- Countersinking uses a combined drill-countersink or a separate cutter, with either a mechanical depth stop or position control plus sensor feedback.

### Countersinking and Hole Quality

Flush-head fasteners must sit within tight limits relative to the surface. For a countersink with included angle $\theta$, hole diameter $d_h$, and countersink diameter at the surface $d_{cs}$, the depth is

$$h = \frac{d_{cs} - d_h}{2\tan(\theta/2)}$$

A 100° included angle is common for flush-head aerospace fasteners, though other angles exist for some fastener families [Unverified: fastener specific]. Because $d_{cs}$ changes by $2\tan(\theta/2)\,\delta h$ for a depth error $\delta h$, small depth errors change the countersink diameter by more than twice their value, so depth control must be tight.

**Typical hole quality attributes** (order-of-magnitude, set by the specification):

| Attribute | Typical requirement | Control method |
| --- | --- | --- |
| Hole diameter | Tolerance on the order of 0.02 to 0.05 mm for close-fit holes [Unverified] | Tool condition, spindle runout, in-process gauging |
| Perpendicularity | About 0.5° or better to the surface [Unverified] | Normality sensing and correction |
| Countersink depth | Within a few hundredths of a millimetre [Unverified] | Depth stop or probe feedback |
| Surface finish | Often Ra of 1.6 to 3.2 µm [Unverified] | Tool geometry, speed, cooling |
| Burrs at the interface | None or below a specified height | Clamp-up, sharp tools, chip extraction |
| CFRP damage | No delamination, no thermal damage beyond limits | Thrust control, tool choice, parameter qualification |
| Hole position | Within a fraction of a millimetre of nominal [Unverified] | Metrology, vision, calibration |

### Normality and Pose Accuracy

#### Robot Accuracy

Articulated robots have good repeatability (often on the order of 0.05 to 0.1 mm) but much worse absolute accuracy. Uncompensated errors of several tenths of a millimetre to over a millimetre are common [Unverified: depends on model, payload, and pose]. Accuracy is improved by:

- Kinematic calibration of the robot model (ISO 9283 describes performance criteria and test methods).
- Secondary encoders on the joints, or external measurement of the head pose with a laser tracker or similar system.
- Vision-based correction against reference holes or fiducials on the workpiece.
- Local datum features on the structure, such as pilot holes, that the head probes before drilling.

Stiffness is a second limit. A deflection under force $F$ at the tool center point with stiffness $k$ is

$$\delta = \frac{F}{k}$$

For an illustrative TCP stiffness of 0.5 N/µm, a 100 N lateral force during drill entry would displace the tool by 200 µm (0.2 mm). Real stiffness depends strongly on pose [Unverified]. Clamping the pressure foot onto the surface and starting the cut with a controlled feed reduces the relative motion between tool and surface at the start of the cut, which is a common reason heads include a foot [Inference].

#### Normality Measurement

Three distance sensors at known positions $(x_i, y_i)$ around the tool axis each measure a distance $d_i$ to the surface along the axis direction. Fit the local plane $d = a x + b y + c$. The tilt and its direction are

$$\theta = \arctan\sqrt{a^2 + b^2}, \qquad \phi = \operatorname{atan2}(b, a)$$

The controller rotates the head to remove $\theta$ before clamping. Four or more sensors add redundancy and detect a sensor looking at a surface step or a rivet head instead of the plane.

**Normality limits** matter because a tilted countersink cuts an asymmetric cone, leaving the flush head high on one side and recessed on the other, and a tilted hole puts bending into the fastener.

### Clamp-Up and Pressure Foot

The pressure foot has five jobs:

1. **Close interlayer gaps** so chips and burrs cannot enter the interface.
2. **Provide a depth datum** so countersink depth is referenced to the part surface, not the robot.
3. **Seal for extraction**, so vacuum captures chips and dust at the source.
4. **Add local stiffness** by coupling the head to the surface at the start of the cut [Inference].
5. **Support the exit side** by reducing push-out of the final plies.

Design details:

- **Force actuation**: pneumatic or servo cylinders with force control. Clamp-up force is chosen by qualification, and values from a few hundred newtons to over a thousand are common [Unverified: specification and stack specific].
- **Foot face**: non-marring polymer inserts protect the skin. The face may be flat, contoured to the surface, or mounted on a gimbal or ball joint for curved surfaces.
- **Sensors**: foot contact, force, and stroke confirm that the stack is clamped before drilling.
- **Extraction path**: the vacuum path must avoid clogging and capture titanium chips without letting them slide across a CFRP surface.

### Fastener Selection, Feed, and Insertion

#### Grip Length

The stack thickness is measured through the finished hole (or from depth sensors), including any interlayer sealant or gap. Standard fasteners come in grip-length increments, commonly 1/16 in (1.5875 mm) [Unverified: fastener standard specific]. With $t$ the measured thickness, the grip index is

$$g = \left\lceil \frac{t}{1.5875\ \text{mm}} \right\rceil$$

The final selection must follow the fastener standard's grip range and the engineering drawing, including collar engagement or tail-length requirements.

For solid rivets, a common rule of thumb is a shank length of the grip plus about $1.5D$, where $D$ is the shank diameter. A rivet with $D = 4.7625$ mm (3/16 in) and a grip of 6 mm needs a shank of about $6 + 1.5 \times 4.7625 = 13.14$ mm, rounded to the next available standard length. The upset tail should end up about $1.5D$ in diameter and $0.5D$ in height [Unverified: use the governing specification].

#### Feed Systems

- **Bulk to singulated**: vibratory bowls, cassettes, or tape-and-reel fastener storage deliver singulated fasteners.
- **Blow feed**: compressed air pushes fasteners through tubes to the head. Tube length, bend radius, and fastener shape limit reliability.
- **Multi-lane magazines**: different diameters and lengths are held in separate lanes so the controller can choose the right grip length without a manual change.
- **Identification**: lot traceability and length verification by barcode, vision, or measurement keep the wrong fastener from entering the structure.
- **Collars and washers**: dispensed from separate feeders, often to the closure tool on the opposite side.

#### Insertion

- **Clearance fits**: a simple plunger pushes the fastener in with limited force.
- **Interference fits**: insertion force and displacement are monitored. A rising force curve that exceeds the expected envelope flags a jam or an undersized hole.
- **Wet installation**: sealant is applied to the shank, under the head, or in the hole before insertion. The fastener must be installed within the sealant application life, which creates a hard time limit for the whole sequence.

### Closure and Installation Methods

#### Solid Rivets

- **Hammer and bucking bar**: a percussive tool drives the rivet from one side while a bucking bar supports the other. Automated systems coordinate two tools with synchronized force and stroke.
- **Squeeze riveting**: a C-frame tool squeezes the rivet to form the tail. It gives lower noise and repeatable tail geometry.
- **Electromagnetic riveting (EMR)**: a coil discharge produces a short high-force pulse, which suits large-diameter or hard-alloy rivets [Unverified: application specific].
- **Monitoring**: the tail height or diameter, squeeze force, or stroke is measured and compared to limits.

#### Lockbolts and Collars

- **Swage-type lockbolt**: a swage tool on the collar side crushes the collar into the pin grooves while the opposite side reacts the load.
- **Pull-type lockbolt**: the tool grips the pintail, pulls to preload, swages the collar, and breaks the pintail off. Pull force and stroke are recorded.
- **Break-off collar systems**: an inner key holds the pin by its hex recess, an outer socket runs the collar to a preset torque, and the wrench-off section shears. Torque and angle are monitored.

#### Blind Fasteners

The tool pulls a stem through the fastener body to form the blind head, then the stem breaks at a set load. Force and stroke are monitored. One-sided access makes these suitable where only one side is reachable.

#### Two-Sided Coordination

For fasteners that need access from both sides, an outside head and an inside head must be coordinated.

```mermaid
sequenceDiagram
    participant C as Cell controller
    participant O as Outside head
    participant I as Inside head
    C->>O: Move to fastener location N
    C->>I: Move to fastener location N
    O->>I: Share measured pose from metrology
    I->>O: Confirm aligned and ready
    O->>O: Measure normality and clamp up
    I->>I: Apply counter-clamp or support
    O->>O: Drill and countersink
    O->>O: Measure hole and stack thickness
    O->>C: Report hole data
    C->>O: Select fastener grip length
    O->>O: Apply sealant and insert fastener
    I->>I: Install collar, swage, or buck
    I->>C: Report closure force or torque
    C->>O: Release clamp and index to next location
    C->>I: Release support and index to next location
```

Relative pose accuracy between the two heads is the demanding requirement. Metrology on both sides, or a shared reference to the structure, supports it.

### Sealant Application

Aircraft fastening often uses sealant to prevent corrosion, preserve fuel tight joints, and isolate dissimilar materials (for example aluminum against CFRP, which has galvanic compatibility concerns).

- **Chemistry**: polysulfide and polythioether sealants are common.
- **Application methods**: a metered shot to the fastener, a swab or brush on the hole wall, or a bead under the head. Fillet or cap seals over the installed fastener are a separate step in many programs.
- **Metering**: positive-displacement pumps or cartridge systems control volume. Pressure, temperature, and nozzle condition affect the shot.
- **Time limits**: sealant has an application life (working time), a tack-free time, and a cure time. Controllers track pot-life from mixing to application and block installation after expiry.
- **Housekeeping**: nozzles clog and cure, so purge cycles and scheduled replacement are part of the cycle.
- **Verification**: vision or sensors can check bead presence, and a squeeze-out check after installation shows sealant presence at the fastener.

### Cell Cycle and Process Flow

```mermaid
flowchart TD
    A["Move to nominal hole location"] --> B["Vision and metrology pose correction"]
    B --> C["Measure normality"]
    C --> D{"Normality within tolerance?"}
    D -- "No" --> E["Re-orient head"]
    E --> C
    D -- "Yes" --> F["Clamp up with pressure foot"]
    F --> G["Drill hole: continuous, peck, or orbital"]
    G --> H["Countersink to depth"]
    H --> I["Measure hole and stack thickness"]
    I --> J{"Hole within tolerance?"}
    J -- "No" --> K["Flag hole, log nonconformance, retry or stop"]
    J -- "Yes" --> L["Select fastener by grip length"]
    L --> M["Apply sealant"]
    M --> N["Insert fastener"]
    N --> O["Install collar, swage, upset, or torque"]
    O --> P["Verify force, torque, or flushness"]
    P --> Q{"Installation within limits?"}
    Q -- "No" --> R["Flag for rework"]
    Q -- "Yes" --> S["Release clamp and index to next location"]
    R --> S
```

**Throughput**

With $T_{hole}$ the sum of all per-hole step times and $\eta_u$ the utilization (faults, tool changes, fastener reloads, inspection):

$$N_h = \frac{3600\,\eta_u}{T_{hole}}$$

For example, a 25 s total cycle at $\eta_u = 0.8$ gives $3600 \times 0.8 / 25 = 115.2$ holes per hour. Drilling often takes under half of $T_{hole}$. Indexing, normality correction, sealant, insertion, and closure make up the rest, so reducing non-cutting time is the main throughput lever.

### Calculation Example

**Example**

The calculations below cover four cases for a 6.35 mm hole.

1. **Stack drilling**: 8 mm of CFRP followed by 6 mm of Ti-6Al-4V, with different speeds and feeds per layer, and a torque estimate in titanium using an illustrative specific cutting force of 3500 N/mm².
2. **Countersink depth**: 100° included angle, hole diameter 6.43 mm, countersink diameter 11.20 mm.
3. **Normality**: three sensors on a 40 mm radius at 90°, 210°, and 330°, reading 50.00, 50.60, and 49.80 mm, against an illustrative 0.5° limit.
4. **Grip selection**: a measured stack of 14.37 mm, with grip increments of 1/16 in.

```python
import math
import numpy as np

# 1. Stack drilling (illustrative parameters)
D = 6.35  # mm
stages = [
    ("CFRP", 8.0, 60.0, 0.060),        # name, thickness mm, vc m/min, f mm/rev
    ("Ti-6Al-4V", 6.0, 20.0, 0.040),
]
total = 0.0
for name, t_mm, vc, f in stages:
    n = 1000.0 * vc / (math.pi * D)    # rpm
    vf = n * f                         # mm/min
    t_s = 60.0 * t_mm / vf             # s
    total += t_s
    print(f"{name}: n={n:.1f} rpm, vf={vf:.1f} mm/min, t={t_s:.2f} s")
print(f"drill_time_s {total:.2f}")

kc, f_ti = 3500.0, 0.040               # N/mm^2 (illustrative), mm/rev
n_ti = 1000.0 * 20.0 / (math.pi * D)
T = kc * f_ti * D**2 / 8.0 / 1000.0    # N*m
P = T * 2.0 * math.pi * n_ti / 60.0    # W
print(f"torque_Nm {T:.3f}")
print(f"power_W {P:.1f}")

# 2. Countersink depth
d_hole, d_csk, incl = 6.43, 11.20, 100.0
k = 2.0 * math.tan(math.radians(incl / 2.0))
print(f"csk_depth_mm {(d_csk - d_hole) / k:.3f}")
print(f"dia_change_per_0.05mm_depth {k * 0.05:.3f}")

# 3. Normality from three distance sensors
R = 40.0
ang = np.radians([90.0, 210.0, 330.0])
xy = np.column_stack((R * np.cos(ang), R * np.sin(ang)))
d = np.array([50.00, 50.60, 49.80])    # mm, along the tool axis
a, b, c = np.linalg.solve(np.column_stack((xy, np.ones(3))), d)
tilt = math.degrees(math.atan(math.hypot(a, b)))
az = math.degrees(math.atan2(b, a)) % 360.0
print(f"tilt_deg {tilt:.3f}")
print(f"direction_deg {az:.1f}")
print("PASS" if tilt <= 0.5 else "RE-ORIENT")

# 4. Grip length selection
stack_mm = 14.37
sixteenths = stack_mm / 1.5875
g = math.ceil(sixteenths)
print(f"sixteenths {sixteenths:.3f}")
print(f"grip_index {g}")
print(f"grip_mm {g * 1.5875:.3f}")
```

**Output**

```text
CFRP: n=3007.7 rpm, vf=180.5 mm/min, t=2.66 s
Ti-6Al-4V: n=1002.6 rpm, vf=40.1 mm/min, t=8.98 s
drill_time_s 11.64
torque_Nm 0.706
power_W 74.1
csk_depth_mm 2.001
dia_change_per_0.05mm_depth 0.119
tilt_deg 0.689
direction_deg 196.1
RE-ORIENT
sixteenths 9.052
grip_index 10
grip_mm 15.875
```

The titanium layer takes about three times as long as the thicker CFRP layer because of its lower speed and feed, so most of the 11.64 s drilling time is spent in titanium. A 0.05 mm countersink depth error changes the surface diameter by 0.119 mm. The measured tilt of 0.689° exceeds the illustrative 0.5° limit, so the controller must re-orient the head, with the direction value indicating the azimuth in the sensor frame toward which the measured distance increases. The measured stack falls between 9 and 10 sixteenths of an inch, so the grip index rounds up to 10 (15.875 mm).

### Sensing, Monitoring, and Process Control

| Signal | Sensor | Use |
| --- | --- | --- |
| Spindle current or torque | Drive feedback | Tool wear, breakthrough detection, material interface detection |
| Axial thrust | Load cell or feed-axis force estimate | Delamination control, tool wear, exit detection |
| Vibration or acoustic emission | Accelerometer, AE sensor | Chatter and tool-breakage detection |
| Normality | Distance sensors | Orientation correction before clamping |
| Clamp force and foot stroke | Load cell, encoder | Confirm clamp-up before cutting |
| Countersink depth | Probe or position feedback | Depth control and recording |
| Hole diameter and condition | Gauge, probe, or vision | Diameter tolerance, roundness, finish checks |
| Stack thickness | Depth probe through the hole | Grip length selection |
| Sealant volume or presence | Flow sensor, vision | Sealing quality |
| Insertion force profile | Force sensor on plunger | Detect jams or undersized holes |
| Closure force, torque, or stroke | Tool feedback | Confirm swage, torque, rivet upset, or stem break |
| Installed head height | Laser or vision | Flushness (protrusion or recession) |

**Data and traceability**

- Each hole gets a record linking its location, tool ID, spindle and thrust summaries, measured geometry, fastener lot, sealant batch and application time, closure data, and result.
- Statistical process control watches drift in measured values and triggers tool changes or recalibration.
- Digital data typically feeds a quality system under AS9100-type requirements, with first article inspection per AS9102 where required.

**Offline programming chain**

CAD models with fastener definitions feed offline programming, where hole locations and surface normals are extracted and tool paths planned. Simulation checks reach, collisions, and clearance for the foot and shuttle. The post-processor then emits machine code, and run data returns to the quality record.

### Defects and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Oversize or elliptical hole | Spindle runout, tool wear, lateral deflection, vibration | Check runout, replace the tool, improve foot clamping, reduce feed |
| Hole not normal | Normality sensor error or insufficient correction | Recalibrate sensors, tighten tolerance, add sensors |
| Countersink too deep or shallow | Foot datum error, tool wear, depth stop drift | Recalibrate depth reference, verify foot seating |
| Burrs at the interface | Insufficient clamp-up, dull tool, chip packing | Increase clamp force, replace tool, improve extraction |
| CFRP delamination at exit | Excess thrust at breakthrough, worn tool | Reduce feed near exit, support the exit side, replace the tool |
| CFRP fiber pull-out or fuzz | Dull or unsuitable tool | Use diamond-coated tools, adjust speed |
| Thermal damage | Excess heat, especially in titanium or resin-rich CFRP | Reduce speed, apply cooling, peck, replace the tool |
| Titanium chips scratching the skin | Poor extraction, chips dragged across the surface | Improve vacuum path, adjust the foot, chip breaking |
| Wrong grip length | Stack measurement error, unexpected sealant thickness | Measure through the hole, verify sealant gap allowance |
| Sealant void or missing | Nozzle clog, expired pot-life, wrong volume | Purge, track application life, check pump |
| Fastener jam during insertion | Undersized hole, burr, misalignment, sealant skinning | Check hole size, burr, and time since sealant application |
| Collar not formed or torque fail | Tool wear, wrong collar, misalignment between heads | Verify tools, collar feed, and two-sided alignment |
| Rivet crushed or tail out of limits | Wrong rivet length, force too high or low | Verify grip and length selection, tune force and stroke |
| Missing fastener | Feed fault, sensor miss | Presence sensing, post-install verification |
| Misplaced hole | Calibration drift, vision error | Re-calibrate, add reference features, update metrology |
| Tool breakage | Chip packing, wear, stack hard spot | Torque and thrust limits, wear monitoring |

### Calibration and Maintenance

**Calibration**

- Tool center point (TCP) and tool axis alignment to the foot and sensors.
- Normality sensor zeroing against a reference flat.
- Camera calibration, and camera-to-tool offset.
- Robot kinematic calibration and accuracy verification at working poses.
- Foot force and stroke sensor verification.
- Depth reference verification for countersink on a test plate.
- Test coupons that replicate the production stack, drilled and measured before each shift or tool change.

**Maintenance**

- Replace tools by hole count or by wear signals, and verify spindle runout at set intervals.
- Clean or replace vacuum filters and inspect hoses.
- Purge or replace sealant nozzles on schedule.
- Clean fastener feed tubes and escapements, and check fastener-lot labeling hardware.
- Inspect pressure foot faces, bearings, and force sensors.
- Verify torque and force sensors against reference standards.
- Check all hoses and cables in the umbilical for wear.

### Safety and Standards

- **Robot and cell safety**: ISO 10218-1 and ISO 10218-2 for industrial robot systems, ISO 12100 for machinery risk assessment, ISO 13849-1 for safety-related control functions. ISO/TS 15066 applies where collaborative operation is used.
- **Accuracy testing**: ISO 9283 for robot performance criteria and test methods.
- **Tool changers**: ISO 11593 for automatic end-effector exchange systems.
- **Quality systems**: AS9100 and AS9102 for aerospace quality and first article inspection. Fastener and process requirements come from airframer specifications and the relevant fastener standards (NAS, MS, EN, ISO).
- **Spindle and tool hazards**: guarding, tool-breakage containment, and a defined safe state on loss of power or air.
- **Dust and chips**: carbon fiber dust is hazardous to breathing and electrically conductive, so extraction, filtration, and enclosure protection are standard. Fine titanium chips and dust can ignite, so chip handling and fire controls apply.
- **Confined-space work**: heads or robots working inside a fuselage create crush and pinch hazards and need exclusion or presence detection for people.
- **Noise**: drilling and percussive riveting are loud, and enclosures or hearing protection are typical.
- **Sealant and chemicals**: handling, ventilation, and skin exposure controls apply to sealants and cleaning solvents.

### Applications

- Fuselage barrel and panel assembly (longitudinal and circumferential joints, frames, stringers)
- Wing panel and wing box assembly, including fuel-tight joints
- Empennage, floor grid, and cargo structure
- Nacelle and engine structure
- Repair and rework cells that need precise hole re-drilling and fastener replacement
- Mixed-material joints (CFRP to titanium or aluminum) that need wet installation and galvanic isolation

### Emerging Developments

- **Dual-robot and multi-robot cells** with shared metrology that coordinate inside and outside tooling on large structures. [Inference: maturity varies by program.]
- **In-process hole measurement and closed-loop correction**, where the measured diameter and countersink depth adjust the next hole without stopping the cycle. [Inference]
- **Machine-learning wear and fault detection** using thrust, torque, and vibration signatures. [Inference]
- **Cryogenic or reduced-lubricant drilling** for titanium and hybrid stacks, aimed at less coolant and cleaner parts. [Unverified: production adoption varies]
- **Mobile and crawler robots** that attach to large structures instead of fixed cells. [Inference]
- **Tighter digital thread integration**, where design changes propagate automatically to hole programs and quality records. [Inference]
- **Faster one-sided closure methods** that avoid inside access. [Inference]

**Conclusion**

Drilling and fastening end-effectors turn the most repetitive and hazardous joining work on an airframe into a measured, recorded process. They succeed when four elements work together: accurate positioning and normality (calibration, metrology, vision, and sensors), a clean hole in a mixed material stack (tool choice, clamp-up, and extraction), correct fastener selection and sealing (grip measurement, feed, and pot-life control), and verified closure with traceable data. Because robots trade accuracy and stiffness for flexibility, much of the design effort goes into sensing and compensation, and throughput is usually limited more by non-cutting steps than by the drill itself.

**Related Topics**

- Robot calibration and laser-tracker-based accuracy compensation
- Orbital drilling and helical milling tools
- Drilling of CFRP and titanium stacks: tooling, coatings, and delamination control
- Pressure foot and clamp-up mechanism design
- Fastener feed systems and tool changers
- Sealant dispensing and application-life control
- Electromagnetic and squeeze riveting systems
- Lockbolt and blind fastener installation tooling
- Flexible-track and crawler drilling machines
- Process monitoring, hole inspection, and traceability data
- Robot cell safety and aerospace quality standards