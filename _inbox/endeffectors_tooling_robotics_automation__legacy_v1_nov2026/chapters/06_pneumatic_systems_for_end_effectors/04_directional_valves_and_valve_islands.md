## Directional Valves and Valve Islands


A directional control valve (DCV) routes compressed air between supply, working, and exhaust ports to start, stop, and reverse the motion of pneumatic actuators such as cylinders, grippers, rotary actuators, and vacuum generators. A valve island (also called a valve terminal or valve manifold) groups many such valves on a common manifold with shared supply and exhaust channels, integrated electrical connections, and usually a fieldbus or IO-Link interface. In robotic end-effectors, these components determine response time, tubing complexity, wiring, weight, and failure behavior of the tool.

### Role in End-Effector Design

- **Actuator sequencing:** Valves command grippers, tool extension cylinders, rotary flippers, locking pistons, and vacuum ejectors.
- **Fail-safe behavior:** The valve type and spring or memory configuration decide what each actuator does when power or air is lost.
- **Response time:** Valve switching time, valve-to-actuator tubing volume, and flow capacity set the actuation time of a gripper or cylinder.
- **Cable and tube reduction:** A fieldbus-connected island reduces the number of conductors and tubes crossing the robot wrist.
- **Weight and inertia:** Compact valve blocks mounted on the robot arm or tool add payload, so size, mass, and placement are design trade-offs.

**Key Points**

- Valve selection involves function (port and position count), actuation (solenoid, pilot, manual), flow capacity, response time, and electrical interface.
- Mounting valves close to the actuator shortens tubing, lowers dead volume, and improves response, at the cost of added mass on the robot.
- Behavior varies by manufacturer and model, so confirm ratings and functions against the datasheet.

### Valve Function and Symbol Notation

Valves are designated by a "number of ports / number of positions" code, for example 5/2 (five ports, two positions). Graphic symbols follow ISO 1219-1, and port identification follows ISO 5599-style numbering used in most European catalogs.

| Designation | Common Port Numbers | Meaning |
| --- | --- | --- |
| 1 | Supply (P) | Compressed air input |
| 2, 4 | Working ports (A, B) | Outputs to the actuator |
| 3, 5 | Exhaust ports (R, S) | Exhaust to atmosphere |
| 12, 14 | Pilot ports (Z, Y) | Pilot signal that shifts the spool |

Port numbering conventions differ between regions and manufacturers (letter codes P, A, B, R, S are common in North America and Japan), so check the catalog.

#### Common Valve Functions

| Valve | Ports / Positions | Typical Use |
| --- | --- | --- |
| 2/2 | 2 ports, 2 positions | On/off supply, vacuum blow-off, simple shutoff |
| 3/2 | 3 ports, 2 positions | Single-acting cylinders, vacuum ejectors, pilot signals |
| 4/2 | 4 ports, 2 positions | Double-acting cylinders (less common than 5/2 in modern designs) |
| 5/2 | 5 ports, 2 positions | Double-acting cylinders, grippers, rotary actuators |
| 5/3 | 5 ports, 3 positions | Double-acting cylinders with a mid-position (closed, exhausted, or pressurized center) |
| 3/3 | 3 ports, 3 positions | Special-purpose or spring-centered shutoff |

#### 3/2 Valve Variants

- **Normally closed (NC):** Supply is blocked when the coil is de-energized, and the working port vents. This is the usual choice for single-acting cylinders that should retract on power loss.
- **Normally open (NO):** Supply is connected to the working port when the coil is de-energized.
- **Universal:** Port plumbing is configurable for NC, NO, or diverter use.

#### 5/3 Center Positions

| Center Position | Behavior | Typical Use |
| --- | --- | --- |
| Closed center | All ports blocked | Hold position (with leakage drift), stopping mid-stroke |
| Exhaust center (open center) | Both working ports vented | Free-floating actuator, safe depressurization |
| Pressure center | Both working ports pressurized | Differential-area force balance, rod hold in some designs |

