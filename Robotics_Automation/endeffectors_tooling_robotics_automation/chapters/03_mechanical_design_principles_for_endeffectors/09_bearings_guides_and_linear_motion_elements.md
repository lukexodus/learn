## Bearings, Guides, and Linear Motion Elements


End-effectors (grippers, tool changers, compliance devices, spindles, welding torches) convert an actuator's motion into useful work at the robot flange. Nearly every one of them contains a **bearing** (which constrains rotation), a **guide** (which constrains translation to a single axis), or a **linear motion element** (which produces or transmits that translation). The quality of these elements sets gripping-force repeatability, positional accuracy, service life, and stiffness under the moment loads created by long fingers and off-center payloads.

### Design Context and Requirements

**Key Points**

- End-effector mechanisms are **mass-constrained**: every gram at the flange reduces robot payload and increases the moment on wrist axes.
- Finger loads are dominated by **moments**, not pure axial or radial force. A 5 N gripping force at a 100 mm finger offset generates $M = 5 \times 0.1 = 0.5\ \text{N·m}$ on the guide, which is often far larger than the force itself.
- Duty is typically **short-stroke, high-cycle, with frequent reversal**, which strongly influences bearing type selection and lubrication behavior.
- Environments vary widely: clean rooms, washdown food lines, weld spatter, machining coolant, and abrasive dust.

| Requirement | Design Consequence |
| --- | --- |
| Small package, high moment capacity | Cross-roller, T-slot, or dovetail guides; wide-span recirculating blocks |
| Short stroke (< 50 mm) | Non-recirculating elements (cross-roller, ball cages), because recirculating balls need travel to redistribute lubricant |
| High cycle rate | Low-friction elements, solid lubricants or sealed-for-life grease |
| Contamination | Sealed or plain bearings, wipers, positive-pressure air purge |
| Low mass | Aluminum bodies, hard-anodized running surfaces, polymer bearings |
| Repeatability of finger position | Zero-backlash guides, preload |

### Fundamentals of Constraint

A rigid body has six degrees of freedom (DOF). A linear guide must remove five and leave one translational DOF.

$$\text{DOF}_{\text{remaining}} = 6 - \text{constraints} = 1$$

**Exact constraint versus over-constraint.** Two parallel rails each constrain multiple DOF, and the redundant constraints fight each other when the rails are not perfectly parallel. Symptoms are binding, high friction, uneven wear, and preload variation. Countermeasures:

- Make one rail the **reference rail** (precisely ground and machined mounting shoulder) and the second a **floating rail** (loosely located and clamped after alignment).
- Use a single wide guide instead of a dual-rail pair where package allows.
- Use compliant or self-aligning block designs (for example, ball-and-socket or flexure mounts) for the secondary rail.

### Rolling-Element Linear Guides

#### Recirculating Profile Rail Guides

A carriage (block) rides on a hardened rail. Balls or rollers circulate through return paths inside the block, permitting unlimited stroke.

**Load paths.** Most profiled rails use a four-row, 45° contact arrangement (O-configuration), giving nearly equal load capacity in the radial, reverse-radial, and lateral directions, plus high moment capacity.

**Construction options**

- **Ball type:** lower friction, higher speed, lower stiffness.
- **Roller type:** higher stiffness and load capacity, higher friction, more sensitive to rail parallelism.
- **Miniature rails (widths of roughly 5 to 15 mm):** common in small parallel grippers.

**Preload classes** (manufacturer nomenclature varies, so verify against the catalog):

| Class | Typical Preload | Behavior |
| --- | --- | --- |
| Clearance / light | 0 to slight play | Lowest friction; some play |
| Light preload | ~1 to 3% of dynamic rating $C$ | Good balance for grippers |
| Medium preload | ~5 to 8% of $C$ | Higher stiffness, higher friction |
| Heavy preload | ~10 to 13% of $C$ | Highest stiffness; requires accurate mounting surfaces |

