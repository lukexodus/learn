## Valve Types and Manifold Design


### Scope and Context

Pneumatic valves control the direction, pressure, and flow of compressed air to the actuators on an end-effector. A **manifold** is a common base or housing that groups several valves, supplies them from shared pressure and exhaust channels, and routes their outputs to ports or to tubing. Together they form the tool's control layer between the supply air and the working elements.

Typical tooling functions served by valves and manifolds:

- **Gripper open/close** (double-acting cylinders, spring-return or double-acting grippers).
- **Vacuum generation and release** (ejector supply, blow-off pulse, vacuum switching between zones).
- **Tool changer locking** and utility passage (lock/unlock and sensing air).
- **Air-driven tools** (start/stop, speed or torque regulation).
- **Blow-off, cooling, purge, and air-seal lines.**
- **Pressure control** for force-sensitive processes (contact force in sanding, grip force on delicate parts).

On a robot, the valve location is a major design decision:

- **Valves on the tool or wrist** shorten the tube between valve and actuator, cutting volume and response time and reducing the number of hoses in the dress pack. They add mass and inertia at the flange, and the valves see the robot's vibration and accelerations.
- **Valves in a cabinet or on the arm base** keep the wrist light but lengthen the actuator tubing, which slows response and increases air consumption per cycle through dead volume.

A common compromise is a compact manifold on the forearm or tool with a single large supply hose, a single exhaust path, and a bus or IO-Link connection.

Values here (flow ratings, response times, pressure ranges, and coefficients) are indicative design starting points. Behavior varies with manufacturer, supply conditions, tubing, and installation. Confirm against the datasheet and measure on the real tool.

---

### Fundamental Concepts

#### Valve Function Categories

| Category | What it does | Typical tooling use |
| --- | --- | --- |
| Directional control valve (DCV) | Routes air between ports, starts, stops, and reverses flow | Gripper and cylinder control, tool changer lock |
| Flow control valve | Restricts flow to set actuator speed | Gripper closing speed, soft landing |
| Pressure control valve | Regulates, limits, or sequences pressure | Grip force, contact force, safety relief |
| Check valve | Allows flow in one direction | Holding vacuum or pressure on loss of supply |
| Shutoff and exhaust valve | Isolates supply and vents downstream | Cell lockout, safe exhaust |
| Quick exhaust valve | Vents the actuator directly to atmosphere | Faster cylinder return stroke |
| Proportional valve | Output varies continuously with an electrical signal | Variable force or speed control |
| Vacuum valve | Switches vacuum lines | Zone control, vacuum release |

#### Port and Position Notation

Directional valves are described as **ports/positions** (for example 3/2, 5/2, 5/3).

- **Ports** are the connections: pressure supply (P, port 1), working outputs (A and B, ports 2 and 4), and exhausts (R and S, ports 3 and 5).
- **Positions** are the stable or spring-return states of the valve spool or poppet.

ISO 5599-style numbering uses 1 for supply, 2 and 4 for outputs, 3 and 5 for exhausts, and 12 and 14 (or 10) for pilot signals. [Unverified: pilot numbering conventions vary slightly between standards and manufacturers. Check the datasheet.]

#### Common Valve Configurations

| Type | Function | Typical tooling use |
| --- | --- | --- |
| 2/2 | Two ports, two positions: open or closed | Blow-off, vacuum break, on/off of a single line |
| 3/2 | Supply, output, exhaust: pressurizes or vents one port | Single-acting cylinder or spring-return gripper, ejector supply, vacuum break |
| 3/3 | Three positions including a mid position | Rare in tooling |
| 4/2 | Four ports, two positions | Double-acting cylinders (older style) |
| 5/2 | Supply, two outputs, two exhausts, two positions | Double-acting cylinder or gripper |
| 5/3 | Three positions (closed center, open exhaust, open pressure) | Mid-stop or hold-in-position behavior |

**Normally closed (NC) and normally open (NO)** describe the unpowered state of a 2/2 or 3/2 valve. For a 3/2 valve, NC means the output is vented when unpowered, and NO means the output is pressurized when unpowered. The choice sets the **fail-safe behavior** on loss of electrical signal.

**Three-position valve center types:**

| Center | Effect | Typical use |
| --- | --- | --- |
| Closed center (all ports blocked) | Holds the actuator in place, subject to leakage and air compressibility | Mid-stroke stop. Not a rigid position hold |
| Exhaust center (outputs vented) | Actuator floats, no pressure on either side | Free-moving or manual positioning |
| Pressure center (both outputs pressurized) | Differential area effect, rod-extending bias in most cylinders | Special applications |

Closed-center valves hold a compressible gas, so they do not provide a safe or rigid position hold. For load holding, use a mechanical lock or a dedicated safety device.

---

### Valve Construction

#### Spool Valves

A spool (slide) valve moves a cylindrical spool in a bore to open and close ports.

| Variant | Principle | Characteristics |
| --- | --- | --- |
| Metal-seal (lapped spool and sleeve) | Close-fitting metal parts with a small clearance | Very long life, tolerates unlubricated air, small leakage between ports, sensitive to contamination, and may need clean, filtered air |
| Soft-seal (elastomer seals on spool or sleeve) | Seals ride on the bore | Tight sealing, lower leakage, seal wear and friction, may need lubrication or special grease |

Spool valves are balanced axially by design, which allows low switching force and the use of a small solenoid or pilot. Many designs deliver high flow in a compact body.

#### Poppet (Seat) Valves

A poppet valve lifts a sealing element off a seat. Poppet valves offer:

- Tight shutoff with essentially zero leakage when closed.
- Fast response in small sizes.
- Tolerance to contamination in some designs.

They are common for 2/2 and 3/2 functions. Larger flow often needs a pilot stage because of pressure force on the poppet.

#### Direct Acting versus Pilot Operated

