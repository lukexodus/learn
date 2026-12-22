## Pneumatic artificial muscles


Pneumatic artificial muscles (PAMs) are contractile fluid-power actuators. Pressurizing a flexible, fiber-reinforced membrane makes it expand radially and shorten axially, producing a pulling force. Compared with a conventional pneumatic cylinder, a PAM has no sliding seal, no piston and no rod, so it has almost no stick-slip friction and low moving mass. It is also inherently compliant. These traits make PAMs attractive for compliant end-effectors, soft grippers, force-controlled tooling and human-safe robotic hands.

### Definition and Scope

A PAM converts pneumatic energy into linear contractile work through deformation of an elastic chamber constrained by a fiber structure (braid, pleats, folds or embedded cords). Key terms:

- **Contraction ratio** $\varepsilon = (L_0 - L)/L_0$, where $L_0$ is the rest length and $L$ the current length.
- **Blocking force** $F_0$: force at $\varepsilon = 0$ (fixed ends) for a given pressure.
- **Free contraction** $\varepsilon_{max}$: contraction at zero load for a given pressure.
- **Gauge pressure** $P$: pressure above atmospheric (the working quantity in the models below).

### Historical Development

| Period | Milestone |
| --- | --- |
| 1950s | J. L. McKibben develops a braided-sleeve muscle for polio orthoses (the "McKibben muscle"). |
| 1980s | Bridgestone commercializes the Rubbertuator, a braided rubber actuator used in robot arms. |
| 1990s | Chou and Hannaford publish the standard virtual-work model; Shadow Robot Company popularizes the "Air Muscle". |
| Late 1990s to 2000s | The Vrije Universiteit Brussel develops the pleated PAM (PPAM); Festo introduces the Fluidic Muscle (DMSP/MAS). |
| 2010s to present | Soft robotics brings fabric, origami, vacuum-driven and thin-fiber muscle variants, and self-sensing designs. |

### Operating Principle

A McKibben-type muscle consists of an inner elastomer bladder surrounded by a helically braided sleeve of inextensible fibers. When pressurized, the bladder tries to expand, but the fibers fix their own length. The only way to increase enclosed volume is for the braid angle to increase, which shortens the muscle and widens it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="Arial, sans-serif" font-size="13">

<rect width="720" height="340" fill="`#ffffff`" />

<text x="360" y="24" text-anchor="middle" font-weight="bold" font-size="15">McKibben Muscle: Relaxed vs. Pressurized (svg_diagram)</text>

<text x="90" y="56" font-weight="bold">Relaxed: small braid angle θ0</text>

<rect x="90" y="70" width="500" height="40" rx="8" fill="`#cfe3f5`" stroke="`#1f4e79`" stroke-width="2" />

<rect x="90" y="70" width="500" height="40" rx="8" fill="url(#braidA)" />

<rect x="70" y="78" width="20" height="24" fill="#555" />

<rect x="590" y="78" width="20" height="24" fill="#555" />

<line x1="40" y1="90" x2="70" y2="90" stroke="#555" stroke-width="4" />

<text x="10" y="124">Air port</text>

<line x1="610" y1="90" x2="640" y2="90" stroke="#555" stroke-width="4" />

<text x="600" y="124">Load / anchor</text>

<line x1="90" y1="140" x2="590" y2="140" stroke="#333" stroke-width="1.5" />

<line x1="90" y1="133" x2="90" y2="147" stroke="#333" stroke-width="1.5" />

<line x1="590" y1="133" x2="590" y2="147" stroke="#333" stroke-width="1.5" />

<text x="340" y="158" text-anchor="middle">L0</text>

<text x="90" y="186" font-weight="bold">Pressurized: braid angle θ increases (limit about 54.7°)</text>

<rect x="90" y="200" width="375" height="60" rx="12" fill="`#cfe3f5`" stroke="`#1f4e79`" stroke-width="2" />

<rect x="90" y="200" width="375" height="60" rx="12" fill="url(#braidB)" />

<rect x="70" y="218" width="20" height="24" fill="#555" />

<rect x="465" y="218" width="20" height="24" fill="#555" />

<line x1="40" y1="230" x2="70" y2="230" stroke="#555" stroke-width="4" />

<line x1="590" y1="195" x2="590" y2="270" stroke="#888" stroke-width="1.5" stroke-dasharray="4 3" />

