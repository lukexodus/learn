## Single-Phase vs Three-Phase Motors


### Overview

Single-phase and three-phase AC motors both derive torque from stator-produced magnetic fields interacting with rotor currents, but they differ fundamentally in how that field is generated, in self-starting capability, and in performance characteristics. This comparison covers the underlying field-generation mechanisms, starting technique variants for single-phase machines, and the practical trade-offs governing selection between the two classes in actuation systems.

### Fundamental Field-Generation Difference

As derived under Rotating Magnetic Field Fundamentals, a single winding excited by a single-phase AC current produces a **pulsating field** — mathematically decomposable into two counter-rotating fields of equal magnitude, one forward and one backward. At standstill these two components produce equal and opposite torque contributions that cancel exactly, meaning a single-phase induction motor develops **zero net starting torque** from its main winding alone.

A three-phase winding, with three windings spatially displaced 120° and excited by currents temporally displaced 120°, produces a single traveling wave of constant amplitude and direction (the RMF), with no canceling backward component. Three-phase induction motors are therefore inherently self-starting, needing no auxiliary starting mechanism.

$$F_{1\phi}(\theta,t) = \frac{F_m}{2}\cos(\theta-\omega t) + \frac{F_m}{2}\cos(\theta+\omega t) \quad \text{(net torque = 0 at standstill)}$$



$$F_{3\phi}(\theta,t) = \frac{3}{2}F_m\cos(\theta-\omega t) \quad \text{(single rotating wave, self-starting)}$$

### Single-Phase Motor Starting Techniques

Because the main winding alone cannot start the rotor, single-phase induction motors require an auxiliary mechanism to create an initial rotating (or at least asymmetric, elliptical) field to break the standstill torque symmetry. Once the rotor gains speed in some direction, the main winding's forward-rotating field component alone (relative to the now-moving rotor) is sufficient to sustain rotation and accelerate the motor to running speed.

#### Split-Phase Motor

- A secondary (start) winding, spatially displaced ~90 electrical degrees from the main winding, is added with a higher resistance-to-reactance ratio than the main winding, causing its current to lead the main winding current in phase.
- This phase difference between the two winding currents produces an approximately elliptical rotating field sufficient for starting torque.
- A centrifugal switch (or electronic equivalent) disconnects the start winding once the rotor reaches roughly 70–80% of synchronous speed, since the start winding is not rated for continuous duty.
- Moderate starting torque; common in low-cost applications such as fans and light pumps.

#### Capacitor-Start Motor

- Similar to split-phase, but a starting capacitor is connected in series with the start winding, producing a larger phase shift (closer to the ideal 90°) between main and start winding currents.
- Produces substantially higher starting torque than plain split-phase designs.
- The starting capacitor and start winding are switched out (via centrifugal switch) after startup, identical in principle to split-phase disconnection.
- Common in compressors, higher-torque pumps, and small machine tools requiring high starting torque under single-phase supply.

#### Capacitor-Start, Capacitor-Run Motor

- Retains a run capacitor permanently in the auxiliary winding circuit after starting (sometimes with a second, larger starting capacitor switched out after start), improving running power factor, efficiency, and torque smoothness compared to designs that fully disconnect the auxiliary winding.
- More expensive due to two capacitors (or a single high-quality dual-rated capacitor) but offers superior overall performance across starting and running conditions.

#### Shaded-Pole Motor

- No separate winding or capacitor; instead, a copper shading ring encircles a portion of each stator pole face.
- The shading ring delays flux buildup in the shaded portion of the pole relative to the unshaded portion, creating an effective sweeping/rotating field component sufficient for low starting torque.
- Extremely simple, rugged, and inexpensive, but low efficiency and low starting torque — used in small fans, small appliance motors, and other light-duty applications where cost dominates over performance.

#### Permanent Split-Capacitor (PSC) Motor

- A single capacitor remains permanently connected to the auxiliary winding for both starting and running (no centrifugal switch).
- Simpler and more reliable (no switch to fail) than capacitor-start designs, but the capacitor value is a compromise between starting and running performance, so starting torque is generally lower than dedicated capacitor-start designs.
- Widely used in HVAC blower and condenser fan motors valuing reliability and quiet, smooth running over maximum starting torque.

