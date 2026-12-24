## Series, Shunt, and Compound Wound Motors


### Overview

Series, shunt, and compound wound motors are wound-field DC motor configurations that use electromagnetic field windings, rather than permanent magnets, to establish the stator magnetic field. Distinguished by how the field winding is electrically connected relative to the armature winding, each configuration produces a characteristically different torque-speed relationship, making the choice of winding configuration a significant actuator-selection decision distinct from the permanent magnet DC motor architecture, particularly in higher-power industrial applications where wound-field construction remains common.

### Wound-Field Motor Fundamentals

Unlike permanent magnet DC motors, wound-field motors generate their stator magnetic field electromagnetically, using a field winding carrying current $I_f$ to produce flux $\Phi$ proportional to that current (in the unsaturated region of the magnetic core):

$$\Phi \propto I_f$$

Motor torque and back-EMF, rather than depending on a fixed magnet-derived constant as in PMDC motors, become functions of this variable field flux:

$$T = K \Phi I_a \qquad V_{emf} = K \Phi \omega$$

where $I_a$ is armature current and $K$ is a design constant incorporating winding and geometric factors. Because $\Phi$ itself depends on field current, and the electrical connection between field and armature windings varies by configuration, each wound-field motor type produces a distinctly different overall torque-speed behavior.

```mermaid
flowchart TD
    A[Wound-Field DC Motors] --> B[Series Wound]
    A --> C[Shunt Wound]
    A --> D[Compound Wound]
    D --> D1[Cumulative Compound]
    D --> D2[Differential Compound]
```

### Series Wound Motors

In a **series wound motor**, the field winding is connected in series with the armature winding, meaning field current and armature current are identical ($I_f = I_a = I$). Since flux is proportional to this shared current, and torque is proportional to the product of flux and armature current, series motor torque becomes approximately proportional to the square of current (in the unsaturated magnetic region):

$$T \propto \Phi \times I_a \propto I \times I = I^2$$

This relationship gives series motors an exceptionally high starting torque characteristic — since starting current is high (limited primarily by low armature resistance at zero back-EMF), starting torque is disproportionately high compared to running torque. However, series motor speed is inversely related to current/torque, and critically, a series motor operating with little or no mechanical load draws very little current, producing very little flux, which can allow speed to rise to dangerously high, potentially destructive levels — a phenomenon known as **series motor runaway**, making series motors generally unsuitable for applications where the mechanical load could be unexpectedly disconnected (such as via a broken coupling or belt failure).

Series wound motors are historically favored for applications requiring very high starting torque under heavy initial load, such as traction motors (electric trains, cranes, and hoists), where the characteristic torque-speed curve (high torque at low speed, dropping off sharply as speed increases) closely matches the demands of accelerating a heavy load from rest.

### Shunt Wound Motors

In a **shunt wound motor**, the field winding is connected in parallel (shunt) with the armature winding across the supply voltage, meaning field current is largely independent of armature (load) current and remains approximately constant across the motor's operating range (assuming constant supply voltage). Since flux $\Phi$ remains approximately constant, shunt motor torque becomes approximately proportional to armature current alone:

$$T \propto \Phi \times I_a \approx \text{constant} \times I_a$$

