## Pressure, Flow, and Power Relationships


### Overview

Pressure and flow rate are the two fundamental variables that fully characterize the energy state and delivery rate of a hydraulic system at any point in a circuit. Understanding how these variables combine to produce mechanical power, how they interact with actuator geometry to produce force and speed, and how losses reduce the theoretical relationships in real systems is essential to sizing pumps, selecting actuators, and predicting hydraulic system performance.

### Fundamental Definitions

**Key Points**

- **Pressure** ($P$) is force per unit area, commonly expressed in psi (pounds per square inch), bar, or pascals (Pa); in a hydraulic circuit, pressure at any point represents the resistance the fluid is working against at that point, not an independently set "supply" quantity — a pump does not inherently produce a fixed pressure, but rather flow, with pressure rising in response to downstream resistance up to whatever limit is imposed by a relief valve or the load itself
- **Flow rate** ($Q$) is the volume of fluid passing a given point per unit time, commonly expressed in gallons per minute (GPM) or liters per minute (LPM); flow rate delivered by a fixed-displacement pump is directly proportional to pump rotational speed (for a given pump displacement), while variable-displacement pumps can adjust flow output independent of speed within their design range
- **Hydraulic power** is the rate of energy transfer through the pressurized, flowing fluid, and is calculated as the product of pressure and flow rate (with an appropriate unit conversion constant depending on the unit system in use):

$$P_{hyd} = P \times Q \times k$$

where $k$ is a unit conversion constant (for example, hydraulic horsepower in US customary units is commonly calculated as $HP = \frac{P \text{ (psi)} \times Q \text{ (GPM)}}{1714}$, reflecting the specific unit conversion factors involved).

### Pressure-Area-Force Relationship

**Key Points**

- For a hydraulic cylinder, the force generated is the product of system pressure and the piston's effective cross-sectional area: $F = P \times A$
- On the extend stroke, the effective area is the full piston (bore) area; on the retract stroke of a double-acting cylinder, the effective area is reduced by the cross-sectional area of the piston rod, since the rod occupies part of the cylinder's cross-section on the rod side — meaning a given system pressure produces less retract force than extend force in a standard double-acting cylinder, an asymmetry that must be accounted for in circuit and cylinder sizing
- For a hydraulic motor, the analogous relationship is between pressure differential across the motor and output torque, governed by the motor's displacement (volume per revolution): $T = \frac{\Delta P \times D}{2\pi}$, where $D$ is motor displacement per revolution

### Flow-Velocity-Displacement Relationship

**Key Points**

- Actuator linear velocity (for a cylinder) is determined by the flow rate delivered divided by the effective piston area: $v = \frac{Q}{A}$
- Actuator rotational speed (for a hydraulic motor) is determined by flow rate divided by motor displacement per revolution: $N = \frac{Q}{D}$
- This relationship illustrates that, for a fixed available flow rate, actuator speed and actuator area/displacement are inversely related — a larger-bore cylinder or larger-displacement motor moves more slowly for a given flow rate but is capable of higher force/torque for a given pressure, and vice versa for smaller bore/displacement, illustrating the same fundamental force-versus-speed trade-off encountered generally across all actuator technology types covered elsewhere in this curriculum

### Combining Relationships: Force, Speed, and Power Trade-offs

**Key Points**

- Since hydraulic power is fixed by the pump/system's pressure and flow capability at any given operating point, and both force ($F = PA$) and speed ($v = Q/A$) depend on the same actuator area $A$, a designer can trade off force capability against speed capability by selecting actuator bore size for a fixed available hydraulic power, analogous to gear ratio selection in mechanical transmission systems
- Maximum power transfer in an idealized hydraulic system (analogous to maximum power transfer theorems in other energy domains) occurs at a specific combination of pressure and flow determined by the load characteristic and pump capability, though real system design more commonly targets matching actuator sizing to the specific required force and speed for the application's duty cycle rather than optimizing for a theoretical maximum power transfer point [Inference: the practical relevance of a maximum-power-transfer analysis for hydraulic system sizing is generally secondary to direct force/speed requirement matching in most industrial and mobile applications, though it can be a useful conceptual framework in specific specialized analyses.]

### Losses and Real System Deviations

**Key Points**