| Operation | How it works | Strengths | Limits |
| --- | --- | --- | --- |
| Direct acting | The solenoid force moves the valve element directly | Works from 0 bar, small valves respond quickly | Limited flow, because larger orifices need more force |
| Pilot operated (servo-assisted) | A small pilot valve uses supply or pilot air to move the main spool | High flow at low coil power | Needs minimum pilot pressure, response may vary with pressure, and "external pilot" can supply pilot air independently |

**Internal pilot** takes pilot air from the valve's own supply. **External pilot** uses a separate pilot supply, which allows operation at very low or vacuum supply pressure on the main line, and is common where the main port sees vacuum or varying pressure. Check the manufacturer's minimum pilot pressure and whether the valve works at 0 bar in the main port.

#### Return Mechanisms

| Return type | Behavior | Fail-safe consequence |
| --- | --- | --- |
| Spring return (single solenoid) | Valve returns to a defined position when de-energized | Defined fail-safe state on loss of signal or power |
| Air return (pneumatic spring) | Air pressure acts as the return force | Needs air to return, and loses its return on air loss |
| Double solenoid (bistable, or impulse) | Valve stays in the last commanded position | Keeps position on loss of electrical signal, but not on loss of air. The position after power-up is not guaranteed unless the controller sets it |
| Detent (mechanical latching) | Valve stays where it was placed until the opposite signal | Same trade-off as a bistable valve |

For a gripper holding a part, a **double-solenoid** valve keeps its last position when the electrical signal drops, which can help prevent a drop on loss of electrical power. A **single-solenoid spring-return** valve returns to a known state, which may open the gripper. Choose per function and test the real behavior. Neither valve type protects the part if air pressure is lost. For that, use a gripper with a mechanical hold, a spring-applied design, or a check valve arrangement.

---

### Actuation Methods

| Actuation | Description | Typical use |
| --- | --- | --- |
| Solenoid (electrical) | Coil moves the armature | Default for automated tooling |
| Pneumatic pilot | A pilot air signal moves the valve | Compact stacked logic, hazardous areas, or secondary valves |
| Manual (push button, lever, detent) | Operator actuation | Manual override, commissioning |
| Mechanical (roller, plunger) | Cam or end-of-stroke contact | Limit-style sensing and sequencing |
| Piezo | Piezoelectric element opens a small orifice | Very low power, fast response, proportional micro-valves. Typically limited flow |
| Proportional solenoid | Force follows current | Variable pressure or flow |

**Manual override** on a solenoid valve lets a technician move the valve without electricity during commissioning and troubleshooting. Know which overrides are **non-locking** (return when released) versus **locking**, and keep protective covers in place. A locked override can silently defeat the controller.

#### Solenoid Electrical Characteristics

- **Voltage:** 24 V DC is standard in tooling and manifolds. Confirm the tolerance band in the datasheet.
- **Power:** Standard solenoids draw on the order of a few watts when energized, with low-power types (about 0.5 to 1 W) available. [Unverified: values are model-specific.] Many valves use **peak-and-hold** drive, which applies a higher current to pull in the armature, then drops to a holding current to cut heat and power.
- **Duty cycle:** Continuously energized coils heat the body. Heat raises coil resistance, reduces force, and shortens life. Account for ambient temperature and the heat from neighboring valves in a dense manifold.
- **Inductive turn-off spike:** Releasing a coil produces a voltage spike, $V = -L\,di/dt$. Valve connectors often include a suppression diode, varistor, or other protection, and an LED. Suppression slows the release of the valve, which affects response time. Check whether the integrated suppression meets the required release time and the output driver's rating.
- **Polarity:** Valves with integrated LED and suppression can be polarity-sensitive.
- **Inrush and total current:** A manifold with many valves has a total current that depends on how many are energized at once. Size the supply and output drivers for the worst case, including simultaneous switching.

---

### Performance Parameters

#### Flow Ratings

| Rating | Definition | Notes |
| --- | --- | --- |
| $C_v$ | US flow coefficient | Used with gas flow equations, check the formula basis |
| $K_v$ | Metric flow coefficient, $K_v \approx 0.865\,C_v$ | Common in European datasheets |
| ISO 6358 sonic conductance $C$ and critical pressure ratio $b$ | Two-parameter model for choked and subsonic flow | Allows accurate sizing and comparison between valves |
| $Q_n$ (nominal flow) | Flow at defined pressures and reference conditions | Manufacturer-defined. Verify the reference conditions |
| ANR flow | Flow in liters per minute at the ANR reference condition | Common in Asian catalogs |

ISO 6358 flow for a pressure ratio $p_2/p_1 \le b$ (choked):

$$q_m = C\,\rho_0\,p_1\sqrt{\frac{T_0}{T_1}}$$

and for $p_2/p_1 > b$ (subsonic):

$$q_m = C\,\rho_0\,p_1\sqrt{\frac{T_0}{T_1}}\sqrt{1-\left(\frac{p_2/p_1 - b}{1 - b}\right)^2}$$

#### Series and Parallel Combination of Restrictions

Where several components lie in series (valve, fitting, tube, silencer), the conductance of the chain is lower than the smallest element. For restrictions whose flow is governed by the same equation form, an approximate combination for sonic conductances in series is:

$$\frac{1}{C_{total}^2} \approx \sum_i \frac{1}{C_i^2}$$

[Inference: this is a simplified approximation. The combination of $b$ values also matters, and the real result needs a validated method, such as the one given in ISO 6358-3.] The takeaway holds regardless: **the smallest conductance dominates**, so a high-flow valve with a small fitting or narrow tube performs like a small valve.

For parallel paths, conductances add:

$$C_{total} = \sum_i C_i$$

#### Response Time

Response time has components:

- **Electrical delay:** coil current rise and armature pull-in.
- **Mechanical delay:** spool or poppet travel.
- **Pneumatic delay:** pressurizing the tube and actuator chamber to the level needed for motion.