This produces a torque-speed characteristic that closely resembles the linear relationship of a permanent magnet DC motor (since constant flux plays an analogous role to the PMDC motor's fixed magnet field), with speed dropping only modestly as load torque increases — a characteristic often described as good **speed regulation**. Unlike series motors, shunt motors do not exhibit runaway behavior at no load, since field flux (and thus back-EMF generation capability) remains present even without armature current, naturally limiting no-load speed to a safe, bounded value.

Shunt wound motors are well-suited to applications requiring relatively constant speed across varying load conditions, such as machine tool drives, fans, and blowers, where speed stability rather than extreme starting torque is the primary requirement.

### Compound Wound Motors

**Compound wound motors** combine both series and shunt field windings on the same magnetic poles, aiming to blend the high starting torque characteristic of series motors with the stable speed regulation characteristic of shunt motors. Two sub-configurations exist based on how the series and shunt field contributions interact:

- **Cumulative compound**: the series and shunt field windings are connected such that their magnetic fields add together, reinforcing flux under load and producing higher starting torque than a pure shunt motor while retaining better speed regulation and inherent runaway protection (from the shunt field component) than a pure series motor.
- **Differential compound**: the series and shunt field windings oppose each other, with the series component reducing flux as load increases; this configuration produces a tendency toward increasing speed under load, a characteristic occasionally exploited in specialized applications but generally less common and requiring careful stability analysis due to its potential for undesirable speed behavior under certain load transients.

```mermaid
flowchart LR
    A["Series Field Winding"] -->|"Cumulative: Fields Add"| C[Combined Flux]
    B["Shunt Field Winding"] -->|"Cumulative: Fields Add"| C
    A -->|"Differential: Fields Oppose"| D[Reduced Net Flux Under Load]
    B -->|"Differential: Fields Oppose"| D
```

Cumulative compound motors are widely used in applications requiring both a reasonably high starting torque and reasonably stable running speed, such as elevators, punch presses, and rolling mill drives, where the combined characteristic offers a practical middle ground between the pure series and pure shunt extremes.

### Comparative Torque-Speed Behavior

```mermaid
flowchart TD
    A["Torque-Speed Comparison<br/>(svg_diagram)"] --> B["Series: Steep Curve<br/>Very High Starting Torque<br/>Runaway Risk at No Load"]
    A --> C["Shunt: Nearly Flat Curve<br/>Good Speed Regulation<br/>Bounded No-Load Speed"]
    A --> D["Cumulative Compound:<br/>Intermediate Curve<br/>Balanced Characteristic"]
```

### Speed Control Methods for Wound-Field Motors

Wound-field motors offer speed control approaches not directly available in PMDC motors, since the field and armature circuits can be controlled independently:

- **Armature voltage control**: similar to PMDC voltage control, reducing armature voltage reduces speed at a given load torque (primarily applicable to shunt and compound configurations where field current is not tied to armature current).
- **Field weakening**: reducing shunt field current (and thus flux) increases no-load speed above the base speed achievable at rated field current, since $\omega_{no-load} = V/(K\Phi)$ increases as $\Phi$ decreases — commonly used to extend a shunt or compound motor's speed range above base speed at the cost of reduced available torque at the higher speed (since torque capability decreases with reduced flux for a given armature current limit).
- **Series resistance control**: historically used (particularly for series motors) by inserting variable resistance in series with the armature or field circuit to reduce effective voltage/current, though this approach dissipates significant power as heat and has been largely superseded by more efficient power-electronic drive methods in modern designs.

### System-Level Framing

**Key Points**

- Series, shunt, and compound wound motor configurations are distinguished by the electrical connection between field and armature windings, and this connection directly determines each configuration's characteristic torque-speed relationship.
- Series motors provide the highest starting torque of the three configurations but carry an inherent runaway risk at no load, making them unsuitable for applications where load disconnection is a credible failure mode without additional protective measures.
- Shunt motors provide good speed regulation and inherently bounded no-load speed due to their approximately constant field flux, making them well-suited to constant-speed applications, though at the cost of lower starting torque compared to series or compound configurations.
- Cumulative compound motors blend series and shunt characteristics, offering a practical balance of elevated starting torque and reasonable speed regulation, while differential compound motors (less common) can produce a rising-speed-under-load characteristic requiring careful application-specific stability consideration.
- Field weakening provides an additional speed-control degree of freedom unique to wound-field motors (particularly shunt and compound types), allowing operation above base speed at reduced torque capability — a capability not directly available in fixed-flux permanent magnet DC motors.

### Illustrative Example

A cumulative compound motor is being considered for an elevator drive application requiring high starting torque to initiate lift from rest with a full passenger load, combined with reasonably stable running speed once the car reaches operating velocity.

A pure shunt motor is evaluated first but found to provide insufficient starting torque margin for reliably initiating motion under full load without excessive starting current draw. A pure series motor is evaluated next and found to provide ample starting torque, but the risk of runaway speed under a potential no-load or reduced-load condition (such as a nearly empty car making a return trip) is judged unacceptable for a safety-critical passenger-carrying application without extensive additional protective control system complexity.

A cumulative compound motor is selected as the practical middle ground: the series field component provides elevated starting torque to reliably initiate motion under heavy load, while the shunt field component ensures flux (and thus back-EMF generation) remains present even under light or no load, bounding no-load speed to a safe value and eliminating the runaway risk associated with a pure series design. [Inference] This selection rationale reflects general historical engineering practice for compound-wound motor applications in hoisting and elevator service; specific modern elevator drive system design increasingly uses AC induction or permanent magnet synchronous motor technology with variable-frequency drives rather than DC compound motors, though the underlying torque-speed tradeoff logic illustrated here remains conceptually applicable.

**Related Topics**

- Series Motor Runaway Protection and Application Limits
- Field Weakening for Extended Speed Range Operation
- Shunt Motor Speed Regulation Characteristics
- Cumulative vs. Differential Compound Motor Behavior
- Permanent Magnet DC Motors as a Fixed-Flux Comparison
- Traction Motor Applications and Torque-Speed Matching
- DC Motor Speed Control: Armature Voltage vs. Field Control