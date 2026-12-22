## Tendon Driven Soft Fingers


### Overview

A **tendon driven soft finger** is a compliant finger body, usually an elastomer, a 3D-printed flexible structure, or a soft-rigid hybrid, that bends when a cable (the *tendon*) running along it is pulled. The tendon is routed at an offset from the finger's neutral axis. Tension therefore produces a bending moment, and the finger curls toward the tendon side. A motor, servo, or other actuator sits at the base (often remote from the finger) and winds the tendon on a spool.

**Key Points**

- Bending is produced by **tendon tension $T$ acting at an offset $d$** from the neutral axis, giving a moment $M=Td$.
- Tendon actuation separates the actuator from the finger. The finger stays light, soft, and compact, and the actuator can be placed in the arm or base.
- Compared with pneumatic soft actuators, tendon systems give **fast response, direct position or force control, no compressor, and easy sensing (tendon length, tension, motor current)**. Their drawbacks are friction, backlash, tendon slack and creep, and stress concentration at tendon anchors.
- Design revolves around tendon routing, backbone stiffness and anisotropy, anchor design, and managing friction and compression in the transmission.

### Operating Principle

**Single-tendon bending.** A tendon routed along one side of the finger and anchored at the tip applies a tension $T$. With the routing parallel to the backbone at offset $d$, the bending moment in each cross-section is approximately constant:

$$M=Td$$

For a finger with flexural rigidity $EI$ (modulus $E$ times second moment of area $I$) and length $L$, the Euler-Bernoulli curvature and total bending angle are:

$$\kappa=\frac{Td}{EI},\qquad \theta=\kappa L=\frac{TdL}{EI}$$

**Tendon displacement (stroke).** For an inextensible backbone, the tendon pulls in by:

$$\Delta s=d\,\theta$$

so the tendon stroke is proportional to the offset and to the bending angle.

**Energy check.** The work done by the tendon equals the stored elastic energy, $\int T\,ds=\tfrac{1}{2}\frac{EI}{L}\theta^2$, which confirms the model is self-consistent.

**Axial compression.** Tendon tension also compresses the backbone. The compressive strain is approximately:

$$\varepsilon_c\approx\frac{T}{EA}$$