<line x1="585" y1="230" x2="495" y2="230" stroke="`#c0392b`" stroke-width="3" marker-end="url(#arr)" />

<text x="495" y="215" fill="`#c0392b`">Pull force F</text>

<text x="495" y="252" fill="`#c0392b`">ΔL = εL0</text>

<line x1="90" y1="285" x2="465" y2="285" stroke="#333" stroke-width="1.5" />

<line x1="90" y1="278" x2="90" y2="292" stroke="#333" stroke-width="1.5" />

<line x1="465" y1="278" x2="465" y2="292" stroke="#333" stroke-width="1.5" />

<text x="277" y="305" text-anchor="middle">L = L0(1 − ε)</text>

<text x="360" y="328" text-anchor="middle" fill="#555">Axial shortening is accompanied by radial expansion</text>

</svg>

### Taxonomy of Pneumatic Artificial Muscles

| Type | Construction | Strengths | Limitations |
| --- | --- | --- | --- |
| McKibben (braided) | Elastomer bladder + helical braid | Simple, cheap, high force, well modeled | Friction hysteresis, threshold pressure, braid wear |
| Festo Fluidic Muscle | Fibers embedded in the elastomer tube | Robust, long life, standardized fittings | Fixed catalog sizes, limited stroke (about 25%) |
| Reverse McKibben | Axial extension when pressurized | Pushing or extending motion | Buckling, lower force |
| Pleated (PPAM) | Folded membrane with axial fibers | Very low hysteresis, no threshold pressure, high force at zero stroke | More complex fabrication, larger diameter |
| Yarlott / ROMAC / Paynter | Folded or hyperboloid membrane variants | Low friction | Specialized, bulky |
| Bellows or origami | Folded polymer or fabric skeleton | Programmable motion, high strain | Lower pressure rating, custom manufacture |
| Fabric or textile PAM | Woven or knit airtight textile | Wearable, lightweight | Limited cycle life, leakage |
| Vacuum-driven (e.g., VAMP-style) | Negative gauge pressure collapses a skeleton | Intrinsically safer, no burst risk | Limited to about 1 atm differential |
| Thin McKibben | Small-diameter tubes, often in bundles | Muscle-like arrays, scalable force | Manufacturing precision |
| FREE (fiber-reinforced elastomeric enclosure) | Programmable fiber angles | Twisting, bending and extension modes | Complex modeling |

### Mathematical Modeling

#### Geometry of the Braided Sleeve

For a fiber of length $b$ that makes $n$ turns around the muscle, with braid angle $\theta$ relative to the axis:

$$L = b\cos\theta, \qquad D = \frac{b\sin\theta}{n\pi}$$

The enclosed (cylindrical) volume is

$$V = \frac{\pi D^2 L}{4} = \frac{b^3 \sin^2\theta\cos\theta}{4\pi n^2}$$

#### Force from Virtual Work

Neglecting bladder elasticity, friction and end effects, the work done by the gas equals the mechanical work output: $P\,dV = -F\,dL$. Differentiating gives

$$F = -P\frac{dV}{dL} = \frac{P b^2}{4\pi n^2}\left(3\cos^2\theta - 1\right)$$

Expressed in terms of the initial diameter $D_0$ and initial braid angle $\theta_0$:

$$F = \frac{\pi D_0^2 P}{4}\cdot\frac{3\cos^2\theta - 1}{\sin^2\theta_0}$$

Since $\cos\theta = (1-\varepsilon)\cos\theta_0$, the force can be written directly in terms of contraction (the Tondu and Lopez form, with $r_0 = D_0/2$):

$$F = \pi r_0^2 P\left[a(1-\varepsilon)^2 - b\right], \qquad a = \frac{3}{\tan^2\theta_0},\quad b = \frac{1}{\sin^2\theta_0}$$

**Key Points**

- The force is linear in pressure and decreases roughly quadratically with contraction.
- Force reaches zero when $3\cos^2\theta = 1$, i.e., $\theta = \arccos(1/\sqrt{3}) \approx 54.7^\circ$ (the "magic angle").
- The ideal maximum contraction is $\varepsilon_{max} = 1 - \dfrac{\cos 54.7^\circ}{\cos\theta_0} = 1 - \dfrac{0.577}{\cos\theta_0}$.
- If $\theta_0 < 54.7^\circ$, the muscle contracts; if $\theta_0 > 54.7^\circ$, it extends when pressurized.
- Real muscles typically reach less than the ideal contraction (commonly about 20 to 30%, and fewer than the 35 to 40% the ideal model predicts), because of end-fitting dead length, bladder elasticity and fiber geometry.

