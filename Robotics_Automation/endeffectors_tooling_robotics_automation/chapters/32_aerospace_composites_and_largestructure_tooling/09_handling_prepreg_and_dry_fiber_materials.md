## Handling Prepreg and Dry Fiber Materials


### Overview

Composite manufacturing begins with a flat, flexible, often tacky or fragile reinforcement material that must be cut, picked, transported, positioned, and released without altering its fiber architecture. **Handling end-effectors** are the robotic tools that perform these operations. They are the interface between the automated cell and the material, and their design strongly affects ply placement accuracy, fiber orientation, wrinkle formation, contamination, and scrap.

Terminology:

- **Prepreg:** reinforcement fibers (carbon, glass, aramid) pre-impregnated with a partially cured thermoset resin (typically epoxy, BMI, or phenolic) or a thermoplastic matrix. Thermoset prepregs are tacky and have limited out-time.
- **Dry fiber:** reinforcement without matrix. Forms include woven fabric, non-crimp fabric (NCF), unidirectional (UD) tape, braided sleeves, and tow. Dry preforms are later infused with resin (RTM, VARTM, resin film infusion).
- **Binder (tackifier):** a small amount of thermoplastic or thermoset powder or web on dry fabric that holds plies together after heating and compaction in a preform.
- **Ply / blank / kit:** a cut piece of material, and the set of plies required for one part.
- **Out-time (out-life):** cumulative time a thermoset prepreg may spend at room temperature before its resin advances too far. Limits are set by the material specification.
- **Tack:** the surface adhesion of prepreg, which governs ply-to-ply and ply-to-tool adhesion.
- **Drape:** the ability of a ply to conform to a doubly curved surface through in-plane shear.
- **Pick-and-place:** automated transfer of cut plies from a cutting table to a layup tool.
- **Backing paper / film:** release layers protecting prepreg surfaces, removed before layup.

**Key Points**

- Handling is a contact problem on a deformable, non-rigid, often sticky workpiece. The gripper must develop enough holding force to lift the ply, yet release it cleanly and avoid shifting fibers.
- Prepreg and dry fiber need different gripping physics. Tacky prepreg tends to adhere to the gripper, while porous dry fabric leaks air and resists vacuum.
- Cleanliness is a quality requirement. Silicone, release agents, skin oils, and particulates can cause bond failures or porosity.
- The resin system has a limited out-time and a storage temperature range, so handling operations are part of the clock.
- All numeric values in this reference (forces, pressures, temperatures, times) are representative. Material suppliers and OEM process specifications govern actual limits.

---

### Material Characteristics That Drive Gripper Design

#### Material Forms

| Form | Description | Handling Characteristics |
| --- | --- | --- |
| Thermoset UD prepreg tape | Parallel fibers with partially cured resin | Tacky, anisotropic, fibers separate easily across the width |
| Thermoset woven prepreg | Fabric (plain, twill, satin) with resin | Tacky, drapes well, edges fray when cut |
| Thermoplastic UD tape / organosheet | Fibers in PEEK, PPS, PA, etc. | Stiff at room temperature, not tacky, needs heating to consolidate |
| Dry woven fabric | Interlaced yarns without resin | Porous, shears readily, fraying at edges |
| Non-crimp fabric (NCF) | Layers of straight tows stitched together | Fewer crimps, stitching holds layers, porous |
| Dry UD tape with binder | Tows with light binder | Semi-stable, becomes tacky when heated |
| Braided and knitted preforms | Tubular or shaped textiles | Strongly shape-dependent, easily distorted |
| Core and inserts | Foam, honeycomb, metallic fittings | Rigid, handled with conventional grippers |

#### Properties Relevant to Gripping

| Property | Effect on Handling |
| --- | --- |
| Tack (prepreg) | Bonds to gripper surface, so release must overcome adhesion |
| Air permeability (dry fabric) | Leaks vacuum, so required airflow is much higher than for sealed surfaces |
| Bending stiffness (low) | Plies droop, fold, or wrinkle when held at a few points |
| In-plane shear stiffness (low) | Fibers rotate relative to each other if the gripper constrains edges unevenly |
| Surface energy and roughness | Influences suction cup sealing and adhesion |
| Temperature sensitivity | Tack and viscosity change with temperature, so heated grippers can help or harm |
| Fiber fragility | Carbon tows break or fuzz under pins or abrasive contact |
| Electrostatic charge | Dry fibers and polymer films can attract dust or cling to surfaces |

#### Out-Time and Environmental Control

Resin cure advances with time and temperature. A common engineering approximation uses an Arrhenius relation for the reaction rate constant:

$$k=A\,e^{-E_a/(RT)}$$

where $E_a$ is the activation energy, $R$ the gas constant, and $T$ absolute temperature. A frequently quoted approximation is that reaction rate roughly doubles for every 10 °C rise [Inference: rule of thumb that depends on the resin system].

