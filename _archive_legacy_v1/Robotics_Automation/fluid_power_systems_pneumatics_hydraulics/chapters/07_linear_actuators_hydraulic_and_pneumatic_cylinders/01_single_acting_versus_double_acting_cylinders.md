## Single Acting Versus Double Acting Cylinders

### Overview

The distinction between single acting and double acting cylinders is one of the most fundamental classification decisions in linear actuator selection, determining how the actuator produces force and motion in each direction of travel, and directly affecting circuit complexity, cost, and achievable performance characteristics. Both hydraulic and pneumatic cylinders are built in single acting and double acting configurations, with the underlying working principle applying similarly across both fluid power domains.

### Single Acting Cylinders

#### Operating Principle

A single acting cylinder receives pressurized fluid (hydraulic oil or compressed air) on only one side of the piston, producing powered force and motion in one direction only. Return motion (the opposite stroke) is achieved by a means other than fluid pressure on that side — most commonly a mechanical spring, gravity acting on a supported load, or an external force from the application itself.

```mermaid
flowchart LR
    A[Fluid Pressure Applied to One Side] --> B[Piston Extends/Retracts: Powered Stroke]
    B --> C[Fluid Pressure Removed/Vented]
    C --> D[Spring, Gravity, or External Force Returns Piston]
    D --> A
```

#### Sub-Types

- **Spring-return, push type**: Fluid pressure extends the piston (pushing stroke), and an internal spring retracts it once pressure is released.
- **Spring-return, pull type (spring-extend)**: An internal spring holds the piston extended by default, and fluid pressure retracts it against the spring force (pulling stroke); pressure release allows the spring to re-extend the piston.
- **Gravity-return**: Used where the actuator's load orientation allows gravity to reliably return the piston once fluid pressure is released (e.g., a vertically mounted cylinder lifting a load, where the load's own weight provides the return force).
- **Ram cylinders**: A specific single acting design where the piston rod itself is the only pressure-bearing element (no separate piston head sealed within a cylinder bore) — common in high-force, longer-stroke applications like some hydraulic jacks and lifts, typically relying on gravity or external load for retraction.

#### Force and Speed Characteristics

Because fluid pressure acts only during the powered stroke, force output during that stroke follows the standard relationship $F = P \times A$ using the full piston area, but the return stroke (spring, gravity, or external force) typically produces less controllable, less consistent force and speed than a fluid-powered return would provide, since it depends on the specific return mechanism's characteristics rather than a metered, controllable fluid flow.

**Key Points**

- Single acting cylinders are powered in only one direction; the return stroke relies on spring, gravity, or external force, not fluid pressure.
- Spring-return designs are common where a fail-safe return-to-default-position behavior is desired (for example, if fluid pressure/supply is lost, a spring-return design automatically returns to its unpowered position, which can be a valuable safety characteristic in specific applications).
- Circuit simplicity is a key advantage: single acting cylinders require only a single fluid line and a simpler directional control valve (a two-way, two-position valve is often sufficient), compared to the more complex plumbing and valving needed for double acting operation.

### Double Acting Cylinders

#### Operating Principle

A double acting cylinder receives pressurized fluid alternately on either side of the piston, producing powered force and controlled motion in both the extend and retract directions. A directional control valve routes pressurized fluid to one side of the piston while simultaneously venting or returning the opposite side to tank (hydraulic) or exhaust (pneumatic), then reverses this routing to reverse the stroke direction.

```mermaid
flowchart LR
    A[Directional Control Valve] --> B{Valve Position}
    B -->|Position 1| C[Pressure to Cap-End, Rod-End Vented/Returned]
    C --> D[Cylinder Extends: Powered]
    B -->|Position 2| E[Pressure to Rod-End, Cap-End Vented/Returned]
    E --> F[Cylinder Retracts: Powered]
```

#### Force Asymmetry: Cap-End vs. Rod-End Area

Because the piston rod occupies a portion of the piston's cross-sectional area on the rod side, the effective pressure-bearing area differs between the two directions of travel:

$$F_{extend} = P \times A_{cap}$$



$$F_{retract} = P \times (A_{cap} - A_{rod})$$