[Inference] The percentages above are representative values for many product families and vary by manufacturer and rail size.

#### Cross-Roller Guides

Two V-grooved tracks hold a cage of cylindrical rollers, with adjacent rollers oriented at 90° to each other. Each roller row carries load in only one direction, but together the arrangement handles loads and moments from all directions.

- Excellent stiffness and rigidity for their size
- Very flat and smooth motion, good for compact, precise grippers
- **Limited stroke:** the cage travels at half the speed of the moving table, so the stroke is limited by cage length
- **Cage creep:** the cage can drift with respect to the tables during vibration or with pneumatic hammering, and needs occasional recentering [Inference: depends on application dynamics]

#### Ball Bushings (Linear Bearings on Round Shafts)

Recirculating balls ride on a hardened, ground round shaft.

- Inexpensive, easy to mount, tolerant of some misalignment (self-aligning versions)
- Low moment capacity, since only line-contact or point-contact per ball track resists twisting
- The shaft can rotate, so the guide alone does not prevent rotation about the axis; a second shaft is required

**Rule:** pair two shafts spaced as far apart as practical, or add an anti-rotation feature.

#### Dovetail and T-Slot Slides

A trapezoidal male/female profile with sliding or roller contact.

- Very compact and stiff for the cross-section
- Sliding versions are simple but subject to stick-slip and wear
- Common in pneumatic parallel grippers with hard-anodized or nitrided surfaces

### Sliding (Plain) Guides

Plain guides use bushings or wear strips rather than rolling elements.

**Materials**

| Material | Notes |
| --- | --- |
| PTFE-lined composites | Low friction, self-lubricating, moderate load |
| Filament-wound or polymer (for example, PEEK, PA) | Corrosion resistant; suitable for washdown |
| Sintered bronze, oil-impregnated | Traditional, moderate speed |
| Hard-anodized aluminum on steel | Common in pneumatic gripper bodies |

**Pressure-Velocity (PV) Limit**

Plain bearing life is characterized by the product of contact pressure $P$ and sliding velocity $V$:

$$PV = P \cdot V \le PV_{\text{limit}}$$

where $P = F / A_{\text{proj}}$ (projected area) and $V$ is average sliding speed. Exceeding the limit causes overheating and accelerated wear.

**Advantages**: quiet, compact, tolerant of contamination and shock, low cost, no chattering under short strokes, and easy corrosion resistance. **Disadvantages**: higher and less predictable friction, stick-slip at low speeds, and wear-induced clearance growth.

### Rotary Bearings for End-Effectors

Rotating joints appear in wrist-mounted rotators, tool-changer locking rings, rotary grippers, spindles, and finger linkages.

#### Ball Bearings

- **Deep-groove:** radial-dominant loads, some axial
- **Angular contact:** combined loads; used in preloaded pairs for spindles
- **Thin-section (constant cross-section):** lightweight rotary joints, hollow-shaft wrist units

#### Roller and Needle Bearings

- **Needle bearings:** high radial capacity in tiny radial space; common in linkage pivots
- **Cross-roller slewing rings:** moment-rigid rotary stages for compact rotary end-effectors

#### Plain Rotary Bushings

Used in finger pivots and low-speed, oscillating joints, where rolling bearings suffer **false brinelling** (small-angle oscillation prevents lubricant film renewal and leaves fretting marks on raceways).

**Key Points on oscillating joints**

- For oscillation of a few degrees, prefer plain bushings, needle bearings with suitable lubrication, or flexure hinges.
- Rolling-element life equations assume continuous rotation and may not predict life under small oscillations.

### Linear Motion Elements (Actuation Side)

These elements convert rotation to linear motion or transmit linear force.

