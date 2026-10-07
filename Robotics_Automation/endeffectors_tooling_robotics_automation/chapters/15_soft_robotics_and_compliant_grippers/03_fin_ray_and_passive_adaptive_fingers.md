## Fin Ray and Passive Adaptive Fingers


### Overview

Passive adaptive fingers conform to an object's shape through their own structural compliance, with no additional actuators or control for the adaptation itself. A single drive input (a linear or rotary gripper jaw) closes the finger, and the object's geometry determines how the finger deforms. The best known example is the **Fin Ray** structure, a compliant lattice inspired by the anatomy of fish fins, in which pushing on the structure causes it to bend toward the load rather than away from it.

Passive adaptive fingers are widely used in industrial end-effectors for handling irregular, delicate, or variable items such as produce, packaged food, bottles, and small mechanical parts. They combine low cost, simple control, and gentle contact with reasonable payload.

**Key Points**

- Adaptation is embedded in **geometry and material**, so the finger needs no sensors or extra degrees of actuation to conform.
- The Fin Ray effect arises from a pair of outer skins joined by inclined internal ribs. Contact loading on one skin produces bending that wraps the finger around the object.
- Contact pressure is distributed over a larger area than with rigid jaws, which reduces marking and bruising.
- Trade-offs include lower holding stiffness, hysteresis and fatigue in the compliant members, and limited precision.
- Design equations in this reference are first-order estimates. Real behavior depends on material, print or molding process, temperature, and aging, and should be confirmed by finite element analysis (FEA) and physical testing.

---

### The Fin Ray Effect

#### Biological Inspiration

Ray-finned fish fins consist of two bony rays (hemitrichia) connected by soft tissue and cross-links. When a lateral force pushes on the fin, the fin bends **toward** the force. This is counterintuitive compared with a solid beam, which bends away from a lateral load.

#### Structural Mechanism

A Fin Ray finger is typically a triangular or tapered frame with:

1. **Two outer walls (skins or rays)** that are flexible in bending but nearly inextensible along their length.
2. **Internal cross-ribs** that connect the two walls, usually inclined at an angle relative to the walls' normals.
3. **A base (back) support** fixing the finger to the gripper jaw, and a free tip.

When a force presses on the outer wall at a contact point:

- The pressed wall is pushed toward the opposite wall.
- The inclined ribs rotate and transfer displacement to the second wall, moving it in a direction that shortens or shifts its path relative to the pressed wall.
- Because the walls are inextensible, the differential displacement along the structure produces curvature toward the load, wrapping the finger around the object.

The rib inclination is the key parameter. If ribs are perpendicular to the walls, the effect largely vanishes and the structure behaves like an ordinary beam. Ribs leaning toward the tip (or toward the base, depending on the definition of the sign convention) produce the wrapping behavior in the intended direction.

