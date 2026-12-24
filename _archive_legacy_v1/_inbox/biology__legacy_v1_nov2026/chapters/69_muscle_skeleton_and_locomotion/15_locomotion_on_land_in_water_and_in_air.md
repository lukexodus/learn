## Locomotion on Land, in Water and in Air


### Overview

**Locomotion** is the active movement of an organism from one place to another. Every locomotor mode must solve the same physical problem: generate a net force against the environment (ground, water, or air) that overcomes resistive forces (gravity, drag, friction) and produces useful propulsion. The media differ sharply in density, viscosity, and support:

| Property (approx., 20 °C) | Air | Fresh water | Consequence |
| --- | --- | --- | --- |
| Density $\rho$ | about 1.2 kg/m³ | about 1000 kg/m³ | Water supports weight via buoyancy; air does not |
| Dynamic viscosity $\mu$ | about $1.8\times10^{-5}$ Pa·s | about $1.0\times10^{-3}$ Pa·s | Viscous effects matter at larger sizes in water |
| Kinematic viscosity $\nu=\mu/\rho$ | about $1.5\times10^{-5}$ m²/s | about $1.0\times10^{-6}$ m²/s | Reynolds number is typically higher in water for the same size and speed |
| Gravitational support | None (organism must generate lift) | Buoyancy can offset weight | Flight is energetically demanding per unit time; swimming is cheap per unit distance |

**Key Points**

- Land locomotion is dominated by gravity and ground reaction forces, and relies on levers, muscle-tendon springs, and gait selection.
- Aquatic locomotion is dominated by drag, added mass, and vortex-based thrust, with buoyancy largely cancelling weight.
- Aerial locomotion requires generating lift and thrust, with wing loading and flapping kinematics governing performance.
- The **Reynolds number** $\text{Re}=\rho vL/\mu$ and the **Froude number** $\text{Fr}=v^2/(gL)$ organize comparisons across body sizes and media.
- The **cost of transport** (COT) generally follows swimming < flying < running per unit mass and distance for animals of comparable size, with exceptions among specific taxa.
- Convergent evolution has produced similar solutions (streamlined bodies, high-aspect-ratio oscillating foils, elastic energy storage) in unrelated lineages.

### Physical Principles Shared Across Media

#### Newton's Laws and Net Force

Propulsion follows from Newton's third law: the animal pushes on the environment and the environment pushes back. The mean net forward force is thrust minus resistance:

$$F_{\text{net}} = T - F_{\text{resist}}$$

At constant average speed, $F_{\text{net}}=0$ and thrust balances resistance.

#### Dimensionless Numbers

| Number | Definition | Meaning | Typical use |
| --- | --- | --- | --- |
| Reynolds number | $\text{Re}=\dfrac{\rho vL}{\mu}$ | Ratio of inertial to viscous forces | Flow regime in swimming and flight |
| Froude number | $\text{Fr}=\dfrac{v^2}{gL}$ | Ratio of inertial to gravitational forces | Gait transitions on land; surface swimming |
| Strouhal number | $\text{St}=\dfrac{fA}{U}$ | Oscillation frequency and amplitude relative to forward speed | Efficiency of flapping and undulating propulsors |
| Reduced frequency | $k=\dfrac{\pi f c}{U}$ | Unsteadiness of flow around a wing or fin of chord $c$ | Distinguishes quasi-steady from unsteady regimes |
| Duty factor | $\beta=\dfrac{t_{\text{contact}}}{t_{\text{stride}}}$ | Fraction of stride for which a foot is on the ground | Gait classification |

#### Energy Accounting

Metabolic power is converted to mechanical power with limited efficiency:

$$\eta_{\text{total}}=\eta_{\text{muscle}}\,\eta_{\text{transmission}}\,\eta_{\text{propulsion}}$$

where $\eta_{\text{muscle}}$ is roughly 0.2-0.25 for vertebrate skeletal muscle (value depends on the activity), $\eta_{\text{transmission}}$ describes losses in the musculoskeletal linkage, and $\eta_{\text{propulsion}}$ is the fraction of mechanical power that does useful work on the environment (Froude efficiency in fluids).

The **cost of transport** is:

$$\text{COT}=\frac{P_{\text{met}}}{m\,v}\quad[\text{J}\,\text{kg}^{-1}\,\text{m}^{-1}]$$

Across species, mass-specific COT decreases with body mass approximately as $M^{-0.3}$ [approximate empirical relationship; exponents vary among datasets and modes].

```mermaid
flowchart TD
    A["Metabolic energy (ATP)"] --> B["Muscle work (efficiency about 20-25%)"]
    B --> C["Skeletal or wing/fin linkage"]
    C --> D["Force on environment"]
    D --> E{"Medium"}
    E -->|"Land"| F["Ground reaction force: support and propulsion"]
    E -->|"Water"| G["Thrust via drag, lift, added mass, jets"]
    E -->|"Air"| H["Lift for weight support plus thrust"]
    F --> I["Forward motion"]
    G --> I
    H --> I
```

### Locomotion on Land

#### Challenges of Terrestrial Life

- **Weight support**: no buoyancy, so the skeleton and muscles must continuously resist gravity.
- **Friction and traction**: propulsion depends on adequate friction between foot and substrate.
- **Variable terrain**: substrate compliance, slope, and obstacles demand adaptive control.
- **Thermoregulation and water balance** affect sustained activity (indirectly shaping locomotor endurance).

#### Limb Posture and Skeletal Support

| Posture | Description | Examples | Mechanical consequence |
| --- | --- | --- | --- |
| Sprawling | Limbs project laterally; body near the ground | Salamanders, lizards | Large bending moments on limb bones; lateral undulation of trunk contributes to stride |
| Semi-erect | Intermediate | Crocodilians (high walk), many small mammals | Intermediate |
| Erect (parasagittal) | Limbs beneath the body | Large mammals, birds, dinosaurs | Ground reaction force passes close to joints, high effective mechanical advantage; lower muscle forces |

The **effective mechanical advantage** is:

$$\text{EMA}=\frac{r}{R}$$

