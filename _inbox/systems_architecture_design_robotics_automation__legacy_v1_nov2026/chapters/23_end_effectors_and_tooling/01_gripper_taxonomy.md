## Gripper Taxonomy


### Overview and Purpose of a Taxonomy

A **gripper** is an end effector that acquires, holds, and releases an object so a robot or automation cell can move or process it. A **taxonomy** organizes the large design space of grippers along a small set of orthogonal axes, so that engineers can compare candidates, narrow a selection, and communicate precisely about what a device does and does not do.

No single classification is complete, because a gripper is simultaneously defined by:

- **How it generates holding force** (the physical principle: mechanical contact, suction, magnetism, adhesion, and so on).
- **How it is actuated** (pneumatic, electric, hydraulic, passive, or smart-material).
- **How it is geometrically organized** (jaw count, finger count, motion kinematics).
- **How much it adapts** (rigid, compliant, underactuated, fully articulated).
- **What it is designed to hold** (rigid parts, sacks, food, glass, fabric, bulk goods).
- **What it can sense** (position, force, tactile, slip, presence).

A practical taxonomy therefore uses several axes at once, and any specific gripper is a point in this multi-axis space. A vacuum cup on a pneumatic Venturi is "contact-free-of-clamping, pressure-differential, pneumatically powered, single-point, compliant, for flat nonporous surfaces."

```mermaid
flowchart TD
    G["Gripper taxonomy"] --> P["Axis 1: Holding principle"]
    G --> A["Axis 2: Actuation"]
    G --> K["Axis 3: Geometry and kinematics"]
    G --> C["Axis 4: Adaptability and compliance"]
    G --> O["Axis 5: Target object and application"]
    G --> S["Axis 6: Sensing and intelligence"]

    P --> P1["Impactive (jaws, fingers)"]
    P --> P2["Ingressive (pins, needles)"]
    P --> P3["Astrictive (vacuum, magnetic, electroadhesion)"]
    P --> P4["Contigutive (adhesive, gecko, ice, surface tension)"]
    P --> P5["Granular and jamming"]
    P --> P6["Non-contact (Bernoulli, acoustic levitation)"]

    A --> A1["Pneumatic"]
    A --> A2["Electric"]
    A --> A3["Hydraulic"]
    A --> A4["Passive and mechanical"]
    A --> A5["Smart materials and soft actuators"]

    K --> K1["Parallel, angular, radial"]
    K --> K2["2-jaw, 3-jaw, multi-finger"]
    K --> K3["Anthropomorphic hand"]

    C --> C1["Rigid"]
    C --> C2["Compliant and soft"]
    C --> C3["Underactuated"]
    C --> C4["Reconfigurable and tool-changing"]
```

**Key Points**

- The most widely used top-level classification is by **physical holding principle** (impactive, ingressive, astrictive, contigutive), followed by actuation and kinematics.
- A gripper is selected by matching its holding principle, force capacity, and geometry to the object, the process, and the cycle time, not by picking a favorite type.
- The same application often admits several gripper types, so the taxonomy is a decision aid and not a rulebook.

---

### Axis 1: Classification by Holding Principle

The classic scheme, attributed to Lien and Pham-based work and standardized in VDI 2740 style classifications, divides grippers by the nature of the force or interaction that retains the object. The four main families are impactive, ingressive, astrictive, and contigutive.

| Family | Mechanism | Representative grippers | Typical objects |
| --- | --- | --- | --- |
| Impactive | Direct mechanical contact applies normal and friction forces (force closure) or geometry blocks motion (form closure) | Parallel jaw, angular jaw, three-jaw chuck, finger hands, hooks | Rigid and semi-rigid parts with accessible grasp surfaces |
| Ingressive | Penetrates the object surface | Needle and pin grippers | Textiles, composites, foam, insulation, carpets |
| Astrictive | Attractive force field acts on the object surface without mechanical clamping | Vacuum, magnetic, electroadhesive | Flat sheets, boxes, steel parts, films, wafers |
| Contigutive | Direct physical adhesion at the contact interface | Adhesive tape, gecko-inspired dry adhesion, freezing, capillary or surface-tension grippers | Micro-parts, thin films, delicate or porous items |

Two additional categories are frequently added in modern surveys:

- **Granular and jamming grippers:** a flexible membrane filled with granular material conforms to the object, then stiffens when air is evacuated.
- **Non-contact grippers:** hold or levitate the object without touching its functional surface (Bernoulli, acoustic, aerodynamic).

#### Impactive Grippers

Impactive grippers apply forces through direct contact. They are the most common class in industry and can be split by how they hold an object.

**Force closure** relies on friction. The fingers press on the object, and the total friction capacity must exceed the load. For a two-finger parallel gripper with coefficient of friction $\mu$, grip force per finger $F_g$, and $n$ contact fingers pressing against the part:

$$F_{hold}=n\,\mu\,F_g$$

The grip force required to hold a part of mass $m$ under acceleration $a$ in direction of gravity, with a safety factor $S$, is:

$$F_g\ge\frac{S\,m\,(g+a)}{n\,\mu}$$

**Form closure** relies on the geometry of the jaws or fingers fully enclosing the object so that motion is blocked regardless of friction (for example, a V-block or shaped fingertip nest). Form closure needs a minimum number of contacts: at least $n+1$ contacts for a planar object and $n+1$ for a spatial object in general position, with at least 4 for planar and 7 for spatial form closure of a rigid body in the frictionless case. Practical form-closure grippers typically use shaped pads and a locating geometry rather than point contacts.

