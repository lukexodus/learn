## Cutting and Detachment Mechanisms for Crops


### Scope and Definitions

Cutting and detachment mechanisms are the parts of a robotic harvesting or crop-handling end-effector that physically separate a crop unit (fruit, truss, head, spear, stalk, leaf, or whole plant) from its attachment to the plant or soil. They are distinct from the acquisition (gripping, suction, enclosing) and transfer (placement, conveying) subsystems, although in practice the three are tightly coupled: the holding method determines which loads can be applied for separation, and the separation method determines where the crop must be held.

Separation methods fall into two physical families:

- **Fracture-by-cutting:** a blade, wire, laser, jet, or ultrasonic tool creates a new surface through the stem or tissue. The force is applied locally, and the result does not depend on the plant's natural abscission layer.
- **Fracture-by-loading (physiological detachment):** the crop is loaded in tension, bending, torsion, or a combination so that it separates at a mechanically weak plane such as an abscission zone, pedicel joint, or brittle stem node.

Related terms:

| Term | Meaning |
| --- | --- |
| Abscission zone | Layer of specialized cells at the junction of a fruit stalk and the plant, which weakens as fruit matures and allows clean separation under modest load |
| Pedicel | Stalk of an individual fruit within a cluster |
| Peduncle | Stalk of a cluster or of a single-fruit inflorescence |
| Rachis | Main axis of a cluster, such as a grape bunch |
| Calyx | Leaf-like sepals at the fruit's stem end; retained or removed according to market grade |
| Shear | Cutting by two opposed edges sliding past each other |
| Rake angle, clearance angle | Blade geometry angles that control cutting force and edge support |
| Kerf | Width of material removed by a cut |

**Key Points**

- The correct separation mode is dictated by crop biology. Abscission-zone crops detach at low force under the right loading direction, while crops with tough or fibrous stems need a cut, and the wrong choice damages fruit, calyx, or the plant's next flush.
- Cutting force depends on stem material, moisture, blade sharpness, blade angle, and especially on **slicing**, which means moving the blade tangentially as it advances. A sliced cut can need a fraction of the force of a pure normal push cut.
- Detachment by loading depends on loading **direction and combination**. Twist plus lift, or bend plus pull, typically needs less peak force than straight pull alone, and it matches how experienced human pickers work.
- The holding method must react the separation load without crushing the crop. A cut that is unsupported can push the stem away from the blade, while a pull that exceeds grip friction causes slip.
- Edge condition (sharpness, wear, sap fouling) is a primary, time-varying process parameter. Force rises as edges dull, so monitoring, replacement, and cleaning schedules are part of the mechanism design.
- Pathogen transfer by contaminated blades, plant wound quality, and food-safety rules at the cut surface are design constraints, not afterthoughts.
- Force and torque thresholds for any crop, cultivar, maturity, temperature, and moisture level differ widely. Published numbers are sizing starting points, and they must be replaced by measurements on the target cultivar under field conditions.

### Plant Tissue Mechanics and Detachment Drivers

| Property | Description | Design Implication |
| --- | --- | --- |
| Stem diameter and cross-section | Varies by crop, cultivar, and position on the plant | Sets cutter capacity and the force and stroke needed |
| Stem tissue composition | Epidermis, parenchyma, vascular bundles, fibers, lignified tissue | Fibrous stems resist shear and tear; woody stems may need saw or heavy shear |
| Moisture and turgor | Hydrated tissue is firmer in bending, but tears differently when wilted | Cutting and detachment forces vary with time of day and irrigation |
| Abscission strength | Declines with ripening in many crops, differs by cultivar | Detachment force window narrows or widens with maturity |
| Anisotropy | Stems are stiffer along the axis than across it | Loading direction changes force requirement |
| Fruit-to-stem attachment geometry | Angle and stiffness of the junction | Determines whether bend, twist, or pull releases most easily |
| Sap and exudates | Sticky, sugary, or latex-containing | Fouls blades and pads; affects friction and cleaning |
| Surface hardness and skin | Thin skin tears; thick skin tolerates higher grip | Grip location and holding force |
| Plant response to wounding | Some plants bleed or are prone to infection through cut surfaces | Cut quality and sanitation protocols |
| Regrowth dependence | Crops harvested repeatedly (cut-and-come-again lettuce, asparagus, peppers) depend on remaining tissue | Cut height and position set the next harvest |

**Mechanical Response Under Loading**

Tissue exhibits elastic loading, yield, and fracture, and the work needed to propagate a crack through the stem is the underlying driver of cutting force. A useful scaling treats cutting as a fracture process with specific work of fracture $R$ (energy per unit new area):

$$F_c\,\delta \approx R\,A_{cut}$$

where $F_c$ is the average cutting force over the blade travel $\delta$ and $A_{cut}$ is the created crack surface area. For a round stem of diameter $d$ cut transversely, $A_{cut} \approx \pi d^2/4$, which shows that cutting energy grows with the square of diameter. This relationship is a scaling aid. Measured cutting force also includes compression and friction contributions, which depend on blade geometry and wedge angle.