| Element | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Lead screw (ACME/trapezoidal) | Sliding thread | Self-locking (typically at low lead), low cost, quiet | Low efficiency (~20 to 50%), wear, backlash |
| Ball screw | Recirculating balls in thread | High efficiency (~90%), precise | Not self-locking; needs brake; noise, contamination sensitivity |
| Rack and pinion | Gear on toothed bar | Long stroke, simple | Backlash; requires preload/anti-backlash |
| Belt drive | Toothed belt | Fast, lightweight, long stroke | Elasticity, lower force |
| Cam and follower | Profile-defined motion | Repeatable, mechanically synchronized | Fixed profile |
| Wedge / toggle linkage | Force multiplication | High grip force from small actuator | Non-linear force–stroke |
| Pneumatic cylinder | Air pressure on piston | Simple, fast, compact | Compliance, no precise mid-stroke position |
| Voice coil / linear motor | Electromagnetic | Zero backlash, fast, force-controllable | Cost, heat, holding requires power |

**Screw efficiency.** For a power screw with lead angle $\lambda$ and friction angle $\phi = \arctan\mu$, the driving efficiency is approximately

$$\eta = \frac{\tan\lambda}{\tan(\lambda + \phi)}$$

Self-locking requires $\lambda < \phi$, which implies $\eta < 50\%$.

**Screw driving torque** (raising the load, thread friction only):

$$T = \frac{F \cdot d_m}{2}\tan(\lambda + \phi)$$

where $F$ is axial force and $d_m$ the mean thread diameter.

### Load and Life Calculations

#### Rolling Element Basic Rating Life

The standard L10 life formulation relates dynamic load rating $C$ to equivalent load $P$:

$$L_{10} = \left(\frac{C}{P}\right)^{p}\ \times\ \text{(reference distance or revolutions)}$$

with exponent $p = 3$ for ball elements and $p = 10/3$ for roller elements. Linear guide manufacturers define $C$ over a reference travel distance (commonly 50 km for ball guides and 100 km for roller guides, though this differs between manufacturers, so consult the catalog).

$$L_{10,\text{km}} = 50\left(\frac{C}{f_w \cdot P_{eq}}\right)^{3}$$

where $f_w$ is a load factor for shock and vibration (typically ~1.0 for smooth operation up to ~2 to 3.5 for heavy shock and vibration) [Inference: exact factor tables differ between vendors].

**Equivalent Load with Moments**

For combined loads on a single block:

$$P_{eq} = |F_R| + |F_L| + C_{\text{moment}}\left(\frac{M_P}{M_{P,\text{rated}}} + \frac{M_Y}{M_{Y,\text{rated}}} + \frac{M_R}{M_{R,\text{rated}}}\right)\cdot C$$

Vendor formulas vary in form. A common conservative alternative is the **combined-load check**:

$$\frac{F_R}{F_{R,\text{rated}}} + \frac{F_L}{F_{L,\text{rated}}} + \frac{M_P}{M_{P,\text{rated}}} + \frac{M_Y}{M_{Y,\text{rated}}} + \frac{M_R}{M_{R,\text{rated}}} \le 1$$

**Example: gripper finger guide sizing**

Given a parallel gripper with two fingers, each carrying a 100 mm long finger and a gripping force $F_g = 80\ \text{N}$ per finger, a single carriage (block) per jaw, and payload mass $m = 2\ \text{kg}$ at 100 mm from the guide centerline.

1. Moment from the gripping force at finger offset $e = 0.1\ \text{m}$:

$$M_g = F_g \cdot e = 80 \times 0.1 = 8\ \text{N·m}$$

2. Moment from payload weight (assuming the finger axis is horizontal, gravity acting perpendicular to the guide axis), shared by two fingers, and including a 3g peak acceleration:

$$F_p = \frac{m \cdot 3g}{2} = \frac{2 \times 3 \times 9.81}{2} \approx 29.4\ \text{N},\qquad M_p = 29.4 \times 0.1 \approx 2.94\ \text{N·m}$$

3. Total moment on one jaw guide (worst-case addition in the same plane):

$$M_{\text{total}} \approx 8 + 2.94 = 10.94\ \text{N·m}$$

