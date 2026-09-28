## Work, Energy, and Power Calculations


### Overview

Work, energy, and power form the second major analytical framework (alongside Newton's force-based approach) for analyzing actuation systems, providing scalar (rather than vector) quantities that are often more convenient for sizing actuators, budgeting system energy consumption, and evaluating overall performance. This framework is built on the principle of energy conservation, which underlies calculations ranging from simple lifting tasks to complex multi-stage transmission systems.

### Work

**Work** is the energy transferred to or from a body via a force acting through a displacement, measured in joules (J). For a constant force acting along the direction of motion:

$$W = F \times d$$

More generally, for a force that varies along the path or acts at an angle to displacement:

$$W = \int \vec{F} \cdot d\vec{x} = \int F \cos\theta \, dx$$

where $\theta$ is the angle between the force vector and the displacement direction. The rotational analog, relevant for actuator shafts, is:

$$W = \int T \, d\theta$$

which reduces to $W = T \times \theta$ for constant torque over an angular displacement $\theta$ (in radians).

### Energy Forms Relevant to Actuation Systems

- **Kinetic energy (translational)**: $KE = \frac{1}{2}mv^2$, the energy of a moving mass.
- **Kinetic energy (rotational)**: $KE_{rot} = \frac{1}{2}I\omega^2$, the energy of a rotating body with moment of inertia $I$.
- **Gravitational potential energy**: $PE_{grav} = mgh$, the energy stored due to elevation $h$ above a reference, directly relevant to lifting/hoisting actuator applications.
- **Elastic potential energy**: $PE_{elastic} = \frac{1}{2}kx^2$, the energy stored in a linear spring with stiffness $k$ compressed/extended by $x$; for a torsional spring, $PE_{elastic} = \frac{1}{2}k_\theta\theta^2$.
- **Fluid pressure energy**: relevant in hydraulic and pneumatic systems, where energy is stored/transferred via pressurized fluid, $E = P \times V$ for an incompressible approximation, with pneumatic systems requiring the more complex thermodynamic treatment of compressible gas energy.

### The Work-Energy Theorem

The **work-energy theorem** states that the net work done on a body equals its change in kinetic energy:

$$W_{net} = \Delta KE = KE_{final} - KE_{initial}$$

This theorem provides a powerful shortcut for actuator sizing problems: rather than integrating force/torque over time via Newton's second law, the total work an actuator must perform to accelerate a load from one velocity to another can be computed directly from the kinetic energy difference, without needing to know the detailed time-history of force or acceleration.

```mermaid
flowchart LR
    A["Initial KE<br/>(1/2)mv1^2"] -->|"Net Work W = F*d"| B["Final KE<br/>(1/2)mv2^2"]
    B --> C["W_net = KE_final - KE_initial"]
```

### Conservation of Energy

For an idealized (lossless) system, total mechanical energy is conserved — energy converts between kinetic, potential, and work-input forms without loss:

$$KE_1 + PE_1 + W_{input} = KE_2 + PE_2 + W_{output}$$

Real actuation systems always include dissipative losses (friction, resistive heating, throttling), requiring an extended energy balance:

$$E_{input} = E_{useful\ output} + E_{losses}$$

directly connecting this framework to efficiency and power flow analysis, where efficiency $\eta = E_{output}/E_{input}$ quantifies the fraction of input energy converted to useful work.

### Power as the Time Rate of Energy Transfer

**Power** is the rate at which work is done or energy is transferred, measured in watts (W):

$$P = \frac{dW}{dt}$$

For constant force/torque and velocity, this simplifies to the familiar relations:

$$P = Fv \quad \text{(linear)} \qquad P = T\omega \quad \text{(rotary)}$$

Average power over a time interval, useful for duty-cycle and energy-consumption calculations, is:

$$P_{avg} = \frac{W_{total}}{\Delta t} = \frac{\Delta E}{\Delta t}$$

### Energy-Based Actuator Sizing Approach

An energy-based sizing approach is often used as a first-pass check before detailed torque-time profile analysis, particularly for cyclic or repetitive motion applications:

1. Calculate total energy required per cycle (kinetic energy change, potential energy change, and energy dissipated to friction/losses).
2. Divide by cycle time to obtain required average power.
3. Compare against actuator continuous power rating, applying a safety margin for peak-to-average power ratio.
4. Cross-check with a detailed torque/force-time profile analysis (via Newton's second law) to verify peak torque/force does not exceed actuator limits even if average power is acceptable.

[Inference] This two-pass approach (energy/power first, then detailed force/torque profile) is common engineering practice for early-stage actuator selection, though final sizing typically requires the more detailed dynamic analysis since energy methods alone do not reveal peak instantaneous torque requirements, which often govern actuator selection more than average power.

### System-Level Framing

**Key Points**

- Work and energy are scalar quantities, making them more straightforward to sum and budget across a multi-stage system than the vector force/torque quantities used in Newton's-law-based analysis.
- The work-energy theorem allows actuator work requirements to be computed directly from initial and final kinetic energy states, bypassing the need for detailed force-time integration in many practical sizing calculations.
- Real systems always exhibit energy losses to friction, resistance, and other dissipative mechanisms; the energy balance $E_{input} = E_{output} + E_{losses}$ is the energy-domain restatement of the multiplicative efficiency-chain concept used in power flow analysis.
- Average power calculations (energy per cycle divided by cycle time) provide a useful first-pass actuator sizing check but do not by themselves reveal peak torque/force requirements, which typically require separate dynamic analysis.
- Energy stored in potential form (gravitational or elastic) can be recovered as usable work during appropriate portions of a motion cycle (e.g., a descending load doing work on a generator), a principle underlying regenerative actuation system designs.

### Illustrative Example

A hoist must lift a 50 kg mass 2 m vertically in 4 seconds, starting and ending at rest, with 15% total energy lost to friction and transmission inefficiency.

Gravitational potential energy required:

$$PE = mgh = 50 \times 9.81 \times 2 = 981\ \text{J}$$

Since the load starts and ends at rest, net kinetic energy change is zero, so total useful work equals the potential energy gained. Accounting for the 15% loss, total input energy required is:

$$E_{input} = \frac{PE}{\eta} = \frac{981}{0.85} \approx 1154\ \text{J}$$

Average power required over the 4-second lift:

$$P_{avg} = \frac{E_{input}}{t} = \frac{1154}{4} \approx 288.5\ \text{W}$$

[Inference] This average power figure would typically be used as a preliminary actuator sizing check; because the hoist must also accelerate and decelerate the mass within the 4-second window (rather than moving at constant velocity throughout), the instantaneous peak power demand during the acceleration phase would exceed this 288.5 W average, requiring the separate torque-time profile analysis described above to confirm the actuator's peak power/torque capability is adequate.

**Related Topics**

- Work-Energy Theorem Applications in Actuator Sizing
- Efficiency and Power Flow Analysis
- Regenerative Actuation and Energy Recovery
- Potential Energy Storage in Hoisting and Lifting Systems
- Elastic Energy Storage in Springs and Compliant Mechanisms
- Duty Cycle-Based Average Power Calculations
- Peak vs. Average Power in Actuator Selection