where $r$ is the muscle moment arm and $R$ is the moment arm of the ground reaction force about the joint. Small mammals have crouched postures (low EMA), and large mammals have straighter limbs (higher EMA), which is a major reason skeletal stress remains within safe limits as body mass increases (empirical scaling trend, not universal).

#### Walking: The Inverted Pendulum

In walking, the stiff stance leg acts as an inverted pendulum. The center of mass (COM) rises and slows in the first half of stance (kinetic energy converted to gravitational potential energy) and falls and speeds up in the second half. Kinetic and potential energy fluctuate approximately out of phase.

$$\text{Recovery}=\frac{\sum|\Delta E_k|+\sum|\Delta E_p|-\sum|\Delta E_{\text{tot}}|}{\sum|\Delta E_k|+\sum|\Delta E_p|}\times100\%$$

Humans recover roughly 60-70% of mechanical energy at preferred walking speed (peak near moderate speeds; lower at very slow and very fast speeds).

The pendulum model limits walking speed. The centripetal acceleration of the COM about the foot cannot exceed $g$:

$$\frac{v^2}{L}\le g \;\Rightarrow\; \text{Fr}=\frac{v^2}{gL}\le 1$$

Walk-run transitions in humans and many other animals occur near $\text{Fr}\approx0.5$.

**Example**

A bird (a long-legged wader) has hip height $L=0.50$ m. Find the walk-run transition speed at $\text{Fr}=0.5$ and the theoretical maximum walking speed at $\text{Fr}=1$.

$$v_{\text{trans}}=\sqrt{0.5\times9.8\times0.50}=\sqrt{2.45}\approx1.57\ \text{m/s}$$



$$v_{\max,\text{walk}}=\sqrt{1\times9.8\times0.50}=\sqrt{4.9}\approx2.21\ \text{m/s}$$

**Output**

Transition is predicted near 1.6 m/s, and the upper limit for pendular walking near 2.2 m/s. These are theoretical estimates; real animals depart from them depending on morphology and gait.

#### Running, Hopping, and Trotting: The Spring-Mass Model

In bouncing gaits, the body behaves as a mass on a spring. Kinetic and gravitational potential energy fluctuate **in phase**, and the elastic energy of tendons, ligaments, and muscle is stored in the first half of stance and returned in the second half.

$$k_{\text{leg}}=\frac{F_{\max}}{\Delta L}$$

where $F_{\max}$ is the peak vertical force and $\Delta L$ is the maximum leg compression. During bouncing, the contact time $t_c$ relates to the vertical stiffness $k_{\text{vert}}$ approximately as:

$$t_c\approx\pi\sqrt{\frac{m}{k_{\text{vert}}}}$$

**Example**

A 70 kg runner has a peak vertical force of 2100 N, with the center of mass compressing by 0.10 m during stance. Estimate vertical stiffness and contact time.

$$k_{\text{vert}}=\frac{2100}{0.10}=21{,}000\ \text{N/m}$$



$$t_c\approx\pi\sqrt{\frac{70}{21000}}=\pi\sqrt{0.003333}=\pi(0.0577)\approx0.18\ \text{s}$$

**Output**

Stiffness is about 21 kN/m and the contact time about 0.18 s, in the range reported for moderate-speed human running (values vary with speed, surface, and individual).

| Feature | Walking | Running |
| --- | --- | --- |
| Model | Inverted pendulum | Spring-mass |
| COM height at mid-stance | Highest | Lowest |
| Kinetic and potential energy | Out of phase | In phase |
| Duty factor | Above 0.5 | Below 0.5 |
| Flight phase | No | Yes |
| Main energy saving | Pendular exchange | Elastic storage and return |

#### Gaits of Quadrupeds

| Gait | Footfall pattern | Features |
| --- | --- | --- |
| Walk | Four-beat lateral sequence; at least two feet on the ground at most times | Pendular mechanics |
| Trot | Diagonal pairs move together | Spring-mass bouncing; common at intermediate speed |
| Pace | Lateral pairs move together | Used by some camelids and dogs |
| Canter and gallop | Asymmetrical; three- to four-beat with a suspension phase | High speed; spinal flexion contributes to stride length in some species |
| Bound | Fore and hind pairs alternate | Common in small mammals |

Quadrupeds select gaits that reduce metabolic cost, limit peak musculoskeletal stress, or both. [Which factor dominates is debated and can vary by species.] The **dynamic similarity hypothesis** predicts that animals of different size move in dynamically similar fashion at equal Froude numbers, which explains why gait transitions occur at higher speeds in larger animals.

#### Muscle-Tendon Design for Cursorial Locomotion

- Distal limb muscles tend to have short fibers and long tendons, keeping the limb's distal mass low (reducing the moment of inertia about the hip for faster swing) while allowing elastic energy storage.
- Proximal muscles tend to be large with longer fibers and perform much of the work.
- Tendon strain in running can reach several percent, and resilience is high (often 90-95%).

**Example**

Energy stored in a stretched tendon: $E=\tfrac12k(\Delta x)^2$. A tendon with stiffness $k=2.0\times10^5$ N/m stretched 0.8 cm stores:

$$E=\tfrac12(2.0\times10^5)(0.008)^2=6.4\ \text{J}$$

**Output**

About 6.4 J is stored; at 93% resilience, about 6.0 J is returned. Over many steps, this recycling reduces the muscle work (and metabolic cost) needed per stride.

#### Specialized Terrestrial Locomotion

