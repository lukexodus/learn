## Epicyclic and Planetary Gear Trains


### Overview

An epicyclic gear train (commonly called a planetary gear train) is a gear system in which one or more gears — the planet gears — orbit around a central axis while simultaneously rotating on their own axes, that axis itself being carried by a rotating arm or carrier. This is fundamentally different in kinematic structure from the simple and compound gear trains and reverted gear trains covered previously, where every gear axis is fixed in space; in an epicyclic train, at least one gear's axis moves. This added kinematic freedom is what allows epicyclic trains to achieve coaxial input/output (like reverted trains, but through a different mechanism), very large ratios in compact packages, and — uniquely — multiple degrees of freedom useful for power-split and differential applications.

### Core Components

**Key Points**

- **Sun gear:** A central, external gear on the main (fixed-position) axis, typically the input or output member.
- **Planet gears:** External gears that mesh simultaneously with the sun gear and (in most configurations) an internal ring gear, mounted on pins carried by the planet carrier; planets both rotate about their own axes and orbit around the sun gear's axis.
- **Planet carrier (arm/spider):** The structural member that holds the planet gear axes and can itself rotate about the main (sun/ring) axis; often the output or input member, or held fixed depending on configuration.
- **Ring gear (annulus):** An internal gear surrounding the planets, meshing with them from the outside-in; typically the third member of the basic epicyclic set, serving as input, output, or the fixed (grounded) member depending on the desired configuration.
- Using multiple planets (commonly three or four, symmetrically spaced) rather than a single planet is standard practice, primarily for load sharing (dividing the transmitted torque across multiple simultaneous mesh points) and for balancing radial forces on the sun and ring gears, rather than for any change in the fundamental ratio relationship.

### Degrees of Freedom and the Three-Member Principle

**Key Points**

- A basic epicyclic gear set has **three main members** (sun, ring, carrier) and, critically, **two degrees of freedom**: specifying the motion of any two of the three members fully determines the motion of the third.
- This two-degree-of-freedom property is what distinguishes epicyclic trains from simple/compound/reverted trains, which have only one degree of freedom (a single input fully determines a single output).
- Practical applications exploit this in two distinct ways: (1) **fixing one member** (grounding it) reduces the system to one degree of freedom, producing a specific fixed ratio between the remaining two members, as used in most planetary speed-reduction gearboxes; or (2) **leaving all three members free** and using two of them as independent inputs (or one input and one controlled reaction/output), as used in differential and power-split applications such as automotive differentials and hybrid-vehicle power-split transmissions.

### Kinematic Analysis: The Tabular Method

The tabular method (also called the superposition method) is a standard technique for determining epicyclic train ratios without directly solving the underlying differential equations from first principles each time. It exploits the fact that the motion of any epicyclic train can be decomposed into: (1) the motion of the entire assembly as a rigid body (as if the carrier were locked and everything rotated together), plus (2) the relative motion of the gears with the carrier imagined stationary.

**Procedure:**

1. **Row 1 (whole assembly rotation):** Assume the entire gear train rotates together as a rigid body by some angle (or angular velocity) $y$, with the carrier included. Every member's velocity is $y$ in this row.
2. **Row 2 (relative motion, carrier fixed):** Assume the carrier is held stationary and the sun gear is given an additional rotation $x$ relative to the carrier. Using the standard fixed-axis gear ratio relationships (as in simple and compound gear trains), determine the resulting relative rotation of the ring gear and planet gears in terms of $x$, with the carrier's own row-2 entry being zero (since it was held fixed for this row by definition).
3. **Row 3 (total motion, sum of rows 1 and 2):** Add row 1 and row 2 for each member algebraically to obtain each member's total angular velocity or displacement.
4. **Apply known boundary conditions** (e.g., a fixed/grounded member has total velocity zero; a specified input has a known value) to solve for $x$ and $y$ in terms of the known input, then back-substitute to find the unknown member's motion.

**Key relationship for a basic single-planet-stage epicyclic set** (sun $S$, ring $R$, carrier $C$, with the standard sign convention that the ring-to-sun ratio when the carrier is fixed equals $-N_S/N_R$, negative because a fixed-carrier sun-to-ring mesh is an internal mesh through the planet, reversing the usual external-mesh sign):

$$\frac{\omega_S - \omega_C}{\omega_R - \omega_C} = -\frac{N_R}{N_S}$$

This is the fundamental epicyclic equation, sometimes called the **Willis equation**, relating the three member speeds through the fixed tooth-count ratio $-N_R/N_S$.

### Worked Example: Ring Gear Fixed (Common Reduction Configuration)

Given: Sun gear $N_S = 20$ teeth, ring gear $N_R = 80$ teeth, ring gear held fixed ($\omega_R = 0$), sun gear is the input, carrier is the output.

Using the Willis equation with $\omega_R = 0$:

$$\frac{\omega_S - \omega_C}{0 - \omega_C} = -\frac{N_R}{N_S} = -\frac{80}{20} = -4$$



$$\omega_S - \omega_C = -4(0 - \omega_C) = 4\omega_C$$



$$\omega_S = 4\omega_C + \omega_C = 5\omega_C$$



$$\frac{\omega_C}{\omega_S} = \frac{1}{5}$$

**Output:** With the ring gear fixed, sun as input, and carrier as output, the overall ratio is $5:1$ reduction ($\omega_C = \omega_S/5$), rotating in the **same direction** as the input sun gear (a positive ratio, unlike the sign reversals seen in simple external-gear trains) — a well-known general property of this specific fixed-ring, sun-input, carrier-output configuration, since the compound internal/external tooth arrangement produces same-direction output for this configuration. [Inference] This same-direction result is standard for the fixed-ring-gear configuration described; other epicyclic configurations (e.g., fixed sun, or fixed carrier) can produce different direction and ratio relationships, so the specific configuration's sign behavior should be verified via the tabular method rather than assumed to generalize across all epicyclic arrangements.

