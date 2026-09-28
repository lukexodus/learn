## Specialty Cylinders: Tandem, Telescopic, Rodless


### Overview

Standard single-rod cylinders cannot meet every application's force, stroke, or space constraints. Three specialty cylinder designs address specific limitations: **tandem cylinders** increase force output within a fixed bore diameter, **telescopic cylinders** achieve long stroke lengths within a short retracted envelope, and **rodless cylinders** transmit linear motion without an extending rod, saving axial installation space. Each design trades off simplicity for a specific mechanical advantage.

---

### Tandem Cylinders

#### Construction

A tandem cylinder consists of two (or more) piston-and-barrel assemblies connected in series on a common rod, housed within a single elongated cylinder body. Pressurized fluid or air is admitted simultaneously to both piston chambers on the same side (cap-side or rod-side), and because both pistons are mechanically joined by the shared rod, their individual force outputs add together.

**Key Points**

- Total output force approximately doubles compared to a single piston of the same bore diameter, since two piston faces are pressurized simultaneously and their forces sum through the common rod.
- Useful where mounting space limits bore diameter (e.g., a machine envelope that cannot accept a larger single-bore cylinder) but higher force is still required.
- Requires roughly twice the flow rate (hydraulic) or air consumption (pneumatic) to achieve the same actuation speed as a single-piston cylinder of the same bore, since both chambers must fill simultaneously.
- Overall cylinder length increases substantially compared to a single-piston equivalent, since two piston/barrel sections are stacked in series.
- Common in mobile hydraulics (e.g., press brakes, compactors) where headroom for a larger-diameter cylinder is unavailable but high force is still needed.

**Force calculation:**

For a tandem cylinder with two identical piston areas $A$ at system pressure $P$:

$$F_{total} = 2 \times (P \times A)$$

**Example**

A tandem hydraulic cylinder with two 80 mm bore pistons operating at 150 bar produces force from each piston of:

$$F_1 = P \times A = 15{,}000{,}000 \text{ Pa} \times (0.0025 \text{ m}^2) \approx 37{,}700 \text{ N}$$

With two pistons contributing, total force is approximately 75,400 N — roughly double what a single 80 mm bore piston would produce at the same pressure, without increasing the cylinder's outer diameter.

```mermaid
flowchart LR
    subgraph Tandem Cylinder Body
    P1[Piston 1] --- Rod[Common Rod] --- P2[Piston 2]
    end
    Fluid1[Pressurized Fluid Port A] --> P1
    Fluid2[Pressurized Fluid Port A] --> P2
    Rod --> Load[Output Force]
```

---

### Telescopic Cylinders

#### Construction

A telescopic cylinder uses a series of progressively smaller-diameter tubular stages (sleeves) nested inside one another. Under pressure, the largest-diameter stage extends first (since it presents the greatest piston area and therefore generates the highest force at a given pressure), followed sequentially by each smaller stage, until full extension is reached. Retraction typically occurs in reverse stage order, largest stage last, though this depends on circuit design and load.

**Key Points**

- Achieves a long extended stroke length while retaining a short, compact retracted (collapsed) length — a major advantage where installation space is limited axially (e.g., dump truck beds, aerial work platforms).
- Force output decreases with each successive stage, since each smaller-diameter stage has less piston area; the final (smallest) stage produces the lowest force and highest speed for a given flow rate.
- Extension speed increases stage by stage as smaller areas require less volume to move the same distance for a given flow rate, per the continuity relationship $Q = A \times v$, meaning velocity $v = Q / A$ rises as $A$ shrinks.
- Available in **single-acting** (gravity or load-return, common in dump-bed applications) and **double-acting** (hydraulically powered retraction) configurations.
- Requires careful seal design at each stage interface; more stages mean more seal locations and higher cumulative leakage risk.
- Common applications: dump trucks, tail lifts, aerial platforms, telehandlers, and marine deck cranes.

**Example**

A 4-stage telescopic cylinder with stage bores of 150 mm, 125 mm, 100 mm, and 75 mm, operating at a constant pump flow of 60 L/min, extends the first (largest) stage slowest but with the highest force, and the last (smallest) stage fastest but with the lowest force — useful in dump-bed applications where high initial force is needed to break the load loose, followed by faster extension once resistance drops.

```mermaid
flowchart TD
    Stage1[Stage 1 - Largest Bore - Extends First] --> Stage2[Stage 2]
    Stage2 --> Stage3[Stage 3]
    Stage3 --> Stage4[Stage 4 - Smallest Bore - Extends Last]
    Note1[Highest Force, Slowest Speed] -.-> Stage1
    Note2[Lowest Force, Fastest Speed] -.-> Stage4
```

