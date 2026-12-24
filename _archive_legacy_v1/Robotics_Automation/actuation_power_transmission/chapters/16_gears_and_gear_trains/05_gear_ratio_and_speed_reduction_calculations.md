## Gear Ratio and Speed Reduction Calculations

### Overview

Gear ratio and speed reduction calculations quantify how rotational speed, torque, and direction transform as motion passes through a gear mesh or a train of multiple gears. These calculations are the fundamental analytical tool for determining whether a proposed gear train configuration will deliver the required output speed and torque from a given input, and are directly built upon the tooth-count and geometric relationships established under gear terminology and nomenclature.

### Single Gear Pair Ratio

#### Fundamental Relationship

For a single pair of meshing gears, the gear ratio relates tooth counts, rotational speeds, and pitch diameters:

$$i = \frac{N_{driven}}{N_{driver}} = \frac{n_{driver}}{n_{driven}} = \frac{d_{driven}}{d_{driver}}$$

Where $i$ is the gear ratio, $N$ is tooth count, $n$ is rotational speed, and $d$ is pitch diameter.

**Key Points**

- A gear ratio greater than 1 (driven gear has more teeth than the driver) produces speed reduction and torque multiplication (a "reduction" or "speed reducer" configuration); a ratio less than 1 (driven gear has fewer teeth than the driver) produces speed increase and torque reduction (an "overdrive" or "speed increaser" configuration).
- Because power is conserved (ignoring losses) across an ideal gear mesh, torque and speed are inversely related: $T_{driven} = T_{driver} \times i$ while $n_{driven} = n_{driver} / i$, meaning the same gear pair that multiplies torque by a given factor reduces speed by that same factor.
- For two external gears (both gears' teeth pointing outward, meshing on the outside of each pitch circle), the output shaft rotates in the opposite direction from the input shaft; for an internal gear mesh (a smaller external gear/pinion meshing inside a larger internal ring gear), the output rotates in the same direction as the input.

#### Torque Relationship (Ideal, Lossless)

$$T_{out} = T_{in} \times i \times \eta$$

Where $\eta$ is the mechanical efficiency of the gear mesh (a value less than 1, accounting for friction losses), and $i$ is the speed reduction ratio as defined above.

### Compound Gear Trains

#### Definition and Calculation

A compound gear train consists of multiple gear pairs arranged in series, where at least one shaft carries two gears rigidly fixed together (one gear meshing with the previous stage, the other meshing with the next stage). The overall ratio of a compound train is the product of the individual stage ratios.

$$i_{total} = i_1 \times i_2 \times i_3 \times \ldots \times i_n = \prod_{k=1}^{n} \frac{N_{driven,k}}{N_{driver,k}}$$

```mermaid
flowchart LR
    INPUT["Input Shaft
(Gear A, driver)"] --> STAGE1["Gear B
(driven by A,
fixed to same shaft as C)"]
    STAGE1 --> STAGE2["Gear C
(driver, same shaft as B)"]
    STAGE2 --> OUTPUT["Gear D
(driven, output shaft)"]
```

**Example**

A compound gear train has: Gear A (input, 20 teeth) driving Gear B (60 teeth); Gear B is fixed on a common shaft with Gear C (18 teeth), which drives Gear D (54 teeth, output).

Stage 1 ratio: $i_1 = 60/20 = 3$

Stage 2 ratio: $i_2 = 54/18 = 3$

Overall ratio: $i_{total} = 3 \times 3 = 9$

An input speed of 1800 RPM would therefore produce an output speed of $1800 / 9 = 200$ RPM, with output torque multiplied by a factor of 9 (before accounting for mesh efficiency losses at each of the two stages).

**Key Points**

- Compound gear trains allow much larger overall reduction (or increase) ratios to be achieved within a compact axial/radial envelope than would be practical with a single gear pair, since a single-stage ratio is constrained by the practical minimum pinion tooth count (to avoid undercutting) and the practical maximum gear size before the gear becomes unreasonably large.
- Each stage in a compound train introduces its own mesh efficiency loss, so overall train efficiency is the product of each stage's individual efficiency: $\eta_{total} = \eta_1 \times \eta_2 \times \ldots \times \eta_n$, meaning that increasing the number of stages to achieve a very large ratio generally comes at the cost of correspondingly reduced overall drivetrain efficiency.
- The direction of rotation reversal (or non-reversal) through a compound train depends on the number of external gear meshes in the chain: each external-to-external mesh reverses direction, so an even number of such meshes returns the output to the same rotational direction as the input, while an odd number reverses it (unless internal gears are present, which do not reverse direction at that particular mesh).

#### Diagram: Compound Gear Train Layout (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<title>Two-Stage Compound Gear Train (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Two-Stage Compound Gear Train (svg_diagram)</text>
<circle cx="100" cy="180" r="35" fill="#eef4ff" stroke="#000" stroke-width="2" />
<text x="80" y="185" font-size="12" font-family="Arial">A (20T)</text>
<text x="70" y="230" font-size="10" font-family="Arial">Input</text>
<circle cx="230" cy="180" r="60" fill="#fff7ee" stroke="#000" stroke-width="2" />
<text x="200" y="185" font-size="12" font-family="Arial">B (60T)</text>
<circle cx="230" cy="180" r="20" fill="#ffe9d6" stroke="#000" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="215" y="185" font-size="9" font-family="Arial">C (18T)</text>
<text x="180" y="255" font-size="10" font-family="Arial">B and C fixed on common shaft</text>
<circle cx="380" cy="180" r="55" fill="#f0fff0" stroke="#000" stroke-width="2" />
<text x="355" y="185" font-size="12" font-family="Arial">D (54T)</text>
<text x="355" y="245" font-size="10" font-family="Arial">Output</text>
<line x1="135" y1="180" x2="170" y2="180" stroke="#999" stroke-width="1" stroke-dasharray="2,2" />
<line x1="250" y1="180" x2="325" y2="180" stroke="#999" stroke-width="1" stroke-dasharray="2,2" />
</svg>

### Simple (Idler) Gear Trains

#### Function of an Idler Gear

A simple gear train places one or more additional gears (idlers) between the driver and final driven gear, without any compound (fixed-together) gear pairs. An idler gear does not itself carry an independent shaft with a second gear fixed to it; it simply meshes with the gear before and after it in the chain.

**Key Points**

- An idler gear does not change the overall numerical gear ratio between the first driver and the final driven gear, since its own tooth count appears once in the numerator and once in the denominator of the combined ratio calculation and mathematically cancels out.
- The functional purpose of an idler gear is typically one or more of: reversing the direction of rotation without changing the magnitude of the ratio, bridging a center-distance gap between two gears that would otherwise be too far apart to mesh directly, or avoiding an excessively large single gear that would otherwise be needed to span that distance directly.
- Each additional idler gear in a chain of external gears reverses the direction of rotation at its mesh points; an odd number of idlers reverses the overall output direction relative to the input, while an even number of idlers returns the output to the same direction as the input.

### Epicyclic (Planetary) Gear Train Ratio Calculation

#### Basic Configuration

A planetary (epicyclic) gear train consists of a central sun gear, one or more planet gears meshing with both the sun and an outer ring (annulus) gear, and a planet carrier holding the planet gears' axes. Because any of the three main members (sun, ring, carrier) can serve as input, output, or held (fixed) member, planetary trains can produce multiple distinct ratios from a single gear set depending on which member is held.

$$\frac{n_{sun} - n_{carrier}}{n_{ring} - n_{carrier}} = -\frac{N_{ring}}{N_{sun}}$$

This is the standard tabular ("Willis equation") relationship used to solve for the speed of any one member given the speeds of the other two.

**Key Points**

- Common planetary configurations include: ring held (sun input, carrier output, or vice versa) — a common configuration in automotive automatic transmissions and many gearmotor reducers; sun held (ring input, carrier output, or vice versa); and carrier held, which produces a simple fixed-axis gear ratio between sun and ring (behaving essentially as an ordinary gear train in this specific configuration).
- Planetary gear trains achieve high torque density and compact packaging because load is shared among multiple planet gears simultaneously (typically 3-5 planets in a standard design), distributing the transmitted load across multiple mesh points rather than concentrating it through a single mesh as in a simple or compound train.
- [Inference] The specific number of planet gears used in a given planetary stage, and the resulting load-sharing benefit, is a design choice constrained by manufacturing tolerance, assembly phasing requirements (to ensure even load distribution), and the specific torque/size targets of the application, so a specific planet count should not be assumed universal across all planetary gearbox designs.

### Diagram: Planetary Gear Train Basic Layout (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<title>Planetary (Epicyclic) Gear Train Components (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" />
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Planetary Gear Train Components (svg_diagram)</text>
<circle cx="320" cy="180" r="130" fill="none" stroke="#000" stroke-width="3" />
<circle cx="320" cy="180" r="115" fill="#ffffff" stroke="#999" stroke-width="1" stroke-dasharray="3,2" />
<text x="420" y="100" font-size="11" font-family="Arial">Ring Gear (annulus)</text>
<circle cx="320" cy="180" r="35" fill="#eef4ff" stroke="#000" stroke-width="2" />
<text x="295" y="185" font-size="11" font-family="Arial">Sun Gear</text>
<circle cx="320" cy="65" r="25" fill="#fff7ee" stroke="#000" stroke-width="2" />
<circle cx="440" cy="255" r="25" fill="#fff7ee" stroke="#000" stroke-width="2" />
<circle cx="200" cy="255" r="25" fill="#fff7ee" stroke="#000" stroke-width="2" />
<text x="330" y="55" font-size="10" font-family="Arial">Planet</text>
<text x="450" y="280" font-size="10" font-family="Arial">Planet</text>
<text x="140" y="280" font-size="10" font-family="Arial">Planet</text>
<line x1="320" y1="180" x2="320" y2="65" stroke="#666" stroke-width="2" />
<line x1="320" y1="180" x2="440" y2="255" stroke="#666" stroke-width="2" />
<line x1="320" y1="180" x2="200" y2="255" stroke="#666" stroke-width="2" />
<text x="200" y="155" font-size="10" font-family="Arial">Planet Carrier</text>
</svg>

### Worked Example: Multi-Stage Reduction with Required Output Speed

**Example**

A motor operating at 3000 RPM must drive a load requiring approximately 100 RPM, using a two-stage compound gear train, with a design constraint that no single stage exceed a 6:1 ratio (a common practical guideline to control individual gear size and tooth-count/undercutting considerations, though the specific maximum recommended single-stage ratio varies by gear type and design standard).

Required overall ratio: $i_{total} = 3000 / 100 = 30$

Splitting evenly with stage ratios of equal magnitude: $i_1 = i_2 = \sqrt{30} \approx 5.48$, which fits within the stated 6:1 per-stage constraint.

Selecting practical tooth counts approximating this per-stage ratio (e.g., a 18-tooth pinion driving a 99-tooth gear, giving $99/18 = 5.5$ per stage): overall ratio $= 5.5 \times 5.5 = 30.25$, yielding an actual output speed of $3000 / 30.25 \approx 99.2$ RPM, close to the 100 RPM target within the tooth-count rounding achievable with practical integer tooth counts.

**Key Points**

- Achieving an exact target ratio with integer tooth counts often requires iterative adjustment and acceptance of a small deviation from the theoretical exact target, since gear teeth must be whole numbers; standard gear design practice includes checking the resulting practical ratio against the application's tolerance for speed/torque deviation from the nominal target.
- Splitting a large required ratio evenly across multiple stages (rather than concentrating most of the reduction in a single stage) generally produces a more compact, better-balanced gear train design, though the optimal split may also be influenced by other constraints such as available standard gear sizes, desired stage efficiency, or space allocation for each stage.

### Direction and Efficiency Summary Table

| Train Type | Ratio Formula | Direction Behavior | Typical Efficiency Consideration |
| --- | --- | --- | --- |
| Single external pair | $i = N_{driven}/N_{driver}$ | Reversed | Single mesh loss |
| Single internal pair | $i = N_{driven}/N_{driver}$ | Same direction | Single mesh loss |
| Simple (idler) train | Same as single pair (idlers cancel) | Depends on number of idlers (odd reverses, even retains direction) | Each additional mesh adds a loss, even though ratio is unchanged |
| Compound train | Product of stage ratios | Depends on number of external meshes in the chain | Product of each stage's efficiency; overall efficiency decreases with more stages |
| Planetary train | Willis equation, depends on held member | Depends on specific configuration (sun/ring/carrier roles) | Generally high per-stage efficiency due to load sharing, though this depends on the specific design and configuration |

**Related Topics**

- Gear Terminology and Nomenclature
- Spur Gears and Tooth Geometry
- Gear Train Configurations (Simple, Compound, Planetary)
- Torque and Force Sizing Calculations
- Planetary Gearbox Design and Ratio Selection Strategies
- Gear Efficiency and Power Loss Mechanisms