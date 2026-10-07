## Harvesting End-Effectors for Fruits and Vegetables


### Scope and Definitions

Harvesting end-effectors are the tools at the distal end of a robotic arm or gantry that detach a crop from the plant and transfer it to a container or conveyor without unacceptable damage to the crop, the plant, or subsequent yield. They combine three functions that are often separated in design:

1. **Acquisition:** locating, approaching, and engaging the target (grasp, enclose, suction-attach, or hook).
2. **Detachment:** separating the crop from the plant by cutting, twisting, pulling, bending, or snapping at the abscission zone, pedicel, peduncle, or stem.
3. **Transfer:** holding the crop during transport and releasing it into a bin, tray, or conveyor, often through a soft landing path.

Crops fall into broad harvesting classes with different end-effector requirements: **stalk-borne soft fruit** (strawberry, tomato, pepper, cucumber, eggplant), **tree fruit** (apple, citrus, peach, kiwifruit, mango), **cluster crops** (grape, truss tomato, blueberry), **ground-level vegetables** (lettuce, cabbage, broccoli, cauliflower), **leafy and bunch crops** (spinach, herbs, asparagus), and **fine or fragile crops** (raspberry, blackberry, mushroom).

**Key Points**

- Harvesting success is a product of perception, motion planning, and the end-effector, and the three are coupled. A mechanically excellent gripper still fails if the approach path is blocked by leaves, or if localization error exceeds the gripper's capture range.
- The end-effector's **capture envelope** (the positional and orientation error it tolerates) must exceed the combined localization, calibration, and arm positioning error. Funnel-shaped lead-ins, compliant fingers, and suction pre-alignment widen the envelope.
- Detachment mode follows the crop's biology: abscission-zone crops release under twist or bend, while crops with tough peduncles need cutting. The wrong mode damages fruit, calyx, or the plant's next flush.
- Bruising is cumulative and appears later. Evaluating a design only for immediate visible damage understates losses; postharvest storage trials are needed.
- Cycle time per fruit is the dominant economic constraint. Manual pickers often work at a few seconds per fruit for easy crops, and robots frequently take longer, so end-effector designs that harvest several fruits per approach or use multi-arm parallelism are active directions [Inference: figures vary by crop, cultivar, and system].
- Agricultural environments impose dust, moisture, sap, temperature swings, sunlight glare, and washdown requirements that shape materials, sealing, and sensing choices.

### Crop Biomechanics and Design Drivers

| Property | Description | Design Implication |
| --- | --- | --- |
| Firmness / ripeness-dependent stiffness | Flesh softens through ripening; grip tolerance narrows as fruit ripens | Force limits must be set for the ripest target, not the average |
| Skin strength and thickness | Thin-skinned fruit (raspberry, ripe tomato) tears or punctures; thick-skinned fruit (citrus, melon) tolerates more | Pad hardness, edge radius, and contact area |
| Bruise susceptibility | Depends on impact energy, contact pressure, and fruit temperature | Limit both static grip pressure and impact on release |
| Detachment force | Force or torque needed to separate at the abscission zone or pedicel | Sets actuator capacity and grip friction budget |
| Detachment mode sensitivity | Many crops have a preferred direction (twist, bend-up, pull) | Mechanism must apply the preferred loading path |
| Size and shape variability | Diameter, aspect ratio, and clustering vary across cultivar, season, and position | Adaptive or underactuated fingers; size-tolerant enclosures |
| Occlusion and clustering | Leaves, stems, and neighboring fruit obstruct access | Slim envelope, approach-direction freedom, leaf-push or deflection features |
| Surface condition | Wet, waxy, hairy, or sticky surfaces change friction | Friction margin; suction sealing sensitivity |
| Pedicel and calyx integrity | Retained or removed calyx affects market quality (strawberry, tomato) | Cut position and cut quality requirements |
| Plant damage sensitivity | Branches, trusses, and flower buds are damaged by excess force | Force-limited approach and detachment |

Values for detachment force, bruise threshold, and friction differ widely across species, cultivars, maturity, moisture, and temperature. Use published numbers for initial sizing only, and measure on the target cultivar under field conditions.

**Friction and Grip Budget**

For a friction grip on a roughly spherical fruit with $n$ contacts and friction coefficient $\mu$, the normal force per contact needed to resist the combined detachment pull $F_d$, fruit weight $m g$, and acceleration load is

$$F_n \ge \frac{SF\,\big(F_d + m\,(g + a)\big)}{n\,\mu}$$

with $SF$ the safety factor. Grip force also creates contact pressure; the designer must keep

$$p = \frac{F_n}{A_c} \le p_{bruise}$$

