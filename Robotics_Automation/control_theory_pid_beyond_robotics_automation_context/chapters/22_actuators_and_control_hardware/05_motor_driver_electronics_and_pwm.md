## Motor Driver Electronics and PWM

### Overview

Motor driver electronics form the power interface between low-power control signals (from a microcontroller or control IC) and the high-current, high-voltage requirements of a motor. Pulse Width Modulation (PWM) is the dominant technique for controlling the effective voltage/current delivered by these drivers, enabling efficient, continuously variable speed/torque control without linear (resistive) power dissipation.

### Why PWM Instead of Linear Control

**Linear (Analog) Voltage Control**

- A variable resistor or linear transistor drops excess voltage, dissipating the difference as heat
- Simple but highly inefficient, especially at large voltage differentials — power dissipated is $P = I \times \Delta V$, which can be substantial

**PWM Switching Control**

- Switches (MOSFETs/BJTs) operate in either fully-on (low resistance, low dissipation) or fully-off (no current, no dissipation) states
- Average voltage delivered is a function of duty cycle: $V_{avg} = D \cdot V_{supply}$
- Power dissipation occurs primarily during switching transitions and from switch on-resistance, making it far more efficient than linear control, especially at high power levels

```mermaid
flowchart LR
    A[Linear Control] --> B[Transistor as Variable Resistor]
    B --> C[High Heat Dissipation]
    D[PWM Control] --> E[Transistor as Fast Switch]
    E --> F[Low Heat Dissipation - mostly switching losses]
```

### Key MOSFET/Switch Parameters

- **$R_{DS(on)}$**: On-state drain-source resistance; lower values reduce conduction losses ($P = I^2 \times R_{DS(on)}$)
- **Gate charge ($Q_g$)**: Total charge required to switch the gate; affects switching speed and gate driver current requirements
- **Switching losses**: Energy dissipated during the transition between on and off states, increasing with switching frequency
- **Voltage/current ratings**: Must exceed the motor's stall current and supply voltage with adequate margin

### Gate Drivers

MOSFETs require sufficient gate voltage and current to switch quickly; microcontroller GPIO pins typically cannot supply this directly for anything beyond small signal-level MOSFETs.

**Key Points:**

- A gate driver IC amplifies the microcontroller's low-current logic-level signal into the higher-current pulse needed to charge/discharge the MOSFET gate quickly
- High-side gate drivers (driving a MOSFET whose source is not at ground) typically require a bootstrap capacitor circuit or isolated supply, since the gate drive voltage must be referenced above the switching node
- Insufficiently fast gate drive leads to the MOSFET spending more time in its linear (partially-on) region during transitions, dramatically increasing switching losses and heat

```mermaid
flowchart TD
    A[Microcontroller PWM Pin] --> B[Gate Driver IC]
    B --> C[High-Side MOSFET Gate]
    B --> D[Low-Side MOSFET Gate]
    E[Bootstrap Capacitor] --> C
    F[Bootstrap Diode] --> E
```

### H-Bridge Driver Topology

For bidirectional DC motor control, four switches are arranged in an H configuration:

```mermaid
flowchart TD
    subgraph HBridge [H-Bridge]
        VS[Supply +V] --> HS1[High-Side 1]
        VS --> HS2[High-Side 2]
        HS1 --> MA[Motor Terminal A]
        HS2 --> MB[Motor Terminal B]
        MA --> LS1[Low-Side 1]
        MB --> LS2[Low-Side 2]
        LS1 --> GND[Ground]
        LS2 --> GND
    end
```

**PWM Application Strategies in an H-Bridge:**

- **Unipolar switching**: One side switches at PWM frequency while the other side's switches stay in fixed states, producing motor voltage that varies between 0 and +V (or 0 and -V) — reduces ripple current and switching losses compared to bipolar switching
- **Bipolar switching**: Diagonal switch pairs are switched together, and PWM alternates polarity across the full +V to -V range — simpler control logic, but generally higher ripple current

**Key Points:**

- **Deadtime** must be inserted between turning off one switch and turning on the complementary switch in the same leg (e.g., high-side 1 off before low-side 1 on), preventing "shoot-through" (both switches briefly conducting, shorting the supply)
- Deadtime is typically implemented in hardware (dedicated deadtime generation in the gate driver IC or PWM peripheral) rather than purely in software, since software timing jitter would be unsafe at switching frequencies
- Insufficient deadtime risks catastrophic switch failure; excessive deadtime introduces voltage distortion and torque ripple

### Flyback/Freewheeling Diodes

Motor windings are inductive; interrupting current abruptly induces a large voltage spike per $V = -L\frac{dI}{dt}$.

- In an H-bridge, freewheeling current typically flows through the body diodes of the opposing MOSFETs (or dedicated Schottky diodes in some designs) during the switch-off interval
- **Synchronous rectification**: Rather than relying on a diode's forward voltage drop (which dissipates power), some designs actively turn on the complementary low-resistance MOSFET during the freewheel interval, improving efficiency — commonly used in modern motor driver ICs