The **equivalent out-time** at a reference temperature can be tracked as:

$$t_{eq}=\sum_i t_i\,e^{\frac{E_a}{R}\left(\frac{1}{T_{ref}}-\frac{1}{T_i}\right)}$$

**Example**

A prepreg is stored at −18 °C and removed from the freezer. A ply spends 30 min at 20 °C on a cutting table and 90 min at 24 °C in a layup cell. With a representative $E_a/R\approx7000$ K and $T_{ref}=293.15$ K:

- At 24 °C ($T=297.15$ K): factor $=e^{7000(1/293.15-1/297.15)}=e^{7000\times4.592\times10^{-5}}\approx e^{0.321}\approx1.38$
- Equivalent time $=30\times1+90\times1.38\approx154$ min at 20 °C

**Output**

| Segment | Actual Time | Temperature | Rate Factor | Equivalent Time at 20 °C |
| --- | --- | --- | --- | --- |
| Cutting table | 30 min | 20 °C | 1.00 | 30 min |
| Layup cell | 90 min | 24 °C | about 1.38 | about 124 min |
| Total | 120 min |  |  | about 154 min |

The accumulated out-time is tracked per roll or kit and compared against the material specification. [Inference: the activation energy is illustrative. Real programs use supplier-provided out-time limits, normally with simple cumulative rules rather than a kinetic model.]

---

### Handling Challenges

| Challenge | Cause | Consequence |
| --- | --- | --- |
| Wrinkling and folding | Low bending stiffness, uneven hold | Layup defects, scrap |
| Fiber distortion | Shear or tension from gripper constraint | Fiber angle error, reduced properties |
| Edge fraying | Cutting and handling | Loose fibers, contamination |
| Sticking to gripper | Resin tack | Failed release, ply displacement |
| Backing paper removal | Adhesion between paper and prepreg | Tears, folds, residue |
| Air entrapment | Ply laid onto ply or tool without progressive contact | Porosity, voids |
| Contamination | Silicone, oils, dust, FOD | Bond failure, porosity |
| Placement error | Gripper compliance, ply shift during transfer | Gap/overlap, misorientation |
| Variable ply geometry | Nested cut shapes, different sizes | Need for adaptive gripping |
| Electrostatic effects | Dry fiber and polymer films | Dust attraction, unpredictable release |
| Out-time exhaustion | Slow cell cycle | Scrap or reduced shelf-life |
| Personnel safety | Resin sensitizers, carbon dust | Skin and respiratory hazards, so enclosure and PPE needed |

---

### Gripping Technologies

#### Overview Table

| Technology | Mechanism | Suited To | Limitations |
| --- | --- | --- | --- |
| Vacuum (suction) | Pressure differential across the ply | Prepreg, impermeable films, sealed plies | Leakage through dry fabric, needs flow capacity |
| High-flow vacuum | Large volumetric flow through porous material | Dry fabric, NCF, braids | High energy use, noise, ply may pull into gripper |
| Needle gripper | Hooked or angled needles pierce the surface | Dry fabrics, NCF, some prepreg | Fiber damage, not suited to some prepreg or UD tape |
| Bernoulli (non-contact) | Airflow reduces pressure under a surface | Delicate dry fiber, films | Limited holding force, high air consumption |
| Electroadhesion (electrostatic) | Charged electrodes induce attraction | Thin, dielectric materials | Sensitive to humidity and material; holding force varies |
| Cryogenic gripper | Local freezing of moisture or resin to a chilled surface | Prepreg, wet materials | Condensation, energy, thermal management [Inference: availability varies] |
| Adhesive / gecko-inspired | Dry adhesive microstructures | Smooth surfaces | Contamination sensitivity, wear |
| Mechanical clamp/pinch | Edge clamping with jaws | Rigid thermoplastic organosheet, preforms with stiffness | Edge distortion, requires accessible edge |
| Tacky-roller / adhesive tape pickup | Roller with lightly adhesive surface | Specialized applications | Residue, wear |
| Ice/frozen-moisture gripper (dry fiber) | Freezes water film between ply and tool | Dry fiber with a dampening step | Added process steps [Inference: niche] |
| Soft/adaptive fingers | Compliant fingers with embedded suction | Variable shapes, 3D preforms | Complexity, cost |
| Magnetic | Magnets with ferromagnetic backing | Limited use | Not applicable to most fibers |

#### Vacuum Gripping Theory

The theoretical holding force of a sealed suction area $A$ at pressure difference $\Delta P$ is:

$$F=\Delta P\cdot A$$

For a design safety factor $S_f$ and a lifted ply of mass $m$ with acceleration $a$ (including gravity), the required gripper area satisfies:

$$\Delta P\,A\ge S_f\,m\,(g+a)$$

With a **porous** ply, airflow through the material determines the effective pressure drop. Using Darcy's law for flow through a porous layer of thickness $h$ and permeability $K$ with fluid viscosity $\mu$:

$$Q=\frac{K\,A\,\Delta P}{\mu\,h}$$

The vacuum system must supply at least $Q$ per unit gripper area to hold the target $\Delta P$, which explains why dry fabric needs high-flow generators rather than small ejectors designed for sealed parts.

**Example**

A 1.2 m × 0.6 m dry NCF blank has an areal weight of 600 g/m² and is lifted with a vacuum plate covering 70% of the area. Maximum acceleration is $a=3$ m/s², and safety factor $S_f=3$.

- Mass: $m=0.6\times(1.2\times0.6)=0.432$ kg
- Required force: $3\times0.432\times(9.81+3)\approx16.6$ N
- Active area: $A=0.7\times0.72=0.504$ m²
- Required pressure difference: $\Delta P=16.6/0.504\approx33$ Pa

A pressure difference of 33 Pa is far below what a vacuum system normally provides, so holding force is not the limiting factor. The limiting factor is whether the porous blank can sustain even that low pressure difference given airflow, and whether the pressure is distributed evenly enough to prevent edge curl.

**Output**

| Parameter | Value |
| --- | --- |
| Blank mass | 0.43 kg |
| Required holding force (with safety factor) | about 16.6 N |
| Required average pressure difference | about 33 Pa |
| Governing constraint | Airflow capacity and pressure distribution, not force |

This illustrates why the design focus for dry fabric is **flow-rate and zoning**, not peak vacuum level. [Inference: real systems also account for peel loads at edges, which can exceed the simple distributed estimate.]

#### Zoned Vacuum

A large gripper divides its surface into independently valved **zones**. Zones outside the ply footprint are closed to avoid losing vacuum. This enables handling of plies of different shapes with one tool and supports **progressive release** (zones release in a controlled sequence from one edge to prevent trapping air and to let the ply conform).

```mermaid
flowchart TD
    A["Ply geometry from nesting file"] --> B["Compute footprint on gripper grid"]
    B --> C["Open zones under ply, close others"]
    C --> D["Lower gripper, contact ply"]
    D --> E["Apply vacuum; verify per-zone pressure"]
    E --> F{"Pressure OK in all active zones?"}
    F -->|"No"| G["Re-seat gripper or reject ply"]
    F -->|"Yes"| H["Lift and transfer"]
    H --> I["Position over tool"]
    I --> J["Controlled placement: progressive zone release"]
    J --> K["Compaction roller or vacuum debulk pass"]
    K --> L["Verify placement with vision"]
```

#### Needle Grippers

Needle grippers push angled needles into a dry fabric so that fibers catch against the needle shaft. Key design parameters:

- **Needle protrusion:** typically a fraction of the fabric thickness, adjusted to avoid piercing through to the tool surface.
- **Needle angle:** inclined (commonly toward the center of the ply) to lock fibers in tension. Opposed angles on opposite sides increase holding.
- **Needle diameter and spacing:** fine needles reduce fiber damage. Spacing is chosen according to the fabric weave pitch.
- **Release:** needles retract, optionally with a compressed-air puff to push the ply off.
- **Fiber damage:** needle gripping damages fibers locally. It is generally accepted only where the affected zone is within trim areas or the resulting property loss is shown acceptable [Inference: depends on the material and the structural requirement].
- Not generally used for tacky prepreg, because resin would foul the needles.

#### Bernoulli and Electroadhesion

- **Bernoulli grippers** create a low-pressure region by radial airflow between the gripper face and the ply. They hold with a thin air gap, so there is no contact, but holding force is small and the ply can slide laterally.
- **Electroadhesive grippers** use interdigitated electrodes covered by a dielectric. Holding force depends on the electrode geometry, voltage, material permittivity, and humidity. They offer low air consumption and gentle contact but can leave residual charge that attracts dust [Inference: performance varies significantly by material and environment].

---

### Prepreg-Specific Handling

#### Backing Paper and Film Management

Prepreg is supplied with a backing paper (and sometimes a cover film) on one or both faces. Automated lines handle:

1. **Cutting through the prepreg only** (kiss cut) or through backing as well, depending on the cutting strategy.
2. **Backing removal** by peeling at a controlled angle and speed, often with a blade-assisted edge starter or an adhesive "peel tab".
3. **Backing disposal** in a waste bin with FOD control.

Peel force depends on tack, temperature, and peel angle. For a thin flexible film, peel energy balance gives:

$$\frac{F}{b}=G\,\frac{1}{1-\cos\theta_p}$$

where $F/b$ is force per unit width, $G$ the adhesive fracture energy per unit area, and $\theta_p$ the peel angle (a standard relation for an inextensible peel arm). At $\theta_p=90^{\circ}$, $F/b=G$. At $180^{\circ}$, $F/b=G/2$. A lower peel angle needs more force for the same $G$. Machines use a roller or blade to maintain a consistent angle.

**Example**

