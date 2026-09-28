## PWM and H-Bridge Control Basics


### Overview

PWM (pulse-width modulation) and H-bridge circuits together form the standard electronic drive architecture for controlling DC motor speed, direction, and torque in modern actuation systems. While PWM provides efficient variable-voltage control, the H-bridge provides bidirectional current control, and their combination allows a simple DC power supply to drive a DC motor with continuously variable speed in either rotational direction — a foundational drive electronics topic underlying practical implementation of the torque-speed and armature control principles established in prior DC motor topics.

### Pulse-Width Modulation (PWM) Fundamentals

**PWM** is a technique for controlling average delivered voltage/power by rapidly switching a supply voltage fully on and fully off, with the fraction of time spent "on" (the **duty cycle**, $D$) determining the effective average voltage delivered to the load:

$$V_{avg} = D \times V_{supply}, \qquad D = \frac{t_{on}}{T_{switching}}$$

where $t_{on}$ is the on-time within each switching period and $T_{switching}$ is the total period (the inverse of switching frequency, $f_{switching} = 1/T_{switching}$).

```mermaid
flowchart LR
    A["Switching Period T<br/>(svg_diagram)"] --> B["t_on: Full Voltage Applied"]
    A --> C["t_off: Zero Voltage Applied"]
    B --> D["Average Voltage = D x V_supply"]
    C --> D
```

### Why PWM Is Efficient

PWM achieves variable effective voltage while keeping the switching transistor operating in one of two states: fully conducting (saturated, low voltage drop, low power dissipation despite high current) or fully non-conducting (blocking, negligible current, negligible power dissipation despite high voltage) — in contrast to linear voltage control methods, which dissipate power continuously as heat across a transistor operated in its intermediate (partially conducting) region to drop excess voltage. Since power dissipated in a switching device is approximately the product of instantaneous voltage and current across it, and PWM minimizes the time spent with both voltage and current simultaneously significant (only during brief switching transitions), PWM control achieves substantially higher efficiency than linear control, particularly important for battery-powered or thermally constrained actuator applications.

### PWM Switching Frequency Considerations

Switching frequency selection involves several competing considerations:

- **Motor current ripple**: lower switching frequency produces larger current ripple (variation) within each switching cycle, since the motor's armature inductance has more time to allow current to rise and fall between switching transitions; higher switching frequency reduces this ripple, generally producing smoother torque and reduced audible motor noise (electromagnetically induced from current ripple-driven mechanical vibration).
- **Switching losses**: each switching transition incurs some energy loss in the switching transistor (due to non-instantaneous voltage/current transition times), so higher switching frequency increases total switching loss, partially offsetting PWM's efficiency advantage over linear control at sufficiently high frequencies.
- **Audible noise**: switching frequencies within the human audible range (roughly 20 Hz–20 kHz) can produce an audible whine from motor windings vibrating at the switching frequency; many modern drive systems select switching frequencies above approximately 20 kHz specifically to move switching noise above the range of human hearing.
- **Drive electronics capability**: available switching transistor technology (MOSFETs, IGBTs) and control electronics constrain the practical maximum switching frequency, with faster switching devices generally required to support higher frequencies without excessive switching loss.

[Inference] Specific optimal switching frequency selection depends on the particular motor's inductance, the drive electronics' switching device characteristics, and the application's noise and efficiency priorities; common industrial and consumer motor drive PWM frequencies often fall in the range of roughly 10–20+ kHz, though this range should be treated as general guidance rather than a fixed standard applicable to every application.

### H-Bridge Circuit Fundamentals

An **H-bridge** is a four-switch electronic circuit topology (named for its schematic resemblance to the letter "H," with the motor forming the horizontal bridging connection) that enables a DC motor to be driven in either rotational direction from a single unipolar (single-polarity) power supply, by controlling which pairs of switches are activated to reverse current flow direction through the motor.

```mermaid
flowchart TD
    A["Supply +V"] --> S1["Switch 1<br/>(High-Side Left)"]
    A --> S2["Switch 2<br/>(High-Side Right)"]
    S1 --> M["Motor"]
    S2 --> M
    M --> S3["Switch 3<br/>(Low-Side Left)"]
    M --> S4["Switch 4<br/>(Low-Side Right)"]
    S3 --> G["Ground/Return"]
    S4 --> G
```

The four switches (typically implemented using power MOSFETs or IGBTs in modern electronic drives, historically relays or bipolar transistors in older designs) are arranged in two "legs," each leg containing a high-side switch (connecting to positive supply) and a low-side switch (connecting to ground/return), with the motor connected between the midpoints of the two legs.

### H-Bridge Switching States

- **Forward rotation**: high-side switch 1 and low-side switch 4 closed (switches 2 and 3 open), driving current through the motor in one direction.
- **Reverse rotation**: high-side switch 2 and low-side switch 3 closed (switches 1 and 4 open), driving current through the motor in the opposite direction.
- **Coast (freewheel/high-impedance)**: all switches open, allowing the motor to spin freely with no actively applied drive current, though the motor's back-EMF can still drive current through any parallel freewheeling diodes present.
- **Brake (dynamic braking)**: both low-side switches closed simultaneously (or both high-side switches closed), effectively short-circuiting the motor terminals together, causing motor-generated back-EMF current to flow through this short circuit and dissipate as heat in the switches and motor windings, rapidly decelerating the motor through this induced braking torque.

```mermaid
flowchart LR
    A[H-Bridge States] --> B["Forward:<br/>S1 + S4 Closed"]
    A --> C["Reverse:<br/>S2 + S3 Closed"]
    A --> D["Coast:<br/>All Switches Open"]
    A --> E["Brake:<br/>Both Low-Side<br/>(or Both High-Side) Closed"]
```

