## Pneumatic Cylinders and Rotary Actuators


Pneumatic cylinders convert the energy of compressed air into linear force and stroke. Pneumatic rotary actuators convert it into limited-angle (part-turn) torque, or continuous rotation in the case of air motors. They are among the most common prime movers in end-effectors and tooling because they are light, fast, inexpensive, simple to control, and inherently compliant. The same device can move a gripper jaw, extend a tool, flip a part, or lock a tool changer.

### Role in End-Effector Design

In robotic end-effectors, pneumatic linear and rotary actuators typically perform these functions:

- **Gripping:** Piston-driven parallel, angular, and three-finger grippers use a cylinder internally and convert piston force into jaw force through wedge, lever, or scissor mechanisms.
- **Tool extension and retraction:** A short-stroke cylinder moves a vacuum cup, probe, dispenser, or fastener driver along the tool axis.
- **Compliance and collision protection:** A pressure-regulated cylinder or air-spring floating unit gives a controllable contact force.
- **Part reorientation:** A rotary actuator on the wrist or tool flips, turns over, or indexes a part by 90° or 180°.
- **Locking and clamping:** Piston-driven locking mechanisms hold tool changers, clamp workpieces, and stop or eject parts.
- **Continuous rotation:** Air motors drive deburring spindles, nutrunners, and polishing heads.

**Key Points**

- Pneumatic actuators produce force or torque in proportion to supply pressure and piston or vane area.
- Air is compressible, so speed control, intermediate positioning, and stiffness need deliberate design.
- Valve placement, tubing length, flow controls, and cushioning matter as much as actuator size.
- Behavior varies by manufacturer, model, air quality, temperature, and installation, so always confirm against the datasheet.

### Operating Principle and Governing Equations

A pneumatic actuator is a pressure vessel with a moving boundary. Gauge pressure $P$ acts on an effective area $A$ and produces a force $F = P \cdot A$, reduced by friction and seal losses.

#### Cylinder Force

For a piston of bore diameter $D$ and rod diameter $d$:

$$A_p = \frac{\pi D^2}{4}, \qquad A_r = \frac{\pi d^2}{4}$$



$$F_{ext} = P \cdot A_p \cdot \eta$$



$$F_{ret} = P \cdot (A_p - A_r) \cdot \eta$$

Here $\eta$ is the mechanical efficiency (friction, seals), commonly in the range 0.7 to 0.95 depending on bore, seal type, and lubrication. The retract force is lower because the rod occupies part of the piston area on the rod side.

For a **single-acting spring-return cylinder**, subtract the spring force from the available force on the powered stroke:

$$F_{net} = P \cdot A_p \cdot \eta - F_{spring}(x)$$

For a **vertical load**, the required force includes weight and acceleration:

$$F_{required} = m(g + a) + F_{friction}$$

#### Air Consumption

The free-air (atmospheric-condition) volume per cycle, ignoring dead volume in tubing and valves, is:

$$V_{free} = \left[A_p \cdot s + (A_p - A_r) \cdot s\right] \cdot \frac{P + P_{atm}}{P_{atm}}$$

where $s$ is the stroke and $P_{atm} \approx 1.013$ bar.

#### Speed and Flow

Mean piston speed relates to the flow delivered to the pressurized chamber:

$$v \approx \frac{Q}{A}$$

where $Q$ is the actual volumetric flow at operating pressure. Valve and tubing flow capacity is commonly rated by flow coefficient ($K_v$ or $C_v$) or by the ISO 6358 parameters, sonic conductance $C$ and critical pressure ratio $b$. Typical standard cylinder speeds fall roughly between 0.1 and 1 m/s without special measures. The achievable range depends on the cylinder, cushioning, and load.

#### Kinetic Energy

$$E_k = \frac{1}{2} m v^2$$

The end-of-stroke kinetic energy must not exceed the rated cushioning or bumper energy capacity.

#### Buckling of Long Rods

A slender rod in compression can buckle before the cylinder reaches its pressure-limited force:

$$F_k = \frac{\pi^2 E I}{L_k^2}, \qquad I = \frac{\pi d^4}{64}$$

where $E$ is the rod's elastic modulus, $I$ the area moment of inertia, and $L_k$ the effective buckling length, which depends on the mounting and guidance. Apply a generous safety factor and consult manufacturer rod-load charts, which also account for mounting style.

#### Pneumatic Stiffness

A trapped volume of air acts as a spring. For an approximately adiabatic, closed, leak-free chamber:

$$k \approx \frac{\gamma \, P_{abs} \, A^2}{V}, \qquad \gamma \approx 1.4$$

Real stiffness is lower because of leakage, valve dynamics, and temperature effects. This compliance is useful for gentle part contact. It is also why a plain pneumatic cylinder cannot hold an intermediate position against varying loads without servo-pneumatic control.

