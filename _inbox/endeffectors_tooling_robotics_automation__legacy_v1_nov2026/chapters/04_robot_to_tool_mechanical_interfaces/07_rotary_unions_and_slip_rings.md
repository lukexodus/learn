## Rotary Unions and Slip Rings


### Purpose and Scope

A robot end-effector often has to rotate relative to the part of the robot that feeds it, either continuously or through many turns. Hoses and cables bridging that rotation wind up, kink, fatigue and eventually fail. Two device families solve this:

- **Rotary union** (also called rotary joint or swivel joint): transfers fluids (compressed air, vacuum, coolant, water, hydraulic oil, gases) from a stationary housing to a rotating shaft.
- **Slip ring** (also called rotary electrical joint or collector): transfers electrical power and signals from a stationary side to a rotating side through sliding contacts, or contactlessly through inductive, capacitive, optical or RF coupling.

Combined **electro-fluidic rotary joints** carry both on a common axis. This reference covers principles, construction, selection, sizing calculations, integration with robot wrists and tool changers, failure modes, testing and safety.

> Performance figures in this reference are representative. Actual ratings, leak rates, life and noise behavior vary by manufacturer, model, media, duty cycle and installation. Always size against the vendor datasheet.

### The Wind-Up Problem

Most 6-axis robots are limited in J6 (the sixth axis, which carries the tool flange) travel, commonly a few hundred degrees to a few turns depending on the model. Cables and hoses routed along the arm are also limited by their torsional compliance. A rotary joint is needed when:

$$\theta_{req} > \theta_{allow}$$

where $\theta_{req}$ is the cumulative rotation the tool must perform without unwinding and $\theta_{allow}$ is the smaller of the robot's axis travel and the umbilical's allowable twist.

Typical triggers:

- A servo-driven or pneumatic spindle on the end-effector that rotates independently of the robot axes (deburring, polishing, drilling, screw-driving, dispensing).
- Continuous yaw of a vacuum or pneumatic gripper (palletizing, bag handling, depalletizing).
- Rotating process heads (laser heads, welding torches with water cooling, adhesive and sealant dispensers).
- Rotary tables and positioners that carry fixtures with clamps, vacuum cups or sensors.
- SCARA theta (rotation about the vertical axis) with a hollow shaft that supplies vacuum to a nozzle.
- Vacuum-environment wafer-handling robots that need hermetic rotary feedthroughs.

### Where They Sit in the Robot-Tool Interface