4. If the selected block is rated at $M_{\text{rated}} = 25\ \text{N·m}$ (static moment), the utilization ratio is $10.94 / 25 \approx 0.44$. Applying a static safety factor of about 2 leaves the design marginal ($0.44 \times 2 = 0.88 < 1$).

**Output**

The finger guide utilization is approximately 44% of the rated moment, so the block is acceptable with a modest margin. Reducing finger length to 60 mm would scale the gripping moment proportionally.

**Conclusion of example.** Finger offset is the dominant design variable, so shortening fingers pays off more than upsizing the guide.

### Stiffness, Backlash, and Accuracy

**Stiffness.** Rolling contacts follow Hertzian behavior, so deflection is non-linear in load: for ball contact, $\delta \propto F^{2/3}$, and stiffness $k = dF/d\delta \propto F^{1/3}$. Preload moves the operating point onto the steeper part of the curve.

**Series stiffness.** The overall stiffness of a mechanism is limited by its weakest element:

$$\frac{1}{k_{\text{total}}} = \frac{1}{k_{\text{guide}}} + \frac{1}{k_{\text{housing}}} + \frac{1}{k_{\text{fastener joint}}} + \frac{1}{k_{\text{finger}}}$$

**Backlash.** Sources include guide clearance, screw or gear lash, and pin-joint clearance. Backlash contributes directly to finger position error and gripping-force loss upon direction reversal.

**Accuracy metrics**

| Metric | Definition |
| --- | --- |
| Straightness / flatness of travel | Deviation of carriage path from ideal line |
| Parallelism (running) | Deviation of the carriage top relative to the mounting base along the stroke |
| Repeatability | Scatter in returning to a commanded position |
| Pitch, yaw, roll error | Angular deviation of the carriage along travel (Abbe error multiplies these by finger length) |

**Abbe error.** A small angular error $\theta$ combined with offset $L$ between the measurement/reference axis and the point of interest yields a position error

$$\epsilon = L \sin\theta \approx L\theta$$

For long fingers, this means angular guide error amplifies into fingertip position error.

### Lubrication and Friction

**Lubrication regimes**

| Regime | Description |
| --- | --- |
| Boundary | Asperity contact, additive-dependent; typical of slow, short-stroke, reversing motion |
| Mixed | Partial film; transitional |
| Hydrodynamic / EHL | Full film; requires continuous relative motion at sufficient speed |

End-effector guides usually operate in boundary/mixed lubrication, because strokes are short and speeds low. This makes lubricant choice important.

**Lubricant options**

- **Grease (lithium or synthetic base):** standard for sealed-for-life gripper guides
- **Food-grade (NSF H1) lubricants:** for food, pharma, and packaging applications
- **Dry film / solid lubricants (PTFE, MoS₂, graphite):** where oils would contaminate the process (semiconductor, optics), or at temperature extremes
- **Lubrication-free polymer bearings:** self-lubricating composites

**Coulomb-plus-viscous friction model** (commonly used in control design):

$$F_f = F_c\,\text{sgn}(v) + b\,v$$

Stiction and Stribeck effects add more detail at low velocity [Inference: model choice depends on required control fidelity].

### Contamination, Sealing, and Environment

| Environment | Recommended Measures |
| --- | --- |
| Weld spatter / heat | Metal wipers, bellows or covers, heat-resistant seals, avoid polymer-only bearings above their limit |
| Machining coolant / chips | End seals plus scrapers, positive air purge, stainless-steel rails |
| Washdown (food) | Stainless components, H1 lubricants, sealed plain bearings, smooth crevice-free designs |
| Clean room | Low-particle lubricants, vacuum-compatible seals, integrated particulation control, optionally suction ports on the guide |
| Dust / abrasive | Sealed plain bearings or shielded cross-roller with wipers |
| Corrosive | Stainless steel, coatings (for example, black chrome), polymer rails |

**Common failure modes**

