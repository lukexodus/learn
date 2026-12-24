## Pneumatic Network Soft Actuators

### Introduction and Scope

A **pneumatic network (PneuNet) soft actuator** is a molded elastomer body containing a row of small, interconnected air chambers fed by one shared channel. Pressurizing the network inflates the chambers. Because one side of the body is made inextensible, the inflation is converted into **bending**. In gripper design, a PneuNet is the most widely used soft finger: one pressure line drives a finger that curls around an object and adapts to its shape.

This reference covers:

- Origin, anatomy, and the bending mechanism
- Slow, fast, bidirectional, and related PneuNet variants
- Materials and geometric design parameters
- First-order sizing models with worked examples
- Pneumatic supply, filling dynamics, and control
- Fabrication, finite element modeling, and characterization
- Gripper integration, failure modes, safety, and selection

Two terms used throughout:

- **Gauge pressure** is pressure measured relative to the surrounding atmosphere. All pressures here are gauge unless stated.
- A **strain-limiting layer** is a stiff, nearly inextensible layer bonded to one side of an elastomer body. It forces expansion to occur only on the opposite side, which produces curvature.

**Key Points**

- Bending comes from **asymmetry**: expandable chambers on one side and an inextensible layer on the other.
- Operating pressures are typically low (tens of kPa up to about 100 kPa or somewhat more, depending on material and geometry [Unverified]), which keeps stored energy modest.
- Free bending angle and blocked force are **separate** performance numbers. A finger can curl far and still push weakly.
- Behavior is nonlinear, hysteretic, and rate dependent. It also varies with silicone batch, cure conditions, and temperature.
- Values in this document are illustrative unless stated otherwise. Validate with prototypes and representative workpieces.

---

### Origin and Architecture

PneuNets were developed in the soft robotics research community at Harvard around 2011, building on molded elastomer actuators for multigait soft robots (Shepherd et al., *PNAS*, 2011) and grippers (Ilievski et al., *Angewandte Chemie*, 2011). A later design study (Mosadegh et al., *Advanced Functional Materials*, 2014) introduced faster-acting variants. The Soft Robotics Toolkit, an open educational resource from the same community, documents common molding and design practices. [Unverified] Exact dates and attributions vary by source.

#### Anatomy

| Element | Function |
| --- | --- |
| Chambers | Hollow cavities that inflate. Their side walls are thin and deformable. |
| Slits (gaps) between chambers | Free space that lets neighboring chamber walls expand into one another. |
| Supply channel | Narrow passage along the top (or center) that connects all chambers to the inlet. |
| Top layer | Thin, extensible roof of the chambers. |
| Strain-limiting layer | Inextensible bottom layer (paper, fabric, polymer film, or stiff silicone) that sets the bending direction. |
| Inlet and fitting | Tube connection, usually embedded and sealed in the base. |
| Base | Thicker, stiffened region for clamping to the gripper palm. |
| Contact pad (optional) | Textured or softer surface on the gripping side. |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 310" width="640" height="310" role="img" aria-label="Pneumatic network actuator at rest and pressurized (svg_diagram)">

<title>Pneumatic Network Actuator at Rest and Pressurized (svg_diagram)</title>

<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Pneumatic Network Actuator at Rest and Pressurized (svg_diagram)</text>

<text x="175" y="60" text-anchor="middle" font-size="13" fill="currentColor">At rest (side view)</text>

<rect x="44" y="100" width="258" height="10" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="50" y="110" width="36" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="92" y="110" width="36" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="134" y="110" width="36" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="176" y="110" width="36" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="218" y="110" width="36" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="260" y="110" width="36" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="44" y="170" width="258" height="10" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />

<line x1="8" y1="105" x2="42" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#arwp)" />

<text x="8" y="92" font-size="12" fill="currentColor">P (inlet)</text>

<text x="175" y="198" text-anchor="middle" font-size="12" fill="currentColor">Strain-limiting layer (shaded)</text>

<text x="175" y="90" text-anchor="middle" font-size="12" fill="currentColor">Extensible top layer with supply channel</text>

<text x="175" y="146" text-anchor="middle" font-size="12" fill="currentColor">Chambers separated by slits</text>

<text x="500" y="60" text-anchor="middle" font-size="13" fill="currentColor">Pressurized (curls toward strain-limiting layer)</text>

<path d="M445.5 215.16 A58 58 0 0 1 541.72 194.71" fill="none" stroke="currentColor" stroke-width="8" stroke-opacity="0.35" />

<path d="M403.21 199.77 A103 103 0 0 1 574.09 163.45" fill="none" stroke="currentColor" stroke-width="3" />

<path d="M441.74 213.80 L406.03 200.80 A100 100 0 0 1 419.10 176.22 L449.84 198.56 A62 62 0 0 0 441.74 213.80 Z" fill="none" stroke="currentColor" stroke-width="2" />