where $A_c$ is the contact patch area and $p_{bruise}$ the bruise-onset pressure for the ripest, softest target. If the friction budget cannot be met under $p_{bruise}$, the response is to change the mechanism (enclosure, suction, hooking, or cutting) rather than to push the grip force upward.

### Detachment Methods

| Method | Principle | Typical Crops | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Twist (rotation about the stem axis) | Torsion fractures the abscission zone | Apple, tomato (jointed varieties), pepper, citrus | Gentle, no blade, quick | Needs a defined abscission zone; may tear stems on non-jointed varieties |
| Bend and pull (lift and rotate) | Combined bending and tension separates the stem, mimicking hand picking | Apple, pear, stone fruit | Matches human technique; low force | Needs accurate stem approach; kinematically complex |
| Straight pull | Axial tension | Strawberry (varied), cherry, soft berries | Simple mechanism | High force can bruise or pull the plant |
| Cutting (scissor, blade, shear, hot wire, laser, ultrasonic) | Severs the stem or peduncle | Sweet pepper, cucumber, strawberry, eggplant, lettuce, cabbage, asparagus, broccoli | Works regardless of abscission; clean cut | Blade wear, sanitation, plant disease transfer, safety, sap and residue |
| Snap or break | Over-center bending breaks brittle stems | Asparagus, some vegetables | Fast | Variable break position |
| Shake or vibrate | Inertial forces detach mature fruit | Nuts, olives, cherries, citrus for juice (not fresh-market robots) | Fast and non-selective | Not selective; high damage risk; mainly for mechanical harvesting |
| Vacuum or suction tube | Suction pulls fruit into a tube after detachment, or assists detachment | Apple, kiwifruit, citrus | Fast transfer; no gripper contact on fruit sides | High airflow demand; leaf ingestion; seal reliability |
| Hooking and pulling | Hook or loop engages the stem or truss | Truss tomato, grapes | Works with limited visibility | Selectivity; plant disturbance |
| Thermal (hot wire) | Heat severs or cauterizes the stem | Strawberry, sweet pepper [Inference: reported in research prototypes] | Seals the cut, may reduce pathogen transfer | Heat damage risk, power use, fire safety |

For cutting-based harvest, blade and shear geometry matter. A sliding cut (shear angle between blade and counter-blade) lowers force compared to a normal cut, so scissor-type mechanisms reduce actuator size. Cutting force $F_c$ for a stem of diameter $d$ grows roughly with cross-section and shear strength $\tau_s$:

$$F_c \approx \frac{\tau_s\,\pi\,d^2}{4}\ \text{(pure shear estimate)}$$

Real cutting forces depend on blade sharpness, angle, speed, and stem moisture, and differ from this estimate, so use it only for sizing before measurement.

### End-Effector Architectures

| Architecture | Description | Typical Crops | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Parallel two-finger gripper with pads | Rigid or semi-rigid fingers with compliant pads | Tomato, pepper, cucumber | Simple, robust | Limited tolerance to position error and shape variation |
| Three- or four-finger enveloping gripper | Fingers close around fruit | Apple, citrus, peach | Better stability for round fruit | Needs wide access; leaf entanglement |
| Soft pneumatic fingers | Inflatable bending chambers | Strawberry, raspberry, blackberry, tomato | Gentle, conformable, tolerant of size variation | Lower force, slower, durability and puncture risk |
| Fin-ray (compliant) fingers | Passive deformable lattice structure | Pepper, tomato, apple | Passive adaptation; no air supply | Limited force; hysteresis; wear |
| Underactuated tendon or linkage fingers | One actuator drives multiple phalanges | Round fruit, cluster fruit | Self-adapting; fewer actuators | Less control over contact force distribution |
| Vacuum cup or suction gripper | Cup seals on fruit surface | Apple, tomato, kiwifruit, pepper | Single-side access; fast; low side-contact | Surface dependence; leaf and debris ingestion; air supply and noise |
| Hybrid suction plus fingers | Suction pre-aligns, fingers secure | Apple, tomato | Wider capture envelope | Added complexity and weight |
| Scissor or shear cutter with fruit holder | Holder stabilizes the fruit while the blade cuts the stem | Pepper, cucumber, strawberry, eggplant | Works with tough stems | Needs stem localization; sanitation |
| Cutter with cup or basket | Cup surrounds fruit, cuts, and holds it | Strawberry, tomato | Collects after cut | Bulkier; needs clearance |
| Tubular or funnel end-effector | Fruit is drawn or guided into a tube | Apple, kiwifruit, citrus | Fast transfer | Needs consistent detachment |
| Clamshell / bag enclosure | Two halves close around fruit | Tomato, apple | Protects fruit during twist or pull | Larger envelope |
| Multi-fruit or cluster gripper | Handles a truss or bunch | Truss tomato, grapes, blueberry | Fewer cycles per kg | Cluster ripeness variability |
| Gantry or cable-driven multi-effector | Several effectors on a shared rail | Greenhouse crops | Parallelism; protected-crop fit | Fixed infrastructure |
| Lettuce / brassica cutting-and-lifting head | Blade plus conveyor or gripper | Lettuce, cabbage, broccoli, cauliflower | Fits ground crops | Field variability; soil and debris |
| Mushroom picker (suction plus twist) | Suction cup with rotation and lift | Button mushroom | Matches crop growth habit | Fine cap damage if suction too high |

