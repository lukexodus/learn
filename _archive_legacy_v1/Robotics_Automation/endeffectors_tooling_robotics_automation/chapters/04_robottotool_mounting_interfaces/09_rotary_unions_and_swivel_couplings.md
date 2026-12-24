## Rotary Unions and Swivel Couplings


### Overview

A **rotary union** (also called a rotary joint, swivel joint, or rotating union) is a coupling that transfers a fluid (air, vacuum, water, coolant, hydraulic oil, gas) from a stationary supply line into a rotating component, while permitting continuous or repeated rotation without twisting the hose. A **swivel coupling** (or swivel fitting) is a simpler, usually single-passage device that lets a hose or tube end rotate freely to relieve torsion and kinking. In robot end-of-arm tooling, both devices sit between the dress pack and a rotating tool axis, most often the last wrist joint, a rotating gripper, a spindle, or a turret.

The **dress pack** is the bundle of cables and hoses routed along the robot arm to the end-effector. The **tool center point (TCP)** is the reference point at the working tip of the tool. Any utility that must cross a joint capable of large or continuous rotation faces a choice: allow the hose to twist within its torsion limit, route the utility through a hollow wrist, or install a rotary union.

**Key Points**

- A rotary union separates a stationary housing from a rotating shaft (rotor) with a dynamic seal between them, so seal type, surface speed, pressure, and media compatibility are the central selection criteria.
- Pressure force on the seal and rotor creates a **pressure-generated axial load** and a **friction torque**, both of which act on the robot wrist and on any force/torque sensor.
- Rotary unions carry fluids only; electrical signals need a separate slip ring or a twist-limited cable, and hybrid units combine both.
- Dead volume and flow restriction in the union affect gripper response time and vacuum performance.
- Leakage is expected in small amounts for some seal types, so drain or vent provisions and media compatibility matter.
- Behavior, ratings, and life vary by manufacturer and model, so confirm all values against the datasheet.

---

### Where Rotary Unions Are Used in Robot Tooling

| Application | Rotating Axis | Media | Typical Reason |
| --- | --- | --- | --- |
| Continuous-rotation vacuum gripper | Wrist axis 6 or a tool-side rotary stage | Vacuum, compressed air | Rotate suction cups without twisting hoses |
| Pneumatic gripper on a rotating wrist | Wrist axis 6 | Compressed air | Allow more than one full turn |
| Robotic spindle or deburring tool | Tool spindle | Coolant, air, mist | Deliver through-spindle coolant or blow-off |
| Rotary indexing tool or turret | Turret axis | Air, hydraulic, vacuum | Actuate multiple tool positions |
| Welding or dispensing rotary head | Head axis | Shielding gas, water cooling, sealant | Continuous head rotation for torch orientation |
| Screwdriving with air feed | Tool rotation | Air (feed) | Rotating bit feed |
| Parts-positioner or rotary table on a cell | Table axis | Air, vacuum, coolant | Clamp fixtures on a rotating table |
| Palletizing head with rotation | Wrist axis or head axis | Vacuum | Rotate layer grippers repeatedly |

---

### Types of Rotary Unions and Swivel Couplings

| Type | Passages | Description | Typical Use | Main Limits |
| --- | --- | --- | --- | --- |
| Single-passage rotary union | 1 | One fluid path through the rotor | Vacuum or air to a rotating gripper | One utility per unit |
| Multi-passage rotary union | 2 to many | Concentric or side-by-side channels, sealed between grooves | Air plus vacuum, or air plus coolant | Longer, heavier, more seals and friction |
| Swivel fitting (banjo or elbow swivel) | 1 | Fitting that pivots on a bearing or O-ring | Hose strain relief at a fixed tool | Limited speed, usually low pressure |
| Swivel joint (ball-bearing type) | 1 | Ball-bearing race with seals, rotates under load | Fluid lines with occasional rotation | Not for high continuous speed |
| Rotary union with flange or shaft mount | 1 or more | Rotor bolts directly to the rotating tool | Spindles, turrets | Requires concentric alignment |
| Through-bore (hollow shaft) rotary union | 1 or more | Central bore for cables or shafts while fluid flows around | Passing cables and fluids together | Larger diameter, more seal surface |
| Hybrid union with slip ring | Fluid plus electrical circuits | Combined fluid and electrical rotary interface | Continuous rotation with signals and utilities | Cost, size, signal-quality limits |
| Vacuum-rated rotary union | 1 or more | Low-leak seals for vacuum service | Vacuum grippers | Seal and lubrication trade-offs |
| High-pressure or high-speed union | 1 or more | Hydrodynamic or mechanical face seals | Coolant through spindles | Cost, media cleanliness |
| Modular tool-changer rotary module | Several | Rotary passages built into the tool changer | Rotating tools with quick-change | Integration with a specific changer |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img">
<title>Single-Passage Rotary Union Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="700" height="330" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Single-Passage Rotary Union Cross-Section (svg_diagram)</text>