<path d="M452.51 195.15 L423.40 170.72 A100 100 0 0 1 444.08 152.10 L465.33 183.60 A62 62 0 0 0 452.51 195.15 Z" fill="none" stroke="currentColor" stroke-width="2" />

<path d="M469.0 181.31 L450.0 148.4 A100 100 0 0 1 475.81 137.97 L485.0 174.84 A62 62 0 0 0 469.0 181.31 Z" fill="none" stroke="currentColor" stroke-width="2" />

<path d="M489.24 173.94 L482.64 136.52 A100 100 0 0 1 510.45 135.55 L506.48 173.34 A62 62 0 0 0 489.24 173.94 Z" fill="none" stroke="currentColor" stroke-width="2" />

<path d="M510.76 173.94 L517.36 136.52 A100 100 0 0 1 543.84 145.12 L527.18 179.27 A62 62 0 0 0 510.76 173.94 Z" fill="none" stroke="currentColor" stroke-width="2" />

<path d="M531.0 181.31 L550.0 148.4 A100 100 0 0 1 571.93 165.53 L544.60 191.93 A62 62 0 0 0 531.0 181.31 Z" fill="none" stroke="currentColor" stroke-width="2" />

<text x="500" y="228" text-anchor="middle" font-size="12" fill="currentColor">Strain-limiting layer (inner side)</text>

<text x="320" y="285" text-anchor="middle" font-size="12" fill="currentColor">Schematic only, not to scale: chamber walls bulge into the slits and press on their neighbors, so the top layer extends</text>

</svg>

---

### Working Principle

#### Qualitative Mechanism

1. Air enters the supply channel and fills every chamber at nearly the same gauge pressure $P$.
2. Pressure acts on all chamber surfaces. The thin side walls are the most compliant, so they bulge outward into the slits.
3. Each wall presses on the wall of its neighbor. The wall-to-wall contact converts internal pressure into a spreading action along the finger axis.
4. The top layer can stretch, so it lengthens. The strain-limiting layer cannot, so its length stays almost constant.
5. The length mismatch between the two sides forces the body to curl toward the strain-limiting side.
6. When the pressure is released, the elastic energy stored in the walls returns the finger toward its rest shape.

```mermaid
flowchart LR
    A["Gauge pressure P in chambers"] --> B["Thin side walls bulge into slits"]
    B --> C["Neighboring walls press against each other"]
    C --> D["Top layer elongates"]
    D --> E["Strain-limiting layer holds its length"]
    E --> F["Length mismatch produces curvature"]
    F --> G["Finger curls and wraps the object"]
```

#### First-Order Bending Estimate

Treat the finger as a bilayer. Let $h$ be the distance from the strain-limiting layer to the midline of the extensible top layer, and let $\varepsilon$ be the mean strain of the top layer relative to the bottom layer. The curvature and bend angle over a finger length $L$ are approximately:

$$\kappa \approx \frac{\varepsilon}{h}, \qquad \theta \approx \kappa L = \frac{\varepsilon L}{h}$$

For a PneuNet with $N_c$ chambers, each chamber lengthens the top layer by roughly $2\delta_t$, where $\delta_t$ is the lateral outward displacement of the top of each chamber wall. Then $\varepsilon L \approx 2 N_c \delta_t$, so:

$$\theta \approx \frac{2\,N_c\,\delta_t}{h}$$

**Example: Bend angle**

A finger has $N_c = 8$ chambers, $\delta_t = 2\ \text{mm}$, and $h = 16\ \text{mm}$:

$$\theta \approx \frac{2 \times 8 \times 2}{16} = 2.0\ \text{rad} \approx 115°$$

[Inference] This is a small-curvature scoping estimate. It ignores wall contact mechanics, nonuniform strain, gravity, pressure-dependent stiffening, and the finite stiffness of the strain-limiting layer. The wall displacement $\delta_t$ is not an input you choose. It comes from pressure, wall thickness, and material, so use finite element analysis (FEA) or measurement to obtain it.

#### Pressure-Angle Behavior

A typical measured pressure-to-bend curve for a PneuNet has three features:

- **Threshold region:** very little motion until the pressure overcomes wall stiffness.
- **Steep region:** bend angle rises quickly as walls bulge and make contact.
- **Saturation region:** wall contact and material stiffening limit further bending, and increasing pressure mainly increases force and burst risk.

The curve shows hysteresis between inflation and deflation. [Inference] The exact shape depends on geometry and material, so measure it for each design.

---

### PneuNet Families and Variants