In tooling, the pneumatic delay usually dominates. A first-order estimate of the time to fill a chamber of volume $V$ through a choked orifice from supply $p_s$ to a target pressure $p$, with the chamber initially at atmospheric pressure:

$$t \approx \frac{V}{C\,\rho_0 R_s T_1\,\cdot\,\frac{1}{\rho_0}\,}\,\frac{p - p_{atm}}{p_s}\quad\text{(only valid while flow stays choked)}$$

A simpler engineering form: for a fixed conductance $C$ and a large pressure ratio, the filling time scales as

$$t \propto \frac{V}{C}$$

so **halving the volume or doubling the conductance halves the time**, to first order. Use this as a scaling guide, and verify with measurement or manufacturer sizing tools.

Typical valve switching times for small solenoid valves are in the range of a few to tens of milliseconds, but the **time to move the actuator** is often much longer. [Unverified: values are model-specific.]

**Asymmetric switching:** Many valves open faster than they close, or the reverse. Valve-on and valve-off times differ, and the difference affects timing-sensitive actions such as blow-off pulses.

#### Pressure Range, Leakage, and Life

- **Operating pressure range:** minimum and maximum, including whether the valve operates at 0 bar or needs a minimum pilot pressure.
- **Vacuum rating:** Some valves handle vacuum on their ports, others do not. Check before using a general valve for vacuum switching.
- **Leakage:** Internal leakage matters for vacuum holding and for pressure holding. Poppet designs leak less than metal-seal spools. Check the datasheet limit.
- **Rated cycles:** Typically quoted in tens to hundreds of millions of cycles under test conditions. [Unverified: cycle ratings are manufacturer-specific and depend on air quality, pressure, and duty.]
- **Temperature range:** Applies to both the media and the ambient. Elastomers stiffen in cold and degrade in heat.
- **Media compatibility:** Dry, filtered air is standard. Some valves tolerate lubricated air and others do not, and valves can also be rated for inert gases and for vacuum.

---

### Flow Control and Speed Regulation

#### Meter-In versus Meter-Out

| Method | Where the throttle sits | Characteristics |
| --- | --- | --- |
| Meter-in | Restricts air **entering** the actuator | Less stable under varying load, since the load can pull the piston ahead of the supplied air. Used for pushing loads in single-acting cylinders |
| Meter-out | Restricts air **leaving** the actuator | Back pressure on the exhaust side stabilizes motion for double-acting cylinders. **The usual choice for double-acting cylinders and grippers** |

**Speed controllers** combine an adjustable throttle with a bypass check valve, so the restriction acts in one direction and the opposite direction is free. Install them near the actuator, with the throttle direction matched to meter-out. Orient them correctly, because a reversed speed controller changes the behavior.

For a double-acting gripper cylinder, meter-out controllers on each port give independent open and close speeds.

#### Exhaust Throttles and Silencers

Throttling the **exhaust port** of the valve (using a flow-control silencer or exhaust throttle) is a simple way to set the speed of the stroke that exhausts through that port. Be aware:

- A silencer is itself a restriction, and a clogged silencer slows the actuator.
- Silencers and exhaust throttles can clog with oil mist and contamination.
- Combined with a **common exhaust manifold**, back pressure can couple neighboring valves, so keep the exhaust path large.

#### Quick Exhaust Valves

A quick exhaust valve lets the actuator vent directly to atmosphere near the cylinder, bypassing the valve's exhaust path. It speeds the vented stroke, but gives less cushioning and raises noise. [Inference: it may produce a harder stop at the end of stroke, so evaluate impact loads and any need for cushioning.]

---

### Pressure Control Valves

| Valve | Function | Tooling notes |
| --- | --- | --- |
| Pressure regulator (reducing valve) | Maintains a lower outlet pressure | Droop and supply-pressure effect described in the datasheet |
| Relieving regulator | Vents excess downstream pressure | Used when the downstream pressure setpoint is lowered |
| Precision regulator | Tight regulation and low hysteresis | Contact force and grip force control |
| Electro-pneumatic (proportional) regulator | Electrical setpoint, closed-loop or open-loop | Variable force and programmable grip pressure |
| Pressure relief (safety) valve | Opens above a set pressure | Protects circuits and vessels |
| Sequence valve | Passes flow after a set pressure is reached | Rare in tooling, usually replaced by electrical sensing |
| Pressure switch / sensor | Detects pressure | Confirms grip or supply pressure |

**Proportional pressure valves** are especially useful for tooling that needs controllable force: a polishing or deburring tool that holds constant contact force, or a gripper that changes grip force per part. Closed-loop designs use an internal pressure sensor. Key specifications are accuracy, hysteresis, repeatability, response time, flow capacity (the regulator must supply the actuator volume in the required time), and the behavior when the electrical signal fails (the failure state of the output pressure).

**Mounting a regulator near the actuator** reduces the volume between the regulator and consumer, which improves response. Position matters, because regulators downstream of a long hose show lag and oscillation if the system is poorly damped.

---

### Check Valves, Pilot-Operated Checks, and Load Holding

| Valve | Function | Use |
| --- | --- | --- |
| Check valve | Allows flow in one direction only | Maintains pressure or vacuum when supply drops |
| Pilot-operated check valve | Blocks flow until a pilot signal opens it | Locks an actuator in position on loss of control signal |
| Shuttle valve (OR) | Passes the higher of two pressures to the output | Selecting between two supply sources |
| Two-pressure valve (AND) | Output only when both inputs are present | Interlock logic |

**Vacuum applications:** A check valve between the ejector and the vacuum cup lets the vacuum persist briefly after the supply is lost, and gives time to move the part to a safe position. This hold-time is limited by the leakage at the cup and fittings, so it is not a substitute for a defined safe action. [Inference: hold time varies widely with part, seal, and system volume, so test it.]

**Gripper load holding:** Check valves or pilot-operated checks on a double-acting gripper's ports can help keep the pressurized chamber charged when the supply is lost. Leakage in the valves and fittings limits the hold time, and compressibility means the grip force falls as the pressure leaks down. Safety-relevant load-holding functions must be designed and verified per the machine's risk assessment and the applicable standards.

