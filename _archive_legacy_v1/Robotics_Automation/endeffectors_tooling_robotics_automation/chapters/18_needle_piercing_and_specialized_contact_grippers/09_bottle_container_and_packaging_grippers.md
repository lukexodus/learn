## Bottle, Container, and Packaging Grippers


### Overview

Bottle, container, and packaging grippers handle primary packaging (bottles, cans, jars, pouches, cups, tubs), secondary packaging (cartons, trays, shrink-wrapped packs, cases), and tertiary packaging (sacks, kegs, layers of cases, pallet loads). Typical robotic tasks are:

- Infeed and outfeed of blow-moulders, fillers, cappers, and labellers.
- Case packing and tray loading with pick-and-place or delta robots.
- Carton erecting and blank picking from a magazine.
- Palletizing and depalletizing of cases, bags, and layers.
- Handling of slip sheets, foam inserts, and corrugated pads.

Packaging is unusual because of the **high piece rate** (hundreds of picks per minute), the **very wide range of shapes and materials**, frequent **format changeovers**, and **hygiene rules** in food, beverage, and pharmaceutical lines. The gripper must also protect the container's surface, closure, label, and contents.

**Key Points**

- Containers are usually thin-walled and lightweight when empty, but heavy and slosh-prone when filled, so the same tool may face very different loads on one line.
- Grip location is chosen to avoid the label, the closure seal, and sealing surfaces, and to use the strongest feature of the container (neck ring, base, rim, or cap).
- Speed, format flexibility, and hygiene usually decide the design more than payload does.

### Container and Package Categories

| Category | Typical examples | Gripping challenge |
| --- | --- | --- |
| Empty PET bottle | Blow-moulder outfeed, lightweight water bottles | Very low mass, easily deformed, static charge |
| Filled PET bottle | Still or carbonated drinks | Body flexes, liquid sloshes, wet or condensation-covered surface |
| Glass bottle and jar | Beer, wine, food jars | Brittle, scratch-sensitive, heavy, hot or cold |
| Metal can | Aluminium beverage cans, steel food cans | Thin sidewall dents easily, aluminium is non-magnetic and steel is magnetic |
| Wide-mouth tub and cup | Yoghurt, thermoformed cups | Soft rim, stacked nesting |
| Pouch and flexible bag | Stand-up pouches, snack bags | Non-rigid, wrinkled, changing shape |
| Folded carton and blank | Cereal boxes, flat cartons | Porous board, thin, dusty |
| Shrink-wrapped pack | 6-packs, multi-packs | Loose or wrinkled film, porous for vacuum |
| Corrugated case | Shipping cases | Porous, heavy when full, dusty |
| Sack and bag | Cement, grain, or feed sacks | Heavy, deformable, dusty, porous |
| Keg and drum | Beer kegs, chemical drums | Heavy, gripped by rim (chime) |

### Gripping Principles

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" role="img" aria-label="Packaging gripping principles (svg_diagram)">
<rect x="0" y="0" width="720" height="320" fill="#ffffff" stroke="#999999" />
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Packaging Gripping Principles (svg_diagram)</text>

<rect x="76" y="102" width="134" height="6" fill="#888888" stroke="#333333" />
<rect x="108" y="72" width="24" height="26" fill="#c9d6ea" stroke="#333333" />
<rect x="106" y="60" width="28" height="12" fill="#7a9cc6" stroke="#333333" />
<rect x="100" y="98" width="40" height="4" fill="#c9d6ea" stroke="#333333" />
<rect x="108" y="102" width="24" height="20" fill="#c9d6ea" stroke="#333333" />
<path d="M108 122 L90 140 L90 232 Q90 240 98 240 L142 240 Q150 240 150 232 L150 140 L132 122 Z" fill="#c9d6ea" stroke="#333333" />
<text x="120" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Neck fork</text>
<text x="120" y="286" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Fork bears under support ring</text>