**Example**

A 32 mm bore, 12 mm rod, 50 stroke cylinder at 6 bar (gauge) with $\eta = 0.85$:

- $A_p = \pi \cdot 32^2 / 4 = 804.2\ \text{mm}^2$
- $A_r = \pi \cdot 12^2 / 4 = 113.1\ \text{mm}^2$, so the annulus area is $691.1\ \text{mm}^2$
- Theoretical extend force: $0.6\ \text{N/mm}^2 \times 804.2\ \text{mm}^2 \approx 482.5\ \text{N}$, or about 410 N with $\eta = 0.85$
- Theoretical retract force: $0.6 \times 691.1 \approx 414.7\ \text{N}$, or about 352 N with $\eta = 0.85$
- Compression ratio: $(6 + 1.013)/1.013 \approx 6.92$
- Free air per cycle: $(40.2 + 34.6)\ \text{cm}^3 \times 6.92 \approx 0.518\ \text{L}$
- At 60 cycles/min: about 31 L/min of free air, before tubing and valve dead volume
- Indicative flow for 0.5 m/s: $804.2 \times 10^{-6}\ \text{m}^2 \times 0.5\ \text{m/s} \times 6.92 \approx 2.78\ \text{L/s}$, about 167 L/min of free air, as a conservative upper estimate before valve and tubing sizing

### Pneumatic Cylinder Types

| Type | Description | Typical End-Effector Use |
| --- | --- | --- |
| Single-acting, spring return | Air drives one stroke and a spring returns the piston | Simple clamps, fail-safe retract, part ejectors |
| Single-acting, spring extend | Spring extends the piston and air retracts it | Fail-safe hold, spring-loaded tool tip |
| Double-acting | Air drives both strokes through two ports | Most grippers, tool extension, general motion |
| Compact / short-stroke | Short body with a large bore relative to stroke | Space-limited tools, clamping, pressing |
| Round-body mini (ISO 6432 style) | Small stainless or aluminum round tube, bores from about 8 to 25 mm | Small grippers, light pushers |
| Profile / tie-rod (ISO 15552 style) | Standardized dimensions, bores from about 32 mm upward | Heavy tooling, long strokes, press units |
| Guided / twin-rod | Cylinder plus integrated guide rods or bearings | Tools with side loads or moments |
| Rodless (magnetic or slotted band) | Carriage moves along the barrel without a protruding rod | Long strokes in compact length, linear axes |
| Slide unit | Cylinder combined with a precision linear guide | Pick-and-place axes, precise tool positioning |
| Stopper / pin cylinder | Small cylinder with a blocking or locating pin | Part location, fixture pins, tool changer locks |
| Diaphragm cylinder | Flexible diaphragm replaces the sliding piston seal | Short stroke, low friction, clamping |
| Bellows / air spring | Fabric-reinforced rubber bellows that expand under pressure | Compliance units, lifting, soft contact |
| Tandem / multi-position | Two pistons in series, or back-to-back, for added force or three or four stable positions | Compact force boost, stepped positions |
| Rod-lock / clamping | Mechanical rod brake that engages when air is lost | Holding position on air loss |
| Impact cylinder | Large-bore, fast-acting design with stored-energy stroke | Riveting, punching, forming |

### Cylinder Construction

The following subsections describe the main components.