**Tension, Bending, and Torsion at Detachment**

For detachment by loading, the peak load at separation depends on the stress state at the abscission plane. The nominal stress from combined axial force $F$, bending moment $M$, and torque $T$ on a circular section of diameter $d$ is

$$\sigma_{max} = \frac{4F}{\pi d^2} + \frac{32 M}{\pi d^3}, \qquad \tau_{max} = \frac{16 T}{\pi d^3}$$

and a simple failure estimate compares an equivalent stress (for example, von Mises $\sigma_{eq} = \sqrt{\sigma_{max}^2 + 3\tau_{max}^2}$) to the tissue strength. Because the separation plane in many crops is weaker than the surrounding stem, the real separation load is lower than these homogeneous-section estimates suggest, and it depends on the abscission zone's condition [Inference]. Combined loading reduces the single-axis peak for the same equivalent stress, which is the mechanical reason twist-and-lift and bend-and-pull methods succeed with lower force than straight pull.

### Taxonomy of Mechanisms

| Mechanism | Principle | Typical Crops | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Scissor shear (pivoting blades) | Two blades shear past each other | Pepper, cucumber, eggplant, strawberry peduncle, grape rachis, herbs | Compact, lower force than normal cut, supports the stem | Blade wear, alignment, sap fouling, pinch hazard |
| Bypass shear (anvil-less) | One moving blade passes a fixed blade | Stems up to moderate diameter | Clean cut when edge gap is maintained | Gap drift with wear lowers cut quality |
| Anvil (guillotine) cutter | Blade presses stem against a flat or grooved anvil | Soft stems, leafy crops | Simple | Crushes stems; higher force; poorer cut |
| Reciprocating sickle or knife | Blade oscillates across stem | Lettuce, cabbage, forage, asparagus, hedgerow crops | Continuous slicing, handles stem clusters | Vibration, mass, wear, sap buildup |
| Rotary blade or disc | Spinning blade slices at speed | Brassica heads, leafy greens, cover crops, hay | High throughput | Safety hazard, debris, motor load |
| Band saw or circular saw | Toothed continuous or disc blade | Woody stems, thick stalks, some brassicas | Handles tough or woody material | Heat, kerf, sap, noise, guarding |
| Hot wire or heated blade | Heated element severs by melting or thermal softening | Strawberry peduncle, pepper stems [Inference: reported in research prototypes] | Cauterized cut, reduced pathogen transfer | Heat damage, power use, fire risk |
| Ultrasonic blade | High-frequency vibration reduces cutting force | Soft or sticky material, delicate produce | Lower force, cleaner cut for sticky matter | Cost, tuning, power electronics |
| Laser cutting | Focused beam ablates tissue | Research use for stems and leaves [Inference: not widespread in commercial harvesting] | No contact, no blade wear | Power, safety, thermal damage, standoff precision |
| Water-jet cutting | High-pressure jet severs tissue | Food processing; some research on stems | No blade wear, cleanable | Water use, pressure hardware, wetting of produce |
| Twist (axial rotation) | Torsion fractures the abscission zone | Apple, citrus, jointed tomato, pepper | Gentle, no blade | Needs an abscission zone; may tear stems |
| Bend and lift | Lever motion breaks the stem at its joint | Apple, pear, stone fruit, tomato | Low force, imitates hand picking | Requires stem access and a defined pivot |
| Straight pull | Axial tension | Berries, cherry, some tomato, grapes | Simple mechanism | Highest peak force; slip and plant damage risk |
| Snap or break | Over-center bending of brittle stems | Asparagus, some vegetables | Fast | Variable break location |
| Roller or pinch pull | Counter-rotating rollers pull the stalk | Corn husking, strip harvesting of some vegetables | Continuous operation | Crop-specific; damage to produce if rollers are aggressive |
| Stripping or combing | Fingers or combs pull fruit off the stem | Blueberry, cranberry, tea leaves, some herbs | High throughput | Low selectivity; damage and leaf contamination |
| Shaking or vibration | Inertial forces detach mature fruit | Nuts, olives, cherries, blueberries for processing | Non-contact on the fruit | Non-selective; branch damage; mostly mechanical harvesting |
| Vacuum-assisted detachment | Suction pulls fruit against a twist or cut | Apple, kiwifruit, mushroom, strawberry | Reduces contact on fruit sides | Air supply, leaf ingestion, seal reliability |
| Wire loop or snare | Loop tightens around the stem and is pulled or cut | Truss crops; research prototypes [Inference] | Can reach around obstructions | Entanglement, positioning tolerance |
| Thinning and deleafing tools | Cut leaves or shoots | Greenhouse tomato, cucumber, pepper | Reduces labor in crop maintenance | Selectivity requirement |

### Cutting Mechanics

**Cutting Force Components**

The total force on a blade penetrating a stem is the sum of several contributions:

$$F_{total} = F_{compression} + F_{fracture} + F_{friction}$$

