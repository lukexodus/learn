## Pneumatic Actuator Principles and Air Supply Fundamentals


Pneumatic grippers convert the energy stored in compressed air into jaw motion and clamping force. Their performance is set by the physics of gases, the geometry of the piston and chambers, the capacity of the air supply, and the way valves, tubing, and flow controls connect the two. This topic covers gas-law fundamentals, force generation in cylinders and gripper actuators, air-supply and conditioning components, flow and speed control, circuit design for gripper actuation, air consumption, energy efficiency, and troubleshooting.

### Fundamentals

**Key Points**

- A pneumatic actuator produces force from a pressure difference acting on a piston area: $F = \Delta p \cdot A$, less friction and spring effects.
- Compressed air is a compressible working fluid, so speed, force build-up, and positioning behavior differ from hydraulic or electric systems.
- Air-supply quality (pressure stability, dryness, cleanliness, and lubrication state) directly affects gripper repeatability and service life.
- Gripper force is set mainly by supply pressure and piston area, then modified by the transmission mechanism (wedge, lever, rack-and-pinion, or scotch yoke).
- Catalog force, speed, and consumption values are quoted under stated conditions (pressure, temperature, finger length, load) and vary by manufacturer and model; verify with vendor data and measurement.

### Terminology

| Term | Meaning |
| --- | --- |
| Gauge pressure ($p_g$) | Pressure relative to ambient atmosphere |
| Absolute pressure ($p_{abs}$) | Gauge pressure plus atmospheric pressure, $p_{abs} = p_g + p_{atm}$ |
| FRL unit | Filter, regulator, lubricator (or filter-regulator) conditioning assembly |
| Double-acting | Air drives the piston in both directions |
| Single-acting | Air drives one direction; a spring returns the piston |
| Free air (FAD) | Volume of air expressed at standard atmospheric conditions |
| $C_v$ / $K_v$ / $C$ and $b$ | Flow coefficients of valves and fittings |
| Sonic (choked) flow | Flow limited by sound speed at the restriction when downstream pressure is low enough |
| Pressure dew point | Temperature at which moisture condenses at line pressure |
| Standard litre (NL, SL) | Volume of gas referenced to standard conditions |

### Gas Law Foundations

#### Ideal gas law

$$p_{abs}\,V = m_{air}\,R\,T$$

where $R \approx 287\ \text{J/(kg·K)}$ for air and $T$ is absolute temperature. For a fixed mass of gas, changes of state are described by:

| Process | Relation | Relevance |
| --- | --- | --- |
| Isothermal (slow, heat exchange) | $p_1 V_1 = p_2 V_2$ | Slow filling of reservoirs, tanks |
| Adiabatic (fast, no heat exchange) | $p_1 V_1^{\gamma} = p_2 V_2^{\gamma}$, $\gamma \approx 1.4$ | Rapid cylinder strokes |
| Polytropic (in between) | $p V^{n} = \text{const}$, $1 < n < 1.4$ | Typical real cylinder behavior |

Real gripper strokes are fast enough that expansion and compression are closer to adiabatic or polytropic, so temperature drops during expansion and rises during compression [Inference: the exponent for a specific gripper depends on stroke speed and heat transfer].

#### Free air conversion

Compressor and consumption figures are stated as free air. The volume of free air equivalent to a volume $V$ of compressed air at gauge pressure $p_g$ (isothermal approximation) is:

$$V_{free} = V \cdot \frac{p_g + p_{atm}}{p_{atm}}$$

**Example**

A gripper chamber and tubing volume of 0.02 L at 6 bar gauge (7.013 bar absolute, taking $p_{atm} = 1.013$ bar):

$$V_{free} = 0.02 \times \frac{6 + 1.013}{1.013} = 0.02 \times 6.92 = 0.138\ \text{NL}$$

**Output**

Each fill of the chamber consumes about 0.14 standard litres of free air, roughly 7 times the physical chamber volume.

### Force Generation

#### Piston force

For a double-acting cylinder with bore diameter $D$ and rod diameter $d$, at gauge pressure $p_g$ on the working side and vented (atmospheric) opposite side:

$$F_{ext} = p_g\,\frac{\pi D^2}{4} - F_{fric}$$



$$F_{ret} = p_g\,\frac{\pi (D^2 - d^2)}{4} - F_{fric}$$

