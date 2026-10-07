## Motor Driver Electronics and H-Bridges


### Overview

Motor driver electronics form the power interface between an Autonomous Mobile Robot's (AMR's) control system (low-power logic signals) and its motors (high-current, variable-voltage/polarity requirements). This section covers the H-bridge topology fundamental to bidirectional DC motor control, PWM-based switching schemes, and the practical electronic design considerations for driving brushed DC and brushless DC (BLDC) motors reliably.

### H-Bridge Topology Fundamentals

**Key Points**

- An **H-bridge** is a circuit of four switching elements (historically bipolar transistors, now predominantly power **MOSFETs**) arranged in an "H" shape around a motor load, enabling both current magnitude control and **current direction reversal** — necessary for bidirectional motor rotation (forward/reverse) from a single unipolar power supply.
- The four switches are conventionally labeled by position: **high-side left**, **low-side left**, **high-side right**, **low-side right**, with the motor connected across the two midpoints.
- **Forward rotation**: high-side-left and low-side-right switches closed (current flows left-to-right through the motor); **Reverse rotation**: high-side-right and low-side-left closed (current flows right-to-left); **Coast/free-wheel**: all switches open; **Brake**: both low-side (or both high-side) switches closed, shorting the motor terminals together through the low-resistance switch path.
- A critical safety rule: **high-side and low-side switches on the same leg must never both be closed simultaneously** — doing so creates a direct short circuit across the supply rail ("shoot-through"), which can destroy the switching devices in microseconds; dedicated **dead-time** (a brief mandatory delay between turning one switch off and its complementary switch on) is universally implemented in practical H-bridge driver ICs and gate-drive logic to prevent this failure mode.

### H-Bridge Circuit Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">H-Bridge Topology (svg_diagram)</text>

<line x1="150" y1="60" x2="550" y2="60" stroke="#333" stroke-width="2" />
<text x="350" y="50" text-anchor="middle" font-size="12">V_supply (+)</text>
<line x1="150" y1="320" x2="550" y2="320" stroke="#333" stroke-width="2" />
<text x="350" y="340" text-anchor="middle" font-size="12">GND</text>

<rect x="140" y="90" width="40" height="30" fill="#1f6feb" />
<text x="160" y="110" text-anchor="middle" font-size="11" fill="#fff">HS-L</text>
<line x1="160" y1="60" x2="160" y2="90" stroke="#333" stroke-width="2" />
<rect x="140" y="260" width="40" height="30" fill="#1f6feb" />
<text x="160" y="280" text-anchor="middle" font-size="11" fill="#fff">LS-L</text>
<line x1="160" y1="290" x2="160" y2="320" stroke="#333" stroke-width="2" />
<line x1="160" y1="120" x2="160" y2="260" stroke="#333" stroke-width="2" />

<rect x="520" y="90" width="40" height="30" fill="#e05d44" />
<text x="540" y="110" text-anchor="middle" font-size="11" fill="#fff">HS-R</text>
<line x1="540" y1="60" x2="540" y2="90" stroke="#333" stroke-width="2" />
<rect x="520" y="260" width="40" height="30" fill="#e05d44" />
<text x="540" y="280" text-anchor="middle" font-size="11" fill="#fff">LS-R</text>
<line x1="540" y1="290" x2="540" y2="320" stroke="#333" stroke-width="2" />
<line x1="540" y1="120" x2="540" y2="260" stroke="#333" stroke-width="2" />

<circle cx="350" cy="190" r="35" fill="#eef2ff" stroke="#333" stroke-width="2" />
<text x="350" y="196" text-anchor="middle" font-size="13">M</text>
<line x1="160" y1="190" x2="315" y2="190" stroke="#333" stroke-width="2" />
<line x1="385" y1="190" x2="540" y2="190" stroke="#333" stroke-width="2" />

<text x="350" y="365" text-anchor="middle" font-size="11" fill="#555">Blue leg + red leg energized diagonally = current flow direction / rotation direction</text>

</svg>

### PWM Switching Schemes

**Key Points**

- **Unipolar (sign-magnitude) switching**: one leg is held in a fixed state determining rotation direction, while only the opposite leg's switches are PWM-modulated to control speed magnitude. Produces lower current ripple and reduced switching losses, but the motor experiences a genuine coast/free-wheel interval during each PWM off-time, which can introduce a control non-linearity (dead zone) near zero commanded speed as the motor transitions between forward and reverse regions.
- **Bipolar switching**: diagonal switch pairs are PWM-modulated together, with the effective average voltage (and thus direction) determined by duty cycle relative to 50% (above 50% duty cycle produces net forward voltage, below 50% produces net reverse voltage). Produces smoother, more linear speed-to-duty-cycle behavior through zero speed, and inherent dynamic braking during the "off" state of each switching cycle (since the motor is never fully disconnected), but at the cost of higher switching losses and higher current ripple compared to unipolar switching.
- The choice between these schemes involves a real trade-off (ripple/efficiency vs. low-speed linearity/braking behavior) rather than a strictly dominant option, and the appropriate choice depends on the specific application's sensitivity to each factor. [Inference: the specific ripple/efficiency/linearity trade-off magnitude is implementation- and component-dependent rather than a fixed universal ratio]

