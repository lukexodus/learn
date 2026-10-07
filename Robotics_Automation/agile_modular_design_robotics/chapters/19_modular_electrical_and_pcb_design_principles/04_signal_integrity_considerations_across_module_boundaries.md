## Signal Integrity Considerations Across Module Boundaries

### Overview

In modular robotic systems, signal integrity (SI) refers to the ability of an electrical signal to maintain its intended amplitude, timing, and waveform shape as it travels from a driver on one module, across a connector or cable interface, to a receiver on another module. Module boundaries are the most SI-hostile points in a robotic electrical architecture because they introduce impedance discontinuities, uncontrolled ground paths, and mechanical connectors that a continuous PCB trace would not have. Poor SI at these boundaries manifests as reflections, ringing, crosstalk, ground bounce, and EMI, which in robotics can cause anything from intermittent sensor glitches to actuator command corruption.

### Why Module Boundaries Are High-Risk

**Key Points**

- A trace routed entirely within one PCB has a continuous, designed-for characteristic impedance ($Z_0$). The moment a signal crosses a connector, ribbon cable, or inter-module harness, that controlled impedance is interrupted.
- Connectors introduce parasitic inductance (pin/socket contact geometry) and parasitic capacitance (pin-to-pin, pin-to-shell), both of which cause impedance mismatches at high frequencies or fast edge rates.
- Return current paths are often discontinuous across boundaries — if a signal's reference plane changes or is broken at the connector, return current is forced to take a longer, higher-inductance path, which increases loop area and radiated/susceptible noise.
- Mechanical joints (board-to-board headers, wire-to-board connectors, sliding or rotating joints in articulated robots) add contact resistance variability and are subject to vibration-induced intermittent connections, which SI-wise appear as transient impedance spikes.

### Core Mechanisms of Signal Degradation

#### Reflections from Impedance Discontinuity

When a signal encounters a change in characteristic impedance $Z_0 \rightarrow Z_1$, part of the wave reflects back toward the source. The reflection coefficient is:

$$\Gamma = \frac{Z_1 - Z_0}{Z_1 + Z_0}$$

For a connector with parasitic series inductance $L_p$ and edge rate $t_r$, the effective impedance bump can be approximated for estimation purposes as:

$$Z_{bump} \approx \frac{L_p}{t_r}$$

A connector with 2 nH of series inductance driven by a signal with a 1 ns rise time introduces roughly a 2 Ω discontinuity — small individually, but cumulative across multiple pins, vias, and stubs it becomes significant for high-speed buses (SPI above ~20 MHz, USB, Ethernet, CSI/DSI camera links).

#### Ground Bounce and Return Path Discontinuity

**[Inference]** In multi-module robots where each module has its own local ground plane connected only through a thin harness wire or a single connector pin, the shared ground inductance $L_{gnd}$ causes voltage differences between "ground" at module A and "ground" at module B whenever return current $di/dt$ flows:

$$V_{bounce} = L_{gnd} \frac{di}{dt}$$

This is a genuine risk pattern in robotics wiring harnesses rather than a certainty in every design — its severity depends heavily on harness length, current transients (e.g., motor driver switching), and how many signal returns share that single ground conductor.

#### Crosstalk Across Multi-Conductor Cables

When multiple signals share a ribbon cable or multi-pin connector without adequate ground interleaving, capacitive and inductive coupling between adjacent conductors causes crosstalk. Near-end crosstalk (NEXT) and far-end crosstalk (FEXT) both scale with parallel run length and inversely with spacing between aggressor and victim conductors.

### Design Techniques for Robust Module Interfaces

#### 1. Controlled Impedance Continuity

- Match the characteristic impedance of the inter-module cable/connector to the PCB trace impedance on both sides (commonly 50 Ω single-ended or 90–100 Ω differential).
- Use differential signaling (e.g., RS-485, LVDS, CAN FD) for any inter-module link exceeding a few centimeters, since differential pairs reject common-mode noise picked up across the boundary far better than single-ended signals.
- Keep connector pinouts symmetric for differential pairs — adjacent pins on the same connector row, not split across rows, to minimize skew.