| Variant | Description | Benefit | Trade-off |
| --- | --- | --- | --- |
| Slow PneuNet (sPN) | Relatively large chambers with moderate slits | Simple molding, large bend, robust | Larger internal volume, slower fill |
| Fast PneuNet (fPN) | Reduced chamber volume with narrower, more closely spaced chambers and thin walls | Bends with less gas, faster response and lower pressure for a given bend [Unverified: published speedups are design specific] | Thinner walls, more careful molding |
| Bidirectional PneuNet | Two back-to-back chamber arrays around a central inextensible layer, each with its own inlet | Curls both ways, can straighten actively or reverse | Two lines, more complex mold |
| Twisting or helical PneuNet | Skewed chamber layout or an angled strain-limiting layer | Combined bend and twist for wrapping | Harder to model and mold |
| Fiber-reinforced hybrid | Fibers wound around chambers to resist radial ballooning | Higher allowable pressure and force | Added assembly steps |
| Vacuum-driven bellows variant | Chambers collapse under negative pressure | Pressure bounded near 1 atmosphere, inherently limited energy | Lower force ceiling |
| Printed PneuNet | Chambers printed directly in TPU or rubber-like resin | Fast iteration, complex geometry | Air-tightness, layer anisotropy, harder hinge and wall durability |
| Sensorized PneuNet | Embedded stretchable sensing channels or external flex sensors | Shape or contact feedback | Wiring and calibration |

Fiber-reinforced actuators (elastomer tubes wrapped with fibers that constrain particular deformation modes) are a different actuator family. They are often combined with PneuNet ideas when higher pressure capability is needed.

---

### Materials

#### Elastomer Behavior Refresher

Elastomers are **hyperelastic**: their stress-strain relation is nonlinear and described by a strain-energy function. They are also nearly **incompressible** and often **viscoelastic**, which produces hysteresis, creep, and a first-cycle softening known as the **Mullins effect**. Pre-cycling a new actuator several times before characterization is common practice.

#### Material Options

| Material | Typical use in PneuNets | Strengths | Limitations |
| --- | --- | --- | --- |
| Platinum-cure silicones (for example, Ecoflex and Dragon Skin families from Smooth-On, Elastosil from Wacker) | Chamber body and top layer | Large elongation, easy casting, wide hardness range | Tear sensitivity, cure inhibition by contaminants |
| Stiffer silicone (about Shore A 30 to 50) | Base, walls needing higher pressure capacity | Higher force and burst pressure | Less bend per pressure |
| Polyurethane and TPU | Printed or cast actuators | Tear and abrasion resistance | Hysteresis, moisture sensitivity |
| Paper, polyester film, fabric | Strain-limiting layer | Low cost, inextensible, bonds well to uncured silicone | Can delaminate, fabrics wick uncured silicone |
| Fiber (nylon, aramid thread) | Reinforcement | Limits radial expansion | Assembly complexity |

Shore hardness correlates only loosely with modulus. Fit constitutive parameters from material tests on the actual cured specimens, not from datasheet hardness alone. [Unverified] Cured properties shift with mixing ratio, cure temperature, and age.

#### Strain-Limiting Layer Selection

| Option | Notes |
| --- | --- |
| Paper | Simple, common in educational builds, absorbs moisture, limited fatigue life |
| Woven or knit fabric | Better tear and fatigue behavior, silicone infiltration must be controlled |
| Polyester or polyimide film | Very inextensible, needs surface treatment to bond |
| Stiffer silicone layer | Easy to bond, only partially inextensible |

---

### Geometric Design Parameters

| Parameter | Symbol | Effect when increased | Design note |
| --- | --- | --- | --- |
| Finger length | $L$ | More reach and wrap | Match to object height |
| Number of chambers | $N_c$ | Smoother, larger total bend | More chambers means more molding detail |
| Chamber height | $h_c$ | Larger moment arm and force, larger volume | Strongly affects blocked force |
| Chamber (inner) width | $w$ | Scales force roughly linearly | Sets contact patch width |
| Slit (gap) width | $g$ | More travel before walls touch, more bend at a given wall strain | Too wide wastes volume |
| Side wall thickness | $t_{wall}$ | Thicker walls need more pressure to bulge | Dominant pressure tuning knob |
| Top layer thickness | $t_{top}$ | Stiffer top layer resists elongation | Thin enough to stretch |
| Bottom layer stiffness | $E_{b}$ | Better strain limiting, less ballooning | Needs reliable bonding |
| Channel cross-section | $A_{ch}$ | Larger channel fills faster | Large channels weaken the top layer |
| Material modulus | $E$ | Scales pressure required | See materials table |

#### Blocked Force Scaling

The **blocked force** is the tip force measured with the tip prevented from moving. A scaling argument for a chamber of inner width $w$ and height $h_c$ gives the maximum moment the pressurized walls can sustain at a gap as roughly the wall force times its lever arm:

$$M_{max} \sim P\,w\,h_c\cdot\frac{h_c}{2} = \frac{P\,w\,h_c^{2}}{2}$$

Balancing this against a tip force acting at distance $L$ from the base gives an order-of-magnitude tip force:

$$F_{b} \sim \frac{P\,w\,h_c^{2}}{2\,L}$$

[Inference] This is a scaling estimate, not a predictive model. It neglects wall stiffness, wall bulging that reduces the effective moment arm, the finite stiffness of the strain-limiting layer, and the contact position. Use it to compare designs and spot trends (force rises with $P$, $w$, and especially $h_c$), then measure the real value.

**Example: Blocked force estimate**