- **Barrel (tube):** Typically anodized aluminum alloy or stainless steel, with a smooth bore for seal life.
- **End caps:** Hold the ports and cushioning sleeves, and carry the rod bearing and rod seal on the rod end.
- **Piston:** Carries the piston seals and wear rings. Magnetic-sensing versions embed a permanent magnet ring.
- **Seals:** Polyurethane, NBR (nitrile), or FKM materials, chosen for temperature, fluid compatibility, and cleanliness. Always verify temperature limits and chemical compatibility in the datasheet.
- **Piston rod:** Hard-chrome-plated steel or stainless steel, with threaded or specialty end fittings.
- **Rod bearing and wiper:** Guide the rod and exclude contaminants. These wear first under side load.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="100%" role="img" aria-labelledby="cylTitle">
<title id="cylTitle">Double-Acting Pneumatic Cylinder (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Double-Acting Pneumatic Cylinder (svg_diagram)</text>
<text x="110" y="46" text-anchor="middle" font-size="11" fill="currentColor">Port A (cap end)</text>
<line x1="110" y1="52" x2="110" y2="70" stroke="currentColor" stroke-width="3" />
<text x="510" y="46" text-anchor="middle" font-size="11" fill="currentColor">Port B (rod end)</text>
<line x1="510" y1="52" x2="510" y2="70" stroke="currentColor" stroke-width="3" />
<rect x="120" y="80" width="380" height="90" fill="#eceff1" stroke="currentColor" stroke-width="2" />
<rect x="100" y="70" width="20" height="110" fill="#90a4ae" stroke="currentColor" stroke-width="2" />
<rect x="500" y="70" width="20" height="110" fill="#90a4ae" stroke="currentColor" stroke-width="2" />
<rect x="280" y="84" width="24" height="82" fill="#78909c" stroke="currentColor" stroke-width="2" />
<rect x="286" y="88" width="6" height="74" fill="#ff9800" />
<rect x="304" y="117" width="300" height="16" fill="#b0bec5" stroke="currentColor" stroke-width="2" />
<text x="200" y="105" text-anchor="middle" font-size="11" fill="#222">Cap-end chamber</text>
<text x="200" y="150" text-anchor="middle" font-size="11" fill="#222">A = πD²/4</text>
<text x="400" y="105" text-anchor="middle" font-size="11" fill="#222">Rod-end chamber</text>
<text x="400" y="154" text-anchor="middle" font-size="11" fill="#222">A − A_rod</text>
<line x1="289" y1="77" x2="289" y2="88" stroke="#ff9800" stroke-width="2" />
<text x="289" y="72" text-anchor="middle" font-size="11" fill="currentColor">Magnet</text>
<line x1="570" y1="117" x2="570" y2="104" stroke="currentColor" stroke-width="1" />
<text x="570" y="100" text-anchor="middle" font-size="11" fill="currentColor">Piston rod</text>
<line x1="606" y1="125" x2="634" y2="125" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="620" y="115" text-anchor="middle" font-size="12" fill="currentColor">F</text>
<line x1="110" y1="180" x2="110" y2="188" stroke="currentColor" stroke-width="1" />
<text x="110" y="201" text-anchor="middle" font-size="11" fill="currentColor">Rear end cap</text>
<line x1="200" y1="170" x2="200" y2="188" stroke="currentColor" stroke-width="1" />
<text x="200" y="201" text-anchor="middle" font-size="11" fill="currentColor">Barrel</text>
<line x1="292" y1="166" x2="292" y2="188" stroke="currentColor" stroke-width="1" />
<text x="292" y="201" text-anchor="middle" font-size="11" fill="currentColor">Piston + seals</text>
<line x1="510" y1="180" x2="510" y2="188" stroke="currentColor" stroke-width="1" />
<text x="510" y="201" text-anchor="middle" font-size="11" fill="currentColor">Rod-end cap + bearing</text>
<text x="320" y="232" text-anchor="middle" font-size="12" fill="currentColor">Pressurize Port A and vent Port B: rod extends.</text>
<text x="320" y="250" text-anchor="middle" font-size="12" fill="currentColor">Pressurize Port B and vent Port A: rod retracts.</text>
</svg>

### Cushioning, Speed Control, and End-of-Stroke Behavior

Without control, a loaded piston reaches the end cap at high speed and produces impact, noise, and vibration. These effects can loosen fasteners, damage grippers, and shake sensors.

- **Elastic bumpers:** Rubber or polyurethane rings absorb limited energy. They are common on small cylinders and cheap to implement.
- **Adjustable pneumatic cushioning:** A cushion plunger traps air near the end of stroke, which must escape through an adjustable needle valve. This gives a tuned deceleration over the cushion length.
- **External shock absorbers:** Hydraulic or progressive-rate absorbers handle larger kinetic energy at the end of stroke.
- **Meter-out flow control:** A one-way flow control valve fitted so that it throttles exhaust air gives stable, controlled speed and reduces stick-slip, because the exhausting chamber stays pressurized and resists the load.
- **Quick exhaust valves:** Vent the cylinder chamber directly to atmosphere to raise extension speed, at the cost of reduced control.
- **Soft-start / pressure ramp valves:** Increase pressure gradually to limit the initial piston acceleration.

**Key Points**

- Meter-out is generally preferred for double-acting cylinders. Meter-in is sometimes used for single-acting or light vertical loads.
- Cushioning has a rated energy limit, so check $E_k = \tfrac{1}{2}mv^2$ against the datasheet.
- Over-tight cushion adjustment can cause the piston to bounce or stall before the end of stroke.

### Mounting, Alignment, and Load Handling

| Mounting Style | Characteristics |
| --- | --- |
| Foot mount | Rigid, handles lateral loads poorly without guides |
| Front / rear flange | Rigid, good for pushing along the axis |
| Rear clevis / eye | Allows swinging in one plane, good for angular motion |
| Trunnion (center or end) | Allows pivoting, suited to swinging loads |
| Through-bolt / threaded body | Compact, common on mini and compact cylinders |

Alignment and loading practices:

- Pneumatic cylinders are designed for axial force. Side loads and bending moments on the rod accelerate rod-bearing and seal wear.
- Use **guided cylinders** or external linear guides when the tool carries a moment load, such as an offset gripper.
- Use **floating joints** (rod couplers) to compensate for small misalignments between the rod and a guided load.
- Use **non-rotating or anti-rotation rods** when a tool must not twist.
- Keep tubing and cable dress packs from tugging on the rod or tool.

### Position Sensing and Feedback

- **Reed and Hall-effect magnetic sensors** mount in slots on the barrel and detect the piston magnet. They give discrete end-position signals.
- **Inductive proximity or micro-switches** detect rod or tool position when magnetic sensing is not available.
- **Analog position sensors** (magnetostrictive, potentiometric, or encoder-based) enable closed-loop control.
- **Servo-pneumatic positioning** combines a proportional valve with a displacement sensor. It can hold intermediate positions with accuracy on the order of a fraction of a millimeter in favorable setups [Inference]. Achievable accuracy depends strongly on friction, load, valve dynamics, and control tuning.
- **Pressure sensors** can monitor grip force indirectly in force-controlled applications.

### Pneumatic Rotary Actuators

A rotary actuator converts linear piston or vane motion into a limited rotation angle, typically from tens of degrees up to 360° or more depending on design. Torque is proportional to pressure and the effective area or lever arm.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="100%" role="img" aria-labelledby="rpTitle">
<title id="rpTitle">Rack-and-Pinion Rotary Actuator (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Rack-and-Pinion Rotary Actuator (svg_diagram)</text>
<text x="110" y="46" text-anchor="middle" font-size="11" fill="currentColor">Port A</text>
<line x1="70" y1="52" x2="70" y2="70" stroke="currentColor" stroke-width="3" />
<text x="320" y="46" text-anchor="middle" font-size="11" fill="currentColor">Port B</text>
<line x1="320" y1="52" x2="320" y2="70" stroke="currentColor" stroke-width="3" />
<rect x="60" y="70" width="520" height="120" fill="#eceff1" stroke="currentColor" stroke-width="2" />
<rect x="80" y="80" width="40" height="100" fill="#78909c" stroke="currentColor" stroke-width="2" />
<rect x="520" y="80" width="40" height="100" fill="#78909c" stroke="currentColor" stroke-width="2" />
<rect x="120" y="90" width="280" height="15" fill="#b0bec5" stroke="currentColor" stroke-width="2" />
<rect x="240" y="165" width="280" height="15" fill="#b0bec5" stroke="currentColor" stroke-width="2" />
<circle cx="320" cy="135" r="30" fill="#ffcc80" stroke="currentColor" stroke-width="2" />
<text x="320" y="139" text-anchor="middle" font-size="11" fill="#222">Pinion</text>
<text x="100" y="134" text-anchor="middle" font-size="10" fill="#fff">Piston</text>
<text x="540" y="134" text-anchor="middle" font-size="10" fill="#fff">Piston</text>
<text x="160" y="101" text-anchor="middle" font-size="10" fill="#222">Rack 1</text>
<text x="480" y="176" text-anchor="middle" font-size="10" fill="#222">Rack 2</text>
<text x="400" y="84" text-anchor="middle" font-size="11" fill="#222">Center chamber (port B)</text>
<line x1="70" y1="190" x2="70" y2="198" stroke="currentColor" stroke-width="1" />
<text x="60" y="212" text-anchor="start" font-size="11" fill="currentColor">Outer chambers (port A)</text>
<text x="320" y="236" text-anchor="middle" font-size="12" fill="currentColor">Port A pressurized: pistons move inward, pinion rotates clockwise as drawn.</text>
<text x="320" y="252" text-anchor="middle" font-size="12" fill="currentColor">Port B pressurized: pistons move outward, pinion rotates counter-clockwise.</text>
</svg>

#### Rotary Actuator Types

| Type | Typical Rotation | Torque Characteristic | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Rack-and-pinion | 90°, 180°, 360° or more, often with adjustable end stops | Near-constant over the stroke | High torque for size, rugged, good end-stop repeatability | Backlash in the gear mesh, higher mass |
| Vane (single vane) | Up to roughly 270° to 300° | Near-constant | Compact, light, smooth motion | Lower torque per size, sealing leakage, vane seal wear |
| Vane (double vane) | Roughly 90° to 100° | Near-constant, about double single-vane torque | Higher torque in a compact body | Limited angle, sealing complexity |
| Scotch yoke | Typically 90° | Varies with angle, highest near the ends | High breakaway torque, common for valve operation | Non-uniform torque, bulky |
| Helical-spline (screw) | Design-dependent | Design-dependent | Compact linear-to-rotary conversion | Backlash and friction depend on design |
| Air motor (vane, piston, gear, turbine) | Continuous | Torque falls with speed, stall torque is highest | High speed, light weight, no electrical hazard | Not a positioning actuator, needs lubrication or filtering, noisy |

Specific rotation ranges, torque characteristics, and backlash vary by manufacturer and model.

#### Torque Equations

For a **double-rack, rack-and-pinion** actuator with piston area $A_p$ per piston, pinion pitch radius $r_p$, and efficiency $\eta$:

$$T = 2 \, P \, A_p \, r_p \, \eta$$

A single-rack design omits the factor of 2. The required piston stroke for a rotation $\theta$ (in radians) is:

$$s = r_p \, \theta$$

For a **single-vane** actuator with vane width $b$, outer radius $R$, and shaft radius $r$:

$$T = P \cdot \frac{b\,(R^2 - r^2)}{2} \cdot \eta$$

This follows from integrating the pressure force $P \, b \, dr$ times the lever arm $r$ over the vane radius.

#### Inertia and Kinetic Energy

The payload's moment of inertia about the rotation axis governs how quickly it can accelerate and how much energy must be absorbed at the end stop:

$$J_{total} = J_{cm} + m d^2 \quad \text{(parallel axis theorem)}$$



$$J_{plate} = \frac{1}{12} m (a^2 + b^2) \quad \text{(rectangular plate, axis through its center and normal to its face)}$$



$$E_k = \frac{1}{2} J \omega^2$$

For a load with a horizontal axis, the gravity torque is $T_g = m g L \sin\theta$, where $L$ is the distance from the axis to the center of mass.

**Example: Rack-and-Pinion Torque**

A double-rack actuator with 20 mm bore pistons, 8 mm pinion pitch radius, 6 bar supply, and $\eta = 0.85$:

- $A_p = \pi \cdot 20^2 / 4 = 314.2\ \text{mm}^2 = 3.142 \times 10^{-4}\ \text{m}^2$
- Force per piston: $6 \times 10^5\ \text{Pa} \times 3.142 \times 10^{-4}\ \text{m}^2 \approx 188.5\ \text{N}$
- $T = 2 \times 188.5\ \text{N} \times 0.008\ \text{m} \times 0.85 \approx 2.56\ \text{N·m}$
- Piston stroke for 90°: $s = 8\ \text{mm} \times \pi/2 \approx 12.6\ \text{mm}$

**Example: Single-Vane Torque**

A single-vane actuator with $b = 20\ \text{mm}$, $R = 25\ \text{mm}$, $r = 8\ \text{mm}$, $P = 0.6\ \text{MPa}$, and $\eta = 0.8$:

- $b(R^2 - r^2)/2 = 20 \times (625 - 64)/2 = 5610\ \text{mm}^3 = 5.61 \times 10^{-6}\ \text{m}^3$
- $T = 0.6 \times 10^6 \times 5.61 \times 10^{-6} \times 0.8 \approx 2.69\ \text{N·m}$

**Example: Sizing for a Payload Flip**

A gripper and part with $J = 0.012\ \text{kg·m}^2$ must rotate 90° ($\pi/2\ \text{rad}$) in 0.5 s. Assume a symmetric triangular velocity profile (accelerate for half the time, decelerate for half) as a first-pass estimate:

- Peak angular velocity: $\omega_{max} = 2\theta / t = 2 \times 1.571 / 0.5 \approx 6.28\ \text{rad/s}$
- Angular acceleration: $\alpha = \omega_{max} / (t/2) \approx 25.1\ \text{rad/s}^2$
- Required torque: $J\alpha \approx 0.012 \times 25.1 \approx 0.30\ \text{N·m}$
- Peak kinetic energy: $\tfrac{1}{2} J \omega_{max}^2 \approx 0.237\ \text{J}$

Because real pneumatic actuators accelerate under roughly constant pressure and are not velocity-profiled, practical sizing applies a safety factor. A commonly used rule of thumb is two to three times the dynamic torque, plus any friction and gravity torque. Then verify the peak kinetic energy against the actuator's rated end-of-stroke energy, and select the actuator using the manufacturer's torque and energy charts.

#### Bearing Loads and Mounting

- The output shaft has rated radial load, axial load, and moment capacity. A long or offset tool can exceed the moment rating even when torque is acceptable.
- Mount a rotary actuator on a stiff, flat surface. Support heavy tools with a separate bearing where possible.
- For rotation beyond the actuator's range or for continuous rotation of an air-fed tool, use a **rotary union** (swivel joint) to carry the air through the rotating interface. For limited-angle motion, flexible tubing with a safe bend radius and enough slack is often sufficient.

#### Sensing

Rotary actuators offer magnetic sensors, proximity switches, or integrated angle sensing (potentiometer or encoder) for end-position and intermediate-position feedback. Mid-position stops are available on some models through multi-position mechanisms.

### Pneumatic Circuit Elements

The following components commonly drive and condition a pneumatic cylinder or rotary actuator:

- **Directional control valves:** A 5/2 valve (five ports, two positions) drives a double-acting cylinder. A 3/2 valve drives a single-acting cylinder. A 5/3 valve adds a third center position that can be closed, exhausted, or pressurized. Graphic symbols follow ISO 1219-1.
- **Air preparation (FRL):** Filter, regulator, and optionally lubricator. The filter removes particles and condensate, the regulator sets working pressure, and the lubricator (if used) adds oil mist. Many modern components are designed for non-lubricated operation. Once oil has been used, the system generally has to keep using it, so follow the component datasheets.
- **Flow control valves:** Adjust actuator speed by throttling the exhaust or supply air.
- **Pilot-operated check valves:** Lock the air in a cylinder chamber to hold position when pilot pressure is lost. Holding is not perfect because of leakage.
- **Quick exhaust valves:** Vent the chamber near the actuator to raise speed.
- **Valve islands and fieldbus modules:** Group valves on a manifold and connect to the controller over fieldbus or IO-Link. On a robot, mounting valves near the tool shortens tubing and reduces response time.
- **Tubing and fittings:** Polyurethane or nylon tubing with push-in fittings is typical. Keep lines short and the inside diameter generous to limit pressure drop and dead volume.
- **Air quality:** Compressed air purity classes are defined in ISO 8573-1. Follow the actuator manufacturer's recommended class for particles, water, and oil.

**Key Points**

- Fail-safe behavior should be chosen deliberately. Spring-return valves, spring-hold grippers, and rod locks define what happens on power or air loss.
- A double-solenoid (memory) valve keeps its last position when de-energized, which may or may not be desirable for the application.
- Installation and wiring practices differ by platform, so consult the valve and controller documentation.

### Selection and Sizing Workflow

```mermaid
flowchart TD
    A["Define task: force or torque, stroke or angle, cycle time"] --> B{"Motion type?"}
    B -->|"Linear"| C["Compute required force including load ratio"]
    B -->|"Part-turn"| D["Compute torque and payload inertia"]
    C --> E["Select standard bore from F = P x A x load ratio"]
    D --> F["Select actuator size and check torque and energy ratings"]
    E --> G["Check buckling, side load, stroke"]
    F --> H["Check bearing loads and kinetic energy"]
    G --> I["Size valve, tubing, and flow controls"]
    H --> I
    I --> J{"Cushion energy OK?"}
    J -->|"No"| K["Add shock absorber, reduce speed, or upsize"]
    K --> I
    J -->|"Yes"| L["Select sensors, mounting, and air preparation"]
    L --> M["Validate with prototype and safety review"]
```

A typical cylinder sizing procedure:

1. Determine the load: weight, friction, external forces, orientation, and required acceleration.
2. Choose a working pressure. Design at a regulated pressure somewhat below supply pressure so that pressure drops do not starve the actuator.
3. Apply a load ratio. A common rule of thumb is about 0.7 for static or low-speed loads, about 0.5 for dynamic loads, and lower for high-speed or shock-prone cases. Confirm against the manufacturer's recommendations.
4. Compute the minimum bore: $D_{min} = \sqrt{\dfrac{4 F_{req}}{\pi P \cdot \text{load ratio}}}$, then round up to a standard bore.
5. Check stroke, buckling, side loads, and guidance.
6. Size the valve and tubing for the required flow, and set speed with flow controls.
7. Check cushioning energy and add external absorbers if needed.
8. Select mounting style, sensors, seals, and materials for the environment.

### Control Logic Example

The IEC 61131-3 Structured Text function block below controls a double-acting cylinder with a double-solenoid 5/2 valve and two end-position sensors. It interlocks the two solenoids so they are never energized together, and it faults on a motion timeout.

```pascal
FUNCTION_BLOCK FB_Cylinder
VAR_INPUT
    Extend   : BOOL;               // TRUE = command extend, FALSE = command retract
    SensExt  : BOOL;               // magnetic sensor at extended end
    SensRet  : BOOL;               // magnetic sensor at retracted end
    Reset    : BOOL;               // fault reset
    TimeoutT : TIME := T#1500MS;   // allowed travel time
END_VAR
VAR_OUTPUT
    ValveExt : BOOL;               // solenoid Y1 (extend)
    ValveRet : BOOL;               // solenoid Y2 (retract)
    InExt    : BOOL;
    InRet    : BOOL;
    Fault    : BOOL;
END_VAR
VAR
    tmr : TON;
END_VAR

// Travel timeout: command active but target sensor not reached
tmr(IN := NOT Fault AND ((Extend AND NOT SensExt) OR (NOT Extend AND NOT SensRet)),
    PT := TimeoutT);

IF tmr.Q THEN
    Fault := TRUE;
END_IF;
IF Reset THEN
    Fault := FALSE;
END_IF;

// Mutually exclusive solenoid outputs; both off on fault
IF Fault THEN
    ValveExt := FALSE;
    ValveRet := FALSE;
ELSE
    ValveExt := Extend;
    ValveRet := NOT Extend;
END_IF;

InExt := SensExt AND NOT SensRet;
InRet := SensRet AND NOT SensExt;
END_FUNCTION_BLOCK
```

Behavior varies by PLC platform and valve type. With a double-solenoid valve, de-energizing both coils does not necessarily return the cylinder to a safe position, so a risk assessment must decide whether a spring-return valve is more appropriate.

### Sizing Calculator

```python
import math

# Common metric bore sizes (mm); availability varies by manufacturer and series
STANDARD_BORES_MM = [8, 10, 12, 16, 20, 25, 32, 40, 50, 63, 80, 100, 125, 160, 200]
P_ATM_BAR = 1.01325


def cylinder_force(bore_mm, rod_mm, pressure_bar, efficiency=0.85):
    """Return (extend_force_N, retract_force_N)."""
    p = pressure_bar * 1e5
    a_ext = math.pi * (bore_mm / 1000) ** 2 / 4
    a_ann = a_ext - math.pi * (rod_mm / 1000) ** 2 / 4
    return p * a_ext * efficiency, p * a_ann * efficiency


def select_bore(required_force_n, pressure_bar, load_ratio):
    """Return (minimum_bore_mm, selected_standard_bore_mm)."""
    f_theoretical = required_force_n / load_ratio
    d_min_mm = math.sqrt(4 * f_theoretical / (math.pi * pressure_bar * 1e5)) * 1000
    for d in STANDARD_BORES_MM:
        if d >= d_min_mm:
            return d_min_mm, d
    raise ValueError("Required force exceeds listed bore sizes")


def air_per_cycle_l(bore_mm, rod_mm, stroke_mm, pressure_bar):
    """Free-air consumption per extend/retract cycle (liters), no dead volume."""
    a_ext = math.pi * bore_mm ** 2 / 4              # mm^2
    a_ann = a_ext - math.pi * rod_mm ** 2 / 4       # mm^2
    volume_l = (a_ext + a_ann) * stroke_mm / 1e6    # mm^3 -> L
    return volume_l * (pressure_bar + P_ATM_BAR) / P_ATM_BAR


f_ext, f_ret = cylinder_force(32, 12, 6)
print(f"Extend: {f_ext:.1f} N, Retract: {f_ret:.1f} N")

d_min, d_std = select_bore(150, 5, 0.5)
print(f"Minimum bore: {d_min:.1f} mm -> standard bore {d_std} mm")

per_cycle = air_per_cycle_l(32, 12, 50, 6)
print(f"Air per cycle: {per_cycle:.3f} L, at 60 cycles/min: {per_cycle * 60:.1f} L/min")
```

**Output**

```text
Extend: 410.2 N, Retract: 352.5 N
Minimum bore: 27.6 mm -> standard bore 32 mm
Air per cycle: 0.518 L, at 60 cycles/min: 31.1 L/min
```

The calculator does not model tubing and valve dead volume, pressure drop, temperature, or acceleration, so treat its results as first-pass estimates and verify with manufacturer data.

### End-Effector Application Patterns

- **Pick-and-place tool:** A rodless or guided slide cylinder gives Z-axis travel, a rotary actuator flips the part, and a vacuum or piston gripper holds it. The sequence is lower, grip, raise, rotate, release.
- **Compliant contact tool:** A pressure-regulated floating cylinder gives constant contact force for sanding, deburring, or insertion. The pressure setting defines the force over a stroke.
- **Tool changer lock:** A piston drives the locking balls or cams. Spring or mechanical locking holds the tool when air is lost.
- **Part ejector or stopper:** A small single-acting cylinder pushes or blocks parts at the tool or fixture.
- **Turnover unit:** A 180° rotary actuator flips a part so both sides can be processed or inspected.
- **Air-driven spindle:** An air motor powers a grinding, deburring, or polishing head, usually with a pneumatic compliance unit for constant tool pressure.

### Pneumatic vs Electric Actuation

| Aspect | Pneumatic | Electric |
| --- | --- | --- |
| Force or torque control | Pressure-based, simple but coarse | Current-based, precise |
| Position control | End stops or servo-pneumatic add-ons | Native servo positioning |
| Speed | Fast on short strokes | Controlled over full range |
| Compliance | Inherent | Requires added control or mechanisms |
| Cost and weight | Low to moderate | Higher, depends on motor and drive |
| Energy efficiency | Lower, compressed air is costly | Higher, power drawn on demand |
| Infrastructure | Needs air supply and conditioning | Needs power and drives |

Choose by application. Pneumatics suits simple, fast, cost-sensitive two-position tasks, and electric suits precise, programmable motion.

### Installation, Commissioning, and Maintenance

- Flush supply lines before connecting actuators to remove debris.
- Set pressure with the regulator, then tune speed and cushioning from slow to fast.
- Verify end-position sensors with the cylinder at both ends, and adjust sensor mounting for margin.
- Fit tubing with strain relief and a bend radius suited to robot motion, and inspect it regularly because dress-pack flexing is a common failure point.
- Drain filters, replace elements on schedule, and monitor air quality.
- Inspect rod surfaces, wipers, and bearings, and replace seals at recommended intervals or when leakage appears.
- Keep lubrication practices consistent with the component datasheet.

### Common Failure Modes and Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| Slow or no motion | Low pressure, restricted flow control, blocked valve, tubing kink | Check regulator, flow controls, valve operation, and tubing |
| Jerky motion at low speed | Stick-slip from friction or incorrect throttling | Use meter-out control, check lubrication and seal condition |
| Hard impact at end of stroke | Cushion over-open, excess speed or mass | Adjust cushioning, reduce speed, add shock absorber |
| Piston stops before end | Cushion over-tight, low pressure, binding | Open cushion adjustment, verify pressure and alignment |
| Air leakage at rod | Worn rod seal, scored rod, side-load damage | Replace seals and rod, correct alignment or add guidance |
| Drift under load | Valve or piston leakage, no holding device | Add pilot-operated check valves or a rod lock, replace seals |
| Sensor not switching | Sensor misaligned, wrong magnet, weak signal | Reposition sensor, confirm magnetic piston, check wiring |
| Rotary actuator misses angle | Backlash, stop screw loose, inertia overshoot | Re-tighten and set stops, reduce speed, add external damping |
| Contaminated or wet air symptoms | Filter or dryer failure | Service air preparation, drain condensate |

### Safety Considerations

- **Stored energy:** Compressed air remains in lines and actuators after the supply is shut off. Provide a lockable exhaust (dump) valve and a means to verify zero pressure before maintenance.
- **Pinch and crush hazards:** Grippers and cylinders can generate large forces at small clearances. Apply guarding, force limiting, and risk assessment per ISO 10218 and, for collaborative use, ISO/TS 15066.
- **Loss of air:** Define the safe state for each actuator, such as spring return, spring-hold, or a locking device, and verify that dropping a payload is acceptable or prevented.
- **Whip hazard:** A tube or fitting that fails under pressure can whip. Use proper fittings and restraints.
- **Noise:** Fit silencers on exhaust ports.
- **Standards:** Follow ISO 4414 for general pneumatic fluid power safety requirements and the machine-specific safety standards that apply.

### Relevant Standards

- ISO 15552: dimensions and mounting for pneumatic cylinders with detachable mountings (profile and tie-rod types)
- ISO 6432: single-rod round-body cylinders
- ISO 21287: compact cylinders
- ISO 1219-1: graphic symbols for fluid power
- ISO 4414: general rules and safety requirements for pneumatic systems
- ISO 6358: flow-rate characteristics of pneumatic components
- ISO 8573-1: compressed air purity classes
- ISO 10218 and ISO/TS 15066: robot and collaborative robot safety

**Conclusion**

Pneumatic cylinders and rotary actuators give end-effectors a compact, fast, and cost-effective source of linear and part-turn motion. Selecting them well means working through force or torque with a sensible load ratio, stroke or angle, air consumption, speed and flow, end-of-stroke energy, side loads, bearing ratings, and the fail-safe state. Pairing the actuator with correctly sized valves, flow controls, cushioning, and sensing, and with clean, regulated air, produces repeatable and safe behavior. Where precise position or force control is required, servo-pneumatic or electric alternatives may be more suitable.

**Related Topics**

- Pneumatic grippers: parallel, angular, and three-finger designs
- Vacuum generators, ejectors, and suction cups
- Pneumatic valves, manifolds, and fieldbus valve islands
- Air preparation units and compressed air quality
- Servo-pneumatic positioning and proportional valves
- Pneumatic artificial muscles and soft pneumatic actuators
- Compliance devices and collision sensors
- Tool changers and pneumatic locking mechanisms
- Shock absorbers and end-position damping
- Air motors and pneumatic spindles
- Pneumatic vs electric gripper selection
- Energy efficiency in compressed-air systems