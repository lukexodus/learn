## Utility Routing Through Robot Arms and Dress Packs

### Scope and Definitions

**Utility routing** is the engineering of how energy, fluids, and signals travel from a fixed supply point (control cabinet, air preparation unit, vacuum generator, coolant manifold) to a moving end-effector, across the joints of a robot arm.

A **dress pack** is the assembled, protected bundle of hoses, cables, conduits, clamps, brackets, and connectors that carries these utilities along the arm. It is "dressed" onto the robot the way a harness is dressed onto a vehicle.

A **tool changer** is a master/tool plate pair that lets the robot swap end-effectors automatically. Its pass-through modules hand over pneumatic, electrical, and signal utilities at the wrist.

**Key Points**

- Utilities must survive millions of bend, torsion, and tension cycles at the joints while keeping their electrical and fluid performance.
- The dress pack adds mass, inertia, and swept volume. These reduce effective payload, reach, and collision-free workspace.
- Routing is a kinematic design problem (joint ranges, loop lengths, bend radii) and a utility-engineering problem (voltage drop, pressure drop, EMC, fluid compatibility).

---

### Utility Categories and Typical Hardware

| Utility | Typical Medium/Signal | Common Hardware at the Arm | Main Routing Concern |
| --- | --- | --- | --- |
| Compressed air | 4–8 bar, filtered/dried | PU or nylon tubing, 4–10 mm OD; push-in fittings | Tube volume (response time), kinking, abrasion |
| Vacuum | Negative gauge pressure | Spiral-reinforced or thick-wall tubing, 6–12 mm ID or larger | Flow loss, collapse, evacuation time |
| Low-voltage power | 24 V DC | Flex-rated multi-core cable, M8/M12 connectors | Voltage drop, conductor fatigue |
| Digital I/O and sensors | 24 V DC signals, IO-Link | Shielded multi-pair cable, M12 | Crosstalk, shield termination |
| Industrial Ethernet/fieldbus | EtherCAT, PROFINET, EtherNet/IP | Flex-rated Cat5e/Cat6A, M12 D- or X-coded | Attenuation and bit errors under flexing |
| Servo/motor power and feedback | Power + encoder/resolver | Hybrid motor cable with shielded feedback pairs | EMI between power and feedback |
| Hydraulic | Commonly up to ~210 bar | Reinforced hoses, swivel couplings | Weight, leakage, bend radius, thermal expansion |
| Process (welding) | Power cable, shielding gas, wire liner, coolant supply/return | Integrated torch cable, liner conduit | Spatter, liner friction, wire feed consistency |
| Process (dispensing/painting) | Paint, solvent, adhesive, hazardous-area signals | Chemical-resistant hose, purged or intrinsically safe wiring | Chemical compatibility, explosion protection |

---

### Routing Architectures

There are four common ways to get utilities to the wrist.

1. **External dress pack.** Hoses and cables run on the outside of the arm, bundled in a protective sleeve and clamped at defined points. It is the simplest and most retrofit-friendly option.
2. **Hollow-wrist or through-arm routing.** Utilities pass through a hollow forearm and wrist, so the lines leave the arm only near the flange. Several arc-welding and handling robot families offer this, sometimes marketed as integrated dressing. Availability, bore size, and allowed payload vary by manufacturer and model.
3. **Flange-only connectors.** Some robots, especially collaborative models, supply only a small tool connector (a few power and I/O pins, sometimes a serial line) at the flange. Pneumatics and extra signals must be routed externally. [Unverified: pin counts and capabilities vary by model and firmware generation.]
4. **Rotary passages.** A rotary union passes fluids and a slip ring passes electricity across a continuously rotating joint, where cables would otherwise wind up. These are used on unlimited-rotation wrists, turntables, and dial-index tooling.

**Comparison**

| Architecture | Advantages | Disadvantages | Typical Fit |
| --- | --- | --- | --- |
| External dress pack | Low cost, flexible, easy to inspect and repair | Interference with fixtures and the part, swept volume, wear exposure, payload penalty | General handling, retrofits |
| Hollow wrist / through-arm | Compact, protected, repeatable path, low interference | Limited bore, higher robot cost, harder in-place servicing | Arc welding, tight cells, offline-programmed paths |
| Flange-only connector | Clean flange, plug-and-play for supported tools | Few utilities, external pneumatics anyway | Cobots with electric grippers |
| Rotary union / slip ring | Unlimited rotation | Seal wear, leakage, speed limits, added length | Continuous-rotation tools, turntables |

