## Efficiency and Power Flow Analysis


### Overview

Efficiency and power flow analysis is the systematic accounting of power as it moves from an energy source through an actuator and transmission to a load, tracking where losses occur and how they compound across stages. This analysis is essential for actuator sizing, thermal management, energy budgeting, and identifying the dominant loss mechanisms in a given system.

### Definition of Efficiency

Efficiency ($\eta$) at any stage is defined as the ratio of useful output power to input power:

$$\eta = \frac{P_{out}}{P_{in}}$$

always satisfying $0 < \eta < 1$ for real systems, with the remainder of input power ($P_{in} - P_{out}$) dissipated, typically as heat, though also as noise, vibration, or fluid leakage depending on the domain.

### Cumulative (System-Level) Efficiency

When power flows through multiple stages in series — source, drive electronics/valves, actuator, transmission — the overall system efficiency is the product of each stage's individual efficiency:

$$\eta_{system} = \eta_1 \times \eta_2 \times \eta_3 \times \cdots \times \eta_n$$

This multiplicative compounding means that even moderately efficient individual stages (e.g., 90% each) can yield a substantially lower overall system efficiency when chained together. For four stages each at 90%:

$$\eta_{system} = 0.9^4 \approx 0.656$$

```mermaid
flowchart LR
    A["Source<br/>100 W"] -->|eta1=0.95| B["Drive Electronics<br/>95 W"]
    B -->|eta2=0.90| C["Actuator<br/>85.5 W"]
    C -->|eta3=0.92| D["Transmission<br/>78.7 W"]
    D -->|eta4=0.85| E["Load<br/>~66.9 W delivered"]
```

### Loss Mechanisms by Domain

**Electrical domain losses:**

- **Resistive (copper) losses**: $P_{loss} = I^2 R$ in motor windings and wiring, scaling with the square of current.
- **Core losses**: hysteresis and eddy-current losses in magnetic materials, increasing with frequency and flux density.
- **Switching losses**: in power electronics (motor drives, inverters), from transistor switching transitions.
- **Friction and windage losses**: bearing friction and aerodynamic drag in rotating machinery.

**Hydraulic domain losses:**

- **Volumetric losses**: internal leakage past seals and clearances, reducing effective flow delivered to the actuator.
- **Mechanical/friction losses**: friction in pump/motor internals and cylinder seals.
- **Pressure (throttling) losses**: pressure drop across valves, fittings, and hose/pipe runs due to flow restriction, particularly significant in proportional and servo valve metering.

**Pneumatic domain losses:**

- **Compressibility losses**: energy lost as compressed air expands and does work, inherently less efficient than incompressible hydraulic transmission for equivalent force delivery.
- **Throttling losses**: pressure drop across valves and restrictions, similar in nature to hydraulic throttling losses.
- **Leakage losses**: air leakage at fittings, seals, and connections, a common and often underestimated source of system-wide inefficiency.

**Mechanical transmission losses:**

- **Gear mesh friction**: sliding/rolling friction between gear teeth, varying significantly by gear type (helical and spur gears are relatively efficient; worm gears exhibit high friction due to sliding contact).
- **Bearing friction**: rolling or sliding friction in shaft support bearings.
- **Belt/chain losses**: friction and slip in belt-pulley or chain-sprocket engagement, plus bending losses as belts flex around pulleys.
- **Windage and churning losses**: aerodynamic drag and lubricant churning in high-speed gearboxes.

### Typical Efficiency Ranges by Transmission Type

[Inference] The following ranges represent commonly cited general engineering guidance rather than fixed universal constants; actual efficiency for any specific component depends on load, speed, lubrication, manufacturing quality, and operating temperature.

- Spur/helical gear stage: approximately 96–99% per stage
- Planetary gear stage: approximately 95–98% per stage
- Worm gear stage: approximately 50–90%, strongly dependent on lead angle (low lead angles favor self-locking but reduce efficiency)
- Timing/synchronous belt drive: approximately 95–98%
- V-belt drive: approximately 90–95%
- Chain drive: approximately 95–98%
- Ball screw: approximately 85–95%
- Lead screw (Acme thread): approximately 20–50%, depending heavily on lead angle and friction coefficient
- Hydraulic pump/motor (piston type): approximately 85–95% (combined volumetric and mechanical efficiency)
- Pneumatic cylinder circuit (end-to-end including compressor): often well below 30% overall system efficiency, due to compression heat losses and compressibility effects, though the cylinder itself may be locally efficient

### Power Flow Diagram (Sankey-Style Analysis)

Power flow analysis is often visualized using Sankey-style diagrams, where the width of each flow path represents power magnitude, making loss locations and magnitudes visually apparent. Constructing such an analysis involves:

1. Defining system boundaries and identifying each discrete stage (source, conditioning, actuator, transmission, load).
2. Measuring or calculating input power at the system boundary.
3. Applying each stage's efficiency (from datasheets, testing, or engineering estimates) sequentially.
4. Identifying the largest single loss contributor, which typically dominates opportunities for efficiency improvement.

### Efficiency Under Partial Load and Variable Speed

Component efficiency is rarely constant across the full operating range — most actuators and transmission elements exhibit a peak efficiency point at a specific load and speed combination, with efficiency dropping off at very light loads (fixed losses like friction and core losses dominate a small useful output) and sometimes at very heavy loads (increased resistive/thermal losses). [Inference] This behavior generally applies across electric motors, pumps, and gearboxes, though the exact shape of the efficiency curve is component-specific and should be verified against manufacturer data for precise system design.

### System-Level Framing

**Key Points**

- Overall system efficiency is the product, not the sum or average, of individual stage efficiencies, meaning multi-stage systems compound losses multiplicatively.
- The dominant loss mechanism differs by energy domain: resistive/core losses in electrical systems, throttling/leakage in fluid power systems, and friction/mesh losses in mechanical transmissions.
- Worm gears and lead screws are notable exceptions to the general rule of high mechanical transmission efficiency, often selected despite lower efficiency because of their self-locking property.
- Pneumatic systems, while efficient-seeming at the point of use, often have very low overall (source-to-load) efficiency once compression losses are included, making them a poor choice for continuous high-power applications despite low component cost.
- Efficiency is generally not constant across an operating range; system-level efficiency analysis should account for the actual duty cycle and operating points, not just a single rated efficiency figure.

### Illustrative Example

A robotic joint uses a BLDC motor (electrical-to-mechanical efficiency 88%) driving a planetary gearbox (efficiency 94%) which drives the joint load. Given 100 W of electrical input power:

$$P_{motor\_output} = 100 \times 0.88 = 88\ \text{W}$$



$$P_{load} = 88 \times 0.94 = 82.7\ \text{W}$$



$$\eta_{system} = 0.88 \times 0.94 \approx 0.827 \ (82.7\%)$$

The remaining 17.3 W (17.3%) is dissipated as heat, primarily in the motor windings and gear mesh, information relevant for thermal management and continuous-duty rating decisions. If a worm gear stage (efficiency 65%) were substituted for the planetary gearbox to gain self-locking behavior, system efficiency would drop to approximately $0.88 \times 0.65 \approx 0.572$ (57.2%), illustrating the efficiency cost of that design tradeoff.

**Related Topics**

- Thermal Management and Continuous Duty Rating
- Gear Mesh Efficiency by Gear Type
- Hydraulic System Losses: Volumetric vs. Mechanical Efficiency
- Sankey Diagrams for Power Flow Visualization
- Self-Locking Mechanisms vs. Transmission Efficiency Tradeoffs
- Partial-Load and Variable-Speed Efficiency Curves
- Energy Regeneration and Recovery in Actuation Systems