```mermaid
flowchart TD
    A[Object contacts front wall] --> B[Front wall deflects inward]
    B --> C[Inclined ribs rotate and transmit motion]
    C --> D[Back wall shifts relative to front wall]
    D --> E[Inextensible walls convert differential motion to curvature]
    E --> F[Finger wraps around object]
    F --> G[Contact area increases, pressure is distributed]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 280" width="520" height="280" role="img" aria-label="Fin Ray finger structure (svg_diagram)">
<title>Fin Ray Finger Structure and Wrapping Response (svg_diagram)</title>
<rect x="0" y="0" width="520" height="280" fill="#ffffff" stroke="#333" />
<text x="260" y="22" font-size="14" text-anchor="middle" font-family="sans-serif">Fin Ray Finger Structure and Wrapping Response (svg_diagram)</text>
<text x="130" y="50" font-size="11" text-anchor="middle" font-family="sans-serif">Unloaded</text>
<polygon points="40,80 220,110 40,140" fill="none" stroke="#1565c0" stroke-width="3" />
<line x1="40" y1="80" x2="40" y2="140" stroke="#455a64" stroke-width="6" />
<line x1="70" y1="85" x2="70" y2="135" stroke="#ef6c00" stroke-width="2" transform="rotate(-18 70 110)" />
<line x1="100" y1="90" x2="100" y2="130" stroke="#ef6c00" stroke-width="2" transform="rotate(-18 100 110)" />
<line x1="130" y1="95" x2="130" y2="125" stroke="#ef6c00" stroke-width="2" transform="rotate(-18 130 110)" />
<line x1="160" y1="100" x2="160" y2="120" stroke="#ef6c00" stroke-width="2" transform="rotate(-18 160 110)" />
<text x="130" y="170" font-size="10" text-anchor="middle" font-family="sans-serif">Two walls + inclined ribs; fixed base at left</text>
<text x="390" y="50" font-size="11" text-anchor="middle" font-family="sans-serif">Loaded by object</text>
<path d="M 300 80 Q 420 95 470 150" fill="none" stroke="#1565c0" stroke-width="3" />
<path d="M 300 140 Q 400 140 440 170" fill="none" stroke="#1565c0" stroke-width="3" />
<line x1="300" y1="80" x2="300" y2="140" stroke="#455a64" stroke-width="6" />
<circle cx="430" cy="105" r="22" fill="#c8e6c9" stroke="#2e7d32" />
<text x="430" y="109" font-size="10" text-anchor="middle" font-family="sans-serif">object</text>
<text x="390" y="215" font-size="10" text-anchor="middle" font-family="sans-serif">Finger curls toward the load and envelops the object</text>
<text x="260" y="260" font-size="10" text-anchor="middle" font-family="sans-serif">Illustrative sketch only; not to scale</text>
</svg>

---

### Structural Parameters and Their Effects

| Parameter | Effect on Behavior | Trade-off |
| --- | --- | --- |
| Rib inclination angle | Sets the magnitude of the wrapping effect | Too steep reduces stiffness, too shallow weakens adaptation |
| Rib spacing / number of ribs | More ribs give smoother conformity and higher stiffness | More ribs increase mass, complexity, and stiffness against adaptation |
| Rib thickness | Thicker ribs raise stiffness and grip force | Reduces compliance and wrapping |
| Wall thickness | Thicker walls increase stiffness and force | Reduces ability to conform |
| Overall length and taper | Longer fingers wrap more but are less stiff | Longer fingers may deflect under payload |
| Base width | Wider base supports load, resists twist | Increases weight and size |
| Material modulus | Higher modulus raises grip force and stiffness | Lower conformity |
| Rib and wall hinge geometry (flexure thinning at joints) | Localizes bending at joints and reduces stress concentration | Complexity, fatigue at thin joints |
| Tip shape | Pointed tip aids access into narrow spaces, rounded tip reduces snagging | Contact area differences |

Fin Ray fingers are often designed with **live hinges** at rib-wall junctions, where local thinning allows rotation without high strain in the rib bulk, extending fatigue life.

---

### Mechanics and Design Equations

#### Contact Force and Finger Stiffness

The relationship between jaw force and fingertip contact force depends on the finger's effective stiffness in the loading direction. For a first-order model, treat the finger as a linear spring of stiffness $k_f$ loaded by an object that displaces the contact point by $\delta$:

$$F_c = k_f\,\delta$$

Since the finger is nonlinear in real use (large deflection, contact changes, rib buckling), this holds only for small ranges and $k_f$ should be measured or extracted from FEA.

#### Holding Condition for a Two-Finger Pinch

For friction-limited holding of an object of mass $m$ with friction coefficient $\mu$ between finger and object:

$$2\mu N \ge m(g + a)\,SF$$

where $N$ is the normal force per finger, $a$ is the peak acceleration, and $SF$ is a safety factor. When the finger wraps around the object, geometry contributes additional holding (partial form closure), reducing the required $N$. [Inference] The benefit of wrapping depends on the object's shape and finger conformity and is not captured by the friction-only equation.

#### Gripper Stroke and Finger Deflection

For a parallel-jaw gripper, the jaw stroke required to reach a target grip force is:

$$s = s_0 + \frac{N}{k_f}$$

where $s_0$ is the stroke to first contact and $N/k_f$ is the additional stroke needed to build up force by deflecting the finger. Because $k_f$ is low relative to rigid fingers, gripper stroke control gives a **gentler force ramp**, and force can be estimated from jaw position when $k_f$ is known. This behavior is a useful tuning tool but shifts with material aging and temperature.

#### Beam-Based Estimate for Wall Bending

To estimate wall stress and deflection, model each wall as a beam of length $L_w$, thickness $t_w$, and width $b$:

$$I = \frac{b\,t_w^3}{12}, \qquad \sigma_{max} = \frac{M\,t_w}{2I}$$

The wall must remain within the elastic and fatigue limit of the material:

$$\sigma_{max} \le \frac{\sigma_{y}}{SF_{mat}}$$

where $\sigma_y$ is the yield strength (or an endurance limit for cyclic loading) and $SF_{mat}$ is a material safety factor.

#### Flexure Hinge Strain

For a live hinge of thickness $t_h$ rotating through an angle $\phi$ over hinge length $L_h$, the outer-fiber strain is approximately:

$$\varepsilon \approx \frac{t_h\,\phi}{2\,L_h}$$

This must stay below the fatigue-safe strain of the material. Longer, thinner hinges reduce strain for a given rotation, while very thin hinges tend to be sensitive to print quality and defects.

---

### Worked Example: Two-Finger Fin Ray Gripper Sizing

**Problem:** A Fin Ray gripper picks a 0.40 kg glass jar. Finger pads have $\mu = 0.6$ against the jar. Peak acceleration is $a = 3\ \text{m/s}^2$, and the safety factor is $SF = 2.5$. The finger stiffness at the contact point, extracted from FEA and verified by a bench test, is $k_f = 1.2\ \text{N/mm}$. The jaw makes first contact at stroke $s_0 = 4\ \text{mm}$.

**Step 1: Required normal force per finger**

$$N \ge \frac{m(g+a)\,SF}{2\mu} = \frac{0.40\,(9.81+3)\,(2.5)}{2(0.6)} = \frac{12.81}{1.2} \approx 10.7\ \text{N}$$

**Step 2: Required jaw stroke after first contact**

$$s = s_0 + \frac{N}{k_f} = 4 + \frac{10.7}{1.2} \approx 4 + 8.9 = 12.9\ \text{mm per jaw}$$

The gripper must be able to close about 13 mm per jaw from its open position at the contact point, so the jaw stroke and the tolerated object-size variation must include this margin.

**Step 3: Stroke sensitivity to object size variation**

If the jar diameter varies by ±1 mm, the contact stroke shifts by about ±0.5 mm per jaw, which changes the force by approximately:

$$\Delta N = k_f\,\Delta s = 1.2 \times 0.5 = 0.6\ \text{N}$$

This is about 6 percent of the target force, so the grasp force is only weakly sensitive to size variation. A rigid finger with a stiffness of, for example, 50 N/mm would change force by 25 N for the same shift.

**Step 4: Wall stress check.** If wall bending under the load produces a moment of $M = 25\ \text{N·mm}$ on a wall with $b = 20\ \text{mm}$ and $t_w = 1.5\ \text{mm}$:

$$I = \frac{20 \times 1.5^3}{12} = 5.625\ \text{mm}^4, \qquad \sigma_{max} = \frac{25 \times 1.5}{2 \times 5.625} \approx 3.3\ \text{MPa}$$

This is small compared to the yield strength of many thermoplastic polyurethanes (TPU) (on the order of tens of MPa), but real stress at hinges and rib junctions is higher because of stress concentration. [Inference] The stiffness, moment, and stress values here are illustrative, and a real design should use FEA and measured fatigue data for the chosen material and process.

---

### Materials and Fabrication

| Material | Typical Range | Notes |
| --- | --- | --- |
| Thermoplastic polyurethane (TPU 85A to 98A) | Shore 85A to 98A | Most common for printed Fin Ray fingers, good fatigue and abrasion resistance |
| Silicone elastomers | Shore 20A to 60A | Very soft, high conformity, lower force and tear strength |
| Polyurethane casting resins | Shore 40A to 90A | Good tear strength, tough |
| Nylon (PA12) SLS / MJF with flexible structure | Semi-rigid | Lattice designs achieve compliance geometrically, lower elasticity range |
| Spring steel or polymer skeleton with elastomer overmold | Hybrid | Higher stiffness and payload |
| Food-grade TPU, silicone, or polyurethane | Regulated | Required for food contact applications |

[Unverified] Shore hardness and modulus values vary by supplier and grade. Confirm with datasheets.

**Fabrication methods:**

- **FDM/FFF printing of TPU**: quick and low-cost. Print orientation affects strength and fatigue, since layer interfaces are weaker than in-plane strands. [Unverified] Fatigue life varies widely with print parameters.
- **SLS or MJF with TPU powder**: isotropic, functional parts with fine features and good durability.
- **Molding or casting**: silicone or polyurethane cast in multi-part molds, suited to production runs and food-grade materials.
- **Overmolding**: a rigid base or insert is overmolded with elastomer for mounting.
- **Multi-material printing**: stiff base with soft ribs and pads in one build.

**Fingertip pads:** high-friction elastomer pads (silicone, rubber), textured skins, or replaceable liners increase friction and protect the structure.

---

### Broader Family of Passive Adaptive Fingers

#### Underactuated Linkage Fingers

Rigid phalanges connected by revolute joints and a single actuating tendon or linkage, with springs at the joints. The finger closes proximal-first until the proximal link contacts the object, then the distal links continue wrapping. Contact sequence, not control, determines the final shape.

- Strengths: high stiffness and force with rigid links, precise repeatability, long life.
- Weaknesses: more parts, joint wear, and cleaning difficulty.

#### Compliant Mechanism Fingers

Monolithic flexure-based fingers with distributed or lumped compliance, designed via topology optimization or pseudo-rigid-body models. Fin Ray fingers are a subset.

#### Tendon-Driven Soft Fingers

An elastomer or segmented finger pulled by a tendon routed off-axis. The finger curls under tendon tension, with the passive shape adapting to contact. Friction along the tendon path reduces force at distal segments (capstan effect):

$$T_{out} = T_{in}\,e^{-\mu\phi}$$

#### Differential and Self-Adaptive Mechanisms

Whiffletree, pulley, or differential linkages distribute a single input force between multiple fingers or phalanges so each applies balanced force regardless of object position. This provides self-centering and self-adjusting behavior for irregular shapes.

#### Jamming or Granular Passive Pads

A membrane filled with granular material molds around an object when pressed, then is stiffened by vacuum. The pad conforms passively, and the locking step is a separate control input. [Unverified] Holding capacity depends on grain type, membrane, and vacuum level.

#### Compliant Fingertips and Pads

Foam, gel, or fluid-filled pads on otherwise rigid fingers offer localized conformity for small surface irregularities without whole-finger adaptation.

| Type | Adaptation Source | Stiffness | Complexity | Typical Use |
| --- | --- | --- | --- | --- |
| Fin Ray | Lattice geometry | Low to medium | Low | Produce, bottles, packaged goods |
| Underactuated linkage | Sequential joint contact | High | Medium | Mechanical parts, mixed objects |
| Compliant mechanism | Flexure design | Medium | Medium | Miniaturized or clean applications |
| Tendon-driven soft | Elastomer body and tendon | Low to medium | Medium | Delicate items, hand-like grasps |
| Differential linkage | Force-balancing mechanism | High | Medium | Multi-finger self-centering |
| Jamming pad | Granular flow and vacuum lock | Variable | Medium | Irregular and unknown shapes |

---

### Gripper Integration

- **Mounting**: fingers attach to standard parallel gripper jaws via bolted adapters, dovetails, or clips. Ensure the base seats squarely to avoid twisting.
- **Symmetry and pairing**: mirror-image fingers on opposing jaws provide balanced loading. Some designs use asymmetrical fingers for hooking or scooping.
- **Stroke and force selection**: because fingers are soft, the gripper's force output should be set to avoid overloading (and buckling) the ribs, and stroke limits should protect against overclosing.
- **Tool changing**: quick-change interfaces allow swapping fingers for size or hygiene changes.
- **Sensing**: jaw position feedback or motor current gives an indirect estimate of grip force through $k_f$. Add tactile sensors or vision for confirmation when needed.

**Example: Position-Based Grip Force Estimation (Pseudocode)**

```python
# Illustrative pseudocode: estimate grip force from jaw position for a Fin Ray gripper
K_FINGER_N_PER_MM = 1.2      # from calibration (per finger)
TARGET_FORCE_N = 10.0