#### 2. Ground Reference Strategy

**Example**

A practical layout pattern for a 10-pin inter-module harness carrying 4 signals:

- Pin 1: GND
- Pin 2: Signal A+
- Pin 3: Signal A−
- Pin 4: GND
- Pin 5: Signal B (single-ended)
- Pin 6: GND
- Pin 7: Signal C (single-ended)
- Pin 8: GND
- Pin 9: +5V
- Pin 10: GND

This ground-signal-ground-signal pattern gives every signal a nearby, low-inductance return path and reduces loop area, which directly suppresses both ground bounce and crosstalk.

#### 3. Termination Strategies

| Technique | Use Case | Notes |
| --- | --- | --- |
| Series termination (source) | Point-to-point single-ended | Resistor near driver, value ≈ $Z_0$ − driver output impedance |
| Parallel termination (Thevenin/single) | Long buses, multi-drop | Consumes static current; common on CAN (120 Ω at each end) |
| Differential termination | LVDS, RS-485, CAN | Single resistor across the pair matching differential $Z_0$ |
| AC termination | Clock lines, infrequent switching | RC network avoids DC power loss |

#### 4. Connector and Cable Selection

- Prefer shielded, twisted-pair, or shielded ribbon cables for any signal crossing a joint with motors, motor drivers, or slip rings nearby, since these are strong EMI sources.
- For rotating or sliding joints (e.g., robot arm wrist, turret base), consider slip rings or flex cables rated for signal integrity at the required bandwidth — standard slip rings often have higher and less predictable contact resistance than solid connectors, so digital signal lines fed through slip rings may benefit from being converted to lower-frequency or differential encodings before the joint. **[Inference]** — the exact contact resistance and bounce behavior is highly dependent on the specific slip ring model and rotational speed, so this should be validated per component datasheet.

#### 5. Filtering and Protection at the Boundary

- Add series ferrite beads on power and occasionally on slower digital lines crossing module boundaries to suppress high-frequency common-mode noise without materially affecting the intended signal edge rates.
- Place ESD protection diodes (TVS arrays) at every connector pin that exits the enclosure or crosses to a mechanically separate module, since these interfaces are the most exposed to static discharge during assembly, maintenance, and operation.
- Decouple locally: each module should have its own bulk and high-frequency decoupling capacitors near its connector, rather than relying on power delivered cleanly from another module across a cable.

### Simulation and Verification Approaches