The retract (annulus) area is smaller, so retraction force is lower for the same pressure. Friction is typically a modest fraction of theoretical force, depending on seals and lubrication; vendors often quote efficiency factors.

**Example**

A gripper piston of $D = 20$ mm at $p_g = 6$ bar ($0.6$ MPa):

$$A = \frac{\pi (20)^2}{4} = 314.2\ \text{mm}^2$$



$$F_{th} = 0.6\ \text{N/mm}^2 \times 314.2\ \text{mm}^2 = 188.5\ \text{N}$$

Assuming 85% mechanical efficiency [Inference: representative value; use vendor data]:

$$F_{piston} = 0.85 \times 188.5 = 160.2\ \text{N}$$

**Output**

The piston delivers about 160 N. The gripper's jaw force then depends on the transmission ratio and the number of jaws.

#### Transmission to jaw force

Different gripper mechanisms map piston force to jaw force differently.

| Mechanism | Force relation (idealized) | Behavior |
| --- | --- | --- |
| Direct piston (parallel jaws driven directly) | $F_{jaw} \approx F_{piston}/n_j$ or as designed | Simple, moderate force |
| Wedge or cam | $F_{jaw} = F_{piston}/(2\tan\alpha)$ per jaw, ignoring friction | High force multiplication; force nearly constant along stroke |
| Lever or toggle | Ratio of lever arms; varies with position | Force depends on jaw angle |
| Rack and pinion | Depends on pinion pitch radius and piston geometry | Synchronized jaws, centered |
| Scotch yoke | $F_{jaw}$ varies with crank angle | Compact, force varies over stroke |

**Example**

Wedge drive with wedge half-angle $\alpha = 20°$ and piston force 160 N, per jaw (ignoring friction):

$$F_{jaw} = \frac{160}{2\tan 20°} = \frac{160}{2 \times 0.364} = 219.8\ \text{N}$$

**Output**

Each jaw sees about 220 N (ideal). Friction on the wedge surfaces lowers this substantially, so vendor force charts at the stated finger length should be used for design [Inference: friction losses in wedge drives are geometry and lubrication dependent].

#### Finger length and force derating

Gripper force ratings are quoted at a reference finger length or offset. Longer fingers shift the contact away from the guide, adding moment on the mechanism and, for pivoting designs, reducing tip force in proportion to the lever ratio:

$$F_{tip} \approx F_{rated}\,\frac{L_{ref}}{L_{actual}}$$

[Inference: simple lever scaling applies to angular grippers; parallel grippers are usually limited by guide moment ratings, and vendors provide derating curves.]

#### Single-acting spring effects

For a single-acting gripper with a return spring of stiffness $k_s$ and preload $F_0$ (spring-closing type, air opens):

$$F_{grip} = F_0 + k_s\,x_{closed}$$

for a spring-closing gripper holding with no air, and the air-opening force must exceed $F_0 + k_s x$ plus friction. The grip force of a spring-closed gripper is therefore fixed by the spring and does not scale with supply pressure.

### Double-Acting Versus Single-Acting Grippers

| Aspect | Double-acting | Single-acting spring-closed (NC) | Single-acting spring-open (NO) |
| --- | --- | --- | --- |
| Grip force source | Air pressure | Spring | Air pressure (against spring) |
| Force on air loss | Decays with pressure unless retained | Spring force retained | Gripper opens |
| Grip force magnitude | High, tunable via pressure | Lower, fixed by spring | Reduced by spring opposition |
| Air use | Both strokes | One stroke | One stroke |
| Typical use | General gripping | Fail-safe retention | External grip with fail-open, dispensing |
| Force adjustment | Regulator | Not adjustable (fixed spring) | Regulator, with spring offset |

**Key Points**

- Choose the fail-safe direction (retain or release on air loss) first, since it determines whether a spring-closed, spring-open, or double-acting design with retention valving is appropriate.
- Spring-closed grippers avoid drops on air loss but have a fixed grip force that may be lower than needed for demanding loads.

### Air Supply System Architecture