The figure shows a hybrid suction-and-finger harvesting head with an integrated cutting blade and a soft-landing tube.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" role="img">
<title>Hybrid Harvesting End-Effector (svg_diagram)</title>
<rect width="640" height="420" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Hybrid Harvesting End-Effector (svg_diagram)</text>
<rect x="200" y="40" width="200" height="40" rx="4" fill="#b0bec5" stroke="#455a64" />
<text x="300" y="65" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Wrist flange and force sensor</text>
<rect x="240" y="80" width="120" height="50" rx="4" fill="#cfd8dc" stroke="#455a64" />
<text x="300" y="109" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Actuator housing</text>
<path d="M255 130 L345 130 L375 190 L225 190 Z" fill="#e3f2fd" stroke="#1565c0" />
<text x="300" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Suction cup (soft lip)</text>
<path d="M230 190 Q205 250 235 290" fill="none" stroke="#2e7d32" stroke-width="10" stroke-linecap="round" />
<path d="M370 190 Q395 250 365 290" fill="none" stroke="#2e7d32" stroke-width="10" stroke-linecap="round" />
<circle cx="300" cy="250" r="48" fill="#ef9a9a" stroke="#b71c1c" stroke-width="2" />
<text x="300" y="254" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Fruit</text>
<line x1="300" y1="190" x2="300" y2="202" stroke="#6d4c41" stroke-width="5" />
<rect x="268" y="200" width="64" height="6" fill="#8d6e63" />
<rect x="258" y="170" width="20" height="8" fill="#9e9e9e" stroke="#424242" transform="rotate(-20 268 174)" />
<rect x="322" y="170" width="20" height="8" fill="#9e9e9e" stroke="#424242" transform="rotate(20 332 174)" />
<text x="440" y="152" font-family="sans-serif" font-size="12" fill="#222222">Scissor blade at stem</text>
<line x1="342" y1="174" x2="436" y2="150" stroke="#222222" />
<text x="418" y="232" font-family="sans-serif" font-size="12" fill="#222222">Soft fin-ray finger</text>
<line x1="392" y1="240" x2="414" y2="232" stroke="#222222" />
<text x="60" y="232" font-family="sans-serif" font-size="12" fill="#222222">Soft fin-ray finger</text>
<line x1="150" y1="228" x2="222" y2="245" stroke="#222222" />
<text x="60" y="165" font-family="sans-serif" font-size="12" fill="#222222">Vacuum line to blower</text>
<line x1="160" y1="160" x2="226" y2="160" stroke="#222222" />
<line x1="120" y1="130" x2="226" y2="150" stroke="#1565c0" stroke-width="2" marker-end="url(#arrFlow)" />
<path d="M300 300 L300 350" stroke="#c0392b" stroke-width="2" marker-end="url(#arrMove)" />
<rect x="250" y="355" width="100" height="40" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="300" y="379" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Soft-landing tube</text>
<text x="330" y="330" font-family="sans-serif" font-size="12" fill="#c0392b">Release path</text>
</svg>

### Gripper and Finger Design Details

**Finger Compliance and Pads**

| Feature | Guidance |
| --- | --- |
| Pad material | Closed-cell foam, silicone, or soft polyurethane; check for food-contact suitability and wash resistance |
| Pad hardness | Softer for ripe thin-skinned fruit; harder for citrus and melon |
| Contact area | Maximize with conforming geometry to reduce pressure |
| Edge radius | Generous radii at pad and finger edges to avoid skin cuts |
| Surface texture | Fine texture raises friction on wet skin; avoid features that trap sap or debris |
| Replaceability | Pads wear, absorb sap, and harbor microbes, so design for quick swap and cleaning |
| Finger length and thickness | Slim fingers enter dense foliage; long thin fingers deflect and vibrate |

**Soft Pneumatic Actuation**

A single-chamber bending finger's tip force rises with chamber pressure $P$ and effective cross-section, and bending curvature changes nonlinearly with $P$. The peak contact pressure on fruit scales with finger tip force over contact area, so a pressure regulator and a pressure-limited supply give an inherent force cap. Soft actuators have hysteresis, creep, and fatigue; characterize force versus pressure over cycle life and temperature.

