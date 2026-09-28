## Photoelectric Sensors


### Overview

Photoelectric sensors detect the presence, absence, or distance of objects by emitting a light beam (typically infrared, red, or laser) and monitoring changes in the beam caused by an object interrupting, reflecting, or attenuating it. Unlike the IR proximity sensors covered previously (which focus on reflective distance/intensity sensing from a single sensor unit), photoelectric sensors encompass a broader family of industrial sensing configurations, including through-beam and multi-unit arrangements, that are foundational to industrial automation object detection.

### Core Sensing Configurations

**Through-Beam (Opposed) Sensors**

A separate emitter and receiver are mounted facing each other on opposite sides of the sensing area; an object is detected when it physically interrupts (blocks) the beam path between them.

`(svg_diagram)` — Through-beam sensor configuration:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 140">
<title>Through-Beam Photoelectric Sensor (svg_diagram)</title>
<rect x="20" y="50" width="25" height="40" fill="#555" />
<text x="10" y="105" font-size="9" fill="#333">Emitter</text>
<line x1="45" y1="70" x2="355" y2="70" stroke="#b5651d" stroke-width="2" stroke-dasharray="6,3" />
<rect x="355" y="50" width="25" height="40" fill="#555" />
<text x="345" y="105" font-size="9" fill="#333">Receiver</text>
<rect x="180" y="30" width="15" height="80" fill="#999" />
<text x="165" y="20" font-size="9" fill="#333">Target interrupts beam</text>
</svg>

**Key Points**

- Provides the longest sensing range of any photoelectric configuration (often tens of meters) and the highest reliability/immunity to target color, surface finish, and reflectivity, since detection depends only on beam interruption rather than reflection quality.
- Requires mounting and aligning two separate units on opposite sides of the sensing area, which increases installation complexity and cost, and is impractical where physical access to both sides of the target path is unavailable.
- Standard choice for reliable long-range detection in conveyor systems, safety light curtains (using multiple parallel through-beam pairs), and applications where target optical properties are highly variable or unpredictable.

**Retroreflective Sensors**

The emitter and receiver are housed together in a single unit; light is bounced back to the receiver via a dedicated retroreflector (corner-cube prism or reflective tape) mounted on the opposite side of the sensing area.

**Key Points**

