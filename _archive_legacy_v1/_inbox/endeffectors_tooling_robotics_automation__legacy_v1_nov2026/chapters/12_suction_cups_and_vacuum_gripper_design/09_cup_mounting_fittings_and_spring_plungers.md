## Cup Mounting Fittings and Spring Plungers


### Overview

A vacuum cup is only one element of a suction gripping chain. The **mounting fitting** connects the cup to the vacuum supply and to the gripper structure, and the **spring plunger** (also called a spring-loaded or compensating fitting) adds controlled axial travel so that the cup can follow height variation, absorb impact, and keep a consistent contact force.

Fitting selection affects:

- Vacuum flow capacity (internal bore and flow restriction).
- Mechanical compliance (axial stroke, tilt, swivel).
- Positional accuracy and stiffness during acceleration.
- Dead volume and therefore evacuation time and release time.
- Electrical continuity (for ESD applications).
- Sealing, serviceability, and risk of loosening.
- Collision tolerance and protection of the cup and workpiece.

**Key Points**

- The cup, fitting, tubing, and generator form a single flow path. The smallest bore in that path limits the achievable flow at any given vacuum level.
- A spring plunger adds axial compliance but also adds mass, dead volume, and reduced lateral stiffness. It is chosen to solve a specific problem such as height variation, not used by default.
- Fitting thread type, sealing method, and torque must match the receiving component, and mixing thread standards causes leaks or damage.
- Compliance must be matched to the required contact force. A spring that is too stiff does not compensate, and one that is too soft can bottom out or oscillate.
- Published values such as stroke, spring force, and flow are typical. Always confirm against the manufacturer datasheet for the exact part.

### Fitting System Architecture

```mermaid
flowchart LR
    A["Vacuum generator"] --> B["Filter"]
    B --> C["Manifold or gripper body"]
    C --> D["Tube or direct port"]
    D --> E["Mounting fitting or spring plunger"]
    E --> F["Vacuum cup"]
    F --> G["Workpiece"]
    E -.-> H["Optional: flow-limiting valve, check valve, or sensor port"]
```

### Fitting Types

#### Functional Categories

| Fitting type | Function | Typical use |
| --- | --- | --- |
| **Rigid fixed fitting** | Fixed connection with no compliance | Flat, rigid workpieces at a known height, high positional accuracy |
| **Spring plunger (spring-loaded fitting)** | Adds axial stroke with spring return | Height variation, stacks, collision protection, consistent approach |
| **Swivel (ball-joint) fitting** | Adds angular tilt | Inclined or curved surfaces |
| **Spring plunger with swivel** | Combines axial and angular compliance | Uneven surfaces, mixed geometry |
| **Elbow or angled fitting** | Changes air-line direction | Tight spaces |
| **Flow-limiting or self-closing fitting** | Reduces flow when the cup is not covered | Multi-cup grippers with partial coverage |
| **Check valve fitting** | Blocks backflow | Vacuum retention in case of supply interruption |
| **Extension or adapter** | Bridges thread sizes or adds reach | Retrofit and special geometries |
| **Fitting with filter** | Integrated mesh or sintered screen | Dusty or particulate environments |

#### Connection Interfaces

| Interface | Description | Notes |
| --- | --- | --- |
| **Threaded (male or female)** | Cup fitting threaded into a manifold, bar, or block | Common thread families are BSPP (G), BSPT (R), NPT, NPTF, and metric. Mixing families can leak |
| **Push-in (push-to-connect)** | Tube is pushed into a collet | Fast, flexible, tubes must be cut square and fully inserted |
| **Barbed hose** | Hose pushed over a barb | Low cost, needs a clamp or tight fit at higher vacuum |
| **Quick-release or bayonet** | Cup or fitting snaps on and off | Fast cup replacement, check retention force and sealing |
| **Flange or bolt-on** | Cup mounted on a flange plate | Heavy-duty or large cups |
| **Clip or snap-on (cup to fitting)** | Cup lip or collar snaps onto the fitting | Common for bellows and flat cups. Verify retention at high acceleration |
| **Screw-in cup (threaded cup nipple)** | Cup has an integrated threaded stem | Simple, but cups must be tightened without twisting or damaging the stem |