### Standard Fixed-Member Configurations and Resulting Ratios

| Fixed member | Input | Output | General ratio behavior |
| --- | --- | --- | --- |
| Ring gear | Sun | Carrier | Speed reduction, output same direction as input (as in worked example above) |
| Sun gear | Ring | Carrier | Speed reduction, ratio depends on $N_R, N_S$; commonly used in some planetary reducers |
| Carrier | Sun | Ring | Direct fixed-axis-like ratio $-N_S/N_R$ (carrier locked reduces the set to an ordinary, non-epicyclic gear pair behavior) |
| None (all free) | Two independent inputs | Third member responds | Differential/power-split behavior; used in automotive differentials and hybrid power-split transmissions |

**Key Points**

- [Inference] The specific numeric ratio magnitude and direction for the sun-fixed and carrier-fixed configurations depend on the particular tooth counts and should be derived via the tabular method for the specific design rather than assumed from a general rule, since the Willis equation's sign behavior varies with which member is held at zero velocity.
- The **carrier-fixed** configuration is a useful sanity check: with the carrier locked, planets cannot orbit, and the set behaves exactly like an ordinary (non-epicyclic) internal gear pair between sun and ring, which is why its ratio reduces to the simple $-N_S/N_R$ external/internal mesh relationship.

### Differential and Power-Split Applications

**Key Points**

- When no member is grounded, an epicyclic set functions as a true mechanical differential: an automotive differential is a specific epicyclic-family arrangement (typically bevel-gear based rather than spur/ring, but kinematically equivalent in principle) that allows two output shafts (wheels) to rotate at different speeds while both receiving torque from a common input, accommodating the different path lengths traveled by inside and outside wheels in a turn.
- **Power-split (hybrid) transmissions** deliberately leave all three epicyclic members active, connecting an internal combustion engine, one or more electric motor/generators, and the output shaft to different members of the epicyclic set, allowing continuously variable torque/speed blending between the power sources without a conventional stepped transmission. [Inference] The specific member assignment (which power source connects to sun, ring, or carrier) varies by manufacturer and system design, so any particular hybrid transmission's exact configuration should be referenced from its own technical documentation rather than assumed to follow one universal layout.

### Diagram: Basic Epicyclic Gear Set

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 500">
<text x="250" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Basic Epicyclic (Planetary) Gear Set (svg_diagram)</text>

<circle cx="250" cy="270" r="180" fill="none" stroke="#cc4422" stroke-width="3" />
<circle cx="250" cy="270" r="165" fill="none" stroke="#cc4422" stroke-width="1" stroke-dasharray="3,2" />
<text x="250" y="465" font-size="11" text-anchor="middle" font-family="sans-serif" fill="#cc4422">Ring gear (internal, fixed or driven)</text>

<circle cx="250" cy="270" r="55" fill="none" stroke="#2266cc" stroke-width="3" />
<text x="250" y="275" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#2266cc">Sun</text>

<circle cx="250" cy="150" r="45" fill="none" stroke="#333" stroke-width="2.5" />
<text x="250" y="115" font-size="9" text-anchor="middle" font-family="sans-serif">Planet</text>
<circle cx="358" cy="335" r="45" fill="none" stroke="#333" stroke-width="2.5" />
<text x="395" y="365" font-size="9" text-anchor="middle" font-family="sans-serif">Planet</text>
<circle cx="142" cy="335" r="45" fill="none" stroke="#333" stroke-width="2.5" />
<text x="105" y="365" font-size="9" text-anchor="middle" font-family="sans-serif">Planet</text>

<line x1="250" y1="270" x2="250" y2="150" stroke="#118844" stroke-width="3" />
<line x1="250" y1="270" x2="358" y2="335" stroke="#118844" stroke-width="3" />
<line x1="250" y1="270" x2="142" y2="335" stroke="#118844" stroke-width="3" />
<text x="330" y="270" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#118844">Carrier arm</text>

<circle cx="250" cy="270" r="6" fill="#118844" />
</svg>

### Kinematic Analysis Flow (Tabular Method)

```mermaid
flowchart TD
    A[Identify sun, ring, carrier tooth counts and which member is grounded] --> B[Row 1: assign whole-assembly rotation y to all members]
    B --> C[Row 2: hold carrier fixed, assign relative rotation x to sun]
    C --> D[Compute resulting relative rotation of ring and planets using fixed-axis mesh ratios]
    D --> E[Row 3: sum row 1 and row 2 for each member]
    E --> F[Apply boundary conditions: grounded member total = 0, known input value]
    F --> G[Solve for x and y]
    G --> H[Back-substitute to find unknown member speed]
    H --> I[Determine ratio and direction between input and output members]
```

**Conclusion**

Epicyclic gear trains introduce a moving-axis planet member that gives the basic three-member set (sun, ring, carrier) two degrees of freedom, distinguishing them fundamentally from the single-degree-of-freedom simple, compound, and reverted trains; grounding one member reduces the set to a fixed, often large and coaxial, speed ratio suited to compact reducers, while leaving all three members free enables differential and power-split functions unavailable to fixed-axis gear train architectures, with the tabular (superposition) method providing the standard systematic route to determining speed relationships in either mode.

**Related Topics**

- Automotive differential design as a bevel-gear epicyclic application
- Compound (multi-stage) epicyclic gear sets for very large ratios in a single housing
- Hybrid vehicle power-split transmission architectures
- Efficiency and power circulation losses in epicyclic gear trains
- Planet gear load sharing, phasing, and assembly (timing) conditions
- Ravigneaux and other compound planetary gear set configurations used in automatic transmissions