| Mode | Mechanism | Examples |
| --- | --- | --- |
| Hopping (bipedal) | Elastic tendons; energy cost relatively independent of speed over a range | Kangaroos, wallabies, jerboas |
| Saltation by latch-mediated spring actuation | Slow loading of an elastic element, rapid release | Frogs (tendon and muscle), locusts, fleas |
| Climbing | Adhesion (gecko setae using van der Waals forces, tree frog toe pads using wet adhesion), claws, grasping | Geckos, primates, sloths |
| Brachiation | Pendular swinging below supports with a energy exchange between kinetic and potential energy | Gibbons |
| Limbless (serpentine) | Lateral undulation, concertina, sidewinding, rectilinear movement | Snakes, legless lizards |
| Peristaltic crawling | Waves of circular and longitudinal muscle contraction against a hydrostatic skeleton | Earthworms |
| Many-legged gaits | Metachronal waves of leg movement | Millipedes, centipedes |
| Insect hexapod gaits | Alternating tripod: front and hind legs on one side with the middle leg of the other | Cockroaches, ants, beetles |
| Water-surface running | Slapping and stroking of the surface to generate impulse | Basilisk lizards |
| Surface-tension walking | Hydrophobic legs deforming the surface | Water striders |

(svg_diagram) Alternating Tripod Gait of a Hexapod

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="Arial, Helvetica, sans-serif">

<rect x="0" y="0" width="640" height="320" fill="`#ffffff`" />

<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Alternating Tripod Gait of a Hexapod (svg_diagram)</text>



<text x="160" y="60" text-anchor="middle" font-size="14" font-weight="bold" fill="#222">Phase A</text>

<ellipse cx="160" cy="160" rx="22" ry="70" fill="`#d2bb88`" stroke="#555" stroke-width="2" />



<line x1="140" y1="115" x2="85" y2="95" stroke="`#2e5c8a`" stroke-width="5" />

<line x1="138" y1="160" x2="75" y2="160" stroke="#b33" stroke-width="5" />

<line x1="140" y1="205" x2="85" y2="225" stroke="`#2e5c8a`" stroke-width="5" />



<line x1="180" y1="115" x2="235" y2="95" stroke="#b33" stroke-width="5" />

<line x1="182" y1="160" x2="245" y2="160" stroke="`#2e5c8a`" stroke-width="5" />

<line x1="180" y1="205" x2="235" y2="225" stroke="#b33" stroke-width="5" />



<text x="480" y="60" text-anchor="middle" font-size="14" font-weight="bold" fill="#222">Phase B</text>

<ellipse cx="480" cy="160" rx="22" ry="70" fill="`#d2bb88`" stroke="#555" stroke-width="2" />

<line x1="460" y1="115" x2="405" y2="95" stroke="#b33" stroke-width="5" />

<line x1="458" y1="160" x2="395" y2="160" stroke="`#2e5c8a`" stroke-width="5" />

<line x1="460" y1="205" x2="405" y2="225" stroke="#b33" stroke-width="5" />

<line x1="500" y1="115" x2="555" y2="95" stroke="`#2e5c8a`" stroke-width="5" />

<line x1="502" y1="160" x2="565" y2="160" stroke="#b33" stroke-width="5" />

<line x1="500" y1="205" x2="555" y2="225" stroke="`#2e5c8a`" stroke-width="5" />



<line x1="200" y1="285" x2="230" y2="285" stroke="`#2e5c8a`" stroke-width="5" />

<text x="238" y="290" font-size="13" fill="#222">Tripod 1 (stance in A, swing in B)</text>

<line x1="200" y1="305" x2="230" y2="305" stroke="#b33" stroke-width="5" />

<text x="238" y="310" font-size="13" fill="#222">Tripod 2 (swing in A, stance in B)</text>

</svg>

#### Terrestrial Energetics

- Human walking net COT is about 2-3 J/(kg·m), with a U-shaped dependence on speed and a minimum near 1.2-1.4 m/s.
- Running COT in many mammals is nearly independent of speed (a flat curve).
- Smaller animals have higher mass-specific COT.

### Locomotion in Water

#### Challenges and Advantages

- **Support**: Buoyancy approximately cancels weight if body density is close to water density (neutral buoyancy), so no work is spent on weight support.
- **Resistance**: High density and viscosity cause large drag, and drag power rises steeply with speed.
- **Three-dimensional movement**: Control of pitch, roll, yaw, and depth is needed.

#### Flow Regimes

| Regime | Re | Organisms | Strategy |
| --- | --- | --- | --- |
| Viscous-dominated | Below about 1 | Bacteria, sperm, ciliates | Non-reciprocal motion (helical flagella, metachronal ciliary waves) |
| Intermediate | About 1 to $10^3$ | Copepods, larval fish, small jellyfish | Mixed viscous and inertial effects |
| Inertia-dominated | Above about $10^3$ (up to $10^8$ for whales) | Adult fish, squid, dolphins, whales | Lift-based thrust, jets, vortex shedding |

At very low Re, Purcell's **scallop theorem** states that a reciprocal motion (one that retraces the same configuration sequence in reverse) produces no net displacement. Swimmers at low Re therefore use non-reciprocal strokes.

**Example**

Estimate Re for a swimming fish and a bacterium.

- Fish: $L=0.30$ m, $v=1.0$ m/s, $\nu=1.0\times10^{-6}$ m²/s: $\text{Re}=vL/\nu=1.0\times0.30/10^{-6}=3.0\times10^5$.
- Bacterium: $L=2\ \mu\text{m}$, $v=20\ \mu\text{m/s}$: $\text{Re}=(2\times10^{-5})(2\times10^{-6})/10^{-6}=4\times10^{-5}$.

**Output**

The fish operates at $\text{Re}\approx3\times10^5$ (inertia-dominated), and the bacterium at $\text{Re}\approx4\times10^{-5}$ (viscosity-dominated). The nine-order-of-magnitude difference explains why the two use fundamentally different propulsion mechanisms.

#### Drag

At high Re, the total drag on a body is:

$$F_D=\tfrac12\rho C_D A v^2$$

with components of **skin friction (viscous)** drag, **pressure (form)** drag, and for surface swimmers, **wave** drag. Streamlining (fineness ratio, the ratio of length to maximum diameter, of roughly 4-7 for minimal total drag in many designs, approximate) reduces pressure drag.

Power to overcome drag scales as the cube of speed:

$$P_D=F_Dv=\tfrac12\rho C_DAv^3$$

**Example**

A dolphin-like body with $C_DA=0.05\ \text{m}^2$ in seawater ($\rho=1025\ \text{kg/m}^3$) swims at 3.0 m/s.