- **Brinelling / false brinelling:** dents from shock loads or fretting from micro-oscillation
- **Spalling / pitting:** subsurface fatigue at end of rated life
- **Abrasive wear:** contamination in the lubricant film
- **Corrosion / fretting corrosion:** in wet or reactive environments
- **Stick-slip and chatter:** insufficient lubricant, excessive preload, or stiffness in the drive
- **Crash damage:** collision loads well beyond static ratings, leading to permanent raceway damage

### Mounting and Alignment Practice

**Key Points**

- **Mounting surface quality:** ground or machined surfaces with flatness typically within a few micrometers per rail length; a rail follows the flatness of its base under bolt-down.
- **Reference edges:** use a machined shoulder for the master rail; press or wedge the rail against it before final torque.
- **Fastener torque and sequence:** tighten from the center outward or per vendor sequence to avoid bowing.
- **Parallelism of dual rails:** measure with a dial indicator on the carriage and adjust the floating rail until drag is smooth and even.
- **Thermal expansion:** mixed materials (steel rail on aluminum body) expand differently; on longer strokes allow one rail or block to float [Inference: significance depends on stroke length and temperature range].
- **Hard stops:** always design a hard stop or an elastic bumper at the end of travel so the carriage never hits the end cap.

**Example mounting sequence for a dual-rail gripper jaw**

1. Clean rail seats and inspect for burrs.
2. Seat the reference rail against the shoulder and fasten lightly.
3. Torque bolts progressively from one end to the other.
4. Place the second rail loosely and install the carriage(s).
5. Drive the carriage back and forth by hand while gradually tightening the second rail; stop adjusting once drag is uniform.
6. Verify lash and parallelism with a dial gauge.

### Selection Workflow

```mermaid
flowchart TD
    A[Define load case: forces, moments, stroke, speed, cycles] --> B{Stroke short and moment load high?}
    B -- Yes --> C[Cross-roller or dovetail guide]
    B -- No --> D{Contamination or washdown?}
    D -- Yes --> E[Sealed plain bearing or stainless profile rail]
    D -- No --> F[Profile rail with recirculating balls]
    C --> G[Check combined load ratio and L10]
    E --> G
    F --> G
    G --> H{Meets life, stiffness, accuracy?}
    H -- No --> I[Increase size, add preload, shorten finger offset]
    I --> G
    H -- Yes --> J[Select lubrication, seals, mounting, hard stops]
```

**Comparison summary**

| Guide Type | Moment Capacity | Friction | Stroke | Contamination Tolerance | Relative Cost |
| --- | --- | --- | --- | --- | --- |
| Profile rail (ball) | High | Low | Unlimited | Moderate (with seals) | Medium |
| Profile rail (roller) | Very high | Medium | Unlimited | Moderate | High |
| Cross-roller | Very high (compact) | Very low | Limited by cage | Low to moderate | High |
| Ball bushing + shaft | Low | Low | Unlimited | Moderate | Low |
| Dovetail / T-slot (plain) | High | Medium to high | Short | High | Low to medium |
| Plain bushing + shaft | Low to medium | Medium | Unlimited | High | Low |
| Air bearing | Moderate | Near zero | Unlimited | Requires clean air | Very high |
| Flexure | Low | Zero (no sliding) | Very short (sub-mm to few mm) | Excellent | Medium |

### Flexure Guides and Compliant Elements

Flexures use elastic deformation instead of sliding or rolling.

- **No friction, no backlash, no wear, no lubrication:** ideal for micro-grippers and precision force-sensing
- **Limited travel:** typically a small fraction of the flexure length
- **Parallelogram (four-bar) flexure:** near-linear motion with a small parasitic vertical shift

**Flexure hinge stiffness** (simple beam approximation, notch or leaf):

$$k_\theta = \frac{E\,I}{L},\qquad I = \frac{b\,t^{3}}{12}$$

