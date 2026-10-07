## Tendon-Driven and Underactuated Soft Fingers


### Overview

Tendon-driven soft fingers are compliant fingers whose bending is produced by pulling one or more cables (tendons) routed through or along a flexible body. The actuator (typically a servo, stepper, or DC motor with a spool or linear stage) can be located remotely at the gripper base, so the finger itself contains no pneumatic chambers, valves, or bulky actuators. **Underactuation** means the finger has more degrees of freedom (DOF) than independent actuators. A single tendon can close several phalanges or continuum segments, and the object's shape and contact forces determine the final finger configuration.

Combining tendon actuation with underactuated or continuum compliance gives a gripper that conforms to varied objects with one motor per finger (or even one motor for the whole hand), high achievable grip force compared with many pneumatic soft fingers, and compact, electrically driven control.

**Key Points**

- A tendon pulled at an offset from the body's neutral axis creates a bending moment. The final curvature depends on tendon tension, routing geometry, body stiffness, and contact.
- Underactuation gives passive shape adaptation. The finger closes sequentially or proportionally, and joints or segments that meet an obstacle stop while others continue.
- Friction between tendon and routing reduces tension delivered to distal segments (the capstan effect), making distal curling weaker than proximal curling.
- Tendon-driven fingers are stiffer and stronger than most pneumatic soft fingers, but require careful cable management, tension control, and wear management.
- Values and formulas in this reference are first-order design aids. Real behavior depends on materials, routing friction, and geometry, and should be verified by simulation and testing.

---

### Operating Principles

#### Tendon-Induced Bending Moment

For a tendon routed at perpendicular offset $d$ from the neutral axis of a flexible body and pulled with tension $T$, the bending moment applied to the section distal to the tendon anchor is:

$$M = T\,d$$

For small deflections, treating the body as a beam with modulus $E$ and second moment of area $I$, the curvature is:

$$\kappa \approx \frac{M}{EI} = \frac{T\,d}{EI}$$

For large deflections and soft elastomer bodies, the response is nonlinear (hyperelastic material behavior, changing tendon path, and contact), so this relation is valid mainly near small curvature. [Inference] Use nonlinear finite element analysis (FEA) or calibrated empirical curves for final design.

#### Constant-Curvature Kinematics

A continuum finger with a tendon that is routed parallel to the neutral axis at offset $d$ and anchored at the tip bends into an approximate circular arc. The tendon shortening $\Delta\ell$ relates to the bending angle $\theta$ and curvature $\kappa$ as:

$$\Delta\ell = d\,\theta = d\,\kappa\,L$$

where $L$ is the finger arc length. Tip position in the bending plane:

$$x_{tip} = \frac{1 - \cos\theta}{\kappa}, \qquad z_{tip} = \frac{\sin\theta}{\kappa}$$

This gives a direct mapping from motor spool rotation to bending angle. If the spool radius is $r_s$ and the spool rotates by $\Delta\varphi$, then:

$$\Delta\ell = r_s\,\Delta\varphi \;\;\Rightarrow\;\; \theta \approx \frac{r_s\,\Delta\varphi}{d}$$

This ignores tendon elongation, slack, and body compression under tendon load. [Inference] Real bending angle is typically lower than the ideal mapping because of these effects.

#### Multi-Tendon and Multi-Direction Bending

Three or more tendons spaced around the circumference allow bending in any direction. For a tendon at angular position $\alpha_i$ around the body axis and offset radius $d$, the tendon shortening for a bending plane at angle $\beta$ is approximately:

$$\Delta\ell_i = d\,\kappa\,L\,\cos(\alpha_i - \beta)$$

Antagonistic tendon pairs on opposite sides enable both curling and reverse bending, and co-contraction increases stiffness.

#### Tendon Friction and Tension Loss

When a tendon slides over a curved routing path with wrap angle $\phi$ and friction coefficient $\mu$, the tension decreases along the path (capstan equation):

$$T_{out} = T_{in}\,e^{-\mu\phi}$$

For a finger that curls through a total angle $\theta$, the wrap angle equals $\theta$ for a continuous curved path. Example: for $\mu = 0.2$ and $\theta = \pi$ rad (180°):