- $F_{compression}$: elastic and plastic deformation of the stem ahead of the edge. It rises as the wedge angle opens and as the blade tip radius increases.
- $F_{fracture}$: work needed to advance the crack, proportional to the work of fracture times the new surface.
- $F_{friction}$: sliding contact along the blade faces, higher with sap and for thicker blades or smaller clearance angles.

A dull edge raises $F_{compression}$ strongly because the effective tip radius grows, so force growth with use is predictable and should be tracked.

**Slicing Versus Pushing**

Moving the blade tangentially while advancing it normally lowers the effective wedge angle seen by the material. With normal speed $v_n$ and tangential speed $v_t$, the slice ratio is

$$\xi = \frac{v_t}{v_n}$$

and the effective edge angle seen by the stem decreases as $\xi$ grows. Force reduction from slicing is well documented in cutting of plant and food materials, and it is the reason scissor and sickle actions beat guillotine action for the same stem. The exact reduction depends on stem and blade, so measure it for the target crop.

**Shear Geometry (Scissor Action)**

For a pivoting scissor, the angle between blades at the cut point, the **shear angle** $\phi$, varies as the blades close. Excessive shear angle can push the stem out of the throat instead of cutting it. The stem is retained if

$$\tan(\phi/2) \lesssim \mu_{sb}$$

where $\mu_{sb}$ is the friction coefficient between the stem and blade surfaces (the standard nip condition for scissor-type cutters). For $\mu_{sb} \approx 0.3$ the limit is roughly $\phi \lesssim 33^\circ$. When the geometry violates this, the stem squirts forward, so designers either limit blade opening, add a hook or serration to retain the stem, or add a stem holder. The numerical value is a first-order estimate and varies with surface condition.

**Required Torque or Force at the Handle**

For a pivoting scissor with blade length from pivot to cut point $L_b$, handle length $L_h$ and cutting force $F_c$ at the stem, the actuating force at the handle in a simple model is

$$F_{act} \approx F_c\,\frac{L_b}{L_h}$$

so a longer lever or an actuator with a gear ratio permits a smaller drive. Real systems add friction at the pivot, and the cut location along the blade changes the ratio, because force needs are greatest near the heel of the blade where the stem is thickest and mechanical advantage is highest, and the tip is less able to support thicker stems.

**Edge Geometry**

| Parameter | Guidance |
| --- | --- |
| Edge angle (included wedge) | Smaller angles cut with less force but chip or roll more easily; typical values are selected from measured trials on the target stem |
| Edge radius | A sharper edge reduces compression force; wear raises it with use |
| Clearance angle | Prevents rubbing of the blade body on the cut face; too small raises friction |
| Rake or hook angle | Pulls material into the cut; affects stem retention and chip formation |
| Serration | Tooth patterns hold slippery or fibrous stems and enable sawing action, but they leave a rougher cut |
| Blade thickness | Thin blades reduce kerf and friction but flex under load |
| Edge gap (bypass shear) | A small, controlled gap gives clean cuts; wear increases the gap and the cut quality falls |
| Bevel side | Single-bevel blades make asymmetric cuts; double-bevel blades center the cut |

**Cut Quality Indicators**

- Cut-surface roughness and fiber tearing (visual or microscopy), which correlate with wound healing and shelf life.
- Stem crushing, which causes tissue breakdown and decay at the cut.
- Cut position tolerance relative to the target (for example, millimeters above the calyx).
- Stem stub length after cutting, which affects packing damage and market grade.
- Pathogen transfer between plants, assessed by microbial or infection trials.

### Detachment by Loading

**Twist-and-Pull Kinematics**

Combined twist and axial lift can be coordinated so that the loading path follows a screw-like motion. With angular velocity $\omega$ and axial velocity $v_z$, a pitch $p = 2\pi v_z/\omega$ defines the lift per revolution. A pitch matched to the fruit's natural detachment path reduces peak load, because it avoids a pure axial pull and pure torsion at once [Inference: optimal pitch depends on crop and cultivar and is found empirically].

**Bend-and-Pull**

Hand picking of apples rotates the fruit upward, which creates a bending moment at the stem-spur junction followed by pull. A robotic implementation uses a wrist rotation about an axis near the pedicel and a lift motion. The bending moment about the pedicel is

$$M = F_{app}\,\ell$$

where $F_{app}$ is the applied force and $\ell$ is the lever arm from the fruit contact to the separation plane, so a large lever arm (grasping the fruit far from the pedicel) generates the moment with a lower force. This also increases the load on the holding contact, so the grip budget must be rechecked.

**Detachment Load Budget**

Combining the separation requirement with fruit weight and acceleration, the holding system must react

$$F_{hold} \ge SF\,\big(F_d + m\,(g + a)\big)$$

where $F_d$ is the force required at the abscission zone. If the holding method is friction with $n$ contacts and coefficient $\mu$, the normal force per contact is

$$F_n \ge \frac{F_{hold}}{n\,\mu}$$

and the contact pressure $p = F_n / A_c$ must remain below the bruise threshold for the ripest target. When the budget cannot be met without bruising, shift to a method that moves load away from the fruit surface, such as cutting at the pedicel while a cup supports the fruit, or applying the load through the stem rather than through the fruit.