<rect x="348" y="68" width="24" height="12" fill="#7a9cc6" stroke="#333333" />
<rect x="350" y="80" width="20" height="30" fill="#c9d6ea" stroke="#333333" />
<rect x="330" y="110" width="60" height="130" rx="12" fill="#c9d6ea" stroke="#333333" />
<rect x="316" y="150" width="14" height="60" fill="#e0a060" stroke="#333333" />
<rect x="390" y="150" width="14" height="60" fill="#e0a060" stroke="#333333" />
<rect x="300" y="138" width="16" height="84" fill="#888888" stroke="#333333" />
<rect x="404" y="138" width="16" height="84" fill="#888888" stroke="#333333" />
<line x1="284" y1="180" x2="299" y2="180" stroke="#222222" stroke-width="2" marker-end="url(#pk)" />
<line x1="436" y1="180" x2="421" y2="180" stroke="#222222" stroke-width="2" marker-end="url(#pk)" />
<text x="360" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Body clamp</text>
<text x="360" y="286" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Orange pads: soft, food-grade contact</text>

<rect x="540" y="128" width="120" height="14" fill="#888888" stroke="#333333" />
<rect x="556" y="142" width="8" height="10" fill="#666666" />
<rect x="596" y="142" width="8" height="10" fill="#666666" />
<rect x="636" y="142" width="8" height="10" fill="#666666" />
<path d="M546 172 L558 152 L562 152 L574 172 Z" fill="#e0a060" stroke="#333333" />
<path d="M586 172 L598 152 L602 152 L614 172 Z" fill="#e0a060" stroke="#333333" />
<path d="M626 172 L638 152 L642 152 L654 172 Z" fill="#e0a060" stroke="#333333" />
<rect x="540" y="172" width="120" height="70" fill="#d9c7a3" stroke="#333333" />
<text x="600" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Vacuum cups</text>
<text x="600" y="286" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Single-side access on a case or carton top</text>
</svg>

### Gripper Families

| Gripper type | Best suited for | Strengths | Limitations |
| --- | --- | --- | --- |
| Neck fork / neck clamp under support ring | PET bottles with a transfer ring | Positive form-fit, low body contact, robust when filled | Requires a ring, format-specific fork, PET ring creep under long loads [Inference] |
| Body clamp (parallel or pivoting) | Rigid bottles, jars, cans | Simple, fast, adjustable | Squeezes thin walls, may mark labels |
| Cap or top vacuum cup | Empties, light filled containers with flat caps | Very slim, fast pitch, single-side access | Knurled or domed caps leak, limited acceleration when filled |
| Tulip / sleeve neck gripper | High-speed cluster picking of bottles | Fast, conforms to neck finish, no jaw motion | Neck-finish specific |
| Internal mandrel / bladder | Wide-mouth jars, tubs, open cans | Grips from inside, no side clearance | Requires an open, clean mouth, contact with product-facing surface |
| Base support / underside fork | Glass, heavy filled containers | Very high payload, gentle | Needs access under the container, larger footprint |
| Multi-cup vacuum array | Cartons, cases, shrink packs | Redundant grip, handles varied sizes | Needs high flow on porous surfaces, larger envelope |
| Foam-pad vacuum | Corrugated cases, sacks, wrapped packs | Conforms to uneven or porous surfaces | Lower holding pressure per area, foam wears and sheds |
| Clamp plus vacuum (hybrid) | Bags, sacks, mixed cases | Reliable on deformable or leaky loads | Heavier, more complex control |
| Fork / clamshell gripper | Sacks, bags, kegs | High payload, form-fit | Fork geometry must match the load |
| Layer gripper | Palletizing whole layers of cases | High throughput | Very large tool, needs a rigid layer pattern |
| Magnetic gripper | Steel cans and metal lids | No fingers, fast | Ferrous only, residual magnetism, not for aluminium |
| Needle gripper | Slip sheets, foam inserts, non-woven, corrugated pads | Non-suction grip on porous or fibrous sheets | Leaves small penetrations, unsuitable for films or hygienic surfaces |
| Bernoulli / contactless | Thin films, wafers, foils | No contact marks | Low force, sensitive to disturbance |
| Soft or fin-ray fingers | Fragile or irregular containers | Passive shape adaptation | Lower stiffness and positional accuracy |

**Key Points**