$P = 50\ \text{kPa}$, $w = 20\ \text{mm}$, $h_c = 15\ \text{mm}$, $L = 100\ \text{mm}$:

$$F_b \sim \frac{(50\times10^{3})(0.020)(0.015)^{2}}{2\times0.100} = \frac{0.225}{0.2} \approx 1.1\ \text{N}$$

Fingers of this size often produce blocked forces on the order of a newton to a few newtons at tens of kPa [Unverified], so check the measured value for your design.

---

### Gripper Sizing

#### Grip Force Requirement

For a two-finger pinch with friction coefficient $\mu$ at each contact, holding mass $m$ under acceleration $a$ with safety factor $SF$ requires:

$$2\,\mu\,F_n \ge SF\cdot m\,(g + a)$$

where $F_n$ is the normal force per finger at the contact.

**Example: Required pressure**

Hold a $m = 0.3\ \text{kg}$ part with $\mu = 0.8$ (illustrative, silicone on a dry plastic), $a = 3\ \text{m/s}^2$, and $SF = 2$:

$$F_n \ge \frac{2 \times 0.3 \times 12.81}{2 \times 0.8} \approx 4.8\ \text{N per finger}$$

Using the blocked-force scaling with a larger finger ($w = 25\ \text{mm}$, $h_c = 25\ \text{mm}$, $L = 100\ \text{mm}$):

$$\frac{w\,h_c^{2}}{2\,L} = \frac{0.025 \times (0.025)^{2}}{0.2} \approx 7.8\times10^{-5}\ \text{m}^2$$



$$P \sim \frac{4.8}{7.8\times10^{-5}} \approx 61\ \text{kPa}$$

Add a margin (for example 30%), giving about 80 kPa as a design target. Then verify that:

- The measured blocked force at that pressure meets the requirement. Real fingers typically deliver less force at a contact location than at the tip.
- The actuator's burst pressure and fatigue life are well above 80 kPa.
- The contact pressure, $p = F_n/A_c$, stays below the object's damage limit.

#### Finger Count and Layout

- **Two fingers:** simplest, suited to parallel-sided or cylindrical parts.
- **Three fingers (about 120° apart):** better centering of round objects and more reliable enveloping.
- **Four fingers or more:** large or irregular objects and bag handling, at the cost of more supply lines or a manifold.

---

### Pneumatic Supply and Filling Dynamics

#### Typical Hardware

| Component | Role | Notes |
| --- | --- | --- |
| Compressor or small pump | Pressure source | Micro-pumps are common for low pressure; a regulated shop supply is common in cells |
| Regulator | Sets maximum supply pressure | Set below the validated burst margin |
| Solenoid valves (on/off) | Inlet and exhaust switching | Cheap and fast; bang-bang control |
| Proportional valve | Continuous pressure or flow control | Smoother control, higher cost |
| Pressure sensor | Closed-loop feedback | Place close to the actuator when possible |
| Relief valve | Hardware overpressure protection | Independent of software |
| Tubing and manifold | Distribution | Length and diameter set the time constant |
| Vacuum source (optional) | Active deflation | Speeds release and straightening |

#### Fill-Time Estimate

For a nearly rigid volume $V$ filled from atmospheric to gauge pressure $P$ by a constant standard-condition flow $Q_{std}$, the gas that must be delivered is approximately:

$$V_{std} \approx V\,\frac{P}{P_{atm}}, \qquad t_{fill} \approx \frac{V_{std}}{Q_{std}}$$

where $P_{atm} \approx 101.3\ \text{kPa}$. The actuator also expands as it inflates, so the true gas requirement is larger.

**Example: Fill time**

A finger plus tubing has an internal volume of 20 mL and is pressurized to 50 kPa with $Q_{std} = 1\ \text{L/min} \approx 16.7\ \text{mL/s}$:

$$V_{std} \approx 20 \times \frac{50}{101.3} \approx 9.9\ \text{mL}, \qquad t_{fill} \approx \frac{9.9}{16.7} \approx 0.6\ \text{s}$$

[Inference] Real valve flow depends on the pressure difference across the valve and on the orifice and tubing. It falls as the actuator pressure approaches the supply pressure, so fill time is longer than this estimate. Measure it. This is also why fPN designs (less internal volume) and short tubing improve speed.

---

### Fabrication

#### Multi-Step Molding Process

1. **Design and print molds.** Create CAD for the chamber body and the base-layer mold, including the channel and inlet features. Print molds in a stiff, smooth material and apply a release agent.
2. **Prepare silicone.** Weigh and mix parts per the datasheet, then degas under vacuum until bubbles clear. Use a vacuum chamber rated for the purpose.
3. **Cast the body.** Pour into the chamber mold, level, and cure. Follow the manufacturer's cure time and temperature.
4. **Demold.** Peel carefully. Thin chamber walls tear if pulled sharply.
5. **Prepare the strain-limiting layer.** Cast a thin silicone layer containing paper, fabric, or film, or cure a thin layer to bond later.
6. **Bond the layers.** Apply a thin coat of uncured silicone between the body and the base layer and cure. Avoid filling the slits or chambers.
7. **Install tubing.** Insert a tube into the inlet and seal it with silicone. A barbed fitting or a reinforced collar reduces pull-out.
8. **Test.** Pressurize slowly below the design pressure and check for leaks, uneven bending, and local ballooning.