$$\frac{T_{out}}{T_{in}} = e^{-0.2\pi} \approx 0.53$$

so about half the tension is lost to friction. This explains the weaker distal bending of sheathed or channel-routed tendons, and the value of low-friction tendon materials, guide tubes, and routing eyelets or pulleys.

#### Underactuation and Load Distribution

Consider a finger with $n$ joints and one tendon. Using virtual work with tendon tension $T$, joint moment arms $r_i$, joint springs $k_i$, and joint angles $q_i$, the static equilibrium of each joint (before contact) is:

$$T\,r_i = k_i\,q_i \quad\Rightarrow\quad q_i = \frac{T\,r_i}{k_i}$$

The ratio $r_i / k_i$ sets the closing order: joints with larger moment arm and lower spring stiffness flex first. Designers use this ratio to obtain proximal-first or distal-first closure. After a phalanx contacts the object, its joint stops and additional tendon travel goes to the remaining free joints, giving the sequential wrapping characteristic of underactuated fingers.

With contact forces $F_{c,i}$ at contact points with Jacobian-based moment arms $\ell_i$, the joint equilibrium becomes:

$$T\,r_i = k_i\,q_i + \ell_i\,F_{c,i}$$

and the contact force distribution among phalanges depends on the ratios of $r_i$, $k_i$, and $\ell_i$. [Inference] A pure single-tendon underactuated finger does not permit independent control of each phalanx's contact force, so the force distribution is a passive outcome of the design and grasp.

---

### Finger Architectures

| Architecture | Structure | Adaptation Mechanism | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Rigid-link underactuated finger | Rigid phalanges, revolute joints, torsion springs, single tendon | Sequential joint closure | High stiffness, precise, long life | More parts, joint wear, cleaning difficulty |
| Continuum soft finger (tendon-driven) | Elastomer or flexible body with tendon channel | Distributed body compliance | Smooth conformity, gentle contact | Lower stiffness, hysteresis |
| Segmented soft finger with pseudo-joints | Elastomer with notches or thinned regions forming flexure joints | Localized bending at flexures | Predictable curvature | Fatigue at thin joints |
| Hybrid rigid-soft finger | Rigid or semi-rigid skeleton with soft skin or pads | Skeleton kinematics plus skin conformity | High force plus surface conformity | Assembly complexity |
| Fin Ray with tendon | Compliant rib lattice with tendon actuation | Lattice deformation plus tendon pull | Higher grip force, wraps objects | Design tuning of lattice |
| Origami or kirigami tendon finger | Folded or cut sheet structure | Programmed fold patterns | Lightweight, low cost | Limited durability |
| Tendon-driven jamming finger | Tendon bending plus jamming layer for stiffening | Adaptation, then lock | Variable stiffness | Requires vacuum |
| Whiffletree/differential tendon hand | Pulley or lever network distributing one input across multiple fingers | Self-balancing among fingers | Single motor for many fingers | Larger mechanism |

```mermaid
flowchart TD
    M[Motor and spool] --> T[Tendon]
    T --> R[Routing: sheath, eyelets, or channel]
    R --> P1[Proximal segment]
    P1 --> P2[Middle segment]
    P2 --> P3[Distal segment]
    P1 -.torsion or flexure spring.-> S1[Restoring stiffness]
    P2 -.torsion or flexure spring.-> S2[Restoring stiffness]
    P3 -.torsion or flexure spring.-> S3[Restoring stiffness]
    O[Object contact] --> P1
    O --> P2
    O --> P3
```

---

### Tendon Routing and Anchoring

#### Routing Options

| Routing | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Internal channel in elastomer | Tendon passes through a molded or drilled channel | Protected, compact | Friction with channel walls, wear of soft material |
| Bowden cable (sheath) | Cable inside a flexible sheath to a remote actuator | Remote actuation, flexible transmission | Friction, hysteresis, dead zone, length changes with sheath bending |
| Eyelets or guide rings | Cable passes through rigid or hard loops attached to the finger | Low friction, defined offset | Local stress concentration, added parts |
| Pulleys | Rolling contact instead of sliding | Very low friction | Larger size, complexity |
| Surface groove | Tendon lies in an external groove | Easy to inspect and replace | Exposed to snagging and contamination |