#### Non-Ideal Corrections

Practical models add several terms to the ideal expression:

1. **Bladder and sheath elasticity**: stored elastic energy reduces output force and raises the threshold pressure.
2. **End fittings**: part of the length does not deform, so the effective $L_0$ is shorter than the nominal length.
3. **Friction and hysteresis**: Coulomb-type friction between braid, bladder and fibers makes force depend on whether the muscle is inflating or deflating.
4. **Empirical corrections**: Tondu and Lopez introduced a fitted coefficient $k$, giving $F = \pi r_0^2 P[a(1-k\varepsilon)^2 - b]$, which captures non-ideal geometry. The value of $k$ is muscle-specific and must be identified experimentally.

#### Stiffness and Compliance

At constant pressure, the ideal stiffness is

$$K = \frac{dF}{dL} = \frac{3PL}{2\pi n^2}$$

Stiffness therefore rises with pressure. This is the basis of variable-compliance behavior: the actuator is a controllable spring. The gas compressibility adds further passive compliance when the valve is closed (constant mass rather than constant pressure). Exact values depend on thermodynamic assumptions and hardware.

#### Pneumatic Dynamics

Using the ideal-gas law and an adiabatic assumption, the pressure in the muscle volume $V$ evolves as

$$\frac{dP}{dt} = \frac{\gamma}{V}\left(R T\,\dot{m} - P\frac{dV}{dt}\right)$$

where $\dot{m}$ is net mass flow, $\gamma \approx 1.4$ for air, $R$ is the specific gas constant and $T$ is temperature. Valve mass flow through an orifice of effective area $A$ with upstream pressure $P_u$ in the choked regime (downstream/upstream pressure ratio $\le 0.528$) is

$$\dot{m} = C_d A P_u\sqrt{\frac{\gamma}{R T}}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{2(\gamma-1)}}$$

Subsonic flow follows a different expression. Flow is the main bandwidth limiter, because the muscle must be filled and emptied through a valve.

#### Hysteresis and Phenomenological Models

Common approaches to represent the real behavior:

- **Three-element (Hill-type) model**: a pressure-dependent contractile force element in parallel with a spring and a damper (Reynolds et al. style).
- **Hysteresis operators**: Prandtl-Ishlinskii, Preisach or Maxwell-slip models identified from experimental pressure/length loops.
- **Neural or data-driven models**: used where first-principles models are inaccurate.

### Worked Example

**Example**: ideal blocking and contracting force of a McKibben muscle with $D_0 = 10$ mm, $\theta_0 = 25^\circ$, $P = 0.5$ MPa (5 bar gauge).

Nominal pressure force: $\pi D_0^2 P/4 = 7.854\times10^{-5}\,\text{m}^2 \times 5\times10^{5}\,\text{Pa} = 39.27$ N.

At $\varepsilon = 0$: $(3\cos^2 25^\circ - 1)/\sin^2 25^\circ = 8.198$, so $F_0 = 39.27 \times 8.198 \approx 322$ N.

A Python script to reproduce the force curve:

```python
import numpy as np

def mckibben_force(P, D0, theta0_deg, eps):
    """Ideal McKibben force (N). P in Pa (gauge), D0 in m."""
    th0 = np.radians(theta0_deg)
    cos_th = (1.0 - eps) * np.cos(th0)
    return (np.pi * D0**2 * P / 4.0) * (3.0 * cos_th**2 - 1.0) / np.sin(th0)**2

def max_contraction(theta0_deg):
    th0 = np.radians(theta0_deg)
    return 1.0 - (1.0 / np.sqrt(3.0)) / np.cos(th0)

def volume_ratio(theta0_deg, eps):
    """Enclosed volume V/V0 (ideal geometry)."""
    th0 = np.radians(theta0_deg)
    cos_th = (1.0 - eps) * np.cos(th0)
    sin2 = 1.0 - cos_th**2
    return (sin2 * cos_th) / (np.sin(th0)**2 * np.cos(th0))

for eps in [0.0, 0.1, 0.2, 0.3]:
    F = mckibben_force(0.5e6, 0.010, 25.0, eps)
    print(f"eps={eps:.1f}  F={F:6.1f} N  V/V0={volume_ratio(25.0, eps):.2f}")
print(f"eps_max = {max_contraction(25.0):.3f}")
```