<rect x="180" y="70" width="260" height="30" fill="#6d8fb3" stroke="#234" />
<rect x="180" y="200" width="260" height="30" fill="#6d8fb3" stroke="#234" />
<rect x="180" y="70" width="30" height="160" fill="#6d8fb3" stroke="#234" />
<text x="310" y="88" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#ffffff">Stationary housing</text>

<rect x="250" y="40" width="40" height="30" fill="#6d8fb3" stroke="#234" />
<line x1="270" y1="18" x2="270" y2="60" stroke="#1a8a3a" stroke-width="3" />
<polygon points="270,62 264,50 276,50" fill="#1a8a3a" />
<text x="330" y="55" font-family="sans-serif" font-size="12" fill="#1a8a3a">Supply inlet (stationary hose)</text>

<rect x="210" y="118" width="320" height="64" fill="#c0703a" stroke="#532" />
<text x="440" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#ffffff">Rotor (to rotating tool)</text>

<rect x="250" y="100" width="40" height="18" fill="#bfe3c9" stroke="#1a8a3a" />
<text x="270" y="113" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111">Annulus</text>

<rect x="250" y="136" width="270" height="28" fill="#bfe3c9" stroke="#1a8a3a" />
<line x1="270" y1="118" x2="270" y2="136" stroke="#1a8a3a" stroke-width="3" />
<text x="400" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Axial bore carries fluid to tool</text>

<circle cx="232" cy="109" r="5" fill="#222" />
<circle cx="310" cy="109" r="5" fill="#222" />
<circle cx="232" cy="191" r="5" fill="#222" />
<circle cx="310" cy="191" r="5" fill="#222" />
<line x1="232" y1="104" x2="150" y2="250" stroke="#555" stroke-width="1" />
<text x="100" y="264" font-family="sans-serif" font-size="12" fill="#333">Dynamic seals (each side of annulus)</text>

<rect x="350" y="106" width="16" height="12" fill="#8a8a8a" stroke="#333" />
<rect x="350" y="182" width="16" height="12" fill="#8a8a8a" stroke="#333" />
<text x="358" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">Bearing</text>

<path d="M 580 130 A 30 30 0 1 1 580 170" fill="none" stroke="#909" stroke-width="2" />
<polygon points="580,172 572,160 586,162" fill="#909" />
<text x="620" y="152" font-family="sans-serif" font-size="12" fill="#909">Rotation</text>

<text x="350" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666">Schematic, not to scale</text>

</svg>

---

### Construction and Sealing Technologies

The performance of a rotary union is defined largely by its **dynamic seal**, the interface between the stationary and rotating parts.

| Seal Type | Principle | Strengths | Limits |
| --- | --- | --- | --- |
| Elastomer lip seal or U-cup | Flexible lip pressed against the rotor | Low cost, good sealing at low speed, tolerates minor misalignment | Friction, heat and wear at higher speed and pressure |
| O-ring seal (dynamic) | Compressed ring in a groove | Simple, compact | High friction, wear, and rolling or twisting risks at speed |
| PTFE or filled-PTFE seal | Low-friction polymer with a spring or elastomer energizer | Lower friction, higher speed, chemical resistance | Higher cost, needs a good shaft finish, small leakage possible |
| Mechanical face seal | Carbon and hard-face (ceramic, silicon carbide) faces held together by a spring | Low leakage, higher speed and pressure, long life | Needs clean media, cost, sensitive to dry running for some pairings |
| Labyrinth or clearance seal | Small radial gap, no contact | No wear, very high speed | Continuous leakage, low pressure only |
| Bellows or diaphragm-type | Flexible member with limited rotation | Low leakage | Not for continuous rotation |