- **Time-Domain Reflectometry (TDR):** Used to measure impedance discontinuities along a cable/connector path empirically; a bench TDR can directly reveal where a harness deviates from the target impedance.
- **Eye Diagrams:** For serial links (e.g., Ethernet between a robot's compute module and sensor module), capturing an eye diagram at the receiver after the boundary crossing quantifies timing/amplitude margin loss caused by the interface.
- **SPICE / IBIS Modeling:** Connector and cable parasitics (from manufacturer S-parameter or IBIS models) can be included in a SPICE simulation of the driver-to-receiver path to predict ringing and reflection before hardware is built.

### Common Failure Patterns in Robotics Specifically

**Key Points**

- Motor driver switching noise coupling into nearby low-voltage sensor buses (I2C, SPI) that cross the same connector panel — commonly resolved by physically separating high-current and low-signal connectors and by using twisted/shielded pairs for the sensor bus.
- Long, unterminated single-ended buses (e.g., I2C) run across multiple modules in a chain — I2C is not designed for long inter-module runs; above roughly 0.5–1 m with standard bus capacitance, edge rates degrade and bit errors increase. Converting to I2C-to-differential bridges or switching the bus protocol (CAN, RS-485) is the standard mitigation.
- Loose or vibration-prone board-to-board connectors on articulated joints causing transient signal dropouts that appear intermittently and are difficult to reproduce on a bench — mitigated with connectors rated for vibration (locking headers, board-to-board with positive retention) and mechanical strain relief on cables.

### Illustration: Signal Path Impedance Discontinuity at a Module Boundary (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">Signal Path Across a Module Boundary (svg_diagram)</text>
<rect x="20" y="60" width="180" height="120" fill="none" stroke="black" stroke-width="2" />
<text x="110" y="55" text-anchor="middle" font-size="12">Module A (PCB)</text>
<line x1="40" y1="100" x2="180" y2="100" stroke="black" stroke-width="3" />
<text x="110" y="95" text-anchor="middle" font-size="10">Z0 = 50Ω trace</text>
<rect x="200" y="90" width="40" height="20" fill="lightgray" stroke="black" />
<text x="220" y="85" text-anchor="middle" font-size="10">Connector</text>
<line x1="240" y1="100" x2="380" y2="100" stroke="black" stroke-width="3" stroke-dasharray="6,3" />
<text x="310" y="95" text-anchor="middle" font-size="10">Cable (Z ≈ 60-70Ω)</text>
<rect x="380" y="90" width="40" height="20" fill="lightgray" stroke="black" />
<text x="400" y="85" text-anchor="middle" font-size="10">Connector</text>
<rect x="440" y="60" width="180" height="120" fill="none" stroke="black" stroke-width="2" />
<text x="530" y="55" text-anchor="middle" font-size="12">Module B (PCB)</text>
<line x1="420" y1="100" x2="600" y2="100" stroke="black" stroke-width="3" />
<text x="530" y="95" text-anchor="middle" font-size="10">Z0 = 50Ω trace</text>
<line x1="40" y1="140" x2="600" y2="140" stroke="gray" stroke-width="2" stroke-dasharray="2,2" />
<text x="320" y="155" text-anchor="middle" font-size="10" fill="gray">Return path (discontinuous ground reference)</text>
<path d="M 220 100 L 235 90 L 235 110 Z" fill="red" />
<text x="220" y="130" text-anchor="middle" font-size="9" fill="red">Reflection point</text>
<path d="M 400 100 L 415 90 L 415 110 Z" fill="red" />
<text x="400" y="130" text-anchor="middle" font-size="9" fill="red">Reflection point</text>
</svg>

### Illustration: Design Decision Flow for Boundary-Crossing Signals

```mermaid
flowchart TD
    A[Signal must cross module boundary] --> B{Edge rate / frequency high?}
    B -- Yes --> C{Run length > few cm?}
    B -- No --> D[Single-ended OK with GND-adjacent pin]
    C -- Yes --> E[Use differential signaling LVDS/RS-485/CAN]
    C -- No --> F[Single-ended with series termination]
    E --> G[Match cable/connector impedance to PCB trace]
    F --> G
    D --> G
    G --> H[Add GND pins adjacent to every signal pin]
    H --> I[Add ESD/TVS protection at connector]
    I --> J{Near motor drivers or high-current switching?}
    J -- Yes --> K[Add shielding, ferrite beads, physical separation]
    J -- No --> L[Standard decoupling at each module]
    K --> M[Verify with TDR / eye diagram]
    L --> M
```

### Practical Checklist

- [ ] Ground pin adjacent to every signal pin on inter-module connectors
- [ ] Differential signaling for links over ~10 cm or above a few MHz
- [ ] Impedance-matched cable/connector to PCB trace $Z_0$
- [ ] Series or parallel termination sized to driver/line impedance
- [ ] ESD/TVS protection on every externally-exposed pin
- [ ] Local decoupling capacitors at each module's connector entry
- [ ] Physical separation between power/motor harnesses and signal harnesses
- [ ] Vibration-rated, positive-retention connectors on articulated joints
- [ ] TDR or eye-diagram verification on prototype hardware before production

**Related Topics**

- Differential signaling standards (LVDS, RS-485, CAN FD) for inter-module communication
- PCB stackup and controlled impedance trace design
- EMI/EMC design practices for robotic enclosures
- Connector selection criteria for vibration and articulated-joint environments
- Power distribution and decoupling strategy across modular subsystems
- Grounding architectures: single-point vs. multi-point vs. hybrid grounding