**Output** (ideal values computed from the equations; real muscles deliver noticeably less, typically in the region of 60 to 80% of the ideal force, which is a rule of thumb rather than a guarantee):

| $\varepsilon$ | Ideal force (N) |
| --- | --- |
| 0.0 | 321.9 |
| 0.1 | 219.0 |
| 0.2 | 126.9 |
| 0.3 | 45.6 |
| $\varepsilon_{max}$ | 0 at $\varepsilon \approx 0.363$ |

At 20% contraction, the enclosed volume is about 2.1 times the rest volume (ideal geometry), so air consumption per stroke is substantial compared with the muscle's small initial volume.

### Construction, Materials, and Manufacturing

- **Bladder**: silicone, natural latex, EPDM, butyl or polyurethane. Silicone and latex offer high elasticity but moderate abrasion resistance. Butyl offers lower air permeability.
- **Sheath**: nylon, polyester (PET), aramid or UHMWPE fibers in a biaxial braid. Fibers must have very low elongation, since fiber stretch reduces force and stroke.
- **End fittings**: crimped or swaged ferrules, clamps and cast end caps. One end carries the air port. The fitting is the most common point of failure under cyclic load, because stress concentrates at the sleeve termination.
- **Assembly**: cut the braid to length, seat the bladder, then seal and clamp both ends. For repeatable behavior, control braid angle, fiber pitch and clamp torque.
- **Embedded-fiber designs** (e.g., commercial fluidic muscles) integrate the fibers within the elastomer wall, which reduces friction between layers and improves life.

### Commercial Examples

The values below are approximate catalog figures that vary between product revisions; always confirm them in the current manufacturer datasheet.

| Product | Notes |
| --- | --- |
| Festo DMSP / MAS Fluidic Muscle | Typical nominal diameters 10, 20 and 40 mm; contraction up to about 25%; operating pressure up to about 6 to 8 bar; force for a given diameter can be many times that of a conventional cylinder of the same size (manufacturer claim). |
| Shadow Air Muscle | Small-diameter McKibben-type muscle, historically used in the pneumatic variant of the Shadow Dexterous Hand. |
| Bridgestone Rubbertuator | Historic industrial rubber actuator; no longer a mainstream product [Unverified current availability]. |

### Antagonistic Configurations and Variable Stiffness

Because a PAM only pulls, a rotary joint normally uses two muscles in an antagonistic pair acting over a pulley, tendon or lever arm of radius $r$.

$$\tau = r\left(F_1 - F_2\right), \qquad S_{joint} = r^2\left(K_1 + K_2\right)$$

Control pressures are split into a common-mode and a differential component:

$$P_1 = P_c + \Delta P, \qquad P_2 = P_c - \Delta P$$

- $\Delta P$ controls joint torque or position.
- $P_c$ controls joint stiffness, because $K \propto P$.

A gripper built this way can grip firmly with high $P_c$ or gently with low $P_c$, using the same mechanism.

### Control Strategies

PAMs are nonlinear, hysteretic and time-varying, so control approaches range from simple to advanced:

1. **Open-loop pressure control**: a proportional pressure regulator sets $P$; force follows the static model. Adequate for clamping and constant-force tools.
2. **PID with feedforward**: a PID loop on length or force, with feedforward from the inverse static model.
3. **Gain-scheduled or adaptive control**: compensates for changes in operating point and temperature.
4. **Sliding-mode and robust control**: handles model uncertainty and hysteresis.
5. **Model-predictive and learning-based control**: uses identified hysteresis or neural models.

```mermaid
flowchart LR
    R["Reference: force or position"] --> C["Controller: PID + feedforward + hysteresis compensation"]
    C --> V["Proportional valve or PWM solenoid valves"]
    S["Air supply with filter and regulator"] --> V
    V --> M["Pneumatic artificial muscle"]
    M --> L["Load / end-effector"]
    PS["Pressure sensor"] --> C
    M --> PS
    LS["Length or force sensor"] --> C
    L --> LS
```

