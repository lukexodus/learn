## Granular Jamming Universal Grippers


### Overview

A **granular jamming universal gripper** is a flexible membrane (a "bag" or "balloon") filled with loose granular material and connected to a vacuum source. While the interior is at ambient pressure, the granules flow freely and the membrane is soft and fluid-like, so it can be pressed over an object and deform to wrap around it. When air is evacuated, the atmosphere compresses the membrane onto the grains, the grains lock together by friction and geometry, and the filled bag transitions into a **rigid, object-shaped solid** that grips the object. Releasing the vacuum, optionally with a short positive-pressure puff, returns the bag to its soft state and drops the object.

The concept is "universal" because a single passive end-effector, with no finger kinematics or object model, can pick up a wide range of shapes, sizes, and materials.

**Key Points**

- The gripper has **one actuated degree of freedom**, the vacuum valve. All adaptation to object shape comes from the granular medium and membrane.
- Gripping combines three holding mechanisms: **friction** from normal forces on the object, **geometric interlocking** around surface features, and **suction** where the membrane seals against the object.
- Holding strength grows with the **vacuum level** (about linearly in shear strength), while jammed stiffness grows more slowly (roughly with the cube root of confining pressure) [Inference: effective-medium scaling].
- Performance depends on grain material and size, membrane properties, fill fraction, gripper shape, and the **press-in motion** used to wrap the object before jamming.
- Strengths are shape tolerance, positional tolerance, and simplicity. Weaknesses are limited precision, object shift during jamming, sensitivity to slippery or very small objects, and the need for a vacuum supply.

### Principle: Jamming of Granular Media

**Jamming** is the transition of a disordered assembly of particles from a flowing, fluid-like state to a solid-like state that can sustain shear stress. The transition is controlled by the particles' packing fraction, the applied load, and the confining stress, a framing often summarized in a jamming phase diagram. [Unverified: attributed to Liu and Nagel's jamming concept.]

**Packing fraction.** For $N$ grains of volume $V_g$ in a bag of volume $V$:

$$\phi=\frac{NV_g}{V}$$

Typical values are about 0.55 to 0.60 for random loose packing and about 0.64 for random close packing of monodisperse spheres. Evacuating the bag compacts the packing slightly and, more importantly, **adds confining stress** that develops force chains between grains.

**Confining stress.** The membrane transmits the pressure difference between the atmosphere and the bag interior:

$$\sigma_c\approx\Delta P=P_{atm}-P_{int}$$

**Shear strength.** For a cohesionless granular medium, the Mohr-Coulomb criterion gives the maximum shear stress before yielding as:

$$\tau_{max}=c+\sigma_n\tan\phi_{int}\;\approx\;\Delta P\tan\phi_{int}\quad(c\approx0)$$

where $\phi_{int}$ is the internal friction angle of the granular material. Shear strength therefore rises roughly linearly with vacuum level.

**Jammed stiffness.** In a Hertzian contact network, the effective modulus of a packing grows with confining pressure as:

$$E_{eff}\propto\Delta P^{1/3}$$

[Inference: effective-medium scaling for ideal packings. Membrane stiffness, grain deformability, and imperfect transmission cause deviations, so measure stiffness for the actual gripper.]

### Holding Mechanisms

| Mechanism | Description | Dominant when | Closed-form estimate |
| --- | --- | --- | --- |
| Friction | Normal force from the jammed medium and membrane pressing on the object, multiplied by friction coefficient | Rounded or smooth objects wrapped on the sides | $F_f\approx\mu\,\eta\,\Delta P\,A_w$ |
| Interlocking | Jammed medium fills concavities, steps, and undercuts, giving a mechanical lock | Objects with features such as handles, grooves, flanges | Geometry dependent, no simple formula |
| Suction | A sealed region of membrane against a flat or smooth surface acts as a vacuum cup | Flat, smooth, nonporous surfaces | $F_s=\Delta P\,A_s$ |