#### Anchor Design

- Anchor the tendon at the fingertip or at the distal end of the controlled segment. Anchor location sets the bending region (a mid-body anchor bends only the proximal portion).
- Use crimps, knots plus bead stops, embedded metal plates, or cast-in loops. Avoid anchoring directly in soft elastomer, which can tear out. Reinforce with fabric, embedded rigid anchors, or mechanical interlocks.
- Provide a fail-safe against overload, such as a shear-limited tendon or torque/current-limited motor.

#### Tendon Materials

| Tendon | Properties | Notes |
| --- | --- | --- |
| Nylon monofilament (fishing line) | Low cost, smooth, moderately stretchy | Creep and stretch under load |
| Braided ultra-high-molecular-weight polyethylene (UHMWPE, e.g., Dyneema/Spectra-type) | Very high strength, low stretch, low friction | Slippery knots, can cut soft materials under load |
| Kevlar / aramid | High strength, low stretch | Abrasion, UV, and fraying sensitivity |
| Stainless steel or nitinol wire | High stiffness, durable | Fatigue at small bend radii, can cut elastomer |
| PTFE-coated cable | Low friction | Cost |
| Polyester or nylon braided cord | Moderate strength | Stretch and creep |

The tendon's axial stiffness $k_t = EA/L_t$ matters for control. A stretchy tendon adds series compliance and reduces the precision of the position-to-curvature relation. [Inference] Tendon stretch is often the dominant source of position error when the load is high.

---

### Mechanics for Grasp Design

#### Grip Force from Tendon Tension

For a rigid-link underactuated finger with joint moment arm $r_i$ and phalanx contact at distance $\ell_i$ from joint $i$ (perpendicular to the phalanx), the fingertip contact force from a single-joint contribution is approximately:

$$F_c \approx \frac{T\,r_i - k_i\,q_i}{\ell_i}$$

The first term is the tendon's torque, and the second is the restoring spring torque. Stronger springs improve recovery and opening but consume tendon force.

#### Holding Condition

For a two-finger pinch with friction coefficient $\mu$ at the contact, holding an object of mass $m$ at peak acceleration $a$ with safety factor $SF$:

$$2\mu N \ge m(g + a)\,SF$$

where $N$ is the normal force per finger. For envelope grasps, geometry supplies part of the restraint, so friction-only calculations are conservative.

#### Motor and Tendon Sizing

The tendon tension required to produce fingertip normal force $N$ is approximately:

$$T \approx \frac{N\,\ell_{eff}}{r_{eff}\,\eta_t}$$

where $\ell_{eff}$ is an effective lever arm from the contact to the joint or bending region, $r_{eff}$ is the effective tendon moment arm, and $\eta_t$ is the tendon transmission efficiency (accounting for friction, typically well below 1 for long curved routing). The motor torque at the spool is:

$$\tau_m = \frac{T\,r_s}{\eta_g}$$

where $r_s$ is the spool radius and $\eta_g$ is the gearbox efficiency.

---

### Worked Example: Sizing a Tendon-Driven Underactuated Finger

**Problem:** A single-tendon, three-phalanx underactuated finger must apply a fingertip normal force of $N = 6\ \text{N}$ at a contact lever arm of $\ell_{eff} = 50\ \text{mm}$ from the base joint equivalent. The tendon moment arm at the base is $r_{eff} = 8\ \text{mm}$. Transmission efficiency due to routing friction is estimated at $\eta_t = 0.6$. The spool radius is $r_s = 6\ \text{mm}$ and the gearbox efficiency is $\eta_g = 0.7$. The finger must close through a tendon travel corresponding to a bending angle of $\theta = 150°$ with an effective tendon offset of $d = 8\ \text{mm}$.

**Step 1: Required tendon tension**

$$T \approx \frac{N\,\ell_{eff}}{r_{eff}\,\eta_t} = \frac{6 \times 50}{8 \times 0.6} = \frac{300}{4.8} = 62.5\ \text{N}$$

