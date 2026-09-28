## Motor Starting Methods


### Overview

AC motor starting methods address the fundamental problem that induction motors, at standstill, present very low impedance to the supply (since $R_2'/s$ in the equivalent circuit approaches its minimum value at $s=1$), drawing high inrush current — typically 5 to 8 times rated full-load current for a Direct-On-Line start. This document surveys the principal starting techniques used across AC motor actuation systems, their electrical basis, and their trade-offs in torque, current, and equipment cost.

### The Starting Current Problem

From the induction motor torque-slip relationship, at $s=1$ the rotor branch impedance reduces to its minimum resistive-dominated value, and stator current is limited primarily by $R_1$, $X_1$, $R_2'$, and $X_2'$ alone (no back-EMF-like reduction as develops at higher speed). This produces:

$$I_{start} \approx 5\text{–}8 \times I_{rated}$$

**Key Points**

- High inrush current causes voltage sag on the supply network, potentially disturbing other connected loads.
- Because torque scales with $V_1^2$ (per the torque-slip relationship), any self-induced voltage sag during starting reduces the very starting torque needed to accelerate the load — a compounding effect at weak supply points.
- Repeated high-current starts accelerate thermal aging of stator windings; starting frequency limits are a standard motor nameplate/datasheet parameter.
- Utilities and facility codes often impose starting current limits (e.g., via demand charges or voltage-flicker regulations), motivating reduced-voltage or soft-starting methods even when full DOL torque would otherwise be acceptable.

### Direct-On-Line (DOL) Starting

- Full rated line voltage is applied to the stator directly via a contactor, with no current-limiting device in the circuit.
- Produces full starting torque per the standard torque-slip curve (as derived under Slip and Torque-Speed Curves), at the cost of maximum inrush current.
- Simplest, lowest-cost, most reliable starting method; standard default for motors small enough (or supplies robust enough) that inrush current and voltage sag are acceptable.
- Typically limited by supply capacity and utility/code constraints to smaller motor ratings in a given installation context; exact thresholds vary by jurisdiction and supply strength rather than a fixed universal size limit.

### Star-Delta (Wye-Delta) Starting

- Applicable only to motors whose stator winding is normally delta-connected for running and whose winding leads are all six brought out, allowing reconfiguration.
- At start, windings are connected in star (wye), applying only $1/\sqrt{3}$ of rated line voltage across each winding.
- Because starting current and torque both scale with the square of applied winding voltage (per the $V_1^2$ dependence derived under Slip and Torque-Speed Curves), star connection reduces both line starting current and starting torque to approximately **1/3** of their direct-delta values.
- After a timed interval or speed threshold, a switching sequence (open transition or closed transition) reconfigures the windings to delta for normal running voltage and torque.
- **Open transition**: momentary disconnection during switchover causes a current transient as the motor's residual magnetic flux and rotor slip interact with the reapplied delta voltage; **closed transition** designs (using resistors or reactors to bridge the switching interval) reduce this transient at added equipment cost.
- Trade-off: substantially reduced starting current makes this attractive for medium-sized motors, but the reduced starting torque (1/3 of DOL) limits suitability to loads with low starting torque requirements (e.g., centrifugal pumps and fans, which have naturally low breakaway torque).

### Autotransformer Starting

- A tapped autotransformer supplies reduced voltage to the motor during starting (common taps: 50%, 65%, 80% of line voltage), then switches (open or closed transition) to full voltage for running.
- Because current and torque scale with $V^2$, an 80% tap yields approximately 64% of DOL starting current and torque; a 50% tap yields approximately 25% of each.
- Unlike star-delta, the voltage reduction ratio is selectable via tap choice, offering finer control over the current/torque trade-off than the fixed 1/3 reduction of star-delta.
- More expensive and physically larger than star-delta starters due to the autotransformer itself, but does not require six-lead motor access and offers tap flexibility — often preferred for larger motors or where star-delta's fixed ratio doesn't fit the application.

### Resistance and Reactance (Series Impedance) Starting

- A resistor or reactor bank is inserted in series with the stator supply during starting, dropping a portion of line voltage across the added impedance before it reaches the motor.
- As the motor accelerates and its own current draw decreases, the voltage drop across the series impedance decreases correspondingly, allowing motor terminal voltage to rise smoothly rather than in the abrupt steps of star-delta or tapped-autotransformer switching.
- Provides smoother torque and current transitions than tapped switching methods, at the cost of energy dissipated in the starting resistor/reactor (a purely resistive approach wastes more energy as heat than a reactor, which stores/returns reactive energy).
- Largely superseded in modern installations by solid-state soft starters, which achieve smoother control without bulky resistor/reactor banks.

### Wound-Rotor External Resistance Starting

- Applicable only to wound-rotor induction motors (introduced under Induction Motor Construction and Operation), where external resistance is inserted into the rotor circuit via slip rings during starting.
- Per the torque-slip relationship, increasing $R_2'$ shifts the slip at maximum torque ($s_{max}$) toward standstill, meaning a properly sized external rotor resistance can produce **maximum (breakdown) torque at or near $s=1$** — the highest possible starting torque-per-ampere achievable among standard starting methods.
- As the rotor accelerates, external resistance is progressively cut out in steps (manually or automatically), each step corresponding to a shifted torque-slip curve, until the resistance is fully shorted at running speed for normal low-slip, high-efficiency operation.
- High starting torque with controllable starting current makes this the traditional method of choice for high-inertia, high-breakaway-torque loads (large compressors, hoists, cranes) prior to the widespread adoption of VFDs.

### Solid-State Soft Starters

- Back-to-back thyristor (SCR) pairs are placed in series with each stator line, with firing angle control progressively increasing the effective RMS voltage delivered to the motor from a low initial value up to full line voltage over a programmable ramp time.
- Provides continuously smooth voltage (and thus current/torque) ramp-up, avoiding the discrete-step transients of star-delta or tapped-autotransformer switching.
- Typically includes programmable current-limiting, ramp time, and often a controlled soft-stop (voltage ramp-down) function to reduce mechanical shock at shutdown, useful for loads such as pumps prone to water-hammer effects.
- Does not provide continuous speed control after starting (thyristors are typically bypassed via contactor once full voltage is reached, to eliminate harmonic distortion and thyristor conduction losses during normal running) — distinguishing it from a full VFD.
- Widely adopted as the modern default replacement for star-delta and autotransformer starting in new installations due to compact size, tunability, and elimination of switching transients.

### Variable Frequency Drive (VFD) Starting

- Rather than reducing voltage at fixed line frequency, a VFD starts the motor at very low frequency (and correspondingly low synchronous speed, per $n_s = 120f/P$) and low voltage, then ramps frequency upward following a programmable acceleration profile.
- Because the motor's synchronous speed tracks applied frequency continuously, the rotor remains at low slip relative to the *instantaneous* synchronous speed throughout the ramp — this fundamentally avoids the high-slip, high-current standstill condition that all reduced-voltage-at-fixed-frequency methods must otherwise contend with.
- Maintaining constant $V/f$ ratio during ramp-up (as discussed under Slip and Torque-Speed Curves) preserves consistent torque capability throughout acceleration, rather than the torque degradation inherent to fixed-frequency voltage reduction methods.
- Provides the smoothest possible start, lowest starting current for a given starting torque requirement, and additionally enables continuous speed control during normal running — a capability none of the other methods listed here provide.
- Highest equipment cost and complexity among starting methods, and introduces considerations absent from simpler starters: switching harmonics, potential motor bearing currents from PWM voltage transients, and cable length/reflection effects at high switching frequencies — factors requiring appropriate filtering or mitigation hardware in demanding installations.

### Diagram: Starting Method Decision Flow

```mermaid
flowchart TD
    A[Motor Starting Requirement] --> B{Continuous speed<br/>control needed post-start?}
    B -->|Yes| C[Variable Frequency Drive]
    B -->|No| D{High starting torque<br/>required?}
    D -->|Yes, wound rotor available| E[Wound-Rotor External<br/>Resistance Starting]
    D -->|Yes, squirrel-cage| F[Soft Starter or<br/>Autotransformer High Tap]
    D -->|No, low breakaway torque load| G{Six leads available<br/>and cost-sensitive?}
    G -->|Yes| H[Star-Delta Starting]
    G -->|No| I[Soft Starter or<br/>Autotransformer]
    D -->|Supply robust,<br/>size acceptable| J[Direct-On-Line]
```

### Comparative Summary Table

| Method | Starting Current | Starting Torque | Relative Cost | Continuous Speed Control |
| --- | --- | --- | --- | --- |
| Direct-On-Line | Highest (100%) | Full (100%) | Lowest | No |
| Star-Delta | ~33% | ~33% | Low | No |
| Autotransformer | Tap-dependent (25–64%+ typical) | Tap-dependent (25–64%+ typical) | Moderate | No |
| Series Resistance/Reactance | Moderate, smoothly reducing | Moderate, smoothly rising | Moderate | No |
| Wound-Rotor External Resistance | Controllable, low-to-moderate | Highest achievable (near breakdown at s=1) | High (motor + resistor bank) | No |
| Solid-State Soft Starter | Low, continuously ramped | Continuously ramped, tunable | Moderate-High | No (typically bypassed after start) |
| VFD | Lowest for given torque | Full torque maintainable throughout ramp | Highest | Yes |

### Selection Guidance

**Key Points**

- Prefer **DOL** where supply capacity and code allow it: simplest and cheapest.
- Prefer **star-delta** or **autotransformer** starting for medium motors on low-breakaway-torque loads (pumps, fans) where six-lead access (star-delta) or tap flexibility (autotransformer) fits the installation.
- Prefer **wound-rotor resistance starting** for large, high-inertia, high-breakaway-torque loads in installations predating or bypassing VFD adoption (cranes, large compressors, hoists).
- Prefer **solid-state soft starters** as the modern default for smooth, transient-free starting without needing post-start speed control.
- Prefer **VFDs** whenever continuous speed/torque control is needed post-start, or where the smoothest possible start and best energy efficiency across variable load/speed profiles is required, accepting the higher upfront cost and added harmonic/filtering considerations.

**Related Topics**

- Slip and Torque-Speed Curves
- Induction Motor Construction and Operation
- Variable Frequency Drive V/f Control
- Synchronous Motor Construction and Operation (starting via damper windings)
- Motor Inrush Current and Voltage Flicker Standards
- Wound-Rotor Speed Control Techniques
- Soft Starter Harmonic Mitigation