---

### Rodless Cylinders

#### Construction

Rodless cylinders transmit linear force to an external carriage without an extending piston rod. Instead, the piston travels inside a sealed cylindrical bore, and motion is coupled to an external load-carrying carriage through one of several mechanical coupling methods.

#### Coupling Types

**1. Magnetically Coupled**

- An internal piston carries a strong permanent magnet array; an external carriage carries a matching magnet array that follows the internal piston's motion through the non-magnetic cylinder wall.
- No mechanical connection through the cylinder wall, so the bore remains fully sealed (no external slot), eliminating a path for contamination ingress.
- Maximum transmittable force is limited by magnetic coupling strength; excessive side load or resistance can cause the external carriage to "decouple" (lose magnetic sync) from the internal piston, an important design constraint compared to mechanically linked types.

**2. Mechanically (Slot-Coupled)**

- The piston connects to the external carriage through a longitudinal slot running the length of the cylinder body.
- The slot is sealed using a flexible sealing band or dual-sealing-strip system (an inner pressure-sealing band and an outer dust/debris-excluding band) that opens locally as the piston's connecting element passes through.
- Provides higher force transmission than magnetic coupling because it is a direct mechanical link, but the slot introduces a potential contamination ingress path if the sealing band is damaged or worn.

**3. Cable Cylinder**

- A piston inside the bore is connected via a cable routed around pulleys at each end to an external carriage.
- Offers very long strokes economically since only cable length (not cylinder wall length matching a slot) needs to scale, but exhibits more compliance (stretch) and backlash than direct-coupled types.

**Key Points**

- Rodless cylinders save axial installation space significantly compared to conventional rod cylinders, since no extending rod requires clearance beyond the cylinder body — installation length is approximately equal to stroke length plus cylinder body length, rather than stroke length plus a full extended rod.
- Commonly used in pick-and-place automation, gantry axes, and long-travel conveyor transfer applications where mounting envelope length is constrained.
- Side-load (moment) capacity varies significantly by coupling type and must be checked against manufacturer ratings; unlike a rod cylinder (where the rod itself provides some inherent guiding), rodless cylinders often require external linear guide rails to carry radial and moment loads, especially for magnetically coupled types.
- Available in both pneumatic and hydraulic versions, though pneumatic rodless cylinders are considerably more common in automation contexts.

```mermaid
flowchart LR
    subgraph Sealed Cylinder Bore
    Piston[Internal Piston + Magnet or Slot Coupling]
    end
    Piston -.->|Magnetic Field or Mechanical Slot Link| Carriage[External Carriage]
    Carriage --> Load[Mounted Load / Tooling]
```

---

### Comparison Summary

| Type | Primary Advantage | Primary Limitation | Typical Application |
| --- | --- | --- | --- |
| Tandem | Higher force within limited bore diameter | Longer body, higher flow demand | Press brakes, compactors |
| Telescopic | Long stroke, short retracted length | Decreasing force per stage, multiple seal points | Dump trucks, aerial platforms |
| Rodless (magnetic) | Fully sealed, no external slot contamination path | Limited force before decoupling | Clean environments, light pick-and-place |
| Rodless (slot) | Higher force than magnetic coupling | Slot seal wear/contamination risk | General automation, conveyors |
| Rodless (cable) | Economical for very long strokes | Cable stretch/compliance, backlash | Long-travel gantry axes |

---

### Selection Considerations

**Key Points**

- Available installation length (axial space) strongly favors telescopic or rodless designs over standard rod cylinders when space is constrained.
- Force requirements relative to bore constraints favor tandem cylinders when a larger-diameter single cylinder cannot physically fit.
- Environmental cleanliness requirements (e.g., food-grade, cleanroom) favor magnetically coupled rodless cylinders due to the fully sealed bore.
- Side-load and moment loading on the carriage must be evaluated carefully for rodless designs, often requiring external linear guides rather than relying on the cylinder itself for load support.
- Stroke length economics: for very long single-axis travel, cable-type rodless cylinders or telescopic designs are typically more economical than equivalent-stroke standard rod cylinders.

---

**Related Topics**

- Cylinder seal types and sealing band design for rodless cylinders
- Linear guide rail selection for rodless cylinder carriages
- Cylinder cushioning and end-of-stroke deceleration
- Cylinder mounting styles and mounting load calculations
- Hydraulic flow and force calculations for multi-stage actuators
- Cylinder buckling and column strength (Euler buckling) for long-stroke rod cylinders