Here $\mu$ is the membrane-object friction coefficient, $\eta$ (between 0 and 1) is a transmission efficiency describing how much of $\Delta P$ reaches the object as normal stress, $A_w$ is the wrapped contact area projected normal to the holding direction, and $A_s$ is the sealed area.

The total holding force is often approximated as the sum:

$$F_{hold}\approx F_f+F_s+F_i$$

[Inference: the contributions interact and are not strictly additive. The estimates are upper-bound screening values, so validate by pull-off testing.]

### Illustration: Grasp Sequence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" role="img" font-family="sans-serif" font-size="12">

<title>Granular Jamming Universal Gripper Sequence (svg_diagram)</title>

<text x="320" y="18" text-anchor="middle" font-weight="bold">Granular Jamming Universal Gripper Sequence (svg_diagram)</text>

<g transform="translate(10,0)">

<text x="100" y="40" text-anchor="middle">1. Approach (soft)</text>

<rect x="70" y="52" width="60" height="16" fill="#777" />

<path d="M70 68 C 30 68, 30 140, 100 150 C 170 140, 170 68, 130 68 Z" fill="`#efe3c8`" stroke="`#8a7a55`" />

<circle cx="80" cy="100" r="4" fill="none" stroke="`#8a7a55`" />

<circle cx="100" cy="115" r="4" fill="none" stroke="`#8a7a55`" />

<circle cx="120" cy="100" r="4" fill="none" stroke="`#8a7a55`" />

<circle cx="90" cy="130" r="4" fill="none" stroke="`#8a7a55`" />

<circle cx="112" cy="132" r="4" fill="none" stroke="`#8a7a55`" />

<rect x="80" y="200" width="40" height="40" fill="#556" />

<line x1="20" y1="240" x2="180" y2="240" stroke="#333" />

<text x="100" y="262" text-anchor="middle" font-size="11">Grains flow freely</text>

</g>

<g transform="translate(220,0)">

<text x="100" y="40" text-anchor="middle">2. Press and conform</text>

<rect x="70" y="52" width="60" height="16" fill="#777" />

<path d="M70 68 C 40 90, 40 200, 70 215 L 70 240 L 130 240 L 130 215 C 160 200, 160 90, 130 68 Z" fill="`#efe3c8`" stroke="`#8a7a55`" />

<circle cx="62" cy="130" r="4" fill="none" stroke="`#8a7a55`" />

<circle cx="140" cy="130" r="4" fill="none" stroke="`#8a7a55`" />

<circle cx="100" cy="110" r="4" fill="none" stroke="`#8a7a55`" />

<circle cx="75" cy="190" r="4" fill="none" stroke="`#8a7a55`" />

<circle cx="125" cy="190" r="4" fill="none" stroke="`#8a7a55`" />

<rect x="80" y="190" width="40" height="50" fill="#556" />

<line x1="20" y1="240" x2="180" y2="240" stroke="#333" />

<text x="100" y="262" text-anchor="middle" font-size="11">Membrane wraps the object</text>

</g>

<g transform="translate(430,0)">

<text x="100" y="40" text-anchor="middle">3. Vacuum on: jam and lift</text>

<rect x="70" y="52" width="60" height="16" fill="#777" />

<line x1="100" y1="30" x2="100" y2="50" stroke="`#2f5fa5`" stroke-width="2" marker-end="url(#vArr)" transform="rotate(180 100 40)" />

<path d="M70 68 C 40 90, 40 200, 70 215 L 70 240 L 130 240 L 130 215 C 160 200, 160 90, 130 68 Z" fill="`#b9ad90`" stroke="`#5a4e30`" stroke-width="2" />

<rect x="80" y="190" width="40" height="50" fill="#556" />

<text x="100" y="262" text-anchor="middle" font-size="11">Grains locked: rigid, holds object</text>

<text x="100" y="278" text-anchor="middle" font-size="11" fill="`#2f5fa5`">Air evacuated through filter</text>

</g>

</svg>

### Gripper Anatomy