### PWM Frequency Selection

**Key Points:**

- Below the audible-inaudible threshold (roughly under ~20 kHz, with the specific audible range varying by application and listener), motor cores can produce audible whine as they mechanically vibrate at the switching frequency
- Higher PWM frequency reduces current ripple (since the motor's inductance has less time to accumulate/discharge current per cycle) but increases switching losses in the driver
- Typical PWM frequencies for small-to-medium DC/BLDC motor drivers range roughly from 8 kHz to 20 kHz+, balancing audible noise, switching loss, and current ripple; [Unverified] optimal frequency is highly application- and hardware-specific, so this range should be treated as a general starting point rather than a fixed rule
- Some high-performance servo/FOC systems use frequencies in the tens of kHz to reduce current ripple for smoother torque, at the cost of increased switching losses requiring more capable switches and thermal management

### Current Sensing in Driver Circuits

- **Low-side shunt sensing**: A shunt resistor in the ground return path; simple, but cannot sense current during certain switch states in some topologies
- **High-side sensing**: Requires a differential amplifier referenced to the high supply rail; more complex circuitry but can provide continuous current visibility
- **In-line (phase) sensing**: Shunt placed directly in series with each motor phase — commonly used in three-phase FOC systems needing individual phase current measurement for Clarke/Park transforms
- **Integrated current sensing**: Many modern motor driver ICs include built-in current sensing/limiting, reducing external component count

### Common Integrated Motor Driver Architectures

| Architecture | Description | Typical Use |
| --- | --- | --- |
| Simple H-bridge IC | Single/dual H-bridge with basic protection | Small brushed DC motors, hobby robotics |
| Three-phase gate driver + discrete MOSFETs | Driver IC handles gate drive/bootstrap; external MOSFETs sized for application current | Medium-high power BLDC/FOC applications |
| Integrated three-phase driver (driver + switches in one package) | All switches and driver logic in one IC | Low-medium power BLDC applications, cost-sensitive designs |
| Smart/intelligent power modules (IPMs) | Integrated switches, drivers, and protection (overcurrent, overtemperature) in one power module | Industrial drives, higher power applications |

### Protection Features

**Key Points:**

- **Overcurrent protection**: Cycle-by-cycle current limiting or fault shutdown when current sensing detects an overcurrent condition
- **Overtemperature protection**: Thermal shutdown when die or heatsink temperature sensors detect excessive heat
- **Undervoltage lockout (UVLO)**: Prevents operation at supply voltages too low for reliable gate drive, which could otherwise leave MOSFETs in a partially-on, high-dissipation state
- **Shoot-through protection**: Hardware-enforced deadtime and/or cross-conduction detection in the driver IC

### Practical Example: Configuring PWM for Motor Control

**Example:**

```c
// Simplified microcontroller PWM configuration for motor driver (conceptual)
const uint32_t PWM_FREQUENCY_HZ = 20000;  // 20 kHz - above audible range
const uint32_t DEADTIME_NS = 500;          // Hardware deadtime insertion

configure_pwm_timer(PWM_FREQUENCY_HZ);
configure_complementary_outputs(DEADTIME_NS);

void set_motor_duty_cycle(float duty) {
    duty = clamp(duty, 0.0f, 1.0f);
    uint32_t compare_value = (uint32_t)(duty * PWM_PERIOD_TICKS);
    set_pwm_compare(PWM_CHANNEL_A, compare_value);
}
```

[Unverified] Specific register configurations, deadtime insertion mechanisms, and available PWM peripheral features vary significantly across microcontroller families; this snippet illustrates conceptual configuration steps only, not a validated implementation for any specific hardware platform.

### Common Pitfalls

- **Insufficient gate drive strength**: Slow MOSFET switching increases switching losses and heat, potentially leading to thermal failure under sustained load
- **Missing or inadequate deadtime**: Risk of shoot-through current destroying switches
- **Undersized flyback protection**: Voltage spikes from inductive kickback can exceed MOSFET breakdown voltage ratings
- **PWM frequency in audible range**: Causes audible motor whine, an easily overlooked but common field complaint
- **Ignoring thermal derating**: Continuous current ratings for driver ICs/MOSFETs typically assume specific heatsinking/ambient conditions; exceeding these without adequate cooling risks thermal shutdown or damage

### Related Topics

- H-bridge circuit design and unipolar vs. bipolar PWM switching schemes
- Gate driver bootstrap circuit design for high-side switching
- Current sensing techniques (shunt, Hall-effect, integrated) for closed-loop control
- Space Vector PWM (SVPWM) for three-phase brushless motor drivers
- Thermal management and heatsinking for power electronics
- EMI/EMC considerations in switching power converter design