**Example**

```python
G = 9.80665

def required_grip_force(mass_kg, accel_ms2, mu, n_contacts, safety=2.0):
    """Grip force per finger for a friction (force-closure) parallel gripper.

    Load is lifted vertically with acceleration accel_ms2 (upward); total friction
    from n_contacts finger faces must carry m*(g+a), scaled by a safety factor.
    """
    return safety * mass_kg * (G + accel_ms2) / (n_contacts * mu)

# 0.8 kg part, 5 m/s^2 acceleration, rubber pads (mu ~ 0.6), two finger faces
f = required_grip_force(0.8, 5.0, 0.6, 2)
print(f"Required grip force per finger: {f:.1f} N")
```

**Output**

```text
Required grip force per finger: 19.7 N
```

The value uses an assumed friction coefficient and an assumed acceleration profile. Real friction varies with surface condition, contamination, and contact pressure, so the safety factor should reflect that uncertainty. Many vendors also state grip force at a specified finger length, so the effective force at the actual contact point must be checked against the datasheet moment limits.

**Common impactive subtypes**

| Subtype | Motion | Characteristics | Typical use |
| --- | --- | --- | --- |
| Parallel jaw | Fingers translate in parallel along a linear guide | Constant orientation of pads, good for repeatable gripping on opposite parallel faces | General part handling, machine tending, assembly |
| Angular (pivoting) jaw | Fingers rotate about pivot axes | Simple, compact, large opening for its size, pad orientation changes during closing | Cylindrical or irregular parts, tight spaces |
| Three-jaw centering | Three jaws move radially, self-centering | Centers round parts on the axis of the gripper | Cylinders, shafts, lathe-style loading |
| Four-jaw and multi-jaw | Four or more radial jaws | Centering with larger or more stable support | Larger or square profiles |
| Expanding mandrel (internal grip) | Jaws expand outward inside a bore | Grips from the inside, leaving the outside free | Rings, tubes, bearings, cup-shaped parts |
| Hooks and hook-style | Hooks supported by gravity or a small clamp | Very simple, low cost | Handles, sheet edges, hanging items |
| Toggle-lever and wedge | Mechanical advantage mechanism multiplies force | High grip force from a small actuator, self-locking | Heavy parts, welding, holding on power loss |
| Multi-finger and anthropomorphic hands | Several jointed fingers with multiple degrees of freedom | Adaptive grasps, in-hand manipulation | Unstructured objects, research, prosthetics |

#### Ingressive Grippers

Ingressive grippers penetrate the object, typically with needles, pins, or hooks, and hold it by interlocking with the material's fibers or structure.

- **Needle grippers** use sharp needles (often inclined and spring or pneumatically actuated) to hold textiles, carbon fiber plies, foam, and felt.
- They suit materials where small perforations are acceptable, and they are widely used for composite layup, upholstery, and garment handling.
- They are generally unsuitable for surfaces that must remain unmarked, for rigid or hard materials, or for thin materials where perforation would compromise function.

#### Astrictive Grippers

Astrictive grippers use a force field or pressure differential to hold the object, without applying jaws.

**Vacuum (pressure-differential) grippers.** The holding force on a sealed cup of effective area $A$ with a vacuum level giving a pressure difference $\Delta p$ is:

$$F_{vac}=\Delta p\,A$$

For a circular cup of diameter $d$:

$$A=\frac{\pi d^{2}}{4}$$

The required theoretical force must carry weight and acceleration with a safety factor, and the orientation of the cup relative to the load direction matters. For a horizontal (lifting) orientation, the load is normal to the cup face and is resisted by the pressure force. For a vertical (side) orientation, the load acts in shear and is resisted by friction:

$$F_{req,horiz}=S\,m\,(g+a),\qquad F_{req,vert}=\frac{S\,m\,(g+a)}{\mu}$$