A minimal discrete-time control loop (C++-style pseudocode for a microcontroller):

```cpp
// Antagonistic joint: position control with stiffness setpoint
float Kp = 120.0f, Ki = 40.0f, Kd = 2.0f;   // tuned experimentally
float Pc = 250e3f;                           // common-mode pressure setpoint (Pa)
float integ = 0.0f, prevErr = 0.0f;

void controlStep(float theta_ref, float theta_meas, float dt) {
    float err = theta_ref - theta_meas;
    integ += err * dt;
    float deriv = (err - prevErr) / dt;
    prevErr = err;

    float dP = Kp * err + Ki * integ + Kd * deriv;       // differential pressure
    dP = constrain(dP, -Pc * 0.9f, Pc * 0.9f);           // saturation / anti-windup region

    setPressure(MUSCLE_FLEXOR,  Pc + dP);   // proportional regulator command
    setPressure(MUSCLE_EXTENSOR, Pc - dP);
}
```

Bandwidth is generally limited to a few hertz up to roughly ten hertz for typical valve-driven systems [Inference; depends on valve flow capacity, muscle volume and load].

### Pneumatic Supply and Valve Selection

- **Supply**: clean, dry, filtered and regulated air; oil-free is preferred for elastomer longevity. Typical supply is 6 to 8 bar, but muscles must be operated within their rated maximum pressure.
- **Proportional pressure regulators** give smooth, quiet control and are the usual choice for force and gripping tools.
- **Fast 3/2 or 2/2 solenoid valves with PWM** offer low cost and high flow, at the price of noise and pressure ripple.
- **Servo-valves** provide the best dynamic performance at higher cost.
- **Valve placement**: mount valves close to the muscle to minimize tube volume and delay.
- **Exhaust**: use silencers; fast exhaust valves improve deflation speed.

### Applications in End-Effectors and Tooling

- **Soft and compliant grippers**: PAMs drive tendon-actuated fingers or gripper jaws, giving gentle, adaptive grasps of fragile or irregular objects (food, glassware, electronics).
- **Dexterous robot hands**: arrays of small muscles in the forearm drive finger tendons, with antagonistic pairs per joint.
- **Force-controlled tooling**: sanding, polishing, deburring and grinding heads use PAM-based compliance to keep contact force constant despite surface variation. Pressure regulation sets force directly, because $F \propto P$ at a given stroke.
- **Compliant wrists and compensation units**: PAMs provide adjustable-stiffness floating mounts and rapid alignment correction in assembly (peg-in-hole, connector insertion).
- **Clamping and fixturing**: high-force, short-stroke clamping where a compact, vibration-tolerant actuator is useful.
- **Wearable and rehabilitation end-effectors**: assistive gloves and exoskeleton hand modules exploit the low weight and human-safe compliance.
- **Hazardous or clean environments**: no electric spark at the actuator, which suits explosive atmospheres, and no lubricant, which suits cleanrooms.

### Comparison with Other Actuators

| Property | PAM | Pneumatic cylinder | Electric motor + gearbox | Hydraulic cylinder | SMA / dielectric elastomer |
| --- | --- | --- | --- | --- | --- |
| Force-to-weight | Very high | Moderate | Moderate | Very high | Varies |
| Stroke | Short (about 25%) | Long | Unlimited (rotary) | Long | Short |
| Friction/stick-slip | Very low (mainly internal) | Significant | Low | Moderate | Low |
| Compliance | Inherent, adjustable | Moderate | Needs series elastic design | Stiff | Material dependent |
| Positioning accuracy | Low to moderate | Moderate | Very high | High | Low |
| Bandwidth | Low | Moderate | High | High | Low to moderate |
| Energy efficiency | Low (compressed air) | Low | High | Moderate | Low |
| Safety near humans | Excellent | Good | Needs protective measures | Poor (high pressure, leaks) | Good |

### Design Guidelines and Sizing Procedure

1. **Define requirements**: required force at working stroke, stroke length, speed, duty cycle and supply pressure.
2. **Choose the stroke fraction**: design for $\varepsilon \le 0.2$ to $0.25$, because force collapses near the limit and fatigue life drops at high strain.
3. **Select $\theta_0$ and diameter** (or choose a catalog size) using the force equation with a derating factor for real losses (e.g., 0.6 to 0.7 [Inference, muscle dependent]).
4. **Compute rest length**: $L_0 = s/\varepsilon$ for stroke $s$.
5. **Add margin**: keep working pressure below the rated maximum.
6. **Choose valves** by required fill/exhaust rate, using the volume change (see the volume ratio above).
7. **Design mountings** with alignment, free rotation and no side loading or twist.