| Component | Function | Common choices |
| --- | --- | --- |
| Membrane | Contains the grains, transmits atmospheric pressure, provides the contact surface | Latex, silicone rubber, polyurethane, TPU film, neoprene, fabric-reinforced elastomer |
| Granular fill | Jamming medium | Ground coffee, glass beads, sand, silicone or polymer granules, plastic pellets, rice, ceramic beads |
| Filter | Lets air pass but retains grains | Fine mesh, porous plug, fabric or foam filter at the port |
| Port and plumbing | Connects the bag to the vacuum source | Rigid collar, tube, quick connectors |
| Mounting collar | Attaches the gripper to the robot flange | Machined or printed adapter with a seal |
| Vacuum source | Evacuates the bag | Diaphragm pump, rotary vane pump, venturi (ejector) |
| Valve | Switches vacuum, vent, and optional positive pressure | 3-way solenoid valve, proportional valve |
| Sensors | Monitor the state | Vacuum pressure sensor, force or load cell, tactile sensing |
| Controller | Sequences press, jam, lift, release | PLC or robot controller with I/O |

### Design Parameters

| Parameter | Effect | Guidance |
| --- | --- | --- |
| Grain material | Friction, hardness, density, durability | High-friction, durable grains hold best, with coffee and glass beads common starting points |
| Grain size | Conformity to small features versus jammed strength | Grains small relative to the gripper but not so small that they migrate into the filter or cause dust |
| Grain shape | Interlocking and packing | Irregular or angular grains lock better than smooth spheres, spheres flow better |
| Fill fraction | Soft-state fluidity and jammed stiffness | Fill so the unjammed bag is loose but still has enough mass to form a rigid body when jammed |
| Membrane thickness and stiffness | Conformability, durability, soft-state stiffness | Thin and stretchy for conformability, thicker for puncture resistance |
| Membrane surface | Friction with the object | Textured or high-friction coatings, sticky or tacky elastomers raise friction |
| Gripper shape and size | Object size range, access to tight spaces | Gripper large enough to wrap the object and avoid it contacting only a small cap |
| Neck or port diameter | Evacuation flow rate | Larger port and filter area reduce pump-down time |
| Vacuum level | Holding strength | Higher vacuum increases strength, with diminishing practical returns beyond about 80 to 90 kPa gauge from a typical pump [Inference: pump-dependent] |
| Press depth and speed | Wrap quality and object position | Press until the membrane reaches around the object's sides or widest feature |

**Grain material comparison**

| Grain type | Strengths | Drawbacks |
| --- | --- | --- |
| Ground coffee | Cheap, light, irregular, good jamming | Oils and dust, degrades, organic |
| Glass beads | Smooth flow, durable, consistent | Dense, can be abrasive, lower interlocking |
| Sand | Cheap, angular | Heavy, abrasive to membranes |
| Silicone or elastomer granules | Soft, gentle on membrane and objects | Lower jammed stiffness |
| Plastic pellets | Lightweight, consistent | Smooth, lower friction |
| Rice or seeds | Cheap, light | Organic, can break down |
| Ceramic beads | Hard, durable | Dense |

### Operating Sequence

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle: Idle (vented, soft)
    Approach: Approach object
    Press: Press into object, membrane conforms
    Evacuate: Vacuum on, grains jam
    Verify: Check vacuum level and hold
    Lift: Lift and transport
    Place: Position at destination
    Release: Vent, optional positive-pressure puff
    Idle --> Approach: pick command
    Approach --> Press: contact detected
    Press --> Evacuate: press depth or force reached
    Evacuate --> Verify: pressure at setpoint
    Verify --> Lift: pass
    Verify --> Press: fail, retry
    Lift --> Place: arrived
    Place --> Release: place command
    Release --> Idle: object freed