**Step 2: Required motor torque at the spool**

$$\tau_m = \frac{T\,r_s}{\eta_g} = \frac{62.5 \times 0.006}{0.7} = \frac{0.375}{0.7} \approx 0.54\ \text{N·m}$$

This is a relatively high torque for a small motor, so a geared servo or gearmotor is needed. [Inference] Reducing routing friction or increasing tendon moment arm can lower the required torque considerably.

**Step 3: Tendon travel for full closure**

Convert the bending angle to radians: $\theta = 150° = 2.618\ \text{rad}$.

$$\Delta\ell = d\,\theta = 8 \times 2.618 \approx 20.9\ \text{mm}$$

**Step 4: Spool rotation required**

$$\Delta\varphi = \frac{\Delta\ell}{r_s} = \frac{20.9}{6} \approx 3.49\ \text{rad} \approx 200°$$

Less than one full spool rotation is needed, so a standard servo with a limited rotation range may be adequate (or a continuous-rotation servo/gearmotor with encoder feedback).

**Step 5: Effect of tendon stretch.** If the tendon has axial stiffness $k_t = 2000\ \text{N/m}$ (soft nylon, illustrative) and carries $T = 62.5\ \text{N}$:

$$\delta_t = \frac{T}{k_t} = \frac{62.5}{2000} = 0.031\ \text{m} = 31\ \text{mm}$$

That stretch exceeds the finger's whole travel. [Inference] In practice, this indicates that a stiffer, low-stretch tendon (UHMWPE or aramid, with axial stiffness typically thousands of times higher) is required, so the example demonstrates why tendon material selection matters. The stiffness value for nylon is illustrative and depends strongly on diameter, length, and pretension.

**Step 6: Peak-current check.** Motor selection should include a torque margin (commonly 1.5 to 2 times) and a torque or current limit to avoid overloading the finger structure. Design values here are illustrative and should be validated on a test rig.

---

### Passive Adaptation and Sequential Closure

```mermaid
flowchart TD
    A[Motor pulls tendon] --> B[Joint torque T r_i exceeds spring torque k_i q_i]
    B --> C[Proximal joint flexes first if r/k is largest]
    C --> D{Proximal phalanx contacts object?}
    D -- No --> C
    D -- Yes --> E[Proximal joint stops]
    E --> F[Remaining tendon travel flexes middle joint]
    F --> G{Middle phalanx contacts?}
    G -- No --> F
    G -- Yes --> H[Middle joint stops]
    H --> I[Distal joint flexes and contacts]
    I --> J[Enveloping grasp with distributed contact]
```

Design levers for closure order:

- **Joint spring stiffness $k_i$**: lower $k_i$ makes a joint flex earlier.
- **Tendon moment arm $r_i$**: larger $r_i$ gives greater torque and earlier flexion.
- **Mechanical stops**: limit hyperextension and define open posture.
- **Pulley and differential elements**: split tendon force between phalanges, and can equalize contact forces among fingers.

---

### Variable Stiffness and Locking

Compliance helps adaptation but limits holding stiffness. Options to stiffen after conforming:

| Method | Principle | Notes |
| --- | --- | --- |
| Antagonistic tendons | Co-contraction of opposing tendons raises stiffness | Requires two actuators and tension control |
| Tendon locking / brake | Clamp or lock the spool or tendon after closure | Simple, holds position, no power to hold with a self-locking gearbox or brake |
| Jamming layers | Vacuum-driven layer or granular jamming inside the finger | Needs a vacuum supply |
| Low-melting-point alloy / thermal | Heat to soften, cool to stiffen | Slow transitions |
| Non-backdrivable drive (worm gear, lead screw) | Motor cannot be back-driven | Holds grip without power, can stress components under overload |
| Pretension of tendons | Adds baseline stiffness | Increases wear |

---

### Materials and Fabrication