Typical safety factors are around 2 for horizontal lifting and 4 or more for vertical orientation or rough handling [common practice guidance; follow the cup and ejector manufacturer's recommendation].

**Example**

```python
import math

G = 9.80665

def vacuum_cups_needed(mass_kg, accel, vacuum_pa, cup_d_m, mu=0.5, vertical=False, safety=2.0):
    area = math.pi * cup_d_m**2 / 4.0
    force_per_cup = vacuum_pa * area
    load = mass_kg * (G + accel)
    required = safety * load / (mu if vertical else 1.0)
    return math.ceil(required / force_per_cup), force_per_cup

# 5 kg box, 4 m/s^2 acceleration, -60 kPa gauge vacuum, 40 mm cups, horizontal lift
n, f = vacuum_cups_needed(5.0, 4.0, 60e3, 0.040)
print(f"force per cup = {f:.1f} N, cups needed = {n}")
```

**Output**

```text
force per cup = 75.4 N, cups needed = 3
```

This idealized figure assumes a perfect seal. Real vacuum levels drop through leakage, porous or rough surfaces, and cup deformation, and cups need compliant sealing lips (bellows or flat cups) matched to the surface. Vacuum can be supplied by a central pump, a local pump, or a compressed-air **ejector (Venturi)**, and each has different response time, energy use, and noise.

Vacuum gripper variants:

| Variant | Description | Best for |
| --- | --- | --- |
| Flat suction cup | Simple compliant lip | Flat, smooth, non-porous surfaces |
| Bellows (multi-fold) cup | Collapsible stroke, adapts height and angle | Uneven, curved, or height-variable surfaces, fragile items |
| Foam gripper (sealed-gasket pad) | A porous foam layer with area-wide suction | Rough, porous, or irregular surfaces such as cartons |
| Multi-zone foam array | Individually valved zones | Variable footprint, mixed case-size depalletizing |
| Oval and long cups | Elongated seals | Narrow items, tubes, profile sections |
| Vacuum with sensor | Pressure or flow feedback | Detecting presence, seal quality, and leakage |

**Magnetic grippers** hold ferromagnetic parts using permanent magnets, electromagnets, or electro-permanent magnets (EPMs). Holding force depends on the air gap, material thickness, and surface condition. Key notes:

- Force falls rapidly with air gap, so thin or oily parts and uneven surfaces reduce capacity significantly.
- Electromagnets hold only while energized (a power-loss risk), permanent magnets need a mechanism or shunt to release, and EPMs hold with no power and switch with a brief pulse.
- Residual magnetism and the handling of stacked sheets (picking exactly one) need specific design attention.

**Electroadhesive grippers** apply a high voltage to patterned electrodes, which induces opposite charges in the object and produces an attractive electrostatic force. They suit thin, lightweight, flat, or irregular objects, including films, fabrics, and paper, with low energy consumption, but the attraction force is modest and depends on surface properties and humidity.

#### Contigutive Grippers

Contigutive grippers rely on direct adhesion or similar surface interaction.

- **Adhesive grippers** use tape or glue with a peel-and-replace mechanism. They are simple but consumable, and the adhesive can contaminate the surface.
- **Gecko-inspired dry adhesives** use arrays of micro-structured fibrils that rely on van der Waals forces, working on smooth surfaces such as glass and wafers, and reusable with little residue [performance depends on the surface and dust contamination].
- **Cryogenic or freezing grippers** form a small ice bond between the gripper and an object, then melt it to release. They are used for specific food and soft-material handling.
- **Capillary or surface-tension grippers** use a liquid meniscus to lift and release micro-objects, mainly in micro-assembly.

#### Granular Jamming Grippers

A **jamming gripper** uses a flexible membrane filled with granular material such as coffee grounds or fine sand. In the soft state, the membrane conforms around the object. When vacuum is applied, the granules lock together (the jamming transition), and the gripper holds through a mix of enclosure, friction, and suction. Jamming grippers are known for handling objects of highly varied shape without an object-specific design, although the holding force is limited by the jamming strength of the medium and the membrane.

#### Non-Contact Grippers

- **Bernoulli grippers** direct an air flow radially outward from the gripper face, creating a low-pressure region between the gripper and the object so the object is held a small distance away from the surface. They are used for silicon wafers, solar cells, and thin delicate sheets where touching the functional surface must be avoided. Lateral holding often uses edge stops, because the air layer provides little friction.
- **Acoustic levitation** uses standing ultrasonic waves to hold very small lightweight objects, and it is mostly an emerging and specialized technique [capacity is very limited and the technology is mainly in laboratory and niche applications].

---

### Axis 2: Classification by Actuation

| Actuation | How motion and force are produced | Advantages | Limitations |
| --- | --- | --- | --- |
| Pneumatic | Compressed air drives pistons or bellows, with a mechanical linkage or wedge | High force-to-weight, low cost, fast, simple to control, inherently compliant | Needs an air supply, limited position and force control, energy inefficient, noise |
| Electric | Servo or stepper motor, with screw, rack, cam, or linkage | Programmable position, speed, and force, precise, clean, feedback available | Heavier for a given force, higher cost, motor and drive complexity, possible heat limits |
| Hydraulic | Pressurized fluid drives pistons | Very high force density, good for heavy payloads | Leak risk, maintenance, pump and hoses, less common in clean environments |
| Passive and mechanical | Spring-loaded or pushed closed by contact with the workpiece, no actuator | Very simple and cheap, no power needed, inherently safe | Fixed behavior, no control, sometimes needs the robot's motion to operate |
| Smart-material and soft actuators | Shape-memory alloy, piezoelectric, dielectric elastomer, pneumatic soft networks, tendon-driven soft fingers | Light, compliant, quiet, safe around people or delicate parts | Low force, slow or hysteretic behavior, durability issues |

#### Transmission and Locking Mechanisms

The actuator drives the jaws through a mechanism that sets force, stroke, speed, and failure behavior:

- **Direct piston or rack-and-pinion:** simple, with force proportional to the actuator force.
- **Wedge hook and cam:** converts a linear actuator stroke to jaw motion with large force amplification, and often provides a degree of self-locking.
- **Lead screw and ball screw:** converts motor rotation to jaw motion, and a non-backdrivable lead screw holds position on power loss.
- **Lever and toggle:** high mechanical advantage near the end of travel, useful for strong clamping.
- **Harmonic and cable (tendon) drive:** used in dexterous hands, enabling remote actuation but adding compliance and friction.

Behavior on air or power loss must be a deliberate design choice. **Fail-safe** grippers keep their hold when power is removed (spring-closed, self-locking), which prevents drops but may block release. **Fail-open** designs release on power loss, which can drop a part but may be preferred where safety requires freeing a trapped person or object.

---

### Axis 3: Classification by Geometry and Kinematics

#### By Number and Arrangement of Contacts

| Class | Description | Typical applications |
| --- | --- | --- |
| Single-point or single-cup | One contact element, such as one vacuum cup | Small flat parts, light objects |
| Two-jaw (two-finger) | Two opposing fingers | The most common general-purpose gripper |
| Three-jaw | Three fingers or jaws at 120° | Self-centering of round parts, stable enclosures |
| Multi-jaw or multi-contact | Four or more contacts | Larger parts, wrap-around holding |
| Array or matrix | Many cups, pins, or magnets in a grid | Variable-sized sheets, multi-zone pick, depalletizing |
| Anthropomorphic or multi-finger hand | Three to five fingers with joints | Adaptive grasping, dexterous tasks |

#### By Jaw Motion Type

- **Parallel motion:** the finger pads remain parallel, which is suitable when grasping flat opposite faces or standard-sized parts.
- **Angular motion:** a pivoting motion, with a larger opening for a given body length but a changing contact angle.
- **Radial or concentric motion:** all jaws close toward a central axis, centering the part.
- **Translational with shifting grasp:** adjustable jaws that change spacing for different part sizes (reconfigurable).
- **Internal versus external grip:** the fingers either enclose the object from the outside or expand inside a cavity.

#### Anthropomorphic Hands and Degrees of Freedom

Dexterous hands are described by their total degrees of freedom (DOF) and their number of independent actuators. The ratio between joints and actuators separates **fully actuated** hands from **underactuated** ones. A hand with $n_j$ joints and $n_a$ actuators has $n_j-n_a$ redundant (coupled) degrees of freedom, and the coupling is realized with differentials, tendons, or linkages.

A human-like hand has more than 20 degrees of freedom. Robotic hands range from underactuated designs with a single motor and passive adaptation, to research hands with 20 or more actively driven joints, with trade-offs among dexterity, control complexity, cost, and robustness.

#### Grasp Types in Robotics

Grasp taxonomies in robotics and biomechanics (for example Cutkosky's manufacturing grasp taxonomy and the Feix grasp taxonomy) classify human grasps by:

| Grasp category | Description | Example |
| --- | --- | --- |
| Power grasp | Large contact area, high stability and force, object held against the palm | Hammer handle, large cylinder |
| Precision grasp | Fingertip contact, high dexterity and fine control, smaller force | Pen, small screw |
| Pinch or tip grasp | Thumb and one finger opposing | Small thin item |
| Lateral (key) grasp | Thumb against the side of the index finger | Holding a key or card |
| Hook grasp | Fingers hook around a handle without the thumb | Carrying a bag |
| Enveloping grasp | Fingers wrap around the object | Sphere, bottle |

These categories help in mapping a task to a gripper's capabilities and are used to define the grasp-planning library for multi-finger hands.

---

### Axis 4: Classification by Adaptability and Compliance

| Class | Definition | Pros | Cons |
| --- | --- | --- | --- |
| Rigid, fixed-geometry | Custom or fixed jaws, minimal adaptation | High stiffness, high positioning accuracy, high repeatability | Needs part-specific tooling and accurate positioning |
| Adjustable or reconfigurable | Jaws, pads, or finger positions are changed manually, by a tool changer, or by indexing | Flexible across a part family | Changeover time, added complexity |
| Compliant (soft, flexible) | Deformable fingers or pads conform to the object | Tolerant of position errors, gentle on delicate items | Less precise, lower force, can sag under heavy loads |
| Underactuated adaptive | Linkages or tendons passively adapt finger shape to the object using few actuators | Robust grasps of varied shapes with simple control | Less direct control of each joint, grasp shape set by contact |
| Fully actuated dexterous | Each joint is individually driven | In-hand manipulation, rich control | Cost, complexity, calibration, maintenance |

**Soft robotic grippers** use soft materials, such as silicone, in pneumatic networks (pneu-nets), fin-ray structures, or tendon-driven soft fingers. The **Fin Ray effect** (a flexible structure with angled ribs that bends toward an applied load) lets fingers wrap around an object without active control. Soft grippers are used heavily in food, e-commerce picking, and handling fragile or irregular items, although their force capacity is limited and their stiffness and creep must be considered.

#### Adaptive Finger Kinematics

For an underactuated finger driven by a single tendon with tension $T$ and joint pulley radii $r_i$, the torque at each joint $i$ is:

$$\tau_i=r_i\,T$$

The finger closes until the phalanges contact the object, at which point the contact forces distribute according to the geometry and the pulley (or spring) ratios, so the grasp adapts without individual joint control. Where a spring of stiffness $k_i$ resists joint rotation $\theta_i$, the equilibrium without contact satisfies $r_iT=k_i\theta_i$, so joints with lower stiffness close first, which sets the closing sequence.

---

### Axis 5: Classification by Object and Application

Choosing a gripper often starts from the object and the process, not from the mechanism.

| Object or task | Characteristics | Typical gripper families | Notes |
| --- | --- | --- | --- |
| Rigid machined parts (machine tending) | Known geometry, accurate positioning, heavy | Parallel or three-jaw impactive, often with custom fingers | High grip force, repeatability, wipe-clean fingers |
| Sheet metal and flat panels | Large flat surface, possibly oily | Vacuum arrays, magnetic grippers | Oil reduces vacuum and friction, magnets may need single-sheet detection |
| Boxes and cartons (palletizing, depalletizing) | Variable size, porous surface | Foam vacuum gripper, multi-zone vacuum, fork or clamp for heavy cases | Zone control for mixed sizes |
| Bags and sacks | Deformable, porous, shifting contents | Fork or clamshell grippers, needle gripper, large foam vacuum | Contents shift during acceleration |
| Food items | Soft, irregular, hygiene-sensitive | Soft fingers, vacuum with food-grade cups, Bernoulli, needles for some products | Washdown and material compliance, such as FDA-compliant or EU 1935/2004 materials |
| Textiles and fabrics | Flexible, limp, thin | Needle, electroadhesive, vacuum with controlled airflow | Singulating one ply is difficult |
| Glass and wafers | Fragile, smooth, contamination-sensitive | Vacuum cups, Bernoulli, edge-grip, electrostatic | Particle and marking control |
| Electronics and micro-assembly | Small, delicate, tight tolerance | Micro-grippers (piezoelectric, MEMS), tweezers, vacuum nozzles, capillary | Electrostatic discharge and adhesion forces dominate at micro scale |
| Tubes, bottles, and cylinders | Round cross-section | Three-jaw, V-jaw, enveloping soft fingers | Centering and orientation |
| Bulk and mixed items (e-commerce bin picking) | Unknown shape and size | Suction with multiple cup sizes, hybrid suction and fingers | Often needs perception and grasp planning |
| Heavy industrial loads | High mass, hazardous | Hydraulic, toggle-lever, magnetic lifting | Safety and fail-safe holding |
| Tool handling (end effector as tool holder) | A tool such as a screwdriver or welding torch is held | Tool changer, special-purpose clamp | Often categorized under tooling rather than grippers |

#### Single-Purpose, Universal, and Hybrid Grippers

- **Special-purpose grippers** are designed for one part or family, offering the best speed, force, and reliability, but low flexibility.
- **Universal or flexible grippers** handle varied objects at the cost of performance on any single one.
- **Hybrid grippers** combine principles (for example, suction cups plus parallel jaws, or a finger gripper with an integrated magnet) so one tool covers multiple pick scenarios.
- **Multi-gripper heads and dual grippers** place two gripping stations on one tool so one can pick a new part while the other holds a finished one, reducing cycle time.

---

### Axis 6: Classification by Sensing and Intelligence

| Level | Capabilities | Typical sensors | Use |
| --- | --- | --- | --- |
| Passive or open-loop | No feedback, only on and off | None | Simple repetitive handling |
| Basic position sensing | Open, closed, and part-presence detection | Reed switches, Hall sensors, inductive sensors, encoders | Confirming grasp state and detecting a missed pick |
| Force or current feedback | Grip force regulated or monitored | Motor current, strain gauges, load cells | Handling fragile or variable parts |
| Tactile sensing | Contact location, pressure distribution, slip | Capacitive, resistive, piezoresistive, optical (vision-based) tactile sensors | Slip detection, in-hand manipulation, texture sensing |
| Vacuum monitoring | Seal quality and leak detection | Vacuum switches, pressure transducers, flow sensors | Detect dropped parts, missed picks, worn cups |
| Vision-integrated | Local camera for grasp verification or servoing | Wrist cameras, in-palm cameras | Bin picking and unstructured grasping |
| Smart and networked | Integrated electronics, digital interface, diagnostics | IO-Link, EtherCAT, Modbus, built-in controller | Plug-and-play configuration and condition monitoring |

An **adaptive grasp controller** commonly regulates grip force using slip detection. If the tangential load is $F_t$ and the normal force $F_n$, the friction cone condition for no slip is:

$$F_t\le\mu F_n$$

The controller keeps $F_n\ge F_t/(\mu_{est}\,/\,S)$ for some safety margin $S$, increasing $F_n$ if slip onset is detected, and decreasing it when the margin is large, so it avoids both dropping and crushing the object.

**Example**

```python
def update_grip_force(f_n, f_t, slipping, mu_est=0.5, margin=1.5,
                      f_min=2.0, f_max=40.0, step_up=1.25, step_down=0.97):
    """One control step of a simple slip-aware grip-force regulator (newtons)."""
    required = margin * f_t / mu_est            # normal force needed for a no-slip margin
    if slipping:
        f_n *= step_up                          # slip onset: increase immediately
    elif f_n > required:
        f_n *= step_down                        # excess force: relax slowly
    else:
        f_n = required                          # below the margin: raise to the minimum
    return min(max(f_n, f_min), f_max)

f = 6.0
for step, (ft, slip) in enumerate([(2.0, False), (2.0, False), (2.0, True), (2.0, False)]):
    f = update_grip_force(f, ft, slip)
    print(f"step {step}: f_n = {f:.2f} N")
```

**Output**

```text
step 0: f_n = 6.00 N
step 1: f_n = 6.00 N
step 2: f_n = 7.50 N
step 3: f_n = 7.50 N
```

The example uses fixed parameters. In practice the friction coefficient is estimated or conservatively assumed, and slip detection uses vibration, tactile arrays, or changes in the force signal. Control-loop timing and sensor noise affect how well it works [behavior depends on hardware and tuning].

---

### Grasp Mechanics Fundamentals

#### Force Closure and Form Closure

| Concept | Definition | Dependence |
| --- | --- | --- |
| Form closure | The object is immobilized by geometric constraints of the contacts, regardless of friction or applied force magnitudes | Geometry only |
| Force closure | The contacts can resist any external wrench by applying suitable contact forces within friction limits | Geometry, friction, and force capacity |

A planar rigid body needs at least 4 frictionless contacts for form closure, and a spatial body needs at least 7 [Reuleaux and Mishra-style results]. With friction (point contact with friction), force closure needs fewer contacts: 2 for planar objects (with sufficient friction and opposing positions) and 3 for spatial objects in general (soft-finger contacts can reduce that further).

#### Friction Cone

For a point contact with friction coefficient $\mu$, the contact force lies inside a cone around the surface normal with half-angle:

$$\alpha=\arctan\mu$$

For $\mu=0.5$ the half-angle is about $26.6^\circ$, and for $\mu=1.0$ it is $45^\circ$. For a two-finger antipodal grasp, the line connecting the contact points must lie inside both friction cones, which means the contacts must be approximately opposite and with surface normals aligned with the line.

#### Grasp Quality Metrics

Grasp planning compares candidate grasps by quality measures such as:

- **Ferrari–Canny metric:** the radius of the largest ball, centered at the origin, that fits inside the convex hull of the contact wrenches (a measure of the largest disturbance wrench the grasp can resist in any direction, for unit contact force bounds).
- **Grasp wrench space (GWS) volume:** the volume of that convex hull.
- **Contact robustness:** distance of contacts from edges and corners.
- **Task-specific measures:** the ability to resist the specific wrenches of the task (gravity, inertial loads, process forces).

The definitions and normalization differ between libraries, so a quality value is only comparable within one framework.

---

### Selection Methodology

#### Selection Flow

```mermaid
flowchart TD
    A["Characterize object: geometry, mass, material, surface, fragility, variability"] --> B{"Accessible grasp surfaces on both sides?"}
    B -->|"Yes"| C{"Rigid enough and tolerant to contact?"}
    B -->|"No: one side only"| D{"Surface flat, sealed, nonporous?"}
    C -->|"Yes"| E["Impactive: parallel, angular or three-jaw"]
    C -->|"No: delicate or deformable"| F["Soft fingers, compliant pads, low-force control"]
    D -->|"Yes"| G["Vacuum cups: choose type by surface"]
    D -->|"Porous or rough"| H["Foam vacuum, needle, or enveloping gripper"]
    D -->|"Ferromagnetic"| I["Magnetic gripper"]
    E --> J["Check force, cycle time, accuracy and failure mode"]
    F --> J
    G --> J
    H --> J
    I --> J
    J --> K["Prototype and test with real parts and process"]
```

#### Selection Checklist

For each candidate, check:

1. **Object:** mass, dimensions and tolerance, material, surface (porosity, oil, roughness), fragility, variability between parts, and the center of mass location.
2. **Process:** pick and place positions, approach direction, available clearance, required orientation accuracy, cycle time, and acceleration profile.
3. **Load case:** static weight, dynamic acceleration, process forces (insertion, screwing), and external disturbances. Compute the required grip force with a safety factor.
4. **Environment:** temperature, cleanliness (cleanroom, food), washdown, dust, oil, explosive atmosphere, magnetic field sensitivity.
5. **Robot payload:** gripper mass plus part mass plus tool changer, within the robot payload and moment limits, and with attention to the center of mass offset.
6. **Interface and control:** mounting flange (ISO 9409-1), air and electrical connections, communication protocol, and integration with the robot controller.
7. **Safety:** behavior on power or air loss, pinch points, force limits for collaborative operation (ISO/TS 15066), and guarding.
8. **Cost and lifecycle:** purchase cost, wear parts (pads, cups), maintenance interval, changeover time, and spare parts availability.

#### Weighted Selection Example

**Example**

```python
weights = {"force": 0.25, "adaptability": 0.25, "speed": 0.20, "cost": 0.15, "gentleness": 0.15}
options = {
    "Parallel jaw (rigid)":    {"force": 5, "adaptability": 2, "speed": 5, "cost": 5, "gentleness": 2},
    "Soft pneumatic fingers":  {"force": 2, "adaptability": 5, "speed": 3, "cost": 3, "gentleness": 5},
    "Foam vacuum gripper":     {"force": 3, "adaptability": 4, "speed": 5, "cost": 4, "gentleness": 4},
    "Multi-finger hand":       {"force": 3, "adaptability": 5, "speed": 2, "cost": 1, "gentleness": 4},
}
assert abs(sum(weights.values()) - 1.0) < 1e-9

for name, s in sorted(options.items(), key=lambda kv: -sum(weights[k] * kv[1][k] for k in weights)):
    print(f"{name:<24} {sum(weights[k] * s[k] for k in weights):.2f}")
```

**Output**

```text
Foam vacuum gripper      4.05
Parallel jaw (rigid)     3.95
Soft pneumatic fingers   3.40
Multi-finger hand        3.35
```

These weights and scores are illustrative subjective judgments for a mixed-pick application. The ranking can change with small weight changes, so run a sensitivity check and rely on physical tests for the final decision. Hard constraints (such as the object being non-ferrous or porous) should eliminate candidates before scoring.

---

### Comparison Matrix

| Gripper type | Force capacity | Adaptability | Positional accuracy | Speed | Gentle handling | Complexity and cost | Typical limitation |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Parallel jaw | High | Low | High | High | Low to medium | Low | Needs known and accessible geometry |
| Angular jaw | Medium to high | Low to medium | Medium | High | Low | Low | Pad angle changes with stroke |
| Three-jaw centering | High | Low to medium | High (centering) | High | Low | Low to medium | Mainly for round parts |
| Soft finger | Low to medium | High | Medium | Medium | High | Medium | Limited payload, creep |
| Multi-finger hand | Medium | Very high | Medium | Low to medium | High | High | Cost, control, durability |
| Vacuum cup | Medium (area-dependent) | Medium | Medium | High | High (surface only) | Low | Needs seal and surface access |
| Foam vacuum | Medium to high | High | Low to medium | High | Medium | Medium | Leakage, air consumption |
| Magnetic | High | Low | Medium | High | Low | Low to medium | Ferromagnetic only, residual magnetism |
| Needle | Low to medium | Medium | Low | Medium | Low (perforates) | Low | Marks surface, textiles only |
| Electroadhesive | Low | Medium | Medium | Medium | Very high | Medium | Low force, humidity sensitivity |
| Jamming | Low to medium | Very high | Low | Low to medium | High | Medium | Slow cycle, limited force |
| Bernoulli | Low | Low | Low (lateral) | High | Very high | Medium | Needs lateral restraint, air consumption |
| Gecko adhesive | Low | Low | High | Medium | Very high | High | Surface cleanliness |

Ratings are qualitative and relative. Actual values depend strongly on the specific product and application.

---

### Key Specifications and Sizing Quantities

| Parameter | Meaning |
| --- | --- |
| Grip force | Force applied by the jaws, usually at a stated finger length and pressure |
| Stroke | Total jaw travel, either per jaw or total |
| Holding (static) load | Maximum load the gripper can hold, often higher than the nominal lifting capacity |
| Moment limits | Permitted torques about the gripper axes (Mx, My, Mz) from off-center loads |
| Repeatability | Standard deviation of jaw position across repeated cycles |
| Closing and opening time | Speed of the gripping cycle |
| Gripper mass | Counts against robot payload |
| Service life | Cycles to maintenance or end of life |
| Ingress protection and environment | IP rating, cleanroom class, temperature |

Finger length matters. Grip force is usually specified at a reference distance from the jaw base, and extending a finger by a distance $L$ introduces a moment that reduces the effective force and raises the load on the guide:

$$M=F_{load}\cdot L_{offset}$$

This moment must stay under the manufacturer's moment limit, and longer fingers typically force a derating of the grip force.

---

### Standards and Interfaces

| Standard or interface | Scope |
| --- | --- |
| ISO 9409-1 | Mounting flange (mechanical interface) between robot and end effector |
| ISO 10218-1 and -2 | Safety requirements for industrial robots and robot systems |
| ISO/TS 15066 | Collaborative robot safety, including contact force and pressure limits |
| ISO 14539 | Manipulating industrial robots: object handling with grasp-type grippers (vocabulary and characteristics) |
| VDI 2740 | German guideline for mechanical gripping devices (classification and design) |
| IO-Link and fieldbus interfaces | Digital communication with smart grippers |
| ISO 4414 | Pneumatic fluid power: safety requirements |

Applicable standards depend on region and application. Check the current versions and the vendor documentation.

---

### Failure Modes and Design Considerations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Part dropped during motion | Insufficient grip force or vacuum, loss of air or power, an off-center load | Higher safety factor, fail-safe holding, sensors for part presence and grip state |
| Part crushed or marked | Excess force, hard pads, incorrect force limit | Force or current control, soft pads, compliance |
| Slip during acceleration | Low friction, contamination, wrong orientation | Textured or rubber pads, form-closure fingers, slower acceleration profile |
| Misalignment or miss-pick | Position error exceeds gripper tolerance | Self-centering jaws, compliant fingers, vision correction |
| Vacuum leak | Worn or dirty cups, porous surface, wrong cup type | Cup maintenance schedule, foam pad, higher flow ejector, leak monitoring |
| Double pick | Static, oil, or vacuum on stacked sheets | Single-sheet detection, air separation, magnetic fanning |
| Gripper finger deflection | Long, thin fingers under load | Shorter or stiffer fingers, derated force |
| Contamination | Dust, oil, or particles on pads | Cleaning, covers, wipeable materials, filters on vacuum lines |
| Wear | Repeated cycling, abrasion | Replaceable pads and cups, monitoring cycle counts |

The overall design should add **part-presence confirmation** (a signal that the grasp succeeded) and a defined safe state for a lost-part event, because many gripper-related faults appear first as missed picks and drops.

---

### Emerging and Specialized Categories

- **Soft and bio-inspired grippers:** pneumatic networks, origami and kirigami structures, octopus-inspired suction, and fin-ray fingers. They are growing in food and e-commerce handling, although long-term durability and repeatability are active development areas.
- **Variable-stiffness grippers:** use jamming, low-melting-point alloys, or shape-memory polymers to switch between compliant and rigid states.
- **Hybrid suction and finger grippers:** combine a vacuum pad and fingers in the same tool to handle a wider range of items in logistics.
- **Vision-based tactile sensors:** embed a small camera behind a soft gel to measure contact geometry and force at high resolution (the GelSight family and similar designs).
- **Micro and nano-grippers:** electrothermal, piezoelectric, electrostatic, and MEMS-based devices for objects from micrometers to millimeters, where surface forces dominate over gravity.
- **Self-adaptive and learned grasping:** gripper hardware co-designed with learning-based grasp planners, which predict grasp success from images and tactile data. Performance depends heavily on training data and the match between training and deployment conditions [Inference].
- **Reconfigurable and modular grippers:** quick-change fingers, automatic tool changers, and modular palms that let a single arm switch among gripper types during a shift.

---

### Worked Example: Classifying and Selecting for a Mixed-Item Picking Cell

**Scenario.** A bin-picking cell handles plastic bottles (0.3 to 1.0 kg), sealed cartons (up to 2 kg), and small flat packets (under 100 g). Cycle time is 2 seconds per pick, and the items are not pre-oriented.

**Step 1: Classify the objects.**

| Item | Rigidity | Surface | Accessible faces | Fragility |
| --- | --- | --- | --- | --- |
| Plastic bottle | Semi-rigid, deformable | Smooth, curved | Top and sides | Medium |
| Sealed carton | Rigid | Slightly porous, matte | Top and sides | Low |
| Flat packet | Flexible | Smooth film | Top only | Medium |

**Step 2: Identify candidate holding principles.**

- Suction from above works for cartons and flat packets, and with a bellows cup for curved bottles.
- Impactive fingers work for bottles and cartons, but fail for packets lying flat in a bin where the fingers cannot get underneath.
- A hybrid design (multi-size suction cups plus a pair of soft fingers) could cover all three item types.

**Step 3: Size the suction for the heaviest item.** For a 2 kg carton, with 5 m/s² vertical acceleration, safety factor 2, horizontal orientation, and −50 kPa gauge:

$$F_{req}=2\times2\times(9.81+5)=59.2\ \text{N}$$



$$A_{req}=\frac{59.2}{50{,}000}=1.18\times10^{-3}\ \text{m}^2\ (11.8\ \text{cm}^2)$$

This corresponds to about one 40 mm cup (12.6 cm²) at the limit, so the design would use two or three cups (or one large foam pad) for margin and torque stability against an off-center center of mass.

**Step 4: Choose actuation and sensing.** A compressed-air ejector with a vacuum sensor per zone gives fast response (for the 2-second cycle) and leak detection per cup, and the zones allow the gripper to select only the cups that sit on the item. A wrist camera supports grasp verification.

**Step 5: Verify failure modes.** The system holds the item if the air supply is interrupted for a short time (a check valve or vacuum reservoir), and the controller aborts the move if the vacuum signal drops below the threshold.

**Result.** The cell uses a multi-zone vacuum gripper with bellows cups and a foam pad, selected through a taxonomy-driven reasoning process: object properties, accessible surfaces, force sizing, and failure handling. Final selection would be validated with physical trials on the real item set.

---

### Common Pitfalls and Checklist

**Design checklist**

1. Describe the object and process quantitatively before choosing the gripper type.
2. Eliminate candidates with hard constraints (material, surface, access) before comparing the rest.
3. Calculate grip or holding force with a safety factor for friction uncertainty, acceleration, and orientation.
4. Check the finger length, moment limits, and gripper plus load mass against the robot payload.
5. Define the failure state for loss of power or air, and add part-presence sensing.
6. Plan for wear parts, cleaning, and changeover.
7. Test with real parts across the full range of variation.

**Common pitfalls**

- Choosing by a datasheet force figure without accounting for finger length and moment loading.
- Using vacuum on porous or oily surfaces without checking leakage and flow capacity.
- Assuming friction is constant, when contamination can reduce it substantially.
- Over-specifying a dexterous hand where a simple jaw or suction cup would work more reliably.
- Ignoring the gripper's mass and inertia in the robot's payload and cycle time.
- Not considering how the part is released (residual magnetism, stiction, vacuum breakoff time).
- Designing only for the nominal part, not for variation in size, position, and surface.

**Conclusion**

Gripper taxonomy organizes a diverse design space along several independent axes: the physical holding principle (impactive, ingressive, astrictive, contigutive, plus jamming and non-contact variants), the actuation method, the kinematic arrangement, the degree of adaptability, the target object and application, and the level of sensing. Each axis exposes a trade-off among force, precision, adaptability, speed, gentleness, and cost. Using the taxonomy as a decision framework, an engineer characterizes the object and process, applies hard constraints, sizes the holding force with appropriate safety factors, and then validates the choice on physical parts. Real performance depends on the specific product, surface conditions, and integration, so each selection should be confirmed by testing on the target system.

**Related Topics**

- Grasp planning and grasp quality metrics
- Vacuum system design: ejectors, pumps, and flow sizing
- Soft robotics and compliant gripper mechanisms
- Dexterous hands and in-hand manipulation
- Tactile sensing and slip detection
- Tool changers and modular end-effector systems
- Collaborative gripper safety (ISO/TS 15066)
- Gripper finger and pad design
- Force and torque sensing at the wrist
- Micro-grippers and micro-assembly handling