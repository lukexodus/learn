## Biomechanics of Movement


### Overview

**Biomechanics** applies the principles of mechanics (statics, dynamics, kinematics, kinetics, and material mechanics) to living systems. In locomotion and movement, it describes how muscles generate forces, how the skeleton transmits and redirects them through levers and joints, how limbs and the whole body move through space, and how energy is exchanged, stored, and dissipated. The field links molecular force generation in muscle to whole-organism behaviors such as walking, running, swimming, flying, jumping, and climbing.

**Key Points**

- **Kinematics** describes motion (position, velocity, acceleration) without regard to its causes, whereas **kinetics** relates motion to forces and moments.
- Skeletal elements act as levers, joints as fulcra, and muscles as force generators that cross joints at small moment arms.
- Muscle force depends on length (force-length relationship), shortening velocity (force-velocity relationship), and activation level.
- Tendons store and return elastic energy, and this can reduce the metabolic cost of locomotion and amplify power output.
- Locomotion energetics can be modeled with inverted pendulum (walking) and spring-mass (running) systems.
- Scaling laws explain how body size alters strength, speed, posture, and the cost of transport across species.
- Movement through fluids (water and air) is governed by drag, lift, thrust, and dimensionless numbers such as the Reynolds number.

### Foundations of Mechanics for Biological Systems

#### Core Quantities and Units

| Quantity | Symbol | SI unit | Biological relevance |
| --- | --- | --- | --- |
| Position | $x$ | m | Joint or segment location |
| Velocity | $v$ | m/s | Limb or body speed |
| Acceleration | $a$ | m/s² | Changes in speed or direction |
| Force | $F$ | N | Muscle force, ground reaction force |
| Moment (torque) | $M$ | N·m | Rotational action at joints |
| Work | $W$ | J | Energy transferred by a force |
| Power | $P$ | W | Rate of work; muscle and metabolic output |
| Angular velocity | $\omega$ | rad/s | Joint rotation rate |
| Moment of inertia | $I$ | kg·m² | Resistance to angular acceleration |
| Stress | $\sigma$ | Pa | Force per area in tissue |
| Strain | $\epsilon$ | dimensionless | Relative deformation of tissue |

#### Newton's Laws Applied to Movement

1. **First law (inertia)**: a body maintains its state of motion unless acted on by a net external force.
2. **Second law**: $\sum F = ma$ for linear motion and $\sum M = I\alpha$ for rotation about a fixed axis, where $\alpha$ is angular acceleration.
3. **Third law**: when a foot pushes backward on the ground, the ground pushes forward on the foot with an equal and opposite **ground reaction force (GRF)**. This reaction is what accelerates the body in walking and running.

#### Free-Body Analysis

A free-body diagram isolates a segment and shows all external forces (gravity, GRF, muscle forces, joint reaction forces, and ligament forces). Static equilibrium requires:

$$\sum F = 0,\qquad \sum M = 0$$

Dynamic analysis (**inverse dynamics**) uses measured kinematics and GRF data to compute net joint moments, working from distal segments (the foot) to proximal ones (the hip).

### Kinematics

#### Linear and Angular Descriptions

$$v = \frac{dx}{dt},\qquad a = \frac{dv}{dt},\qquad \omega = \frac{d\theta}{dt},\qquad \alpha = \frac{d\omega}{dt}$$

The link between linear and angular motion for a point at radius $r$ from the rotation axis is:

$$v_t = \omega r,\qquad a_t = \alpha r,\qquad a_c = \omega^2 r$$

where $v_t$ and $a_t$ are tangential velocity and acceleration and $a_c$ is centripetal acceleration. Because $v_t = \omega r$, a small angular velocity at the hip can produce a large linear velocity at the foot, a key reason limb length matters in running and throwing.

#### Planes and Joint Motion

| Plane | Axis | Example movements |
| --- | --- | --- |
| Sagittal | Mediolateral | Flexion, extension |
| Frontal (coronal) | Anteroposterior | Abduction, adduction |
| Transverse | Longitudinal | Internal and external rotation |

#### Gait Cycle Terminology (Human Walking)

A **gait cycle** (stride) runs from one heel strike to the next heel strike of the same foot.

| Phase | Approximate share of cycle (normal walking) | Description |
| --- | --- | --- |
| Stance | About 60% | Foot in contact with ground |
| Swing | About 40% | Foot off the ground and advancing |
| Double support | About 20% total (two periods of about 10%) | Both feet in contact |

These percentages vary with speed, age, and individual. As walking speed rises, double support shortens, and running replaces double support with a **flight phase** in which neither foot touches the ground.

Useful definitions:

- **Stride length**: distance between successive heel strikes of the same foot.
- **Step length**: distance between heel strikes of opposite feet.
- **Cadence**: steps per unit time.
- **Duty factor** $\beta$: fraction of the stride period for which a foot is on the ground.

$$v = f \cdot L_{\text{stride}}$$

where $v$ is speed, $f$ is stride frequency, and $L_{\text{stride}}$ is stride length.

**Example**

A person walks at a cadence of 110 steps/min with a step length of 0.70 m.