### Braking Modes

**Key Points**

- **Coast (free-wheel)**: all switches open, motor spins freely under its own inertia and external load, decelerating only due to friction and any back-EMF-induced current through motor winding resistance (if the motor terminals remain connected to each other via some path) — the slowest deceleration mode.
- **Dynamic braking**: motor terminals shorted together (via same-side switches, e.g., both low-side closed), converting kinetic energy into heat dissipated in the motor's own winding resistance via the back-EMF-driven short-circuit current — faster deceleration than coasting, generating no energy recovery.
- **Regenerative braking**: motor acts as a generator, and the resulting current is directed back into the supply/battery (via appropriately controlled H-bridge switching, requiring the supply to be capable of accepting return current) — recovers energy but requires more sophisticated driver control and a supply/battery system compatible with charge acceptance at the relevant voltage/current.
- For AMR fleets where battery life and energy efficiency are operationally significant (e.g., extending shift duration between charges), regenerative braking capability is an increasingly common design consideration, particularly for larger or faster-moving platforms with meaningful kinetic energy to recover during frequent stop events.

### Half-Bridge and Full-Bridge (Motor Driver IC) Configurations

**Key Points**

- A **half-bridge** (single leg, two switches) drives one motor terminal with controllable high/low state, typically paired with a second half-bridge to form a complete H-bridge, or used directly for unidirectional (single-direction-only) motor/load control.
- Modern AMR motor drive electronics predominantly use **integrated motor driver ICs** (or dedicated gate-driver ICs paired with discrete power MOSFETs for higher current applications) rather than discrete transistor H-bridges built from individual components — integrated solutions provide built-in protections (overcurrent, overtemperature, undervoltage lockout, shoot-through prevention) that would otherwise require substantial additional discrete circuit design effort.
- For **BLDC motor** control, the driver electronics extend to a **three-phase inverter** (six switches, forming three half-bridge legs, one per motor phase) rather than a simple single H-bridge, since three-phase commutation requires independently controllable connections to three motor terminals rather than two.

### Three-Phase Inverter for BLDC Motors

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Three-Phase BLDC Inverter Bridge (svg_diagram)</text>
<line x1="100" y1="60" x2="600" y2="60" stroke="#333" stroke-width="2" />
<text x="350" y="50" text-anchor="middle" font-size="12">V_supply (+)</text>
<line x1="100" y1="260" x2="600" y2="260" stroke="#333" stroke-width="2" />
<text x="350" y="280" text-anchor="middle" font-size="12">GND</text>

<rect x="160" y="90" width="40" height="26" fill="#1f6feb" />
<text x="180" y="108" text-anchor="middle" font-size="10" fill="#fff">HS-A</text>
<line x1="180" y1="60" x2="180" y2="90" stroke="#333" stroke-width="2" />
<rect x="160" y="210" width="40" height="26" fill="#1f6feb" />
<text x="180" y="228" text-anchor="middle" font-size="10" fill="#fff">LS-A</text>
<line x1="180" y1="236" x2="180" y2="260" stroke="#333" stroke-width="2" />
<line x1="180" y1="116" x2="180" y2="210" stroke="#333" stroke-width="2" />
<line x1="180" y1="163" x2="130" y2="163" stroke="#333" stroke-width="2" />
<text x="100" y="167" font-size="11">Phase A</text>

<rect x="330" y="90" width="40" height="26" fill="#e05d44" />
<text x="350" y="108" text-anchor="middle" font-size="10" fill="#fff">HS-B</text>
<line x1="350" y1="60" x2="350" y2="90" stroke="#333" stroke-width="2" />
<rect x="330" y="210" width="40" height="26" fill="#e05d44" />
<text x="350" y="228" text-anchor="middle" font-size="10" fill="#fff">LS-B</text>
<line x1="350" y1="236" x2="350" y2="260" stroke="#333" stroke-width="2" />
<line x1="350" y1="116" x2="350" y2="210" stroke="#333" stroke-width="2" />
<line x1="350" y1="163" x2="350" y2="163" stroke="#333" stroke-width="2" />