Additional construction points:

- **Bearings** carry the rotor's radial and axial loads so the seal does not. Sealed ball bearings are common, and bearing life depends on radial load, speed, and contamination.
- **Housing and rotor materials** are typically aluminum, stainless steel, or brass, chosen for media compatibility, corrosion resistance, and mass.
- **Passages** in multi-passage units are separated by grooves or annuli with a seal between each pair, so the number of passages drives length and friction.
- **Drain ports** provide a leakage path in units that expect small seepage.
- **Torque arms or anti-rotation features** hold the stationary housing so it does not turn with the rotor, since a small residual drag will otherwise rotate the housing and twist the hose.

---

### Key Performance Parameters

| Parameter | What It Means | Why It Matters for Robot Tooling |
| --- | --- | --- |
| Working pressure (and vacuum level) | Maximum operating pressure, or minimum vacuum, rated by the manufacturer | Must exceed the system pressure with margin, and vacuum rating must cover the target vacuum |
| Rotational speed | Maximum continuous rotation speed (rpm) | Wrist axes commonly run from tens to a few hundred rpm, and spindles far higher |
| Flow capacity ($C_v$ or $K_v$ or flow rate) | How much fluid passes at a given pressure drop | Restrictions slow gripper response and reduce vacuum flow |
| Pressure drop | Loss across the union at a given flow | Reduces available pressure at the tool |
| Friction torque | Torque needed to turn the rotor | Loads the wrist joint and adds to F/T sensor readings |
| Leakage rate | Fluid loss across dynamic seals | Affects vacuum quality and air consumption |
| Media compatibility | Materials suited to air, water, oil, coolant, or gas | Seal swelling or corrosion causes early failure |
| Temperature range | Operating and media temperature | Affects seal life and material limits |
| Concentricity and runout tolerances | Allowed shaft misalignment | Misalignment accelerates seal wear |
| Mass and length | Size and weight | Adds to the payload budget and moment arm |
| Service life | Rated cycles or hours | Determines the maintenance interval |

---

### Load and Torque Effects on the Robot

#### Pressure-generated axial force

Internal pressure acts on the effective sealing area and can push the rotor axially against its bearings. The axial force is approximately:

$$F_p = p\,A_{eff}, \qquad A_{eff} = \frac{\pi}{4}\,D_{eff}^{2}$$

where $p$ is the gauge pressure and $D_{eff}$ is the effective sealing diameter, which depends on the union's design, so obtain it from the manufacturer where possible.

**Example**

For a hypothetical union with $D_{eff} = 12\ \text{mm}$ at $p = 0.6\ \text{MPa}$ ($6\ \text{bar}$):

$$A_{eff} = \frac{\pi}{4}(0.012)^2 \approx 1.131\times10^{-4}\ \text{m}^2$$



$$F_p \approx 0.6\times10^{6} \times 1.131\times10^{-4} \approx 67.9\ \text{N}$$

This force acts inside the union and is reacted by its bearings and housing. If the union is mounted so that the pressure force passes through the robot flange or a force/torque sensor, it appears as an apparent axial load that changes whenever the valve opens or closes.

#### Friction torque

Seal friction produces a drag torque that the wrist must overcome and that the housing transmits to its anti-rotation restraint. A simple contact-seal model is:

$$T_f \approx \mu\,F_c\,r_s$$

where $\mu$ is the friction coefficient, $F_c$ is the seal contact force on the shaft (which rises with pressure), and $r_s$ is the shaft radius at the seal. Manufacturers usually publish friction torque directly, often as a value that rises with pressure, so use the datasheet.

**Example**

For a hypothetical union with two seals, each with $F_c = 40\ \text{N}$ at working pressure, $\mu = 0.15$, and $r_s = 6\ \text{mm}$:

$$T_f \approx 2 \times 0.15 \times 40 \times 0.006 = 0.072\ \text{N·m}$$

