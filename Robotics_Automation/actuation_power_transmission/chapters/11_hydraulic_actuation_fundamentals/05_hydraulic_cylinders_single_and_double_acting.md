## Hydraulic Cylinders: Single and Double Acting

### Overview

A hydraulic cylinder is the linear actuator of a hydraulic system, converting hydraulic pressure and flow directly into linear mechanical force and motion through a piston moving within a sealed cylindrical bore. The fundamental distinction between single-acting and double-acting cylinder designs — whether hydraulic pressure is applied to move the piston in one direction only, or in both directions — governs cylinder construction, circuit design, and application suitability.

### Basic Construction

**Key Points**

- A hydraulic cylinder consists of a cylindrical **barrel** (the pressure-containing tube), a **piston** that divides the barrel's internal volume and moves under differential pressure, a **rod** attached to the piston that transmits force/motion to the external load, **end caps** that seal the barrel ends and typically house the rod bushing/seal (on the rod-side end) and port connections, and **seals** at multiple locations (piston-to-bore, rod-to-end-cap, and often wiper seals to exclude contamination) that maintain pressure separation and prevent leakage
- Force output follows the fundamental hydraulic force relationship $F = P \times A$, where $A$ is the effective piston area exposed to pressure on the pressurized side
- Cylinder mounting style (clevis, trunnion, flange, tie-rod, foot mount, among others) is selected based on the required load path, mounting orientation, and whether the cylinder must accommodate angular misalignment as the load moves through its arc (common with clevis and trunnion mounts)

### Single-Acting Cylinders

**Key Points**

