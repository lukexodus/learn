## Vacuum and Magnetic Gripping


### Overview

Vacuum and magnetic grippers are **non-mechanical-jaw end effectors** that hold a workpiece through a field or pressure differential acting on a surface, rather than by clamping around it. They are single-sided (access from one face only), fast to actuate, and easy to integrate, which makes them dominant in palletizing, sheet-metal handling, packaging, logistics piece-picking, and machine tending.

**Key Points**

- Vacuum grippers exploit the pressure difference between ambient atmosphere and a reduced-pressure cavity to generate holding force normal to the surface.
- Magnetic grippers exploit magnetic flux through a ferromagnetic workpiece to generate attractive force.
- Both are *surface-contact, single-side-access* technologies, so they suit parts with a flat or gently curved accessible face.
- Both have characteristic failure modes (leakage, air-gap, residual magnetism) that must be addressed in system design.

### Vacuum Gripping Fundamentals

#### Physical Principle

A suction cup pressed against a surface and evacuated develops a pressure differential $\Delta P = P_{atm} - P_{cup}$ across the sealed area. The theoretical holding force is:

$$F_{theoretical} = \Delta P \cdot A$$

where $A$ is the effective sealed area (not the cup's outer diameter). For a circular cup of effective diameter $d$:

$$A = \frac{\pi d^2}{4}$$

**Example (unit check):** a 50 mm cup at 60 kPa vacuum (gauge, i.e., $\Delta P = 60\,\text{kPa}$):

$$A = \frac{\pi (0.05)^2}{4} = 1.963 \times 10^{-3}\,\text{m}^2, \qquad F = 60{,}000 \times 1.963 \times 10^{-3} \approx 117.8\,\text{N}$$

Note that even a perfect vacuum ($\Delta P \approx 101.3\,\text{kPa}$ at sea level) is an upper bound; practical industrial systems operate at roughly 40–90 kPa below atmospheric depending on generator type and cup design. Achievable vacuum depends on altitude and weather, since the available $P_{atm}$ varies.

#### Safe Holding Force and Safety Factor

Real holding capacity must account for acceleration, orientation, and surface condition:

$$F_{required} = m \cdot (g + a) \cdot S$$

for a vertical (cup axis parallel to gravity, load hanging) lift, where $S$ is the safety factor. For loads that can slide laterally (cups on a vertical wall, or horizontal acceleration with the workpiece hanging below), friction governs:

$$F_{shear} = \mu \cdot F_{normal}, \qquad F_{normal} = \Delta P \cdot A$$

so shear capacity is $\mu \Delta P A$ and must exceed $m\sqrt{g^2 + a^2}\cdot S$ in the worst-case direction.

**Common practice (guideline, varies by manufacturer and standard):**

| Condition | Typical Safety Factor $S$ |
| --- | --- |
| Horizontal pick, smooth, dry, non-porous | 1.5–2 |
| Vertical (side) pick relying on friction | 2–4 |
| Fast motion, oil/wet surfaces, porous parts | 3–4 or higher |
| Human-safety-relevant lifting devices | Per applicable standards (often ≥ 2 and often higher) |

Always consult the cup manufacturer's data and the applicable machinery safety standards for your jurisdiction.

### Vacuum Generation Methods

#### 1. Venturi (Ejector) Generators

Compressed air flows through a converging–diverging nozzle, creating a low-pressure region (Bernoulli/entrainment effect) that draws air from the cup circuit.

- **Advantages:** no moving parts, compact, lightweight (mountable on the end effector, minimizing hose volume and response time), inexpensive, tolerant of dirty environments, fast release via blow-off.
- **Disadvantages:** continuous compressed-air consumption while generating vacuum (unless an air-saving function shuts it off), noise, limited maximum vacuum level (typically ~85–90% for single-stage; multi-stage ejectors favor flow at lower vacuum levels).
- **Air-saving circuits:** a vacuum switch with a check valve shuts off compressed air once the setpoint is reached and re-enables it if vacuum decays below a hysteresis threshold.

#### 2. Vacuum Pumps and Blowers

| Type | Typical Vacuum | Typical Flow | Best For |
| --- | --- | --- | --- |
| Rotary vane (oil-free/oil-lubricated) | High (up to ~90%+) | Medium | Non-porous, sealed picks |
| Side-channel / regenerative blower | Low (~10–40 kPa) | Very high | Porous items: cardboard, bags, wood |
| Claw / screw pumps | Medium–high | High | Central systems, continuous duty |
| Diaphragm pumps | Medium | Low | Small, portable, light-duty |

- **Advantages:** energy-efficient for continuous or high-flow use, can serve many cups centrally.
- **Disadvantages:** heavier, typically mounted off the arm, so tubing adds volume and delay; maintenance of filters and vanes.

#### 3. Choosing Between Vacuum Level and Flow

A key design principle: **non-porous, sealed loads need high vacuum and low flow; porous or leaky loads need high flow and moderate vacuum.** Selecting a high-vacuum, low-flow ejector for corrugated cardboard will likely fail, since leakage collapses the vacuum level.

### Suction Cup Types and Materials

#### Geometries

| Type | Characteristics | Typical Use |
| --- | --- | --- |
| Flat cup | High lateral stability, strong holding on flat surfaces, low stroke | Sheet metal, glass, flat boxes |
| Bellows cup (1.5 to 5+ folds) | Compliant, height compensation, adapts to curved or inclined surfaces | Uneven, curved, fragile, or tilted parts; bags |
| Oval / elongated cup | Large area with narrow footprint | Long narrow parts, profiles, tubes |
| Deep (round) cup | Tolerates curved surfaces | Convex parts, tubes, bottles |
| Foam / sponge pad | Seals on rough, porous, textured surfaces | Cardboard, wood, rough castings, laser-cut sheets |
| Special/soft-lip cups | Very low contact pressure | Thin films, delicate electronics, wafers |
| Conductive (ESD-safe) cups | Dissipates charge | Electronics handling |

#### Elastomer Materials

| Material | Properties | Limitations |
| --- | --- | --- |
| Nitrile (NBR) | Good wear, oil resistance, economical | Limited ozone/weather and temperature range |
| Silicone | Food-grade options, wide temperature range, non-marking | Lower abrasion resistance |
| Polyurethane (PU) | Excellent abrasion/wear resistance | Can mark some surfaces, hydrolysis in humid/hot conditions |
| Natural rubber / EPDM | Good grip, weather resistance (EPDM) | Not oil-compatible (EPDM) |
| Fluoroelastomer (FKM/Viton) | High temperature, chemical resistance | Cost |
| Vulkollan / hard PU | Very high wear resistance | Reduced conformity |

Material choice should consider surface marking (non-marking variants for painted/finished surfaces), temperature, chemicals, abrasion, and food/pharma compliance, and cup hardness (Shore A) affects both seal compliance and lateral stiffness.

### Gripper Architecture and Components

#### Single-Cup vs. Multi-Cup Arrays vs. Foam Grippers

- **Single cup:** small parts, precise pick points.
- **Multi-cup arrays:** distribute load, resist torque on the workpiece; cups arranged around the center of gravity (CoG). Cup spacing and the polygon of support determine resistance to tipping/peeling moments.
- **Foam-surface (zone-controlled) grippers:** a plenum with a foam seal; sections are valve-gated so only the zones covered by a given box size are active. Common in depalletizing mixed-case loads.
- **Needle grippers:** a related technology using needles (not vacuum), mentioned here only as an alternative for porous/textile materials.

#### Pneumatic Circuit Elements

- **Vacuum generator** (ejector or pump connection)
- **Vacuum filter** (protects ejector/pump from particulates)
- **Check valve** (maintains vacuum if supply drops, giving a safety hold time)
- **Vacuum switch / pressure sensor** (confirms part presence/seal and monitors vacuum level)
- **Blow-off (release) valve** (breaks vacuum quickly, ejecting the part and clearing debris)
- **Compliance element** (spring-loaded plunger or flexible mount, to absorb height variation and protect the part and arm)

```mermaid
flowchart LR
    A[Compressed Air Supply] --> B[Pressure Regulator]
    B --> C[Solenoid Valve: Vacuum ON]
    C --> D[Venturi Ejector]
    D --> E[Vacuum Filter]
    E --> F[Vacuum Sensor / Switch]
    F --> G[Manifold]
    G --> H[Suction Cup 1]
    G --> I[Suction Cup 2]
    G --> J[Suction Cup N]
    B --> K[Solenoid Valve: Blow-Off]
    K --> G
    F -->|Vacuum OK signal| L[PLC / Robot Controller]
    L --> C
    L --> K
```

### Vacuum Gripper Design Procedure

1. **Characterize the workpiece:** mass, dimensions, CoG, surface finish, porosity, temperature, contamination (oil, dust, moisture), fragility, and flatness.
2. **Define motion profile:** maximum acceleration, jerk, and orientation changes (including emergency stop decelerations).
3. **Compute required holding force** with the safety factor, considering the worst-case load direction (normal vs. shear).
4. **Select cup type and size** to deliver that force at a *realistic* vacuum level (use the lower of the achievable vacuum and the leakage-limited vacuum).
5. **Determine the number and layout of cups** around the CoG for stability against tipping and torque.
6. **Size the vacuum generator** on flow (volume evacuated per unit time) and vacuum level, using leakage estimates for the application.
7. **Estimate response time:** the time to reach a safe vacuum level depends on the system volume and flow capacity.
8. **Plan release:** blow-off pulse duration and pressure must be tuned to avoid part displacement while clearing the cup.
9. **Add sensing and interlocks:** vacuum confirmation before motion; monitoring during transport.
10. **Validate empirically** across worst-case parts and surface conditions.

#### Evacuation Time Estimate

For a system volume $V$ evacuated by a generator with effective volumetric flow rate $Q$ (assumed constant, an idealization), the time to reach a target vacuum depends on the pressure ratio. A common isothermal approximation is:

$$t \approx \frac{V}{Q}\ln\left(\frac{P_{0}}{P_{target}}\right)$$

where $P_0$ is the initial absolute pressure and $P_{target}$ the target absolute pressure. This is a first-order estimate; real ejector flow typically decreases as vacuum deepens, so actual times will be longer. Manufacturer curves should be used for final sizing.

**Example:** $V = 0.2\,\text{L}$ (tubing + cups), $Q = 10\,\text{L/min}$ average, from $101.3\,\text{kPa}$ to $40\,\text{kPa}$ absolute (about 61 kPa gauge vacuum):

$$t \approx \frac{0.2}{10}\ln\left(\frac{101.3}{40}\right) = 0.02 \times 0.929 \approx 0.0186\,\text{min} \approx 1.1\,\text{s}$$

This is an idealized estimate; measured values may differ.

#### Leakage Considerations

For a leaky (porous or rough) surface, the steady-state vacuum is set by the balance between generator flow capacity and leakage flow. If leakage flow $Q_{leak}$ approaches the generator's capacity at the target vacuum, the vacuum level collapses. Hence for porous goods the correct response is a higher-flow generator and larger or foam-sealed contact areas, not a higher "maximum vacuum" rating.

### Vacuum Gripping: Practical Pitfalls and Mitigations

| Problem | Cause | Mitigation |
| --- | --- | --- |
| Part drops during acceleration | Insufficient safety factor, low shear capacity | Larger/more cups, higher-friction material, reduce acceleration |
| Slow pick cycle | Large system volume, undersized generator | Mount ejector near the cups, reduce tubing length/diameter |
| Part does not release | Residual vacuum, sticky surface | Active blow-off, check-valve and vent design |
| Cup wear and marking | Abrasion, contamination | Replace on schedule, choose non-marking compound |
| Vacuum loss on rough/porous surfaces | Leakage | Foam grippers, higher-flow generator |
| Contamination ingestion | Dust or liquids drawn into the system | Inline filters, separators, cup design with sealed lips |
| Peel (edge lifting) of flexible parts | Bending moments | Multiple cups, rigid backing support |
| Failure on power or air loss | No retained vacuum | Check valves, vacuum reservoir, safety-rated monitoring |

### Magnetic Gripping Fundamentals

#### Physical Principle

A magnetic gripper creates magnetic flux that passes through a ferromagnetic workpiece, closing a magnetic circuit between the gripper's poles. The attractive force scales with the square of flux density and the pole contact area. A common approximation of the pull force across an air gap is:

$$F \approx \frac{B^2 A}{2\mu_0}$$

where $B$ is flux density in the gap (T), $A$ is the pole area (m²), and $\mu_0 = 4\pi \times 10^{-7}\,\text{H/m}$. This is an idealized estimate per contact surface; real force depends on workpiece saturation, geometry, and leakage flux.

**Example (idealized):** $B = 1.0\,\text{T}$ over $A = 10\,\text{cm}^2 = 1\times10^{-3}\,\text{m}^2$:

$$F \approx \frac{(1.0)^2 \times 1\times10^{-3}}{2 \times 4\pi \times 10^{-7}} \approx 398\,\text{N}$$

Practical grippers deliver less because of air gaps, thin workpieces that saturate, and surface condition.

#### Factors Affecting Holding Force

- **Air gap:** force drops sharply with even small gaps (paint, scale, rust, oil, debris, curvature). Force falls roughly with the square of flux, and flux falls rapidly as the gap increases.
- **Workpiece thickness:** thin sheets saturate; the magnet may not couple fully, and the rated force assumes a minimum thickness (often several millimeters of steel).
- **Material:** low-carbon steel gives near-maximum rated force. Higher carbon content, alloy steels, cast iron, and especially stainless steel (many grades are weakly or non-magnetic) reduce holding force considerably. Non-ferromagnetic materials (aluminum, copper, brass, most austenitic stainless steel) cannot be gripped directly.
- **Surface finish and flatness:** ground, flat surfaces maximize contact.
- **Temperature:** permanent magnets lose strength with heating and can be permanently demagnetized above material-specific limits (Neodymium types are more temperature-sensitive than ferrite or samarium-cobalt).
- **Shear loading:** friction-limited; shear capacity is often a fraction of the rated normal pull force (commonly on the order of 20–30% for smooth steel, [Inference]: varies strongly with surface condition and should be verified by testing).

### Magnetic Gripper Technologies

#### 1. Electromagnetic Grippers

A coil wound around a ferromagnetic core generates the field when energized.

- **Advantages:** simple control; release is achieved by de-energizing; adjustable force through current control.
- **Disadvantages:** continuous power consumption and heat; **load is lost on power failure** unless a backup (battery, UPS, mechanical lock) is added; residual magnetism can hold parts after de-energizing (mitigated with a demagnetizing/reverse-pulse cycle).
- **Use cases:** heavy steel plates, scrap handling, billets, ingots.

#### 2. Permanent Magnet Grippers (Switchable / Mechanical)

A permanent magnet is shifted mechanically (rotating or sliding magnet, often pneumatic-actuated) between an "on" position (flux passes through the workpiece) and an "off" position (flux is short-circuited inside the gripper body).

- **Advantages:** no power needed to hold the load (fail-safe with respect to power loss); lower energy use; compact.
- **Disadvantages:** release relies on a mechanical/pneumatic actuator; a mechanical failure could leave the magnet on.

#### 3. Electro-Permanent Magnet (EPM) Grippers

An EPM combines a hard (permanent, e.g., NdFeB) magnet and a soft-switchable magnet (e.g., AlNiCo) in a coil. A short current pulse reverses the AlNiCo polarity, switching the flux path between "on" and "off" states.

- **Advantages:** holds with zero power in either state; only a brief pulse (milliseconds) is needed to switch; no moving parts; no heat generation during holding; fast cycle times.
- **Disadvantages:** higher cost; requires a pulse driver; strong dependence on air gap and workpiece thickness; power supply interruption *during* a switching pulse could leave an undefined state (design driver electronics accordingly).

#### Comparison

| Feature | Electromagnet | Switchable Permanent | Electro-Permanent (EPM) |
| --- | --- | --- | --- |
| Holds without power | No | Yes | Yes |
| Moving parts | None | Yes (magnet or actuator) | None |
| Power draw (holding) | Continuous | None (pneumatic if used) | None |
| Switching speed | Fast (coil inductance limited) | Medium | Very fast pulse |
| Residual magnetism risk | Moderate | Low | Low–Moderate |
| Force adjustability | Yes (current) | Limited | Limited (some designs offer partial states) |
| Typical cost | Low–Medium | Medium | Medium–High |

### Magnetic Gripper Design Considerations

1. **Verify workpiece magnetic properties** (permeability, saturation, thickness, coatings).
2. **Determine the effective air gap** under production conditions (scale, paint, oil).
3. **Use the manufacturer's force-vs-thickness-vs-air-gap curves** rather than the nominal rating.
4. **Apply a safety factor** (commonly 2–3 or more, with higher values for overhead handling or humans nearby; follow applicable standards).
5. **Account for shear forces:** use friction-based capacity or add mechanical locating features.
6. **Prevent multiple-sheet pickup:** thin sheet stacks can be lifted together because flux passes through several layers; countermeasures include sheet separators (fanning magnets, air knives, or controlled pole spacing) and sensors (thickness/double-blank detectors).
7. **Plan demagnetization and cleanliness:** chips, swarf, and filings adhere to the gripper face and cause air gaps and contamination of downstream processes.
8. **Consider electromagnetic compatibility and safety:** strong fields can affect pacemakers, magnetic media, hall sensors, and nearby ferrous tools; signage and exclusion zones are advisable.
9. **Thermal management:** monitor coil temperature for electromagnets; derate for heat.

### Sensing and Control

#### Vacuum Systems

- **Vacuum switches/analog sensors:** threshold or continuous measurement of vacuum level for part presence and seal quality.
- **Part-presence logic:** compare vacuum level against the *expected* values for "gripped," "released," and "leaking."
- **Pick-quality monitoring:** a gradual vacuum decay trend can indicate worn cups or imminent failure (predictive maintenance).

#### Magnetic Systems

- **Hall-effect sensors** or flux sensors in the gripper face to verify flux linkage and part presence.
- **Proximity/inductive sensors** for presence detection.
- **Weight or force/torque sensing** at the wrist to confirm load and double-pick detection.

#### Typical Control Sequence (Vacuum Pick-and-Place)

```mermaid
sequenceDiagram
    participant R as Robot Controller
    participant V as Vacuum Valve
    participant S as Vacuum Sensor
    participant B as Blow-Off Valve
    R->>R: Move to pre-pick pose
    R->>R: Approach with compliance until contact
    R->>V: Energize vacuum
    V-->>S: Vacuum builds
    S-->>R: Vacuum OK (above threshold) within timeout
    R->>R: Lift and transport
    S-->>R: Monitor vacuum continuously
    R->>R: Move to place pose
    R->>V: De-energize vacuum
    R->>B: Pulse blow-off
    S-->>R: Vacuum released (below release threshold)
    R->>R: Retract
```

#### Pseudocode Example

```python
# Vacuum pick routine with verification and fault handling.
# Illustrative only; adapt thresholds and timeouts to the specific system.

VACUUM_OK_KPA = 55.0         # gauge vacuum threshold for a safe grip
VACUUM_FAULT_KPA = 35.0      # below this during transport -> fault
PICK_TIMEOUT_S = 1.0
BLOWOFF_TIME_S = 0.15

def vacuum_pick(robot, gripper, pick_pose, lift_pose):
    robot.move_to(pick_pose.approach)
    robot.move_linear_until_contact(pick_pose.target, max_force_n=15.0)

    gripper.vacuum_on()
    if not gripper.wait_for_vacuum(VACUUM_OK_KPA, timeout=PICK_TIMEOUT_S):
        gripper.vacuum_off()
        robot.move_to(pick_pose.approach)
        raise PickError("Vacuum not achieved: no part, leak, or worn cup")

    robot.move_to(lift_pose, monitor=lambda: gripper.vacuum_kpa() >= VACUUM_FAULT_KPA)
    # If the monitor trips, the motion layer should stop and raise a fault.

def vacuum_place(robot, gripper, place_pose):
    robot.move_to(place_pose.approach)
    robot.move_linear_until_contact(place_pose.target, max_force_n=10.0)
    gripper.vacuum_off()
    gripper.blow_off(duration=BLOWOFF_TIME_S)
    robot.move_to(place_pose.retreat)
```

### Safety and Standards

- **Fail-safe design:** vacuum systems lose grip when supply is lost; use check valves and vacuum reservoirs for a controlled hold time, and design the work cell so a dropped load does not endanger personnel.
- **Magnetic systems:** electromagnets lose grip on power loss; electro-permanent and switchable permanent magnets retain state, but verify behavior of drivers on fault.
- **Relevant standards (verify current editions):** ISO 10218 (industrial robot safety), ISO/TS 15066 (collaborative robot operation), and ISO 14118/ISO 13849-1 (safety-related control systems). Overhead lifting applications fall under additional lifting-equipment regulations that vary by region.
- **Collaborative applications:** large vacuum and magnetic forces can pinch or trap; cup edges and magnet faces can create pinch hazards; performing a risk assessment is required.
- **Behavior disclaimer:** holding forces, response times, and failure behavior depend on the specific hardware, surfaces, and environment, and must be validated for the actual application.

### Selection Guide: Vacuum vs. Magnetic

| Criterion | Vacuum | Magnetic |
| --- | --- | --- |
| Workpiece material | Any, if the surface can seal | Ferromagnetic only |
| Surface condition | Needs relatively smooth/clean or foam-compensated | Tolerates some roughness, but air gap reduces force |
| Porous materials | Possible with foam/high-flow | Not applicable (material-dependent) |
| Thin, flexible sheets | Good (distributed cups) | Risk of multiple pickup, sheet flutter |
| Hot parts | Limited by cup material | Limited by magnet/coil temperature |
| Oil/wet surfaces | Challenging | Generally tolerant |
| Energy while holding | Continuous (ejector/pump) unless air-saving | None for permanent/EPM |
| Cleanliness | Cups can mark; filters needed | Ferrous chips attach to face |
| Payload scale | Small to very large (cup arrays) | Small to very heavy |
| Cycle speed | Fast (limited by evacuation time) | Very fast (EPM) |

### Example Application Scenarios

**Example 1: Case palletizing with a foam vacuum gripper**

Mixed cardboard cases (porous, variable footprint) are lifted with a zoned foam gripper powered by a high-flow blower. Only zones covered by the case are valved open, which limits leakage, and a vacuum sensor per zone confirms coverage.

**Example 2: Sheet-metal blanking line with magnetic grippers**

Steel blanks are lifted from a stack by switchable permanent magnets with fanning magnets separating the top sheet. A thickness sensor rejects double-blank picks before the press.

**Example 3: Bin-picking of smooth plastic parts with bellows cups**

A 6-axis arm with a compliant bellows-cup tool picks small injection-molded parts at inclined angles. A vision system selects the flattest region, and an ejector mounted at the wrist minimizes response time.

**Example 4: Machine tending of ferrous forgings with EPM**

EPM pads grip hot-forged but cooled steel parts from a conveyor; the zero-hold-power property means no coil heating, and a short pulse releases parts into a fixture.

### Maintenance and Reliability

- Inspect cups for cracks, wear, hardening, and marking; replace on a schedule or based on vacuum-decay trends.
- Clean or replace filters regularly; monitor ejector performance (time-to-vacuum) as a health indicator.
- Check hoses and fittings for leaks (soap solution or ultrasonic leak detectors).
- Clean magnetic gripper faces of swarf; check for mechanical damage to pole faces; verify force periodically with a calibrated test block.
- For EPMs and electromagnets, monitor driver electronics and coil resistance.

### Conclusion

Vacuum and magnetic gripping provide fast, single-sided, flexible handling for a broad range of workpieces. Vacuum excels at general-purpose handling of non-ferrous, sealed, or porous items when generator, cup, and layout are matched to the load; magnetic gripping excels for ferromagnetic parts, particularly with EPM or switchable permanent magnets that hold without power. Reliable designs depend on realistic force calculations with appropriate safety factors, correct sizing of flow versus vacuum level, attention to air gaps and leakage, sensing for grip verification, and fail-safe system design.

**Related Topics**

- Electroadhesion and Gecko-Inspired Dry Adhesive Grippers
- Soft Robotic and Pneumatic Finger Grippers
- Needle and Bernoulli (Non-Contact) Grippers
- Tool Changers and Quick-Change Interfaces
- Compliance Devices (RCC, Collision Sensors)
- Grip Force Estimation and Slip Detection
- Gripper Selection Matrices and Payload Derating
- Pneumatic Circuit Design for End Effectors
- Safety Standards for Collaborative Gripping (ISO/TS 15066)