$$F_D=0.5\times1025\times0.05\times(3.0)^2=230.6\ \text{N}$$



$$P_D=230.6\times3.0\approx692\ \text{W}$$

**Output**

About 690 W is needed against drag at 3 m/s. If speed doubles to 6 m/s, drag rises by a factor of four and power by a factor of eight, to about 5.5 kW (assuming constant $C_D$, which is an idealization).

**Drag reduction mechanisms proposed or documented:**

- Streamlined body shape and laminar boundary-layer maintenance (extent in live animals is debated).
- Mucus coatings (polymer drag reduction effects reported in some fishes) [mechanism and magnitude uncertain].
- Riblet-like denticles on shark skin that alter near-wall turbulence [laboratory studies show reductions in some conditions; extent in living animals is still studied].
- Body undulation and "drafting" in schools and in formation (energy saving via wake interaction).

#### Propulsion Principles

**Thrust generation** can be explained by:

1. **Reaction force from accelerating water** (momentum flux): $T=\dot m\,(u_{\text{jet}}-U)$ for a jet.
2. **Lift-based thrust** from oscillating foils (tail fins, pectoral fins).
3. **Added-mass and vortex ring dynamics**: acceleration of water around the body requires force equal to the added mass times acceleration.
4. **Drag-based paddling** by oar-like limbs (rowing), which is simpler but less efficient at high speeds.

The **Froude (propulsive) efficiency** of a propeller or oscillating foil is:

$$\eta_F=\frac{T\,U}{T\,U+P_{\text{wake}}}\approx\frac{2U}{U+u_w}$$

where $U$ is forward speed, $u_w$ is the mean velocity of the wake (jet) and $P_{\text{wake}}$ is kinetic energy lost to the wake per unit time. Efficiency is higher when a large mass of water is accelerated by a small amount (large propulsor area, low jet velocity).

**Example**

A swimming animal moves forward at $U=1.0$ m/s and accelerates water to a mean wake velocity of $u_w=1.4$ m/s relative to the stationary fluid frame (ideal actuator model).

$$\eta_F\approx\frac{2(1.0)}{1.0+1.4}=\frac{2.0}{2.4}\approx0.83$$

**Output**

The idealized Froude efficiency is about 0.83. Real swimming efficiency is lower because of viscous losses and unsteady effects (measured propulsive efficiencies often range from roughly 0.5 to 0.9 depending on the species and method).

**Strouhal number:**

$$\text{St}=\frac{fA}{U}$$

Many swimming fish, cetaceans, and flying birds and bats cruise at $0.2<\text{St}<0.4$, a range associated with high propulsive efficiency (empirical result from Taylor, Nudds and Thomas, 2003).

#### Swimming Modes

| Mode | Body region used | Features | Examples |
| --- | --- | --- | --- |
| Anguilliform | Whole body | Wave amplitude large along the length; good maneuverability | Eels, lampreys |
| Subcarangiform | Posterior half | Intermediate | Trout |
| Carangiform | Posterior third | Efficient cruising | Mackerel, jacks |
| Thunniform | Caudal peduncle and tail only | Rigid body, high-aspect-ratio lunate tail; very efficient at high speed; keels on the peduncle | Tuna, lamnid sharks, some cetaceans (vertical flukes) |
| Ostraciiform | Tail only | Low speed; stable | Boxfishes |
| Labriform | Pectoral fins (rowing or flapping) | Precise low-speed maneuvering | Wrasses, parrotfishes |
| Rajiform and mobuliform | Undulation or flapping of pectoral fins | "Flying" through water | Skates, manta rays |
| Gymnotiform and balistiform | Long anal or dorsal fins | Body held straight, allowing backward swimming | Knifefishes, triggerfishes |
| Jet propulsion | Mantle cavity contraction | Rapid escape; also cyclic jets for cruising | Squid, octopus, scallops, salps |
| Medusan | Bell pulsation | Rowing plus suction (vortex ring) effects | Jellyfish |
| Paddling (limbs) | Hindlimbs or webbed feet | Drag-based or lift-based | Ducks, frogs, turtles (lift-based flippers), penguins (wing-propelled) |
| Ciliary and flagellar | Cilia and flagella | Low Re propulsion | Paramecium, sperm, Chlamydomonas |

```mermaid
flowchart TD
    A["Aquatic locomotion"] --> B["Body and caudal fin (BCF)"]
    A --> C["Median and paired fin (MPF)"]
    A --> D["Jet propulsion"]
    A --> E["Limb or flipper paddling"]
    A --> F["Cilia and flagella"]
    B --> B1["Anguilliform"]
    B --> B2["Carangiform / Subcarangiform"]
    B --> B3["Thunniform"]
    C --> C1["Labriform"]
    C --> C2["Rajiform / Mobuliform"]
    C --> C3["Gymnotiform / Balistiform"]
    D --> D1["Squid, octopus, scallop"]
    D --> D2["Jellyfish bell pulsation"]
    E --> E1["Drag-based paddling"]
    E --> E2["Lift-based flapping flippers"]
```

#### Muscle Arrangement in Fish

- Fish axial muscle is organized into **myomeres** (W- or zigzag-shaped blocks) separated by myosepta (connective tissue sheets).
- **Red (slow oxidative) muscle** forms a thin lateral strip powering sustained cruising; **white (fast glycolytic) muscle** forms the bulk of the body and powers burst swimming and escape responses.
- A traveling wave of curvature passes from head to tail, with the wave speed exceeding forward swimming speed in most undulatory swimmers.
- Tendons in the caudal region (in tuna, for example) transmit force from the myomeres to the tail with small body motion.

**Swimming performance categories:**

| Category | Duration | Muscle | Example |
| --- | --- | --- | --- |
| Sustained | More than 200 min | Red | Cruising |
| Prolonged | Seconds to minutes (20 s to 200 min) | Red and white | High-speed endurance |
| Burst | Less than about 20 s | White | Escape, prey capture |

The **C-start** and **S-start** are fast-start escape responses driven by Mauthner cell-mediated activation in many teleosts; fast-starts can reach accelerations of many body lengths per second squared (values depend on species and method).