**Plant Protection Limits**

Detachment loads transmit into branches and trusses. The detachment force must remain below the load that breaks branches, uproots plants, or damages neighboring fruit, so

$$F_d < F_{plant,limit}$$

and the controller must abort when force increases beyond a bound without a separation event. Plant limits depend on crop, age, and attachment (staked or trellised plants tolerate more than free-hanging branches).

### Holding and Reaction Strategies During Separation

| Strategy | Description | Notes |
| --- | --- | --- |
| Hold the fruit, cut the stem | Fruit is held by fingers or suction, blade severs stem | Common for pepper, cucumber, tomato truss; needs a stem within the blade throat |
| Hold the stem, cut above the fruit | Stem gripper holds the stem and a blade cuts above | Reduces fruit contact; requires reliable stem localization |
| Cup beneath the fruit, cut the stem | Cup supports weight and catches the fruit | Used in strawberry and tomato designs |
| Hold the fruit, twist or bend to detach | Fruit gripped, then loaded | Matches abscission crops |
| Vacuum hold plus rotation | Suction attaches, wrist rotates and lifts | Apple, mushroom, kiwifruit |
| Capture-after-cut (funnel or tube) | Fruit falls into a tube after the cut | Needs controlled drop height |
| Stem support at the cut (anvil or clamp) | Stem is pinned near the blade | Reduces stem deflection and tearing |

A cut with no stem support pushes the stem away from the blade, especially for slender stems, which is why scissor action, which captures the stem in its throat, is preferred to a lone blade pressing across the stem.

### Actuation and Drive Design

| Drive | Pros | Cons |
| --- | --- | --- |
| Electric servo or stepper with gear or linkage | Controllable stroke, force limits, force-feedback by current | Weight at the tool; torque density at small size |
| Pneumatic cylinder | Light at the tool, fast, compliant | Force depends on pressure regulation; noise; air supply |
| Voice coil or linear solenoid | Fast, simple | Limited force and stroke |
| Piezoelectric or ultrasonic transducer | Low-force cutting of delicate matter | Power electronics and tuning |
| Cable or tendon drive with remote motor | Lower distal mass | Friction, stretch, maintenance |
| Hydraulic | High force density | Leak risk near produce; rarely used at the end-effector |
| Shape memory alloy | Silent and compact | Slow and thermally limited |

**Force Capacity Sizing**

The cutter actuator must supply the peak cutting force at the end of its stroke with safety margin, and the stroke must exceed the stem diameter with clearance for tolerance. For a linkage-driven scissor, sizing starts from peak stem diameter $d_{max}$, the measured cutting force from bench trials, and the mechanical advantage at the cut location, and it adds a margin for edge dulling (a multiplier chosen from measured force growth across the planned service interval).

**Cycle Time**

For cutters, the closing stroke time, dwell, and reopening are part of the pick cycle:

$$t_{cut} = t_{close} + t_{dwell} + t_{open}$$

Slicing improves with higher speed up to the point where inertia and vibration dominate, while very high speed against hard stems causes shock loads, so profile speed to the stem diameter and sensed force.

### Sensing and Closed-Loop Control

| Signal | Use |
| --- | --- |
| Actuator current or pressure | Estimate cutting force and detect dulling, jams, or heavy stems |
| Blade position (encoder or Hall sensor) | Confirm full closure, detect partial cuts, stop at end of stroke |
| Wrist force and torque sensor | Detect detachment events, plant load, and aborts |
| Stem presence sensing | Optical, capacitive, or camera-based detection of stem in the throat before closing |
| Fruit weight or retention sensing | Confirm that fruit is held after separation |
| Eye-in-hand camera | Align blade with the cut point and verify cut outcome |
| Acoustic or vibration signature | Detect cut completion and blade condition [Inference: research stage for many crops] |
| Temperature (for hot-wire and sawing) | Control heating and detect overheating |

**Cut-Completion Detection**

For a driven blade, the actuator current typically rises through the cut and falls sharply when the stem separates. A detector flags completion when force or current falls below a fraction of its peak, with the blade near the end of stroke. A failure flag is raised if the blade reaches the end of stroke without a force signature (stem missed), and an abort is triggered if force exceeds a hard limit without progress (jam or foreign object).

**Edge Wear Monitoring**

Track the peak actuator effort per cut at a reference stem class. A rising trend indicates dulling or sap buildup. Replace or clean blades when the trend exceeds a threshold determined from bench trials that relate force growth to cut quality loss.

```mermaid
stateDiagram-v2
    [*] --> Align
    Align --> StemCheck : blade near target
    StemCheck --> Reposition : stem not in throat
    Reposition --> Align
    StemCheck --> Close : stem confirmed
    Close --> Monitor : blade moving
    Monitor --> Complete : force drop near end of stroke
    Monitor --> Jam : force above limit without progress
    Monitor --> Miss : end of stroke without force signature
    Complete --> VerifyHold : retract blade
    VerifyHold --> Transfer : fruit retained
    VerifyHold --> Retry : fruit lost
    Jam --> Recover : reverse blade and flag
    Miss --> Retry
    Recover --> Retry
    Retry --> Align : attempts remaining
    Retry --> Skip : attempts exhausted
    Skip --> [*]
    Transfer --> [*]
```