[Inference] Thread standards and cup-to-fitting interface geometries are often manufacturer-specific, so cups and fittings from different suppliers are not reliably interchangeable. Confirm compatibility with datasheets.

#### Thread Standards and Sealing

| Thread | Sealing principle | Typical sealing method |
| --- | --- | --- |
| **BSPP (G)** | Parallel thread, seal at a face or washer | Bonded seal (dowty), O-ring, or sealing washer |
| **BSPT (R)** | Tapered thread, seals on the thread | PTFE tape or thread sealant |
| **NPT / NPTF** | Tapered thread, seals on the thread (NPTF can seal dry in some designs) | PTFE tape or sealant |
| **Metric (M5, M6, M8, etc.)** | Parallel thread, seal at face | Washer or O-ring |
| **UNF (for example, 10-32)** | Parallel thread, seal at face | O-ring or washer |

Over-tightening can crack fittings or strip threads in aluminum manifolds, while under-tightening leaves leak paths. Use manufacturer torque values. When using PTFE tape on tapered threads, keep tape from entering the vacuum path since fragments can reach valves and sensors.

### Spring Plunger Fundamentals

#### Construction

A spring plunger typically contains:

- **Body**: threaded housing that mounts to the gripper structure and often provides the vacuum port.
- **Plunger (stem or piston)**: hollow sliding element that carries vacuum to the cup.
- **Spring**: compression spring that pushes the plunger out and returns it after displacement.
- **Seal or sliding bush**: keeps vacuum sealed while allowing axial motion. Typically an O-ring or lip seal, with a low-friction bush or guide.
- **Anti-rotation feature** (in some designs): flat, key, or slot that prevents the plunger from rotating relative to the body, which is useful for oval cups or aligned cups.
- **Retaining feature**: stop that prevents the plunger from leaving the body.
- **Cup interface**: thread, barb, or snap fit on the plunger end.

The plunger is hollow, so air passes through its center from the cup to the body port. Some designs use a flexible internal tube or ports on the side of the body.

#### Functions of a Spring Plunger

1. **Height compensation**: a cup can reach a surface that is lower or higher than nominal without crashing or losing contact.
2. **Collision protection**: the plunger retracts on unexpected contact, which reduces peak force on the cup, workpiece, and gripper.
3. **Contact force control**: the spring preload sets the force with which the cup is pressed on the surface, which helps the lip seal.
4. **Multi-cup equalization**: several cups on one gripper can touch at slightly different heights, and each plunger adapts independently.
5. **Stack picking**: the cup can follow a changing top-of-stack height.
6. **Improved sealing on curved surfaces** when combined with a swivel.

#### Key Parameters

| Parameter | Meaning |
| --- | --- |
| **Stroke** $s$ | Total axial travel, typically a few millimeters to several tens of millimeters |
| **Spring rate** $k$ | Force per unit compression, N/mm |
| **Preload force** $F_0$ | Spring force at the start of stroke |
| **Force at full stroke** $F_{max}$ | Spring force with full compression |
| **Internal bore** | Diameter of the vacuum passage |
| **Dead volume** | Internal volume added to the vacuum system |
| **Mass of moving parts** | Influences dynamics |
| **Lateral stiffness** | Resistance to sideways deflection |
| **Friction** | Sliding friction of seals and guides, which creates hysteresis |
| **Rated vacuum** | Maximum vacuum the sealing arrangement supports |

### Mechanical Relationships

#### Spring Force and Contact Force

For a linear spring, the axial force as a function of compression $x$ is:

$$F_s(x) = F_0 + k\,x, \qquad 0 \le x \le s$$