#### Buoyancy Control

| Mechanism | Description | Examples |
| --- | --- | --- |
| Swim bladder | Gas-filled organ adjusting buoyancy | Most teleosts |
| Lipid storage | Low-density oils (squalene) in the liver | Sharks |
| Dynamic lift | Pectoral fin and body lift generated by forward motion | Sharks, tunas (no swim bladder in tunas) |
| Gas-filled shell | Chambered shell with adjustable gas and liquid | Nautilus, cuttlefish (cuttlebone) |
| Ammonium ion replacement | Exchanging heavy ions for lighter ions | Some deep-sea squids |
| Blubber and lung volume | Fat and air stores | Marine mammals |

For neutral buoyancy, the average density of the animal equals that of the surrounding water:

$$\rho_{\text{animal}}=\rho_{\text{water}}\;\Leftrightarrow\;\text{weight}=\rho_{\text{water}}\,g\,V$$

**Example**

A fish has mass 1.00 kg and volume 0.00097 m³ without a swim bladder. The surrounding water has density 1000 kg/m³. Determine the gas volume needed in the swim bladder for neutral buoyancy (ignoring the gas mass).

Neutral buoyancy requires total volume $V_{\text{tot}}=m/\rho_{\text{water}}=1.00/1000=0.00100$ m³.

$$V_{\text{gas}}=V_{\text{tot}}-V_{\text{tissue}}=0.00100-0.00097=0.00003\ \text{m}^3=30\ \text{cm}^3$$

**Output**

A gas volume of about 30 cm³ (3% of body volume) offsets the density difference. This is consistent with typical teleost swim bladders occupying roughly 5% of body volume in freshwater fishes and about 2-3% in marine species [approximate values].

#### Swimming at the Interface and Diving

- **Surface swimmers** (ducks, humans, boats) create waves, and wave drag rises steeply near the **hull speed**, $v_{\text{hull}}\approx\sqrt{gL/(2\pi)}$ (theoretical limit based on wavelength equal to body length), so long animals can swim faster at the surface.
- Diving mammals and birds reduce drag and metabolic cost by submerging (avoiding wave drag), using burst-and-glide swimming, and adjusting stroke frequency to buoyancy changes with depth.
- Penguins and sea turtles use lift-based flapping of wing-like flippers.

**Burst-and-glide swimming** can reduce energy cost relative to steady swimming for some fishes [reported energy savings depend on species and conditions].

#### Aquatic Energetics

- Swimming has the lowest COT per unit mass and distance among the three modes (for animals of comparable size), because weight support is free and streamlined bodies have low drag per unit mass.
- COT decreases with body mass, so large whales have very low mass-specific COT.
- Cost curves for fish increase with speed (U-shaped for total power if standard metabolic rate is included, with a minimum COT at an optimal speed).

### Locomotion in Air

#### Aerodynamic Fundamentals

Flight requires lift equal to weight in steady level flight:

$$L=\tfrac12\rho C_LSv^2=mg$$

The stall speed is:

$$v_{\text{stall}}=\sqrt{\frac{2mg}{\rho SC_{L,\max}}}=\sqrt{\frac{2}{\rho C_{L,\max}}\cdot\frac{mg}{S}}$$

**Wing loading** $mg/S$ therefore controls the minimum flight speed. Wing loading scales roughly as $M^{1/3}$ under geometric similarity, so large fliers must fly faster (and have more difficulty taking off).

**Aspect ratio**:

$$AR=\frac{b^2}{S}$$

where $b$ is wingspan. High aspect ratio wings (albatrosses, swifts) reduce induced drag and are favorable for efficient gliding and long-distance flight. Low aspect ratio wings (forest birds, many raptors) favor maneuverability.

**Total drag** in flight has three principal components:

$$D=D_{\text{induced}}+D_{\text{profile}}+D_{\text{parasite}}$$

| Component | Origin | Speed dependence |
| --- | --- | --- |
| Induced drag | Associated with lift generation (wing-tip vortices) | Decreases with speed (proportional to $1/v^2$) |
| Profile drag | Skin friction and pressure drag of the wings | Roughly increases with speed |
| Parasite (body) drag | Pressure and friction drag on body | Increases with $v^2$ |

Power required in flight versus speed is **U-shaped (or J-shaped)**, with the minimum-power speed $v_{mp}$ and the maximum-range speed $v_{mr}$ (greater than $v_{mp}$) defined by classical aerodynamic theory. [Whether measured power curves are strongly U-shaped in free-flying birds remains debated, since some measurements show a flatter curve.]

**Example**

A bird with mass 0.50 kg and wing area 0.060 m² flies in air with $\rho=1.2\ \text{kg/m}^3$, with $C_{L,\max}=1.4$.

$$\frac{mg}{S}=\frac{0.50\times9.8}{0.060}=81.7\ \text{N/m}^2$$



$$v_{\text{stall}}=\sqrt{\frac{2\times81.7}{1.2\times1.4}}=\sqrt{97.3}\approx9.9\ \text{m/s}$$

**Output**

Wing loading is about 82 N/m², and the stall speed about 9.9 m/s. A bird with the same mass but 50% greater wing area would have wing loading of about 54 N/m² and a stall speed of about 8.1 m/s.

(svg_diagram) Forces on a Gliding or Level-Flying Animal

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="Arial, Helvetica, sans-serif">

<rect x="0" y="0" width="640" height="340" fill="`#ffffff`" />

<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Forces on a Level-Flying Animal (svg_diagram)</text>



<ellipse cx="320" cy="180" rx="70" ry="22" fill="`#d2bb88`" stroke="#555" stroke-width="2" />



<path d="M300 170 Q330 120 380 105 Q350 150 345 175 Z" fill="`#cfe5f7`" stroke="#357" stroke-width="2" />



<line x1="320" y1="160" x2="320" y2="70" stroke="`#2e5c8a`" stroke-width="4" />

<polygon points="320,62 313,78 327,78" fill="`#2e5c8a`" />