- Neck grippers are the standard for PET bottles because they use the container's stiffest feature and avoid the label.
- Vacuum dominates secondary and tertiary packaging because cartons and cases offer a flat top surface with single-side access.
- Needle grippers are a niche tool in this application: they suit porous flat items such as foam inserts and slip sheets, not primary containers.

### Design Requirements

#### Pitch, Envelope, and Cluster Geometry

A cluster gripper picks $n$ containers at once from a conveyor or infeed lane and places them into a case. Neighbouring tool heads must not collide, so the minimum pitch is

$$p_{min} \geq D_{max} + 2\,t_{tool} + c_{margin}$$

where $D_{max}$ is the largest container diameter in the format family, $t_{tool}$ is the tool wall or finger thickness on each side, and $c_{margin}$ is the clearance margin. If the infeed pitch differs from the case pitch, a **pitch-changing mechanism** (servo-driven scissor or cam) rescales the head spacing during transfer.

Throughput of a cluster gripper is

$$R = \frac{60\,n_{heads}}{t_{cycle}}$$

in picks per minute, where $t_{cycle}$ is the total cycle time in seconds. The effective rate is lower when a fraction of picks fail or a lane is empty.

#### Format Changeover

- **Tool-free change parts**: quick-release neck forks, tulip sleeves, and pads keyed so that only the correct size fits.
- **Servo-adjusted stroke**: the opening and pitch are set by recipe rather than by manual shimming.
- **Coded change parts** (RFID or barcode) allow the controller to verify that the correct tooling is mounted before a run.
- Container families should share a **common neck finish** or a **common mounting interface** where possible to reduce the number of change parts.

#### Contact Materials and Hygiene

- Use **food-grade elastomers and polymers** (for example, silicone, food-grade PU, POM, PEEK) for surfaces that contact packaging in food or beverage lines. The applicable regulations (for example, FDA 21 CFR 177 or EU Regulation 1935/2004 and EU 10/2011 for plastics) and the plant's own requirements should be verified for the specific application.
- Prefer **stainless steel (304 or 316)** structural parts, sealed bearings, smooth surfaces without pockets, and slanted surfaces that drain water.
- Washdown lines often need ingress protection such as **IP67 or IP69K**, and lubricants must be food-grade (NSF H1 class).
- On glass, use **polymer pads** instead of hard metal jaws, because scratches at the contact point reduce the bottle's strength [Inference].
- Vacuum cups should be replaceable and easy to clean, and filters should protect the vacuum generator from product dust, spilled liquid, and cardboard fibres.

#### Container Protection

- **PET bottles** deform under body clamp force, especially lightweighted or non-carbonated bottles. Internal pressure in carbonated drinks stiffens the wall, but the safe clamp force should still be measured on real bottles.
- **Aluminium cans** have thin sidewalls that dent easily. Top-rim, base, or vacuum-on-lid grips avoid sidewall loads.
- **Labels and printing** must stay clear of jaws, and pad area is placed on unlabelled zones.
- **Closures** (caps, foil seals, tamper bands) must not be loaded in ways that could break the seal.

### Grasp Mechanics

#### Load and Motion

The mass of a filled container is

$$m = m_c + \rho\,V_f$$

where $m_c$ is the empty container mass, $\rho$ the liquid density, and $V_f$ the filled volume. The required holding force uses the gravity plus acceleration load with a safety factor $SF$:

$$F_{req} = SF \cdot m\,(g + a)$$

#### Body Clamp Force

For $n_c$ friction contacts,

$$F_g \geq \frac{SF \cdot m\,(g + a)}{n_c\,\mu}$$

Friction between elastomer pads and PET or glass varies strongly with moisture, condensation, and label surface, with dry values commonly in the range of about 0.4 to 0.8 and much lower when wet [Unverified], so it should be measured for the actual pad and container.

**Example**

A 1.5 L filled PET bottle (empty mass 0.04 kg, water density 1000 kg/m³) is lifted at $a = 8\ \text{m/s}^2$ with $SF = 2$, two pads, and $\mu = 0.6$:

$$m = 0.04 + 1000 \times 1.5 \times 10^{-3} = 1.54\ \text{kg}$$