```mermaid
flowchart LR
    A[Compressor] --> B[Aftercooler]
    B --> C[Receiver tank]
    C --> D[Dryer]
    D --> E[Main line filter]
    E --> F[Distribution piping and drops]
    F --> G[Shutoff and soft-start valve]
    G --> H[Filter-regulator FRL]
    H --> I[Directional valve]
    I --> J[Flow controls]
    J --> K[Gripper]
```

| Stage | Function | Notes |
| --- | --- | --- |
| Compressor | Generates compressed air | Sized for average plus peak demand with reserve |
| Aftercooler | Cools discharge air, condenses water | Reduces load on dryer |
| Receiver tank | Stores air, buffers demand spikes, damps pulsation | Reduces compressor cycling |
| Dryer | Removes moisture to a target pressure dew point | Refrigerant, desiccant, or membrane types |
| Main line filters | Remove particulates, oil aerosols, and water | Coalescing grades for oil removal |
| Distribution piping | Delivers air to drops | Sized for low pressure drop; loop layout common |
| Point-of-use conditioning | Filter and regulate at the machine | Regulated pressure stabilizes force |
| Valves and flow controls | Direct and modulate flow | Located close to the gripper |

### Pressure and Regulation

Grip force scales with pressure, so regulation stability matters.

- The **regulator** reduces line pressure to the set pressure and maintains it against flow and supply variation. Regulators are typically the relieving type, allowing pressure to be reduced by venting downstream air.
- **Regulator droop** (pressure falling as flow rises) and **hysteresis** cause force variation. A regulator should be sized for the flow demand of the gripper cycle, not merely for the port size.
- **Pressure ripple** from the compressor and demand from other machines can be smoothed with a local accumulator.
- Operating below the minimum pressure specified for the gripper (commonly with vendor minimums around 2 to 3 bar, though this varies) can produce unreliable motion or force [Inference: minimum pressures vary by model].
- Operating above the maximum rated pressure can damage seals and mechanisms and is unsafe.

#### Force-pressure relation and adjustment

Since $F \propto p_g$ for a given gripper:

$$\frac{F_2}{F_1} \approx \frac{p_{g2}}{p_{g1}}$$

**Example**

A gripper produces 200 N at 6 bar. Required force is 100 N for a delicate part. Approximate pressure:

$$p_{g2} \approx 6 \times \frac{100}{200} = 3\ \text{bar}$$

**Output**

About 3 bar is needed, provided this is above the gripper's minimum operating pressure and the force is verified by measurement, because friction and spring effects make the relation only approximately linear at low pressure.

### Air Quality

Compressed-air quality is often described using an ISO 8573-1 class code covering particles, water (pressure dew point), and oil. Grippers with fine clearances, seals, and sensors are sensitive to contamination.

| Contaminant | Effect on gripper | Control |
| --- | --- | --- |
| Particles | Wear of seals and guides, valve sticking | Filtration (typical point-of-use 5 to 40 micron; finer for cleanliness needs) |
| Water and condensate | Corrosion, washout of grease, freezing in expansion, unstable operation | Aftercooler, dryer, drains, slope piping toward drain points |
| Oil aerosol | Pad contamination, seal swelling, downstream sensitivity | Coalescing filters; use oil-free compressors where needed |
| Rust and scale | Valve clogging | Stainless or aluminum piping, filtration |
| Lubricant mist (if used) | Can reduce friction but wash out factory grease | Follow manufacturer guidance; many modern grippers are pre-lubricated and specified for non-lubricated air |

**Key Points**

- Use lubricated air only if the gripper and valves are specified for it; once lubrication is used, it generally needs to be continued because it can wash out initial grease.
- Cleanroom and food applications require appropriate air classes, exhaust management, and materials, as specified by the applicable standards and site requirements.
- Verify the specific filtration and dew-point requirements from the gripper vendor.

### Piping, Tubing, and Fittings

Pressure drop in tubing and fittings reduces available pressure and slows actuation.

For turbulent flow in tubing, the Darcy-Weisbach form gives the pressure drop for tube length $L$, internal diameter $d_i$, and average velocity $v$:

$$\Delta p = f\,\frac{L}{d_i}\,\frac{\rho\,v^2}{2}$$

with friction factor $f$ dependent on Reynolds number and roughness. Because air density changes with pressure and velocity varies along the tube, practical sizing relies on manufacturer flow charts and rules of thumb.