def close_until_force(gripper):
    contact_pos = None
    while True:
        pos = gripper.read_position_mm()     # per-jaw closing displacement
        if contact_pos is None and gripper.contact_detected():
            contact_pos = pos               # e.g., detected via current spike or sensor
        if contact_pos is not None:
            est_force = K_FINGER_N_PER_MM * (pos - contact_pos)
            if est_force >= TARGET_FORCE_N:
                gripper.hold()
                return est_force
        if pos >= gripper.max_stroke_mm:
            gripper.stop()
            raise RuntimeError("Stroke limit reached without target force")
        gripper.step_close(0.1)
```

[Inference] The linear stiffness model and contact detection method will need calibration, and results drift as the material ages or heats.

---

### Design Workflow

```mermaid
flowchart TD
    A[Define objects: size range, mass, fragility, surface, hygiene] --> B[Choose finger family: Fin Ray, linkage, tendon-driven]
    B --> C[Select material and process: TPU print, cast silicone, overmold]
    C --> D[Set initial geometry: length, rib angle, rib and wall thickness]
    D --> E[FEA: nonlinear contact with hyperelastic or elastic-plastic model]
    E --> F[Prototype and measure stiffness, wrap shape, grip force]
    F --> G{Meets grip force, conformity, life?}
    G -- No --> D
    G -- Yes --> H[Select pads, mounting, and gripper stroke and force]
    H --> I[Validate: cycle life, temperature, cleaning, and object variation]