A closed-center valve does not give true position holding in a pneumatic system, because air is compressible and valves leak slightly [Inference: practical drift depends on valve leakage, actuator seals, and load].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="100%" role="img" aria-labelledby="valveSym">
<title id="valveSym">ISO 1219 Symbol of a 5/2 Solenoid-Pilot Spring-Return Valve (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">5/2 Solenoid-Pilot Spring-Return Valve (svg_diagram)</text>
<rect x="190" y="70" width="110" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="300" y="70" width="110" height="90" fill="none" stroke="currentColor" stroke-width="2" />
<text x="245" y="62" text-anchor="middle" font-size="11" fill="currentColor">Position b</text>
<text x="355" y="62" text-anchor="middle" font-size="11" fill="currentColor">Position a</text>
<line x1="210" y1="160" x2="210" y2="75" stroke="currentColor" stroke-width="2" />
<line x1="245" y1="75" x2="245" y2="155" stroke="currentColor" stroke-width="2" />
<line x1="280" y1="75" x2="280" y2="160" stroke="currentColor" stroke-width="2" />
<line x1="320" y1="75" x2="395" y2="155" stroke="currentColor" stroke-width="2" />
<line x1="355" y1="75" x2="355" y2="155" stroke="currentColor" stroke-width="2" />
<line x1="395" y1="75" x2="320" y2="155" stroke="currentColor" stroke-width="2" />
<text x="210" y="178" text-anchor="middle" font-size="11" fill="currentColor">4</text>
<text x="245" y="178" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<text x="280" y="178" text-anchor="middle" font-size="11" fill="currentColor">2</text>
<text x="320" y="178" text-anchor="middle" font-size="11" fill="currentColor">5</text>
<text x="395" y="178" text-anchor="middle" font-size="11" fill="currentColor">3</text>
<path d="M190,115 L175,108 L160,122 L145,108 L130,122 L115,115 L100,115" fill="none" stroke="currentColor" stroke-width="2" />
<text x="130" y="100" text-anchor="middle" font-size="11" fill="currentColor">Return spring</text>
<rect x="410" y="95" width="40" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="410" y1="95" x2="450" y2="135" stroke="currentColor" stroke-width="2" />
<text x="430" y="152" text-anchor="middle" font-size="11" fill="currentColor">Solenoid</text>
<text x="500" y="105" text-anchor="start" font-size="11" fill="currentColor">Pilot stage</text>
<text x="320" y="215" text-anchor="middle" font-size="12" fill="currentColor">Illustrative symbol: exact internal flow paths and port assignments vary by model.</text>
<text x="320" y="235" text-anchor="middle" font-size="12" fill="currentColor">Ports: 1 supply, 2 and 4 working outputs, 3 and 5 exhaust.</text>
<text x="320" y="255" text-anchor="middle" font-size="12" fill="currentColor">Boxes represent switching positions, lines represent flow paths.</text>
<text x="320" y="275" text-anchor="middle" font-size="12" fill="currentColor">Read the symbol in the box currently aligned with the ports.</text>
</svg>

### Actuation and Return Methods

| Method | Mechanism | Notes |
| --- | --- | --- |
| Direct solenoid | Coil armature moves the valve element directly | Simple, works from zero pressure, higher power draw for large flows |
| Solenoid pilot (indirect) | Small pilot valve uses supply or external pilot air to shift a main spool | Lower coil power and larger flow for the same coil size |
| Pneumatic pilot | Air signal at a pilot port shifts the valve | Used where electrical devices are not allowed or in pure pneumatic logic |
| Manual / push-button / lever | Operator-actuated | Used for setup, testing, and manual override |
| Mechanical (roller, plunger) | Cam or part contacts the actuator | Limit-switch style control without electronics |
| Spring return | Spring restores the default position when the actuation is removed | Monostable, defined safe state on power loss |
| Air return (pneumatic spring) | Air pressure returns the spool | Compact, but no return on air loss |
| Double-solenoid / double-pilot (impulse) | Two actuators, one for each position | Bistable: remembers last position after power loss |

**Key Points**

- Monostable (single solenoid with spring) valves return to a defined state on power loss. Bistable (double-solenoid) valves hold their last position, so a power or air failure can leave an actuator in a hazardous or unexpected state.
- Internal pilot supply uses the valve's own supply pressure and typically needs a minimum pressure (often around 1.5 to 3 bar, depending on the model). External pilot supply lets the main valve operate at low or vacuum pressure and is often used with vacuum systems.
- Manual overrides allow commissioning without electrical power. Many are non-locking or locking and may bypass safety logic, so lock them out in production if required.

### Valve Construction Principles

#### Spool Valves

A cylindrical spool slides inside a bore and connects or isolates ports through lands and grooves.

- **Metal-to-metal spool (lapped):** Very small clearance, long life, low friction on small valves, usually needs clean air and low leakage tolerance.
- **Elastomer-sealed spool:** Elastomer seals on the spool or sleeve give low leakage and tolerate unlubricated air with lower cost.
- **Advantages:** Balanced pressure forces across the spool give low actuation force and allow high flow in a compact body, and the same body can implement many functions.

#### Poppet (Seat) Valves

A disc or poppet seals against a seat.

- **Advantages:** Essentially zero leakage when closed, fast switching, tolerance for dirt, and short strokes.
- **Drawbacks:** Pressure acts across the seat, so larger valves need pilot assistance, and multi-position functions are more complex to build.

#### Diaphragm and Membrane Valves

A flexible diaphragm separates the media and the actuator.

- **Typical use:** Compact fast-switching valves for small flows, vacuum control, and dispensing.

#### Slide and Rotary-Plate Valves

A plate slides or rotates against a flat port face. These appear in specialized logic and manual valves.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" width="100%" role="img" aria-labelledby="spoolTitle">
<title id="spoolTitle">Spool Valve Cross-Section (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Spool Valve Cross-Section (svg_diagram)</text>
<rect x="100" y="80" width="440" height="100" fill="#eceff1" stroke="currentColor" stroke-width="2" />
<rect x="110" y="120" width="420" height="20" fill="#ffffff" stroke="currentColor" stroke-width="1" />
<rect x="150" y="105" width="30" height="50" fill="#78909c" stroke="currentColor" stroke-width="2" />
<rect x="260" y="105" width="30" height="50" fill="#78909c" stroke="currentColor" stroke-width="2" />
<rect x="350" y="105" width="30" height="50" fill="#78909c" stroke="currentColor" stroke-width="2" />
<rect x="460" y="105" width="30" height="50" fill="#78909c" stroke="currentColor" stroke-width="2" />
<rect x="180" y="124" width="80" height="12" fill="#b0bec5" stroke="currentColor" stroke-width="1" />
<rect x="290" y="124" width="60" height="12" fill="#b0bec5" stroke="currentColor" stroke-width="1" />
<rect x="380" y="124" width="80" height="12" fill="#b0bec5" stroke="currentColor" stroke-width="1" />
<line x1="165" y1="80" x2="165" y2="60" stroke="currentColor" stroke-width="3" />
<text x="165" y="52" text-anchor="middle" font-size="11" fill="currentColor">Exhaust 5</text>
<line x1="225" y1="80" x2="225" y2="60" stroke="currentColor" stroke-width="3" />
<text x="225" y="52" text-anchor="middle" font-size="11" fill="currentColor">Port 4</text>
<line x1="320" y1="80" x2="320" y2="60" stroke="currentColor" stroke-width="3" />
<text x="320" y="52" text-anchor="middle" font-size="11" fill="currentColor">Supply 1</text>
<line x1="415" y1="80" x2="415" y2="60" stroke="currentColor" stroke-width="3" />
<text x="415" y="52" text-anchor="middle" font-size="11" fill="currentColor">Port 2</text>
<line x1="475" y1="80" x2="475" y2="60" stroke="currentColor" stroke-width="3" />
<text x="475" y="52" text-anchor="middle" font-size="11" fill="currentColor">Exhaust 3</text>
<text x="165" y="200" text-anchor="middle" font-size="11" fill="currentColor">Land</text>
<text x="320" y="200" text-anchor="middle" font-size="11" fill="currentColor">Groove (flow path)</text>
<text x="475" y="200" text-anchor="middle" font-size="11" fill="currentColor">Seal / land</text>
<text x="320" y="232" text-anchor="middle" font-size="12" fill="currentColor">The spool slides left or right to connect supply to port 2 or port 4.</text>
<text x="320" y="252" text-anchor="middle" font-size="12" fill="currentColor">The opposite working port is connected to its exhaust.</text>
<text x="320" y="270" text-anchor="middle" font-size="12" fill="currentColor">Schematic only: real valves have more detailed lands, seals, and pilot ports.</text>
</svg>

### Flow Capacity and Sizing

Valve flow capacity must match the actuator's required flow so that speed and response time are not limited by the valve.

#### Flow Parameters

- **Nominal flow rate $Q_n$:** Manufacturer-stated flow at a specified pressure and pressure drop, usually quoted in L/min of free air (ANR, standard reference atmosphere conditions).
- **Flow factor $K_v$ (metric) and $C_v$ (imperial):** Liters or gallons of water per minute producing a defined pressure drop. A commonly cited relation is $C_v \approx 1.156 \, K_v$ (with $K_v$ in m³/h and $C_v$ in US gal/min).
- **ISO 6358 parameters:** Sonic conductance $C$ and critical pressure ratio $b$.

#### ISO 6358 Flow Model

For upstream absolute pressure $p_1$, downstream absolute pressure $p_2$, and upstream absolute temperature $T_1$, the mass flow follows two regimes.

Choked (sonic) flow, when $p_2/p_1 \le b$:

$$\dot{m} = C \, \rho_0 \, p_1 \sqrt{\frac{T_0}{T_1}}$$

Subsonic flow, when $p_2/p_1 > b$:

$$\dot{m} = C \, \rho_0 \, p_1 \sqrt{\frac{T_0}{T_1}} \sqrt{1 - \left(\frac{p_2/p_1 - b}{1 - b}\right)^2}$$

Here $\rho_0$ and $T_0$ are the reference density and temperature of standard air (ANR conditions). The conductance $C$ is typically given in dm³/(s·bar), and the formulation's units must be handled consistently with the standard and the manufacturer's data.

#### Valve Sizing Procedure

1. Determine the actuator volume and the target stroke time, and compute the mean flow required to fill the pressurized chamber.
2. Compute free-air flow $Q_{free} = v \cdot A \cdot \dfrac{P + P_{atm}}{P_{atm}}$ for linear speed $v$ and piston area $A$.
3. Apply a margin so that the valve does not operate at its flow limit. A factor of 1.3 to 2 is a common rule of thumb, but peak demand, pressure drop, and tubing resistance all matter.
4. Select a valve whose flow at the working pressure and expected pressure drop exceeds the demand.
5. Check tubing and fitting flow capacity, because small-bore tubing or restrictive fittings can dominate flow resistance.
6. Validate by measuring stroke time on the actual tool.

**Example: Valve Flow for a Gripper Cylinder**

A 25 mm bore cylinder must extend at 0.4 m/s at 6 bar gauge:

- Piston area: $A = \pi \cdot 25^2 / 4 = 490.9\ \text{mm}^2 = 4.909 \times 10^{-4}\ \text{m}^2$
- Volumetric flow at operating pressure: $4.909 \times 10^{-4} \times 0.4 \approx 1.96 \times 10^{-4}\ \text{m}^3/\text{s}$, or about 11.8 L/min
- Compression ratio: $(6 + 1.013)/1.013 \approx 6.92$
- Free-air flow: $11.8 \times 6.92 \approx 81.5\ \text{L/min}$
- With a margin factor of 1.5: about 122 L/min, so a valve with nominal flow at or above this value at the working pressure is a reasonable starting point

This calculation treats the pressurized chamber as fed at constant supply pressure. In practice, chamber pressure builds up during the stroke and the valve flow drops as the pressure difference falls, so measured stroke times are usually longer than a simple estimate [Inference: magnitude depends on valve, tubing, and load].

### Response Time

The time from the electrical signal to actuator motion has several parts:

$$t_{total} \approx t_{coil} + t_{valve} + t_{pressure} + t_{motion}$$

- $t_{coil}$: electrical rise time to magnetize the coil.
- $t_{valve}$: mechanical switching time of the valve, typically a few milliseconds to a few tens of milliseconds for small valves (model-dependent).
- $t_{pressure}$: time for pressure to build in the actuator chamber through the valve and tubing.
- $t_{motion}$: piston travel time.

Ways to shorten response time:

- Place the valve as close to the actuator as possible, or mount it directly on the actuator.
- Use short, large-diameter tubing to reduce dead volume.
- Use high-flow valves, quick exhaust valves, or exhaust flow restrictions tuned to the application.
- Use higher supply pressure with a downstream regulator set at the working pressure.

Tubing dead volume also affects vacuum systems. A long tube between a valve and a vacuum cup increases pump-down time and release time.

### Electrical Characteristics of Solenoid Valves

- **Coil voltage:** 24 V DC is standard in industrial automation. Other options include 12 V DC, 48 V DC, and 24, 110, or 230 V AC.
- **Power consumption:** Small pilot solenoids typically use fractions of a watt to a few watts, and direct-acting larger valves use more. Many designs reduce holding power after initial pull-in through electronic economizing circuits.
- **Duty cycle:** Continuous-duty coils are rated for permanent energization, and some designs have limited duty cycles at maximum temperature.
- **Surge suppression:** Coils are inductive, and de-energizing produces a voltage spike. Integrated diodes or varistors in the coil connector protect outputs.
- **Status indicators:** LEDs indicate coil energization, and diagnostics on advanced valve terminals indicate coil faults such as open or short circuits.
- **Manual overrides:** Used for setup and troubleshooting.

**Key Points**

- Match the controller output (sourcing or sinking, current rating) to the coil current, and include the flyback protection recommendation from the datasheet.
- Polarity matters for some DC coils with integrated diode or LED circuitry.
- Environmental ratings, such as IP65 or IP67 (ingress protection), apply to valves in washdown or dusty production cells. Verify the rating for the assembled valve island, including connectors.

### Valve Islands (Valve Terminals and Manifolds)

A valve island is a modular assembly in which valves are mounted on a manifold base that provides common supply and exhaust channels and internal electrical contact to each valve position. It usually has a bus node or an electrical multipin connection that communicates with the controller.

#### Benefits

- Fewer tubes and conductors between controller and tool.
- Compact, modular, and expandable assemblies.
- Shared supply and exhaust reduce plumbing effort.
- Central diagnostics and parameterization through the bus interface.
- Reduced assembly time and wiring mistakes.

#### Typical Island Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="100%" role="img" aria-labelledby="islandTitle">
<title id="islandTitle">Valve Island Architecture (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Valve Island Architecture (svg_diagram)</text>
<rect x="30" y="60" width="110" height="90" fill="#cfd8dc" stroke="currentColor" stroke-width="2" />
<text x="85" y="95" text-anchor="middle" font-size="12" fill="#222">Bus node</text>
<text x="85" y="112" text-anchor="middle" font-size="11" fill="#222">(fieldbus or</text>
<text x="85" y="127" text-anchor="middle" font-size="11" fill="#222">IO-Link)</text>
<rect x="150" y="60" width="70" height="90" fill="#b0bec5" stroke="currentColor" stroke-width="2" />
<text x="185" y="100" text-anchor="middle" font-size="11" fill="#222">Valve 1</text>
<text x="185" y="116" text-anchor="middle" font-size="10" fill="#222">5/2</text>
<rect x="225" y="60" width="70" height="90" fill="#b0bec5" stroke="currentColor" stroke-width="2" />
<text x="260" y="100" text-anchor="middle" font-size="11" fill="#222">Valve 2</text>
<text x="260" y="116" text-anchor="middle" font-size="10" fill="#222">5/3</text>
<rect x="300" y="60" width="70" height="90" fill="#b0bec5" stroke="currentColor" stroke-width="2" />
<text x="335" y="100" text-anchor="middle" font-size="11" fill="#222">Valve 3</text>
<text x="335" y="116" text-anchor="middle" font-size="10" fill="#222">3/2</text>
<rect x="375" y="60" width="70" height="90" fill="#b0bec5" stroke="currentColor" stroke-width="2" />
<text x="410" y="100" text-anchor="middle" font-size="11" fill="#222">Valve 4</text>
<text x="410" y="116" text-anchor="middle" font-size="10" fill="#222">5/2</text>
<rect x="450" y="60" width="70" height="90" fill="#eceff1" stroke="currentColor" stroke-width="2" stroke-dasharray="4" />
<text x="485" y="100" text-anchor="middle" font-size="11" fill="currentColor">Blank /</text>
<text x="485" y="116" text-anchor="middle" font-size="11" fill="currentColor">spare</text>
<rect x="525" y="60" width="110" height="90" fill="#ffcc80" stroke="currentColor" stroke-width="2" />
<text x="580" y="100" text-anchor="middle" font-size="11" fill="#222">End plate</text>
<text x="580" y="116" text-anchor="middle" font-size="10" fill="#222">(exhaust / pilot)</text>
<rect x="150" y="160" width="485" height="20" fill="#90a4ae" stroke="currentColor" stroke-width="1.5" />
<text x="392" y="175" text-anchor="middle" font-size="11" fill="#222">Shared supply channel (P) and exhaust channels (R, S)</text>
<line x1="185" y1="150" x2="185" y2="160" stroke="currentColor" stroke-width="2" />
<line x1="260" y1="150" x2="260" y2="160" stroke="currentColor" stroke-width="2" />
<line x1="335" y1="150" x2="335" y2="160" stroke="currentColor" stroke-width="2" />
<line x1="410" y1="150" x2="410" y2="160" stroke="currentColor" stroke-width="2" />
<line x1="185" y1="60" x2="185" y2="45" stroke="currentColor" stroke-width="3" />
<line x1="260" y1="60" x2="260" y2="45" stroke="currentColor" stroke-width="3" />
<line x1="335" y1="60" x2="335" y2="45" stroke="currentColor" stroke-width="3" />
<line x1="410" y1="60" x2="410" y2="45" stroke="currentColor" stroke-width="3" />
<text x="297" y="42" text-anchor="middle" font-size="11" fill="currentColor">Working ports A and B to actuators</text>
<line x1="85" y1="150" x2="85" y2="210" stroke="currentColor" stroke-width="2" />
<text x="85" y="228" text-anchor="middle" font-size="11" fill="currentColor">Bus cable to PLC / robot controller</text>
<line x1="580" y1="150" x2="580" y2="210" stroke="currentColor" stroke-width="2" />
<text x="580" y="228" text-anchor="middle" font-size="11" fill="currentColor">Supply air in</text>
<text x="350" y="270" text-anchor="middle" font-size="12" fill="currentColor">Internal electrical backplane carries power and data from the bus node to each valve.</text>
<text x="350" y="290" text-anchor="middle" font-size="12" fill="currentColor">Modules can be added or removed within the limits of the manifold system.</text>
<text x="350" y="310" text-anchor="middle" font-size="12" fill="currentColor">Illustrative layout only: actual module order and port positions vary by product line.</text>
</svg>

#### Island Components

| Component | Function |
| --- | --- |
| Valve modules | The directional valves (3/2, 5/2, 5/3, 2x3/2 compact) on manifold bases |
| Manifold bases | Common supply and exhaust channels with per-station working ports |
| Supply and exhaust plates | Add or separate pressure zones and let the island handle multiple pressures or vacuum |
| Pressure regulator plates | Provide a different pressure per zone or per valve |
| Blanking plates / spare stations | Reserve positions for future expansion |
| Electrical interface | Multipin (D-sub), fieldbus node, IO-Link master/device, or Ethernet-based node |
| Digital I/O modules | Input and output expansion to read sensors on the tool |
| End plates | Close the manifold and often carry exhaust silencers and pilot supply connections |
| Sandwich plates | Fit between valve and base for local flow control, pressure regulation, check valves, or blocking |

#### Electrical Interface Options

| Interface | Characteristics | Typical End-Effector Fit |
| --- | --- | --- |
| Multipin (parallel) | One wire per coil via a connector | Simple, low-cost, but high wire count |
| Serial or fieldbus node | PROFINET, EtherNet/IP, EtherCAT, PROFIBUS, DeviceNet, CC-Link, Modbus TCP, and others | Large islands with network integration |
| IO-Link | Point-to-point 3-wire link, cyclic process data, acyclic parameters | Compact valve terminals on robot tools, with diagnostics |
| Robot tool-changer signal pass-through | Pass-through of power and signals across a tool changer | Valve islands on the tool, signals from the robot |

Supported protocols and module options vary by manufacturer, so verify against the product family documentation.

#### Valve Island Placement Options

| Placement | Advantages | Trade-offs |
| --- | --- | --- |
| In the control cabinet | Easy service, no robot payload | Long tubes, slow response, many tubes through dress pack |
| On the robot arm (forearm or wrist housing) | Shorter tubing, fewer cables through the wrist | Adds arm payload, exposed to motion and environment |
| On the end-effector | Shortest tubing, fastest response | Adds tool payload and requires signal pass-through |
| Distributed micro-valves at each actuator | Minimal dead volume, very fast | Larger wiring effort, more components to service |

**Key Points**

- Use compact valve blocks designed for robot mounting where payload is critical, and compare the total mass of valve island plus shorter tubing against a cabinet-mounted option.
- Route supply tubing and cables with bend radii and slack compatible with robot axis motion.
- For tool changers, plan pass-through air ports and electrical contacts for the supply and the bus, so the island can stay on the tool or on the robot side.

### Supply Pressure, Pilot Air, and Exhaust Management

- **Common supply (P):** One channel feeds all valves. A large inlet and generous channel cross-section keep pressure stable when several valves open together.
- **Internal pilot vs external pilot supply:** Internal pilot draws from the main supply. External pilot lets the island work at low pressure, vacuum, or with isolated main supply zones.
- **Pressure zones:** Supply separation plates allow different pressures on the same island, for example 6 bar for a gripper and 2 bar for a delicate tool.
- **Exhaust collection:** Shared exhaust channels need adequately sized silencers or exhaust ports. Restricted exhaust slows actuators and can cause back pressure that disturbs neighboring valves.
- **Vacuum compatibility:** Some valves tolerate vacuum on the working or supply ports and some do not. Confirm vacuum ratings before using a valve for vacuum circuits.
- **Silencers:** Fit exhaust silencers or filters in dusty or noisy environments, and keep them clean to avoid back pressure.

### Control Architecture and Programming

The robot or PLC treats each valve coil as a digital output. A typical control pattern pairs each actuator's valve outputs with its position sensor inputs and includes a timeout.

```mermaid
flowchart LR
    A["Robot / PLC controller"] -->|"Fieldbus or IO-Link"| B["Valve island bus node"]
    B --> C["Valve coil outputs"]
    C --> D["Pneumatic valves"]
    D --> E["Gripper cylinder"]
    D --> F["Tool extension cylinder"]
    D --> G["Rotary actuator"]
    D --> H["Vacuum ejector"]
    E -->|"Position sensors"| I["Digital input module"]
    F -->|"Position sensors"| I
    G -->|"Position sensors"| I
    H -->|"Vacuum switch"| I
    I --> B
    B -->|"Status and diagnostics"| A
```

#### Example: Gripper Valve Control with Interlock

The following IEC 61131-3 Structured Text function block drives a 5/3 closed-center valve for a gripper. It interlocks the two coils so they can never be energized together, and it triggers a fault if the commanded jaw position is not confirmed within a timeout.

```pascal
FUNCTION_BLOCK FB_GripperValve
VAR_INPUT
    CmdOpen    : BOOL;
    CmdClose   : BOOL;
    SensOpen   : BOOL;               // jaw open sensor
    SensClosed : BOOL;               // jaw closed sensor
    Reset      : BOOL;
    TimeoutT   : TIME := T#800MS;
END_VAR
VAR_OUTPUT
    CoilOpen   : BOOL;               // solenoid on 5/3 valve, position "open"
    CoilClose  : BOOL;               // solenoid on 5/3 valve, position "close"
    Fault      : BOOL;
END_VAR
VAR
    tmrOpen    : TON;
    tmrClose   : TON;
END_VAR

// Conflicting commands are treated as no command
IF CmdOpen AND CmdClose THEN
    CoilOpen  := FALSE;
    CoilClose := FALSE;
ELSE
    CoilOpen  := CmdOpen  AND NOT Fault;
    CoilClose := CmdClose AND NOT Fault;
END_IF;

// Timeout supervision
tmrOpen(IN  := CoilOpen  AND NOT SensOpen,   PT := TimeoutT);
tmrClose(IN := CoilClose AND NOT SensClosed, PT := TimeoutT);

IF tmrOpen.Q OR tmrClose.Q THEN
    Fault := TRUE;
END_IF;
IF Reset THEN
    Fault := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

On a closed-center 5/3 valve with both coils off, the gripper is not guaranteed to hold its force indefinitely, because air leaks over time. Whether this is acceptable must be decided in a risk assessment. Controller behavior and bus update timing vary by platform.

#### Example: Valve Terminal Process Data Mapping

A typical bus-connected island exposes output bits for coils and input bits for sensors in a process image. The Python sketch below shows how a robot-side application might pack and unpack these bits. The byte layout is an example only, so consult the device documentation for the real mapping.

```python
# Illustrative process-image mapping for a 4-station, 8-coil valve island
# Output byte 0: bits 0-7 -> Y1..Y8 (valve coils)
# Input  byte 0: bits 0-7 -> S1..S8 (position sensors)

STATION_COILS = {
    "gripper":   {"open": 0, "close": 1},   # 5/2 or 5/3 on station 1
    "extend":    {"ext": 2, "ret": 3},      # 5/2 double solenoid on station 2
    "flip":      {"cw": 4, "ccw": 5},       # rotary actuator on station 3
    "vacuum":    {"on": 6, "blow": 7},      # ejector and blow-off on station 4
}


def set_coil(outputs: int, bit: int, state: bool) -> int:
    """Return an updated output byte with one coil bit set or cleared."""
    if state:
        return outputs | (1 << bit)
    return outputs & ~(1 << bit)


def command_gripper(outputs: int, close: bool) -> int:
    """Drive the gripper station, never energizing both coils together."""
    c = STATION_COILS["gripper"]
    outputs = set_coil(outputs, c["open"], False)
    outputs = set_coil(outputs, c["close"], False)
    outputs = set_coil(outputs, c["close"] if close else c["open"], True)
    return outputs


out = 0
out = command_gripper(out, close=True)
print(f"Output byte: 0b{out:08b}")

# Input interpretation
inputs = 0b00000010                      # example: sensor bit 1 set
closed_sensor = bool(inputs & (1 << 1))
print("Gripper closed sensor:", closed_sensor)
```

**Output**

```text
Output byte: 0b00000010
Gripper closed sensor: True
```

### Diagnostics, Monitoring, and Predictive Maintenance

Modern valve terminals report:

- Coil open-circuit or short-circuit faults.
- Supply voltage under- or over-range.
- Cycle counts per valve, used to schedule preventive replacement.
- Pressure monitoring through integrated pressure sensors on some islands.
- Temperature of the electronics.
- IO-Link event messages and identification data.

[Inference] Cycle counters combined with measured actuator travel times can reveal wear, such as increasing switching time or slow valve response, before a failure occurs. The practicality depends on the platform and data access.

### Selection Guidelines

| Question | Consideration |
| --- | --- |
| Single-acting or double-acting actuators? | 3/2 for single-acting, 5/2 or 5/3 for double-acting |
| Fail-safe state required? | Spring-return monostable valves, or a combination with pilot-operated check valves or mechanical locks |
| Need to stop mid-stroke or float? | 5/3 with the appropriate center position |
| Required flow and stroke time? | Compare valve flow with calculated demand, including tubing and fitting restrictions |
| Supply pressure range? | Check minimum and maximum pressure, and pilot requirements |
| Vacuum or low-pressure use? | Select valves rated for vacuum or use external pilot |
| Electrical interface? | Match the robot or PLC: multipin, fieldbus, IO-Link |
| Number of valves? | Use an island beyond a handful of stations, and plan a few spare positions |
| Space and mass budget? | Compare compact islands with individual valves, especially on the wrist |
| Environment? | IP rating, temperature range, washdown, chemical compatibility, seal materials |
| Air quality? | Match to the valve's required ISO 8573-1 class and lubrication rules |

### Installation, Commissioning, and Maintenance

- Flush supply lines before connecting the valve island to remove debris.
- Mount islands rigidly or on vibration-isolating mounts, and fit strain relief on tubes and cables.
- Tighten the tie rods, sealing plates, and fasteners to the manufacturer's torque values so that internal gaskets seal without distortion.
- Label ports, valve stations, and coils, and keep a map between station numbers, PLC addresses, and actuators.
- Verify valve functions using the manual overrides before connecting the controller.
- Check for leaks at connections and between modules with leak-detection spray or sound monitoring.
- Replace silencers when clogged, and drain and service the upstream filter.
- If the valves were initially run with lubricated air, keep lubrication consistent, because oil can wash out the original factory grease. Follow the datasheet [Behavior varies by valve family].
- Keep spare valve modules and sealing kits for critical stations.

### Common Failure Modes and Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| Valve does not shift | No coil voltage, burned-out coil, insufficient pilot pressure, stuck spool | Check voltage and coil resistance, verify pilot pressure, inspect for contamination |
| Slow actuator motion | Valve undersized, restricted exhaust, long or narrow tubing, clogged silencer | Check flow rating, clean silencers, shorten or enlarge tubing |
| Actuator moves in the wrong direction | Swapped working ports or wiring | Check tubing, port labels, and coil mapping |
| Both coils energized unexpectedly | Programming error or output short | Add interlock logic, check wiring and outputs |
| Cylinder drifts after valve closes | Closed-center leakage or actuator leakage | Add pilot-operated check valves or a mechanical lock |
| Air leakage between stations | Damaged gaskets, loose tie rods, wrong sealing plate | Retorque, replace seals, verify station assembly |
| Valve overheating | Continuous duty beyond rating, high ambient temperature, wrong voltage | Use low-power or economized coils, improve cooling, check supply voltage |
| Intermittent valve switching | Loose connector, bus communication errors, electrical noise | Reseat connectors, check shielding and grounding, review bus diagnostics |
| Crosstalk between actuators | Supply pressure sag or exhaust back pressure | Enlarge supply and exhaust paths, add local buffer volumes, separate pressure zones |
| Valve sticks after long idle | Dried lubricant, contamination | Cycle the valve, filter the air, follow the manufacturer's service guidance |

### Safety Considerations

- **Stored energy:** Compressed air stays in manifolds, tubes, and actuators after isolation. Install a lockable shutoff and exhaust (dump) valve upstream, and verify zero pressure before service.
- **Safe state on loss of power or air:** Choose valve types and actuators so the tool goes to a defined safe state. A dropped payload, an unexpected gripper opening, or an unintended tool extension may create a hazard.
- **Safety functions:** For safety-rated pneumatic control, use valves and monitoring architectures appropriate for the required performance level under ISO 13849-1, such as dual-channel redundant valves with position monitoring. Standard valve terminals alone are not safety-rated unless the manufacturer states so.
- **Unexpected start-up:** Provide a controlled pressure build-up (soft-start) valve to avoid sudden actuator motion when air is restored.
- **Manual overrides:** These can bypass control logic. Control access during production.
- **Collaborative use:** Limit forces and speeds, and apply risk assessment per ISO 10218 and ISO/TS 15066.
- **Noise and exhaust:** Fit silencers and direct exhaust away from sensitive areas.

### Relevant Standards

- ISO 1219-1 and ISO 1219-2: graphic symbols and circuit diagrams for fluid power
- ISO 5599-1 and ISO 5599-2: interface dimensions for pneumatic directional control valves
- ISO 15407-1 and ISO 15407-2: mounting interface dimensions for compact valve terminals (valve island interfaces)
- ISO 6358: flow rate characteristics of pneumatic components
- ISO 4414: general rules and safety requirements for pneumatic fluid power systems
- ISO 8573-1: compressed air purity classes
- ISO 13849-1: safety-related parts of control systems
- IEC 61131-3: PLC programming languages
- IEC 61131-9: IO-Link single-drop digital communication interface
- ISO 10218 and ISO/TS 15066: robot and collaborative robot safety

**Conclusion**

Directional valves and valve islands are the control layer between a robot controller and the pneumatic actuators of an end-effector. Choosing the correct function (3/2, 5/2, 5/3), actuation and return method, flow capacity, and electrical interface determines speed, fail-safe behavior, and diagnostic capability. Valve islands consolidate plumbing and wiring through shared supply, shared exhaust, and bus communication, but they add mass and require attention to pressure zoning, exhaust management, and pass-through across tool changers. Sound results depend on sizing for flow and response time, mounting valves close to the actuators when speed matters, defining safe states on power or air loss, and commissioning with verified leak-tightness and sensor feedback.

**Related Topics**

- Flow control, quick exhaust, and pilot-operated check valves
- Vacuum generators, ejectors, and vacuum valve circuits
- Air preparation units, pressure regulators, and proportional pressure control
- Proportional and servo-pneumatic valves
- Fieldbus and IO-Link integration for robot tooling
- Tool changer pneumatic and electrical pass-through
- Safety-rated pneumatic circuits and dump valves
- Pneumatic grippers and gripper control logic
- Tubing, fittings, and dress-pack routing for robot tools
- Compressed-air energy efficiency and leak management
- Predictive maintenance for pneumatic components