$$F_g \geq \frac{2 \times 1.54 \times (9.81 + 8)}{2 \times 0.6} \approx 45.7\ \text{N}$$

**Output**

Each pad must apply about 45.7 N. On a $40 \times 60\ \text{mm}$ pad (24 cm²) this is about 19 kPa contact pressure, which is a modest load, but a soft-walled bottle may still deform, so a force limit or a neck grip is preferred.

#### Neck Fork Under a Support Ring

A neck fork holds by form-fit, so the load is carried by bearing pressure on the ring rather than by friction. The bearing pressure is

$$p = \frac{SF \cdot m\,(g + a)}{A_{contact}}$$

**Example**

For the same 1.54 kg bottle with $a = 8\ \text{m/s}^2$, $SF = 2$, and a total ring contact area of $1.5 \times 10^{-4}\ \text{m}^2$ (for example, two tine faces, each about 3 mm by 25 mm):

$$p = \frac{2 \times 1.54 \times 17.81}{1.5 \times 10^{-4}} \approx 366\ \text{kPa}$$

**Output**

The ring sees about 0.37 MPa. Whether the ring survives this depends on the resin, wall thickness, temperature, and dwell time, so ring load tests on production bottles are standard practice [Inference].

#### Vacuum Holding on Cases and Cartons

The holding force of $n$ cups of effective diameter $d$ is

$$F_{vac} = n\,\Delta P\,\frac{\pi d^2}{4}$$

Porous corrugated board and shrink film leak, so the achievable $\Delta P$ is lower than on a smooth face and depends on the vacuum generator flow. Vendors typically recommend generous safety factors for shear loads and porous surfaces, and the exact values depend on the supplier [Unverified].

**Example**

A 12 kg case is lifted vertically with $a = 5\ \text{m/s}^2$, $SF = 2$, using 50 mm cups at $\Delta P = 60\ \text{kPa}$:

$$F_{req} = 2 \times 12 \times 14.81 \approx 355.4\ \text{N}$$



$$F_{cup} = 60000 \times \frac{\pi \times 0.05^2}{4} \approx 117.8\ \text{N}$$



$$n \geq \frac{355.4}{117.8} \approx 3.02 \Rightarrow 4\ \text{cups}$$

**Output**

Four cups are needed. Three cups would give about 353.4 N, which is just below the requirement. On dusty or leaky board, more cups or a foam pad with a higher-flow generator is typical.

#### Sloshing in Filled Containers

Liquid in a partly filled container oscillates during acceleration, which changes the load and can shift the centre of mass. For an idealised upright cylinder of radius $R$ and liquid depth $h$, the first sloshing mode has angular frequency

$$\omega_1^2 = \frac{g\,\xi_1}{R}\tanh\!\left(\frac{\xi_1 h}{R}\right), \qquad \xi_1 \approx 1.841$$

**Example**

For $R = 0.045\ \text{m}$ and $h = 0.2\ \text{m}$:

$$\omega_1^2 = \frac{9.81 \times 1.841}{0.045}\tanh(8.18) \approx 401\ \text{rad}^2/\text{s}^2$$



$$f_1 = \frac{\omega_1}{2\pi} \approx 3.19\ \text{Hz}$$

**Output**

Motion profiles with significant energy near 3 Hz can excite the liquid. Smoothing the acceleration profile (limited jerk) reduces the effect. Real bottles are not perfect cylinders and the fluid may be viscous or carbonated, so the formula is a first estimate only [Inference].

### Sensing and Verification

- **Vacuum level and flow**: a stable low pressure confirms a seal, while a pressure rise indicates a missed or leaking pick.
- **Jaw or finger position feedback**: the final gap identifies a missed container or a wrong size.
- **Container-present sensors** (photoelectric, capacitive, or inductive) at each head detect empty positions in a cluster.
- **Weight check** by force-torque sensor or in-line checkweigher detects missing, double, or underfilled containers.
- **Vision** finds container position, cap presence, orientation of cartons, and case flap state.
- **Gripper-level diagnostics** (cycle counters, pad wear alerts) help schedule maintenance on high-cycle lines.