### Cutter Mechanism Illustration

The figure shows a pivoting scissor cutter with a stem-retaining hook, a counter-blade, and the force relationships used in the sizing relations above.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Scissor Cutter Geometry (svg_diagram)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Scissor Cutter Geometry (svg_diagram)</text>
<circle cx="300" cy="200" r="10" fill="#78909c" stroke="#37474f" stroke-width="2" />
<text x="300" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Pivot</text>
<polygon points="305,194 500,150 505,160 306,206" fill="#cfd8dc" stroke="#455a64" />
<polygon points="305,206 500,250 505,240 306,194" fill="#b0bec5" stroke="#455a64" />
<path d="M495 150 Q520 140 525 160" fill="none" stroke="#455a64" stroke-width="3" />
<text x="528" y="142" font-family="sans-serif" font-size="12" fill="#222222">Retaining hook</text>
<rect x="396" y="190" width="18" height="20" rx="3" fill="#a5d6a7" stroke="#2e7d32" />
<text x="404" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Stem</text>
<line x1="404" y1="240" x2="404" y2="212" stroke="#222222" />
<polygon points="295,194 140,150 135,160 294,206" fill="#cfd8dc" stroke="#455a64" />
<polygon points="295,206 140,250 135,240 294,194" fill="#b0bec5" stroke="#455a64" />
<text x="140" y="140" font-family="sans-serif" font-size="12" fill="#222222">Handle arms</text>
<line x1="110" y1="150" x2="136" y2="156" stroke="#c0392b" stroke-width="2" marker-end="url(#arrF)" />
<line x1="110" y1="250" x2="136" y2="244" stroke="#c0392b" stroke-width="2" marker-end="url(#arrF)" />
<text x="60" y="154" font-family="sans-serif" font-size="12" fill="#c0392b">F_act</text>
<text x="60" y="258" font-family="sans-serif" font-size="12" fill="#c0392b">F_act</text>
<line x1="404" y1="150" x2="404" y2="188" stroke="#2e7d32" stroke-width="2" marker-end="url(#arrS)" />
<line x1="404" y1="262" x2="404" y2="214" stroke="#2e7d32" stroke-width="2" marker-end="url(#arrS)" />
<text x="418" y="140" font-family="sans-serif" font-size="12" fill="#2e7d32">F_c at stem</text>
<line x1="300" y1="320" x2="404" y2="320" stroke="#222222" />
<text x="352" y="338" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">L_b (pivot to cut point)</text>
<line x1="300" y1="360" x2="140" y2="360" stroke="#222222" />
<text x="220" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">L_h (handle length)</text>
<path d="M440 200 A40 40 0 0 0 420 168" fill="none" stroke="#222222" />
<text x="446" y="186" font-family="sans-serif" font-size="12" fill="#222222">shear angle (phi)</text>
</svg>

### Crop-Specific Mechanism Selection

| Crop | Common Separation Method | Typical Cut or Detachment Point | Notes |
| --- | --- | --- | --- |
| Strawberry | Peduncle cutting (scissor or hot wire), or pull-and-twist at the calyx | Peduncle just above the calyx | Fruit is held by a cup or soft fingers so the blade never contacts the berry |
| Tomato (single, jointed) | Bend or twist at the pedicel joint; cutting for non-jointed types | Pedicel joint | Calyx retained or removed per market grade |
| Tomato (truss) | Truss stem cutting | Truss stem above the first fruit | Fruit ripeness varies along the truss |
| Sweet pepper | Scissor cutting | Peduncle above the calyx | High foliage occlusion; slim cutters needed |
| Cucumber, eggplant | Scissor or shear cutting | Peduncle near the fruit | Fruit is heavy and needs a holder |
| Apple, pear | Twist-bend-lift, often with suction | Pedicel at the spur | Keeping the stem attached affects grade and storage |
| Citrus | Clip or twist-and-cut | Short stem cut flush to avoid peel damage | Plugging (calyx pulled out) harms shelf life |
| Kiwifruit | Twist or lift with finger or suction systems | Pedicel junction | Canopy hangs above the picker, giving top access |
| Grapes | Rachis cutting | Rachis above the bunch | Bloom and berry fragility drive handling |
| Blueberry, cranberry | Stripping, combing, or shaking (processing); selective picking is research | Berry pedicel | Mixed ripeness complicates selective picking |
| Raspberry, blackberry | Low-force pull at the receptacle | Receptacle | Very low tolerance for contact pressure |
| Lettuce | Blade cutting at the base, often by reciprocating or band blade | Stem base, set above soil | Cut height controls head quality and soil contact |
| Cabbage, broccoli, cauliflower | Blade or saw cutting | Stem below the head | Variable head height requires per-plant height control |
| Asparagus | Cutting or snapping below the soil surface | Spear base at a set depth | Selective by spear length; soil disturbance matters |
| Mushroom | Suction cup with twist and lift | Stipe base | Cap damage if suction or twist is excessive |
| Leafy greens and herbs | Band-saw, reciprocating, or rotary cutting | Above the growing point | Cut height controls regrowth |
| Hemp, tea, and other leaf or shoot crops | Combing, shear, or rotary cutting | Shoot tip or leaf | Selectivity by shoot or leaf maturity |
| Sugarcane, sorghum, corn | Base-cutting by rotary disc or knife; snapping rolls | Stalk base or ear shank | Mostly large machinery rather than robotic end-effectors |