#### 3D-Printed Approaches

| Approach | Notes |
| --- | --- |
| FDM with TPU | Needs good layer adhesion for air-tightness. Print orientation affects wall strength. [Unverified] Settings depend on printer and filament. |
| Rubber-like photopolymer or multi-material printing | Allows graded stiffness and thin walls, material aging and creep are concerns |
| SLS TPU | Stiffer, good durability, internal powder removal from small channels is difficult |
| Printed molds for silicone casting | Most common hybrid approach with the best silicone material quality |

#### Process Quality Controls

- Weigh mixed silicone and record batch and temperature.
- Standardize degassing and cure schedule.
- Inspect for voids, thin walls, and misaligned layers.
- Pressure-test every unit to a screening pressure below the burst pressure.
- Part-to-part variation from manual casting is significant. Mark and match finger sets.

[Unverified] Cure inhibition of platinum-cure silicone can occur on contact with sulfur-containing materials, some 3D-printed resins, and certain gloves. Test the mold material and gloves with a small sample.

---

### Modeling and Simulation

#### Modeling Hierarchy

| Level | Method | Use |
| --- | --- | --- |
| Analytical | Bilayer and scaling models above | Early sizing and trend checks |
| Reduced order | Piecewise constant curvature, lumped spring models | Real-time control and design search |
| FEA | Nonlinear hyperelastic FEM with contact | Detailed design and validation |
| Empirical | Measured pressure-to-angle and pressure-to-force maps | Control and production calibration |

#### Constitutive Models

A **strain-energy density function** $W$ describes stored energy as a function of deformation, and stress follows from its derivatives. Common choices:

**Neo-Hookean** (one parameter, moderate strains):

$$W = \frac{\mu}{2}\left(\lambda_1^{2} + \lambda_2^{2} + \lambda_3^{2} - 3\right)$$

where $\mu$ is the shear modulus and $\lambda_i$ are principal stretches. For an incompressible material at small strain, $E \approx 3\mu$.

**Yeoh** (three parameters, widely used for silicone actuators):

$$W = C_{10}(I_1 - 3) + C_{20}(I_1 - 3)^{2} + C_{30}(I_1 - 3)^{3}$$

where $I_1$ is the first strain invariant. Ogden and Mooney-Rivlin models are also common. [Inference] Choose the model that fits uniaxial, planar, and equibiaxial test data over the strain range the walls actually experience.

#### FEA Workflow

1. Build the CAD model including chambers, slits, channel, and base.
2. Mesh with hybrid (mixed-formulation) elements to avoid volumetric locking from near-incompressibility.
3. Assign the fitted hyperelastic model to each material region.
4. Apply pressure as a surface load on all internal cavity surfaces, and fix the base.
5. Enable large deformation and **self-contact** (wall-to-wall contact is essential to the bending behavior).
6. Ramp pressure in small steps. Convergence problems at large strain and contact onset are common. Add damping or smaller steps.
7. Extract bend angle versus pressure, tip force versus pressure, and peak strain in the walls.
8. Compare against measurements and correct material parameters.

Check peak local strain, especially at the base of the slits and at the corners of chambers, against the material's failure strain with margin. [Inference] Stress concentrations at sharp internal corners are common initiation sites for tears, so add fillets.

#### Constant-Curvature Mapping

For control, a finger can be modeled as a circular arc with curvature $\kappa$ and length $L$. The tip position in the bending plane is:

$$x = \frac{1 - \cos(\kappa L)}{\kappa}, \qquad z = \frac{\sin(\kappa L)}{\kappa}$$

A measured map $\kappa(P)$ (with separate inflation and deflation branches to represent hysteresis) turns this into a usable kinematic model.

---

### Parametric Estimation Script

The following Python script estimates internal volume, bend angle, blocked force, and fill time from the formulas above. It is a scoping tool, not a substitute for FEA or measurement.