| Aspect | Options | Notes |
| --- | --- | --- |
| Finger body | Silicone (Dragon Skin, Ecoflex, Elastosil), polyurethane, TPU, flexible resins | Body stiffness determines curvature per tension |
| Skeleton or backbone | Spring steel strip, nitinol, 3D-printed PLA/PETG/nylon, TPU sections | Higher force, defined bending plane |
| Flexure joints | Thin TPU or silicone sections, printed living hinges | Fatigue and stress concentration at thin regions |
| Friction skin / pads | Silicone, rubber, textured TPU | Higher friction for grasp |
| Tendon guides | PTFE tube, printed eyelets, ceramic or metal rings | Low-friction routing |
| Mounting base | Aluminum or printed rigid base | Absorbs tendon anchor loads |

**Fabrication routes:**

- **Silicone casting** with a removable core rod to form the tendon channel (a lubricated rod, or PTFE tube left in place as a low-friction liner).
- **Casting around a backbone**, using a spring steel strip or printed rigid skeleton with mechanical interlocks.
- **3D printing of TPU or multi-material fingers** with integrated tendon channels, eyelets, and flexure joints. Print orientation affects fatigue life at hinges. [Unverified] Print-parameter dependence varies by material and printer.
- **Hybrid assembly**: printed rigid phalanges with silicone joints or pads.
- **Fin Ray fingers with an added tendon** running through ribs or behind the front wall.

---

### Actuation and Drive System

| Component | Options | Considerations |
| --- | --- | --- |
| Actuator | Hobby or industrial servo, stepper with encoder, brushed/brushless DC gearmotor, linear actuator | Torque, speed, backdrivability, feedback |
| Spool / capstan | Winch spool, capstan drum, lead-screw pulling mechanism | Radius sets force and travel trade-off |
| Transmission | Direct, Bowden, pulley network, whiffletree | Friction and routing lengths |
| Tension sensing | Load cell, strain gauge, motor current sensing | Enables force control and slack detection |
| Return spring or antagonist | Elastic body, torsion springs, second tendon | Opens finger when tendon is released |
| Limit and safety | Hard stops, current limits, torque limits | Prevents over-tension and tendon breakage |

Position-to-force behavior: because the finger is compliant, motor position over the contact point maps to tendon tension approximately as $T \approx k_{eq}\,(\Delta\ell - \Delta\ell_0)$, where $k_{eq}$ is the equivalent stiffness of finger and tendon in series and $\Delta\ell_0$ is the travel to first contact. This enables **force estimation from motor position or current** with calibration. [Inference] Estimates drift with friction, temperature, tendon creep, and material aging.

---

### Control Strategies

- **Position control with limit**: close to a target spool angle, then hold.
- **Current or torque-limited closing**: close until motor current reaches a threshold that corresponds to a target grip force.
- **Impedance / compliance control**: modulate stiffness by regulating tendon tension around a setpoint.
- **Tension feedback**: load cell or strain-gauge measurement for closed-loop force.
- **Slip detection**: tactile sensing, motor current transients, or vibration sensing triggers a tension increase.
- **Grasp synergy control**: a single scalar command drives several fingers with a predefined coupling (as in underactuated hands).
- **Learning-based estimation**: neural networks map tendon displacement and current to finger shape and contact state, handling hysteresis and friction.

**Example: Current-Limited Grasp Sequence (Pseudocode)**

```python
# Illustrative pseudocode for a tendon-driven underactuated finger
CURRENT_LIMIT_A = 0.8        # maps to target grip force after calibration
MAX_SPOOL_RAD = 3.6          # travel limit to prevent over-winding
STEP_RAD = 0.01
SLACK_TENSION_N = 1.0        # pretension to remove slack

def grasp(motor, tension_sensor):
    # Remove slack
    while tension_sensor.read_n() < SLACK_TENSION_N:
        motor.step(STEP_RAD)
    # Close until current limit or travel limit
    while True:
        if motor.current_a() >= CURRENT_LIMIT_A:
            motor.hold()
            return "grasp_ok"
        if motor.position_rad() >= MAX_SPOOL_RAD:
            motor.hold()
            return "no_contact_or_object_missed"
        motor.step(STEP_RAD)

def release(motor):
    motor.move_to(0.0)       # finger springs or body elasticity reopen finger
```

[Inference] Current-to-force mapping depends on the gearbox, friction, and temperature, and must be calibrated.