### Cell Workflow

```mermaid
flowchart TD
    A[Container and format data] --> B{Neck support ring present?}
    B -- Yes --> C[Neck fork under support ring]
    B -- No --> D{Body stiff enough to clamp?}
    D -- Yes --> E[Body clamp with soft pads]
    D -- No --> F{Flat sealable top or face?}
    F -- Yes --> G[Vacuum cups or foam pad]
    F -- No --> H{Open wide mouth or ferrous can?}
    H -- Open mouth --> I[Internal mandrel or bladder]
    H -- Ferrous --> J[Magnetic gripper]
    H -- Neither --> K[Tulip sleeve, form-fit tray, or soft fingers]
    C --> L[Size force and verify clearance]
    E --> L
    G --> L
    I --> L
    J --> L
    K --> L
    L --> M[Add sensing: vacuum, position, presence, weight]
    M --> N[Test on real containers at line speed]
    N --> O{Meets success rate and hygiene requirements?}
    O -- No --> A
    O -- Yes --> P[Release to production and monitor wear]
```

### Example Code: Sizing Calculations

The sketch below reproduces the calculations above. Behaviour depends on the friction, geometry, and vacuum inputs, so results should be validated on physical containers.

```python
import math

G = 9.81  # m/s^2

def filled_mass(m_container_kg, rho_kg_m3, volume_l):
    return m_container_kg + rho_kg_m3 * volume_l / 1000.0

def clamp_force(mass, mu, accel, sf=2.0, n_contacts=2):
    """Normal force per pad for a friction body clamp."""
    return sf * mass * (G + accel) / (n_contacts * mu)

def neck_ring_pressure(mass, accel, contact_area_m2, sf=2.0):
    """Bearing pressure (Pa) on a support ring under a neck fork."""
    return sf * mass * (G + accel) / contact_area_m2

def cups_needed(mass, accel, dp_pa, cup_d_m, sf=2.0):
    """Return (required force, force per cup, cup count) for a vertical lift."""
    f_req = sf * mass * (G + accel)
    f_cup = dp_pa * math.pi * cup_d_m**2 / 4.0
    return f_req, f_cup, math.ceil(f_req / f_cup)

def slosh_freq_hz(radius_m, fill_h_m, xi1=1.841):
    """First sloshing mode of an idealised upright cylinder."""
    w2 = G * xi1 / radius_m * math.tanh(xi1 * fill_h_m / radius_m)
    return math.sqrt(w2) / (2 * math.pi)

def throughput(heads, t_cycle_s):
    return 60.0 * heads / t_cycle_s

m = filled_mass(0.04, 1000, 1.5)
print(f"Filled mass: {m:.2f} kg")
print(f"Body clamp: {clamp_force(m, 0.6, 8):.1f} N per pad")
print(f"Neck ring bearing pressure: {neck_ring_pressure(m, 8, 1.5e-4)/1000:.1f} kPa")
f_req, f_cup, n = cups_needed(12, 5, 60_000, 0.05)
print(f"Vacuum case lift: required {f_req:.1f} N, {f_cup:.1f} N per cup, {n} cups")
print(f"Sloshing first mode: {slosh_freq_hz(0.045, 0.2):.2f} Hz")
print(f"Cluster throughput: {throughput(12, 2.4):.0f} picks/min")
```

**Output**

```plaintext
Filled mass: 1.54 kg
Body clamp: 45.7 N per pad
Neck ring bearing pressure: 365.7 kPa
Vacuum case lift: required 355.4 N, 117.8 N per cup, 4 cups
Sloshing first mode: 3.19 Hz
Cluster throughput: 300 picks/min
```

### Specialized Contact Grippers for Packaging Materials

#### Needle Grippers for Porous Sheets and Inserts

Needle grippers use short, angled needles that penetrate a fibrous or porous material and hold it by a combination of friction and mechanical interlock. In packaging they suit:

- **Foam inserts and cushioning pads** that leak too much for vacuum.
- **Non-woven and felt sheets**, corrugated pads, and cardboard dividers.
- **Slip sheets** between pallet layers.