```python
def pneunet_estimates(L=100.0, w=20.0, h_c=15.0, n=8,
                      t_wall=1.5, t_side=1.5, gap=1.0, t_top=2.0,
                      channel_area=4.0, delta_t=2.0,
                      p_kpa=50.0, flow_lpm=1.0):
    """
    Lengths in mm, channel_area in mm^2, pressure in kPa (gauge).
    delta_t : assumed lateral wall-top displacement per wall [mm]
    """
    pitch = L / n
    c = pitch - gap - 2.0 * t_wall            # internal chamber length along axis
    if c <= 0:
        raise ValueError("Chamber length is non-positive; reduce gap or wall thickness")
    b_in = w - 2.0 * t_side                    # internal chamber width
    v_chamber = c * b_in * h_c                 # mm^3
    v_total = n * v_chamber + channel_area * L # mm^3

    h_eff = h_c + t_top / 2.0                  # lever distance to top layer midline
    theta = n * 2.0 * delta_t / h_eff          # rad, bilayer estimate
    f_block = (p_kpa * 1e3) * (w * 1e-3) * (h_c * 1e-3) ** 2 / (2.0 * L * 1e-3)

    gas_std_ml = (v_total / 1000.0) * p_kpa / 101.325
    t_fill = gas_std_ml / (flow_lpm * 1000.0 / 60.0)

    return {
        "pitch_mm": pitch,
        "chamber_len_mm": c,
        "chamber_vol_mL": v_chamber / 1000.0,
        "total_vol_mL": v_total / 1000.0,
        "bend_angle_deg": theta * 180.0 / 3.141592653589793,
        "blocked_force_N": f_block,
        "std_gas_mL": gas_std_ml,
        "fill_time_s": t_fill,
    }

if __name__ == "__main__":
    r = pneunet_estimates()
    print(f"pitch_mm={r['pitch_mm']:.2f}")
    print(f"chamber_len_mm={r['chamber_len_mm']:.2f}")
    print(f"chamber_vol_mL={r['chamber_vol_mL']:.2f}")
    print(f"total_vol_mL={r['total_vol_mL']:.2f}")
    print(f"bend_angle_deg={r['bend_angle_deg']:.1f}")
    print(f"blocked_force_N={r['blocked_force_N']:.1f}")
    print(f"std_gas_mL={r['std_gas_mL']:.2f}")
    print(f"fill_time_s={r['fill_time_s']:.2f}")
```

**Output**

```plaintext
pitch_mm=12.50
chamber_len_mm=8.50
chamber_vol_mL=2.17
total_vol_mL=17.74
bend_angle_deg=114.6
blocked_force_N=1.1
std_gas_mL=8.75
fill_time_s=0.53
```

The script raises an error when the wall and slit dimensions leave no room for a chamber. Real actuators expand when inflated, so the gas requirement and fill time are underestimates.

---

### Sensing and Control

#### Control Options

| Approach | Description | Notes |
| --- | --- | --- |
| Open-loop pressure | Command a fixed pressure and accept the resulting shape | Simplest and often enough for adaptive grasping |
| Bang-bang with hysteresis | On/off inlet and exhaust valves around a pressure target | Low cost, small pressure ripple |
| Proportional pressure control | PID on a proportional valve or regulator | Smoother force control |
| Shape or contact feedback | Embedded or external sensors | Hysteresis and nonlinearity make this harder |
| Learned or model-based | Neural or inverse models of the pressure-to-shape map | Needs data, retune after wear |

#### Sensing Options

- **Pressure sensor:** the baseline measurement. Contact changes the pressure-volume relation, which can indicate grasp state.
- **Flex or bend sensors on the back surface:** estimate finger angle.
- **Stretchable resistive or capacitive channels:** embedded strain sensing.
- **Inertial or camera sensing:** external shape tracking for research.
- **Weight verification:** a force/torque sensor on the arm confirms the part was lifted.

#### Control Loop

```mermaid
flowchart LR
    A["Grip command (target pressure)"] --> B["Controller"]
    B --> C["Inlet and exhaust valves"]
    C --> D["PneuNet finger"]
    D --> E["Pressure sensor"]
    D --> F["Optional bend or contact sensor"]
    E --> B
    F --> B
    D --> G["Object contact"]
    H["Hardware relief valve"] -.-> D
```

#### Illustrative Pressure Regulation Code

The following Python-style pseudocode uses placeholder valve and sensor interfaces. Adapt it to the real hardware.

```python
import time

P_MAX_KPA = 80.0         # software ceiling, below the hardware relief setting
DEADBAND_KPA = 2.0
FILL_TIMEOUT_S = 3.0

def fault(valves, message):
    valves.inlet(False)
    valves.exhaust(True)         # vent immediately
    raise RuntimeError(message)

def inflate_and_hold(valves, sensor, target_kpa, hold_s):
    target = min(target_kpa, P_MAX_KPA)
    valves.exhaust(False)
    valves.inlet(True)
    t0 = time.monotonic()

    # Fill phase
    while True:
        p = sensor.read_kpa()
        if p > P_MAX_KPA:
            fault(valves, f"overpressure {p:.1f} kPa")
        if p >= target - DEADBAND_KPA:
            break
        if time.monotonic() - t0 > FILL_TIMEOUT_S:
            fault(valves, "fill timeout (leak, blockage, or supply failure)")
        time.sleep(0.002)

    # Hold phase with hysteresis
    t_hold = time.monotonic()
    while time.monotonic() - t_hold < hold_s:
        p = sensor.read_kpa()
        if p > P_MAX_KPA:
            fault(valves, f"overpressure {p:.1f} kPa")
        valves.inlet(p < target - DEADBAND_KPA)
        valves.exhaust(p > target + DEADBAND_KPA)
        time.sleep(0.005)

    valves.inlet(False)
    valves.exhaust(False)

def release(valves, sensor, settle_kpa=2.0, timeout_s=2.0):
    valves.inlet(False)
    valves.exhaust(True)          # exhaust stays open afterward to avoid trapped pressure
    t0 = time.monotonic()
    while sensor.read_kpa() > settle_kpa:
        if time.monotonic() - t0 > timeout_s:
            raise RuntimeError("release timeout (blocked exhaust or trapped pressure)")
        time.sleep(0.005)
```