```mermaid
flowchart TD
    A["Utility inventory: media, pressure, current, signals"] --> B{"Does the tool need continuous rotation beyond the joint range?"}
    B -- "Yes" --> C["Rotary union and/or slip ring at the rotating joint"]
    B -- "No" --> D{"Are utilities many or high-bandwidth, and is the cell tight?"}
    D -- "Yes" --> E{"Does the robot offer a hollow wrist or through-arm bore?"}
    E -- "Yes" --> F["Hollow wrist / integrated dressing"]
    E -- "No" --> G["External dress pack with compact service loops"]
    D -- "No" --> H{"Only power and a few I/O lines?"}
    H -- "Yes" --> I["Flange tool connector plus short external air line"]
    H -- "No" --> G
    C --> J["Select tool changer pass-through modules"]
    F --> J
    G --> J
    I --> J
    J --> K["Compute loop lengths, bend radii, and voltage/pressure drops"]
    K --> L["Simulate, test, and define inspection intervals"]
```

---

### Kinematic Considerations per Axis

For a typical six-axis articulated arm, each joint stresses utilities differently.

| Joint | Motion | Dominant Stress on Utilities | Design Response |
| --- | --- | --- | --- |
| J1 (base rotation) | Large yaw sweep | Lateral drag, loop swing | Generous base loop, retractor or overhead support |
| J2 (shoulder) | Pitch of upper arm | Bending, length change | Slack loop at the shoulder, clamp before and after |
| J3 (elbow) | Pitch of forearm | Bending, pinch risk at the elbow | Junction box or bulkhead on the elbow housing |
| J4 (forearm roll) | Roll of forearm | Torsion of the forearm run | Hollow forearm, or torsion-rated cable with free length |
| J5 (wrist pitch) | Tilt of tool | Tight bending near the wrist | Larger radius loop, strain relief at the wrist |
| J6 (flange rotation) | Rotation of tool | Torsion, wind-up, cable "birdcaging" | Free torsion length, rotation limits, or rotary passage |

#### Bend Radius

Bend radius is specified as a multiple of the outer diameter $D$:

$$R_{min} = k \cdot D$$

The factor $k$ depends on the product (static or dynamic, tube or cable) and is given on the manufacturer's datasheet. Dynamic (repeatedly flexed) values are substantially larger than static (installed once) values. Never use the static value for a moving joint.

#### Torsion Length

Torsion-rated cables are specified with a maximum twist per unit length, $\omega_{max}$ in degrees per meter. The free length needed for a joint that rotates through a travel angle $\Delta\theta$ is:

$$L_{twist} = SF \cdot \frac{\Delta\theta}{\omega_{max}}$$

where $SF$ is a safety factor (commonly 1.2–1.5). Torsion ratings vary widely between products, so use the datasheet value for the specific cable.

This relation explains why J6 rotations of $\pm 360^\circ$ or more are difficult to dress. Either the cable run becomes very long, or the rotation must be limited in software, or a rotary passage is required.

#### Pneumatic Line Volume and Response

The air volume of a tube of inner diameter $d$ and length $L$ is:

$$V = \frac{\pi d^2}{4} L$$

Long lines between the valve and the actuator add volume that must be filled and exhausted on every cycle, which slows response. Mounting valves or a valve island on the forearm or on the tool shortens the critical run.

For pressure loss in steady flow, the Darcy–Weisbach relation gives a first estimate:

$$\Delta p = f \frac{L}{d} \frac{\rho v^2}{2}$$

with friction factor $f$, density $\rho$, and mean velocity $v$. For compressible flow in long lines, and for components such as fittings and valves, use manufacturer flow characteristics (for example, sonic conductance $C$ and critical pressure ratio $b$ from ISO 6358) instead of this incompressible estimate.

#### Electrical Voltage Drop

For a DC supply with a go-and-return conductor pair of length $L$ and cross-section $A$:

$$\Delta V = I \cdot \frac{2 \rho L}{A}$$

Copper resistivity is about $0.0172\ \Omega\,\text{mm}^2/\text{m}$ at 20 °C and rises by roughly 0.39 % per kelvin, so hot environments such as welding cells need a temperature correction.