- Stride length: $2 \times 0.70 = 1.40$ m
- Stride frequency: $110/2 = 55$ strides/min $= 0.917$ strides/s
- Speed: $v = 0.917 \times 1.40 \approx 1.28$ m/s

**Output**

The walking speed is about 1.28 m/s (about 4.6 km/h), which lies within the typical comfortable walking speed range for healthy adults (roughly 1.2-1.4 m/s, with variation among individuals and populations).

### Kinetics: Forces, Moments, and Levers

#### Ground Reaction Forces

During human walking, the vertical GRF typically shows a double-humped profile with peaks of about 1.0-1.2 times body weight, separated by a trough (at mid-stance) of less than body weight. In running, the vertical GRF shows a single large peak, often about 2-3 times body weight at moderate speeds (values depend on speed, footwear, and foot-strike pattern).

| Component | Direction | Role |
| --- | --- | --- |
| Vertical | Up | Supports body weight and accelerates the center of mass (COM) vertically |
| Anteroposterior | Forward/backward | Braking (early stance) and propulsion (late stance) |
| Mediolateral | Side to side | Balance and lateral stability |

The **impulse** of a force is the time integral of force, and it equals the change in momentum:

$$J = \int F\,dt = m\,\Delta v$$

#### Lever Systems

A lever has an effort force (muscle), a load (body segment weight or external load), and a fulcrum (joint). The mechanical advantage is:

$$\text{MA} = \frac{d_{\text{effort}}}{d_{\text{load}}} = \frac{F_{\text{load}}}{F_{\text{effort}}}$$

| Class | Arrangement | Example | MA |
| --- | --- | --- | --- |
| First | Fulcrum between effort and load | Atlanto-occipital joint with neck extensors | Variable |
| Second | Load between fulcrum and effort | Plantarflexion while standing on the toes | Above 1 (force advantage) |
| Third | Effort between fulcrum and load | Elbow flexion by biceps | Below 1 (speed and range advantage) |

Most human muscle-lever systems are third class, trading force for speed and range of motion. In many cursorial (running) animals, distal limb muscles have short fibers and long tendons, while the muscle moment arm relative to the load arm is small, so the limb tip moves quickly.

(svg_diagram) Lever Classes in the Musculoskeletal System

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="Arial, Helvetica, sans-serif">

<rect x="0" y="0" width="720" height="360" fill="`#ffffff`" />

<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Lever Classes in the Musculoskeletal System (svg_diagram)</text>



<text x="120" y="60" text-anchor="middle" font-size="14" font-weight="bold" fill="#222">First class</text>

<rect x="20" y="130" width="200" height="10" fill="`#d2bb88`" stroke="#555" />

<polygon points="120,140 105,170 135,170" fill="#888" stroke="#444" />

<line x1="45" y1="95" x2="45" y2="128" stroke="`#2e5c8a`" stroke-width="3" />

<polygon points="45,128 39,116 51,116" fill="`#2e5c8a`" />

<line x1="195" y1="95" x2="195" y2="128" stroke="#b33" stroke-width="3" />

<polygon points="195,128 189,116 201,116" fill="#b33" />

<text x="45" y="88" text-anchor="middle" font-size="12" fill="`#2e5c8a`">Effort</text>

<text x="195" y="88" text-anchor="middle" font-size="12" fill="#b33">Load</text>

<text x="120" y="190" text-anchor="middle" font-size="12" fill="#444">Fulcrum in middle</text>



<text x="360" y="60" text-anchor="middle" font-size="14" font-weight="bold" fill="#222">Second class</text>

<rect x="260" y="130" width="200" height="10" fill="`#d2bb88`" stroke="#555" />

<polygon points="270,140 255,170 285,170" fill="#888" stroke="#444" />

<line x1="365" y1="95" x2="365" y2="128" stroke="#b33" stroke-width="3" />

<polygon points="365,128 359,116 371,116" fill="#b33" />

<line x1="440" y1="95" x2="440" y2="128" stroke="`#2e5c8a`" stroke-width="3" />

<polygon points="440,128 434,116 446,116" fill="`#2e5c8a`" />

<text x="365" y="88" text-anchor="middle" font-size="12" fill="#b33">Load</text>

<text x="440" y="88" text-anchor="middle" font-size="12" fill="`#2e5c8a`">Effort</text>

<text x="360" y="190" text-anchor="middle" font-size="12" fill="#444">Load in middle</text>



<text x="600" y="60" text-anchor="middle" font-size="14" font-weight="bold" fill="#222">Third class</text>

<rect x="500" y="130" width="200" height="10" fill="`#d2bb88`" stroke="#555" />

<polygon points="510,140 495,170 525,170" fill="#888" stroke="#444" />

<line x1="565" y1="95" x2="565" y2="128" stroke="`#2e5c8a`" stroke-width="3" />

<polygon points="565,128 559,116 571,116" fill="`#2e5c8a`" />

<line x1="680" y1="95" x2="680" y2="128" stroke="#b33" stroke-width="3" />

<polygon points="680,128 674,116 686,116" fill="#b33" />

<text x="565" y="88" text-anchor="middle" font-size="12" fill="`#2e5c8a`">Effort</text>

<text x="680" y="88" text-anchor="middle" font-size="12" fill="#b33">Load</text>