### Comparative Diagram: Starting Torque Mechanisms

```mermaid
flowchart TD
    A[Single-Phase Supply] --> B[Main Winding Only]
    B --> C[Pulsating Field<br/>Zero Net Starting Torque]
    A --> D[Main + Auxiliary Winding Path]
    D --> E[Split-Phase:<br/>Resistive Phase Shift]
    D --> F[Capacitor-Start:<br/>Capacitive Phase Shift]
    D --> G[Shaded-Pole:<br/>Shading Ring Flux Delay]
    E --> H[Elliptical/Rotating Field<br/>Starting Torque Produced]
    F --> H
    G --> H
    H --> I[Rotor Accelerates]
    I --> J[Auxiliary Path Disconnected<br/>or Retained per Design]
```

### Performance Comparison Table

| Characteristic | Single-Phase Motor | Three-Phase Motor |
| --- | --- | --- |
| Self-starting | No (requires auxiliary mechanism) | Yes (inherent from RMF) |
| Starting torque | Low to moderate (design-dependent) | High, smooth, and consistent |
| Torque ripple | Present due to pulsating-field components even post-start | Minimal, due to constant-amplitude RMF |
| Efficiency | Lower, generally | Higher, generally |
| Power density (per unit frame size) | Lower | Higher |
| Typical power range | Fractional to a few kW | Fractional kW to multi-MW |
| Supply infrastructure | Standard residential/light-commercial single-phase | Requires three-phase distribution (industrial/commercial) |
| Auxiliary components | Start/run capacitors, centrifugal switches, shading rings | None required for starting |
| Typical applications | Household appliances, small fans, small pumps, residential HVAC | Industrial drives, pumps, compressors, conveyors, machine tools, EV traction |

### Vibration and Torque Ripple in Running Operation

**Key Points**

- Even after a single-phase motor reaches running speed, the backward-rotating field component (though weak relative to the forward component due to the rotor's own induced counter-currents) is not entirely eliminated, contributing to a torque pulsation at twice line frequency superimposed on the average torque.
- Three-phase motors, by contrast, maintain a constant-amplitude RMF throughout operation (ideally), producing smoother torque with substantially lower ripple, all else equal.
- This ripple difference is one reason three-phase motors are strongly preferred wherever available for precision or continuous-duty industrial actuation.

### Three-Phase to Single-Phase Supply Considerations

In facilities with only single-phase utility service but a need for three-phase motor loads (e.g., specific industrial equipment), phase conversion techniques are used:

- **Rotary phase converters**: an idle three-phase motor (or generator) spun by single-phase power, generating a synthesized third phase.
- **Static phase converters**: capacitor-based circuits providing a phase-shifted third leg primarily for starting, with reduced-capacity running performance.
- **Variable Frequency Drives (VFDs) with single-phase input**: many modern VFDs accept single-phase input and internally generate a clean three-phase output waveform for the motor, often the most efficient and highest-performance conversion method available.

### Selection Guidance for Actuation System Design

**Key Points**

- Choose **three-phase** wherever three-phase supply infrastructure is available and load size or duty cycle justifies it: superior efficiency, smoother torque, higher power density, and simpler self-starting.
- Choose **single-phase** primarily where only single-phase supply exists (residential/light-commercial) and load power requirements are modest (fractional to a few kW).
- Among single-phase starting variants, prioritize **capacitor-start** or **capacitor-start/capacitor-run** for high-starting-torque loads (compressors, some pumps), **PSC** for reliability-critical continuous-running fan/blower loads, and **shaded-pole** only for the lowest-cost, lowest-torque applications.

**Related Topics**

- Rotating Magnetic Field Fundamentals
- Induction Motor Construction and Operation
- Synchronous Motor Construction and Operation
- Capacitor Sizing for Motor Starting and Running Circuits
- Variable Frequency Drives for Phase Conversion
- Motor Torque Ripple and Vibration Analysis