<text x="345" y="80" font-size="14" fill="`#2e5c8a`">Lift</text>



<line x1="320" y1="200" x2="320" y2="290" stroke="#b33" stroke-width="4" />

<polygon points="320,298 313,282 327,282" fill="#b33" />

<text x="335" y="290" font-size="14" fill="#b33">Weight (mg)</text>



<line x1="395" y1="182" x2="500" y2="182" stroke="`#2a8a4a`" stroke-width="4" />

<polygon points="508,182 492,175 492,189" fill="`#2a8a4a`" />

<text x="440" y="170" font-size="14" fill="`#2a8a4a`">Thrust</text>



<line x1="245" y1="182" x2="140" y2="182" stroke="`#8a5a1a`" stroke-width="4" />

<polygon points="132,182 148,175 148,189" fill="`#8a5a1a`" />

<text x="160" y="170" font-size="14" fill="`#8a5a1a`">Drag</text>

<text x="320" y="325" text-anchor="middle" font-size="13" fill="#444">Steady level flight: Lift = Weight, Thrust = Drag</text>

</svg>

#### Modes of Flight

| Mode | Description | Examples |
| --- | --- | --- |
| Flapping flight | Wing motion produces both lift and thrust | Birds, bats, insects, pterosaurs |
| Gliding | Unpowered descent using lift; sink rate depends on lift-to-drag ratio | Flying squirrels, flying fish (aerial phase), colugos, Draco lizards, flying snakes |
| Soaring | Use of rising air to gain or maintain altitude with minimal flapping | Vultures (thermals), albatrosses (dynamic soaring using wind gradients over waves) |
| Hovering | Sustained flight with zero forward speed | Hummingbirds, hoverflies, sunbirds |
| Parachuting | Drag-based descent | Some frogs, ants, spiders (ballooning on silk) |

**Glide performance** is determined by the lift-to-drag ratio $L/D$. The glide ratio (distance forward per unit altitude lost) equals $L/D$ in still air:

$$\text{glide ratio}=\frac{L}{D}=\frac{1}{\tan\gamma}$$

where $\gamma$ is the glide angle below the horizontal.

**Example**

A vulture has $L/D=12$ in still air, and starts a glide at 1000 m altitude. Estimate the maximum horizontal distance covered.

$$d=\text{glide ratio}\times h=12\times1000=12{,}000\ \text{m}=12\ \text{km}$$

**Output**

The vulture can cover about 12 km in still air before reaching the ground. Soaring birds extend this by finding thermals, which allow cross-country flight with minimal flapping.

#### Flapping Flight of Birds

- The downstroke provides the majority of lift and thrust, and the upstroke is aerodynamically more passive in large birds (wing partially folded or feathers separated) but can generate lift in some species and during slow flight.
- **Pectoralis major** (downstroke) is a very large muscle, typically about 15-25% of body mass in strong fliers, and **supracoracoideus** (upstroke) is much smaller. The supracoracoideus tendon passes through the **triosseal canal**, which acts as a pulley.
- Birds use the **keeled sternum** for attachment of flight muscles.
- **Gaits of bird flight**: continuous flapping, flap-gliding, bounding (flap-pause with wings folded), and hovering. Intermittent flight can reduce cost in some species under particular conditions [relative benefit depends on speed and wing morphology].
- **Vortex wakes**: at slow speed, wakes consist of distinct vortex rings per downstroke; at fast speed, continuous-vortex wakes with undulating trailing vortices are observed (a simplification of more complex wake patterns).
- **Flight muscle metabolic power output** at maximum levels is high, and mass-specific power output of flight muscle in birds can reach on the order of 100 W/kg of muscle during sustained flight (approximate; varies widely).

#### Flapping Flight of Insects

Insects operate at lower Reynolds numbers (about 10-$10^4$) and use unsteady aerodynamic mechanisms that steady-state theory cannot explain:

| Mechanism | Description |
| --- | --- |
| Leading-edge vortex (LEV) | A stable vortex attached to the wing during the translational stroke provides high lift (hawkmoth and fruit fly studies) |
| Delayed stall | Lift remains high at large angles of attack for several chord lengths of travel |
| Rotational circulation | Wing rotation at stroke reversal adds circulation |
| Wake capture | Wing interacts with the wake of the preceding half-stroke to gain force |
| Clap-and-fling | Wings clap together at the dorsal stroke end and fling apart, creating circulation (small insects such as thrips and chalcid wasps) |

**Flight muscle types:**

| Type | Mechanism | Wing-beat frequency | Examples |
| --- | --- | --- | --- |
| Synchronous (direct or neurogenic) | One nerve impulse produces one contraction | Typically below about 100 Hz | Dragonflies, locusts, butterflies |
| Asynchronous (indirect or myogenic) | Stretch activation: stretch triggers contraction, with calcium kept at a roughly steady elevated level; one nerve impulse can drive multiple contractions | Up to hundreds of Hz | Flies, bees, wasps, beetles |
| Very high frequency | Same asynchronous principle | About 1000 Hz in some midges | Biting midges (*Forcipomyia*) |

Insect thorax distortion: indirect flight muscles deform the thoracic box, which moves the wings via a hinge mechanism, with elastic resilin in the thorax and wing hinge storing energy.

**Example**

A bee beats its wings at $f=230$ Hz with a stroke amplitude of 0.0020 m (wing tip peak-to-peak) and flies at $U=5.0$ m/s. Compute the Strouhal number.

$$\text{St}=\frac{fA}{U}=\frac{230\times0.0020}{5.0}=0.092$$

**Output**

$\text{St}\approx0.09$, below the 0.2-0.4 range common for birds and fishes. This illustrates that small insects operate in a different regime where unsteady, low-Re mechanisms dominate and the Strouhal range for cruising vertebrates does not apply directly. (Illustrative values; stroke amplitude for St is measured differently in different studies.)

#### Hovering

Hovering requires the average vertical force from the wings to equal body weight. The ideal induced power for hovering (actuator disk theory) is:

$$P_{\text{ind}}=\frac{(mg)^{3/2}}{\sqrt{2\rho A_d}}$$