where $E$ is Young's modulus, $b$ the width, $t$ the thickness, and $L$ the length. Stress must remain below the fatigue endurance limit for high-cycle operation.

### Practical Design Guidelines

**Key Points**

1. **Minimize finger offset.** Moment scales linearly with offset; cut it before upsizing the guide.
2. **Span the guide.** Carriage spacing (block-to-block or bushing-to-bushing) multiplies moment capacity. Use two widely spaced carriages instead of one.
3. **Avoid over-constraint.** One reference, one floating.
4. **Preload deliberately.** Light preload for smooth motion; heavier only where stiffness is a requirement and mounting surfaces allow.
5. **Match the bearing to the motion.** Oscillating joints suit plain or needle bearings; recirculating guides suit long, continuous travel.
6. **Provide serviceability.** Grease ports, replaceable wear strips, accessible fasteners.
7. **Protect against crash loads.** Breakaway couplings, overload clutches, and collision sensors upstream of the guide.
8. **Treat rated load as a system property.** Housing stiffness and bolt pattern often limit the real performance below the catalog rating.
9. **Verify with test.** Measure friction, play, and repeatability on prototypes; models simplify contact and lubrication behavior, and real behavior may vary.

### Worked Example: Screw-Driven Linear Gripper

**Specification.** Stroke 40 mm per jaw, gripping force 100 N per jaw, ball screw of lead $l = 2\ \text{mm}$ per rev driving both jaws via left/right threads, efficiency $\eta = 0.85$.

**Required motor torque (ideal + efficiency):**

Force per jaw is 100 N, so the total axial force at the screw when both jaws grip against a workpiece is $2 \times 100 = 200\ \text{N}$ (opposing loads on opposite threads largely cancel in a symmetric grip, so the effective screw axial load can be substantially lower depending on the mechanism arrangement) [Inference: depends on mounting of the nut pair and the bearing arrangement].

Using the conservative case of 200 N at the nut:

$$T = \frac{F \cdot l}{2\pi\,\eta} = \frac{200 \times 0.002}{2\pi \times 0.85} \approx 0.075\ \text{N·m}$$

**Speed.** Closing 40 mm per jaw (80 mm relative) in 0.2 s would need a screw travel of 40 mm per side at 0.2 s, i.e., 200 mm/s, giving

$$n = \frac{v}{l} = \frac{0.2\ \text{m/s}}{0.002\ \text{m/rev}} = 100\ \text{rev/s} = 6000\ \text{rpm}$$

**Output**

Approximately 0.075 N·m at 6000 rpm, with peak torque higher for acceleration. A motor and gearhead can then be selected with appropriate margin.

**Guide check.** Each jaw is carried by a miniature profile-rail carriage; the moment from a 100 N grip at a 60 mm finger offset is $M = 100 \times 0.06 = 6\ \text{N·m}$, which is compared to the carriage's rated moment in the same combined-load check shown earlier.

**Conclusion.** Screw sizing is dominated by lead and speed, while guide sizing is dominated by finger offset and moment loads. Both must be checked independently.

### Common Pitfalls

- Selecting by axial or radial load rating alone and ignoring moment ratings
- Using recirculating ball guides on very short strokes without lubricant-redistribution provisions
- Over-tightening dual rails and creating a binding, over-constrained mechanism
- Assuming catalog life applies to oscillating, shock-loaded, or contaminated conditions
- Neglecting thermal growth between dissimilar materials
- Omitting hard stops, so the carriage strikes the end cap at full speed
- Ignoring the stiffness of the mounting structure

### Related Topics

- Pneumatic and electric gripper actuation mechanisms
- Compliance devices (remote center compliance, passive floating heads)
- Tool changer locking mechanisms and coupling accuracy
- Flexure design and compliant mechanism synthesis
- Lubrication selection for cleanroom, food, and vacuum environments
- Structural design and stiffness optimization of gripper bodies
- Collision protection and breakaway devices
- Condition monitoring and predictive maintenance of guides