**Output** (illustrative log)

```plaintext
t=0.00 s  inlet=ON   p=0.0 kPa
t=0.62 s  fill complete  p=58.3 kPa  (target 60.0, deadband 2.0)
t=0.62 s  hold begins
t=2.12 s  hold complete  p=60.4 kPa
t=2.12 s  release: exhaust open
t=2.46 s  p=1.8 kPa  release complete
```

[Inference] The deadband, timeouts, and ceiling are starting points that depend on valve flow, tubing, and actuator volume. Always keep an independent mechanical pressure limit, because software limits fail when the controller or valve driver fails.

---

### Gripper Integration

- **Palm and mount:** clamp the base on a rigid palm with a defined flat seat. Use a backing plate so the clamp load does not crush chamber walls near the base. Use a standardized robot flange (for example, ISO 9409-1) for the palm.
- **Manifold:** feed fingers from a common manifold when they should move together, or from separate valves for independent control.
- **Contact pads:** add a textured or softer pad on the contact face for friction, and use replaceable skins where abrasion is expected.
- **Fingertip features:** a narrower or harder tip helps pick thin or flat items from a surface.
- **Release assist:** vacuum on the exhaust side or a quick-exhaust valve shortens release time. Without it, the finger returns only by elastic recovery.
- **Hybrid designs:** combine fingers with a suction cup or a rigid support surface to raise payload.
- **Tool center point (TCP) calibration:** the fingertip position changes with pressure and load. Define the TCP at a reference pressure or at the measured contact configuration.

---

### Design Workflow

**Step 1. Define the object set.** Record mass, size range, surface, fragility, and cycle time.

**Step 2. Determine required grip force.** Use the friction relation with a safety factor and measured pad friction.

**Step 3. Choose the variant.** Select slow or fast PneuNet, bidirectional, or a reinforced hybrid based on speed, force, and release needs.

**Step 4. Select material and strain-limiting layer.** Match modulus, tear strength, and bonding approach.

**Step 5. Choose starting geometry.** Set length, chamber count, wall thickness, and slit width from a validated reference design.

**Step 6. Estimate with scaling models, then simulate.** Fit a hyperelastic model and iterate with FEA.

**Step 7. Fabricate and screen prototypes.** Pressure-test, record bend angle and blocked force versus pressure, and find burst pressure.

**Step 8. Test on real objects.** Measure grasp success rate, slip, and damage.

**Step 9. Validate life, environment, and safety.**

```mermaid
flowchart TD
    A["Object set and requirements"] --> B["Required grip force"]
    B --> C["Select variant, material, strain-limiting layer"]
    C --> D["Scaling estimates"]
    D --> E["FEA with hyperelastic model"]
    E --> F["Fabricate and pressure-screen prototypes"]
    F --> G["Measure bend angle, blocked force, burst pressure"]
    G --> H["Test on real objects"]
    H --> I{"Meets requirements?"}
    I -->|"Yes"| J["Cycle life, environment, safety validation"]
    I -->|"No: weak or slow"| K["Adjust chamber height, wall thickness, slit, volume"]
    K --> D
```

---

### Characterization and Testing

| Test | Measures | Notes |
| --- | --- | --- |
| Free-bending test | Tip position or bend angle versus pressure | Camera and markers, record inflation and deflation separately |
| Blocked-force test | Tip force versus pressure with the tip constrained | Load cell at a defined tip position |
| Contact-location force test | Force at the real contact height | More representative of grasping than tip force |
| Stiffness test | Force-deflection under external load at fixed pressure | Shows pressure-dependent stiffening |
| Response-time test | Pressure and angle versus time for step commands | Includes valve and tubing dynamics |
| Burst and leak test | Failure pressure and leak rate | Use a protective shield and a ramp rate that is documented |
| Cycle life test | Angle and force drift, onset of leaks or tears | Run to defined performance loss |
| Grasp success test | Pick success on the object set | Many trials, report a binomial confidence interval |
| Slip and drop test | Holding under real accelerations | Use the actual robot trajectory |
| Environmental test | Temperature, humidity, fluids | Elastomer stiffness shifts with temperature |

**Statistical practice.** Report mean, standard deviation, and sample size across several specimens, because cast actuators vary part to part. Use a lower tolerance bound for force-based design limits. For a grasp success rate with $n$ trials and $s$ successes, use a Wilson or Clopper-Pearson interval instead of a bare percentage.