This is small compared with typical wrist joint capacity, but it adds an offset to force/torque readings and adds a reaction torque at the anti-rotation arm. The values are illustrative, and real units vary widely.

#### Reaction at the anti-rotation restraint

The stationary housing must be held against friction torque. With a torque arm of length $\ell$ from the axis to the restraint point, the reaction force is:

$$F_{react} = \frac{T_f}{\ell}$$

**Example**

With $T_f = 0.072\ \text{N·m}$ and $\ell = 0.05\ \text{m}$, $F_{react} \approx 1.44\ \text{N}$. The restraint should be compliant in the axial direction and rigid in the tangential direction, so that it holds the housing without binding the rotor.

#### Moment and mass

The union's mass acts at a distance from the flange, increasing the wrist moment and inertia:

$$\tau = m\,g\,d, \qquad I = I_{cg} + m\,d^{2}$$

Multi-passage units are longer and heavier, so use the shortest unit that carries the required passages, and include the union mass and center of gravity in the controller's payload data.

**Key Points for loading**

- Locate the union close to the flange to keep the moment arm short.
- Keep seal friction and pressure-generated force out of a force/torque sensor's load path, or characterize them and compensate in software.
- Allow small axial and radial float in the hose connection so that the union's bearings, not the hose, control alignment.

---

### Flow, Response Time, and Vacuum Performance

#### Restriction and response time

A union with narrow passages adds flow resistance and a small dead volume. For a pneumatic gripper, the fill time increases with the volume and the restriction. A first-order estimate for the time constant of filling a volume $V$ through a restriction with sonic conductance $C$ (in volume flow per unit pressure at standard conditions) is:

$$\tau_{fill} \approx \frac{V}{C\,p_{atm}}\,\cdot\,k$$

where $k$ is a factor that depends on the pressure ratio and the flow regime. Because the exact model depends on the pneumatic circuit, treat this only as a scaling relation: response time rises in proportion to volume and falls as conductance rises.

**Example**

Two hypothetical unions in the same circuit, feeding a gripper cylinder with a downstream volume of $30\ \text{mL}$ (including tubing):

- Union A adds $0.5\ \text{mL}$ of dead volume with high conductance.
- Union B adds $4\ \text{mL}$ of dead volume with lower conductance.

Union B adds about $13\%$ to the downstream volume and, combined with its restriction, produces a noticeably slower response than Union A. [Inference] The size of the difference depends on the pressure, valve, and tubing, so confirm by measurement on the actual circuit.

#### Vacuum service

Vacuum grippers are sensitive to leakage, because a small leak in the union reduces the vacuum level and increases the ejector's air consumption. For a vacuum system with a required flow $Q_{req}$ to hold the load, the pump must supply the sum of the required flow and the leakage:

$$Q_{pump} \ge Q_{req} + Q_{leak,union} + Q_{leak,other}$$

Choose unions rated for vacuum, with low-leak seals, and avoid unions with continuous-leak labyrinth designs on vacuum lines. Vacuum unions should be specified for the target absolute pressure, and lightly lubricated seals may need re-lubrication to maintain sealing.

---

### Selection Procedure

1. **Define the rotation requirement.** State the rotation range (limited, more than one turn, or continuous), maximum speed, and duty cycle.
2. **Define the media.** List every fluid, pressure or vacuum level, temperature, flow rate, and any contaminants (oil, particles, coolant additives).
3. **Count passages.** Decide how many independent circuits must cross the rotating interface, and whether a through-bore is needed for cables.
4. **Check envelope and mass.** Confirm diameter, length, and mass fit the tool stack and payload budget.
5. **Select the seal technology** to match speed, pressure, leakage tolerance, and media.
6. **Calculate loads.** Estimate axial force, friction torque, and the restraint reaction.
7. **Confirm flow capacity.** Compare the union's flow rating and dead volume with the gripper's response-time and vacuum requirements.
8. **Plan mounting and alignment.** Define the flange or adapter, concentricity control, and the anti-rotation restraint.
9. **Plan maintenance.** Specify inspection intervals, seal replacement, and a spare unit.