<text x="600" y="190" text-anchor="middle" font-size="12" fill="#444">Effort in middle</text>



<g font-size="13" fill="#222" text-anchor="middle">

<text x="120" y="260">Example: head nodding</text>

<text x="360" y="260">Example: calf raise on toes</text>

<text x="600" y="260">Example: elbow flexion</text>

</g>

<text x="360" y="320" text-anchor="middle" font-size="13" fill="#444">Arrows: blue = effort (muscle), red = load; gray triangle = fulcrum (joint)</text>

</svg>

**Example**

Calculate the biceps force needed to hold a 5 kg mass in the hand, with the forearm horizontal. The biceps inserts 4 cm from the elbow axis, the mass is 35 cm from the axis, and the forearm (1.5 kg) has its center of mass 15 cm from the axis. Use $g = 9.8\ \text{m/s}^2$.

$$F_m(0.04) = (5)(9.8)(0.35) + (1.5)(9.8)(0.15) = 17.15 + 2.205 = 19.355\ \text{N·m}$$



$$F_m = \frac{19.355}{0.04} \approx 484\ \text{N}$$

**Output**

The muscle force is about 484 N, roughly 10 times the weight of the 5 kg mass (49 N). This illustrates the mechanical disadvantage of a third-class lever: muscles must generate forces many times larger than the external load, which is why muscle and joint forces during activity can greatly exceed body weight.

#### Joint Moments and Power

Net joint power is the product of the net joint moment and the joint angular velocity:

$$P_{\text{joint}} = M_{\text{joint}}\,\omega_{\text{joint}}$$

Positive power indicates energy generation (concentric muscle action), and negative power indicates energy absorption (eccentric muscle action). Over a stride, human ankle plantarflexors generate a large burst of positive power in late stance (push-off), while the knee extensors absorb energy in early stance.

### Muscle Mechanics

#### Muscle Architecture

| Architecture | Fiber arrangement | Property | Example |
| --- | --- | --- | --- |
| Parallel (fusiform) | Fibers parallel to line of action | Larger range and velocity | Biceps brachii, sartorius |
| Pennate (unipennate, bipennate, multipennate) | Fibers at an angle (the **pennation angle**) to the tendon | Larger physiological cross-sectional area (PCSA) packed into a volume; greater force, shorter excursion | Gastrocnemius, rectus femoris, deltoid |

The maximal isometric force of a muscle is approximately proportional to PCSA:

$$F_{\max} = \sigma_0 \cdot \text{PCSA},\qquad \text{PCSA} = \frac{V \cos\theta}{L_f}$$

where $\sigma_0$ is specific tension (commonly cited around 20-30 N/cm² for mammalian skeletal muscle, with ranges depending on method), $V$ is muscle volume, $\theta$ is pennation angle, and $L_f$ is fiber length. Maximal shortening velocity and excursion scale with fiber length.

**Example**

A muscle has volume 300 cm³, fiber length 6 cm, and pennation angle 20°. Assume $\sigma_0 = 25\ \text{N/cm}^2$.

$$\text{PCSA} = \frac{300 \times \cos 20^\circ}{6} = \frac{300 \times 0.940}{6} \approx 47.0\ \text{cm}^2$$



$$F_{\max} = 25 \times 47.0 \approx 1175\ \text{N}$$

**Output**

The estimated maximal isometric force is about 1.2 kN. A parallel-fibered muscle of the same volume but fiber length 12 cm would have a PCSA of 25 cm² and $F_{\max} \approx 625$ N, but about twice the fiber length (and therefore larger excursion and velocity). This illustrates the force-excursion trade-off between architectures. (Illustrative values; real muscles vary.)

#### Force-Length Relationship

Active force depends on sarcomere overlap of thick and thin filaments. Force is maximal at the optimal length $L_0$ (about 2.0-2.2 µm sarcomere length in vertebrate skeletal muscle), declines on the ascending limb at short lengths (filament overlap and interference), and declines on the descending limb at long lengths (reduced overlap). Passive force from titin and connective tissue rises at long lengths, so **total force** is the sum of active and passive components.

#### Force-Velocity Relationship

Hill's characteristic equation for shortening muscle is:

$$(F + a)(v + b) = (F_0 + a)\,b$$

where $F$ is force, $v$ is shortening velocity, $F_0$ is isometric force, and $a$ and $b$ are empirical constants. Rearranged:

$$v = \frac{b\,(F_0 - F)}{F + a}$$

Features:

- Force falls as shortening velocity rises (hyperbolic relationship).
- During **eccentric** (lengthening) action, force rises above $F_0$ (commonly reported at roughly 1.2-1.8 $F_0$, depending on conditions).
- Power $P = Fv$ is maximal at roughly one-third of maximal shortening velocity and about one-third of $F_0$ (approximate and dependent on the muscle's $a/F_0$ ratio).

**Example**

Take $F_0 = 1000$ N, $a = 0.25 F_0 = 250$ N, and $b = 0.25\,v_{\max}$, with $v_{\max} = 8\ L_0/\text{s}$ (so $b = 2\ L_0/\text{s}$). Compute shortening velocity at $F = 0.5\,F_0 = 500$ N.

$$v = \frac{b(F_0 - F)}{F + a} = \frac{2 \times (1000 - 500)}{500 + 250} = \frac{1000}{750} \approx 1.33\ L_0/\text{s}$$

Power: $P = Fv = 500 \times 1.33 \approx 667\ \text{N}\cdot L_0/\text{s}$.

**Output**

At half the maximal force the muscle shortens at about 1.33 $L_0$/s. Repeating the calculation at $F = 300$ N gives $v = 2(700)/(300+250) \approx 2.55\ L_0/\text{s}$ and $P \approx 764$, and at $F = 200$ N gives $v = 2(800)/450 \approx 3.56\ L_0/\text{s}$ and $P \approx 711$, confirming that power peaks at an intermediate force (around 0.3 $F_0$ here).

```mermaid
flowchart TD
    A["Neural activation: motor unit recruitment and rate coding"] --> B["Muscle activation level"]
    B --> C["Force-length relationship"]
    B --> D["Force-velocity relationship"]
    C --> E["Active force"]
    D --> E
    F["Passive elements: titin, connective tissue"] --> G["Passive force"]
    E --> H["Total muscle-tendon force"]
    G --> H
    H --> I["Tendon transmits force to bone"]
    I --> J["Joint moment = force x moment arm"]
    J --> K["Segment motion"]
```

#### Muscle Fiber Types and Motor Units

A **motor unit** is one alpha motor neuron and all muscle fibers it innervates. Force is graded by **recruitment** (number of active units) and **rate coding** (firing frequency). The **size principle** states that motor units are generally recruited from small to large (slow to fast).

| Feature | Type I (slow oxidative) | Type IIa (fast oxidative-glycolytic) | Type IIx (fast glycolytic) |
| --- | --- | --- | --- |
| Contraction speed | Slow | Fast | Fastest |
| Force | Low | Intermediate | High |
| Fatigue resistance | High | Intermediate | Low |
| Mitochondria and capillaries | Many | Moderate | Few |
| Myoglobin | High | High | Low |
| Typical role | Posture, endurance | Mixed | Sprint, power |

Fiber-type nomenclature differs among species (for example, the fastest fibers in humans are called IIx, and rodents also have IIb fibers).

#### Types of Muscle Action

| Action | Muscle length change | Work and power | Examples |
| --- | --- | --- | --- |
| Isometric | None | Zero external work | Holding a posture |
| Concentric | Shortens | Positive (generates energy) | Lifting phase |
| Eccentric | Lengthens while active | Negative (absorbs energy) | Lowering a weight, landing |

Eccentric actions generate high force at low metabolic cost per unit force, but can cause delayed-onset muscle soreness and structural damage if unaccustomed.

#### Stretch-Shortening Cycle

A **stretch-shortening cycle (SSC)** is an eccentric action immediately followed by a concentric action. It enhances performance through elastic energy return, reflex contributions, and a favorable force-state at the start of shortening. The benefit diminishes if the delay between stretch and shortening (the coupling time) is too long.

### Tendons and Elastic Energy Storage

Tendons are springs in series with muscle fibers. The **elastic energy** stored in a tendon with stiffness $k$ stretched by $\Delta x$ is:

$$E = \tfrac{1}{2} k\,(\Delta x)^2 = \tfrac{1}{2} F\,\Delta x$$

The **resilience** (energy returned divided by energy stored) of mammalian tendon is high, often reported at roughly 90-95% (value depends on loading rate and tendon type).

**Example**

The Achilles tendon has stiffness $k = 200{,}000\ \text{N/m}$ (illustrative) and is stretched by 0.8 cm under load.

$$\Delta x = 0.008\ \text{m},\qquad E = \tfrac{1}{2}(200000)(0.008)^2 = 6.4\ \text{J}$$

**Output**

The tendon stores about 6.4 J. With a resilience of 93%, about 6.0 J is returned during recoil. During running, the Achilles tendon and the arch of the foot together contribute substantially to mechanical energy savings (often cited at several tens of joules per step, though quantities vary with speed and individual).

**Mechanisms of benefit:**

1. **Energy recycling**: elastic recoil returns energy that would otherwise be absorbed by muscles and dissipated as heat.
2. **Decoupling muscle and tendon length**: tendon stretch allows the muscle fibers to operate nearly isometrically at low shortening velocity, which is favorable on the force-velocity curve and reduces the cost of generating force.
3. **Power amplification**: tendon (or other elastic elements) can store energy slowly and release it rapidly, generating output power greater than muscle alone could deliver. Examples include the jumping of frogs, locusts, and bushbabies, the mantis shrimp strike, and the leg-spring catapults of fleas.

Power amplification in **latch-mediated spring actuation (LaMSA)** systems relies on a latch that holds the system while muscle loads the elastic element, followed by rapid release.

### Joint Biomechanics and Stability

#### Joint Loading

Joint reaction forces arise from muscle forces, external loads, and inertial forces. Because muscles act on short moment arms, joint compression can reach multiples of body weight. Estimates of peak compressive forces are often cited at roughly 2-3 times body weight at the hip and 2-4 times body weight at the knee in level walking, rising considerably during stair climbing, running, and jumping [estimates from instrumented implants and models; values vary with method and individual].

#### Cartilage and Load Distribution

Articular cartilage distributes loads over a larger area, and menisci increase contact area at the knee. Contact stress is:

$$\sigma = \frac{F}{A_{\text{contact}}}$$

Loss of meniscal tissue or cartilage reduces contact area and increases peak contact stress.

### Locomotion Mechanics

#### Walking as an Inverted Pendulum

During the stance phase of walking, the body vaults over a stiff stance limb, with the center of mass (COM) moving like an **inverted pendulum**. Kinetic energy and gravitational potential energy fluctuate approximately out of phase, and exchange between them recovers mechanical energy.

$$\text{Recovery} = \frac{\sum|\Delta E_{k}| + \sum|\Delta E_{p}| - \sum|\Delta E_{\text{tot}}|}{\sum|\Delta E_{k}| + \sum|\Delta E_{p}|}\times 100\%$$

In human walking at moderate speeds, recovery can reach roughly 60-70% (values peak near preferred walking speed and decrease at very slow and fast speeds).

The **Froude number** compares inertial and gravitational effects and is used to compare gait among sizes and species:

$$\text{Fr} = \frac{v^2}{g\,L}$$

where $v$ is forward speed, $g$ is gravitational acceleration, and $L$ is leg length. The walk-run transition in humans commonly occurs near $\text{Fr} \approx 0.5$ (a similar value is observed across many bipeds and quadrupeds), and the maximum walking speed predicted by the inverted pendulum model is limited to $\text{Fr} < 1$ (when centripetal acceleration would exceed $g$).

**Example**

A person has leg length (hip height) $L = 0.90$ m. Estimate the walk-run transition speed at $\text{Fr} = 0.5$.

$$v = \sqrt{\text{Fr}\,g\,L} = \sqrt{0.5 \times 9.8 \times 0.90} = \sqrt{4.41} = 2.1\ \text{m/s}$$

**Output**

The predicted transition speed is about 2.1 m/s (about 7.6 km/h), matching typical human walk-run transition speeds of about 2.0-2.2 m/s.

#### Running as a Spring-Mass System

In running, hopping, and trotting, the body bounces on compliant limbs, modeled as a point mass on a spring ("spring-mass model"). Kinetic and potential energies fluctuate **in phase**, with the elastic energy stored in tendons, ligaments, and muscles during the first half of stance and returned in the second half. The leg stiffness is:

$$k_{\text{leg}} = \frac{F_{\max}}{\Delta L}$$

where $F_{\max}$ is the peak vertical force and $\Delta L$ is the peak leg compression. Animals adjust leg stiffness to speed and surface stiffness; the overall system stiffness is relatively constant across running speeds in many species, with speed increase primarily achieved through greater touchdown angle changes and shorter contact times.

| Feature | Walking (inverted pendulum) | Running (spring-mass) |
| --- | --- | --- |
| COM height at mid-stance | Highest | Lowest |
| Kinetic and potential energy | Out of phase | In phase |
| Main energy saving | Pendular exchange | Elastic storage and return |
| Flight phase | None | Present |
| Leg posture | Relatively extended | More flexed |

```mermaid
flowchart LR
    subgraph Walk["Walking: inverted pendulum"]
        W1["Heel strike: COM low, KE high"] --> W2["Mid-stance: COM high, KE low"]
        W2 --> W3["Toe-off: COM low, KE high"]
    end
    subgraph Run["Running: spring-mass"]
        R1["Touchdown: leg uncompressed"] --> R2["Mid-stance: COM low, leg compressed, elastic energy stored"]
        R2 --> R3["Toe-off: elastic energy returned, flight phase begins"]
    end
```

#### Gaits of Quadrupeds

Quadrupeds shift among walking, trotting, and galloping, and the transition speed scales with body size. Transitions are commonly explained by minimizing metabolic cost, limiting musculoskeletal stress, or both. [Which factor is dominant is debated and can vary by species.] **Gait diagrams** show footfall timing, and **duty factor** decreases with speed.

#### Bipedal Hopping and Other Gaits

Kangaroos use hopping, in which tendon elastic recovery makes energy cost nearly independent of speed over a range of higher speeds. Arboreal primates, sprawling reptiles, and many invertebrates use specialized gaits adapted to their body plans and environments.

### Energetics of Locomotion

#### Metabolic Rate and Cost of Transport

Metabolic power is often measured by oxygen consumption. The **cost of transport (COT)** is the energy used to move a unit of body mass over a unit distance:

$$\text{COT} = \frac{P_{\text{met}}}{m\,v}$$

where $P_{\text{met}}$ is metabolic power (W), $m$ is body mass (kg), and $v$ is speed (m/s). The units are J/(kg·m). The **net** cost of transport subtracts resting metabolic rate; the **gross** cost includes it.

**Example**

A 70 kg person walks at 1.4 m/s with a net metabolic power of 250 W (illustrative).

$$\text{COT}_{\text{net}} = \frac{250}{70 \times 1.4} = \frac{250}{98} \approx 2.55\ \text{J/(kg·m)}$$

**Output**

The net cost of transport is about 2.6 J/(kg·m), comparable to commonly reported values for human walking at preferred speed (approximately 2-3 J/(kg·m) net; variation by individual and method).

#### Gross Efficiency

Mechanical efficiency is the ratio of external mechanical work to metabolic energy:

$$\eta = \frac{W_{\text{mech}}}{E_{\text{met}}}$$

Positive work by muscle has an upper efficiency of about 25% for the whole muscle system in many activities (muscle efficiency of about 20-25%), which constrains the metabolic cost of positive work. Elastic energy recovery can raise apparent efficiency above this limit because the stored energy does not require new metabolic input.

#### Preferred Speeds

Animals tend to select speeds within each gait that minimize COT. In human walking, COT as a function of speed is U-shaped, with a minimum near 1.2-1.4 m/s. For running, COT is nearly independent of speed for many mammals, giving a broadly flat COT curve across speeds.

#### Scaling of Metabolic Cost

Cost of transport per unit mass decreases with body size across species, following an approximate power law:

$$\text{COT} \propto M^{-0.3}$$

[approximate empirical relationship; the exponent varies among datasets and locomotor modes]

Thus a small animal expends much more energy per kilogram per meter than a large one. Among modes of locomotion, swimming is generally cheapest per unit distance, flying is intermediate, and running is most expensive, with notable exceptions among specific taxa.

(svg_diagram) Locomotion Cost of Transport by Mode (qualitative)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="Arial, Helvetica, sans-serif">

<rect x="0" y="0" width="640" height="360" fill="`#ffffff`" />

<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Locomotion Cost of Transport by Mode, Qualitative (svg_diagram)</text>



<line x1="70" y1="300" x2="600" y2="300" stroke="#444" stroke-width="2" />

<line x1="70" y1="50" x2="70" y2="300" stroke="#444" stroke-width="2" />

<text x="30" y="175" text-anchor="middle" font-size="13" fill="#222" transform="rotate(-90 30 175)">Cost of transport (relative)</text>

<text x="335" y="338" text-anchor="middle" font-size="13" fill="#222">Body mass (increasing, log scale)</text>



<path d="M90 90 Q300 150 580 200" fill="none" stroke="#b33" stroke-width="3" />



<path d="M90 140 Q300 190 580 235" fill="none" stroke="`#2e5c8a`" stroke-width="3" />



<path d="M90 190 Q300 235 580 270" fill="none" stroke="`#2a8a4a`" stroke-width="3" />



<g font-size="13">

<line x1="400" y1="60" x2="430" y2="60" stroke="#b33" stroke-width="3" />

<text x="438" y="65" fill="#222">Running</text>

<line x1="400" y1="82" x2="430" y2="82" stroke="`#2e5c8a`" stroke-width="3" />

<text x="438" y="87" fill="#222">Flying</text>

<line x1="400" y1="104" x2="430" y2="104" stroke="`#2a8a4a`" stroke-width="3" />

<text x="438" y="109" fill="#222">Swimming</text>

</g>

</svg>

The SVG above is a schematic of the general trend (decreasing cost with mass, and rank ordering of modes); it does not reproduce measured data.

### Scaling and Size Effects

#### Geometric Similarity

If an animal's shape is preserved while its linear dimension $L$ changes, then:

| Property | Scaling with $L$ |
| --- | --- |
| Length | $L$ |
| Surface and muscle/bone cross-sectional area | $L^2$ |
| Volume and mass | $L^3$ |
| Muscle force (proportional to cross-section) | $L^2$ |
| Stress due to body weight (weight/area) | $L^3/L^2 = L$ |
| Strength-to-weight ratio | $L^{-1}$ |

Larger animals under pure geometric similarity would experience proportionally higher skeletal stress. This is the rationale behind Galileo's square-cube law observations.

#### Allometry and Posture

To keep skeletal stress within safe limits, larger animals show **allometric** changes: relatively thicker bones, more upright (**columnar**) limb posture that increases effective mechanical advantage (EMA), and altered muscle proportions.

The **effective mechanical advantage** is:

$$\text{EMA} = \frac{r}{R}$$

where $r$ is the muscle's moment arm about the joint and $R$ is the moment arm of the ground reaction force. Small mammals tend to have crouched postures (low EMA), while large mammals have straighter limbs (high EMA), reducing the muscle force required to support body weight. Biewener's studies of mammals across several orders of magnitude of body mass showed that EMA scales approximately as $M^{0.26}$ [empirical; used as a general trend, not a universal law].

#### Jumping and Scaling

Jump height from a take-off with muscle mass-specific power would be, under simplified assumptions, approximately independent of body size. Animals with power-amplifying systems (fleas, locusts, frogs) achieve unusually high accelerations relative to what direct muscle contraction alone would allow.

**Example**

Compute the take-off velocity and jump height for an animal whose legs accelerate its body over a distance $d = 0.20$ m with constant acceleration $a = 50\ \text{m/s}^2$ (illustrative).

$$v^2 = 2ad = 2 \times 50 \times 0.20 = 20\ \text{m}^2/\text{s}^2 \Rightarrow v = 4.47\ \text{m/s}$$

Rising height (ignoring drag): $h = \frac{v^2}{2g} = \frac{20}{19.6} \approx 1.02$ m.

**Output**

The take-off speed is about 4.5 m/s, and the center of mass rises about 1.0 m above its take-off position.

### Biomechanics of Fluid Environments

#### Reynolds Number and Flow Regimes

$$\text{Re} = \frac{\rho\,v\,L}{\mu}$$

where $\rho$ is fluid density, $v$ is speed, $L$ is characteristic length, and $\mu$ is dynamic viscosity. At low Re (such as bacterial flagellar swimming, where Re can be on the order of $10^{-5}$), viscous forces dominate and motion stops almost immediately when thrust ceases. At high Re (fish, whales, birds), inertial forces dominate and organisms exploit vortices and unsteady flow.

| Regime | Typical organisms | Strategy |
| --- | --- | --- |
| Re \<\< 1 | Bacteria, sperm, ciliates | Non-reciprocal (time-asymmetric) motions such as rotating helical flagella, beating cilia |
| Intermediate Re | Small insects, larval fish, copepods | Mixed viscous-inertial effects |
| Re \>\> 1 | Fish, dolphins, birds, large insects | Lift-based or added-mass thrust, streamlining |

#### Drag

Drag on a body moving through a fluid at high Re is approximately:

$$F_D = \tfrac{1}{2}\,\rho\,C_D\,A\,v^2$$

where $C_D$ is the drag coefficient and $A$ is a reference area. Power to overcome drag scales as $v^3$:

$$P_D = F_D\,v = \tfrac{1}{2}\,\rho\,C_D\,A\,v^3$$

**Example**

A swimmer has $C_D A = 0.04\ \text{m}^2$ (illustrative) in water ($\rho = 1000\ \text{kg/m}^3$) and swims at 1.5 m/s.

$$F_D = 0.5 \times 1000 \times 0.04 \times (1.5)^2 = 45\ \text{N}$$



$$P_D = 45 \times 1.5 = 67.5\ \text{W}$$

**Output**

The swimmer must supply about 67.5 W to overcome drag at 1.5 m/s. At 2.0 m/s the drag power rises to $0.5\times1000\times0.04\times(2.0)^3 = 160$ W, a factor of about 2.4 for a 33% increase in speed, illustrating the cubic dependence of power on speed.

#### Swimming Modes

| Mode | Description | Examples |
| --- | --- | --- |
| Anguilliform | Whole-body undulation | Eels, lampreys |
| Subcarangiform / carangiform | Undulation mostly in the posterior body | Trout, many teleosts |
| Thunniform | Rigid body, high-aspect-ratio tail oscillation | Tuna, some sharks, dolphins (vertical) |
| Ostraciiform | Tail-only oscillation | Boxfish |
| Labriform and other median/paired fin modes | Pectoral or median fin oscillation | Wrasses, rays |
| Jet propulsion | Pressurized expulsion of water | Squid, jellyfish, scallops |
| Ciliary and flagellar | Beating of cilia or flagella | Protists, sperm |

Efficient propulsion by oscillating foils depends on the **Strouhal number**:

$$\text{St} = \frac{f\,A}{U}$$

where $f$ is the tail-beat frequency, $A$ is the peak-to-peak amplitude, and $U$ is forward speed. Many swimming and flying animals operate in the range $0.2 < \text{St} < 0.4$, a range associated with high propulsive efficiency (Taylor, Nudds, and Thomas, 2003; the range is empirical).

#### Flight

**Lift** on a wing is:

$$L = \tfrac{1}{2}\,\rho\,C_L\,S\,v^2$$

where $C_L$ is the lift coefficient and $S$ is the wing area. In steady level flight, lift equals weight, so the minimum airspeed supporting weight is:

$$v_{\text{stall}} = \sqrt{\frac{2\,m\,g}{\rho\,S\,C_{L,\max}}}$$

**Example**

A bird of mass 1.0 kg with wing area $S = 0.20\ \text{m}^2$ and $C_{L,\max} = 1.5$ flies in air with $\rho = 1.2\ \text{kg/m}^3$.

$$v_{\text{stall}} = \sqrt{\frac{2 \times 1.0 \times 9.8}{1.2 \times 0.20 \times 1.5}} = \sqrt{\frac{19.6}{0.36}} = \sqrt{54.4} \approx 7.4\ \text{m/s}$$

**Output**

The minimum steady flight speed is about 7.4 m/s. A bird with larger wing area (lower wing loading) can fly more slowly, which is why soaring birds have broad wings.

**Wing loading** $m g / S$ increases with body size, so larger fliers need higher flight speeds. Hummingbirds and insects often hover using unsteady mechanisms (leading-edge vortices, wing rotation, and wake capture), and flapping flight involves a downstroke that generates most of the weight support and thrust.

### Neural Control and Coordination

- **Central pattern generators (CPGs)**: spinal circuits that produce rhythmic locomotor output without rhythmic sensory input (demonstrated in lamprey, cat, and other vertebrates, and implicated in human locomotion).
- **Sensory feedback**: muscle spindles (length and rate), Golgi tendon organs (force), cutaneous receptors, and joint receptors modulate the pattern and phase transitions.
- **Muscle synergies**: groups of muscles co-activated as modules, reducing the dimensionality of control. [Their neural basis remains debated.]
- **Stretch reflex**: a monosynaptic reflex arc through muscle spindle afferents (Ia) that excites homonymous alpha motor neurons.
- **Descending control**: motor cortex, basal ganglia, cerebellum, and brainstem pathways initiate and adapt movement.

```mermaid
flowchart TD
    A["Motor cortex, brainstem, cerebellum, basal ganglia"] --> B["Spinal central pattern generators"]
    B --> C["Alpha motor neurons"]
    C --> D["Muscle activation"]
    D --> E["Force, joint moment, limb motion"]
    E --> F["Sensors: muscle spindles, Golgi tendon organs, cutaneous receptors"]
    F --> B
    F --> A
```

### Measurement and Modeling Methods

| Method | Measures | Notes |
| --- | --- | --- |
| Motion capture (optical markers, IMUs) | Segment and joint kinematics | Soft-tissue artifact limits accuracy |
| Force plates | GRF and center of pressure | Provide kinetic input for inverse dynamics |
| Electromyography (EMG) | Muscle electrical activity | Indicates activation timing and relative level; not a direct force measure |
| Ultrasound imaging | Muscle fascicle and tendon behavior in vivo | Used to measure fascicle length changes |
| Indirect calorimetry | Oxygen uptake and CO₂ output | Estimates metabolic power |
| Pressure sensors | Plantar and contact pressure | Evaluate foot loading |
| Instrumented implants | In vivo joint forces | Rare; provide validation data |
| Musculoskeletal modeling (OpenSim and similar) | Muscle forces, joint loads | Rely on assumptions about muscle recruitment and parameters |
| Finite element analysis | Stress and strain distributions in tissue | Depends on geometry and material property accuracy |
| Particle image velocimetry (PIV) | Flow fields around swimming or flying animals | Used to quantify wake structure |

#### Inverse Dynamics Procedure

1. Record segment kinematics and GRFs.
2. Define segment mass, center of mass location, and moment of inertia (anthropometric tables).
3. Compute linear and angular accelerations.
4. Starting from the distal segment (foot), apply Newton-Euler equations:

$$\sum F = m\,a_{\text{COM}},\qquad \sum M_{\text{COM}} = I\,\alpha$$

5. Solve for the net joint force and moment, then pass them to the next proximal segment with equal and opposite sign.
6. Compute joint power and work.

Net joint moments represent the combined effect of all muscles and tissues crossing the joint and cannot distinguish individual muscle forces (the **redundancy problem**: more muscles than degrees of freedom). Optimization or EMG-driven methods are needed to estimate individual forces.

### Applications and Clinical Relevance

| Area | Relevance |
| --- | --- |
| Gait pathology | Cerebral palsy, stroke, Parkinson disease, osteoarthritis alter spatiotemporal parameters, joint moments, and symmetry |
| Prosthetics and orthotics | Prosthetic feet use energy-storing-and-returning elements that mimic tendon function |
| Sports performance | Optimization of technique, equipment, and training loads |
| Injury mechanics | Overload, repetitive loading, and rapid loading rates relate to stress fractures, tendinopathy, ligament injuries |
| Ergonomics | Lifting limits and posture-related spinal loads |
| Rehabilitation | Task-specific training uses neural plasticity and tissue adaptation |
| Robotics and bioinspiration | Legged robots, exoskeletons, and soft actuators borrow principles of tendon elasticity, CPGs, and morphological computation |
| Comparative biology | Locomotor morphology interpreted through functional demands |

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| Muscles push | Muscles can only generate pulling (tensile) force; pushing is achieved through lever and joint arrangements and antagonistic pairs |
| Stronger muscle means faster movement | Speed depends on fiber length, architecture, and the force-velocity relationship; high force and high velocity trade off |
| Larger animals are proportionally stronger | Absolute force rises with size, but strength relative to weight declines, so large animals adopt more upright postures |
| Elastic energy storage is free energy | Energy returned by elastic structures comes from earlier work done on them and offsets muscle work; it does not create energy |
| Joint moment equals muscle force | Net joint moment is the sum of the moments of all active and passive structures, and a given moment can result from different muscle force combinations |
| Walking and running use the same mechanics | Walking uses pendular exchange, whereas running uses elastic bouncing |

**Conclusion**

Biomechanics of movement integrates mechanics with physiology to explain how organisms generate, transmit, and use forces to move. Muscle properties (the force-length and force-velocity relationships, architecture, and fiber type), tendon elasticity, skeletal lever geometry, and neural control combine to determine joint moments, limb dynamics, and whole-body energetics. Walking and running are described by pendular and spring-mass models, and scaling principles explain how posture, strength, and locomotor cost change with body size. In fluids, drag, lift, and Reynolds-number effects shape propulsion strategies in swimming and flight. Quantitative tools such as inverse dynamics, EMG, imaging, and modeling allow these principles to be applied in medicine, sport, engineering, and comparative biology.

**Related Topics**

- Skeletal muscle structure and the sliding filament mechanism
- Muscle fiber types, motor units, and neuromuscular control
- Bone structure and remodeling
- Joints and connective tissue
- Neural control of locomotion and central pattern generators
- Energetics and metabolism during exercise
- Comparative locomotion: swimming, flying, and terrestrial gaits
- Musculoskeletal modeling and simulation
- Prosthetics, exoskeletons, and bioinspired robotics
- Fluid dynamics of swimming and flapping flight