| Practice | Reason |
| --- | --- |
| Mount valves close to the gripper | Reduces dead volume and response time |
| Keep tubing short and sized for flow | Reduces pressure drop and fill time |
| Avoid sharp bends and unnecessary fittings | Each fitting adds flow resistance |
| Match tubing inner diameter to port and flow | Undersized tubing throttles the actuator |
| Use appropriate dynamic tubing in moving robot cables | Fatigue resistance, minimal bend restriction |
| Secure and route to avoid kinking at robot joints | Kinks cause partial blockage and failures |

### Directional Control Valves

| Valve type | Function | Gripper use |
| --- | --- | --- |
| 3/2 (three ports, two positions) | Pressurize or exhaust one port | Single-acting grippers |
| 5/2 (five ports, two positions) | Alternates pressure between two ports | Double-acting grippers; holds last state only if bistable |
| 5/3 (three positions) | Third position closed-center, open-exhaust, or open-pressure | Center-closed for holding; behavior varies by type |
| Monostable (spring return) | Returns to default on loss of signal | Defined fail-state on electrical loss |
| Bistable (double solenoid) | Remains in last position without signal | Maintains grip through electrical loss, but does not necessarily maintain pressure if air is lost |

Valve response time (typically in the range of milliseconds to tens of milliseconds, model dependent) and flow capacity affect cycle time. Manifold-mounted valve islands can shorten tubing runs.

### Flow Control and Speed Regulation

Flow controls limit the exhaust or supply flow to set jaw speed.

| Method | Description | Effect |
| --- | --- | --- |
| Meter-out | Throttle exhaust air from the cylinder | More stable speed control, better resistance to load variation; standard for most cylinders |
| Meter-in | Throttle supply air | Can cause stick-slip and less stable motion for cylinders |
| Quick exhaust valve | Vents exhaust close to the actuator | Higher speed |
| Cushioning (fixed or adjustable) | Decelerates piston near end of stroke | Reduces impact |

Meter-out restricts exhaust flow, holding back pressure on the opposite side of the piston and stabilizing motion. For very small grippers, integral throttles or throttle check valves at the port are common.

#### Choked flow through a restriction

For air flow through an orifice with upstream absolute pressure $p_u$ and downstream $p_d$, flow is sonic (choked) when:

$$\frac{p_d}{p_u} \le 0.528$$

In the choked regime, mass flow depends only on upstream pressure and orifice area:

$$\dot{m} = C_d\,A\,p_u\,\sqrt{\frac{\gamma}{R\,T_u}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

with discharge coefficient $C_d$. This is why filling speed at low chamber pressure is set by the restriction and supply pressure, rather than downstream pressure.

#### Valve flow coefficient (simplified)

A commonly used practical form for the volumetric flow of air through a valve is based on the ISO 6358 sonic conductance $C$ and critical pressure ratio $b$. Under choked conditions:

$$q_{n} = C\,p_u\,\sqrt{\frac{T_0}{T_u}}$$

where $q_n$ is the standard volumetric flow rate, $p_u$ is upstream absolute pressure, $T_0 = 293.15$ K is the reference temperature, and $T_u$ is upstream absolute temperature. For unchoked flow, an elliptical relation applies using $b$. Use manufacturer $C$ and $b$ values.

### Actuation Time Estimation

Approximate fill time for a chamber of volume $V$ from supply at absolute pressure $p_s$ through a choked restriction to reach gauge pressure $p_g$ (isothermal filling approximation, choked throughout):

$$t_{fill} \approx \frac{V\,(p_g)}{q_{free}\,p_{atm}}$$

where $q_{free}$ is the effective volumetric flow rate in free-air terms. [Inference: this is an order-of-magnitude estimate; real filling is neither perfectly choked nor isothermal, and real gripper time also includes valve delay, piston travel, and force build-up.]

**Example**

Chamber plus tubing volume 0.03 L must be raised to 6 bar gauge through a path delivering 10 NL/s of free air:

$$t_{fill} \approx \frac{0.03 \times 6}{10 \times 1.013} = 0.0178\ \text{s}$$

**Output**

Filling takes about 18 ms in this idealized case, which is comparable to valve response time. Adding piston travel, meter-out throttling, and transmission mechanism effects typically yields total close times in the tens to hundreds of milliseconds, depending on the model. Measure actual times.

### Air Consumption

For a double-acting gripper, consumption per cycle (free air) is the sum of the volumes filled on each stroke, including dead volume in tubing:

$$V_{cycle,free} = \left(V_{close} + V_{open} + V_{tubing,eff}\right)\frac{p_g + p_{atm}}{p_{atm}}$$

where $V_{close}$ and $V_{open}$ are the swept chamber volumes at the working pressure and $V_{tubing,eff}$ represents the tubing and fitting volumes that are filled and vented each cycle.

**Example**

Piston bore 20 mm, stroke 8 mm (close and open chamber volumes both about equal, neglecting rod):

$$V_{swept} = \frac{\pi (20)^2}{4} \times 8 = 2513\ \text{mm}^3 = 0.00251\ \text{L}$$

Add 0.010 L of tubing per side that is filled and exhausted each stroke, at 6 bar gauge:

$$V_{cycle,free} = (0.00251 \times 2 + 0.010 \times 2) \times 6.92 = 0.0250 \times 6.92 = 0.173\ \text{NL}$$

At 1500 cycles per hour:

$$Q = 0.173 \times 1500 = 259.5\ \text{NL/h} \approx 4.3\ \text{NL/min}$$

**Output**

Each cycle uses about 0.17 free litres, or roughly 4.3 NL/min at this rate. The tubing volume dominates the swept volume in this example, which shows why mounting valves close to the gripper reduces air consumption as well as response time.

#### Sizing supply capacity

Compressor and line capacity should cover the sum of all consumers (average), plus peak demand buffered by receivers, plus leakage and a growth allowance. A local accumulator near a large burst consumer can protect neighboring devices from pressure sag.

$$Q_{supply} \ge \sum_i Q_{avg,i} + Q_{leak} + Q_{reserve}$$

The receiver tank size needed to supply a burst volume $V_{burst,free}$ (free air) while limiting pressure drop from $p_1$ to $p_2$ (absolute, isothermal):

$$V_{tank} = \frac{V_{burst,free}\,p_{atm}}{p_1 - p_2}$$

**Example**

A burst of 20 NL with pressure allowed to sag from 7.0 to 6.5 bar absolute:

$$V_{tank} = \frac{20 \times 1.013}{7.0 - 6.5} = 40.5\ \text{L}$$

**Output**

A local tank of roughly 40 L is needed to limit sag to 0.5 bar during the burst (ignoring simultaneous compressor flow, which would reduce the requirement).

### Energy Efficiency

Compressed air is one of the more expensive forms of energy per unit of useful work, because a large share of compressor input energy is lost as heat [Inference: the overall efficiency of a pneumatic system is commonly cited as low, but it varies widely with system design and load]. Practical measures:

| Measure | Benefit |
| --- | --- |
| Fix leaks | Leakage can be a large fraction of total consumption in poorly maintained plants |
| Lower operating pressure to the minimum required | Reduces compressor energy and consumption |
| Shut off air to idle machines (auto shutoff valves) | Eliminates idle leakage |
| Reduce dead volume | Less air per cycle |
| Use short strokes and appropriately sized actuators | Less air volume |
| Use vacuum or electric alternatives where more efficient | Matches technology to task |
| Monitor with flow meters and pressure sensors | Visibility and early leak detection |

### Circuit Examples for Gripper Actuation

#### Double-acting gripper with 5/2 valve and meter-out

```mermaid
flowchart LR
    S[Supply through FR unit] --> V[5/2 solenoid valve]
    V -->|Port A| T1[Throttle check valve A, meter-out]
    V -->|Port B| T2[Throttle check valve B, meter-out]
    T1 --> G1[Gripper close port]
    T2 --> G2[Gripper open port]
    V --> E[Exhaust ports]
```

#### Fail-safe retention with pilot-operated check valves

Pilot-operated check valves in each gripper line trap air when the valve is de-energized or pressure is lost, maintaining pressure in the chamber holding the grip. They are opened by pilot pressure from the opposite line to allow motion. Trapped pressure gradually decays through leakage, so hold time is finite (see the drop prevention topic for a hold-time model).

### Sensor Integration

| Sensor | Signal |
| --- | --- |
| Magnetic reed or Hall sensors on piston | Open and closed end positions |
| Analog position sensors | Intermediate jaw position for part-size checking |
| Pressure switch or transducer | Supply pressure, grip pressure |
| Flow sensor | Consumption, leak detection |
| Vacuum or pressure decay test | Seal integrity |

Pneumatic grippers usually offer only end-position or limited intermediate sensing unless equipped with analog position feedback. Part-presence verification often relies on the closed-position signal window.

### Safety Considerations

- Compressed air stores energy; depressurize before maintenance and use lock-out procedures with verification of zero pressure.
- Install a shutoff valve with a controlled soft-start so that the sudden pressurization of a system does not cause uncontrolled motion.
- Behavior on air loss and on emergency stop must be defined and tested; see failure-mode analysis for the corresponding design measures.
- Protect against hose whip with restraints on high-pressure lines; use fittings and tubing rated for the working pressure.
- Manage noise with mufflers on exhaust ports, and ensure exhaust cleanliness where required.
- Follow applicable pressure-equipment and machinery-safety regulations and standards for the site and jurisdiction.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Weak grip force | Low supply pressure, regulator droop, leaks, worn seals, excessive finger length | Measure pressure at the gripper port during motion; check leaks; inspect seals |
| Slow open or close | Undersized tubing, restrictive fittings, throttles set too tight, low pressure | Verify tubing size, valve $C$, throttle settings |
| Jerky motion | Meter-in used, contamination, stick-slip, low pressure | Switch to meter-out; check lubrication and filtration |
| Inconsistent force between cycles | Pressure ripple, regulator instability, pad wear | Add local accumulator; stabilize regulator; log pressure |
| Gripper does not move | Valve failure, no signal, blocked line, jaw seized | Check electrical signal, pressure, and manual override |
| Air leakage from exhaust in steady state | Internal piston seal leak | Inspect and replace seals |
| Moisture in gripper | Inadequate drying or draining | Check dryer dew point and drains |
| Drops on air loss | Double-acting without retention | Add pilot check valves or spring-closed design |
| High air consumption | Leaks, excessive dead volume, high pressure | Leak survey; move valve close; reduce pressure |

### Design Checklist

1. Define required grip force (including safety factor), stroke, and cycle time from the application.
2. Choose double-acting or single-acting configuration based on the required fail-safe behavior on air loss.
3. Select gripper size using vendor force charts at the actual pressure and finger length.
4. Set the working pressure at the lowest level that meets force requirements with margin, above the minimum operating pressure.
5. Specify the air quality class (particles, water, oil) required by the gripper and process.
6. Provide point-of-use filter-regulation sized for peak flow and stable pressure.
7. Select valves by flow capacity and response; mount close to the gripper.
8. Choose tubing diameter and length to limit pressure drop and dead volume; use robot-rated dynamic tubing.
9. Apply meter-out flow control to set speed; add cushioning or soft-approach where needed.
10. Add sensing for end positions and, where needed, pressure monitoring.
11. Define and test behavior on emergency stop and air loss; add retention devices if required.
12. Size the air supply, including leakage and growth allowance; add a local accumulator for burst demand.
13. Establish maintenance: filter and drain service, leak surveys, seal replacement intervals.

### Conclusion

Pneumatic gripper performance follows from a small set of relationships: force from pressure times area (modified by the transmission mechanism), speed from flow into and out of the chambers, and consumption from chamber and tubing volume at working pressure. The air-supply chain of compressor, drying, filtration, regulation, valving, and tubing determines whether those relationships hold in practice, since pressure droop, contamination, and dead volume all show up as force variation, slow cycles, or wear. Good design places conditioning and valves near the gripper, chooses the fail-safe configuration deliberately, sets the minimum adequate pressure, and confirms performance by measurement, because catalog figures depend on conditions and vary by manufacturer and model.

**Related Topics**

- Pneumatic gripper types: parallel, angular, three-jaw, and radial
- Valve selection and manifold design for gripper cells
- Pilot-operated check valves and fail-safe pneumatic circuits
- Compressed-air quality standards and treatment (ISO 8573-1)
- Vacuum generation with ejectors and vacuum gripper fundamentals
- Pneumatic cushioning, speed control, and soft-touch closing
- Compressed-air leak detection and energy management
- Position and pressure sensing for pneumatic grippers
- Electric versus pneumatic gripper selection