```

**Operating notes**

- Moving the gripper down onto the object and pressing the membrane around it before applying vacuum gives better wrap. Applying vacuum too early locks an incomplete shape.
- The object tends to **shift slightly** as the bag stiffens, so apply vacuum while the gripper holds the pressed position, then lift.
- Release is accelerated with a brief positive-pressure pulse (or a vent) so the bag returns to its fluid state quickly.
- Maintaining vacuum during transport compensates for small leaks. A pressure sensor confirms the jammed state before lifting.

### Quantitative Models

**Pump-down time.** For void volume $V_v=(1-\phi)V$ (the air space between grains) and effective pump speed $S$, isothermal exponential evacuation gives:

$$p(t)=p_0e^{-St/V_v},\qquad t=\frac{V_v}{S}\ln\frac{p_0}{p_t}$$

Real pump speed is reduced by the conductance $C$ of the filter, tubing, and granular bed:

$$\frac{1}{S_{eff}}=\frac{1}{S_p}+\frac{1}{C}$$

so the actual time is longer. [Inference: flow resistance through packed grains can dominate, so measure pump-down experimentally.]

**Required holding force.** For payload mass $m$, acceleration $a$, and safety factor $SF$:

$$F_{req}=SF\cdot m\,(g+a)$$

The gripper must satisfy $F_{hold}\ge F_{req}$ in the worst-case load direction, including lateral and torsional loading, which are often weaker than normal pull-off.

**Simulation.** Granular jamming is commonly modeled with the **discrete element method (DEM)** for grain-scale behavior, with **finite element** models of the membrane and continuum models (such as Drucker-Prager plasticity) for faster system-level studies. DEM-FEM coupling is possible but computationally expensive. [Unverified: emerging practice, with model fidelity varying by study.]

### Worked Example

The script estimates grain count, pump-down time, scaling with vacuum level, and a holding-force check for a spherical gripper.

**Example**

```python
import math

P_ATM = 101.325e3  # Pa

def grain_count(V, phi, d):
    Vg = math.pi * d**3 / 6.0
    return phi * V / Vg

def pump_down_time(V_total, phi, S, dP, p0=P_ATM):
    """Isothermal exponential pump-down of the void volume, ignoring flow resistance."""
    V_void = (1.0 - phi) * V_total
    p_target = p0 - dP
    return V_void / S * math.log(p0 / p_target), V_void

def friction_hold(mu, eta, dP, A_wrap):
    return mu * eta * dP * A_wrap

def suction_hold(dP, A_seal):
    return dP * A_seal

def required_force(SF, m, a, g=9.81):
    return SF * m * (g + a)

if __name__ == "__main__":
    r = 30e-3
    V = 4.0/3.0 * math.pi * r**3
    print(f"Gripper volume: {V*1e6:.1f} cm^3")
    print(f"Grains (d = 1 mm, phi = 0.60): {grain_count(V, 0.60, 1e-3):,.0f}")

    S = 5.0 / 1000.0 / 60.0          # 5 L/min -> m^3/s
    t, Vv = pump_down_time(V, 0.60, S, 80e3)
    print(f"Void volume: {Vv*1e6:.1f} cm^3, pump-down time to -80 kPa at 5 L/min: {t:.2f} s")

    print("\nScaling with vacuum level (phi_int = 30 deg):")
    print(" dP(kPa)  tau_max(kPa)  E_rel")
    for dP in (20e3, 40e3, 60e3, 80e3):
        tau = dP * math.tan(math.radians(30))
        e_rel = (dP / 80e3) ** (1.0/3.0)
        print(f"  {dP/1e3:5.0f}   {tau/1e3:10.1f}   {e_rel:6.2f}")

    Ff = friction_hold(mu=0.5, eta=0.3, dP=80e3, A_wrap=20e-4)
    Fs = suction_hold(80e3, 10e-4)
    Freq = required_force(SF=2.0, m=0.5, a=2.0)
    print(f"\nFriction hold estimate : {Ff:.1f} N")
    print(f"Suction hold (ideal)   : {Fs:.1f} N")
    print(f"Required (SF=2, 0.5 kg, a=2 m/s^2): {Freq:.2f} N")
    print(f"Achieved safety factor, friction only: {Ff / (0.5*(9.81+2.0)):.2f}")