Where $A_{cap}$ is the full bore (cap-end) area and $A_{rod}$ is the rod cross-sectional area. At the same operating pressure, a standard double acting cylinder therefore produces **less force on retraction than on extension**, since the rod-side effective area is smaller than the full cap-side area. Correspondingly, at the same fluid flow rate, retraction velocity is **faster** than extension velocity, since the smaller rod-side volume fills more quickly for a given flow input.

**Example**

A double acting hydraulic cylinder has a 100 mm bore (cap-end area of approximately 7,854 mm²) and a 50 mm rod diameter (rod cross-sectional area of approximately 1,963 mm²), operating at 150 bar system pressure.

Extension force:

$$F_{extend} = 150 \times 7{,}854 \approx 1{,}178{,}100 \text{ N} \approx 1{,}178 \text{ kN}$$

Retraction force:

$$F_{retract} = 150 \times (7{,}854 - 1{,}963) = 150 \times 5{,}891 \approx 883{,}650 \text{ N} \approx 884 \text{ kN}$$

This demonstrates that at identical operating pressure, retraction force is roughly 75% of extension force for this specific bore/rod ratio — a design factor that must be accounted for whenever an application requires significant force during the retraction stroke, since simply assuming symmetric force capability in both directions would misrepresent actual achievable retraction force.

**Key Points**

- Double acting cylinders provide powered, controllable force and speed in both directions, unlike single acting designs where only one direction is fluid-powered.
- The rod occupies part of the piston area on the rod side, making extension force greater than retraction force, and retraction speed greater than extension speed, at the same pressure and flow respectively.
- Double acting cylinders require a four-way directional control valve (or equivalent) and dual fluid lines (one to each side of the piston), adding circuit complexity compared to single acting designs.

### Comparative Summary

| Characteristic | Single Acting | Double Acting |
| --- | --- | --- |
| Powered directions | One direction only | Both directions |
| Return mechanism | Spring, gravity, or external force | Fluid pressure (opposite side) |
| Fluid connections required | One | Two |
| Valve type typically required | Two-way, two-position (or simpler) | Four-way, two or three-position |
| Force symmetry | N/A (only one powered direction) | Asymmetric: extend force > retract force (standard rod configuration) |
| Circuit complexity/cost | Lower | Higher |
| Fail-safe behavior potential | Spring-return can provide automatic default-position return on pressure loss | No inherent fail-safe return without additional circuit provisions |
| Typical applications | Clamping, ejecting, simple push/lift functions, fail-safe applications | General-purpose actuation requiring controlled force/speed in both directions |

### Selection Considerations

```mermaid
flowchart TD
    A[Define Application Requirements] --> B{Powered Motion Needed in Both Directions?}
    B -->|No, one direction sufficient, return can be passive| C[Consider Single Acting]
    B -->|Yes, controlled force/speed needed both ways| D[Double Acting Required]
    C --> E{Fail-Safe Return-to-Position Desired?}
    E -->|Yes| F[Spring-Return Single Acting]
    E -->|No, gravity/load return acceptable| G[Gravity-Return or External-Force-Return Single Acting]
    D --> H[Verify Retraction Force/Speed Adequacy Given Rod Area Reduction]
```

**Key Points**

- Single acting cylinders are well suited to applications where only one direction requires controlled, powered force (clamping, pressing, simple lifting) and where the return stroke can tolerate less precise speed/force control, or where fail-safe spring return is specifically desired.
- Double acting cylinders are the default choice for general-purpose applications requiring controlled motion and force in both directions, at the cost of additional circuit complexity (dual lines, four-way valving).
- When specifying a double acting cylinder for an application with significant retraction force or speed requirements, the rod-side area reduction must be explicitly calculated and verified against the application's needs, rather than assuming symmetric performance in both directions.

### Related Topics

- Cylinder force, speed, and area calculations
- Directional control valves: two-way, three-way, and four-way types
- Cylinder cushioning and end-of-stroke control
- Cylinder mounting styles and load considerations
- Regenerative cylinder circuits (a specialized double acting application)
- Seal types and materials for hydraulic and pneumatic cylinders