For soft elastomers this is not negligible, and it can shorten the finger and cause buckling if the backbone is not constrained. [Inference: the magnitude depends on the elastomer's nonlinear stress-strain behavior, so treat linear estimates as order-of-magnitude.]

### Illustration: Offset Tendon Bending

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 290" role="img" font-family="sans-serif" font-size="12">

<title>Tendon-Driven Soft Finger: Offset Tendon Bending (svg_diagram)</title>

<text x="320" y="20" text-anchor="middle" font-weight="bold">Tendon-Driven Soft Finger: Offset Tendon Bending (svg_diagram)</text>

<text x="150" y="55" text-anchor="middle">Relaxed (T = 0)</text>

<rect x="50" y="110" width="200" height="40" fill="`#e6edf5`" stroke="#556" />

<line x1="50" y1="130" x2="250" y2="130" stroke="#777" stroke-dasharray="2 3" />

<line x1="20" y1="118" x2="250" y2="118" stroke="`#b03030`" stroke-width="2" stroke-dasharray="6 3" />

<circle cx="250" cy="118" r="4" fill="`#b03030`" />

<line x1="150" y1="118" x2="150" y2="130" stroke="#222" />

<text x="160" y="127" font-size="11">d</text>

<text x="150" y="175" text-anchor="middle" font-size="11">Neutral axis (dotted), tendon offset d</text>

<text x="150" y="192" text-anchor="middle" font-size="11">Tendon anchored at the tip</text>

<text x="470" y="55" text-anchor="middle">Pulled (T &gt; 0)</text>

<path d="M390 235 Q 520 235 545 110" fill="none" stroke="`#e6edf5`" stroke-width="40" />

<path d="M390 235 Q 520 235 545 110" fill="none" stroke="#556" stroke-width="1.5" />

<path d="M385 217 Q 505 217 526 112" fill="none" stroke="`#b03030`" stroke-width="2" stroke-dasharray="6 3" />

<line x1="385" y1="217" x2="340" y2="217" stroke="`#b03030`" stroke-width="2.5" marker-end="url(#arr)" transform="rotate(180 362 217) translate(-0 0)" />

<text x="335" y="212" font-size="12" fill="`#b03030`">T</text>

<text x="470" y="270" text-anchor="middle" font-size="11">Moment M = T·d curls the finger toward the tendon side</text>

<text x="570" y="105" font-size="11">tip</text>

</svg>

### Finger Anatomy

| Element | Function | Common choices |
| --- | --- | --- |
| Backbone / body | Provides compliance, return force, and shape | Silicone elastomer, TPU, flexible resin, foam, fabric-reinforced elastomer |
| Strain-limiting layer | Prevents axial stretch so tendon pull converts to bending | Fabric, paper, thin polymer film, inextensible fiber |
| Tendon | Transmits force from actuator to finger | UHMWPE (Dyneema) line, braided fishing line, nylon, Kevlar, steel cable, coated stainless cable |
| Guides / channels | Constrain tendon offset and path | Embedded molded channels, PTFE tubes, printed eyelets, rings, fabric loops |
| Anchor | Terminates tendon at the tip or a segment | Crimp bead, knot over washer, embedded plate, adhesive-bonded loop |
| Sheath (Bowden) | Carries tendon from remote actuator to finger | PTFE-lined housing, coil sheath |
| Actuator | Pulls tendon | Servo, DC motor with gearbox and spool, linear actuator, SMA wire |
| Return mechanism | Restores finger to open state | Body elasticity, antagonistic tendon, spring, pneumatic assist |
| Sensors | Provide state feedback | Encoder, motor current, load cell, strain or flex sensor, tactile pad |
| Fingertip pad | Contact interface | Textured or high-friction elastomer, kirigami skin, foam |

### Routing Architectures

#### Single Tendon, Planar Bending

One tendon offset to one side produces bending in one plane. Release relies on the body's elasticity. This is the simplest and most common configuration for gripper fingers.

#### Antagonistic Tendon Pair

Two tendons on opposite sides give bidirectional bending, and **co-contraction** (pulling both) raises finger stiffness without changing position. Joint stiffness grows with tendon pretension because of compression of the backbone and the increased contact and friction between layers. [Inference: the stiffness gain depends on the specific body design and must be measured.]

#### Multi-Tendon Spatial Bending

Three or more tendons spaced around the cross-section allow bending in any direction (a continuum-style finger). For a constant-curvature finger with backbone length $L$, tendon $i$ at angular position $\beta_i$ and radius $d$, bending toward direction $\phi$ with curvature $\kappa$, the tendon length is:

$$l_i=L-\kappa L\,d\cos(\beta_i-\phi)$$

Tendons on the side the finger bends toward shorten, and those on the opposite side lengthen. This relation maps configuration space $(\kappa,\phi)$ into tendon space and is the basis of continuum-robot kinematics.

#### Segmented Tendon Routing

Tendons terminate at different points along the finger, so each segment (phalanx) can be driven independently or in sequence. Terminating at intermediate points changes the moment distribution along the body, so the curl profile can be shaped.

#### Underactuated Multi-Joint Finger

A single tendon drives several compliant joints (flexures or soft hinges). The joint with lowest stiffness or largest moment arm moves first, and after a link contacts an object the remaining joints continue curling around it. This produces adaptive, self-conforming grasps from one actuator.

For a finger with $n$ joints, tendon moment arms $r_i$, joint spring stiffnesses $k_i$, and contact forces $\mathbf f$ mapped through contact Jacobian $\mathbf J_c$, the static equilibrium is:

$$T\,\mathbf r=\mathbf K\boldsymbol\theta+\mathbf J_c^{T}\mathbf f$$

In free motion ($\mathbf f=0$) the joint angles are $\theta_i=Tr_i/k_i$. After contact, the contact force absorbs part of the tendon moment, and the remaining joints keep moving until their own contacts or limits are reached.

#### Soft-Rigid Hybrid Fingers

Rigid or semi-rigid phalanges joined by compliant flexures, rolling-contact joints, or soft hinges, with soft pads on contact surfaces, are driven by tendons. These carry larger loads than fully soft bodies while keeping a compliant contact surface. [Unverified: representative of published robot hands such as flexure-jointed underactuated hands and soft synergy hands; verify specifics in the original publications.]

### Modeling

| Model | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Constant curvature (PCC) | The finger is a circular arc with curvature from tendon moment | Fast, closed form, good for control | Ignores gravity, contact, nonuniform stiffness |
| Piecewise constant curvature | Several arcs in series | Captures variable stiffness and segmented routing | More parameters |
| Euler-Bernoulli / Kirchhoff rod | Beam bending with tendon load | Analytical, accessible | Small strain, limited for large soft deformation |
| Cosserat rod | Large deformation with shear, extension, torsion | Accurate for slender soft bodies | Computationally heavier |
| Finite element (hyperelastic) | Nonlinear material and contact | Highest fidelity, handles contact | Slow, needs material fits |
| Pseudo-rigid-body | Compliant joints as rigid links with springs | Simple for hybrid fingers | Restricted to jointed designs |
| Data-driven / learned | Neural or regression models trained on data | Captures hysteresis and friction | Needs data, may not extrapolate |

**Tendon transmission friction.** Routing through a sheath or around guides follows the capstan relation. For a tendon wrapped through a total bend angle $\phi$ with friction coefficient $\mu$, the tension needed at the actuator end to maintain tension $T_{out}$ at the finger is:

$$T_{in}=T_{out}\,e^{\mu\phi}$$

Friction also creates hysteresis: tension is lower when releasing than when pulling.

**Transmission compliance.** The tendon's own axial stiffness $k_t=E_tA_t/L_t$ and the sheath's compression act in series with the finger. Low-stretch tendons (UHMWPE, Kevlar, steel) keep the commanded stroke and actual finger motion close.

**Tip force by virtual work.** For a small-angle, straight-finger approximation with a transverse load at the tip:

$$F_{tip}\approx\frac{Td-\frac{EI}{L}\theta}{L}$$

For a blocked finger at $\theta\approx 0$, this reduces to $F_{tip}\approx Td/L$. The tip force scales with the **offset-to-length ratio** $d/L$, so larger offsets or shorter fingers give higher blocked force for the same tension. [Inference: a first-order estimate that ignores friction, large rotation, and finite contact geometry.]

```mermaid
flowchart LR
    A[Motor torque] --> B[Spool: torque to tendon tension]
    B --> C[Sheath / Bowden: friction loss e^(mu*phi)]
    C --> D[Tendon stretch and slack]
    D --> E[Offset routing: moment M = T*d]
    E --> F[Soft backbone: curvature = M / EI]
    F --> G[Finger pose]
    G --> H[Contact with object: grasp force]
    H -.-> I[Sensing: motor current, tension, strain, tactile]
    I -.-> A
```

### Worked Example: Single-Tendon Silicone Finger

The model below computes bending, tendon stroke, tip position, and backbone compression for a square-section silicone finger using the planar constant-curvature relations. It also estimates blocked tip force, sheath friction loss, and the tendon-length mapping for a three-tendon finger.

**Example**

```python
import math

def pcc_planar(T, E, I, A, L, d):
    """Planar constant-curvature model of a single-tendon soft finger.
    T: tendon tension (N), E: modulus (Pa), I: second moment (m^4), A: area (m^2),
    L: length (m), d: tendon offset from neutral axis (m)."""
    EI = E * I
    kappa = T * d / EI                    # curvature (1/m), constant moment M = T*d
    theta = kappa * L                     # total bending angle (rad)
    stroke = d * theta                    # tendon pull-in (m), inextensible-backbone assumption
    if kappa > 1e-12:
        x = math.sin(theta) / kappa       # tip position along base axis
        z = (1.0 - math.cos(theta)) / kappa
    else:
        x, z = L, 0.0
    axial_strain = T / (E * A)            # backbone compression from tendon axial load
    return dict(kappa=kappa, theta=theta, stroke=stroke, x=x, z=z, strain=axial_strain)

def tip_force_blocked(T, E, I, L, d, theta=0.0):
    """Small-angle virtual-work estimate of transverse tip force: F = (T*d - EI*theta/L)/L"""
    return (T * d - E * I * theta / L) / L

def capstan_tension(T_out, mu, phi):
    """Input tension needed so that T_out remains after friction over wrap angle phi."""
    return T_out * math.exp(mu * phi)

def tendon_lengths(L, d, kappa, phi, betas):
    """Constant-curvature tendon lengths for spatial bending toward angle phi."""
    return [L - kappa * L * d * math.cos(b - phi) for b in betas]

if __name__ == "__main__":
    b = h = 15e-3
    I = b * h**3 / 12.0
    A = b * h
    E, L, d = 0.6e6, 100e-3, 5e-3
    print(f"EI = {E*I:.3e} N*m^2")
    print(" T(N)  theta(deg)  stroke(mm)  tip_x(mm)  tip_z(mm)  strain(%)")
    for T in (2.0, 4.0, 6.0, 7.95):
        r = pcc_planar(T, E, I, A, L, d)
        print(f"{T:5.2f}  {math.degrees(r['theta']):9.1f}  {r['stroke']*1e3:10.2f}  "
              f"{r['x']*1e3:9.1f}  {r['z']*1e3:9.1f}  {r['strain']*100:8.2f}")
    F = tip_force_blocked(T=6.0, E=E, I=I, L=L, d=d, theta=0.0)
    print(f"Blocked tip force at T=6 N (straight): {F:.2f} N")
    Tm = capstan_tension(T_out=6.0, mu=0.15, phi=math.pi)
    print(f"Motor-side tension for 6 N at tip (mu=0.15, 180 deg sheath bend): {Tm:.2f} N")
    betas = [0.0, 2*math.pi/3, 4*math.pi/3]
    ls = tendon_lengths(L=0.1, d=0.005, kappa=10.0, phi=math.radians(90), betas=betas)
    print("Tendon lengths (mm) for kappa=10 1/m toward 90 deg:", [round(v*1e3, 2) for v in ls])
```

**Output**

```text
EI = 2.531e-03 N*m^2
 T(N)  theta(deg)  stroke(mm)  tip_x(mm)  tip_z(mm)  strain(%)
 2.00       22.6        1.98       97.4       19.5      1.48
 4.00       45.3        3.95       89.9       37.5      2.96
 6.00       67.9        5.93       78.2       52.6      4.44
 7.95       90.0        7.85       63.7       63.7      5.89
Blocked tip force at T=6 N (straight): 0.30 N
Motor-side tension for 6 N at tip (mu=0.15, 180 deg sheath bend): 9.61 N
Tendon lengths (mm) for kappa=10 1/m toward 90 deg: [100.0, 95.67, 104.33]
```

**Interpreting the results**

- About 8 N of tendon tension curls this finger to 90°, with only about 8 mm of tendon travel. A short offset gives a small stroke, which makes control sensitive to tendon slack and backlash.
- The backbone compressive strain reaches about 6% at the 90° pose. This is significant for a soft elastomer and motivates a stiffer dorsal or compressive backbone element, or a tendon routed so that most of its load is carried by a stiffer spine.
- The blocked tip force is only 0.30 N at 6 N tension because $d/L=0.05$ is small. Raising offset $d$, shortening the active length, or using a segmented routing raises the force, at the price of larger tendon stroke and compression.
- The sheath loss of about 60% extra motor-side tension (9.61 N versus 6 N) shows why tension should be measured at the finger when accurate force control matters.
- The elastic modulus and friction values here are illustrative. Silicone is nonlinear and viscoelastic, so actual behavior will deviate, and real results may vary with material, geometry, and routing.

### Fabrication Methods

| Method | Description | Notes |
| --- | --- | --- |
| Cast molding | Pour silicone around a core that forms tendon channels, then remove the core | Common and accessible. Use sacrificial or removable cores such as PTFE tubing or wire |
| Multi-material casting | Cast a soft body with an embedded stiffer layer or fabric | Gives anisotropy and strain limiting |
| FDM / SLA / PolyJet printing | Print TPU or flexible resin with channels or eyelets | Fast iteration, geometry freedom, but material anisotropy and layer bonding limit strength |
| Shape deposition manufacturing | Layered casting with embedded components and sensors | Robust hybrid fingers with embedded tendons and sensors |
| Laminate / fabric | Textile or film layers with sewn or bonded tendon loops | Lightweight, wearable, and glove-compatible designs |
| Origami or kirigami layers | Folded structure with tendon routing across creases | Programmable motion, compact |
| Soft-rigid assembly | Rigid phalanges with elastomer joints and pads | Higher payload |

**Anchor design.** The tip anchor concentrates load in a soft material. Good practice is to embed a stiff plate or bead and let the tendon bear against it, bond or overmold a stiff anchor insert, and spread the load over a large area. Tendon knots in direct contact with silicone tend to cut through the elastomer under cycling.

### Actuation and Transmission

| Option | Strengths | Limitations |
| --- | --- | --- |
| Hobby/smart servo with spool | Compact, integrated position and current feedback | Limited torque and speed trade-off |
| DC motor with gearbox, spool, encoder | Strong, scalable, and efficient | Needs driver, requires backdrivability planning |
| Linear actuator | Direct pull, fewer moving parts | Bulkier |
| SMA wire | Silent, compact, high force per size | Slow cooling, low efficiency, limited stroke |
| Series elastic element in tendon | Force sensing and shock absorption | Adds compliance, may reduce bandwidth |
| Bowden (sheath) routing | Remote actuation | Friction, hysteresis, and sheath compression |
| Differential or whiffle-tree mechanism | One motor distributes pull among several tendons | Mechanical complexity |

Self-locking mechanisms (worm gear, clutch, or brake) can hold a grasp with no power, which helps with energy efficiency.

### Variable Stiffness and Compliance

- **Antagonistic co-contraction** raises stiffness for a fixed position.
- **Tendon pretension** stiffens the finger by compressing the backbone and increasing internal friction.
- **Combination with jamming or phase-change layers** gives a larger stiffness range, since tendon tension alone gives modest stiffness change in a soft body. [Inference: the achievable range depends on the design and should be measured.]
- **Series elastic actuation** or deliberately compliant tendon sections provide force limiting and impact tolerance.

### Control and Sensing

**Control layers**

1. **Position control** of tendon length from the kinematic mapping (constant curvature or learned).
2. **Tension or force control** from a load cell, series elastic element, or motor current. Current-based sensing includes sheath friction and gear losses, so calibrate it.
3. **Impedance or compliance control** that sets the apparent finger stiffness.
4. **Grasp logic** that sequences approach, contact, tightening, hold, and release, with torque limits to protect tendons and anchors.

**Grasp state machine**

```mermaid
stateDiagram-v2
    [*] --> Open
    Open --> Approach: grasp command
    Approach --> Contact: tension or current rises above threshold
    Contact --> Tighten: ramp tendon tension
    Tighten --> Hold: target force or stall reached
    Hold --> Tighten: slip detected
    Hold --> Release: release command
    Release --> Open: tendon released to home
    Approach --> Fault: overcurrent or timeout
    Tighten --> Fault: tendon tension limit
    Fault --> Release
```

**Practical control issues**

- **Slack and backlash**: tendons go slack when released, causing a dead zone. Maintain a small pretension and calibrate the "zero-slack" position at startup.
- **Hysteresis**: friction, silicone viscoelasticity, and creep make the tension-curvature relation path-dependent. Use feedback, or hysteresis models in the controller.
- **Creep and stretch**: tendons and elastomers drift over time. Re-calibrate or use low-creep tendon materials.
- **Sensing**: tendon tension, motor current, finger-embedded flex or strain sensors, and tactile pads let the controller detect contact and slip.
- **Safety**: limit current and tension to avoid tendon snapping, anchor pull-out, and elastomer tearing.

### Design Guidelines

1. **Choose the offset $d$ for the task.** Larger $d$ gives larger moment for the same tension (higher force) but needs more stroke and increases compression and anchor stress.
2. **Control the backbone stiffness distribution.** Tapering stiffness, adding ribs, or using segmented chambers shapes where the finger bends.
3. **Prevent axial shortening.** Use an inextensible layer or stiff spine so tendon pull produces bending, not compression.
4. **Constrain the tendon path.** Use guides or channels so the tendon does not cut across the finger, which changes the moment arm and can cause unwanted bending directions.
5. **Reduce friction.** Use low-friction tendon materials (UHMWPE), smooth channels, PTFE liners, and larger bend radii.
6. **Reinforce anchors.** Embed or overmold a rigid anchor, spreading load.
7. **Add return force.** Rely on body elasticity, antagonist tendons, or springs so the finger reopens reliably.
8. **Design the contact surface.** Use textured or high-friction pads, and shape the fingertip for pinch and wrap grasps.
9. **Plan finger count and arrangement** (for example, two opposed fingers for pinch, three or four for enveloping) and the palm geometry.
10. **Verify prototypes by testing**, since material nonlinearity and friction make purely analytical predictions unreliable.

### Characterization and Testing

- **Pose versus tendon displacement and tension** (loading and unloading) to find hysteresis and friction.
- **Blocked-tip force** at several tensions and finger postures.
- **Workspace and shape tracking** with motion capture or image-based curvature measurement.
- **Stiffness measurement** by applying small tip displacements at different tensions.
- **Grasp tests**: payload, holding force, pull-out force, and slip tests with objects of varied shape, weight, and surface.
- **Cycle life testing** to find tendon wear, anchor failure, creep, and elastomer fatigue.
- **Repeatability and drift** over many cycles and over time.
- **Thermal and environmental conditions** where relevant, since elastomer properties change with temperature.

### Failure Modes and Mitigations

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Tendon slack or dead zone | Elastic recovery, creep, loose routing | Pretension, calibration, tensioner |
| Tendon snap | Overload, abrasion at guides | Tension limits, smooth guides, higher-strength tendon |
| Anchor pull-out or elastomer tear | Concentrated load in soft material | Embedded rigid anchor, larger bearing area |
| Finger buckling or shortening | Axial compression of soft backbone | Stiff spine or strain-limiting layer |
| Off-axis bending or twist | Asymmetric routing or body | Symmetric guides, anisotropic reinforcement |
| Friction and hysteresis | Sheath and guide friction | Low-friction materials, gentle bends, feedback control |
| Sheath compression or buckling | High tension in Bowden cable | Stiffer housing, shorter run |
| Creep and viscoelastic drift | Elastomer and tendon relaxation | Low-creep materials, recalibration |
| Tendon cutting through soft body | Tight bend with no guide | Guides, channels, radius of curvature |

### Comparison with Other Soft Finger Actuation

| Aspect | Tendon driven | Pneumatic / fluidic |
| --- | --- | --- |
| Actuator location | Remote or in the base | Remote, with tubing to the finger |
| Supporting hardware | Motor, spool, controller | Compressor or pump, valves, regulators |
| Response | Fast | Moderate, depends on pressure source and tubing |
| Control | Direct position and tension | Pressure control, indirect position |
| Sensing | Tendon length, tension, motor current | Pressure, external sensors |
| Compliance | Passive compliance from the body, tendon is relatively stiff | Inherent compliance from air |
| Typical limits | Friction, slack, anchor stress | Leaks, bulk of supply, slower dynamics |
| Force scale | Set by motor and $d/L$ | Set by pressure and chamber area |

### Applications

- General pick-and-place with adaptive, underactuated fingers.
- Handling fragile or irregular objects in food, agriculture, and logistics.
- Anthropomorphic and prosthetic hands using tendon actuation with soft pads.
- Wearable assistive gloves and exotendon devices that use cables over soft garments.
- Continuum and snake-like manipulators with soft segments for confined spaces.
- Underwater and field grippers that favor tendon systems with sealed motors.
- Research platforms for soft-rigid hybrid manipulation and tactile sensing.

### Limitations and Open Challenges

- Predicting soft-body behavior under contact, gravity, and nonlinear material response remains difficult, so models are usually calibrated experimentally.
- Friction and hysteresis in the transmission limit force-control accuracy.
- Small tendon stroke relative to tendon stretch and backlash demands careful mechanical design.
- Scaling to miniature fingers is limited by tendon routing, anchor strength, and fabrication tolerance.
- Embedding sensing and maintaining durability over long cycle life are active engineering problems.
- Achieving both high force and high conformability in the same finger is a persistent trade-off.

**Conclusion**

Tendon driven soft fingers convert a pull on a cable into a bending moment through offset routing, and the finger's shape and stiffness come from the backbone design. The key relations are $M=Td$, $\kappa=Td/EI$, and tendon stroke $\Delta s=d\theta$. Their performance is governed by the offset-to-length ratio, backbone stiffness and compression, tendon friction, and anchor strength. Robust designs use stiff or strain-limited spines, low-friction routing, reinforced anchors, and feedback from tension, current, or tactile sensing, and they validate models against measured pose-tension and force data.

### Related Topics

**Related Topics**

- Constant-curvature and Cosserat rod kinematics for continuum fingers
- Underactuated adaptive grasping and differential mechanisms
- Soft-rigid hybrid hands and flexure joint design
- Tendon routing, friction modeling, and Bowden cable compensation
- Series elastic actuation and force control for soft grippers
- Embedded tactile, strain, and proprioceptive sensing
- Variable stiffness mechanisms for tendon-driven fingers
- Fingertip pad design and friction enhancement
- Hysteresis and viscoelasticity modeling of elastomer bodies
- Learning-based control of soft tendon-driven manipulators