When a spring plunger is used with a vacuum cup, the contact force with the workpiece before the vacuum is applied is the spring force at the current compression. After vacuum is applied, the vacuum force acts as an additional attraction load. When vacuum is on, the plunger also experiences a net force from the pressure difference acting across the internal seal:

$$F_{vac,plunger} = \Delta P \cdot A_{seal}$$

where $A_{seal}$ is the effective area of the plunger seal exposed to vacuum. [Inference] Depending on the design, this force pulls the plunger inward (toward retraction) against the spring. This vacuum-induced retraction can reduce the effective stroke or even cause the plunger to retract fully when the vacuum is high and the spring is soft. The magnitude depends on the design, so check manufacturer data on the allowed vacuum and any recommended minimum spring force.

A simple force-balance check for a plunger design is:

$$F_0 + k\,x \;\ge\; \Delta P \cdot A_{seal} \quad \text{(to keep the plunger extended or to maintain its position)}$$

If the vacuum force exceeds the spring force, the plunger collapses. This can be intentional, as in plungers that retract when vacuum is applied to bring the part toward the gripper, or a problem if the extension is needed.

#### Height Compensation Requirement

For a gripper picking workpieces with a height tolerance band $\Delta h$, the required plunger stroke should satisfy:

$$s \ge \Delta h + \delta_{approach} + \delta_{cup}$$

where $\delta_{approach}$ is the robot approach overshoot and positioning tolerance, and $\delta_{cup}$ is the cup's own compression (for example, a bellows). A safety margin is commonly included. [Inference] Using the entire stroke permanently makes the plunger operate near the end stop where the spring force is highest and the margin to crash protection is lowest, so the working range typically sits in the middle of the stroke.

#### Impact Energy and Peak Force

When the gripper descends at speed $v$ and the cup contacts the workpiece, the plunger decelerates the moving mass $m$ (cup, plunger, and the part of the gripper that is not stopped by the stroke). A first estimate of the energy to absorb is:

$$E = \tfrac{1}{2} m v^2$$

If this energy is absorbed over stroke $s$ by a spring with an approximately constant average force $\bar{F}$:

$$\bar{F} \approx \frac{E}{s}$$

[Inference] This neglects spring dynamics, friction, and robot stopping time, so it is an order-of-magnitude estimate. In practice the robot descends in a controlled slowdown near the surface, and contact speeds are limited.

**Example:** $m = 0.15$ kg and $v = 0.2$ m/s with $s = 10$ mm:

$$E = 0.5 \times 0.15 \times 0.2^2 = 0.003\ \text{J}, \quad \bar{F} \approx \frac{0.003}{0.01} = 0.30\ \text{N}$$

The force is low in this example because the moving mass and speed are small. For a heavier assembly or a higher speed, the force rises quickly with the square of the speed.

#### Natural Frequency and Oscillation

A cup and plunger form a spring-mass system. The natural frequency is approximately:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k_{eff}}{m_{eff}}}$$

where $k_{eff}$ combines the spring and any other axial stiffness (such as the cup's own compliance) and $m_{eff}$ is the effective moving mass. When the gripper accelerates, an unloaded plunger can oscillate or "bounce" if excited near $f_n$, which can destabilize the grip or cause vibration of a lightweight workpiece.

**Example:** $k = 1.0$ N/mm $= 1000$ N/m and $m = 0.05$ kg:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{1000}{0.05}} = \frac{1}{2\pi}\sqrt{20000} \approx 22.5\ \text{Hz}$$

Keep robot motion profiles away from this frequency during pick and release, or use a stiffer spring or smaller moving mass.

#### Lateral and Torque Loads

Compliance in the axial direction usually comes with reduced lateral stiffness. During acceleration along the workpiece face, a lateral force $F_\parallel$ acts at the cup lip and the plunger acts as a cantilever. The bending moment at the plunger guide is approximately:

$$M = F_\parallel \cdot L$$