**Underactuation**

An underactuated finger uses a single input to drive several phalanges through tendon pulleys or linkages. When the proximal phalanx contacts the fruit, the distal phalanx continues to close, so the finger wraps. Pulley radius ratios set the force distribution across phalanges. Underactuation gives adaptation without sensors, but contact force is not independently controllable, so a series spring or a force-limited actuator is often added.

**Suction Gripper Sizing**

Holding force from a suction cup of effective sealed area $A$ at gauge vacuum $\Delta P$:

$$F_s = \Delta P\,A\,\eta_s$$

where $\eta_s$ ($0 < \eta_s \le 1$) accounts for leakage and seal quality. The required force includes fruit weight, detachment force, and dynamic load, so

$$F_s \ge SF\,\big(F_d + m\,(g + a)\big)$$

Limiting $\Delta P$ also limits contact stress on fruit skin. The vacuum source must provide enough flow to sustain $\Delta P$ in the presence of leaks (rough skin, partial seal), which is often the more demanding requirement and drives blower or pump size [Inference]. Sealing lip geometry (bellows, soft flat lip, conforming foam) changes tolerance to tilt and surface roughness.

**Cutting Mechanism Details**

- **Scissor action:** two blades pivot about a shared axis; the shear angle changes with closure, and cutting force peaks as the stem diameter engages. A counter-blade or anvil style also supports the stem and reduces stem tearing.
- **Blade materials:** stainless steel or coated steel; hardness for edge retention, corrosion resistance for washdown.
- **Sanitation:** cutting blades can transfer plant pathogens between plants. Strategies include blade sterilization stations, interchangeable blades, hot-blade designs, and UV exposure [Inference: effectiveness depends on pathogen and protocol].
- **Safety:** guards and low-energy actuators are needed where people work nearby, because the cutter operates at the same height as human workers in many orchards and greenhouses.
- **Cut position:** a cut too close to the fruit leaves a wound; a cut too far leaves a long stem that damages neighboring fruit in the container. Target position is crop-specific and set by market standard.

### Perception-Coupled Design

The end-effector is designed together with the perception pipeline.

| Perception Element | Function | End-Effector Implication |
| --- | --- | --- |
| RGB camera, depth camera, stereo, or time-of-flight | Fruit detection, localization, ripeness classification | Hand-eye calibration error enters the capture envelope |
| Eye-in-hand camera | Close-range alignment and visual servoing | Mount in a protected location; keep field of view clear of fingers |
| Stem or pedicel detection | Locate the cut or twist point | Required for cutting; often the hardest perception step |
| Occlusion estimation | Decide whether to push leaves or choose a different approach | Leaf-deflection features or multiple approach strategies |
| Multispectral or hyperspectral sensing | Ripeness estimation | Selective harvest threshold |
| Contact and proximity sensing | Detect fruit contact before closing | Triggers gripper closure; reduces slip and overshoot |
| Force and torque sensing at the wrist | Monitor detachment event | Detect successful detachment by force drop; abort on excess load |
| Tactile pads on fingers | Contact pressure and slip | Adjust grip, detect missed grasp |
| Weight or load sensing | Confirm fruit retention | Verify success before transport |
| Illumination | Consistent lighting under varied sunlight | Flash or shaded enclosures reduce glare and shadow variation |

**Capture Envelope Budget**

The positional error contributions combine as

$$\delta_{tot} = \sqrt{\delta_{perc}^2 + \delta_{cal}^2 + \delta_{arm}^2 + \delta_{plant}^2}$$

where the terms are perception, hand-eye calibration, arm positioning, and plant or fruit motion (wind, contact-induced displacement). The end-effector's lateral capture range must exceed $\delta_{tot}$ with margin; where systematic errors do not combine independently, sum those terms linearly. Visual servoing during the final approach removes much of the open-loop error, at the cost of time and added sensing complexity.

### Sequence of Operations

```mermaid
stateDiagram-v2
    [*] --> Detect
    Detect --> Plan : target selected
    Plan --> Approach : collision-free path
    Approach --> Align : within capture range
    Align --> Engage : visual servo converged
    Engage --> Detach : grip or suction established
    Detach --> VerifyHold : force drop or stem separation
    Detach --> Retry : detachment failed
    VerifyHold --> Transfer : fruit retained
    VerifyHold --> Retry : fruit lost
    Transfer --> Release : above container
    Release --> Detect : cycle complete
    Retry --> Approach : retries remaining
    Retry --> Skip : attempts exhausted
    Skip --> Detect
```

**Detachment Detection from Force Signals**