```

---

### Comparison: Passive Adaptive vs. Rigid vs. Actively Soft Fingers

| Attribute | Fin Ray / Passive Adaptive | Rigid Fingers | Pneumatic Soft Fingers |
| --- | --- | --- | --- |
| Shape adaptation | Passive, automatic | Requires custom jaws | Passive plus actuation-driven |
| Extra actuation needed | None | None | Air supply, valves |
| Control complexity | Low | Low | Medium |
| Contact pressure | Low, distributed | High | Low |
| Holding stiffness | Low to medium | High | Low |
| Precision | Moderate | High | Low |
| Payload | Low to medium | High | Low to moderate |
| Cleaning and hygiene | Good with smooth, sealed, or open designs; ribs can trap debris | Depends on design | Good, smooth surfaces |
| Cost | Low | Low to medium | Medium |
| Life | Limited by elastomer fatigue | Long | Limited by fatigue and leaks |

---

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Fatigue cracking at hinges | Cyclic strain, thin hinges, layer interfaces in printed parts | Longer hinge lengths, fillets, better orientation, tougher material |
| Rib buckling | Excess grip force, thin ribs | Thicker ribs, limit jaw force and stroke |
| Permanent set / creep | Long-duration loading, elevated temperature | Lower loads, harder or more creep-resistant material, periodic replacement |
| Loss of grip on smooth items | Low friction, contamination | High-friction pads, cleaning, textured surfaces |
| Debris or product trapped in ribs | Open lattice geometry | Cover skins, smooth face panels, easy-clean designs |
| Twisting under offset loads | Narrow base or thin walls | Wider base, torsion-resisting ribs, guide features |
| Stiffness drift | Aging, temperature, moisture | Recalibration, controlled environment, material choice |
| Wear of pad | Abrasion | Replaceable pads, coatings |
| Snagging in tight spaces | Tip geometry | Rounded or tapered tips |

---

### Testing and Characterization

- **Force-displacement curves**: load a fingertip or contact point with a probe and record force versus displacement to extract $k_f$ and hysteresis.
- **Wrapping tests**: press standard test shapes (cylinders of various diameters, spheres, cubes) and photograph the conformed profile.
- **Grip force versus jaw stroke** on representative objects.
- **Pull-out and slip tests** at planned accelerations.
- **Cycle life** tests to count cycles until stiffness change, cracks, or force loss.
- **Temperature and chemical exposure** tests, including cleaning agents used in the target plant.
- **Repeatability tests** across object size and position variation.

---

### Conclusion

Fin Ray fingers and related passive adaptive designs achieve gentle, shape-conforming grasps through structural compliance rather than active control. The inclined rib lattice converts contact loading into wrapping curvature, distributing pressure and tolerating variation in object size and position. Their design centers on rib inclination, wall and rib thickness, hinge geometry, and material selection, balanced against the need for stiffness, payload, and fatigue life. Underactuated linkages, tendon-driven fingers, differential mechanisms, and jamming pads extend the passive adaptive approach to higher payloads or different object types. Because simple analytical models only approximate real nonlinear behavior, final design should rely on nonlinear FEA, measured stiffness and fatigue data, and validation against the target object set and environment.

---

**Related Topics**

- Compliant mechanism design and pseudo-rigid-body modeling
- Topology optimization of compliant finger structures
- Underactuated finger mechanisms and differential linkages
- Tendon-driven soft and hybrid fingers
- Fatigue and creep behavior of TPU and elastomers
- Additive manufacturing of flexible end-effector fingers
- Food-grade and hygienic finger design
- Grip force estimation from position and motor current
- Fingertip pad materials and friction enhancement
- Jamming-based and variable stiffness passive pads