---

### Vacuum Valves and Ejector Control

- **Ejector supply valve (3/2 or 2/2):** switches compressed air to the ejector. A normally closed valve ends the vacuum on loss of signal, and a normally open valve keeps it, so choose by fail-safe need.
- **Vacuum release or blow-off valve:** pulses a short blast to break the vacuum quickly and release the part.
- **Integrated ejector valve blocks:** combine the supply valve, release valve, vacuum sensor, and check valve in one unit with an optional air-saving function.
- **Vacuum switching valves:** direct vacuum to different zones. Choose a valve rated for vacuum, with low internal leakage and enough flow conductance, because vacuum flow is volumetric and depends on the large specific volume at low pressure.
- **Zone control:** Individual vacuum zones with their own valves and sensors let a tool pick different part sizes and detect part presence per zone.

Vacuum flow is limited by orifice size at low pressure differences, so tubing and valves for vacuum should be sized larger than the equivalent air-pressure lines.

---

### Manifold Design

#### Manifold Types

| Type | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Single sub-base (individual) | One valve per base, tubes connected to each | Simple, flexible, easy to replace | More plumbing, larger footprint |
| Stackable (modular) manifold | Valve bodies bolt together, forming common supply and exhaust passages | Expandable by adding sections, compact | Limited by the shared channel capacity |
| Block (monolithic) manifold | A single machined block with internal channels | Compact, few leak points, customizable | Not expandable, and a change requires a new block |
| Plug-in manifold with electrical bus | Valve stations on a base with an integrated electrical connector or fieldbus node | Fast to install and replace, reduced wiring | Requires matching bus node, system cost |
| Printed or additive manufactured manifold | Internal channels created by 3D printing | Complex channel geometry in a very small and light block | Design and materials qualification needed, pressure and fatigue testing needed |
| Cartridge valve manifold | Cartridge valves inserted into a machined block | Compact, high-density | Custom machining |

#### Internal Passages

A manifold has shared channels:

- **Pressure supply channel (P):** feeds all valves.
- **Exhaust channels (R and S):** collect exhausts from all valves.
- **Pilot supply channel:** optional, for pilot-operated valves.
- **Working ports (A and B):** per valve, leading to outlet ports.

Design implications:

- **Supply channel capacity** limits how many valves can run at the same time. If all valves open together, the flow requirement can exceed what the channel and the supply port can deliver, and the pressure at the end of the manifold falls. Check the manufacturer's maximum simultaneous flow and size the supply port and hose for the **sum of the largest simultaneous demands**, not for the average.
- **Exhaust channel capacity** matters just as much. A small exhaust channel creates back pressure, which slows the exhaust stroke and couples the valves together, since one actuator's exhaust disturbs another. Use the largest exhaust ports, and connect large exhaust ports to larger silencers.
- **Supply from both ends** (feeding the manifold at both ends, or at the center) improves the pressure distribution in long manifolds.
- **Channel cross-section** should be generous, and abrupt cross-section changes and sharp corners add losses.

#### Dedicated Supply Sections and Separation

Manifolds can be divided into pressure zones using **supply-blocking plates (separator plates)** and **separate supply sections**:

- **Different pressures** (for example, 6 bar for tool changer lock and 3 bar for grip force) on one manifold.
- **Separate exhaust or vacuum zones** so that a pressure surge or exhaust back pressure in one zone does not affect another.
- **Pilot supply isolation** for external pilot valves.

Use blanking plates for unused stations, and for stations reserved for future expansion.

#### Station Layout and Port Positions

- Place valves that must switch fast close to their actuators, and keep tubing short.
- Group valves by pressure level and function.
- Keep outputs for valves of the same actuator adjacent, so the tubes are equal in length and the open and close speeds match.
- Allow room for tube fittings, tool access to override buttons, fastener access, and manifold removal.
- Allocate extra stations or a spare supply capability for future expansion.

#### Materials and Mass

| Material | Strengths | Weaknesses |
| --- | --- | --- |
| Aluminum (anodized) | Light, strong, good machinability, common | Corrosion in aggressive environments, anodizing is electrically insulating (relevant to bonding) |
| Stainless steel | Corrosion resistance | Heavy and costly |
| Engineering plastics | Light, low cost, easy to integrate | Lower pressure and temperature rating, creep, fatigue, and chemical attack. Verify ratings |
| Brass | Corrosion resistance, easy to machine | Heavy |
| Additive manufactured polymers or metals | Light, complex channels | Anisotropy, surface finish, porosity, and certification of pressure rating |

The manifold's mass at the wrist counts against the robot payload and shifts the center of gravity. Include it in the tool's payload data.

#### Mounting and Dynamic Loads

- Mount the manifold rigidly on the tool body or arm, with vibration damping when the manufacturer recommends it.
- Orient solenoid valves according to the datasheet, because some valves are sensitive to orientation or to gravity effects on the spool.
- High accelerations can cause spool movement in valves with low switching forces. [Unverified: acceleration limits are valve-specific and should be checked on the datasheet.]
- Protect solenoid coils, connectors, and tubing from weld spatter, coolant, chips, and collisions, and provide a cover where needed.
- Avoid mounting a manifold near a heat source, since heat degrades the coil, seals, and tubing.

#### Port Types and Connections

| Port type | Notes |
| --- | --- |
| Push-in (one-touch) fittings | Fast, compact, common. Match tube outer diameter and cut tube ends square |
| Threaded ports (G or NPT) | Robust, available in many sizes. Check the thread standard and sealing method |
| Sub-base with standard interface (ISO 15407-1, ISO 5599-1) | Allows valve exchange across manufacturers within the same interface standard. [Unverified: confirm the current standard numbering and the specific size] |
| Multi-pin or multi-tube connectors | Used on tool changers and dress packs for fast connect |
| O-ring face seals | Common for manifold-to-valve interfaces. Inspect O-rings at every service |