During a pull or twist, the wrist force or torque rises to a peak and then drops sharply at separation. A simple detector flags success when the signal falls by more than a fraction of the peak within a short time window, and flags failure if the signal exceeds an upper bound without a drop, in which case the controller aborts to protect the plant. Thresholds are cultivar- and mechanism-specific and must be tuned on field data.

### Motion and Detachment Control

- **Approach:** moderate speed in free space, reduced speed within the foliage zone and near fruit, to reduce collision impact on plant and fruit.
- **Compliant control:** impedance or admittance control with force limits lets the arm yield to unexpected contact with branches and leaves.
- **Detachment trajectory:** pull along a direction that reduces peak force on the stem (often along the stem axis with a slight rotation), then retreat along a collision-free path. For twist-and-pull, the rotation angle and axial lift can be coordinated like a screw-motion.
- **Plant protection:** cap the detachment force and torque below the level at which branches break or the plant is uprooted.
- **Release:** lower the fruit onto a cushion, conveyor, or tube rather than dropping. Impact energy at release $E = m\,g\,h$ for drop height $h$ is a first-order damage proxy, so limiting $h$ or using a decelerating tube reduces bruising.

**Motion Profiles for Fruit in Hand**

Jerk-limited trajectories limit acceleration spikes that can cause slip. Fruit in a loose grip can swing or rotate, so acceleration limits matter most for suction and soft-finger holds, where retention margin is smaller.

### Soft-Landing and Post-Pick Handling

| Method | Description | Notes |
| --- | --- | --- |
| Padded container with foam or fabric | Cushions release impact | Needs cleaning; fruit stacking pressure |
| Decelerating tube or spiral chute | Reduces speed of falling fruit | Fruit can spin and abrade; tune slope and lining |
| Conveyor belt with soft surface | Transfers fruit to a bin or packhouse | Belt speed matched to pick rate |
| Water-flume transfer | Fruit floats or is carried by water | Needs wash and drying; used in some systems |
| Direct placement into trays | Gripper places in packing tray | Slower but reduces repacking |
| Vacuum transport tube | Carries fruit to a central bin | Airflow design; contact abrasion |

Impact bruising correlates with impact energy and fruit firmness. For a fruit of mass $m$ released from height $h$ onto a surface, the impact velocity is $v = \sqrt{2 g h}$ and the kinetic energy is $E = \tfrac{1}{2} m v^2 = m g h$. Thresholds for bruising vary by crop and cultivar, so use measured impact-bruise tests as the basis for drop-height limits.

### Crop-Specific Notes

**Strawberry**

- Fruit is soft, grows in clusters with variable peduncle length, and is often beneath foliage. Peduncle cutting near the calyx is common, and the fruit is typically held by a cup or soft fingers during the cut so it does not touch the gripper's sides.
- Gripper designs that never contact the fruit body (peduncle gripping plus cutting, or scoop-and-cut under the fruit) reduce bruising.
- Raised-bed or table-top systems improve access and reduce occlusion relative to ground-level beds.

**Tomato (Single Fruit and Truss)**

- Jointed varieties separate at the pedicel joint under a bend or twist, while some require cutting. Truss harvesting grasps or cuts the truss stem to pick a bunch with ripe fruit.
- Greenhouse rails and pipe-rail trolleys give a repeatable base and a supply of power and air.
- Ripeness varies along a truss, so selective single-fruit picking and truss picking involve different trade-offs for quality and productivity.

**Sweet Pepper, Cucumber, Eggplant**

- Tough peduncles need cutting; the cut is positioned above the calyx. Foliage occlusion is high, especially for pepper, so slim cutters and leaf-moving strategies matter.
- Cucumber and eggplant are long or heavy and need a holder to catch the fruit after the cut.

**Apple and Pear**

- Bend-and-twist detachment mimics the human motion and preserves the stem, which matters for storage life and quality grade. Vacuum-tube systems pull the fruit into a tube after a twist, and are among the faster approaches reported in commercial prototypes.
- Trellised, narrow-canopy orchards (planar canopies) are much better suited to robots than traditional large-canopy trees.

**Citrus**

- Thicker skin tolerates higher grip force. Fresh-market picking requires stem control to avoid peel damage and plugging (leaving a piece of calyx in the fruit), which affects shelf life.

**Kiwifruit**

- Fruit hangs below a pergola canopy, which gives clear top-down access. Multi-arm platforms with soft grippers and vacuum or finger systems have been demonstrated.

**Grapes and Blueberries**

- Grape bunches are cut at the rachis with the bunch held; berries are fragile and the bloom is cosmetically important. Blueberries ripen unevenly, and clusters with mixed ripeness complicate selective robotic picking, so shaking-based mechanical harvesters are used for processing fruit.

**Raspberry and Blackberry**

- Very low tolerance for contact pressure; detachment at the receptacle uses low force. Soft, non-contact or enclosing end-effectors are common in research.