---

### Illustration: Tendon-Driven Continuum Finger

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 270" width="520" height="270" role="img" aria-label="Tendon-driven soft finger (svg_diagram)">
<title>Tendon-Driven Soft Finger: Open and Curled States (svg_diagram)</title>
<rect x="0" y="0" width="520" height="270" fill="#ffffff" stroke="#333" />
<text x="260" y="22" font-size="14" text-anchor="middle" font-family="sans-serif">Tendon-Driven Soft Finger: Open and Curled States (svg_diagram)</text>
<text x="130" y="48" font-size="11" text-anchor="middle" font-family="sans-serif">Open (tendon slack)</text>
<rect x="30" y="80" width="200" height="26" fill="#bbdefb" stroke="#1565c0" />
<line x1="30" y1="98" x2="228" y2="98" stroke="#c62828" stroke-width="2" />
<circle cx="228" cy="98" r="4" fill="#c62828" />
<rect x="20" y="70" width="12" height="46" fill="#455a64" />
<text x="130" y="135" font-size="10" text-anchor="middle" font-family="sans-serif">Tendon (red) runs offset from neutral axis</text>
<text x="390" y="48" font-size="11" text-anchor="middle" font-family="sans-serif">Curled (tendon pulled)</text>
<rect x="290" y="70" width="12" height="46" fill="#455a64" />
<path d="M 302 93 Q 400 93 440 150 Q 460 185 430 210" fill="none" stroke="#1565c0" stroke-width="24" opacity="0.65" />
<path d="M 302 103 Q 388 103 424 155 Q 440 183 418 200" fill="none" stroke="#c62828" stroke-width="2" />
<circle cx="418" cy="200" r="4" fill="#c62828" />
<path d="M 292 116 L 292 190" stroke="#c62828" stroke-width="2" stroke-dasharray="4 3" />
<text x="270" y="205" font-size="10" text-anchor="middle" font-family="sans-serif">to motor</text>
<text x="390" y="240" font-size="10" text-anchor="middle" font-family="sans-serif">Tension T at offset d gives moment M = T d and curls the finger</text>
<text x="260" y="262" font-size="10" text-anchor="middle" font-family="sans-serif">Illustrative sketch only; not to scale</text>
</svg>

---

### Comparison With Other Finger Types

| Attribute | Tendon-Driven Soft / Underactuated | Pneumatic Soft Finger | Fin Ray Passive Finger | Rigid Parallel Jaw |
| --- | --- | --- | --- | --- |
| Actuator location | Remote or at base (motor) | Remote (pump and valves) | Gripper jaw | Gripper body |
| Shape adaptation | High (passive plus tendon) | High | Moderate | Low |
| Grip force potential | Moderate to high | Low to moderate | Low to moderate | High |
| Stiffness | Adjustable via tension | Low | Low to moderate | High |
| Response speed | Fast (motor-limited) | Moderate | Fast | Fast |
| Force feedback | Motor current or tension sensors | Pressure sensing | Position-based estimate | Built-in in many grippers |
| Sealing / leaks | None | Leak risk | None | None |
| Wear points | Tendon, routing, anchors | Walls, seams | Hinges | Bearings, guides |
| Control complexity | Low to moderate | Moderate | Low | Low |
| Washdown compatibility | Needs sealed routing | Good with smooth surfaces | Moderate | Design dependent |

---

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Tendon breakage | Overload, abrasion, small bend radii, fatigue | High-strength cord, larger radii, current limits, inspection |
| Tendon cutting into elastomer | Thin cord under high tension in soft channel | Guide rings, PTFE liner, wider braided cord |
| Anchor pull-out | Anchor embedded only in soft material | Embedded rigid anchors, fabric reinforcement, interlocks |
| Slack or creep | Tendon stretch, knot slip, material creep | Low-stretch tendons, crimps, tensioners, periodic retensioning |
| Distal segments not closing | Friction loss along the routing | Pulleys, lubricated liners, shorter routing, larger wrap radius |
| Hysteresis and dead zone | Friction and sheath compression in Bowden lines | Short and straight sheaths, low-friction liners, tension sensing |
| Uneven or unpredictable closure | Spring mismatch, printing or casting variation | Calibration, tighter tolerances, characterization |
| Joint fatigue | Thin flexure joints under cyclic bending | Longer hinges, fillets, orientation, tougher material |
| Failure to release | Weak return spring or high friction | Stronger springs, antagonistic tendon, low-friction routing |
| Contamination and debris in channels | Open routing paths | Sealed sleeves, covers, wash-down design |
| Motor overload | No current limit, jammed object | Current or torque limiting, slip clutch, mechanical fuse |