- **Volumetric efficiency**: real pumps and motors exhibit internal leakage (fluid bypassing intended flow paths through clearances), reducing actual delivered flow below the theoretical displacement-based value; volumetric efficiency is typically expressed as a percentage and tends to decrease somewhat as pressure increases (since higher pressure drives more leakage flow through a given clearance) and as the component wears over its service life
- **Mechanical efficiency**: friction within a pump or motor (between moving parts, in bearings and seals) consumes a portion of the input mechanical power without contributing to useful hydraulic output, and conversely reduces the mechanical output torque/force actually delivered by a motor or cylinder relative to the theoretical pressure-area/pressure-displacement calculation
- **Overall efficiency** is the product of volumetric and mechanical efficiency, and represents the ratio of useful hydraulic (or mechanical) power output to the total input power; typical hydraulic component overall efficiencies commonly fall in the range of roughly 85-95% for well-designed, well-maintained components, though this varies significantly by component type, quality, operating pressure, and condition [Unverified: exact efficiency figures are highly component- and condition-specific; system-level performance predictions should reference the specific pump, motor, or cylinder manufacturer's published efficiency curves rather than generic ranges.]
- **Pressure drop in conductors and valves**: flow through pipes, hoses, fittings, and valve orifices incurs pressure loss due to fluid friction, which increases with flow velocity (and hence flow rate for a given conductor size) and conductor length; undersized plumbing or excessive valve throttling can waste significant power as heat and reduce the pressure/flow actually available at the actuator compared to what the pump nominally delivers

### System Power Flow Diagram

```mermaid
flowchart LR
    A[Prime Mover: electric motor/engine] -->|mechanical power in| B[Pump]
    B -->|hydraulic power: P x Q, reduced by pump efficiency| C[Conductors/Valves]
    C -->|further pressure drop losses| D[Actuator: cylinder/motor]
    D -->|mechanical power out, reduced by actuator efficiency| E[Useful Work at Load]
    B -.volumetric + mechanical losses.-> F[Heat]
    C -.throttling/friction losses.-> F
    D -.volumetric + mechanical losses.-> F
```

### Illustrative Trade-off Table: Bore Size vs. Force/Speed at Fixed Flow and Pressure

| Piston Area | Force at Given Pressure | Speed at Given Flow |
| --- | --- | --- |
| Small | Lower | Higher |
| Medium | Moderate | Moderate |
| Large | Higher | Lower |

This table illustrates the qualitative trade-off inherent in the $F = PA$ and $v = Q/A$ relationships for a fixed hydraulic power source; specific numerical sizing requires the application's actual required force and speed values worked through these formulas together with appropriate efficiency derating.

### Applications Context

These pressure-flow-power relationships underpin virtually every hydraulic component sizing decision covered in this chapter: pump selection (matching required flow and pressure to available pump displacement and drive speed), cylinder and motor bore/displacement selection (matching required force/torque and speed to available system pressure and flow), and conductor sizing (minimizing pressure drop losses for the required flow rate) all derive directly from the fundamental relationships established here.

### Design Considerations

- **Duty point matching**: hydraulic components should be selected to operate efficiently at the application's actual typical operating point (pressure and flow combination), not merely sized to meet peak requirements, since operating far from a component's efficient design point (e.g., heavily throttling flow to achieve a required low speed) wastes energy as heat
- **Safety margin on pressure ratings**: all components should be rated for expected system pressure including transient pressure spikes, with appropriate margin, since operating near or exceeding component pressure ratings risks catastrophic failure
- **Conductor sizing for velocity limits**: hose and pipe sizing is typically selected to keep fluid velocity within recommended limits (commonly cited guidance suggests different velocity ranges for suction, pressure, and return lines) to limit pressure drop losses and avoid cavitation risk on the suction side [Inference: specific recommended velocity limits vary by industry reference and application context, so detailed conductor sizing should reference established hydraulic engineering design guidelines or the specific component manufacturer's recommendations.]
- **Efficiency stacking in multi-component circuits**: since overall system efficiency is the product of the efficiencies of every component in the power transmission path (pump, valves, conductors, actuator), circuits with many valves or long conductor runs can accumulate significant total losses even if each individual component is reasonably efficient, an important consideration in complex multi-actuator circuit design

**Next Steps**

- Hydraulic Pump Types (Gear, Vane, Piston)
- Hydraulic Cylinder Types and Construction
- Hydraulic Motor Design and Applications
- Hydraulic System Architecture
- Cavitation in Hydraulic Systems
- Servo-Hydraulic Systems and Closed-Loop Control