### Combining PWM with H-Bridge Control

In practice, PWM and H-bridge control are combined by applying PWM switching to one or both switches within the active drive leg pair, while the direction-determining switch pair selection (forward vs. reverse) is set based on desired rotation direction. Common PWM/H-bridge combination schemes include:

- **Sign-magnitude (locked antiphase alternative) drive**: direction is fixed by selecting the appropriate switch pair, and PWM duty cycle is applied only to control speed magnitude within that fixed direction; simple to implement and understand, though current ripple and switching behavior differ somewhat from the alternative scheme below.
- **Locked antiphase drive**: both legs are switched simultaneously and in a complementary pattern at the PWM frequency, with duty cycle around 50% corresponding to zero average motor voltage (net zero speed) and duty cycle deviations above or below 50% producing forward or reverse average voltage respectively; this scheme provides smoother current behavior through zero speed but incurs higher switching losses since both legs switch continuously even near zero average output.

[Inference] The choice between these and other PWM/H-bridge combination schemes involves tradeoffs in current ripple, audible noise, switching losses, and control complexity that are specific to the particular drive IC or discrete implementation used; detailed selection guidance is typically provided in motor driver IC datasheets and application notes for a specific chosen component.

### Freewheeling Diodes and Inductive Kickback Protection

Because DC motor windings are inductive, any switch that interrupts current flow (as occurs during PWM off-time or when transitioning between switching states) would otherwise produce a large induced voltage spike ($V = L\,dI/dt$, with a very rapid interruption producing a very large spike) capable of damaging the switching transistors. **Freewheeling diodes** (also called flyback diodes) are connected in parallel with the motor (and often integrated within H-bridge driver ICs alongside the switching transistors themselves) to provide a safe current path for the inductive current to continue flowing briefly after a switch opens, clamping the induced voltage spike to a safe level and allowing the motor current to decay gradually rather than being abruptly interrupted.

### Practical H-Bridge Implementation Considerations

- **Shoot-through protection**: both switches within the same leg (one high-side, one low-side) must never be closed simultaneously, since this would directly short the supply voltage to ground through both switches (a condition termed "shoot-through"), causing potentially destructive current spikes; drive circuitry typically includes **dead time** (a brief interval where both switches in a leg are deliberately held open during a switching transition) to prevent this condition from occurring even momentarily during switch transition delays.
- **Current sensing and limiting**: many H-bridge drive implementations incorporate current sensing (via a shunt resistor or integrated current sense circuitry) to detect and limit excessive current, protecting both the motor and drive electronics from stall current or short-circuit conditions.
- **Integrated H-bridge driver ICs**: modern practical implementations frequently use purpose-built integrated circuits combining the switching transistors, freewheeling diodes, shoot-through protection, and sometimes current sensing/limiting into a single packaged component, substantially simplifying practical drive circuit design compared to discrete transistor implementations.

### System-Level Framing

**Key Points**

- PWM achieves efficient variable-voltage motor control by rapidly switching between fully-on and fully-off states rather than dissipating power in a partially-conducting linear control element, with duty cycle directly setting average delivered voltage.
- H-bridge circuits enable bidirectional motor control from a single-polarity power supply by selectively activating diagonal switch pairs to reverse current direction through the motor, and additionally provide coast and dynamic braking capability through appropriate switch state selection.
- Combining PWM with H-bridge control (via sign-magnitude or locked antiphase schemes) provides simultaneous speed and direction control, with the specific combination scheme selected based on tradeoffs in current ripple, switching losses, and control complexity.
- Freewheeling diodes are essential protective elements addressing the inductive kickback that would otherwise occur when interrupting current through the motor's inductive windings, whether during normal PWM switching or direction/state transitions.
- Shoot-through prevention (via dead time) is a critical practical safety consideration in H-bridge design, since simultaneous conduction of both switches in the same leg directly short-circuits the supply and can rapidly destroy the switching devices.

### Illustrative Example

A small robotics actuator uses PWM/H-bridge control to drive a DC motor at variable speed with reversible direction, implemented via an integrated H-bridge driver IC operating at a 20 kHz PWM switching frequency using sign-magnitude drive.

To command 60% forward speed, the controller selects the forward-direction switch pair (high-side switch 1 and low-side switch 4) and applies PWM at 60% duty cycle to the appropriate switch(es) within that pair, yielding an average motor voltage of $V_{avg} = 0.6 \times V_{supply}$. To reverse direction at the same speed magnitude, the controller instead selects the reverse-direction switch pair (high-side switch 2 and low-side switch 3) while maintaining 60% PWM duty cycle. To stop quickly, the controller can transition to the braking state (both low-side switches closed), causing the motor's residual kinetic energy to dissipate rapidly as heat through the induced short-circuit braking current rather than allowing the motor to coast to a stop under friction alone.

[Inference] The 20 kHz switching frequency in this example is selected as a representative value consistent with common practice for placing switching noise above the audible range while remaining within typical integrated H-bridge driver IC capability; the specific optimal frequency for an actual implementation would depend on the selected driver IC's datasheet specifications and the motor's electrical characteristics (particularly winding inductance), which are not specified in this general illustrative scenario.

**Related Topics**

- Motor Driver IC Selection and Current Rating
- Freewheeling Diode Selection and Inductive Kickback Protection
- Sign-Magnitude vs. Locked Antiphase PWM Drive Schemes
- Shoot-Through Prevention and Dead Time Implementation
- Dynamic Braking and Regenerative Braking in Motor Drives
- Current Sensing and Overcurrent Protection Circuits
- PWM Switching Frequency Selection and Audible Noise Tradeoffs