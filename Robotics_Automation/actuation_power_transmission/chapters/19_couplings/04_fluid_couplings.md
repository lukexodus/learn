## Fluid Couplings

### Overview

A fluid coupling transmits torque hydrodynamically between an input (pump/impeller) and output (turbine/runner) member through the momentum of a circulating working fluid, with no mechanical contact between the two rotating elements. This hydrodynamic principle inherently allows slip between input and output speed, giving fluid couplings a natural soft-start characteristic and a degree of overload/shock isolation that mechanical couplings — whether rigid, elastomeric, or metallic, as discussed under Rigid Couplings and Flexible Couplings: Elastomeric and Metallic — cannot provide without a separate device.

### Basic Construction

**Key Points**

- **Impeller (pump member)**: Mounted on the input (driving) shaft, fitted with radial vanes; rotation flings working fluid outward and forward through centrifugal and rotational momentum.
- **Runner (turbine member)**: Mounted on the output (driven) shaft, positioned facing the impeller with a matching vaned profile, but mechanically unconnected to it; fluid flung from the impeller strikes the runner's vanes, transferring momentum and driving it to rotate.
- **Housing/casing**: Sealed enclosure containing the working fluid (typically a mineral oil, though water or specialized fluids are used in some designs), forming a toroidal (donut-shaped) circulation path between impeller and runner.
- **Working fluid**: Circulates continuously in a toroidal vortex pattern during operation, exiting the impeller radially outward, crossing to the runner, then returning radially inward back to the impeller center to repeat the cycle.

### Diagram — Fluid Coupling Torus Flow Path

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" font-family="sans-serif">
<text x="280" y="24" font-size="16" text-anchor="middle" font-weight="bold">Fluid Coupling Flow Circuit (svg_diagram)</text>
<ellipse cx="220" cy="160" rx="90" ry="80" fill="none" stroke="#333" stroke-width="2" />
<ellipse cx="340" cy="160" rx="90" ry="80" fill="none" stroke="#333" stroke-width="2" />
<path d="M 220 90 Q 280 130 340 90" fill="none" stroke="#2980b9" stroke-width="3" marker-end="url(#arrowB)" />
<path d="M 340 230 Q 280 190 220 230" fill="none" stroke="#2980b9" stroke-width="3" marker-end="url(#arrowB)" />
<text x="220" y="270" font-size="13" text-anchor="middle">Impeller (input)</text>
<text x="340" y="270" font-size="13" text-anchor="middle">Runner (output)</text>
<text x="280" y="75" font-size="11" fill="#2980b9" text-anchor="middle">fluid transfers momentum</text>
<text x="280" y="248" font-size="11" fill="#2980b9" text-anchor="middle">fluid returns</text>
<text x="280" y="290" font-size="11" text-anchor="middle">No mechanical contact between members</text>
</svg>

### Operating Principle and Slip

Fluid couplings require slip — a speed difference between impeller and runner — to sustain fluid circulation and torque transfer; at zero slip (equal speeds) there is no relative flow to drive the runner, so torque transmission drops toward zero.

$$Slip\ (\%) = \frac{N_{input} - N_{output}}{N_{input}} \times 100$$

**Key Points**