```mermaid
flowchart TD
    A[Utility must cross a rotating joint] --> B{Rotation range}
    B -->|Less than about one turn| C[Torsion-rated hose or swivel fitting may suffice]
    B -->|More than one turn or continuous| D{Hollow wrist or internal routing available?}
    D -->|Yes, media count fits| E[Use internal path, check rating]
    D -->|No or not enough passages| F[Rotary union]
    F --> G{Electrical signals also cross joint?}
    G -->|Yes| H[Hybrid union with slip ring, or separate slip ring]
    G -->|No| I[Fluid-only rotary union]
    H --> J[Select seal type for speed, pressure, media]
    I --> J
    J --> K{Vacuum service?}
    K -->|Yes| L[Low-leak vacuum-rated seals, check leakage budget]
    K -->|No| M[Check pressure and flow rating]
    L --> N[Add anti-rotation restraint, verify alignment]
    M --> N
    N --> O[Enter mass and CoG in controller, test and document]
```

---

### Mounting and Installation

#### Alignment and concentricity

- A rotary union expects its rotor to turn on the same axis as its bearings. Radial or angular misalignment between the rotor and the tool axis loads the union's bearings and seals, so use a **pilot diameter** or dowel pins to locate the rotor concentrically with the tool shaft.
- If the tool axis has runout or a compliant coupling is not used, consider a flexible connection between the rotor and the driven part, as specified by the manufacturer.
- Follow the manufacturer's stated permissible misalignment, and check runout with a dial indicator after mounting.

#### Anti-rotation and hose connection

- Fix the stationary housing with a torque arm, a pin in a slot, or a bracket with a short compliant link. The restraint must resist tangential force but allow small axial and radial movement.
- Connect the stationary side with a flexible hose or tube that has a short, unloaded slack loop, so hose stiffness does not push the housing off-axis.
- Leave the housing free of hose tension, and do not let a stiff hose act as the anti-rotation element.

#### Fitting and sealing practice

- Use thread sealant or the specified seal type on threaded ports, and follow the recommended torque.
- Use clean, cut-square tubing with support inserts on push-in fittings.
- Flush the line and use filtered, dry, and (where required) lubricated air, since particles and moisture damage seal faces.
- Do not exceed the rated speed while pressurized, and avoid running dry if the seal design depends on the media for lubrication.

#### Rotating-side connection

- Connect the rotor to the tool with a short, straight, well-supported line.
- Keep the rotating hose length minimal and balanced so it does not add unbalance at speed.
- Where the rotor axis is the robot's wrist axis, check that the union's mass and any hose overhang stay within the controller's payload and inertia data.

---

### Electrical Rotary Interfaces Combined with Fluid

When both fluids and electrical signals must cross a continuous-rotation joint, options include:

| Option | Description | Considerations |
| --- | --- | --- |
| Separate fluid union and slip ring | Two units mounted in series along the axis | Total length and mass rise, each has its own alignment |
| Hybrid rotary union with integrated slip ring | One unit with fluid passages and electrical rings | Compact, but combined ratings and model availability are more limited |
| Hollow-shaft slip ring with fluid union around it | Slip ring bore accepts the union body or fluid passage | Custom integration, requires manufacturer support |
| Wireless signal link and local power | Battery or inductive power with wireless I/O at the tool | Latency, reliability, and safety-function limits [Inference] |
| Limited rotation with torsion-rated cable | Cable twists within its rating, and program limits the range | Simple, but restricts rotation range |

Slip rings add contact resistance noise and can limit data rates and current, so signal type, data protocol, and shielding need checking. Safety-rated signals (for example, emergency stop or tool safety inputs) should not be routed through a slip ring unless the device and the circuit are specified for that use, and the applicable machine electrical standard and robot safety standard (IEC 60204-1, ISO 10218) should be consulted.

---

### Swivel Couplings and Swivel Fittings

Swivel fittings allow a hose or tube to rotate at its connection without transmitting torsion to the hose. They are simple and useful at fixed points, but they are not designed for high-speed continuous rotation.