- Hydraulic pressure is applied to only one side of the piston (typically the base/cap end), extending the rod; retraction is accomplished by an external force — most commonly gravity (the load's own weight) or an internal return spring — rather than by hydraulic pressure applied to the rod side
- **Ram-type (plunger) single-acting cylinders**: a common single-acting variant lacking a distinct piston, where the rod itself (often larger in diameter than in piston-type designs) acts as the pressure-bearing element directly, with no seal separating a "rod-side" chamber since there is no rod-side pressure chamber at all — commonly used in applications like automotive lifts and some presses where the load itself (or gravity) provides the retraction force
- **Spring-return single-acting cylinders**: incorporate an internal compression spring that stores energy during the pressure-driven extend stroke and returns the rod on retraction once pressure is released, useful where gravity alone cannot be relied upon for retraction (e.g., non-vertical orientations) but where the added cost, complexity, and mechanical space of a double-acting circuit is not justified
- Single-acting cylinders require only a single hydraulic line/port and a simpler directional control valve (needing only to apply or release pressure/return flow to the single port) compared to double-acting designs, offering cost and circuit simplicity advantages where the application's retraction requirement (gravity or spring) is suitable

### Double-Acting Cylinders

**Key Points**

- Hydraulic pressure can be applied to either side of the piston independently, providing powered force and controlled speed in both the extend and retract directions; this requires two separate ports (one on each side of the piston) and a directional control valve capable of routing pressurized flow to either port while connecting the opposite port to return
- As established under the pressure-flow-power relationships governing hydraulic actuators generally, the effective piston area differs between the extend and retract strokes in a standard double-acting cylinder: the full bore area is exposed on the cap-end (extend) side, while the rod-side area is reduced by the cross-sectional area of the piston rod, meaning retract force (and retract speed, for a given flow rate, since velocity is inversely related to area) differs from extend force/speed at the same system pressure and flow — an asymmetry inherent to the standard design that must be accounted for during circuit and cylinder sizing
- **Differential cylinders** (a common general double-acting configuration) explicitly exploit this rod-side area reduction in some circuit designs (regenerative circuits), where extend-side and retract-side flow are combined during extension to increase extend speed at the cost of reduced available extend force, useful in applications needing rapid approach followed by high force at the end of stroke
- **Double rod-end cylinders**: a double-acting variant with a rod extending from both ends of the piston through both end caps, producing equal effective area (and thus equal force/speed for a given pressure/flow) in both directions, useful in applications requiring symmetric bidirectional performance or where a through-rod is mechanically convenient for the application's linkage design

### Comparison Summary

| Characteristic | Single-Acting | Double-Acting |
| --- | --- | --- |
| Powered directions | One (typically extend) | Both (extend and retract) |
| Retraction mechanism | Gravity or spring | Hydraulic pressure |
| Ports required | One | Two |
| Circuit complexity | Lower | Higher |
| Force/speed control on retract | None (uncontrolled by hydraulics) | Full control |
| Typical cost | Lower | Higher |
| Common applications | Lifts, jacks, dump truck beds, presses with gravity return | General industrial actuation, mobile equipment, machine tools |

### Cushioning

**Key Points**

- Many hydraulic cylinders (both single- and double-acting) incorporate internal **cushioning** — a mechanism that restricts fluid outflow near the end of the piston's stroke, decelerating the piston before mechanical contact with the end cap — to reduce impact shock, noise, and wear at the stroke's extremes, particularly important for cylinders operating at high speed or with significant moving mass/inertia
- Cushioning is commonly implemented via a tapered cushion sleeve or spear on the piston that progressively restricts the exit flow path as the piston approaches the end cap, sometimes combined with an adjustable needle valve/orifice allowing the deceleration rate to be tuned for the specific application's speed and mass

### System Architecture (Double-Acting Cylinder Circuit)

```mermaid
flowchart LR
    A[Pump] --> B[Directional Control Valve]
    B -->|Port A: extend| C[Cap-End Chamber]
    B -->|Port B: retract| D[Rod-End Chamber]
    C --> E[Piston + Rod Assembly]
    D --> E
    E --> F[Load]
    B --> G[Return to Reservoir]
    H[Cushioning: near end of stroke] -.restricts exit flow.-> C
    H -.restricts exit flow.-> D
```

- **Seal selection**: piston seals (separating the two pressure chambers within the bore) and rod seals (retaining fluid at the rod's exit point from the end cap) must be selected for compatibility with the specific hydraulic fluid chemistry in use, and rated for the system's maximum operating pressure and expected temperature range, as covered under hydraulic fluid properties and selection
- **Rod material and finish**: cylinder rods are typically hardened and precision-ground steel, often chrome-plated, to provide a wear-resistant, corrosion-resistant sealing surface for the rod seal and wiper, since rod surface quality directly affects seal life and leakage performance
- **Buckling considerations for long-stroke cylinders**: similar in principle to the critical speed/buckling limitations discussed for lead screw actuators, a hydraulic cylinder's extended rod acts as a slender column under compressive load, and long-stroke cylinders operating at high extend force must be checked against column buckling limits (governed by rod diameter, unsupported/extended length, and end-mounting condition) to avoid rod buckling failure

### Applications

**Single-Acting**

- Dump truck and trailer beds (gravity-return after hydraulic lift)
- Automotive service lifts and some jacks
- Simple clamping and pressing applications with spring or gravity return

**Double-Acting**

- Construction and earthmoving equipment (excavator boom/arm/bucket cylinders, loader lift arms)
- Machine tool clamping, indexing, and tool actuation
- Industrial presses requiring controlled force and speed in both directions
- Aircraft landing gear and flight control surface actuation (specialized high-reliability double-acting designs)

### Design Considerations

- **Stroke length and mounting envelope**: available installation space directly constrains achievable cylinder stroke, and long-stroke applications must account for the fully extended length (barrel plus stroke plus rod-end mounting hardware) when evaluating available clearance
- **Side-load tolerance**: hydraulic cylinders are generally designed to accept axial load and are comparatively intolerant of side (radial) loading on the extended rod, which can accelerate rod bearing/seal wear or cause rod bending; applications with any significant side-loading tendency typically require additional external guidance (linear bearings, stabilizer rods) rather than relying on the cylinder's internal rod bearing alone
- **Cushioning tuning**: excessive cushioning restriction can cause a pressure spike within the cushioned chamber at high approach speed, itself a design consideration when cylinders are cushioned for high-speed, high-mass applications
- **Seal and rod maintenance**: rod surface damage (corrosion, scoring from contamination) is a common source of hydraulic cylinder leakage and failure, making rod protection (boots, wipers) and contamination control, covered under hydraulic fluid properties, directly relevant to cylinder service life

**Related Topics**

- Fluid Power Principles and Pascal's Law
- Pressure, Flow, and Power Relationships
- Hydraulic Pump Types (Gear, Vane, Piston)
- Directional and Proportional Control Valves
- Hydraulic Motor Design and Applications
- Regenerative Hydraulic Circuits