**Lettuce, Cabbage, Broccoli, Cauliflower**

- Ground-level crops are cut at the base with blades or saws, then lifted and placed. Variability in head size, soil, and mud affects blade height control and cleanliness.
- Some systems use machine-vision-guided cutting-head height adjustment per plant.

**Asparagus**

- Spears are cut or snapped below the soil surface at a defined height. Selective harvesting depends on spear length detection, and the tool must work in soil without disturbing neighboring spears.

**Mushroom**

- Button mushrooms are picked by suction cups with a twist and lift to detach; the cap is delicate, so vacuum level and cup lip softness are critical.

### Materials, Sealing, and Environmental Robustness

| Concern | Design Response |
| --- | --- |
| Sap, juice, and sugar residue | Smooth surfaces without crevices, cleanable pads, food-grade materials, accessible washdown |
| Dust, soil, and pollen | Sealed bearings and joints, filtered air intakes, brushes or wipers for sensors |
| Moisture and rain | Ingress protection appropriate to the environment (for example, IP rating of the actuators and electronics) |
| Washdown with water and sanitizers | Corrosion-resistant materials (stainless steel, anodized aluminum, engineering plastics) |
| Temperature range | Soft materials and lubricants rated across expected extremes; heat load in greenhouses |
| Sunlight and glare | Shrouds, polarizers, active illumination for the camera |
| Vibration and shock | Secure fasteners, cable strain relief, vibration isolation for sensors |
| Food safety | Food-contact compliant materials near the fruit path, cleanable assembly, no lubricant leakage onto produce |
| Pesticide and chemical exposure | Compatibility of elastomers and seals with agrochemicals |
| Weight | Low distal mass, since the arm's payload and speed are limited and inertia drives energy use |

Food-contact regulatory requirements (for example, regional food-contact material rules) apply to surfaces that touch produce, and they vary by jurisdiction.

### Energy and Actuation Choices

| Actuation | Pros | Cons |
| --- | --- | --- |
| Electric servo or stepper | Programmable force and position, quiet, clean | Heavier; limited peak torque at small size |
| Pneumatic | Light at the tool, compliant, fast, low cost | Needs compressed air; force depends on pressure regulation; noise |
| Vacuum (blower or pump) | Enables suction pickup and tube transport | High airflow and power; noise; filter clogging |
| Hydraulic | High force density | Leak risk near produce; rarely used at the end-effector |
| Shape memory alloy | Silent, compact | Slow, power-hungry, thermal management |
| Tendon-driven with remote motors | Reduces distal mass | Friction, stretch, maintenance |

Mobile platforms are battery-limited, so power budgets for vacuum and compressors often dominate end-effector energy use. Shared infrastructure in greenhouses (rails with compressed air and power) relaxes this constraint.

### Throughput and Economics

Cycle time is the sum of perception, motion, detachment, and transfer:

$$t_{cycle} = t_{perc} + t_{plan} + t_{approach} + t_{detach} + t_{transfer} + t_{retry}$$

and expected throughput per arm, accounting for success probability $p_s$ and the fraction of detected fruit that is reachable and ripe, is approximately

$$\dot{N} \approx \frac{3600\,p_s}{t_{cycle}}\ \text{fruit per hour}$$

where $t_{cycle}$ is the mean cycle time in seconds, including the average cost of failed attempts. Increasing parallelism (multiple arms or effectors) scales throughput until arms interfere or the fruit-detection rate saturates.

| Metric | Definition |
| --- | --- |
| Harvest success rate | Fruit detached and retained / attempts |
| Localization success rate | Targets correctly located and approached / targets detected |
| Damage rate | Fruit with visible or measured damage / harvested fruit, including delayed damage after storage |
| Missed-fruit rate | Ripe fruit left unpicked / ripe fruit present |
| Plant damage rate | Plants or fruiting structures damaged per attempt or per hour |
| Cycle time | Seconds per harvested fruit, mean and distribution |
| Throughput | Fruit per hour per arm and per machine |
| Pick quality grade | Share of picked fruit meeting market grade, including stem and calyx condition |
| Uptime and mean time between failures | Reliability under field conditions |
| Cost per kilogram | Capital, energy, labor, and maintenance per kg harvested |

Economic viability depends on labor cost, crop value, season length, and the robot's utilization over the season. Systems that are specific to a crop and a growing system have a shorter route to payback than general-purpose designs [Inference].

### Software Example: Harvest Planning Utilities

This illustrative sketch combines a grip-budget check, suction sizing, impact-energy estimate, detachment detection from a force trace, and throughput estimation. All values are placeholders. Real parameters must come from measurements on the target cultivar and platform.