where $A_d$ is the actuator disk (wing-swept) area. Total power includes profile power and parasite terms.

**Example**

A hummingbird with mass 4.0 g has a wing-swept disk area of $A_d=0.0030\ \text{m}^2$ (illustrative) and hovers in air with $\rho=1.2\ \text{kg/m}^3$.

$$mg=0.0040\times9.8=0.0392\ \text{N}$$



$$P_{\text{ind}}=\frac{(0.0392)^{3/2}}{\sqrt{2\times1.2\times0.0030}}=\frac{0.00776}{\sqrt{0.0072}}=\frac{0.00776}{0.0849}\approx0.091\ \text{W}$$

**Output**

The ideal induced power is about 0.09 W (about 23 W/kg of body mass), a lower bound before accounting for profile power and inefficiencies. Measured hovering mechanical power in hummingbirds is higher than this ideal value, and metabolic power is further elevated by muscle efficiency of about 10-25%.

#### Takeoff, Landing, and Maneuvering

- **Takeoff** strategies include running, jumping with the hindlimbs (many birds use the legs for much of initial takeoff velocity), and direct wing-driven vertical takeoff in small fliers.
- **Landing** requires reducing speed rapidly (increasing angle of attack, using drag from spread wings and tail, and flaring).
- **Alula** (bird "thumb" feathers) helps maintain flow attachment at high angles of attack, resembling a leading-edge slat.
- **Halteres** in flies (modified hindwings) act as gyroscopic sensors for rotation rate.

#### Evolution of Flight

Flight evolved independently in insects, pterosaurs, birds, and bats. Competing hypotheses for the origin of avian flight include the **cursorial (ground-up)** and **arboreal (trees-down)** models, and variants such as wing-assisted incline running (WAIR). [The relative importance of each pathway remains debated.]

| Group | Wing structure |
| --- | --- |
| Insects | Cuticular extensions of the thorax with veins |
| Pterosaurs | Membrane supported by an elongated fourth finger |
| Birds | Feathered forelimb |
| Bats | Membrane supported by elongated digits 2 to 5 |

#### Aerial Energetics

- Flight is the most power-intensive per unit time of the three modes, with metabolic rates of flapping birds often 8-15 times resting metabolic rate (approximate).
- Per unit distance, flight is cheaper than running for animals of the same mass, because of the high speed and moderate COT.
- Migratory birds store large fat reserves (fat can account for up to roughly half the body mass in some species before long non-stop flights), and fat is the main fuel due to its high energy density (about 37 kJ/g, compared with about 17 kJ/g for carbohydrate and protein).
- Formation flight (V-formations) can reduce induced power for following birds by exploiting upwash from the leader's wingtip vortices (documented in several bird species; magnitude and the extent of purposeful positioning vary).

### Comparison Across Media

| Feature | Land | Water | Air |
| --- | --- | --- | --- |
| Main resistive force | Gravity (weight) | Drag | Gravity (weight) plus drag |
| Weight support | Skeleton and muscle | Buoyancy | Lift from wings |
| Typical Re range | Not primary (low drag) | $10^{-5}$ to $10^8$ | $10$ to $10^6$ |
| Key dimensionless number | Froude number | Reynolds and Strouhal numbers | Reynolds number, reduced frequency, wing loading |
| Main elastic strategy | Tendon springs | Elastic body (fish), tendons (tuna tail) | Thoracic resilin (insects), tendons (birds, bats) |
| Cost of transport (relative) | Highest | Lowest | Intermediate |
| Maximum speed (approximate) | Cheetah about 25-30 m/s (short bursts) | Sailfish and orca on the order of 20-30 m/s in bursts (estimates vary) | Peregrine falcon in dive above 80 m/s; level flight in swifts and similar birds typically 30 m/s or less |

(svg_diagram) Cost of Transport by Mode (qualitative)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="Arial, Helvetica, sans-serif">

<rect x="0" y="0" width="640" height="340" fill="`#ffffff`" />

<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Cost of Transport by Mode, Qualitative (svg_diagram)</text>

<line x1="70" y1="290" x2="600" y2="290" stroke="#444" stroke-width="2" />

<line x1="70" y1="50" x2="70" y2="290" stroke="#444" stroke-width="2" />

<text x="26" y="170" text-anchor="middle" font-size="13" fill="#222" transform="rotate(-90 26 170)">Mass-specific COT (relative)</text>

<text x="335" y="326" text-anchor="middle" font-size="13" fill="#222">Body mass (increasing, log scale)</text>

<path d="M90 80 Q300 150 580 200" fill="none" stroke="#b33" stroke-width="3" />

<path d="M90 130 Q300 185 580 230" fill="none" stroke="`#2e5c8a`" stroke-width="3" />

<path d="M90 180 Q300 230 580 265" fill="none" stroke="`#2a8a4a`" stroke-width="3" />

<g font-size="13">

<line x1="400" y1="60" x2="430" y2="60" stroke="#b33" stroke-width="3" />

<text x="438" y="65" fill="#222">Running</text>

<line x1="400" y1="82" x2="430" y2="82" stroke="`#2e5c8a`" stroke-width="3" />

<text x="438" y="87" fill="#222">Flying</text>

<line x1="400" y1="104" x2="430" y2="104" stroke="`#2a8a4a`" stroke-width="3" />

<text x="438" y="109" fill="#222">Swimming</text>

</g>

</svg>

The SVG is a schematic of the general trend (all modes decline with body mass; running above flying above swimming). It does not reproduce measured data.

### Transitions Between Media and Multimodal Locomotion

| Organism | Media | Adaptation |
| --- | --- | --- |
| Penguins | Water, land | Wing-like flippers for swimming, upright waddling gait on land |
| Flying fish | Water, air | Enlarged pectoral fins for gliding after leaving the water |
| Mudskippers | Water, land | Pectoral fin "crutching" on mud |
| Sea turtles | Water, land | Flippers for swimming; limited terrestrial movement |
| Frogs | Water, land | Hindlimb jumping and swimming (similar extension kinematics) |
| Ducks and swans | Air, water, land | Webbed feet, wings, flexible neck |
| Flying squid | Water, air | Jet propulsion into gliding |
| Seals and sea lions | Water, land | Flippers; hindflippers rotate forward in otariids for walking |
| Basilisk lizard | Land, water surface | Slap-and-stroke surface running |