```

**Output**

```text
Gripper volume: 113.1 cm^3
Grains (d = 1 mm, phi = 0.60): 129,600
Void volume: 45.2 cm^3, pump-down time to -80 kPa at 5 L/min: 0.85 s
Scaling with vacuum level (phi_int = 30 deg):
 dP(kPa)  tau_max(kPa)  E_rel
     20         11.5     0.63
     40         23.1     0.79
     60         34.6     0.91
     80         46.2     1.00

Friction hold estimate : 24.0 N
Suction hold (ideal)   : 80.0 N
Required (SF=2, 0.5 kg, a=2 m/s^2): 11.81 N
Achieved safety factor, friction only: 4.06
```

**Interpreting the results**

- A 6 cm diameter gripper contains on the order of 10⁵ grains of 1 mm size, which is why continuum granular models are often adequate for design.
- The ideal pump-down is under one second. Real times are longer because filter and bed conductance throttle the flow.
- Shear strength scales linearly with vacuum in the model, while relative stiffness falls only to about 63% at one quarter of the vacuum. This suggests that moderate vacuum can give useful stiffness but strength drops faster.
- The friction-only estimate (with an assumed transmission efficiency of 0.3) exceeds the required force by a factor of about 4 for the 0.5 kg payload, while ideal suction is larger still but only applies to a sealed, flat, nonporous region. These are screening values, and the assumed $\mu$, $\eta$, and contact areas dominate the uncertainty. Real results may vary, so verify with pull-off tests.

### Variants and Extensions

| Variant | Idea | Benefit |
| --- | --- | --- |
| Positive-pressure universal gripper | Inflate the bag, press, then jam with vacuum, or use positive pressure to assist release | Faster release, different contact geometry |
| Granular fingers or fingertips | Small jamming bags used as compliant pads on multi-finger hands | Adaptive contact surfaces |
| Jamming "skin" or sleeve | Granular layer around a rigid or soft core | Variable stiffness on a body or finger |
| Hybrid suction and jamming | Add a seal ring or suction cup around the bag | More holding from sealed surfaces |
| Vibration-assisted release | Vibrate to fluidize the medium | Cleaner release, reduced residual adhesion |
| Fluid-filled or hybrid media | Mix of grains and liquid, or non-granular jamming elements | Tuned compliance and density |
| Layered or fiber jamming add-ons | Combine with other jamming types | Higher stiffness in slender designs |
| Multi-chamber bags | Independently jammed compartments | Better control of wrap and release |
| Sealed, food-safe or ESD-safe designs | Appropriate materials and cleanable surfaces | Food handling, electronics |

### Integration and Control

- **Robot mounting**: use a compliant or force-limited flange or a force sensor to control press depth.
- **Motion planning**: align the gripper over the object center of mass, press slowly, hold position during jamming, then lift. Lifting too early or too fast reduces success.
- **Object position uncertainty**: a large capture range is one of the main advantages, so vision-based alignment need not be precise.
- **Sensing and verification**: vacuum pressure, motor or pump current, and force sensing confirm contact and hold.
- **Plumbing**: short, large-bore lines and a large filter area reduce pump-down and release times.
- **Pump selection**: balance flow rate (for speed) against ultimate vacuum (for strength). Ejectors are compact but use compressed air.
- **Cycle time**: dominated by approach, press, evacuation, and release, with evacuation and release often taking about a second or less in small systems [Inference: depends on size and pump].
- **Maintenance**: monitor membrane wear, grain loss or degradation, and filter clogging.

### Characterization and Testing

- **Pull-off (normal) force** at several vacuum levels and object shapes.
- **Shear and torsional holding force**, because performance differs by loading direction.
- **Object-set grasp trials** using a diverse benchmark set of shapes, sizes, weights, and materials, recording success rate and failure modes.
- **Stiffness measurement** (indentation or bending) of the jammed bag versus vacuum level.
- **Pump-down and release time** measured with a pressure sensor.
- **Repeatability and cycle life**: hundreds or thousands of cycles to detect membrane wear, grain damage, and leakage.
- **Environmental tests**: moisture, dust, oil, temperature, and slippery surfaces.

### Failure Modes and Mitigations

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Object slips during lift | Low friction, insufficient wrap, low vacuum | Higher-friction membrane, deeper press, higher vacuum |
| Object shifts when jamming | Membrane motion as grains lock | Hold press position, apply vacuum under load, slow lift |
| Leak or vacuum loss | Membrane puncture, loose fittings, porous object | Puncture-resistant membrane, seal checks, leak detection |
| Filter clog | Dust or fine grain fragments | Larger filter, cleaning, grain screening |
| Slow release | Residual vacuum, tight jamming | Vent valve, positive-pressure puff, vibration |
| Grain degradation | Wear, breakage, moisture | Durable grains, sealed design, periodic replacement |
| Membrane wear or tear | Sharp or abrasive objects | Tougher or fabric-reinforced membrane, protective layer |
| Poor grip on small objects | Object smaller than the wrap scale | Smaller gripper or finer grains |
| Poor grip on thin flat objects on a flat surface | Cannot wrap beneath the object | Use vacuum cups or other methods for flat parts |
| Weak lateral holding | Friction-limited in shear | Increase wrap depth, interlocking features, use higher vacuum |
| Contamination of objects | Grain dust or membrane transfer | Food-safe materials, clean membranes, sealed design |

### Applications

- Pick-and-place of irregular objects in logistics, parcel handling, and bin picking.
- Food handling of items with variable shapes (with appropriate food-safe materials).
- Laboratory automation and handling of diverse containers.
- Handling parts with unknown or varying geometry in flexible manufacturing.
- Research platforms for soft manipulation, with granular pads in multi-finger hands.
- Field robotics and rapid prototyping, where a single gripper must handle varied objects.

### Limitations and Open Challenges

- **Low positioning precision**: the object can shift, and the compliant bag cannot define its pose accurately.
- **Weak performance** on very small, thin, slippery, or very heavy objects relative to the gripper size.
- **Vacuum supply** adds hardware, and leaks reduce reliability.
- **Wear** in the membrane and grains limits lifetime, especially with abrasive objects.
- **Predictive design** remains largely empirical, and models need calibration for specific grains and membranes.
- **Release behavior** can leave residue or require positive-pressure assistance.
- Achieving higher holding force per unit gripper mass and faster cycles without sacrificing universality remains an active research direction.

**Conclusion**

Granular jamming universal grippers turn a passive bag of grains into a shape-adapting, controllable-stiffness end-effector using a single vacuum input. The holding force arises from friction, interlocking, and suction, and the shear strength rises with the pressure difference across the membrane. Dependable performance comes from choosing grains and membrane for the target objects, pressing to wrap before jamming, giving the system enough vacuum flow for a fast cycle, and verifying hold with pressure and force sensing. The design is best suited to tolerant, shape-diverse picking tasks rather than precision placement.

**Representative Literature**

[Unverified: listed from memory, so confirm titles, authors, and years in the original publications.]

- Brown et al., "Universal robotic gripper based on the jamming of granular material," PNAS (2010).
- Amend et al., "A positive pressure universal gripper based on the jamming of granular material," IEEE Transactions on Robotics (2012).
- Liu and Nagel, "Jamming is not just cool any more," Nature (1998).
- Cheng et al., "Design and analysis of a robust, low-cost, highly articulated manipulator enabled by jamming of granular media," ICRA (2012).
- Fitzgerald et al., review of jamming actuation in soft robotics, Actuators (2020).

### Related Topics

**Related Topics**

- Layer jamming and fiber jamming structures
- Variable stiffness mechanisms for soft end-effectors
- Discrete element method simulation of granular media
- Vacuum generation, ejectors, and pneumatic circuit design for grippers
- Membrane materials and puncture-resistant skins
- Grain selection, packing, and rheology of granular media
- Hybrid suction and jamming end-effectors
- Grasp planning and benchmarking on diverse object sets
- Release strategies: positive pressure and vibration
- Tactile sensing and slip detection for universal grippers