| Fitting | Function | Notes |
| --- | --- | --- |
| Swivel elbow (push-in or barbed) | Turns the hose direction and rotates freely | Reduces kinking at tool entries |
| Swivel straight (inline) | Lets a hose rotate relative to a fixed fitting | Limited speed, small angular range use |
| Banjo swivel | Rotating banjo-bolt connection | Common on tool bodies, moderate rotation |
| Rotating quick coupling | Quick-disconnect with a swivelling body | Convenient at tool changes |
| Swivel joint with ball bearings | Carries loads while rotating | Handles hose weight and side loads |

**Selection notes**

- Match the swivel's rated pressure, temperature, and media to the application.
- Use swivel fittings where rotation is modest, such as a hose exiting a wrist-mounted tool, and use a true rotary union for continuous or high-speed rotation.
- A swivel fitting reduces twist, but a stiff hose can still pull on the tool. Provide slack and support.
- Some swivels have small internal volumes, but some have restrictive passages, so check flow ratings.

**Example: twist reduction with a swivel**

A hose fixed at both ends must accommodate a wrist rotation of $\pm 270°$. With a torsion rating of $\pm 90°/\text{m}$ for the hose, the minimum free length is:

$$L_{min} = \frac{270}{90} = 3.0\ \text{m}$$

Three meters of free hose is impractical at a wrist. Adding a swivel fitting at the tool end lets the tool rotate without twisting the hose, so the hose then only needs to accommodate bending from arm motion.

---

### Screening Calculations

The following Python script implements the axial-force, friction-torque, restraint-reaction, and torsion-length estimates used above. It is a screening tool only, and manufacturer datasheets and physical testing take precedence.

```python
import math

def axial_force_n(p_mpa, d_eff_mm):
    """Pressure-generated axial force on the effective sealing diameter."""
    area_m2 = math.pi * (d_eff_mm / 1000.0) ** 2 / 4.0
    return p_mpa * 1e6 * area_m2

def friction_torque_nm(mu, seal_force_n, shaft_radius_mm, n_seals):
    """Simple contact-seal drag torque estimate."""
    return n_seals * mu * seal_force_n * (shaft_radius_mm / 1000.0)

def restraint_reaction_n(torque_nm, arm_m):
    """Force at the anti-rotation restraint for a given drag torque."""
    return torque_nm / arm_m

def min_free_length_m(theta_max_deg, rating_deg_per_m):
    """Minimum free hose length for a required rotation and torsion rating."""
    return theta_max_deg / rating_deg_per_m

Fp = axial_force_n(0.6, 12.0)
Tf = friction_torque_nm(0.15, 40.0, 6.0, 2)
Fr = restraint_reaction_n(Tf, 0.05)
L = min_free_length_m(270.0, 90.0)

print(f"Axial force at 0.6 MPa, D_eff = 12 mm: {Fp:.1f} N")
print(f"Friction torque (2 seals, mu = 0.15): {Tf:.3f} N·m")
print(f"Restraint reaction at 50 mm arm: {Fr:.2f} N")
print(f"Min free hose length, +/-270 deg at 90 deg/m: {L:.1f} m")
```

**Output**

```text
Axial force at 0.6 MPa, D_eff = 12 mm: 67.9 N
Friction torque (2 seals, mu = 0.15): 0.072 N·m
Restraint reaction at 50 mm arm: 1.44 N
Min free hose length, +/-270 deg at 90 deg/m: 3.0 m
```

---

### Cobot-Specific Considerations

- **Payload and inertia:** Rotary unions add mass beyond the wrist, so include the union, rotating hose, and fittings in the payload and center-of-gravity settings of the controller.
- **Force/torque sensor interaction:** A **force/torque (F/T) sensor** measures forces and moments at the wrist. Pressure-generated axial force, seal friction, and hose pull can appear as spurious load. Mount the union on the tool side so its housing restraint and hose anchor to the fixed side where possible, and characterize the pressure-dependent offset for compensation. Behavior varies with the specific sensor and controller.
- **Smooth profile:** Cobot applications favor smooth outer surfaces and compact tools. A protruding union body, torque arm, or loose hose loop can create snag or pinch points, so include these in the application risk assessment (ISO 10218 and ISO/TS 15066).
- **Hollow-wrist routing:** Where the wrist provides a through-bore or built-in tool utility path, an internal route may avoid a union altogether, but the passage count and ratings are model-specific.
- **Hand guiding:** Friction torque and hose drag can make freedrive feel uneven.
- **Speed limits:** Wrist rotation speed on collaborative robots is often limited, and the union's rated speed usually exceeds it, but confirm both.