- Simplifies installation to a single sensor unit (plus a passive, low-cost reflector) compared to through-beam's two active units, while retaining relatively long sensing range, though somewhat shorter than a true through-beam configuration.
- Polarization filtering is commonly incorporated to prevent false triggering from shiny/reflective targets (which could otherwise reflect the beam directly back to the receiver, mimicking the dedicated retroreflector's signature); polarized retroreflective sensors use crossed polarizing filters that only pass light returned via the specific depolarizing structure of a corner-cube retroreflector.
- Common in conveyor object detection, packaging line presence sensing, and general-purpose industrial object detection where two-sided access exists but only one side is convenient for active electronics mounting.

**Diffuse (Direct Reflective) Sensors**

The emitter and receiver are housed together, and detection relies on light reflecting directly off the target's own surface back to the receiver, requiring no separate reflector or opposing unit.

**Key Points**

- Simplest installation (single unit, no reflector or opposing sensor required) but sensing range and reliability are strongly dependent on target surface reflectivity, color, and angle, analogous to the reflectivity-dependence limitation discussed for reflective intensity-based IR sensors.
- Background suppression variants use triangulation principles (similar to triangulation-based IR ranging) to reject reflections from background objects beyond a defined sensing window, improving reliability when the target must be distinguished from a fixed background surface behind it.
- Widely used for general-purpose object presence detection on conveyors and in machine automation where only single-side access is available and moderate range/reliability is acceptable.

```mermaid
flowchart TD
    A[Photoelectric Sensing Requirement] --> B{Access to both sides of target path?}
    B -->|Yes, longest range needed| C[Through-Beam]
    B -->|Yes, single-unit preferred| D[Retroreflective]
    B -->|No, single-side access only| E[Diffuse]
    E --> F{Background object behind target?}
    F -->|Yes| G[Diffuse with Background Suppression]
    F -->|No| H[Standard Diffuse]
```

### Light Source Technologies

**Key Points**

- LED-based sources (infrared or visible red) are the most common and cost-effective, suitable for the majority of industrial presence-detection applications at moderate range.
- Laser-based photoelectric sensors provide a much more tightly collimated beam, enabling small-spot detection of tiny or precisely positioned targets and longer effective range than LED-based diffuse sensors, at higher cost and with additional laser safety classification considerations (eye safety class ratings) that must be observed during system design and installation.
- Modulated (pulsed) emission with synchronous detection, as with IR proximity sensors, provides ambient light immunity across all photoelectric configurations, allowing reliable operation under varying factory floor lighting conditions.

### Output and Interface Characteristics

**Key Points**

- Standard industrial photoelectric sensors provide discrete digital (switched) outputs (NPN/PNP transistor, relay, or solid-state relay) indicating object present/absent, following the same NO/NC and sinking/sourcing output conventions common across inductive, capacitive, and photoelectric sensor families.
- Analog output variants (particularly diffuse sensors with distance-measurement capability, effectively converging with the triangulation IR ranging principle) provide a continuous voltage or current output proportional to measured distance rather than a simple binary switch.
- Response time (maximum switching frequency) is an important specification for high-speed part-counting or sorting applications on fast-moving conveyor lines, analogous to the switching frequency specification for inductive sensors.

### Comparison to Other Proximity Technologies

**Key Points**

- Compared to inductive and capacitive proximity sensors, photoelectric sensors generally achieve substantially longer sensing range (particularly through-beam configurations, reaching tens of meters) since detection relies on a directed light beam rather than a localized electromagnetic or capacitive field.
- Unlike inductive sensors (metal-only) and similar in breadth to capacitive sensors, photoelectric sensors can detect virtually any material that sufficiently blocks or reflects light, though highly transparent or very dark/light-absorbing targets can be problematic depending on configuration—an important selection consideration distinct from capacitive sensing's dielectric-based material sensitivity.
- Photoelectric sensors are generally more susceptible to performance degradation from environmental contamination (dust, condensation, or films accumulating on the lens) than inductive sensors, since any material coating the optical window can attenuate the light path.

### Application Context in Robotics & Automation

**Example**

A palletizing automation cell uses through-beam photoelectric sensors mounted across the width of an incoming conveyor to detect and count boxes regardless of box color or surface finish, ensuring reliable counting for downstream robotic pick planning. At the robotic pick station itself, a diffuse photoelectric sensor with background suppression is mounted on the gripper to confirm that a box is correctly positioned for pickup without triggering falsely on the conveyor belt surface behind it, illustrating how different photoelectric configurations are matched to the specific access and reliability requirements of different points in the same automation line.

**Key Points**

- Standard applications: conveyor object counting and presence detection, safety light curtains (arrays of through-beam sensors providing a protective detection zone around hazardous machinery), robotic pick-station part-presence confirmation, and packaging/labeling line registration mark detection.
- Safety light curtains represent a specialized, safety-rated application of through-beam photoelectric principles, typically governed by specific functional safety standards given their role in personnel protection around industrial machinery and robotic work cells.
- [Inference] Configuration selection (through-beam, retroreflective, or diffuse) in a given automation application is generally driven primarily by physical access constraints (whether both sides of the sensing area are reachable) combined with the required sensing range and target material variability, though specific installation and cost constraints can also influence the choice.

**Related Topics**

- Infrared Proximity Sensors
- Ultrasonic Ranging Sensors
- Capacitive Proximity Sensors
- Safety Light Curtains and Functional Safety Standards
- Laser Safety Classifications
- PLC Digital I/O and Sensor Interfacing
- Conveyor Automation and Part Counting Systems