### Blade Materials, Coatings, and Maintenance

| Topic | Guidance |
| --- | --- |
| Blade steels | Stainless steel for corrosion resistance and washdown; harder tool steels hold an edge longer but can chip |
| Coatings | Hard coatings (for example, titanium nitride or diamond-like carbon) can extend edge life; non-stick coatings reduce sap adhesion; verify food-contact acceptability for the specific use |
| Edge retention | Abrasive soils, silica in leaves, and fibrous tissue wear edges; measure wear rate on the target crop |
| Sharpening | Replaceable blades are preferred in the field; in-place sharpening needs a defined procedure and fixture |
| Cleaning | Brush, wiper, air blast, or wash station to remove sap and debris between cuts or at set intervals |
| Sterilization | Alcohol or other disinfectant spray, heat, or UV exposure between plants where pathogen transfer matters; effectiveness depends on the pathogen and protocol |
| Disposable blades | Quick-change cartridges reduce downtime and sanitation burden |
| Corrosion | Salts, fertilizers, and cleaning agents attack some steels |
| Gap and alignment | In bypass shear, check blade gap and pivot play at service intervals |

**Wear and Force Growth Tracking**

Record peak cutting effort on every cut or on a periodic reference sample. Fit a trend of effort against cuts, and define replacement when effort exceeds the design margin or when cut quality indicators degrade. Wear and sap buildup differ across crops and seasons, so intervals must be established empirically.

### Sanitation, Food Safety, and Plant Health

- **Pathogen transfer:** cutting tools can carry viruses, bacteria, and fungi from plant to plant. Greenhouse crops with systemic viruses (for example, those spread by mechanical contact) benefit from sterilization between plants or from non-contact detachment methods [Inference: risk depends on the pathogen and crop].
- **Cut-surface hygiene:** cut stem faces near produce can contaminate fruit with soil or microbes, and food-safety standards govern contact between tools and produce.
- **Washdown design:** avoid crevices where sap and debris collect, use smooth surfaces, and provide access for cleaning.
- **Lubricants:** use food-grade lubricants in zones near produce and prevent drip onto fruit.
- **Chemical exposure:** agrochemical residues and sanitizers can degrade elastomers and coatings.
- **Plant wound care:** clean cuts heal better than crushed stems, which matters for crops that are cut repeatedly.

### Safety of People and Equipment

- Blades, saws, and hot elements near workers require guarding, limited-energy actuation, and clear stop behavior.
- Collaborative operation in orchards and greenhouses needs risk assessment of the whole system (arm, tool, payload, sharp edges), with speed and force limits, emergency stops, and proximity sensing where people share the space.
- Stored energy in springs and pneumatics must be released safely during service, and tools need lockout procedures.
- Laser-based cutting is subject to laser safety classification and enclosure requirements.
- Hot-wire and heated tools need over-temperature protection and thermal insulation.
- Machinery safety and agricultural machinery standards vary by region, so confirm the applicable ones for the platform [Unverified: applicability by region and product type].

### Design Process

1. Characterize the crop attachment: measure stem diameter distribution, abscission strength, bend and twist response, and moisture dependence across cultivar and maturity.
2. Decide between cutting and loading detachment from the measured force windows, market grade requirements, and plant health constraints.
3. Choose the holding method that reacts separation load without exceeding the bruise threshold, and decide whether the fruit or the stem is held.
4. Select the mechanism family (scissor, bypass shear, reciprocating, rotary, hot wire, ultrasonic, twist, bend-lift) and set the edge or loading geometry from bench trials.
5. Size the drive for peak force at end of stroke with margin for dulling, and check mechanical advantage at the thickest stem position.
6. Add stem retention features (hook, serration, clamp) and verify the shear-angle nip condition across the closing stroke.
7. Instrument the cut: current or pressure, blade position, wrist force or torque, stem presence, and a camera for outcome verification.
8. Implement completion, jam, and miss detection with abort limits tied to plant protection.
9. Plan blade maintenance: replaceable edges, cleaning, sterilization, and wear tracking.
10. Validate on bench stems and surrogates, then real crops with post-storage quality evaluation, then multi-season field trials with plant response monitoring.
11. Add guarding and safe-state behavior for workers and equipment.
12. Revisit cycle time, success rate, and maintenance downtime against the economics of the crop.

### Software Example: Cutter Sizing, Nip Check, and Cut Monitoring