---

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Remediation |
| --- | --- | --- |
| Finger balloons instead of bending | Weak strain-limiting layer, uneven top layer or walls | Stiffen or reinforce the bottom layer, check wall thickness uniformity |
| Seam leak or delamination | Poor bonding, contaminated surfaces, over-pressure | Clean surfaces, use a thin, uniform bonding layer, re-cure, reduce pressure |
| Burst at low pressure | Voids, thin spots, sharp internal corners | Degas thoroughly, add wall margin and fillets, enforce a pressure ceiling |
| Tear at slit roots or corners | Stress concentration | Round the root of the slit, increase local thickness, use a tear-resistant material |
| Leak at the inlet | Weak tube connection or pull-out | Use a barbed fitting or collar, add strain relief |
| Uneven curl between fingers | Casting variation, uneven supply lines | Standardize process, match fingers, equalize tubing lengths |
| Weak grip | Low blocked force or wrong contact location | Increase chamber height or width, raise pressure within limits, add a pad |
| Slow response | Large internal volume, long tubing, small valve | Reduce volume, shorten tubing, larger valves, use a fast PneuNet design |
| Slow or incomplete release | Elastic recovery only, restrictive exhaust | Add quick exhaust or vacuum assist |
| Drift over cycles | Mullins effect, creep, temperature change | Pre-condition, recalibrate, control temperature |
| Cure problems (tacky silicone) | Cure inhibition, wrong mix ratio | Test mold materials and gloves, weigh components |

---

### Safety, Standards, and Practical Considerations

- **Stored pneumatic energy:** a burst releases stored energy rapidly. Use a regulator and a hardware relief valve, and keep operating pressure well below the measured burst pressure.
- **Burst testing:** perform behind a shield with eye protection, and ramp pressure in a controlled way.
- **Pneumatic system safety:** general safety requirements for pneumatic fluid power systems are given in ISO 4414. [Unverified] Confirm current revision and applicability for your system.
- **Robot safety:** end effectors on industrial robots fall under risk assessment per ISO 10218. For collaborative operation, ISO/TS 15066 addresses contact force and pressure limits. A soft finger lowers contact severity but does not remove the need to assess the arm, payload, speed, and pinch points between fingers.
- **Vacuum degassing:** use a vessel rated for vacuum and inspect it for damage.
- **Chemical handling:** follow the safety data sheets for silicones, release agents, and solvents.
- **Food and medical contact:** select materials with documented compliance for the intended use. [Unverified] Regulatory requirements vary by region.
- **Fluid compatibility:** silicones swell in some oils and solvents. Check compatibility with process fluids and cleaning agents.
- **Noise and exhaust:** exhaust air can be noisy and carry oil mist from the supply. Use mufflers and clean, dry air.

---

### Advantages, Limitations, and Trade-offs

| Advantages | Limitations |
| --- | --- |
| Passive adaptation to object shape and position error | Low payload and fingertip force relative to size |
| Single pressure line drives a curling finger | Nonlinear, hysteretic response |
| Low pressure, modest stored energy | Limited positional precision |
| Gentle, distributed contact | Durability limits (tear, fatigue, seam failure) |
| Low-cost materials and molds | Slower than rigid electric grippers unless volume is minimized |
| Easy to customize geometry per application | Needs air supply, valves, and leak management |
| Washable, food-compatible materials available | Part-to-part variation from manual casting |

---

### Application Domains

- **Food and produce handling:** gentle, conformal grasping of variable items
- **Logistics and packaging:** mixed items and irregular packages
- **Agriculture:** bruise-sensitive harvesting
- **Laboratory automation:** vials, tubes, and fragile glassware
- **Wearable and assistive devices:** soft rehabilitation gloves and exosuit components
- **Research platforms:** soft crawling and gripping robots, teaching kits

---

**Conclusion**

Pneumatic network soft actuators turn a single pressure input into object-adaptive bending by combining expandable chambers on one side with an inextensible layer on the other. Their performance is set by geometry (chamber height and width, wall thickness, slit width, chamber count) and by hyperelastic, hysteretic elastomer behavior, so success depends on separating free bend angle from blocked force, fitting material models from real test data, and verifying behavior by prototype. Reliable gripper use also requires designing the pneumatic supply for adequate fill and release speed, enforcing pressure limits in hardware and software, and validating burst margin, fatigue life, and safety on representative workpieces. The result is a gentle, adaptable, low-cost finger that trades payload and precision for tolerance and compliance.

**Related Topics**

- Fiber-reinforced and bellows-type soft actuators
- Fast PneuNet chamber optimization and volume reduction
- Hyperelastic material characterization (Yeoh and Ogden fitting)
- Finite element modeling of soft actuators with self-contact
- Embedded stretchable sensing for soft fingers
- Pneumatic valve selection, manifold design, and pressure control loops
- Vacuum-driven and origami soft actuators
- Soft gripper cycle life, fatigue, and burst testing
- Variable-stiffness soft fingers using jamming
- Learning-based control of soft pneumatic actuators