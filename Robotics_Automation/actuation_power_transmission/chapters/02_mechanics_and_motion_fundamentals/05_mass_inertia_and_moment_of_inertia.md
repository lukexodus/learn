## Mass, Inertia, and Moment of Inertia


### Overview

Mass, inertia, and moment of inertia describe a body's resistance to changes in its state of motion — the property that determines how much force or torque an actuator must supply to accelerate a given load. This topic provides the inertial parameters that feed directly into the dynamic equations of motion used throughout actuator and transmission sizing.

### Mass and Translational Inertia

**Mass** ($m$, kg) is the fundamental measure of a body's resistance to linear acceleration, as expressed in Newton's second law, $F = ma$. In this context, "inertia" refers generically to a body's tendency to resist changes in velocity — mass is the quantitative measure of translational inertia. A larger mass requires proportionally more force to achieve the same acceleration, directly affecting actuator force sizing for any application involving linear acceleration of a load (conveyors, linear slides, pick-and-place mechanisms).

### Moment of Inertia (Rotational Inertia)

**Moment of inertia** ($I$, kg·m²) is the rotational analog of mass — the measure of a body's resistance to angular acceleration about a specified axis, appearing in the rotational form of Newton's second law, $T = I\alpha$. Unlike mass, moment of inertia depends not only on the total mass of a body but critically on how that mass is distributed relative to the axis of rotation:

$$I = \int r^2 \, dm$$

where $r$ is the perpendicular distance from each mass element $dm$ to the rotation axis. Because mass contribution scales with $r^2$, mass located farther from the axis contributes disproportionately more to the total moment of inertia than mass located near the axis — a principle with direct design implications for flywheels, rotors, and any rotating component where inertia must be controlled.

```mermaid
flowchart TD
    A["Moment of Inertia: I = integral of r^2 dm"] --> B["Mass Near Axis:<br/>Small r, Small Contribution"]
    A --> C["Mass Far From Axis:<br/>Large r, Large (r^2) Contribution"]
    C --> D["Disproportionate Effect on I"]
```

### Standard Moment of Inertia Formulas

Common geometric shapes have well-established closed-form moment of inertia expressions about their central axis, frequently used for estimating rotor, coupling, and load inertia in actuator sizing:

- **Solid cylinder/disk** (about central longitudinal axis): $I = \frac{1}{2}mr^2$
- **Hollow cylinder/tube** (thin-walled, about central axis): $I = mr^2$
- **Solid sphere** (about diameter): $I = \frac{2}{5}mr^2$
- **Thin rod** (about center, perpendicular to length): $I = \frac{1}{12}mL^2$
- **Thin rod** (about one end, perpendicular to length): $I = \frac{1}{3}mL^2$
- **Solid rectangular prism** (about central axis through thickness): $I = \frac{1}{12}m(w^2 + h^2)$

These formulas allow quick estimation of rotor and coupling inertia during preliminary actuator sizing without requiring detailed CAD-based mass property extraction.

### Parallel Axis Theorem

When a body rotates about an axis that does not pass through its center of mass, the **parallel axis theorem** relates the moment of inertia about the offset axis to the moment of inertia about a parallel axis through the centroid:

$$I_{axis} = I_{centroid} + md^2$$

where $d$ is the perpendicular distance between the two parallel axes and $m$ is the total mass of the body. This theorem is essential when analyzing components that rotate about an axis other than their own centroidal axis — for example, a counterweight mounted off-center on a rotating arm, or a gear rotating about a shaft that is offset from the gear's own geometric center.

### Composite Bodies

For a system composed of multiple discrete masses or shapes rotating about a common axis, total moment of inertia is the sum of each component's individual contribution (each first adjusted via the parallel axis theorem if not rotating about its own centroid):

$$I_{total} = \sum_i \left(I_{i,centroid} + m_i d_i^2\right)$$

This additive property allows complex rotating assemblies (motor rotor, coupling, gearbox internals, load) to be analyzed as a sum of simpler individual components, a common practical approach in actuator-load system modeling.

### Radius of Gyration

The **radius of gyration** ($k$) is a convenient way to express a body's moment of inertia in terms of an equivalent point-mass distance from the axis:

$$I = mk^2 \implies k = \sqrt{\frac{I}{m}}$$

Radius of gyration is frequently reported in manufacturer datasheets (for motor rotors, flywheels, and couplings) as a compact way to specify rotational inertia properties without requiring the full geometric shape.

### Inertia in Reflected/Transmission Contexts

As established in the discussion of Newton's laws applied to actuation systems, load inertia reflected through a transmission ratio $N$ scales with $1/N^2$:

$$I_{reflected} = \frac{I_{load}}{N^2}$$

This relationship means that even a very large load inertia can present a manageable inertial burden to the actuator if a sufficiently high reduction ratio is used — a key lever in actuator sizing, though one that trades off against achievable output speed and adds transmission mass/cost.

### System-Level Framing

**Key Points**

- Mass measures resistance to linear acceleration; moment of inertia measures resistance to angular acceleration, and the two are related but not interchangeable — an object's moment of inertia depends on both its mass and its geometric mass distribution relative to the rotation axis.
- Because moment of inertia scales with the square of distance from the axis ($r^2$), redistributing mass farther from or closer to the rotation axis has a disproportionately large effect on rotational inertia, a principle exploited intentionally in flywheel design (mass concentrated at the rim) and avoided in high-speed rotor design (mass concentrated near the axis to minimize inertia).
- The parallel axis theorem is required whenever a component rotates about an axis other than its own centroidal axis, a common situation for counterweights, off-center gears, and asymmetric linkage components.
- Total system moment of inertia is additive across components (after appropriate parallel axis adjustment), allowing complex assemblies to be modeled as sums of simpler standard shapes for preliminary sizing purposes.
- Reflected inertia through a transmission ratio scales with $1/N^2$, making gear reduction one of the most effective tools for managing large load inertias relative to a smaller actuator's inertial capability.

### Illustrative Example

A solid steel disk-shaped flywheel has mass $m = 5$ kg and radius $r = 0.15$ m, mounted directly on a motor shaft (centroidal rotation, no offset).

$$I_{flywheel} = \frac{1}{2}mr^2 = \frac{1}{2} \times 5 \times 0.15^2 = \frac{1}{2} \times 5 \times 0.0225 = 0.05625\ \text{kg·m}^2$$

If this flywheel is now mounted on an arm rotating about a separate axis located 0.4 m from the flywheel's own center (parallel axis offset), the effective moment of inertia about that remote axis becomes:

$$I_{offset} = I_{centroid} + md^2 = 0.05625 + (5 \times 0.4^2) = 0.05625 + 0.8 = 0.85625\ \text{kg·m}^2$$

This roughly fifteen-fold increase illustrates how strongly the parallel axis offset term ($md^2$) can dominate total moment of inertia compared to the flywheel's own centroidal inertia, reinforcing why mass distribution and mounting geometry are critical considerations distinct from mass alone. [Inference] This example assumes an idealized rigid, uniform-density disk; real flywheel or rotor components with non-uniform geometry (holes, keyways, asymmetric features) would require either more detailed integration or CAD-based mass property extraction for precise inertia values.

**Related Topics**

- Parallel Axis Theorem Applications in Rotor Design
- Reflected Inertia and Transmission Ratio Selection
- Flywheel Design for Energy Storage and Torque Smoothing
- Newton's Second Law in Rotational Form ($T = I\alpha$)
- Radius of Gyration in Manufacturer Datasheets
- Composite Body Inertia Calculation Methods
- Rotor Inertia Effects on Motor Dynamic Response