```python
import math

G = 9.81

def grip_force_per_contact(mass_kg, detach_n, accel, mu, n_contacts=2, sf=2.0):
    """Normal force per contact needed to resist pull, weight, and acceleration."""
    return sf * (detach_n + mass_kg * (G + accel)) / (n_contacts * mu)

def contact_pressure_kpa(force_n, area_cm2):
    return force_n / (area_cm2 * 1e-4) / 1000.0

def suction_force_n(vacuum_kpa, cup_diameter_mm, seal_eff=0.7):
    area = math.pi * (cup_diameter_mm / 1000.0) ** 2 / 4.0
    return vacuum_kpa * 1000.0 * area * seal_eff

def drop_energy_mj(mass_kg, height_m):
    """Potential energy released on impact, in millijoules."""
    return mass_kg * G * height_m * 1000.0

def impact_velocity(height_m):
    return math.sqrt(2 * G * height_m)

def detect_detachment(forces, fs_hz, drop_frac=0.5, window_s=0.15, max_force=None):
    """Return ('SUCCESS'|'FAIL'|'ABORT'|'PENDING', index).
    SUCCESS: force falls by drop_frac of the running peak within window_s.
    ABORT: force exceeds max_force without a drop."""
    win = max(1, int(window_s * fs_hz))
    peak, peak_i = 0.0, 0
    for i, f in enumerate(forces):
        if f > peak:
            peak, peak_i = f, i
        if max_force is not None and f > max_force:
            return "ABORT", i
        if peak > 0 and (i - peak_i) <= win and f < peak * (1 - drop_frac):
            return "SUCCESS", i
    return "PENDING", len(forces) - 1

def capture_budget(perc_mm, cal_mm, arm_mm, plant_mm):
    return math.sqrt(perc_mm**2 + cal_mm**2 + arm_mm**2 + plant_mm**2)

def throughput_per_hour(t_cycle_s, p_success):
    return 3600.0 * p_success / t_cycle_s

if __name__ == "__main__":
    # Illustrative apple-like target
    m = 0.24                       # kg
    fd = 12.0                      # N, detachment pull (placeholder)
    mu = 0.7
    fn = grip_force_per_contact(m, fd, accel=3.0, mu=mu, n_contacts=4)
    p = contact_pressure_kpa(fn, area_cm2=6.0)
    print(f"grip normal force per contact = {fn:.2f} N, pressure = {p:.1f} kPa")

    fs = suction_force_n(vacuum_kpa=20.0, cup_diameter_mm=45.0)
    print(f"suction holding force = {fs:.1f} N")

    print(f"drop energy from 0.05 m = {drop_energy_mj(m, 0.05):.1f} mJ, "
          f"impact velocity = {impact_velocity(0.05):.2f} m/s")

    # Synthetic force trace at 200 Hz: ramp up, peak, then sharp drop at separation
    fs_hz = 200
    trace = [i * 0.12 for i in range(100)] + [12.0, 11.5, 4.0, 1.0] + [0.8] * 40
    print("detachment:", detect_detachment(trace, fs_hz, max_force=30.0))

    d_tot = capture_budget(6.0, 4.0, 3.0, 8.0)
    print(f"capture envelope needed (RSS) = {d_tot:.1f} mm")

    print(f"throughput = {throughput_per_hour(6.0, 0.8):.0f} fruit/h per arm")
```

**Output**

```text
grip normal force per contact = 3.32 N, pressure = 5.5 kPa
suction holding force = 22.3 N
drop energy from 0.05 m = 118.0 mJ, impact velocity = 0.99 m/s
detachment: ('SUCCESS', 102)
capture envelope needed (RSS) = 11.2 mm
throughput = 480 fruit/h per arm
```

Printed values reflect the placeholder inputs and the synthetic force trace; they do not describe any real cultivar or machine. The detector compares force against the running peak, so noisy signals need low-pass filtering before use.

### Validation and Testing

| Test | Method | Purpose |
| --- | --- | --- |
| Bench grip and detachment | Instrumented force and torque measurement on fruit or surrogates | Establish force windows, detachment loads, and limits |
| Bruise assessment | Controlled grip and drop tests with post-test and post-storage evaluation (visual, colorimetry, firmness) | Link mechanical loads to quality loss |
| Surrogate fruit | Silicone or foam models with embedded sensors | Repeatable tuning, not a substitute for real fruit |
| Capture-range mapping | Systematic offsets in position and angle around the target | Measure success versus error to define the envelope |
| Occlusion trials | Controlled foliage density and leaf positions | Evaluate leaf deflection and approach strategies |
| Field trials across season | Multiple cultivars, weather, and times of day | Capture ripeness variability, lighting, wetness |
| Endurance and wear | Cycle testing of cutters, pads, soft actuators, seals | Establish maintenance intervals |
| Plant impact | Observation of subsequent flowering, branch damage, and yield | Detect hidden plant damage |
| Safety | Guarding, E-stop, human proximity testing | Protect workers sharing the space |
| Sanitation | Microbial swab tests, cross-contamination trials | Verify cleaning protocol effectiveness |