---

### Maintenance and Failure Modes

| Failure Mode | Typical Cause | Symptom |
| --- | --- | --- |
| Seal wear | Dry or dirty air, high speed, misalignment | Rising leakage, pressure loss |
| Vacuum loss | Worn seals, wrong seal type, lubricant loss | Weak or unstable suction |
| Bearing failure | Radial overload from hose pull or misalignment | Noise, rough rotation, play |
| Housing rotation | Missing or loose anti-rotation restraint | Hose twisting, hose wear |
| Contamination | Particles, oil mist, water in the air supply | Seal scoring, sticking |
| Media incompatibility | Wrong seal material for coolant or chemical | Seal swelling, hardening |
| Overheating | Excess speed or pressure, dry running | Seal burn, short life |
| Unexpected friction rise | Seal wear, debris, over-tightened mounting | Higher drive torque, F/T offset drift |
| Fitting leaks | Poor tube cut, missing insert, side load | Hissing, air consumption rise |

**Inspection and life management**

- Check for external leakage, housing movement, bearing play, and rotation smoothness during scheduled maintenance.
- Monitor air consumption and vacuum decay time, since a slow change signals seal wear before failure.
- Use filtered, dry air, and add lubrication only if the manufacturer calls for it.
- [Inference] Preventive replacement of seals or the whole union before the rated life is exhausted is a common practice, with the interval set by the cost of downtime.
- Keep a spare union, and record the installed date and cycle count.
- After any tool crash, re-check alignment, runout, and restraint condition.

---

### Common Mistakes and Remedies

| Mistake | Consequence | Remedy |
| --- | --- | --- |
| Using a swivel fitting for continuous high-speed rotation | Rapid wear, leaks | Use a rotary union rated for the speed |
| No anti-rotation restraint | Housing turns, hose twists | Add a compliant torque arm or pin-in-slot restraint |
| Rigid restraint or stiff hose acting as restraint | Bearing overload, binding | Use a restraint that allows axial and radial float |
| Misaligned rotor and tool shaft | Seal and bearing wear | Locate with a pilot or dowels and check runout |
| Wrong seal for vacuum | Poor vacuum, high air use | Select a vacuum-rated, low-leak design |
| Undersized passages | Slow gripper response, weak vacuum | Check flow rating and dead volume |
| Ignoring union mass and CoG | Payload errors, false stops | Enter tool data in the controller |
| Union load path through the F/T sensor | Biased force readings | Reroute the load path or compensate in software |
| Unfiltered or wet air | Seal scoring, corrosion | Add filtration and drying |
| Running above rated speed or pressure | Overheating, seal failure | Stay within datasheet limits with margin |
| Routing safety signals through a general slip ring | Unreliable safety function | Use rated components and follow the safety standards |

---

**Conclusion**

Rotary unions and swivel couplings let fluids cross a rotating joint without twisting the hose, but each introduces a dynamic seal, a friction torque, a pressure-generated axial load, and added mass. Sound selection begins with the rotation requirement (limited, multi-turn, or continuous), the media and pressure or vacuum level, and the number of passages, then matches seal type, flow capacity, and mounting to the tool. Correct alignment, a compliant anti-rotation restraint, clean and dry supply air, and accurate payload data in the controller keep the union reliable and keep the robot's force sensing and collision detection meaningful. Verify all ratings against the specific manufacturer's documentation and the current editions of the applicable standards, since limits and behavior vary by product and version.

**Related Topics**

- Electrical slip rings and hybrid slip-ring/rotary-union assemblies
- Hollow-wrist and through-flange utility routing
- Tool changer pneumatic and electrical pass-through modules
- Vacuum gripper circuit design (ejectors, filters, response time)
- Dynamic seal materials and tribology (PTFE, elastomers, mechanical face seals)
- Force/torque sensor mounting and load-path isolation
- Through-spindle coolant delivery for robotic machining
- Hose torsion ratings and swivel fitting selection
- Payload identification and controller tool-data configuration
- Predictive maintenance for leakage and friction-torque drift