where $L$ is the distance from the cup lip to the guide. Longer extension increases this moment, which loads the seal and guide and can cause the plunger to bind or deflect. [Inference] The allowed lateral load depends on the plunger geometry and bushing, so use the manufacturer's data, and avoid unnecessary extension.

### Spring Plunger Behavior During a Pick

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-labelledby="plungerTitle">
<title id="plungerTitle">Spring Plunger Pick Sequence (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" fill="currentColor">Spring Plunger Pick Sequence (svg_diagram)</text>

<rect x="70" y="50" width="50" height="40" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<path d="M85 90 L105 96 L85 102 L105 108 L85 114 L105 120 L95 124" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="85" y="124" width="20" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M75 154 L115 154 L105 174 L85 174 Z" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="40" y1="198" x2="150" y2="198" stroke="currentColor" stroke-width="3" />
<text x="95" y="224" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">1. Approach</text>
<text x="95" y="242" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Plunger fully extended</text>

<rect x="300" y="50" width="50" height="40" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<path d="M315 90 L335 94 L315 98 L335 102 L315 106 L335 110 L325 113" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="315" y="113" width="20" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M305 143 L345 143 L335 163 L315 163 Z" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="270" y1="187" x2="380" y2="187" stroke="currentColor" stroke-width="3" />
<text x="325" y="224" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">2. Contact</text>
<text x="325" y="242" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Spring compresses, lip seats</text>

<rect x="530" y="50" width="50" height="40" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<path d="M545 90 L565 94 L545 98 L565 102 L545 106 L565 110 L555 113" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="545" y="113" width="20" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M535 143 L575 143 L565 163 L545 163 Z" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="500" y="167" width="110" height="20" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<text x="555" y="224" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">3. Vacuum on, lift</text>
<text x="555" y="242" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Workpiece held, plunger returns</text>
<text x="360" y="280" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Schematic only. Real designs vary in internal layout and port position.</text>
</svg>

### Compliance Options Compared

| Option | Compensates | Typical stroke or angle | Advantages | Limitations |
| --- | --- | --- | --- | --- |
| **Rigid fitting** | None | None | Highest stiffness and accuracy, lowest mass and volume | No height or angle tolerance |
| **Bellows cup on rigid fitting** | Height and some angle | Roughly several mm to 20 mm or more, depends on convolutions | Compact, integrated, no extra parts | Low lateral stiffness, collapse risk under load, larger volume |
| **Spring plunger** | Height | Commonly about 5 to 50 mm | Defined force and stroke, collision protection | Added mass, friction, dead volume, reduced lateral stiffness |
| **Swivel or ball joint** | Angle | Commonly about ±10° to ±30° [Inference] | Fits inclined surfaces | Can wobble, reduces positional accuracy, may unseat under side loads |
| **Plunger with swivel** | Height and angle | Combination | Most flexibility | Most bulk and mass, lowest stiffness |
| **Floating mount (gripper-level compliance)** | Whole gripper | Variable | Protects the entire tool | Does not help individual cups |
| **Individually valved cups** | Not a motion option, but handles partial coverage | None | Cups that miss the part do not leak | Adds valve cost |

### Flow, Dead Volume, and Pneumatic Performance

#### Flow Restriction

The fitting bore, plunger passage, and any internal tubes form a series of restrictions. For a very rough comparison, flow capacity at a given pressure differential scales with the cross-sectional area of the narrowest passage:

$$Q \propto A_{min} = \frac{\pi d_{min}^2}{4}$$

Halving the bore diameter reduces this capacity by about a factor of four. [Inference] This simple scaling is an approximation, since real flow at low pressure differentials in ejector systems is influenced by length, bends, and turbulence. Use manufacturer flow curves where available.

When handling porous or leaky workpieces, a small bore can limit the generator's ability to maintain vacuum. For a sealed workpiece, a small bore only slows evacuation.

#### Dead Volume and Evacuation Time

Dead volume $V_{total}$ is the sum of cup volume, fitting and plunger volume, tubing, and manifold passages. The approximate time to reach a target vacuum with a constant effective pumping speed $S_{eff}$ is:

$$t \approx \frac{V_{total}}{S_{eff}} \ln\!\left(\frac{P_{atm}}{P_{atm}-\Delta P}\right)$$

Spring plungers and long tubes increase $V_{total}$. [Inference] The same dead volume also lengthens release time because the vacuum must be broken throughout the volume, and blow-off must fill it. Use short tubes and place the vacuum generator close to the cups when cycle time is critical.

**Example:** A cup, plunger, and 100 mm of 6 mm (ID 4 mm) tubing:

$$V_{tube} = \pi (0.002)^2 (0.1) \approx 1.26\times10^{-6}\ \text{m}^3 = 1.26\ \text{mL}$$

With a cup volume of 5 mL and a plunger passage volume of 1 mL, $V_{total} \approx 7.3$ mL. At $S_{eff} = 5$ L/min $= 83.3$ mL/s and $\Delta P = 60$ kPa:

$$t \approx \frac{7.3}{83.3}\ln\!\left(\frac{101.3}{41.3}\right) = 0.0876 \times 0.897 \approx 0.079\ \text{s}$$

[Inference] Real generators lose speed as vacuum deepens, so this estimate is a lower bound.

#### Flow-Limiting and Self-Closing Fittings

In a multi-cup gripper, a cup that is not covered by the workpiece creates a large leak and drops the vacuum for all cups sharing the same supply. A flow-limiting fitting (also called a vacuum-saver or self-closing valve) uses a floating ball, disc, or poppet that restricts flow when the cup is open to atmosphere. The valve stays open, with limited leakage, when the cup is sealed. Flow-limiting valves are commonly placed in the fitting or the cup stem.

Considerations:

- **Valve opening conditions**: some valves open only if a minimum cup flow is detected, or if the cup touches a surface. Others close on a pressure differential. Check the manufacturer's specified behavior.
- **Residual leakage**: the valve restricts but does not fully block flow. [Inference] Many such valves leave a small orifice, so partial coverage reduces but does not eliminate vacuum loss.
- **Contamination**: dust can stick the valve or block the orifice, so filters are advised.
- **Interaction with plungers**: a valve inside a plunger adds internal volume and complexity but is a convenient way to isolate each cup.

### Mounting Design Considerations

#### Mounting Orientation and Position

- **Cup axis normal to the workpiece surface** at contact, within the swivel or tilt tolerance.
- **Plunger axis aligned with the approach direction** to avoid side loading during compression.
- **Distance between cups** large enough to resist torque from off-center loads, but small enough to avoid excessive flex of the workpiece.
- **Pick point over the center of mass**, or the cup layout balanced about it.
- **Mounting surface flatness and stiffness** so that fittings do not tilt or loosen.

#### Cup Arrays and Manifolds

- Use a manifold or gripper bar with consistent port threads and gasketed or O-ring sealed faces.
- Plugs or blanking fittings should seal unused ports, and be rated for vacuum.
- Group cups into zones with individual valves where the part size changes.
- Place the filter between the zone and the generator.

#### Cup Retention

Cup-to-fitting joints must hold the cup against acceleration and pull-off. Common failure modes:

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Cup pulled off the fitting | Weak snap fit, wrong cup-fitting pair, high peel load | Use the matched pair, add a clamp or screw-in design, reduce peel loads |
| Cup rotates on stem | Torque on oval cup | Use an anti-rotation fitting or keyed stem |
| Cup loosens with vibration | Threaded cup with no lock | Use a threadlock (compatible with materials) or a locking feature |
| Air leak at the joint | Damaged O-ring or worn collar | Replace seals, inspect fittings |

#### Materials and Surface Finishes

| Fitting material | Strengths | Limitations |
| --- | --- | --- |
| **Anodized aluminum** | Light, low cost | Anodizing is insulating, which breaks ESD paths. Threads can wear |
| **Nickel-plated brass** | Good machinability, corrosion resistance, moderate cost | Heavier than aluminum |
| **Stainless steel** | High strength, corrosion and wash-down resistance, good for food and hygienic uses | Heavier, higher cost |
| **Engineering plastics (POM, PA, PEEK)** | Light, chemical resistance, low cost | Lower stiffness, may be insulating, creep under load |
| **Conductive plastics** | Light with ESD capability | Cost, material properties vary |

Check chemical and cleaning-agent compatibility and (for food or pharma) material certifications.

### Spring Selection and Tuning

#### Choosing a Spring Force

The spring force range should satisfy several conditions:

1. **Enough force to seat the lip**: the spring should press the cup against the surface with a force that allows the lip to form an initial seal, at the working height.
2. **Not so much force that it damages the workpiece or deforms the cup** (especially for thin sheet, glass, or films).
3. **Enough force to hold the plunger extended against vacuum retraction**, if the design requires that.
4. **Enough force to return the plunger after release**, overcoming friction and seal drag.

The minimum return force must exceed friction:

$$F_0 \;>\; F_{friction} + m_{plunger}\,g \cdot \sin\theta_{mount}$$

where $\theta_{mount}$ is the mounting angle relative to horizontal. For a plunger facing downward, gravity helps return, while for upward-facing or inclined mounts it opposes it.

#### Preload and Stroke Adjustment

Some plungers allow adjustment of preload via a threaded cap or adjuster screw, and some are available in several spring grades (light, medium, heavy). Manufacturers often offer multiple spring rates for one body size. A softer spring reduces contact force and impact but is more affected by vacuum retraction. A stiffer spring reduces oscillation but increases impact force and workpiece loading.

#### Hysteresis and Friction

Friction in seals and bushings produces hysteresis, meaning the force at a given position depends on the direction of motion. This can cause the plunger to stick, return slowly, or fail to fully extend. Lubrication, if permitted, can reduce friction. Use lubricants that are compatible with seals, the process (for example, food-grade), and the cleanliness requirement. Dust and debris increase friction, so guards or wipers can help in dirty environments.

### Worked Example

**Example: Sizing a plunger for a stack of cartons**

A gripper with four 50 mm bellows cups picks cartons from a stack whose top height varies by ±6 mm. The robot approach tolerance is ±2 mm and the bellows can compress 5 mm.

The minimum stroke requirement:

$$s \ge \Delta h + \delta_{approach} + \delta_{cup} = 12 + 4 + 5 = 21\ \text{mm}$$

Selecting a plunger of 30 mm stroke leaves a margin of 9 mm and places the nominal working compression near the middle of the stroke, which is a typical design practice. [Inference] The suitable margin depends on the application and should be confirmed by test.

For the spring force, the plunger spring rate is $k = 0.5$ N/mm with a preload of 2 N. At 15 mm compression:

$$F_s = 2 + 0.5 \times 15 = 9.5\ \text{N}$$

This contact force is moderate for a carton and well below that of a typical vacuum holding force. The plunger design should be checked for vacuum retraction. For a plunger seal diameter of 12 mm and a working vacuum of 30 kPa:

$$F_{vac,plunger} = 30000 \times \frac{\pi (0.012)^2}{4} \approx 3.4\ \text{N}$$

This is less than the spring force at 15 mm compression (9.5 N) and also exceeds the 2 N preload. [Inference] Depending on the internal design, the plunger may therefore tend to retract under vacuum until the spring force balances the vacuum force at $x = (3.4 - 2)/0.5 \approx 2.8$ mm of compression. The actual behavior depends on the manufacturer's design, so verify with the datasheet and testing.

**Example: Python helper for stroke and plunger force check**

```python
import math


def required_stroke_mm(height_tol_mm, approach_tol_mm, cup_compression_mm, margin_mm=0.0):
    """Minimum plunger stroke to cover height variation, approach error, and cup compression."""
    return height_tol_mm + approach_tol_mm + cup_compression_mm + margin_mm


def spring_force_n(preload_n, rate_n_per_mm, compression_mm):
    """Linear spring force at a given compression."""
    return preload_n + rate_n_per_mm * compression_mm


def vacuum_retraction_force_n(dp_pa, seal_dia_m):
    """Axial force from vacuum acting on the plunger seal area (design-dependent)."""
    return dp_pa * math.pi * seal_dia_m**2 / 4


def equilibrium_compression_mm(preload_n, rate_n_per_mm, vac_force_n):
    """Compression at which spring force balances the vacuum force. Zero if preload dominates."""
    if vac_force_n <= preload_n:
        return 0.0
    return (vac_force_n - preload_n) / rate_n_per_mm


def natural_frequency_hz(rate_n_per_m, mass_kg):
    """Natural frequency of the plunger spring-mass system."""
    return math.sqrt(rate_n_per_m / mass_kg) / (2 * math.pi)


s_req = required_stroke_mm(12, 4, 5)
print(f"Required stroke:        {s_req:.1f} mm")

f_spring = spring_force_n(2.0, 0.5, 15)
print(f"Spring force at 15 mm:  {f_spring:.1f} N")

f_vac = vacuum_retraction_force_n(30_000, 0.012)
print(f"Vacuum retraction force: {f_vac:.2f} N")

x_eq = equilibrium_compression_mm(2.0, 0.5, f_vac)
print(f"Equilibrium compression under vacuum: {x_eq:.1f} mm")

fn = natural_frequency_hz(500.0, 0.05)
print(f"Natural frequency (k=0.5 N/mm, m=0.05 kg): {fn:.1f} Hz")
```

**Output**



```
Required stroke:        21.0 mm
Spring force at 15 mm:  9.5 N
Vacuum retraction force: 3.39 N
Equilibrium compression under vacuum: 2.8 mm
Natural frequency (k=0.5 N/mm, m=0.05 kg): 15.9 Hz
```

The helper shows basic checks only. Real plungers have friction, seal drag, internal geometry, and nonlinear springs that the model does not capture.

### Selection Flow

```mermaid
flowchart TD
    A["Start: characterize workpiece and motion"] --> B{"Does pick height vary or need collision protection?"}
    B -- "No" --> C{"Is the surface inclined or curved?"}
    B -- "Yes" --> D{"Is the surface inclined or curved?"}
    C -- "No" --> E["Rigid fitting"]
    C -- "Yes" --> F["Swivel fitting or bellows cup"]
    D -- "No" --> G["Spring plunger"]
    D -- "Yes" --> H["Spring plunger with swivel"]
    E --> I{"Multi-cup with partial coverage possible?"}
    F --> I
    G --> I
    H --> I
    I -- "Yes" --> J["Add flow-limiting or self-closing valves"]
    I -- "No" --> K["Check bore, dead volume, ESD and material needs"]
    J --> K
    K --> L["Validate stroke, force, and stability on real parts"]
```

### Integration with Sensing and Control

- **Vacuum sensing**: place the sensor or switch close to the cup group to detect grip, and set the threshold to match the cup and workpiece. A sensor placed at the generator may respond slowly because of dead volume.
- **Position sensing on plungers**: some plungers have proximity or magnetic sensing to detect the compression state, which confirms contact or part presence. [Inference] Availability depends on manufacturer, and such sensors need cabling and housing space.
- **Pick sequencing**: approach, contact (plunger compresses), vacuum on, dwell to confirm vacuum, lift. Do not lift until the sensor confirms the grip.
- **Release sequencing**: vacuum off, short blow-off pulse, then retract. The plunger then returns, and a long blow-off on a spring plunger can push light workpieces away.
- **Collision handling**: if the plunger bottoms out, the compliance is exhausted, so the system should slow down or stop where possible.

### Maintenance and Reliability

- **Inspection**: check for leaks at thread joints, collars, and seals, and look for scoring or wear of the plunger rod.
- **Leak testing**: use a vacuum decay test or soapy water spray (where acceptable) to locate leaks.
- **Seal replacement**: O-rings and plunger seals wear and should be replaced on a schedule. Seal material should match the process, such as NBR, FKM, or silicone.
- **Lubrication**: only where permitted, and with a compatible type.
- **Contamination control**: filters and wipers protect valves and plungers from dust and liquid.
- **Spring fatigue**: springs can lose force over time. Check for drift in preload on high-cycle systems.
- **Torque and retention**: re-check threaded joints after initial running and at maintenance intervals, and use threadlock where specified.
- **Spare parts and traceability**: keep spare cups, fittings, and seals, and record the batch where traceability is needed.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Vacuum does not build up | Leak at fitting or thread, missing seal, blocked bore | Check seals and threads, clean the passage, test with a blind plug |
| Slow evacuation | High dead volume, small bore, long tube | Use shorter tubes, larger bore, and a faster generator |
| Plunger sticks or does not return | Friction, contamination, weak spring | Clean, lubricate if permitted, use a stronger spring |
| Plunger collapses when vacuum is on | Vacuum force exceeds spring force | Use a stiffer spring, a smaller seal area, or a design specified for the vacuum level |
| Cup bounces or oscillates after contact | Low damping, resonance of the spring-mass system | Change spring rate, reduce moving mass, add damping, adjust approach profile |
| Part slides during motion | Low lateral stiffness of plunger or swivel | Use a rigid fitting, reduce acceleration, add a second cup |
| Cup pulls off the fitting | Wrong cup-fitting match, high peel load | Use the matched pair, add a retention clamp, reduce peel |
| Cup tilts and misses the surface | Excess swivel angle | Limit swivel range, use a more rigid design |
| Vacuum drops in multi-cup gripper when one cup misses | No flow-limiting valves | Add self-closing or flow-limiting fittings |
| Threads strip or crack | Over-tightening, material mismatch | Use torque spec, thread inserts in soft manifolds |
| Leak after switching thread types | Mixed thread standards | Use matching threads and the correct seal |
| ESD path interrupted | Anodized or plastic fittings | Use conductive fittings, bond between components |
| Cycle time too long | High dead volume, slow release | Reduce volume, optimize blow-off, move the generator closer |
| Workpiece blown away on release | Excessive blow-off pressure | Reduce blow-off pressure or pulse length |

### Alternatives and Complementary Approaches

- **Bellows cups** to provide short-range compliance without a separate plunger.
- **Gripper-level floating plates** that allow the whole tool to comply, such as for large flat panels.
- **Active height sensing** using laser, ultrasonic, or touch probes so that the robot places the cup at the right height without relying on passive compliance.
- **Force-controlled approach** with a robot force or torque sensor to limit contact force.
- **Individually valved vacuum zones** instead of per-cup flow-limiting valves.
- **Compliant mounting with elastomer pads or springs** at the gripper-flange level.

**Conclusion**

Cup mounting fittings determine how reliably the vacuum, mechanical, and electrical connections are made, while spring plungers add controlled axial compliance for height variation, collision protection, and consistent seating. The best choice balances stroke, spring force, stiffness, mass, dead volume, flow, and sealing against the requirements of the workpiece and the motion profile. Rigid fittings remain preferable when the surface is flat and the position is known, while plungers, swivels, and flow-limiting valves earn their place in uneven, variable, or multi-cup applications. Final selection should be confirmed with manufacturer data and trials on the actual parts, since behavior varies with vacuum level, friction, contamination, and motion profile.

**Related Topics**

- Bellows cups and compliance in cup geometry
- Vacuum generators: ejectors, pumps, and blowers
- Flow-limiting valves and zoned vacuum control
- Vacuum filters and contamination control
- Vacuum sensing and grip verification
- Gripper manifolds, bars, and modular tooling
- Compliance devices and collision protection at the tool flange
- Grounding and ESD paths in end-effectors
- Blow-off design and release control