Design parameters are needle length, diameter, count, angle, and retraction stroke. Needles must not fully penetrate a sheet that sits on another sheet, and they must not contact food or product surfaces. Needle grippers are unsuitable for films, hygienic pharmaceutical packaging, or any surface where a puncture is a defect.

#### Bag and Sack Handling

Sacks combine high mass with deformable shape and porous cloth or paper. A **clamp plus vacuum** hybrid, or a **fork-and-clamshell** design, lets the bag's underside carry most of the weight while the clamp controls shape and stops sliding. Dust filters and flow capacity on the vacuum path are important because sack surfaces leak.

#### Pouch and Film Handling

Flat pouches are picked by **soft bellows cups** or **foam pads**, and a clamp or edge finger is often added to prevent flapping during motion. **Bernoulli grippers** can handle thin films where contact marks are unacceptable, but they provide very little lateral restraint, so guides or edge stops are needed.

### Failure Modes and Remedies

| Failure mode | Typical cause | Remedy |
| --- | --- | --- |
| Bottle dropped during transfer | Low friction from condensation, insufficient clamp force, jerky motion | Neck fork, higher-friction pads, smoother acceleration profile |
| Bottle body deformed or cap cracked | Clamp force too high, soft wall | Force limit, neck grip, wider pad area |
| Cup does not seal on cap | Knurled or domed cap, dirty surface | Bellows or foam cups, smaller cup, alternative grip location |
| Neighbouring containers knocked over | Pitch too small, tool too wide | Slimmer fingers, wider pick pitch, vision-guided sequence |
| Glass scratched or chipped | Hard jaws, sliding on release | Polymer pads, controlled release, pad inspection |
| Can dented | Sidewall clamp | Rim, base, or lid grip |
| Case slips on vacuum | Dusty or porous board, insufficient flow | Larger or more cups, foam pads, filters, higher-flow generator |
| Double pick of cartons | Static or sticking blanks | Air knife, cup pattern matching, weight check |
| Wrong format tooling mounted | Manual error during changeover | Coded change parts, recipe interlocks |
| Contamination | Hard-to-clean pockets, shedding foam | Hygienic design, wash-down rating, scheduled pad replacement |

### Selection Workflow

1. **Characterise the container**: material, wall thickness, mass empty and filled, neck finish, support ring, closure, surface finish, and whether it is pressurised.
2. **Characterise the process**: piece rate, lane or case layout, pitch changes, format count, and changeover frequency.
3. **Choose the grip feature**: neck, body, cap, base, rim, top face, or interior, avoiding labels and seals.
4. **Choose the gripper family** with the decision logic above, then size the force or vacuum with a safety factor.
5. **Design for hygiene and materials**: contact materials, washdown rating, and cleanability.
6. **Integrate sensing**: vacuum, position, presence, and weight verification.
7. **Test at line speed** on real containers across the full size range, including wet and worst-case conditions, and refine pad materials, pitch, and motion profiles.

**Conclusion**

Packaging grippers succeed by matching the grip to the container's strongest feature, protecting labels, closures, and surfaces, and remaining fast and flexible across formats. Neck forks and tulip sleeves dominate primary bottle handling, vacuum and foam pads dominate cartons and cases, and specialised needle or hybrid grippers fill gaps for porous inserts, sacks, and pouches. Force calculations set the minimum, but friction under real wet conditions, sloshing, pitch geometry, hygiene, and changeover practicality typically decide reliability in production.

**Related Topics**

- Tulip and sleeve gripper design for high-speed bottle cluster picking
- PET preform and blow-moulder outfeed handling
- Delta-robot cluster picking and pitch-changing mechanisms
- Vacuum generator selection (ejector versus blower) and porous-surface flow sizing
- Carton erecting, blank feeding, and flap-folding tooling
- Layer grippers and pallet pattern design for mixed cases
- Slip-sheet and foam-insert handling with needle and hybrid grippers
- Hygienic design standards and washdown-rated pneumatics (EHEDG, IP69K)
- Quick-change tooling and recipe-driven format management
- Checkweighing and inline inspection integration for packaging robots