**Example**: a gripper needs 150 N at 10% contraction and 20 mm stroke, with 4 bar working pressure and $\theta_0 = 25^\circ$.

- Derate with an assumed efficiency factor of 0.7: ideal force required $\approx 214$ N.
- Ideal force per unit of $\pi D_0^2P/4$ at $\varepsilon = 0.1$ is 5.576.
- Required area: $A = 214/(4\times10^5 \times 5.576) \approx 9.6\times10^{-5}$ m², giving $D_0 \approx 11.1$ mm, so a 12 mm muscle is appropriate.
- Rest length: $L_0 = 20\text{ mm}/0.1 = 200$ mm.

### Failure Modes, Maintenance, and Safety

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Fitting pull-out or blow-off | Overpressure, poor crimp, cyclic overload | Use rated fittings, limit pressure, inspect regularly |
| Bladder rupture or leak | Abrasion, fatigue, ozone or chemical attack | Choose compatible elastomer, avoid sharp edges |
| Braid fraying | Rubbing, over-contraction | Guards, limit stroke with hard stops |
| Creep and drift | Elastomer relaxation, temperature | Periodic recalibration, closed-loop control |
| Twisting | Non-axial mounting | Use swivel joints and aligned mounts |

**Safety notes**

- Pressurized muscles store energy. A failed tube can whip or a fitting can eject, so enclose or shield the muscle where people are nearby.
- Include a pressure relief valve and an exhaust path to a safe state on power loss.
- Follow applicable standards for pneumatic systems (e.g., ISO 4414) and robot safety standards (e.g., ISO 10218, ISO/TS 15066 for collaborative operation) [verify the current edition for your jurisdiction].

### Testing and Characterization

- **Isometric test**: fix length, ramp pressure, record force; yields the force-pressure map and threshold pressure.
- **Isobaric test**: hold pressure, vary length; yields the force-contraction curve and stiffness.
- **Isotonic test**: apply constant load, vary pressure; yields contraction and hysteresis loops.
- **Dynamic test**: step or sinusoidal pressure inputs; yields bandwidth and delay.
- **Fatigue test**: cycle at rated pressure and stroke until leakage or loss of force.
- **Instrumentation**: load cell, linear encoder or string potentiometer, fast pressure transducer and a data acquisition system sampling at 1 kHz or above.

### Current Research Trends

- **Self-sensing muscles**: capacitive, inductive or resistive elements embedded in the sleeve estimate length without an external sensor.
- **Fabric and origami muscles**: lightweight, wearable and large-strain designs.
- **Vacuum-driven muscles**: lower hazard, since failure cannot cause explosive release.
- **Programmable fiber architectures** (FREE-style): the same actuator can twist, bend or extend by design.
- **Hybrid systems**: PAMs combined with series elastic elements, locking mechanisms or electroadhesion to hold force without continuous air consumption.
- **Energy-saving drive circuits**: pressure recovery, local compressors and miniature pumps for mobile systems.

**Conclusion**

Pneumatic artificial muscles trade positioning precision and energy efficiency for exceptional force-to-weight ratio, intrinsic compliance and mechanical simplicity. In end-effectors and tooling, they excel where gentle, adaptive or force-controlled interaction matters more than speed or accuracy: soft grippers, compliant wrists and polishing heads. Success depends on correct sizing with the force and contraction equations, appropriate valve selection and a control strategy that accounts for hysteresis and nonlinearity.

**Related Topics**

- Soft robotic grippers and fluidic elastomer actuators (FEAs)
- Antagonistic actuation and variable stiffness actuators (VSA)
- Series elastic actuators (SEA)
- Pneumatic valve technology: proportional and servo valves
- Hysteresis modeling (Prandtl-Ishlinskii, Preisach) and compensation
- Vacuum grippers and suction cup end-effectors
- Shape memory alloy and electroactive polymer actuators
- Electrohydraulic artificial muscles (HASEL)
- Force-controlled finishing tools and compliant tool holders
- Exoskeleton and wearable assistive actuation