Port size and tube diameter must match the **flow**, not the fitting convenience. A large manifold with small outlet tubes is flow-limited at the tubes.

---

### Electrical Integration

#### Connection Methods

| Method | Description | Trade-offs |
| --- | --- | --- |
| Individual valve connectors | Each solenoid has its own plug | Flexible, many cables and connectors |
| Multi-pin (D-sub or round) connector | A single connector for all coils | Fewer connectors, reduced cabling |
| Integrated fieldbus node | Manifold is a bus node (EtherCAT, PROFINET, EtherNet/IP, CANopen, and others) | Fewest wires, diagnostics, but a more complex configuration |
| IO-Link valve terminal | Manifold or modules communicate via IO-Link | Standardized, parameterizable, supports diagnostics. Limited channel count per device |
| Serial protocol with an output module | A compact module with a number of outputs | Flexible, modular |

Considerations:

- **Output driver capability:** The driver must supply the coil's current, with the peak and holding profile if peak-and-hold coils are used, and must withstand the coil's inductive turn-off.
- **Diagnostics:** Short-circuit, open-load, overload, and under-voltage detection per channel help troubleshooting. Valve terminals often report the state of each coil, and some report cycle counts.
- **Behavior on bus loss (fail-safe):** Configure each output's state when the communication link is lost or the controller stops: hold last, set to a defined state, or turn off. Test this for every function, as noted for safe states on gripper and tool changer functions.
- **Separate supply for valves and logic:** Many valve terminals use separate power inputs for the electronics and for the valve coils, so the valve supply can be removed for safety without cutting communication. Wire these as the datasheet requires.
- **Cable segregation and shielding:** Valve coils produce inductive spikes. Route coil cables away from sensitive signals, and use shielded connectors and cables on the bus. Follow good EMC practice for the tool electronics.
- **Hot-plug:** Disconnecting energized coil connectors causes arcing. Disconnect with the supply off, and use a connector rated for the load.

---

### Pneumatic Circuit Patterns for Tooling

#### Double-Acting Gripper (5/2 Valve)

A 5/2 valve with meter-out speed controllers on both actuator ports. Valve type options:

- **Single solenoid, spring return:** defined state on loss of signal (often "open").
- **Double solenoid:** retains the last position on loss of electrical signal.

#### Single-Acting or Spring-Return Gripper (3/2 Valve)

A 3/2 valve pressurizes the piston to move against the spring and vents to return. On loss of air, the spring returns the gripper. Whether that is "open" or "closed" depends on the gripper design (spring-closed grippers hold a part on loss of air). Select a spring-closed design if holding on loss of air is required.

#### Vacuum Circuit with Ejector

A 3/2 or 2/2 valve feeds an ejector. A blow-off valve (2/2) with an adjustable restrictor pulses a short blast to release the part. A check valve and vacuum switch complete the circuit.

```text
 P (supply) --[3/2 valve]----> Ejector --> vacuum port --[check]--[filter]--> cups
|                          |
|                       [vacuum sensor]
|
 P ----[2/2 blow-off valve]--[restrictor]-----------------------> vacuum line (release pulse)
```

#### Dual-Pressure Gripping

Two regulators set a high and a low pressure, and a valve selects between them (3/2 valve or a proportional regulator) for strong or gentle grip. A shuttle valve or manifold with isolated pressure zones keeps the pressures separate.

#### Tool Changer Lock Circuit

Lock and unlock use a 5/2 valve, and the lock mechanism includes a mechanical latch or spring that holds the tool on loss of air. Add an interlock so that the unlock air is only possible when the tool is docked and the robot is stationary, and monitor lock position with sensors. Follow the tool changer manufacturer's circuit and interlock requirements.

```mermaid
flowchart LR
    S["Supply P (regulated)"] --> M["Manifold supply channel"]
    M --> V1["5/2 valve: gripper"]
    M --> V2["3/2 valve: ejector supply"]
    M --> V3["2/2 valve: blow-off"]
    M --> V4["5/2 valve: tool changer lock"]
    V1 -->|"A via meter-out"| G1["Gripper close"]
    V1 -->|"B via meter-out"| G2["Gripper open"]
    V2 --> E["Ejector"]
    E --> C["Vacuum cups"]
    V3 -->|"restrictor"| C
    V4 --> L["Lock piston with mechanical latch"]
    V1 -.-> X["Exhaust channel and silencer"]
    V2 -.-> X
    V3 -.-> X
    V4 -.-> X
```

---

### Valve Selection Workflow

```mermaid
flowchart TD
    A["Define function: motion, vacuum, pressure control, tool changer"] --> B["Choose valve function: 2/2, 3/2, 5/2, proportional"]
    B --> C["Define fail-safe state on loss of signal and loss of air"]
    C --> D["Select return type: spring, bistable, air return"]
    D --> E["Calculate required flow: actuator volume, stroke time, pressure"]
    E --> F["Select valve and fittings by ISO 6358 conductance or Kv with matching reference conditions"]
    F --> G["Check pressure range, vacuum rating, pilot requirement, media, temperature"]
    G --> H["Choose manifold type, supply and exhaust capacity, pressure zones"]
    H --> I["Choose electrical interface: connectors, IO-Link, fieldbus, diagnostics"]
    I --> J["Verify mass, mounting, protection, orientation"]
    J --> K["Prototype and measure response time, pressure at tool, and behavior on faults"]
    K --> L{"Meets targets with margin?"}
    L -- Yes --> M["Document and plan maintenance"]
    L -- No --> N["Increase conductance, shorten tubing, change valve or layout"]
    N --> E
```

---

### Sizing Method and Worked Example

#### Step-by-Step Method