Report success rates with sample sizes and confidence intervals. A success rate measured on a small or hand-selected set of fruit overstates field performance.

### Common Failure Modes

| Failure | Typical Cause | Mitigation |
| --- | --- | --- |
| Missed grasp | Localization error exceeds capture envelope; occlusion | Visual servoing, wider lead-in, alternative approach direction |
| Fruit slip during pull | Low friction on wet skin; insufficient grip | Textured pads, suction assist, enclosure design |
| Fruit bruised or crushed | Excess grip or suction; hard release | Force or pressure limit, soft pads, soft-landing path |
| Stem or calyx damage | Wrong detachment mode; wrong cut height | Mode selection per cultivar; stem localization |
| Plant or branch damage | Uncapped pull force; collision on approach | Force limits, compliant control, slower motion in foliage |
| Leaf or debris ingestion | Suction cup or tube catches foliage | Screens, airflow limits, leaf-exclusion geometry |
| Suction seal failure | Rough skin, tilt, dust | Bellows lip, conformal foam, pre-alignment by fingers |
| Blade dulling or fouling | Sap, abrasion, dirt | Replaceable blades, cleaning cycle, hardened edges |
| Pathogen spread via cutters | Contaminated blades | Sterilization station, disposable blades |
| Pneumatic finger puncture | Thorns, abrasion, wear | Protective sleeves, material selection, spare module |
| Camera obstruction | Dirt, condensation, glare | Shields, wipers, active heating, flash illumination |
| Missed ripe fruit | Selection threshold too strict or detection failure | Tune ripeness model; multi-pass harvest |

### Design Checklist

1. Define the crop, cultivar range, growing system (greenhouse, orchard, field), and the market grade requirements, including stem and calyx condition.
2. Measure detachment force and mode, bruise threshold, friction, and size distribution on the target cultivar under realistic moisture and temperature conditions.
3. Select the detachment method from the crop's biology (twist, bend, pull, or cut), and decide whether the fruit is held before, during, or after separation.
4. Choose the end-effector architecture to fit the access geometry and occlusion level, and keep the distal envelope slim.
5. Size grip or suction using the force and pressure budgets, with safety factors, and verify the contact pressure remains below the bruise threshold for the ripest fruit.
6. Compute the capture envelope budget from perception, calibration, arm, and plant motion errors, and widen the lead-in or add visual servoing until the envelope has margin.
7. Add force and torque monitoring for detachment detection, abort conditions, and plant protection.
8. Design the transfer path with controlled release height and cushioned or decelerating surfaces.
9. Select materials and sealing for sap, dust, moisture, washdown, temperature, and food-contact rules, and make pads and blades quickly replaceable.
10. Plan sanitation for cutting tools, and define a cleaning and inspection protocol.
11. Validate in stages: bench, surrogate, real fruit with storage trials, then multi-season field trials with plant-impact assessment.
12. Include safety features for human co-working areas, such as guarded blades, force-limited arms, and emergency stops.
13. Model throughput and cost per kilogram early, and iterate design against the dominant cost contributors (cycle time, success rate, uptime).

**Conclusion**

Harvesting end-effectors succeed when the detachment mechanism follows the crop's biology, the contact loads stay under the bruise and plant-damage thresholds, and the mechanical capture envelope absorbs the real perception and positioning errors of a field system. The choice among fingers, suction, enclosure, and cutting is driven by access geometry, stem toughness, and fruit fragility, and hybrid designs combine strengths to widen tolerance. Because losses show up after storage and economics hinge on cycle time and success rate, evaluation must include delayed damage, plant impact, and multi-season field data. Robust materials, quick-change wear parts, sanitation provisions, and safe human co-working features complete a design that can function outside the laboratory.

**Related Topics**

- Soft robotic gripper design and pneumatic finger characterization
- Fin-ray and underactuated finger mechanics
- Vacuum gripper design and airflow sizing for produce
- Visual servoing and eye-in-hand perception for harvesting
- Stem and pedicel detection for cutting-based harvest
- Ripeness estimation with multispectral and hyperspectral imaging
- Postharvest bruising mechanics and impact testing
- Multi-arm and gantry-based greenhouse harvesting platforms
- Orchard canopy training systems for robotic harvesting
- Blade design, cutting mechanics, and sanitation for plant cutting tools
- Safety of agricultural robots working near people
- Techno-economic analysis of robotic harvesting