---

### Illustration of a Typical External Dress Pack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" role="img" aria-labelledby="dp-title">
<title id="dp-title">Dress Pack Routing Along a Six-Axis Arm (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#f8f9fa" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#212529">Dress Pack Routing Along a Six-Axis Arm (svg_diagram)</text>
<line x1="40" y1="360" x2="420" y2="360" stroke="#495057" stroke-width="3" />
<rect x="90" y="320" width="110" height="40" fill="#6c757d" />
<rect x="115" y="270" width="60" height="50" fill="#868e96" />
<circle cx="145" cy="265" r="16" fill="#343a40" />
<line x1="145" y1="265" x2="300" y2="130" stroke="#adb5bd" stroke-width="28" stroke-linecap="round" />
<circle cx="300" cy="130" r="16" fill="#343a40" />
<line x1="300" y1="130" x2="500" y2="150" stroke="#ced4da" stroke-width="22" stroke-linecap="round" />
<circle cx="500" cy="150" r="12" fill="#343a40" />
<circle cx="545" cy="150" r="11" fill="#343a40" />
<rect x="560" y="140" width="25" height="20" fill="#495057" />
<rect x="585" y="136" width="24" height="28" fill="#212529" />
<rect x="609" y="134" width="46" height="32" fill="#339af0" />
<line x1="655" y1="140" x2="680" y2="140" stroke="#1971c2" stroke-width="5" />
<line x1="655" y1="160" x2="680" y2="160" stroke="#1971c2" stroke-width="5" />
<rect x="318" y="96" width="34" height="24" fill="#ffd43b" stroke="#e67700" stroke-width="2" />
<path d="M 100 315 C 55 250, 120 140, 270 100 C 330 80, 430 100, 500 120 C 525 70, 575 80, 590 134" fill="none" stroke="#f76707" stroke-width="4" stroke-dasharray="10 5" />
<circle cx="100" cy="315" r="6" fill="#d9480f" />
<circle cx="270" cy="100" r="6" fill="#d9480f" />
<circle cx="500" cy="120" r="6" fill="#d9480f" />
<circle cx="590" cy="134" r="6" fill="#d9480f" />
<text x="20" y="318" font-family="sans-serif" font-size="12" fill="#212529">A: base entry, J1 loop</text>
<text x="165" y="70" font-family="sans-serif" font-size="12" fill="#212529">B: upper-arm clamp</text>
<text x="300" y="68" font-family="sans-serif" font-size="12" fill="#212529">C: J3 junction / valve island</text>
<text x="440" y="60" font-family="sans-serif" font-size="12" fill="#212529">D: service loop for J4–J6 motion</text>
<text x="560" y="205" font-family="sans-serif" font-size="12" fill="#212529">E: tool changer interface</text>
<line x1="150" y1="400" x2="190" y2="400" stroke="#f76707" stroke-width="4" stroke-dasharray="10 5" />
<text x="198" y="404" font-family="sans-serif" font-size="12" fill="#212529">dress pack bundle (conduit with hoses and cables)</text>
<circle cx="480" cy="400" r="6" fill="#d9480f" />
<text x="492" y="404" font-family="sans-serif" font-size="12" fill="#212529">fixed clamp / strain relief point</text>
</svg>

**Reading the Diagram**

- Fixed clamps (A, B, C, E) define where the bundle is anchored, and the loops between them absorb joint motion.
- Placing a junction or valve island at C (the elbow region) lets one multi-line trunk feed several short, low-volume tool lines.
- The service loop at D provides slack for wrist motion and torsion, and must be sized to the bend radius and torsion length rules above.

---

### Dress Pack Components

- **Protective conduit and sleeves.** Corrugated polymer conduit, braided or woven abrasion sleeves, and spiral wrap. Welding cells use spatter-resistant materials such as silicone-coated glass fiber or similar.
- **Clamps and strain reliefs.** Fixed anchor points that prevent pulling at connectors and fittings and stop the bundle from migrating along the arm.
- **Brackets and mounting plates.** Often provided as arm-specific kits that attach to existing mounting points on the upper arm and forearm. Check that they do not exceed the robot's allowed load on those links.
- **Junction boxes and bulkhead connectors.** Convert a heavy multi-core trunk into modular connections, so a damaged tool-side section can be replaced without re-dressing the whole arm.
- **Valve islands and manifolds on the arm.** Reduce the length of pneumatic lines between valves and actuators.
- **Spring retractors and balancers.** Hold the loop away from the part and fixtures and keep tension roughly constant over the working range. They add attachment complexity.
- **Quick disconnects and swivel fittings.** Allow rapid replacement and add rotational compliance at selected points.
- **Tool changer pass-through modules.** Pneumatic ports, power modules, multi-pin signal modules, and Ethernet modules that mate automatically when the changer couples.
- **Labels and color coding.** Standardized identification of each line, which reduces reconnection errors during maintenance.

---

### Cable and Hose Selection

**Electrical cables**

- Use cables rated for continuous flexing, with fine-stranded conductors (high-class stranding) rather than standard installation cable.
- For rotation at J4 and J6, select torsion-rated types and size the free length as above.
- For fieldbus and Ethernet, use flex-rated variants and verify the connector coding (for example, M12 D-coded for 100 Mbit/s, X-coded for gigabit and above).
- Choose jacket materials for the environment: oil, coolant, weld spatter, UV, or cleaning chemicals.
- Select shielding for the EMC environment. Braided shields generally survive flexing better than foil-only shields.

**Pneumatic tubing**

- Polyurethane is flexible and common. Nylon is stiffer but more resistant to abrasion and temperature. PTFE or other fluoropolymers suit high temperature or aggressive chemicals.
- Choose the inner diameter for flow, and the outer diameter for bend radius and weight. Larger diameters flow better but are stiffer and heavier.
- Use spiral-reinforced or thick-wall tubing for vacuum so it does not collapse.

**Hydraulic hoses**

- Select a hose rated for the working pressure with the safety margin the manufacturer specifies, and respect the dynamic bend radius and permitted twist for that hose construction.
- Hydraulics on a moving arm add weight, leakage risk, and thermal considerations. Where practical, consider electric actuation at the tool. The standard safety guidance for hydraulic systems on machinery is in ISO 4413.

---

### Electrical and EMC Practices

- **Segregate** power and motor cables from sensor, fieldbus, and encoder lines. If they must share a conduit, use shielded cables and keep the shields terminated properly.
- **Terminate shields** 360° at connectors and bulkheads, rather than with long pigtail drain wires, which perform poorly at high frequency.
- **Bond grounds** consistently along the arm so shield currents have a defined path.
- **Use twisted pairs** for differential signals and keep pairs intact up to the connector.
- **Watch for process noise.** High-frequency arc ignition and large inductive loads can couple into nearby signal lines. Add distance, shielding, or filtering as needed.
- **Plan safety circuits.** Emergency stop and safety signals should follow the wiring and category requirements of the applicable machinery standards (for example, IEC 60204-1), and be physically distinguishable.
- **IO-Link** links are typically limited to about 20 m, and **industrial Ethernet** segments to about 100 m for copper. Flex cable loss counts against these budgets.

---

### Tool Changer Utility Handoff

**Key Points**

- **Coupling sequence.** A well-designed system verifies that the master and tool plates are locked before enabling air and power. Locked-state sensors are normally part of the changer.
- **Decoupling sequence.** Depressurize or isolate lines first, and de-energize power circuits before uncoupling, so that connectors are not hot-plugged under load.
- **Valve behavior at pass-through ports.** Ports with integral check or shutoff valves prevent air dump when the tool is released, but they add flow restriction.
- **Fail-safe gripping.** On loss of air or power, a gripper should hold or release the part according to the risk assessment. Spring-return, mechanical locking, or check valves are the usual means.
- **Signal allocation.** Reserve spare pins for future sensors, and keep a documented pin map for every tool.

**Example: Signal Module Pin Allocation (illustrative)**

| Pin | Function | Notes |
| --- | --- | --- |
| 1 | +24 V DC (logic) | Fused at the controller |
| 2 | 0 V | Common return |
| 3 | Gripper open sensor | PNP, 24 V |
| 4 | Gripper closed sensor | PNP, 24 V |
| 5 | Part-present sensor | PNP, 24 V |
| 6 | Valve A coil | Driven from a valve driver output |
| 7 | Valve B coil | Driven from a valve driver output |
| 8 | Tool ID bit 0 | Digital tool recognition |
| 9 | Tool ID bit 1 | Digital tool recognition |
| 10 | Shield / PE | Bonded at the master side |

---

### Process-Specific Considerations

**Arc welding**

- The torch cable typically bundles weld current, shielding gas, and often coolant, plus a wire-feed liner.
- Wire feed through the arm is sensitive to liner friction and curvature. Minimize tight bends and keep the feeder close to the wrist where possible.
- Spatter exposure favors hollow-wrist designs or protective covers on external dress packs.

**Dispensing and painting**

- Chemical compatibility and cleanliness of hose materials are critical, and so are hazardous-area requirements for electrical equipment.
- Where a hazardous atmosphere is possible, use equipment and wiring that carry the appropriate explosion-protection certification for the region.

**Vacuum handling**

- Larger diameters and shorter runs shorten evacuation and release times, and put the vacuum generator as close to the tool as practical.
- Filters protect the vacuum source from dust and fluid carried through the lines.

**Machine tending**

- Coolant and chips challenge hoses and connectors. Choose coolant-resistant jackets and protective sleeves, and keep connectors above likely fluid accumulation.

---

### Worked Design Example

**Scenario.** A pick-and-place tool for a six-axis arm uses a vacuum gripper with two sensors and a valve. Utilities required: 6 mm OD air supply, 8 mm OD vacuum line, 24 V power, 10 digital I/O lines, and an Ethernet link for a tool-side smart camera. The J6 axis must rotate through $\pm 270^\circ$, and the selected torsion-rated cable is specified at $\omega_{max} = 180^\circ/\text{m}$.

**Design choices**

1. Use an external dress pack with a junction at the forearm. This keeps the tool-side lines short.
2. Select a tool changer with pneumatic, signal, and Ethernet modules.
3. Mount a valve island at the forearm junction, so the final pneumatic run to the tool is short.
4. Size loops from the bend radius and torsion length rules, and verify voltage drop.

**Calculation script**

```python
import math

def torsion_length(travel_deg, rating_deg_per_m, sf=1.25):
    """Free cable length needed for a given rotation range."""
    return sf * travel_deg / rating_deg_per_m

def min_bend_radius(od_mm, factor):
    """Minimum dynamic bend radius from the manufacturer's factor."""
    return od_mm * factor

def dc_voltage_drop(current_a, one_way_len_m, area_mm2,
                    temp_c=20.0, rho20=0.0172, alpha=0.00393):
    """Voltage drop over a go-and-return copper conductor pair."""
    rho = rho20 * (1 + alpha * (temp_c - 20.0))
    resistance = 2 * rho * one_way_len_m / area_mm2
    return current_a * resistance

def tube_volume_ml(inner_dia_mm, length_m):
    """Internal air volume of a tube in millilitres."""
    d = inner_dia_mm / 1000.0
    return math.pi * d**2 / 4.0 * length_m * 1e6

print(f"Torsion free length: {torsion_length(270, 180):.3f} m")
print(f"Min dynamic bend radius (12 mm cable, k=10): {min_bend_radius(12, 10):.1f} mm")
drop = dc_voltage_drop(5.0, 3.0, 1.0, temp_c=50.0)
print(f"Voltage drop: {drop:.3f} V ({100*drop/24:.2f} % of 24 V)")
print(f"Air volume (6 mm ID x 3 m): {tube_volume_ml(6, 3):.1f} mL")
```

**Output**

```text
Torsion free length: 1.875 m
Min dynamic bend radius (12 mm cable, k=10): 120.0 mm
Voltage drop: 0.577 V (2.40 % of 24 V)
Air volume (6 mm ID x 3 m): 84.8 mL
```

**Interpretation**

- A 1.875 m free length for J6 torsion is long for a compact tool. Practical options are to limit J6 rotation in the program, choose a cable with a higher torsion rating, or move to a rotary passage. Which is best depends on cycle time, tool geometry, and maintenance policy.
- A 2.4 % drop on a 24 V supply is generally acceptable for logic, but check each load's minimum voltage, since supply tolerance and connector resistance add to the drop.
- 84.8 mL of tube volume per 3 m run is a substantial fraction of the working volume of a small gripper cylinder, which supports mounting the valve close to the tool.

---

### Failure Modes and Mitigations

| Failure Mode | Typical Cause | Mitigation |
| --- | --- | --- |
| Conductor fatigue breaks | Bend radius too small, static-rated cable in a dynamic zone | Use dynamic-rated cable, increase loop radius, add strain relief |
| Cable "birdcaging" or corkscrew | Insufficient free length under torsion | Increase length, use torsion-rated cable, limit J6 rotation |
| Jacket abrasion or cut-through | Rubbing on the arm, fixtures, or sharp edges | Protective sleeve, re-route, add standoffs |
| Hose kinking or collapse | Excessive bend, vacuum on thin-wall tubing | Larger radius, reinforced tube, correct tube class |
| Fitting pull-out or leakage | Tension at the connector, no strain relief | Clamp near the fitting, correct tube cut and insertion |
| Intermittent signals | Broken shield, ground discontinuity, EMI | Re-terminate shield, separate power and signal, filtering |
| Connector degradation | Vibration, contamination, repeated cycles | Locking connectors, sealing caps, scheduled replacement |
| Thermal damage | Proximity to weld or hot parts | Heat-resistant sleeve, heat shield, distance |
| Pinch or snag in the cell | Loop swing beyond the planned envelope | Simulation, dress pack envelope check, retractor |

**Inspection and replacement**

- Dress packs are wear items. Define visual inspection intervals and a replacement policy from the cycle count and the manufacturer's flex-life data. Actual service life depends strongly on the program, speeds, and environment. [Inference: tracking the number of cycles at the worst-case joint orientation gives a better replacement schedule than calendar time alone.]
- Keep pre-assembled spare dress packs and spare tool-side sections for fast recovery.

---

### Commissioning and Verification

1. **Dry-run the full motion program** at reduced speed with the dress pack installed, and look for tension, twisting, snagging, and contact with fixtures.
2. **Check extreme poses.** Drive each joint through the extremes it will actually use, and check loop length at each end.
3. **Simulate where possible.** Some offline programming and digital twin packages include cable or hose simulation. [Unverified: availability and fidelity vary by product and version.] Treat results as a guide and confirm on the real robot.
4. **Measure electrical performance.** Verify supply voltage at the tool under load, and check fieldbus diagnostics (error counters, link quality) while the robot moves.
5. **Measure pneumatic performance.** Check pressure at the tool during cycling, and measure actuation times at the real tube lengths.
6. **Document** the final routing, clamp positions, loop lengths, and part numbers for repeatable replacement.

---

### Standards and Safety

- **ISO 10218-1 and ISO 10218-2** cover safety requirements for industrial robots and robot systems, and apply to the whole cell including its tooling.
- **ISO/TS 15066** gives guidance for collaborative operation. Dress packs and tool cabling should be considered in the risk assessment because they can create pinch and entanglement hazards.
- **IEC 60204-1** (and, in North America, NFPA 79) address electrical equipment of machines, including cable selection, protection, and identification.
- **ISO 4414** (pneumatics) and **ISO 4413** (hydraulics) cover general safety requirements for fluid power systems.
- **ISO 9409-1** defines the mechanical interface flange of the robot, which determines where the dress pack terminates.
- Regional requirements apply for hazardous locations (for example, ATEX in Europe and NEC/CEC area classification in North America). Behavior and compliance obligations vary by jurisdiction and product, so confirm with the manufacturer and local authorities.

---

### Conclusion

Utility routing is a joint-by-joint compromise between mechanical life, electrical and fluid performance, and workspace interference. A reliable design starts from the utility inventory, chooses an architecture (external, hollow wrist, flange-only, or rotary), and then sizes loops from bend radius and torsion rules. It validates voltage and pressure drops, and finishes with commissioning checks and an inspection plan based on actual cycle counts.

**Related Topics**

- Rotary unions, slip rings, and fiber-optic rotary joints
- Tool changer module selection and utility pass-through design
- Pneumatic circuit design and valve placement for end-effectors
- Vacuum generator sizing and vacuum line design
- Industrial Ethernet cabling and EMC for moving machinery
- Hollow-wrist robot selection and integrated dress pack options
- Cable and hose life estimation and predictive maintenance
- Offline simulation of dress pack behavior and virtual commissioning
- Hazardous-area robot design (painting and dispensing)
- Collision and entanglement risk assessment for tooling cabling