<rect x="500" y="90" width="40" height="26" fill="#0a9" />
<text x="520" y="108" text-anchor="middle" font-size="10" fill="#fff">HS-C</text>
<line x1="520" y1="60" x2="520" y2="90" stroke="#333" stroke-width="2" />
<rect x="500" y="210" width="40" height="26" fill="#0a9" />
<text x="520" y="228" text-anchor="middle" font-size="10" fill="#fff">LS-C</text>
<line x1="520" y1="236" x2="520" y2="260" stroke="#333" stroke-width="2" />
<line x1="520" y1="116" x2="520" y2="210" stroke="#333" stroke-width="2" />
<line x1="520" y1="163" x2="570" y2="163" stroke="#333" stroke-width="2" />
<text x="600" y="167" font-size="11">Phase C</text>
<circle cx="350" cy="163" r="30" fill="#eef2ff" stroke="#333" stroke-width="2" />
<text x="350" y="169" text-anchor="middle" font-size="12">BLDC</text>
</svg>

### Key Electrical Design Parameters

**Key Points**

- **Continuous and peak current rating** of the switching devices (MOSFETs) must exceed the motor's expected continuous and stall/peak current draw with adequate margin, since exceeding device ratings risks thermal failure or immediate destruction.
- **MOSFET $R_{DS(on)}$** (drain-source on-resistance) directly determines conduction losses ($P = I^2 R_{DS(on)}$) and thus driver heat generation — lower $R_{DS(on)}$ reduces losses but is generally associated with higher device cost and/or larger die size.
- **Switching frequency** selection balances switching losses (proportional to frequency) against current ripple and audible noise (both reduced at higher frequency) — the same trade-off introduced under DC motor PWM control earlier in this chapter, directly relevant to driver component selection and thermal design.
- **Gate driver requirements**: power MOSFETs require a dedicated gate-driver stage (often integrated within a motor driver IC) capable of rapidly charging/discharging the MOSFET gate capacitance to achieve fast, low-loss switching transitions — inadequate gate drive strength is a common cause of excessive switching losses and heat even when the power MOSFETs themselves are adequately rated.
- **Protection features**: overcurrent shutdown, thermal shutdown, undervoltage lockout, and short-circuit protection are standard features of commercial motor driver ICs, and are strongly recommended (whether integrated or added as discrete protection circuitry) for any AMR drivetrain given the consequences of an unprotected fault (device destruction, potential fire risk, uncontrolled motor behavior).

### Worked Example: Conduction Loss Estimation

**Example**

Given: a motor driver MOSFET with $R_{DS(on)} = 5\ \text{m}\Omega$, carrying a continuous current of $15\ \text{A}$.

$$P_{\text{conduction}} = I^2　R_{DS(on)} = 15^2 \times 0.005 = 225 \times 0.005 = 1.125\ \text{W}$$

**Output**

Each conducting MOSFET dissipates approximately 1.125 W as conduction loss at this current level — with two MOSFETs conducting simultaneously in a typical H-bridge drive state, total conduction loss is approximately 2.25 W (before adding switching losses), a figure directly relevant to heatsink/thermal design margin for the motor driver electronics.

### Driver Selection and Design Flow

```mermaid
flowchart TD
    A[Motor continuous and peak current requirements] --> B[Select MOSFET current and voltage rating with margin]
    B --> C[Select or verify integrated driver IC / gate driver]
    C --> D{Motor type}
    D -->|Brushed DC| E[Single H-bridge: 4 switches]
    D -->|BLDC/PMSM| F[Three-phase inverter: 6 switches]
    E --> G[Select PWM scheme: unipolar or bipolar]
    F --> G
    G --> H[Verify thermal design: conduction and switching losses]
    H --> I[Verify protection features: overcurrent, thermal, undervoltage]
    I --> J[Finalize driver electronics design]
```

### Practical Implementation Notes

**Key Points**

- **Decoupling and bulk capacitance** near the driver stage is essential to buffer the rapid current transients inherent to PWM switching, reducing supply voltage ripple and electromagnetic interference (EMI) that could otherwise affect nearby sensitive electronics (sensors, communication buses) — an especially relevant concern in compact AMR electronics enclosures with tightly packed power and signal circuitry.
- **Current sensing** (via shunt resistors, Hall-effect current sensors, or MOSFET $R_{DS(on)}$-based sensing) is required to close the current/torque control loop described under DC motor modeling earlier in this chapter, and additionally supports overcurrent protection and (where implemented) slip/traction-related current monitoring described under wheel slippage modeling.
- Modern AMR drivetrains overwhelmingly favor **integrated motor driver modules or motor controller boards** (combining gate drivers, power MOSFETs, current sensing, and protection circuitry on a single qualified module) over fully custom discrete designs, given the substantial electrical engineering effort required to match the reliability and protection features of commercially available, application-proven driver modules.

**Related Topics**

- DC motor modeling and control
- Motor types and selection criteria
- Field-Oriented Control (FOC) for BLDC/PMSM motors
- Battery and power electronics sizing for AMR drivetrains
- Electromagnetic interference (EMI) mitigation in AMR electronics
- Thermal management for continuous-duty drivetrains