---

### Testing and Characterization

- **Tendon travel vs. bend angle**: photograph or track finger shape at incremental tendon displacement to map $\theta(\Delta\ell)$.
- **Tension vs. tip force**: measure blocked fingertip force with a load cell at multiple tensions and postures.
- **Efficiency and friction**: compare input tension at the spool with tension at the tendon end (a load cell at the anchor) to compute transmission efficiency.
- **Closure sequence**: verify joint order for different objects by video.
- **Grip tests**: pull-out and slip tests on representative objects at planned accelerations.
- **Stiffness tests**: apply lateral loads to the held object and measure displacement to find grasp stiffness.
- **Cycle life**: repeated open/close cycles until tendon wear, drift, or joint cracking appears.
- **Environmental checks**: temperature (tendon creep), humidity, contaminants, and cleaning agents.
- **Calibration of force estimation**: map motor current or position to measured force and record hysteresis.

---

### Design Workflow

```mermaid
flowchart TD
    A[Define objects: size, mass, fragility, cycle time] --> B[Choose architecture: rigid underactuated, continuum, hybrid]
    B --> C[Set kinematics: joint count, tendon offsets, spring rates]
    C --> D[Select tendon, routing, and anchors]
    D --> E[Size motor and spool from tension and travel]
    E --> F[Simulate: constant curvature, FEA, or multibody]
    F --> G[Prototype finger]
    G --> H[Measure travel, tension, force, closure order]
    H --> I{Meets grip force, adaptation, life?}
    I -- No --> C
    I -- Yes --> J[Add sensing, limits, and control]
    J --> K[Validate across object set and environment]
```

---

### Applications

- **Pick-and-place of irregular objects**: produce, packaged goods, and mixed items where passive adaptation reduces the need for grasp planning.
- **Hand-like multi-finger grippers**: one or few motors driving several underactuated fingers with differential mechanisms.
- **Service and assistive robots**: safe, compliant grasping around people.
- **Prosthetic and wearable hands**: single-motor underactuated designs with tendon transmission.
- **Delicate handling**: soft continuum fingers for fragile objects with force-limited actuation.
- **Compact end-effectors** where pneumatic supply lines are impractical, since a tendon drive needs only electrical wiring.
- **Inspection and manipulation in confined spaces**: slender continuum tendon-driven arms and fingers.

---

### Conclusion

Tendon-driven and underactuated soft fingers combine electric, remotely located actuation with passive shape adaptation. A single tendon at an offset from the body's neutral axis converts motor motion into curling, while joint or body stiffness distribution, routing, and contact determine the final grasp shape. Their key design parameters are tendon moment arm, spring or body stiffness ratios (which set closure order), routing friction (which limits distal force), tendon and anchor materials, and drive sizing. Compared with pneumatic soft fingers, they typically offer higher force, faster response, and easier force estimation from motor signals, at the expense of tendon wear, friction losses, and the need for robust anchoring and routing. Final performance should be established by calibration and testing, since friction, tendon stretch, and material compliance make idealized formulas approximate.

---

**Related Topics**

- Underactuated hand design and differential mechanisms
- Continuum robot kinematics and constant-curvature models
- Tendon routing, friction modeling, and capstan effects
- Bowden cable transmission and hysteresis compensation
- Series elastic actuation and tension sensing for tendon drives
- Variable stiffness via antagonistic tendons and jamming
- Fin Ray fingers with tendon actuation
- Soft finger fabrication: casting, printing, and hybrid assembly
- Grasp synergies and single-motor multi-finger hands
- Force estimation and slip detection from motor current