(svg_diagram) below shows a simplified side cross-section of a stacked rotary union and slip ring between the robot wrist and a rotating tool.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-labelledby="svgTitle svgDesc">
<title id="svgTitle">Rotary Union and Slip Ring Stack at the Robot-Tool Interface (svg_diagram)</title>
<desc id="svgDesc">Side cross-section showing a stationary housing fixed to the robot wrist, a rotor carrying air and coolant passages and slip rings into a rotating tool.</desc>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Rotary Union + Slip Ring Stack at the Robot-Tool Interface (svg_diagram)</text>
<line x1="20" y1="170" x2="740" y2="170" stroke="#888888" stroke-width="1" stroke-dasharray="10 4 2 4" />
<rect x="520" y="115" width="150" height="110" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="615" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Rotating tool</text>
<text x="615" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(spindle, gripper,</text>
<text x="615" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">nozzle, torch)</text>
<rect x="30" y="110" width="100" height="120" fill="#d9d9d9" stroke="#444444" stroke-width="1.5" />
<text x="80" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Robot wrist</text>
<text x="80" y="183" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(J6 flange)</text>
<rect x="130" y="150" width="20" height="40" fill="#b7b7b7" stroke="#444444" stroke-width="1.5" />
<rect x="150" y="100" width="240" height="140" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<rect x="165" y="145" width="355" height="50" fill="#fce5cd" stroke="#b45f06" stroke-width="1.5" />
<text x="455" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Rotor</text>
<line x1="175" y1="100" x2="175" y2="183" stroke="#1155cc" stroke-width="3" />
<line x1="175" y1="183" x2="560" y2="183" stroke="#1155cc" stroke-width="3" />
<line x1="255" y1="100" x2="255" y2="157" stroke="#0b8043" stroke-width="3" />
<line x1="255" y1="157" x2="560" y2="157" stroke="#0b8043" stroke-width="3" />
<rect x="212" y="141" width="8" height="8" fill="#000000" />
<rect x="212" y="191" width="8" height="8" fill="#000000" />
<rect x="290" y="141" width="8" height="8" fill="#000000" />
<rect x="290" y="191" width="8" height="8" fill="#000000" />
<rect x="316" y="104" width="56" height="10" fill="#999999" stroke="#444444" />
<line x1="325" y1="114" x2="325" y2="137" stroke="#555555" stroke-width="2" />
<line x1="343" y1="114" x2="343" y2="137" stroke="#555555" stroke-width="2" />
<line x1="361" y1="114" x2="361" y2="137" stroke="#555555" stroke-width="2" />
<rect x="320" y="137" width="10" height="8" fill="#e0a800" stroke="#7f6000" />
<rect x="338" y="137" width="10" height="8" fill="#e0a800" stroke="#7f6000" />
<rect x="356" y="137" width="10" height="8" fill="#e0a800" stroke="#7f6000" />
<text x="175" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Air / vacuum in</text>
<text x="255" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Coolant in</text>
<text x="343" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Power + signals in</text>
<line x1="175" y1="66" x2="175" y2="99" stroke="#1155cc" stroke-width="2" marker-end="url(#arr)" />
<line x1="255" y1="66" x2="255" y2="99" stroke="#0b8043" stroke-width="2" marker-end="url(#arr)" />
<line x1="343" y1="66" x2="343" y2="103" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="270" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Stationary housing (fixed to robot side, anti-rotation)</text>
<text x="705" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Rotation axis</text>
<line x1="40" y1="292" x2="70" y2="292" stroke="#1155cc" stroke-width="3" />
<text x="78" y="296" font-family="Arial, sans-serif" font-size="12" fill="#111111">Air / vacuum passage</text>
<line x1="300" y1="292" x2="330" y2="292" stroke="#0b8043" stroke-width="3" />
<text x="338" y="296" font-family="Arial, sans-serif" font-size="12" fill="#111111">Coolant passage</text>
<rect x="40" y="310" width="10" height="10" fill="#000000" />
<text x="58" y="319" font-family="Arial, sans-serif" font-size="12" fill="#111111">Dynamic seal</text>
<rect x="300" y="310" width="10" height="10" fill="#e0a800" stroke="#7f6000" />
<text x="318" y="319" font-family="Arial, sans-serif" font-size="12" fill="#111111">Slip rings + brushes</text>
<line x1="520" y1="315" x2="550" y2="315" stroke="#888888" stroke-width="1" stroke-dasharray="10 4 2 4" />
<text x="558" y="319" font-family="Arial, sans-serif" font-size="12" fill="#111111">Rotation axis</text>
</svg>

#### Common Mounting Topologies

| Topology | Description | Typical use |
| --- | --- | --- |
| Joint on the tool (end-of-arm) | Housing bolts to the robot flange or tool-changer master side. The rotor drives or carries a rotating tool. | Spinning spindles, rotating grippers |
| Joint inside a hollow wrist | Utility lines pass through the robot's hollow forearm and wrist to a union or slip ring at the flange. Rotation is by the robot's own J6. | Continuous-rotation process wrists |
| Joint in a rotary positioner or table | Union and slip ring are mounted in the positioner's hollow shaft. Services go to fixture clamps and sensors. | Welding and machining fixtures |
| Joint in a SCARA hollow shaft | A hollow Z-theta shaft carries vacuum to a nozzle, with a swivel fitting at the top. | Pick-and-place |

A **robot tool changer** (a master/tool coupling that lets the robot swap end-effectors automatically) passes air and electrical signals across a fixed, non-rotating coupling. The rotary joint therefore sits on the tool side of the changer if the tool rotates, or the changer sits downstream of a joint that is part of the robot wrist.

#### Alternatives to a Rotary Joint

| Approach | Pros | Cons |
| --- | --- | --- |
| Umbilical/dress pack with a defined twist budget | Simple, no wear parts beyond the hose | Limits rotation; fatigue; reduces effective J6 range |
| Hollow wrist with internal routing | Clean, protected lines | Limits continuous rotation unless combined with a joint |
| Rotary union and/or slip ring | Unlimited rotation | Added mass, height, torque, cost and maintenance |
| Contactless power and data | No wear on electrical side | Cost, power limits, EMC considerations |
| Onboard battery and wireless link | No electrical passage needed | Charging, runtime, latency and safety-signal limits |

### Rotary Unions

#### Operating Principle

A rotary union keeps a sealed fluid path between a stationary inlet and a rotating outlet. Fluid enters a port in the housing and flows through a passage that exits at the rotor. Dynamic seals between housing and rotor prevent leakage and cross-talk between passages, while bearings carry the rotor and absorb rotational loads. The union is not a structural joint; hoses must not impose side loads on it.

#### Construction

- **Housing (stator):** stationary body with threaded ports (NPT, BSPP/G, metric or flange). Usually stainless steel, aluminum, brass or engineered plastic.
- **Rotor (shaft):** hollow or drilled shaft carrying the rotating passages. It mounts to the rotating member.
- **Seals:** separate the passages from each other and from the environment (see the next section).
- **Bearings:** sealed ball bearings, bronze bushings or sleeves. Bearings are usually isolated from the media.
- **Passages:** one or more channels. Multi-passage units stack seals axially. Each added passage increases length, mass and drag.
- **Through-bore (optional):** a central bore for passing cables, a shaft or a nested slip ring.

#### Seal Technologies

| Seal type | Principle | Typical media | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Mechanical face seal (carbon vs. silicon carbide, ceramic or hard metal) | Spring and fluid pressure hold lapped faces together over a thin fluid film | Water, coolant, oil, steam, air | Very low leakage, high speed, long life | Sensitive to dry running with liquids, abrasives and particulates; higher cost |
| Elastomer lip or O-ring (radial) | Dynamic radial seal on a ground shaft | Air, hydraulic oil, water at low speed | Compact, economical | Friction, stick-slip, wear, speed and pressure limits |
| PTFE or filled-PTFE (often spring-energized) | Low-friction polymer lip | Chemicals, wide temperature range, air, vacuum | Low friction, chemical resistance | Shaft finish critical; cold flow; higher leak rate than face seals |
| Non-contact clearance or labyrinth | Very small gap, no contact | Gases (air) | Almost no wear, low torque | Measurable leakage; gases only; tight tolerances |
| Ferrofluidic (magnetic-fluid) | Ferrofluid held in a magnetic field forms a liquid ring seal | Vacuum, gases | Hermetic-like, low particle generation | Limited pressure differential and speed; cost |

#### Media Considerations

- **Compressed air:** per ISO 8573-1, air purity classes cover particles, water and oil. Dry, filtered air is typical. Some contact seals tolerate light lubrication; some are designed for dry operation. Follow the datasheet.
- **Vacuum:** leakage directly reduces suction at the gripper. Choose low-leak designs and size passages for conductance, not just port size.
- **Water and coolant:** dissolved solids in coolants can crystallize at seal faces when flow stops, scoring the faces. Filtration, flushing and flow-maintained operation extend life.
- **Hydraulic oil:** requires pressure-rated seals and often a case-drain provision for leakage.
- **Process gases and chemicals:** confirm seal and housing material compatibility.

**Dry running** (rotating without media) damages many liquid-lubricated face seals quickly. Interlock rotation with media flow where the datasheet requires it.

#### Key Specifications

| Parameter | Meaning |
| --- | --- |
| Number of passages | Independent fluid circuits |
| Port size and thread | Connection standard and flow capacity |
| Working pressure and vacuum level | Rated limits, plus pressure spikes |
| Rated speed (rpm) | Continuous and peak |
| Flow coefficient ($C_v$ or sonic conductance $C$) | Pressure drop versus flow |
| Leakage rate | Allowable leakage per passage and between passages |
| Drag torque | Friction torque the rotor imposes on the drive |
| Temperature range | Media and ambient |
| Mass and moment of inertia | Impact on robot payload |
| Material and media compatibility | Housing, seals, bearings |
| Mounting style | Flange, shaft-mounted, through-bore |
| Expected life | Revolutions or hours at rated conditions |

#### Engineering Calculations

**Face speed and PV factor.** For a mechanical face seal with mean face diameter $D_m$ and rotor speed $n$ (rpm):

$$v_s = \frac{\pi D_m n}{60}$$



$$PV = p_c \, v_s$$

where $p_c$ is the face contact pressure. Compare $PV$ to the face-pair limit from the manufacturer.

**Face contact pressure (balanced seal).** A common approximation is:

$$p_c = p_{spring} + \Delta p \,(B - \phi)$$

where $B = A_h / A_f$ is the balance ratio (hydraulic closing area over face area) and $\phi$ is the pressure-gradient factor across the face (often approximated near 0.5 for a linear gradient). Treat this as a first-order estimate.

**Pressure thrust on the rotor.** For unbalanced designs, internal pressure acts on the passage area:

$$F = p \, A = p \, \frac{\pi d^2}{4}$$

This axial load must be carried by the bearings or compensated by the design.

**Liquid pressure drop.** With $Q$ in US gpm, $\Delta p$ in psi and $SG$ the specific gravity:

$$Q = C_v \sqrt{\frac{\Delta p}{SG}} \quad\Rightarrow\quad \Delta p = SG \left(\frac{Q}{C_v}\right)^2$$

**Compressed-air flow (ISO 6358 model).** With absolute pressures $p_1$ (upstream) and $p_2$ (downstream), sonic conductance $C$, critical pressure ratio $b$, reference density $\rho_0$ and temperatures $T_0$ (reference) and $T_1$ (upstream):

Choked flow ($p_2/p_1 \le b$):

$$q_m = C \, p_1 \, \rho_0 \sqrt{\frac{T_0}{T_1}}$$

Subsonic flow ($p_2/p_1 > b$):

$$q_m = C \, p_1 \, \rho_0 \sqrt{\frac{T_0}{T_1}} \sqrt{1 - \left(\frac{p_2/p_1 - b}{1 - b}\right)^2}$$

#### Installation Rules

1. **Restrain the housing against rotation** with an anti-rotation arm, torque pin or the supplied mounting feature, but do not over-constrain it.
2. **Use flexible hoses** on the stationary side. Rigid piping transmits misalignment, thermal growth and vibration as side loads on the bearings and seals.
3. **Align the rotor concentrically** with the rotating member using pilots or a compliant coupling. Observe the manufacturer's runout and angular misalignment limits.
4. **Keep the rotor supported by the process shaft** if the union is shaft-mounted. The union's bearings should not carry tool loads.
5. **Flush new circuits** before connecting the union to remove debris.
6. **Observe orientation requirements** (for example, drain or weep ports facing down).
7. **Isolate pressure spikes** with accumulators or relief where valves switch rapidly.
8. **Protect from the process environment** (chips, spatter, coolant mist) with shields or air purge.

#### Vacuum-Specific Considerations

- Specify leak rate at the operating vacuum level, not only at pressure.
- Use short, large-bore passages. Vacuum conductance falls steeply with small diameters.
- Non-contact or ferrofluidic seals suit low-particle, low-friction needs, while PTFE or elastomer seals suit general gripper vacuum.
- Place a check valve or vacuum reservoir near the gripper so a momentary leak does not drop the part.

**Key Points (Rotary Unions)**

- Match seal type to media, speed and cleanliness.
- Never use the union as a structural member; route flexible hoses and restrain rotation.
- Verify PV, pressure drop (or conductance), drag torque and leakage against the datasheet.
- Avoid dry running and coolant crystallization.

### Slip Rings

#### Operating Principle

In a contact slip ring, a conductive ring on the rotor is touched by one or more stationary brushes. Current flows through the sliding contact. Several rings and brushes are stacked on one axis to provide multiple independent circuits, separated by insulating material and sometimes shielding barriers.

#### Construction

- **Rings:** copper alloy, usually gold-, silver- or nickel-plated, on an insulating core. Ring grooves guide the brush.
- **Brushes:** precious-metal wire or fiber brushes (low current, low noise), graphite or metal-graphite brushes (higher current), or spring contacts.
- **Insulators and spacers:** isolate adjacent circuits and set creepage and clearance distances.
- **Housing and bearings:** carry the rotor; seals provide ingress protection (IP rating).
- **Cable exits:** flying leads or connectors on both stator and rotor sides.
- **Through-bore (optional):** a hollow center for hoses, shafts or an integrated rotary union.

#### Technology Types

| Type | Characteristics | Best for | Limitations |
| --- | --- | --- | --- |
| Conventional brush (graphite or metal-graphite) | Higher current capacity, low cost | Power circuits | Wear dust, higher and variable contact resistance |
| Precious-metal wire or fiber brush (gold-on-gold) | Low and stable contact resistance, low torque | Signals, sensors, communication | Limited current per circuit |
| Capsule | Compact barrel form, no bore | Small tools, light wrists | No through-bore |
| Through-bore | Hollow center | Passing hoses, shafts or a rotary union | Larger diameter and mass |
| Pancake (flat) | Very low axial height | Turntables, rotary tables | Larger diameter |
| Mercury-wetted (liquid-metal contact) | Very low, constant resistance and low torque | Low-noise analog circuits | Orientation and temperature limits; hazardous-material regulation |
| Fiber-optic rotary joint | Optical data across rotation | EMI-rich environments, high bandwidth | No power; alignment-sensitive |
| Rotary transformer (inductive) | Contactless AC power and data | Wear-free power transfer | Size, cost and power-rating limits |
| Capacitive or RF/mmWave data link | Contactless data | High-speed rotating data | Latency, interference, certification |

#### Electrical Performance Parameters

| Parameter | Meaning |
| --- | --- |
| Circuits | Number of independent rings |
| Current per circuit | Continuous rating, with derating |
| Voltage rating | Working voltage |
| Contact resistance | Resistance of the ring-brush interface (milliohm range for signal-grade designs; values vary) |
| Resistance variation (noise) | Change in resistance during rotation |
| Insulation resistance and dielectric strength | Isolation between circuits and to ground |
| Cross-talk | Coupling between adjacent circuits |
| Bandwidth and impedance | Signal quality for high-speed data |
| Rated speed (rpm) | Continuous and peak |
| Friction torque | Drag on the drive |
| Life | Often specified in revolutions; ranges are vendor-dependent |
| IP rating | Dust and liquid ingress protection (IEC 60529) |

#### Power and Voltage Drop

For a supply path that crosses two ring-brush interfaces (positive and return) with resistance $R_c$ each:

$$R_{loop} = 2 R_c$$



$$\Delta V = I \, R_{loop}$$



$$P_{loss} = I^2 R_{loop}$$

Paralleling $N$ rings per polarity divides the current and the effective resistance:

$$R_{loop} = \frac{2 R_c}{N}$$

Paralleling also improves reliability, because a momentary loss of one contact does not interrupt the circuit. Leave margin for derating at temperature and speed.

**Example (5 A, $R_c = 15\ \text{m}\Omega$):** one ring per polarity gives $\Delta V = 0.150\ \text{V}$ and $P_{loss} = 0.75\ \text{W}$. Two rings per polarity halve both values to $0.075\ \text{V}$ and $0.375\ \text{W}$.

#### Signal-Type Guidance

- **Digital I/O (24 V):** generally tolerant of contact noise, but add filtering or debounce if the controller treats short interruptions as faults.
- **Analog sensors and strain-gauge force-torque sensors:** very sensitive to contact-resistance variation. Prefer digitizing on the rotating side and sending digital data, or use signal-grade (gold-on-gold or liquid-metal) circuits.
- **Encoders and servo feedback:** use shielded circuits rated for the signal frequency; verify cross-talk and bandwidth.
- **Industrial Ethernet, EtherCAT and PROFINET:** require twisted-pair-capable channels with controlled impedance (nominally 100 Ω differential) and shielding. Use slip rings specified for the intended protocol and data rate. A brief contact interruption can cause lost frames and watchdog timeouts, so monitor link-error counters.
- **CAN, RS-485 and USB:** similar impedance and shielding considerations; confirm vendor support for the specific bus.
- **Safety signals (E-stop, safe torque off, guard interlocks):** intermittency may cause nuisance trips. Use redundant paralleled contacts, dual-channel wiring and validate the design against the applicable machinery-safety standards (see Safety and Standards below).
- **Inductive loads (valve coils, brakes):** use suppression (flyback diodes or RC snubbers) to limit arcing at the brushes.

#### Contactless Alternatives

Contactless couplers eliminate brush wear:

- **Rotary transformers** transfer AC power (and sometimes data) magnetically across an air gap.
- **Optical rotary joints** carry high-bandwidth data over fiber.
- **Capacitive, RF or mmWave links** carry data without contact.

Their trade-offs include size, cost, power limits, EMC compliance and, for some, added latency. Hybrid solutions use a small contact slip ring for power and a contactless link for high-speed data.

#### Installation and EMC Practices

1. Route power and signal circuits to separate ring groups or separate modules.
2. Terminate shields at one end or per the vendor's grounding guidance, and use dedicated shield rings.
3. Keep the rotating-side cable short and strain-relieved, and use flexible, torsion-rated cable for rotating leads.
4. Observe minimum bend radii and avoid tension in the rotating leads.
5. Keep wiring compliant with IEC 60204-1 for machine electrical equipment.
6. Seal against coolant, oil and conductive dust. Contamination causes noise and bridging between rings.

**Key Points (Slip Rings)**

- Choose contact material by signal type: precious-metal for signals, graphite or metal-graphite for power.
- Parallel rings for current and redundancy; compute voltage drop and heating.
- Digitize sensitive analog signals before the ring.
- Treat industrial Ethernet and safety circuits as special cases requiring vendor-rated channels and monitoring.

### Hybrid and Integrated Rotary Joints

Electro-fluidic rotary joints combine a multi-passage union and a multi-circuit slip ring in one body. Benefits include a shorter stack height, one mounting interface, one alignment set and a unified through-bore. Drawbacks include a single point of failure, higher replacement cost and sometimes constrained passage and circuit counts. A modular approach (separate union and slip ring stacked on a common bore) allows independent replacement and selection.

### Integration with the Robot

#### Mass, Inertia and Torque Budget

The joint adds mass and moment of inertia to the wrist payload:

$$m_{total} = m_{tool} + m_{joint} + m_{workpiece}$$

For a solid cylinder, the inertia about its own axis is:

$$J_{add} = \tfrac{1}{2} m r^2$$

and for a hollow cylinder:

$$J_{add} = \tfrac{1}{2} m \left(r_o^2 + r_i^2\right)$$

If the joint is offset from the flange axis, add the parallel-axis term $m d^2$. Add the joint's friction torque $T_f$ (union seal drag plus slip ring brush friction) to the load torque on whichever motor turns it. Check the totals against the robot manufacturer's allowable payload, load moments and wrist inertia.

#### Mechanical Considerations

- **Stack height:** extra length moves the tool center point (TCP) outward and increases bending moment on the wrist.
- **Flange pattern:** use an adapter plate that matches the robot flange standard (commonly ISO 9409-1) and keep pilots tight for concentricity.
- **Cable and hose management:** place strain relief on the stationary side. Keep the rotating side as short as possible.
- **Collision protection:** a breakaway or compliance device can protect the joint in a crash, and the joint's housing should not be the part that absorbs impact.

#### Controls Considerations

- **Interlocks:** prevent rotation without media flow when the datasheet requires it, and prevent over-speed.
- **Diagnostics:** monitor pressure decay, vacuum level, flow, link-error counters and (where available) temperature.
- **Rotation tracking:** if the tool rotates independently of the robot axes, track the cumulative angle in the PLC or robot controller to schedule maintenance and detect slip.

#### Hazardous Locations

Brush arcing is an ignition source. In paint booths or other classified hazardous areas, use certified designs, such as contactless transfer or equipment rated for the specific classification. Do not install general-purpose slip rings in explosive atmospheres.

### Selection Workflow

```mermaid
flowchart TD
    A{"Tool rotates continuously or beyond allowable J6 or umbilical twist?"} -->|No| B["Use dress pack or umbilical with a defined twist budget"]
    A -->|Yes| C{"What must cross the rotating interface?"}
    C -->|Fluids, gas or vacuum| D["Rotary union"]
    C -->|Power or signals| E["Slip ring or contactless coupler"]
    C -->|Both| F["Hybrid electro-fluidic joint or stacked union plus slip ring"]
    D --> G["Check media, pressure, speed, leak rate, seal material, passage count"]
    E --> H["Check current per circuit, voltage, signal type, noise, speed, life"]
    F --> G
    F --> H
    G --> I["Validate mass, torque, envelope, mounting, flexible hoses, anti-rotation"]
    H --> I
    I --> J["Commission, test and plan preventive maintenance"]
```

### Worked Example: Continuous-Rotation Deburring End-Effector

**Requirements**

| Item | Requirement |
| --- | --- |
| Rotation | Continuous, 120 rpm |
| Coolant | 8 L/min at 5 bar, allowable pressure drop 0.5 bar |
| Air | 6 bar, for purge and blow-off |
| Power | 24 VDC, 4 A |
| Network | EtherCAT (100BASE-TX) |
| I/O | 8 digital signals plus common |
| Safety | 2 dual-channel circuits |

**Rotary union sizing**

- Passages needed: 2 (coolant, air).
- Pressure rating: choose at or above 1.5 times the working pressure (at least 8 bar for coolant), confirmed against vendor limits and pressure spikes.
- Required flow coefficient for coolant. Converting 8 L/min to about 2.11 gpm and 0.5 bar to about 7.25 psi:

$$C_v \ge \frac{Q}{\sqrt{\Delta p / SG}} = \frac{2.11}{\sqrt{7.25}} \approx 0.78$$

- Face speed and PV check for an assumed mean face diameter of 25 mm and contact pressure of 0.5 MPa:

$$v_s = \frac{\pi \cdot 0.025 \cdot 120}{60} \approx 0.157\ \text{m/s}$$



$$PV = 0.5 \cdot 0.157 \approx 0.079\ \text{MPa} \cdot \text{m/s}$$

Confirm this against the face-pair PV limit in the datasheet.

- Add filtration for the coolant and interlock rotation with coolant flow.

**Slip ring sizing**

| Function | Circuits |
| --- | --- |
| 24 V power (2 rings per polarity for margin) | 4 |
| EtherCAT (2 twisted pairs, with a shield ring) | 5 |
| Digital I/O (8 signals plus common) | 9 |
| Safety (2 dual-channel circuits) | 4 |
| Subtotal | 22 |
| Spare margin (about 20%) | about 5 |
| Total | about 27, so select the next standard size (for example, 30 circuits) |

Specify a module that supports 100BASE-TX with shielding for the Ethernet channels, and separate it physically from power circuits.

**Integration checks**

- Add the mass and inertia of the union and slip ring to the tool payload and confirm against robot limits.
- Add drag torque to the spindle or rotating-axis motor load.
- Route flexible hoses on the stationary side and restrain the housing with an anti-rotation arm.
- Add suppression across any inductive loads.

### Calculator Script

**Example**

```python
import math

def face_pv(mean_diameter_m, rpm, contact_pressure_pa):
    v = math.pi * mean_diameter_m * rpm / 60.0
    return v, contact_pressure_pa * v / 1e6  # MPa*m/s

def pressure_thrust(pressure_pa, bore_m):
    area = math.pi * bore_m ** 2 / 4.0
    return pressure_pa * area  # newtons

def liquid_dp_bar(q_lpm, cv, sg=1.0):
    q_gpm = q_lpm / 3.78541
    dp_psi = sg * (q_gpm / cv) ** 2
    return dp_psi * 0.0689476

def slip_ring_loss(i_amps, r_contact_ohm, n_parallel=1):
    r_loop = 2.0 * r_contact_ohm / n_parallel
    return i_amps * r_loop, i_amps ** 2 * r_loop  # volts, watts

def iso6358_flow(c_dm3_s_bar, b, p1_bar_abs, p2_bar_abs, t1_over_t0=1.0):
    ratio = p2_bar_abs / p1_bar_abs
    base = c_dm3_s_bar * p1_bar_abs / math.sqrt(t1_over_t0)
    if ratio <= b:
        return base  # choked flow
    return base * math.sqrt(1.0 - ((ratio - b) / (1.0 - b)) ** 2)

v, pv = face_pv(0.020, 300, 0.3e6)
print(f"Face speed: {v:.3f} m/s, PV: {pv:.4f} MPa*m/s")
print(f"Pressure thrust: {pressure_thrust(0.7e6, 0.010):.1f} N")
print(f"Coolant drop: {liquid_dp_bar(8, 0.5):.2f} bar")
for n in (1, 2):
    dv, p = slip_ring_loss(5, 0.015, n)
    print(f"{n} parallel ring(s): drop {dv:.3f} V, loss {p:.3f} W")
print(f"Air flow: {iso6358_flow(1.2, 0.35, 7.0, 6.5):.2f} dm3/s ANR")
```

**Output**

```text
Face speed: 0.314 m/s, PV: 0.0942 MPa*m/s
Pressure thrust: 55.0 N
Coolant drop: 1.23 bar
1 parallel ring(s): drop 0.150 V, loss 0.750 W
2 parallel ring(s): drop 0.075 V, loss 0.375 W
Air flow: 3.83 dm3/s ANR
```

The final line is about 230 L/min at ANR (standard reference atmosphere) conditions. All inputs are illustrative and must be replaced with datasheet values.

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Fluid weeping at the vent or drain port | Worn or scored seal faces, dry running, crystallized coolant | Replace the seal or union; filter media; avoid dry running |
| Pressure or vacuum decay between cycles | Passage-to-passage leakage, seal wear | Perform a decay test per passage; replace seals |
| Bearing noise or heat | Side loads from rigid piping, misalignment, contamination | Switch to flexible hoses; realign; replace bearings |
| Rotor seizure or high drag torque | Contamination, swollen seals, over-tight mounting | Check media compatibility; relax the mounting; replace the union |
| Intermittent signal or fieldbus dropouts | Brush contamination, wear, worn plating, vibration | Clean or replace the slip ring; add redundant circuits; check shielding |
| High or varying contact resistance | Oxidation, fretting, contamination | Verify with four-wire measurement; replace or service |
| Short between adjacent rings | Conductive wear debris or coolant ingress | Seal and clean; replace; improve ingress protection |
| Arcing or burned contacts | Inductive load without suppression, overload | Add suppression, reduce current, parallel rings |
| Overheating | Overcurrent, poor derating, bearing friction | Verify current per circuit; improve cooling |
| EMI or cross-talk | Poor shielding or grounding | Separate groups; verify shield terminations |

### Commissioning, Testing and Maintenance

1. **Visual and mechanical check:** verify mounting, alignment, hose routing and anti-rotation.
2. **Leak testing:** use pressure-decay or vacuum-decay tests for each passage and between passages, at the rated working pressure.
3. **Electrical continuity and resistance:** measure per circuit with a four-wire method, and measure at multiple rotor angles.
4. **Insulation test:** perform it with electronics disconnected and within the vendor's voltage limits.
5. **Rotation test:** run at rated speed and monitor resistance variation, signal integrity and (for networks) error counters.
6. **Thermal check:** measure housing temperature under load.
7. **Run-in:** follow the vendor's run-in procedure, since brushes and seals may need bedding.
8. **Preventive maintenance:** schedule inspection and replacement by revolutions or hours. Track leakage, resistance, noise, drag torque and error counters as condition indicators.

### Safety and Standards

Relevant standards and frameworks (confirm editions and applicability for the specific project):

- **ISO 10218-1 and ISO 10218-2:** industrial robot and robot-system safety.
- **ISO 13849-1:** safety-related parts of control systems (relevant to safety circuits through slip rings).
- **IEC 60204-1:** electrical equipment of machines.
- **ISO 4414:** pneumatic fluid power safety requirements.
- **ISO 6358:** flow-rate characteristics of pneumatic components.
- **ISO 8573-1:** compressed-air purity classes.
- **IEC 60529:** ingress protection (IP) ratings.
- **Hazardous-location standards (such as ATEX or IECEx):** where explosive atmospheres exist.
- **RoHS and local hazardous-substance rules:** relevant to mercury-wetted devices.

Hazards to control include pressurized fluid release, hot coolant, electrical shock at exposed rings or terminals, entanglement at rotating parts, arc ignition in hazardous atmospheres, and unintended motion if a safety circuit is interrupted. Include the rotary joint in the machine's risk assessment.

### Best Practices Summary

**Key Points**

- Decide first whether a rotary joint is needed by comparing the required rotation to the allowable twist.
- Choose a union by media, pressure, speed, leakage, passage count and seal type, and size by flow coefficient or conductance.
- Choose a slip ring by circuits, current, signal type, contact material, noise, protocol support and ingress protection.
- Use flexible hoses and an anti-rotation restraint, and never load the joint structurally.
- Parallel contacts for power and safety; digitize sensitive analog signals before the ring.
- Budget the added mass, inertia and friction torque against the robot's limits.
- Monitor condition (leak decay, resistance, error counters) and schedule maintenance.
- In hazardous locations, use certified or contactless designs.

**Conclusion**

Rotary unions and slip rings are the enabling hardware for continuously rotating end-effectors. They remove the cable and hose wind-up that limits robot wrist rotation. Their success depends on matching seal and contact technology to the media, speed and signal requirements, then integrating them with attention to alignment, mass and torque budgets, electromagnetic and safety considerations, and maintenance.

**Related Topics**

- Hollow-wrist and dress-pack design for robot arms
- Robot tool changers and utility pass-through modules
- Pneumatic and vacuum gripper circuit design
- Industrial Ethernet signal integrity for rotating systems
- Contactless power and data transfer (rotary transformers, optical joints)
- Mechanical seal materials and tribology
- Condition monitoring and predictive maintenance for end-effectors
- Hazardous-location equipment (ATEX/IECEx) for robotic cells