For $G=40$ J/m² (illustrative) and a 300 mm wide tape:

- 90° peel: $F=40\times0.3=12$ N
- 180° peel: $F=40\times0.3/2=6$ N

**Output**

| Peel Angle | Force for 300 mm Width |
| --- | --- |
| 90° | about 12 N |
| 180° | about 6 N |

[Inference: the value of $G$ depends on resin, temperature, and peel rate, and real peeling is not purely elastic.]

#### Controlling Tack

Tack can be tuned by **temperature**:

- **Warming** increases tack and drape, which helps a ply adhere to a tool.
- **Cooling** reduces tack and makes the ply stiffer and easier to release from a gripper.
- Therefore, grippers may be kept slightly cool, while the layup surface may be slightly warmed [Inference: process window depends on the resin and is validated per material].

#### Release Strategies for Tacky Plies

| Strategy | Description |
| --- | --- |
| Positive air blow-off | Short pressurized air pulse when vacuum is released |
| Low-surface-energy gripper face | Non-stick coating (PTFE-like) or textured surface to limit contact area |
| Pin or brush contact | Reduced contact area with the ply |
| Sequential edge release | Peel the ply from the gripper starting at one edge |
| Controlled placement onto tool | Press ply onto tool with a roller before the gripper lifts |
| Cooling | Reduces tack on gripper side |

All materials in contact with prepreg should be compatible with the resin system and **free of silicone and release agents that migrate**. Materials are normally qualified through a contamination or surface-energy test.

#### Thermoplastic Prepreg and Organosheet

- Handling at room temperature is easier (stiff, non-tacky), but forming requires heating above melt or glass transition.
- A **transfer gripper** moves heated blanks from an oven to a press. Constraints: limited transfer time before cooling, gripping of hot material, and clamping to control fiber slippage and wrinkling during forming.
- Grippers for hot organosheet use mechanical clamps with thermally resistant pads, needle grippers, or vacuum with temperature-resistant seals.
- Local pre-heating and infrared heating are common. Temperature depends on the polymer matrix.

---

### Dry Fiber-Specific Handling

#### Challenges Specific to Dry Textiles

- **Shear distortion:** a woven fabric can shear easily with little force. If the gripper constrains the edges, the interior can still rotate, changing fiber angles.
- **Fraying and yarn pull-out:** cut edges are unstable. Ultrasonic cutting, heated blade cutting, or laser cutting can lightly fuse edges (if the fiber type permits) to stabilize them.
- **Porosity:** vacuum leaks, so high-flow or needle gripping is needed. Alternatively, a **sealing film** or a **vacuum plate with fine pores** is used.
- **Binder-activated handling:** if the fabric includes a thermoplastic binder, local heating of the fabric before placement allows ply-to-ply tacking, creating a stable preform.
- **Preform stack handling:** a pre-compacted stack of several plies is handled as a unit, reducing handling steps, but with higher stiffness and different drape.

#### Shear Locking and Draping

When a woven ply is draped on a doubly curved tool, deformation occurs by trellis shear until the **locking angle** $\gamma_L$ is reached, beyond which wrinkles form. For a woven fabric, the shear angle $\gamma$ is the change in angle between warp and weft yarns:

$$\gamma=\frac{\pi}{2}-\phi_{current}$$

where $\phi_{current}$ is the current angle between the yarns (initially $\pi/2$). Fiber volume fraction rises with shear because the fabric area decreases:

$$\frac{A}{A_0}=\cos\gamma\quad\Rightarrow\quad V_f=\frac{V_{f0}}{\cos\gamma}$$

[Inference: the area relation assumes constant yarn width and spacing under pure trellis shear. It breaks down near locking, when yarns compact laterally.]

**Example**

A fabric with an initial $V_{f0}=0.50$ is sheared by $\gamma=35^{\circ}$ in a corner region:

- $\cos35^{\circ}=0.819$
- $V_f\approx0.50/0.819\approx0.61$

**Output**

| Shear Angle | Area Ratio | Local $V_f$ (starting at 0.50) |
| --- | --- | --- |
| 0° | 1.00 | 0.50 |
| 20° | 0.94 | 0.53 |
| 35° | 0.82 | 0.61 |
| 45° | 0.71 | 0.71 (typically beyond locking) |

Shear angles near the locking angle (often 40° to 60° for common weaves, depending on construction) are associated with wrinkling. Gripper-assisted draping strategies include **sequential edge clamping**, **tension control with a blank holder**, and **stepwise vacuum release** from the center outward so the ply can shear naturally.

#### Edge Stabilization and Trim Allowance

- **Binder spots or lines** applied at cutting stabilize edges.
- **Ultrasonic knife cutting** reduces fraying relative to scissors-type or rotary cutting for some materials.
- **Trim allowance** is built into preform blanks so gripper contact zones and edge defects lie within the area removed after molding.

---

### End-Effector Architecture

A handling end-effector typically contains these subsystems:

| Subsystem | Function | Typical Implementation |
| --- | --- | --- |
| Mechanical interface | Robot attachment and tool change | ISO 9409-1 flange, quick-change coupler |
| Gripping surface | Contacts and holds the ply | Zoned vacuum plate, needle array, Bernoulli pads, clamps |
| Pneumatic/vacuum supply | Creates holding force | Ejectors, blowers, regenerative or side-channel vacuum pumps |
| Valve manifold | Zone control | Solenoid valves with per-zone pressure sensors |
| Sensing | Verifies pick, ply presence, and release | Vacuum pressure sensors, optical or capacitive presence sensors, vision |
| Compliance | Handles height variation | Spring-loaded pads, bellows cups |
| Structure | Provides stiffness with low mass | Carbon-fiber or aluminum frame, honeycomb plate |
| Heating/cooling | Tack control | Embedded heater or chilled plate, with temperature sensor |
| Safety | Protects ply and personnel | Vacuum reserve, check valves, e-stop interlocks |
| Cleanliness features | Avoid contamination | Sealed enclosures, stainless or anodized surfaces, silicone-free components |

(svg_diagram) The following figure shows a zoned vacuum pick-and-place end-effector with a ply on the plate and a vacuum manifold.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" aria-label="Zoned vacuum ply-handling end-effector (svg_diagram)">
<title>Zoned Vacuum Ply-Handling End-Effector (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#f7f7f7" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Zoned Vacuum Ply-Handling End-Effector (svg_diagram)</text>
<rect x="330" y="50" width="140" height="30" fill="#d9e2ec" stroke="#333333" />
<rect x="380" y="80" width="40" height="30" fill="#bbbbbb" stroke="#333333" />
<rect x="150" y="110" width="500" height="26" fill="#9aa5b1" stroke="#333333" />
<rect x="150" y="136" width="100" height="30" fill="#4aa3df" stroke="#333333" />
<rect x="250" y="136" width="100" height="30" fill="#4aa3df" stroke="#333333" />
<rect x="350" y="136" width="100" height="30" fill="#4aa3df" stroke="#333333" />
<rect x="450" y="136" width="100" height="30" fill="#e6e6e6" stroke="#333333" />
<rect x="550" y="136" width="100" height="30" fill="#e6e6e6" stroke="#333333" />
<rect x="150" y="170" width="400" height="8" fill="#f0c674" stroke="#333333" />
<rect x="100" y="300" width="600" height="20" fill="#c8d6a8" stroke="#333333" />
<line x1="200" y1="82" x2="200" y2="108" stroke="#222222" stroke-width="2" marker-end="url(#a1)" />
<line x1="300" y1="82" x2="300" y2="108" stroke="#222222" stroke-width="2" marker-end="url(#a1)" />
<line x1="400" y1="82" x2="400" y2="108" stroke="#222222" stroke-width="2" marker-end="url(#a1)" />
<line x1="400" y1="182" x2="400" y2="296" stroke="#222222" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#a1)" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="480" y="68">Robot flange + quick-change</text>
<text x="430" y="100">Vacuum manifold</text>
<text x="160" y="127">Gripper plate with per-zone valves</text>
<text x="165" y="156">Zone 1</text>
<text x="265" y="156">Zone 2</text>
<text x="365" y="156">Zone 3</text>
<text x="465" y="156">Zone 4 (closed)</text>
<text x="565" y="156">Zone 5 (closed)</text>
<text x="165" y="196">Prepreg or dry fiber ply (active zones 1-3)</text>
<text x="105" y="338">Layup tool or cutting table</text>
<text x="415" y="250">Place</text>
<text x="210" y="106" text-anchor="middle" font-size="10">V1</text>
<text x="310" y="106" text-anchor="middle" font-size="10">V2</text>
<text x="410" y="106" text-anchor="middle" font-size="10">V3</text>
</g>
</svg>

---

### Gripper Selection

```mermaid
flowchart TD
    S["Start: material and process"] --> M{"Matrix present?"}
    M -->|"Thermoset prepreg, tacky"| P{"Backing paper on pick side?"}
    M -->|"Thermoplastic organosheet"| T["Mechanical clamps, needle or heat-resistant vacuum"]
    M -->|"Dry fiber"| D{"Fabric porous?"}
    P -->|"Yes"| P1["Vacuum pickup of backed ply, then peel station"]
    P -->|"No"| P2["Low-contact vacuum plate with cool surface and air blow-off"]
    D -->|"Highly porous"| D1{"Fiber damage acceptable in trim area?"}
    D -->|"Sealed or filmed"| D3["Standard zoned vacuum"]
    D1 -->|"Yes"| D2["Needle gripper"]
    D1 -->|"No"| D4["High-flow vacuum or Bernoulli with edge restraint"]
    P1 --> Z["Choose zoning, compliance, and release method"]
    P2 --> Z
    D2 --> Z
    D3 --> Z
    D4 --> Z
    T --> Z
```

---

### Cutting, Kitting, and Nesting Interface

Handling is closely tied to upstream cutting:

- **Cutting methods:** ultrasonic knife (common for prepreg and dry fabric), rotary or reciprocating blades, laser (for dry carbon and some thermoplastic tapes, with heat-affected-zone limits), and waterjet (limited use for dry materials).
- **Nesting:** plies are arranged on the material width to minimize waste. The nesting file provides ply outline, fiber direction, and identifiers.
- **Labeling:** each ply is marked (ink-jet, label, or digital record) for traceability and correct sequence.
- **Kitting:** plies for one part are grouped in sequence, with out-time tracking at the kit level.
- **Cut-and-place interface:** a vision system finds the ply on the table, compensating for any shift or nesting offsets. The cut file's coordinates, ply boundary, and fiber angle drive both the pick position and the placement.

**Vision-Guided Pick**

The camera finds the ply centroid $(x_c,y_c)$ and orientation $\psi$ from a binary mask. The gripper pose is:

$$T_{pick}={}^{W}T_{C}\begin{bmatrix}R_z(\psi) & \begin{matrix}x_c\\ y_c\\ z_{table}\end{matrix}\\ \mathbf{0}^T & 1\end{bmatrix}$$

where ${}^{W}T_{C}$ is the camera-to-world calibration. For plies with tacky backing, contrast is obtained with backlighting or colored backgrounds.

---

### Placement and Compaction

#### Placement Accuracy

Ply placement accuracy requirements depend on the part. Representative values are on the order of ±1 mm for ply boundaries on structural parts, with tighter fiber-angle tolerances of a few degrees or less [Inference: program-specific]. Error contributions:

| Source | Description | Mitigation |
| --- | --- | --- |
| Pick offset | Ply is held with offset or rotation | Vision correction, pick verification |
| Ply slip | Ply shifts in the gripper during transfer | Moderate acceleration, zoned vacuum, edge stops |
| Robot error | Absolute accuracy of the robot | Calibration, tool-mounted metrology |
| Tool error | Tool location error in cell | Fiducials on tool, vision-based registration |
| Release disturbance | Ply moves as vacuum is released | Controlled release, tacky surface |
| Thermal growth | Tool or ply expansion | Temperature control, compensation |

#### Placement Strategy

Placing a ply on a curved tool without trapping air or wrinkling requires **progressive contact**. The gripper contact line moves in a controlled direction and the ply is smoothed as it contacts the tool. For flexible plies on a convex tool, begin at the apex and extend outward. For concave tools, place the edges first or use a vacuum-bag debulk to pull the ply down [Inference: sequence is geometry-dependent and validated by trial].

**Compaction** devices:

- **Compaction roller** (compliant, often silicone-free polymer): follows the gripper to press the ply down. Pressure: low enough to avoid fiber distortion.
- **Pressure foot or segmented compaction:** multiple independent contact points following the surface.
- **Vacuum debulk:** a bag and vacuum to compact a stack of plies (every few plies for thick laminates).
- **Heating:** a lamp or hot-air before the roller to raise tack.

Compaction force $F_c$ and roller width $w$ give a nominal line load:

$$q=\frac{F_c}{w}$$

**Example**

A 100 N compaction force over a 150 mm wide roller gives $q=0.667$ N/mm. A larger roller contact length reduces local pressure, which is helpful for dry fibers.

#### Verification

- **Vision** (camera, laser line) checks ply boundary and fiber orientation, compared with the digital model.
- **Laser projection** on the tool shows ply boundaries for manual placement and verification.
- **Foreign-object detection** by camera or inspection before the next ply.
- **Digital record** per ply (time, temperature, operator or robot ID) is stored for traceability.

---

### Control and Software

#### Sequence of Operations

1. Receive the work order and ply list from the kitting system.
2. Verify material lot, out-time, and storage conditions.
3. Move to pick position using vision correction.
4. Engage the relevant zones and verify vacuum pressure in each active zone.
5. Lift, transfer at limited acceleration profile.
6. Position above the tool with a registration step (vision or tracker).
7. Place with progressive contact and release.
8. Compact and verify.
9. Update the digital record.

#### Pick Verification Logic (Illustrative)

```python
from dataclasses import dataclass

@dataclass
class Zone:
    zid: int
    active: bool
    pressure_pa: float          # measured gauge pressure, negative = vacuum
    target_pa: float = -8000.0  # representative set point
    tol: float = 0.30           # 30% tolerance

def verify_pick(zones, min_good_fraction=0.9):
    """Return (ok, failed_zones). Only active zones are evaluated."""
    active = [z for z in zones if z.active]
    if not active:
        return False, []
    failed = [z.zid for z in active
              if z.pressure_pa > z.target_pa * (1 - z.tol)]   # not enough vacuum
    good_fraction = 1 - len(failed) / len(active)
    return good_fraction >= min_good_fraction, failed

def select_zones(ply_mask_cells, grid_cells, margin=1):
    """
    ply_mask_cells: set of (i, j) gripper-grid cells covered by the ply
    Returns dict {(i, j): True/False} indicating which cells to activate.
    Cells at the border are deactivated by `margin` to avoid leakage past the edge.
    """
    def interior(cell):
        i, j = cell
        for di in range(-margin, margin + 1):
            for dj in range(-margin, margin + 1):
                if (i + di, j + dj) not in ply_mask_cells:
                    return False
        return True
    return {c: (c in ply_mask_cells and interior(c)) for c in grid_cells}

# Example: 3x6 grid, ply covers columns 0-3 fully
grid = [(i, j) for i in range(3) for j in range(6)]
ply = {(i, j) for i in range(3) for j in range(4)}
act = select_zones(ply, grid, margin=0)
print("Active cells:", sum(act.values()), "of", len(grid))

zones = [Zone(1, True, -8200), Zone(2, True, -7900), Zone(3, True, -2000), Zone(4, False, 0)]
ok, failed = verify_pick(zones, min_good_fraction=0.9)
print("Pick OK:", ok, " failed zones:", failed)
```

**Output**

```plaintext
Active cells: 12 of 18
Pick OK: False  failed zones: [3]
```

In this example, zone 3 reads only −2000 Pa, well short of the target. One of three active zones (67%) has failed the verification, so the fraction of good zones (0.67) is below the 0.9 threshold and the pick is rejected, triggering a re-grip or a reject. Set points, tolerances, and thresholds are material-specific and validated experimentally.

---

### Material Compatibility and Contamination Control

| Item | Guidance |
| --- | --- |
| Silicone | Avoid silicone-based lubricants, seals, tapes, and release agents near prepreg, because silicone contamination can cause bonding and paint adhesion defects |
| Lubricants | Use approved, non-migrating lubricants only on parts outside the material contact path |
| Gripper surfaces | Use materials qualified for the resin system. Verify by contact test and surface-energy or wedge-peel checks |
| Gloves and PPE | Lint-free, powder-free, and compatible with resin |
| Air supply | Filtered, dry, and oil-free compressed air (verify per ISO 8573-1 class required by the program) |
| Particulates | Filtered air handling and clean-room practices appropriate to the part class |
| Humidity | Moisture can affect prepreg and dry fiber binder. Maintain within specified range |
| Cleaning | Wipe-down with approved solvents. Check for solvent compatibility with gripper polymers |

Carbon fiber dust is electrically conductive and can cause shorts in electrical equipment, so enclosures are sealed or filtered and cleaned on a schedule.

---

### Safety and Health

- **Skin and respiratory sensitization:** uncured epoxy and amines can cause sensitization. Use gloves, enclosures, local exhaust ventilation, and workplace exposure controls.
- **Fiber dust:** carbon and glass fiber fragments cause skin irritation and are a respiratory concern. Use extraction and PPE as required.
- **Electrical hazard:** conductive carbon fibers in electrical cabinets.
- **Vacuum and compressed air:** pressure relief, hose restraint, and noise control for high-flow blowers.
- **Robot safety:** per ISO 10218-1/-2, with guarding or approved collaborative-operation measures.
- **Cold storage and thawing:** freezer handling hazards and controlled thaw to avoid condensation on the prepreg. Thaw sealed to reach room temperature before opening.
- **Cryogenic or heated grippers:** touch hazards and thermal insulation.
- **Waste:** disposal of expired prepreg and backing paper in accordance with local regulations.

---

### Standards and References

| Topic | Reference | Relevance |
| --- | --- | --- |
| Robot safety | ISO 10218-1/-2, ISO/TS 15066 | Industrial and collaborative robot requirements |
| Robot flange | ISO 9409-1 | Mechanical interface |
| Compressed air quality | ISO 8573-1 | Air purity classes |
| Prepreg testing (tack, flow, volatile content, resin content) | ASTM D3530 (resin content and volatile), ASTM D3529 (resin content), SACMA/ISO equivalents | Material characterization [Inference: verify current standard numbers and scope] |
| Composite terminology | ASTM D3878 | Standard terminology |
| Fabric properties (drape, shear) | Picture-frame and bias-extension tests, ASTM D3039 for tensile of laminates | Characterization of draping behavior |
| Aerospace quality | AS9100 | Quality management |
| Material and process control | OEM specifications (for example, supplier process specs) | Governing acceptance |
| Machinery safety | ISO 12100, ISO 13849-1 | Risk assessment and safety-related control |

Verify current revisions. OEM and material supplier documents generally take precedence for production use.

---

### Worked Example: Designing a Gripper for NCF Blanks

**Example**

Requirements:

- Material: biaxial NCF, ±45°, 400 g/m² areal weight
- Blank size up to 1.5 m × 1.0 m, shapes vary
- Process: transfer from cutting table to a 3D preform tool, max acceleration 2 m/s²
- No fiber damage allowed in the finished part area, but needle contact in a 20 mm trim border is acceptable
- Cycle time: under 60 s per ply

Design reasoning:

1. **Mass:** $m=0.4\times1.5\times1.0=0.6$ kg
2. **Required force:** with $S_f=3$: $F\ge3\times0.6\times(9.81+2)\approx21.3$ N
3. **Gripping approach:** since needle contact is permitted only in the trim border, use a **hybrid** gripper: a perimeter of needle pads (in the 20 mm border) for positive in-plane constraint, and a central zoned high-flow vacuum plate to support the blank and prevent sag.
4. **Zoning:** a 5 × 7 grid of 300 mm × 215 mm zones lets the controller activate zones under the blank and keep exposed zones closed.
5. **Release:** retract needles first, then release the vacuum zones progressively from the center outward while a compaction roller follows.
6. **Verification:** per-zone vacuum sensing, vision verification of blank outline after pick, and a final check of ply edge location after placement.

**Output**

| Design Parameter | Value / Decision |
| --- | --- |
| Blank mass | 0.6 kg |
| Required total holding force | about 21 N (with safety factor 3) |
| Gripper type | Hybrid: perimeter needles in trim zone plus zoned high-flow vacuum |
| Zone grid | 5 × 7 (35 zones) |
| Release sequence | Needles retract, then center-out vacuum release with roller following |
| Governing risk | Edge peel and airflow distribution rather than total force |

[Inference: needle count and protrusion, vacuum flow rates, and compaction force require experimental tuning on the actual material and tool.]

---

### Troubleshooting

| Symptom | Likely Causes | Typical Remedy |
| --- | --- | --- |
| Ply wrinkles on placement | Entrapped air, tool geometry, sudden release | Progressive release, roller following gripper, reduce placement speed |
| Fiber angle error after placement | Shear during pick, ply slip | Add edge constraint, lower acceleration, increase zoning, vision correction |
| Ply sticks to gripper | High tack, warm gripper, large contact area | Cool gripper surface, use low-surface-energy coating, air blow-off |
| Dry ply droops at edges | Low bending stiffness, insufficient zone coverage | Extend gripper footprint, add edge zones, use frame or stiffener |
| Vacuum drops during lift | Porous material, edge leakage, partially covered zones | Increase flow capacity, disable uncovered zones, use filmed or sealed border |
| Needle marks or broken fibers | Excess protrusion, wrong angle, wrong fabric | Adjust needle depth and angle, restrict to trim region |
| Backing paper tears | Peel angle too low, cold prepreg, excessive speed | Control peel angle and speed, allow material to reach working temperature |
| Contamination on laminate | Gripper material migration, silicone, oil in air supply | Replace materials, add filtration, perform contamination test |
| Static cling | Dry fiber and polymer film charging | Ionizer, grounding, humidity control |
| Position drift across a shift | Thermal, vision calibration drift | Periodic recalibration and fiducial check |
| Inconsistent release | Variable tack or humidity | Control cell temperature and humidity, tune blow-off |
| Scrap due to expired material | Out-time exceeded | Improve kit scheduling, track out-time digitally, use smaller kits |

---

### Emerging Developments

- **Adaptive and soft grippers** with many small independently controlled contacts, giving flexible handling of varied ply shapes [Inference: maturity varies].
- **Vision and machine-learning guided placement**, using in-line inspection to correct each ply.
- **Digital twins of ply drape**, using simulation to plan gripper contact and release sequences so that wrinkling is predicted before physical trials.
- **Heated or infrared-assisted pick-and-place** for thermoplastic tape and organosheet.
- **Automated backing removal** integrated with cutting and picking in a single cell.
- **Contact-force sensing in grippers** to detect ply presence, slip, and release.
- **Combined handling and in-process inspection**, where laser or camera sensors on the end-effector verify the ply in place.

**Conclusion**

Handling prepreg and dry fiber is a deformable-material problem in which gripper physics, material state, and process timing interact. Prepreg requires control of tack, backing removal, contamination, and out-time, while dry fiber requires management of porosity, shear, and edge stability. Successful end-effectors use zoned, sensed, and compliant gripping, tuned release strategies, and verification by vision and pressure sensing, within a cleanliness regime that matches the material. Design values are developed experimentally against the specific material and part geometry.

**Related Topics**

- Automated fiber placement and automated tape laying head design
- Ultrasonic cutting and automated nesting for composite plies
- Draping simulation and forming of woven and NCF fabrics
- Compaction rollers and debulking strategies
- Thermoplastic composite forming and heated transfer systems
- Vision-guided pick-and-place and ply inspection
- Contamination control and surface-energy testing
- High-flow vacuum generation and zoned manifold design
- Preform stabilization and binder activation
- Out-time tracking and material traceability systems