Amphibious animals must compromise: morphology that optimizes performance in one medium usually reduces performance in another. This is a recurring theme in the evolution of tetrapod limbs from lobe-finned fish (as in *Tiktaalik*-like transitional forms) and the secondary return of cetaceans to water.

```mermaid
flowchart LR
    A["Lobe-finned fish: paired fins"] --> B["Transitional forms: weight-bearing fins, digits"]
    B --> C["Early tetrapods: limbs for terrestrial support"]
    C --> D["Terrestrial amniotes: erect posture, efficient gaits"]
    D --> E["Secondary aquatic: cetaceans, ichthyosaurs, penguins"]
    D --> F["Flying: pterosaurs, birds, bats"]
```

### Neural Control Across Media

- **Central pattern generators (CPGs)** in the spinal cord (and ganglia in invertebrates) produce rhythmic motor patterns. Isolated lamprey spinal cords can generate swimming-like patterns, a classic demonstration.
- **Sensory feedback** includes muscle spindles and Golgi tendon organs (land vertebrates), lateral line (fish and aquatic amphibians; detects water movement), stretch receptors in the spinal cord (lamprey edge cells), visual and vestibular input (including the optic-flow-based control of flight), and halteres (flies).
- **Descending control** from brainstem locomotor regions initiates and regulates speed and gait: increased stimulation of the mesencephalic locomotor region increases locomotor speed in lamprey, cats, and other species, and in some species induces gait transitions.
- **Escape circuits** use giant neurons (Mauthner cells in fish, giant axons in squid and crayfish) to produce rapid, stereotyped responses.

### Measurement and Modeling Methods

| Method | Application |
| --- | --- |
| High-speed videography and motion capture | Kinematics in all media |
| Force plates and pressure mats | Ground reaction forces (land) |
| Particle image velocimetry (PIV) | Wake structure and thrust estimation in swimming and flying animals |
| Wind tunnels and flow tanks | Controlled speed, measurement of metabolic cost and kinematics |
| Respirometry (oxygen consumption) | Metabolic power and COT |
| Electromyography (EMG) | Muscle activation timing |
| Sonomicrometry and ultrasound | Muscle fascicle length changes in vivo |
| Bio-logging (accelerometers, GPS, pressure sensors) | Free-ranging behavior, diving, and migration |
| Computational fluid dynamics (CFD) | Flow around bodies and appendages |
| Robotic models | Test mechanical hypotheses (such as robotic fish and flapping-wing robots) |
| Musculoskeletal simulation | Muscle forces and energetics |

### Applications

| Area | Relevance |
| --- | --- |
| Biomimetic engineering | Legged robots, underwater vehicles (robotic fish and soft robots), flapping-wing micro air vehicles |
| Prosthetics and exoskeletons | Energy-storing feet and spring-like designs derived from tendon function |
| Sport science | Gait and stroke analysis; swimsuit and equipment design |
| Conservation biology | Understanding migration energetics, bycatch, and barriers to movement |
| Clinical biomechanics | Gait analysis for neurological and orthopedic conditions |
| Paleobiology | Reconstruction of locomotion in extinct animals (dinosaurs, pterosaurs, early tetrapods) using scaling and mechanical models |
| Fisheries and aquaculture | Fish passage design based on swimming capabilities |

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| Birds fly because air moves faster over the curved top of the wing, so pressure drops ("equal transit time") | The equal-transit-time explanation is incorrect. Lift is explained consistently by momentum change (downwash) of the air and by the circulation and pressure distribution around the wing; both descriptions are compatible when applied correctly |
| Fish push against water like a boat pushes against it | Thrust arises from lift-based forces, added-mass reactions, and vortex wake momentum, not only simple paddling |
| Swimming and flying are cheap per second | They are cheap per unit distance (swimming) or moderate (flying); flight power per unit time is high |
| Running always costs more per step with higher speed | In many species running COT is roughly independent of speed over a wide range |
| Bigger animals are always faster | Maximum speed generally increases then plateaus or declines with size (for example, mid-sized animals such as the cheetah and pronghorn outrun elephants) |
| Insects fly with the same principles as small airplanes | Insects rely on unsteady mechanisms (leading-edge vortices, clap-and-fling, wake capture) that differ from steady-state airfoil theory |
| Bats and birds have identical wings | Bat wings are skin membranes supported by elongated digits and can change shape dynamically, whereas bird wings are feathered |
| All swimming animals use tail propulsion | Many use paired fins, jets, bell pulsation, limb paddling, or cilia and flagella |

**Conclusion**

Locomotion on land, in water, and in air is governed by the same mechanical laws applied in media with very different properties. On land, support against gravity favors lever-based skeletal designs, pendular walking, and elastic bouncing gaits. In water, buoyancy offsets weight, and propulsion depends on drag, added mass, and vortex dynamics, with performance organized by the Reynolds and Strouhal numbers. In air, animals must generate lift to support weight, so wing loading, aspect ratio, and unsteady flapping aerodynamics determine performance. Across all three media, tendon elasticity, muscle architecture and fiber type, neural pattern generation, and scaling constraints shape energetics, with swimming typically cheapest per unit distance and running costliest. Comparative studies of locomotion, supported by modern measurement and modeling tools, inform engineering, medicine, and evolutionary biology.

**Related Topics**

- Biomechanics of movement and muscle mechanics
- Skeletal muscle structure and the sliding filament mechanism
- Muscle fiber types, motor units, and neuromuscular control
- Bone structure and remodeling
- Joints and connective tissue
- Central pattern generators and neural control of locomotion
- Energetics and metabolism during exercise
- Fluid dynamics of swimming and flapping flight
- Evolution of tetrapod limbs and of flight
- Bioinspired and soft robotics