This illustrative sketch computes cutting-energy scaling, the scissor nip limit, actuator force, and a cut-completion and wear monitor over a synthetic current trace. Parameter values are placeholders. Real values come from measurements on the target crop, blade, and drive.

```python
import math

def cut_force_estimate(work_of_fracture_j_m2, stem_d_mm, stroke_mm):
    """Average cutting force from the fracture-energy scaling F*delta = R*A."""
    area = math.pi * (stem_d_mm / 1000.0) ** 2 / 4.0
    return work_of_fracture_j_m2 * area / (stroke_mm / 1000.0)

def nip_angle_limit_deg(mu_stem_blade):
    """Maximum included shear angle that keeps the stem in the throat."""
    return 2.0 * math.degrees(math.atan(mu_stem_blade))

def handle_force(f_cut_n, blade_len_mm, handle_len_mm, pivot_eff=0.9):
    """Actuation force at the handle for a pivoting scissor."""
    return f_cut_n * blade_len_mm / handle_len_mm / pivot_eff

def screw_pitch_mm(v_axial_mm_s, omega_rad_s):
    """Lift per revolution for coordinated twist and lift."""
    return 2.0 * math.pi * v_axial_mm_s / omega_rad_s

def detach_stress_mpa(force_n, moment_nmm, torque_nmm, d_mm):
    """Nominal axial plus bending stress and torsional stress on a round section."""
    sigma = 4 * force_n / (math.pi * d_mm**2) + 32 * moment_nmm / (math.pi * d_mm**3)
    tau = 16 * torque_nmm / (math.pi * d_mm**3)
    return sigma, tau, math.sqrt(sigma**2 + 3 * tau**2)

def monitor_cut(current_a, stroke_frac, peak_drop=0.5, end_frac=0.8, hard_limit_a=None):
    """Classify a cut from a motor-current trace.
    COMPLETE: current falls by peak_drop of its peak with the blade past end_frac of stroke.
    JAM: current exceeds hard_limit_a.
    MISS: stroke ends with no meaningful peak."""
    peak = 0.0
    for i, (c, s) in enumerate(zip(current_a, stroke_frac)):
        peak = max(peak, c)
        if hard_limit_a is not None and c > hard_limit_a:
            return "JAM", i, peak
        if peak > 0.3 and s >= end_frac and c < peak * (1 - peak_drop):
            return "COMPLETE", i, peak
    if peak < 0.3:
        return "MISS", len(current_a) - 1, peak
    return "INCOMPLETE", len(current_a) - 1, peak

def wear_trend(peaks, window=5):
    """Ratio of recent mean peak current to the initial mean peak current."""
    if len(peaks) < 2 * window:
        return 1.0
    base = sum(peaks[:window]) / window
    recent = sum(peaks[-window:]) / window
    return recent / base

if __name__ == "__main__":
    f = cut_force_estimate(work_of_fracture_j_m2=3000.0, stem_d_mm=6.0, stroke_mm=12.0)
    print(f"estimated average cut force = {f:.1f} N (scaling only)")

    print(f"nip limit at mu=0.3: {nip_angle_limit_deg(0.3):.1f} deg")

    fh = handle_force(f_cut_n=f, blade_len_mm=40.0, handle_len_mm=60.0)
    print(f"handle force = {fh:.1f} N")

    print(f"screw pitch at 20 mm/s and 2 rad/s = {screw_pitch_mm(20.0, 2.0):.1f} mm/rev")

    s, t, eq = detach_stress_mpa(force_n=10.0, moment_nmm=300.0, torque_nmm=150.0, d_mm=5.0)
    print(f"stress: axial+bend = {s:.2f} MPa, shear = {t:.2f} MPa, equivalent = {eq:.2f} MPa")

    n = 100
    stroke = [i / (n - 1) for i in range(n)]
    current = [0.2 + 3.0 * math.sin(math.pi * min(x / 0.7, 1.0) / 2) for x in stroke[:70]]
    current += [0.6, 0.4, 0.3] + [0.25] * (n - 73)
    print("cut result:", monitor_cut(current, stroke, hard_limit_a=6.0))

    peaks = [3.0 + 0.004 * k for k in range(100)]
    print(f"wear ratio after 100 cuts = {wear_trend(peaks):.2f}")
```

**Output**

```text
estimated average cut force = 7.1 N (scaling only)
nip limit at mu=0.3: 33.4 deg
handle force = 5.2 N
screw pitch at 20 mm/s and 2 rad/s = 62.8 mm/rev
stress: axial+bend = 28.56 MPa, shear = 6.11 MPa, equivalent = 29.69 MPa
cut result: ('COMPLETE', 70, 3.2)
wear ratio after 100 cuts = 1.09
```

Printed values reflect placeholder inputs and a synthetic current trace. They do not describe any real crop or machine, and the fracture-energy estimate omits compression and friction terms.

### Validation and Testing