1. Define the actuator volume $V_a$ (chamber volume plus tubing and fitting volume), the required stroke time $t_s$, and the supply pressure at the valve.
2. Estimate the free-air volume per stroke using $V_{free} = V_a\,(p_g + p_{atm})/p_{atm}$.
3. Estimate the average flow in free air units: $\dot V_{avg} \approx V_{free}/t_s$.
4. Apply a **peak factor** to reflect that flow is not uniform during the stroke. Commonly a factor of two or more is used as a starting point. [Unverified: choose the factor from the manufacturer's sizing method or from measurement.]
5. Select a valve and fittings whose rated flow (at the same reference condition) exceeds the peak requirement by margin, and confirm the **tubing and fittings** do not become the limiting restriction.
6. Check the manifold supply and exhaust channels for the **simultaneous** demand.
7. Verify the result with measurement of pressure at the actuator and stroke time.

#### Worked Example

A tool has a double-acting gripper cylinder (32 mm bore, 12 mm rod, 20 mm stroke) and a 3 m total tube length (4 mm inner diameter) between valve and cylinder in the unmanifolded arrangement. Compare the dead volume with a manifold mounted 0.3 m from the cylinder.

```python
import math

P_ATM = 1.01325  # bar(a)

def tube_volume_l(inner_d_mm, length_m):
    area_mm2 = math.pi * (inner_d_mm / 2.0) ** 2
    return area_mm2 * length_m * 1000.0 / 1e6  # mm^2 * mm -> mm^3 -> L

def chamber_volume_l(bore_mm, rod_mm, stroke_mm, side="cap"):
    a_cap = math.pi * (bore_mm / 2.0) ** 2
    a_rod = a_cap - math.pi * (rod_mm / 2.0) ** 2
    area = a_cap if side == "cap" else a_rod
    return area * stroke_mm / 1e6

def free_air_l(vol_l, p_gauge_bar):
    return vol_l * (p_gauge_bar + P_ATM) / P_ATM

def fill_time_scale(vol_l, conductance_rel):
    # first-order scaling only: time proportional to volume / conductance
    return vol_l / conductance_rel

p = 6.0
cap = chamber_volume_l(32, 12, 20, "cap")
rod = chamber_volume_l(32, 12, 20, "rod")

for length in (3.0, 0.3):
    tube = tube_volume_l(4.0, length)
    total_cap = cap + tube
    print(f"Tube {length:.1f} m: tube vol {tube*1000:.1f} mL, "
          f"cap-side total {total_cap*1000:.1f} mL, "
          f"free air per fill {free_air_l(total_cap, p):.3f} L, "
          f"relative fill time {fill_time_scale(total_cap, 1.0)*1000:.1f}")

# Effect of a small fitting on a high-flow valve: smallest conductance dominates
def series_conductance(cs):
    return 1.0 / math.sqrt(sum(1.0 / (c * c) for c in cs))

valve_c = 4.0      # dm^3/(s*bar), illustrative
fitting_c = 1.0    # same units
print(f"Series chain C: {series_conductance([valve_c, fitting_c]):.2f} (valve alone {valve_c:.1f})")
```

**Output**

```text
Tube 3.0 m: tube vol 37.7 mL, cap-side total 54.8 mL, free air per fill 0.381 L, relative fill time 54.8
Tube 0.3 m: tube vol 3.8 mL, cap-side total 20.8 mL, free air per fill 0.144 L, relative fill time 20.8
Series chain C: 0.97 (valve alone 4.0)
```

**Interpretation**

- **Dead volume:** With 3 m of tube, the dead volume (37.7 mL) is more than twice the cap-side chamber volume (17.1 mL). Moving the valve to 0.3 m cuts the total volume per fill by roughly 60 percent, and the first-order fill time scales down by about the same factor. Air consumption per cycle falls by the same proportion.
- **Series restriction:** A fitting with a quarter of the valve's conductance reduces the chain to about 0.97, so the valve's high rating is wasted. Select fittings, tubing, and silencers to match the valve.
- The fill-time scaling is first order. Real timing depends on the pressure ratio, the choked-to-subsonic transition, and the load, so measure on the real tool.

---

### Commissioning and Testing

| Test | Purpose | Method |
| --- | --- | --- |
| Leak test of the manifold and tubing | Detect leaking seals, fittings, and valve bodies | Pressurize, isolate, and watch pressure decay, or use leak spray or an ultrasonic detector |
| Valve function test | Verify each valve switches the right port | Use manual override or controlled output, check against the pneumatic diagram |
| Response time measurement | Verify actuator stroke times | Use sensor signals or pressure sensors at the actuator, record open and close times |
| Pressure at the tool under load | Verify supply adequacy | Measure pressure at the manifold supply port while valves operate at the worst simultaneous demand |
| Fail-safe test | Verify behavior on signal loss, bus loss, and air loss | Remove the electrical signal, bus connection, and air supply in turn, at each stage of the process |
| Simultaneous actuation test | Verify the supply and exhaust channels | Command all valves together and log pressure and timing |
| Temperature test | Verify coil and body temperature | Run the worst-case duty cycle at the maximum ambient |
| Vibration and acceleration test | Verify there is no spurious spool movement | Run the robot at the maximum speed and acceleration with valves de-energized and energized, and monitor outputs |
| Electrical diagnostic test | Verify short-circuit and open-load detection | Simulate faults per the manufacturer's procedure |

---

### Maintenance and Reliability

- **Air quality is the dominant factor in valve life.** Water, oil, and particles cause sticking spools, seal wear, and leaks. Maintain filtration and drying, and follow the lubrication policy of the valve manufacturer (many modern valves use lifetime grease, and adding oil mist can wash it away).
- **Silencers** clog over time. Inspect and replace on a schedule, since a blocked silencer slows the actuator and affects neighboring valves through shared exhaust channels.
- **Seals and O-rings:** Replace when disassembling a manifold, and use the manufacturer's seal kit. Check for cuts and twisting during reassembly.
- **Solenoid coils:** Replace on signs of overheating, discoloration, or resistance drift.
- **Valve counting:** Track switching cycles and compare against the rated life, with a replacement interval set at a margin below the rating. [Inference: ratings are statistical, so plan replacement before the rated figure.]
- **Spare parts strategy:** Keep spare valves and a spare tested manifold when downtime is costly. Choose standard-interface (plug-in) manifolds so a valve can be swapped quickly.
- **Documentation:** Keep the pneumatic diagram with station numbers, valve types, port functions, and the fail-safe state of each valve, and label the tubes at both ends.

---

### Safety Considerations

- **Stored energy and unexpected motion:** Isolate and vent the supply before servicing the manifold, and verify zero pressure. Restoring air may cause immediate motion, so use a soft-start valve and keep people clear.
- **Fail-safe design:** Define the safe state of every valve on loss of electrical signal, bus, and air. Verify by test.
- **Load holding:** Do not rely on a closed-center valve or on compressed air to hold a load safely. Use a mechanical lock, a spring-applied design, or a verified safety device.
- **Safety-related functions:** Safe exhaust, dump valves, and safe load holding fall under the machine's risk assessment and the applicable standards (for example, ISO 4414, ISO 13849-1, and ISO 13849-2 for validation). Use components with documented safety data, and redundancy and monitoring where the required performance level demands it. [Unverified: confirm the applicable standards and the required performance level for the machine and market.]
- **Manual overrides:** Use covers or lockable overrides where inadvertent operation is a hazard, and ensure overrides are returned to their normal state after commissioning.
- **Hot surfaces:** Energized coils can be hot enough to burn. Guard or label where appropriate.
- **Noise:** Exhaust noise from a manifold with many valves is high. Fit silencers and assess the noise exposure.
- **Whipping hoses and sudden disconnect:** Secure tubing and use fittings rated for the pressure.

---

### Troubleshooting Guide

| Symptom | Likely causes | First actions |
| --- | --- | --- |
| Actuator slow in one direction | Clogged silencer, undersized exhaust path, meter-out throttle set too closed, long tube | Check the silencer, exhaust channel, speed controller setting, and tube length |
| Actuator slow when several valves fire | Supply or exhaust channel capacity limit, undersized supply hose | Log pressure at the manifold during simultaneous actuation, enlarge supply and exhaust paths, add local buffer |
| Valve does not switch | No electrical signal, coil failure, low pilot pressure, sticking spool, locked manual override | Check the coil voltage, resistance, and override position, then the pilot pressure and air quality |
| Valve switches but with a delay | Low supply or pilot pressure, long tubing, dirty spool, slow release from suppression diode | Measure pressure, check tubing, inspect the valve, and review release time with suppression |
| Air leaks from exhaust at rest | Worn seals, contamination on a seat, wrong valve type (metal-seal leakage) | Inspect and replace seals, clean the air, or switch to a poppet valve for tight shutoff |
| Gripper releases on signal or bus loss | Output configured to "off" on failure, spring-return valve opens gripper | Configure the bus fail-safe state, change to a bistable valve or a spring-closed gripper, and retest |
| Vacuum does not build or drops quickly | Wrong supply pressure at ejector, leaks, valve not vacuum-rated, blocked silencer | Measure pressure at the ejector, leak-test the cups and fittings, check the valve specification |
| Valve coils overheating | Continuous energization, high ambient, dense packing, wrong voltage | Use low-power or peak-and-hold coils, improve ventilation, check voltage |
| Spurious valve switching during robot motion | Acceleration affecting the spool, electrical noise on the coil output, EMC coupling | Check the valve orientation, shield and route coil cables, review output driver and EMC |
| One valve disturbs another | Shared exhaust back pressure, shared supply drop | Enlarge exhaust, add separators and local buffers, separate pressure zones |
| Pressure at the actuator lower than the setpoint | Regulator droop, pressure drop in tubes and fittings, undersized valve | Measure pressure at several points, check regulator capacity, resize the restrictions |
| Water or oil in the manifold | Poor air treatment, no drain, bad piping takeoffs | Check dryer and filter performance, drains, and the supply line arrangement |
| Valve output states wrong after a restart | Bistable valve without a defined startup state, bus start configuration | Define the initialization state in the controller and configure the bus power-up state |

---

### Specification Template

```yaml
valve_manifold_requirement:
  application: "Six-axis robot tool: gripper, vacuum ejector, blow-off, tool changer lock"
  supply:
    nominal_pressure_bar_g: 6.0
    min_pressure_at_manifold_bar_g: 5.5
    supply_port_size: "match to peak simultaneous flow"
    reference_condition: "state explicitly (ANR or standard liters)"
  valves:
    - function: "gripper open/close"
      type: "5/2"
      actuation: "single solenoid, spring return"
      fail_safe_on_signal_loss: "defined state, verified by test"
      flow_control: "meter-out on both ports"
    - function: "ejector supply"
      type: "3/2 NC"
    - function: "blow-off pulse"
      type: "2/2 NC with restrictor"
    - function: "tool changer lock"
      type: "5/2, mechanical latch on lock piston"
  manifold:
    type: "modular, plug-in, electrical bus"
    supply_channel: "sized for simultaneous demand"
    exhaust_channel: "largest available, with silencers"
    pressure_zones: "separated if more than one pressure"
    spare_stations: 2
    mass_limit_kg: 1.5
    material: "anodized aluminum"
  electrical:
    voltage_v_dc: 24
    interface: "IO-Link or fieldbus node"
    diagnostics: "short-circuit, open-load, under-voltage"
    bus_loss_state: "defined per output"
  environment:
    temperature_c: [0, 50]
    protection: "coolant and spatter cover"
  quality:
    iso_8573_1_class: "[particles:water:oil], per valve requirement"
    lubrication: "non-lubricated"
  standards:
    - "ISO 4414"
    - "ISO 6358"
    - "ISO 13849-1"
```

---

### Verification Checklist

- [ ] Each function has the correct valve type, port count, and normally-open or normally-closed state
- [ ] Fail-safe state is defined for loss of signal, bus, and air, and is verified by test
- [ ] Return type (spring, bistable, air) is justified per function
- [ ] Valve flow ratings use the same reference condition as the rest of the system, and the conductance of fittings and tubing is checked
- [ ] Meter-out speed controllers are fitted and oriented correctly on double-acting actuators
- [ ] Manifold supply and exhaust channels are sized for the worst simultaneous demand
- [ ] Pressure zones are separated where more than one pressure is needed
- [ ] Valve placement minimizes tube length and dead volume
- [ ] Valves intended for vacuum or external pilot are rated and connected accordingly
- [ ] Solenoid supply, driver current, turn-off suppression, and release time are checked
- [ ] Manual overrides are protected and returned to normal after commissioning
- [ ] Manifold mass and center of gravity are included in the robot payload data
- [ ] Mounting orientation, vibration, spatter, and temperature protection are verified
- [ ] Air quality and lubrication policy match the valve manufacturer's requirements
- [ ] Silencers and exhaust paths are sized, accessible, and on a maintenance schedule
- [ ] Pneumatic diagram, labels, and spare parts plan are documented

---

### Common Pitfalls

- Choosing a high-flow valve and then limiting it with small fittings, narrow tubes, or a clogged silencer.
- Undersizing the manifold supply or exhaust channel, so that valves interfere with each other under simultaneous actuation.
- Using meter-in control on a double-acting gripper and getting unstable, load-dependent speeds.
- Assuming a closed-center valve or a bistable valve holds a load safely through air loss.
- Leaving the bus output configured to "off" on communication loss for a function that must hold its state.
- Using a valve that is not vacuum-rated or has high internal leakage for vacuum switching.
- Ignoring the dead volume of long tubes between valve and actuator.
- Forgetting that integrated suppression diodes slow valve release, then missing a timing requirement.
- Leaving manual overrides locked after commissioning.
- Adding oil mist to a line feeding valves with lifetime grease.
- Mounting valves where acceleration, heat, or spatter exceeds their rating.
- Neglecting the manifold's mass in the robot payload.
- Mixing flow ratings from different reference conditions and ratings (Cv, Kv, ANR, ISO 6358) without converting.
- Omitting spare stations and blanking plates, so that a future change requires a new manifold.

---

**Key Points**

- Valves control direction, pressure, and flow, and a manifold supplies them from shared pressure and exhaust channels. Define each function's required behavior first, then choose the valve type and fail-safe state.
- Port/position notation (such as 3/2 and 5/2), normally-open versus normally-closed, and the return type determine the behavior on loss of signal. Neither a bistable valve nor a spring-return valve protects a part on loss of air, so use mechanical holding for that.
- Spool valves give high flow and balanced operation, and poppet valves give tight shutoff. Pilot-operated valves provide higher flow at low coil power but need a minimum pilot pressure, and external pilot supply allows operation at low or vacuum main-port pressure.
- Use meter-out flow control on double-acting actuators, and keep exhaust paths and silencers generous.
- The smallest conductance in the chain (valve, fitting, tube, silencer) dominates performance. Compare components with a consistent standard such as ISO 6358.
- Dead volume between valve and actuator sets response time and air consumption. Mount valves close to the actuator where the payload allows.
- Manifold supply and exhaust channel capacity limit simultaneous operation, so size for the worst case, separate pressure zones with plates, and keep spare stations.
- Electrical integration needs a defined bus-loss state, adequate driver current, diagnostics, and attention to solenoid suppression and heat.
- Air quality and lubrication policy dominate valve life, so follow the manufacturer's guidance.
- Verify response, pressure at the tool, simultaneous actuation, and fail-safe behavior by measurement.

**Conclusion**

Valve and manifold design determines how fast, how reliably, and how safely a tool responds to its controller. A sound design picks the valve function and return type from the required fail-safe behavior, sizes the whole flow path (valve, fittings, tubes, silencers) for the peak stroke demand, keeps dead volume small by locating valves near the actuators, and sizes the manifold's supply and exhaust channels for simultaneous operation. Electrical integration must provide enough drive current, diagnostics, and a defined state on bus loss. Because compressed air is compressible and failure behavior is application-specific, the design is confirmed by measuring response time, pressure at the actuator, and behavior on every loss condition on the real tool.

**Standards Reference**

- ISO 4414 (pneumatic fluid power, general rules and safety requirements)
- ISO 6358 series (pneumatic fluid power, flow-rate characteristics of components)
- ISO 5599-1, ISO 5599-2, ISO 5599-3 and ISO 15407-1, ISO 15407-2 (valve and sub-base mounting interfaces) [Unverified: confirm the current numbering and scope]
- ISO 1219-1 and ISO 1219-2 (fluid power graphical symbols and circuit diagrams)
- ISO 13849-1 and ISO 13849-2 (safety-related parts of control systems and validation)
- ISO 8573-1 (compressed air contaminants and purity classes)
- IEC 61131-9 (IO-Link single-drop communication interface)
- IEC 60947-5-1 and IEC 61131-2 (control circuit devices and PLC equipment, electrical interfaces) [Unverified: confirm applicability to the valve coil and driver]
- ISO 8778 (pneumatic fluid power, standard reference atmosphere)

Verify the current edition, clause numbers, and applicability of each document for the specific product and market before relying on it.

**Related Topics**

- Pneumatic gripper and cylinder sizing
- Vacuum generation, ejectors, and vacuum cup selection
- Compressed air system fundamentals and air preparation
- Pneumatic tubing, fittings, and dress pack hose management
- Tool changer pneumatic and utility modules
- Proportional and electro-pneumatic pressure control
- IO-Link and fieldbus valve terminals
- Functional safety for pneumatic systems (safe exhaust, load holding)
- Additive manufactured manifolds for lightweight end-effectors
- Hydraulic valve types and manifold design