- At rated full-load operation, typical fluid couplings run with a modest slip, commonly on the order of roughly 2–4%, which manifests as heat dissipated in the working fluid (this represents the coupling's inherent inefficiency, since transmitted power is proportional to $(1 - slip)$).
- Slip increases as output torque demand increases relative to input speed capability, giving the coupling a self-limiting torque characteristic — under increasing load resistance, slip rises rather than mechanical components being forced to a stall condition, providing inherent overload protection.
- [Inference] Exact rated slip percentages vary by coupling design, fill level, and load condition; manufacturer performance curves for the specific coupling model should be used for precise efficiency and heat-generation calculations rather than a single generic figure.

### Soft-Start Characteristic

**Key Points**

- At startup, with the driven load stationary or near-stationary, slip is initially near 100% (output essentially stopped while input accelerates), meaning very little torque is transmitted to the load in the first moments of startup.
- As the input (impeller) accelerates toward operating speed, fluid circulation increases and transmitted torque rises, allowing the driven load to accelerate progressively rather than experiencing the instantaneous full-torque step change a rigid or stiff flexible coupling would transmit.
- This characteristic reduces peak starting torque and current draw on the driving motor (particularly valuable for high-inertia loads such as large fans, crushers, or conveyors) and reduces mechanical shock on the driven equipment's drivetrain during startup.

### Variable-Fill and Scoop-Control Fluid Couplings

**Key Points**

- **Fixed-fill couplings**: Working fluid quantity is set at assembly and not adjusted during operation; slip characteristics are determined by the fixed fill level and coupling geometry alone.
- **Variable-fill (scoop-control) couplings**: A scoop tube mechanism can adjust the amount of working fluid actively circulating within the coupling during operation, allowing the coupling to function as a variable-speed drive element by deliberately modulating slip — commonly used in large fan and pump drives requiring speed control without a variable-frequency electrical drive.
- **Delay-fill (temperature-sensitive) couplings**: Use a fusible plug or similar temperature-triggered mechanism combined with a working-chamber/reservoir arrangement to delay full fluid engagement briefly at startup, extending the soft-start effect for applications with especially high-inertia loads.

### Comparison — Fluid Coupling vs. Mechanical Couplings

| Attribute | Fluid Coupling | Rigid/Flexible Mechanical Coupling |
| --- | --- | --- |
| Mechanical contact | None (hydrodynamic only) | Direct (or via flexible element) |
| Inherent slip | Yes (by design) | No (aside from friction-based belts, not applicable to couplings) |
| Soft-start capability | Excellent | None (rigid) to limited (elastomeric damping only) |
| Overload protection | Inherent (slip increases under load) | None inherent (requires separate shear pin/slip clutch) |
| Efficiency | Slightly reduced (slip loss as heat) | Very high (near 100%, no slip loss) |
| Torsional vibration isolation | Good (fluid damping) | Varies by type (elastomeric: good; rigid/disc: poor) |
| Maintenance | Fluid level/condition monitoring, seals | Varies by type (see Flexible Couplings: Elastomeric and Metallic) |
| Cost/complexity | Higher | Lower (rigid/simple flexible types) |

### Applications

**Key Points**

- High-inertia load starting: large fans, conveyors, crushers, and mills where reducing motor starting torque/current and mechanical shock is valuable.
- Marine propulsion drivetrains, where fluid couplings can isolate engine torsional vibration from the propeller shaft line and provide smoother engagement.
- Applications requiring simple, robust overload protection without a separate torque-limiting device, since sustained overload simply increases slip (and heat) rather than transmitting damaging peak torque.
- Variable-fill designs are used as a mechanical alternative to variable-frequency electrical drives for speed control of large fans and pumps, particularly in older installations or where electrical VFD costs/harmonics are a concern.

### Limitations

**Key Points**

- Inherent slip means the coupling can never transmit 100% of input speed to the output, resulting in a permanent efficiency loss (dissipated as heat in the working fluid) compared to a mechanical coupling.
- Heat generated from slip losses must be managed, often requiring a cooling system (fins, external heat exchanger, or forced airflow) for continuously loaded couplings, adding complexity relative to simple mechanical couplings.
- No positive, backlash-free torque transmission is possible; applications requiring exact speed synchronization (e.g., those favoring gear or CV joint solutions per Universal and Constant Velocity Joints) are not suited to fluid couplings.
- Working fluid condition (contamination, degradation, level) must be monitored and maintained, introducing a maintenance dimension not present in most dry mechanical couplings.

### Example — Soft-Start Sizing Consideration

A large induced-draft fan with high rotational inertia is to be started by a fixed-speed induction motor via a fluid coupling to limit starting current and mechanical shock to the fan shaft and bearings.

1. Motor full-load torque and the fan's inertia/torque-speed curve are used to select a coupling size rated for the transmitted power at the application's operating slip.
2. A delay-fill or scoop-control design is considered given the fan's high inertia, to extend the soft-start torque ramp beyond what a fixed-fill coupling alone would provide.
3. Cooling requirements are checked against the coupling manufacturer's continuous-duty heat-rejection rating, since sustained fan operation at rated slip generates continuous heat load in the working fluid.
4. Fluid type, fill level, and seal maintenance intervals are specified per the coupling manufacturer's service schedule.

### Conclusion

Fluid couplings transmit torque through hydrodynamic momentum transfer rather than mechanical contact, providing inherent slip that yields a smooth soft-start characteristic, natural overload protection, and torsional vibration isolation not available from rigid or flexible mechanical couplings. This benefit comes at the cost of permanent slip-related efficiency loss, added heat-management and fluid-maintenance requirements, and unsuitability for applications demanding exact, backlash-free speed synchronization — making fluid couplings best suited to high-inertia starting, shock isolation, and simple mechanical overload protection applications.

**Related Topics**

- Rigid Couplings
- Flexible Couplings: Elastomeric and Metallic
- Universal and Constant Velocity Joints
- Variable Frequency Drives vs. Mechanical Speed Control
- Overload Protection Devices (Shear Pins, Slip Clutches)
- Motor Starting Methods and Inrush Current Management