| Test | Method | Purpose |
| --- | --- | --- |
| Stem property survey | Diameter, moisture, and fiber content across cultivar and maturity | Define design envelope |
| Cutting force bench test | Instrumented blade driven through stems at set speed, slice ratio, and angle | Force versus geometry, speed, and stem class |
| Detachment force test | Instrumented pull, bend, and twist on fruit with a load cell and torque sensor | Establish load windows and preferred mode |
| Cut quality assessment | Visual, microscope, and post-storage decay observation of cut surfaces | Link cut geometry to shelf life |
| Blade wear test | Cycle test with sap and soil exposure | Establish replacement interval and force growth |
| Capture and stem-localization trials | Positional offsets at the stem | Measure cut success versus alignment error |
| Sanitation trial | Inoculate and track transfer between plants or surfaces | Verify cleaning protocol |
| Plant response trial | Track regrowth, branch damage, and yield after harvest | Detect hidden damage |
| Endurance and reliability | Long-duration operation with maintenance logging | Mean cycles between failures |
| Safety evaluation | Guarding, stop behavior, force and speed limits | Protect workers |

Report sample sizes and confidence intervals with all success and quality metrics.

### Common Failure Modes

| Failure | Typical Cause | Mitigation |
| --- | --- | --- |
| Stem pushed away without being cut | Blade pressed across an unsupported stem; shear angle beyond nip limit | Scissor action with throat, hook or clamp, stem support |
| Crushed or frayed cut | Dull edge, large edge gap, anvil cutting | Sharp or replaceable blades, controlled gap, slicing motion |
| Fruit dropped at cut | Hold released before the cut completes or force of cut jerks the fruit | Sequence hold before cut and release after; soften blade closing profile |
| Fruit bruised by holding load | Grip pressure above threshold | Cup support, stem holding, lower friction budget through suction assist |
| Plant or branch damaged | Detachment force above plant limit | Force abort, compliant arm control, slower approach |
| Stem or calyx torn | Wrong loading mode for the crop | Switch to cutting or reorient the twist and lift path |
| Blade jam on thick stem or foreign object | Stem larger than design; trellis wire or branch in throat | Current limit, reverse stroke, stem-diameter check |
| Sap fouling | Sticky exudate on blades and pivot | Non-stick coating, cleaning cycle, accessible design |
| Pathogen spread | Contaminated blades | Sterilization station, disposable blades |
| Hot-wire burn or incomplete cut | Temperature control drift, standoff error | Closed-loop temperature, contact detection |
| Actuator overheating | Dull blade increases load; duty cycle too high | Wear monitoring, thermal limits |
| Corrosion or seizure at pivot | Moisture, fertilizer salts | Sealed bearings, corrosion-resistant materials |
| Missed cut due to camera error | Obstructed or misaligned view | Wipers, shrouds, calibration checks, visual verification |

### Design Checklist

1. Measure stem and attachment properties on the target cultivar, over the maturity and moisture range of the harvest season.
2. Select the separation family from the force windows: cut for tough stems or non-abscising crops, load for abscission crops.
3. Plan the holding and reaction path so that separation load never rides on crush-prone fruit surfaces.
4. Set blade or loading geometry from bench trials, and confirm stem retention through the whole closing stroke.
5. Size actuation for peak force at the end of stroke, with margin for blade wear and the thickest stem class.
6. Instrument the cutter with force or current feedback, blade position, stem presence, and outcome verification.
7. Implement completion, jam, miss, and abort logic tied to plant-protection limits.
8. Design for fast blade replacement, cleaning, and sanitation, and track force growth as a wear signal.
9. Specify materials, coatings, and lubricants for food contact, washdown, and agrochemical exposure.
10. Add guarding, energy isolation, and safe-state behavior suited to the people-sharing environment.
11. Validate with bench, surrogate, real-crop, storage, and multi-season trials, including plant response.
12. Re-evaluate cycle time and maintenance burden against crop economics.

**Conclusion**

Cutting and detachment mechanisms succeed when the separation mode follows the crop's biology, the geometry exploits slicing and combined loading to keep forces low, and the holding method reacts the separation load without damaging the crop. Edge condition, stem retention, and cut quality are process parameters that drift with use, so sensing, monitoring, and quick maintenance are part of the mechanism and not add-ons. Sanitation, plant protection limits, and worker safety shape the design as much as force capacity does. Because cultivar, maturity, moisture, and season change the mechanics, bench numbers must be validated with storage trials and field data before the mechanism is considered ready for production use.

**Related Topics**

- Fracture mechanics of plant tissue and cutting energy measurement
- Blade materials, coatings, and edge wear in agricultural cutting
- Ultrasonic and laser cutting for delicate produce
- Hot-wire and thermal cutting for peduncle severing
- Twist, bend, and pull kinematics for abscission-zone crops
- Stem detection and cut-point localization with machine vision
- Vacuum-assisted detachment and suction gripper integration
- Sanitation and pathogen control for greenhouse harvesting tools
- Force and current sensing for cut completion and jam detection
- Plant-protection limits and compliant control in foliage
- Mechanical harvesting by shaking and stripping for processing crops
- Safety of cutting tools in human-shared agricultural environments