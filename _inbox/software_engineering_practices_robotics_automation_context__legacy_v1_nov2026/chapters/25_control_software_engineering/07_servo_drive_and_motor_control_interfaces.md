## Servo Drive and Motor Control Interfaces


### Overview

A **servo drive** (also called an amplifier or motor controller) is the power-electronics and embedded-control unit that converts a low-power command from a motion controller into regulated voltage and current at a motor, while closing one or more feedback loops (current, velocity, position). A **servo system** is the combination of a motion controller or PLC/IPC, a drive, a motor, and a feedback device.

The **control interface** is the boundary between the software that generates motion references (trajectory generators, PLCs, robot controllers) and the drive that executes them. The choice of interface determines latency, determinism, achievable control bandwidth, wiring complexity, diagnostics visibility, and the division of control-loop responsibility between host and drive.

```mermaid
flowchart LR
    A[Motion Controller / PLC / IPC] -->|Command interface: analog, pulse/dir, fieldbus| B[Servo Drive]
    B --> C[Power Stage: inverter]
    C --> D[Motor]
    D --> E[Feedback Device: encoder / resolver]
    E -->|Position / velocity| B
    E -.->|Optional: feedback to host| A
    B -->|Status, faults, diagnostics| A
    F[DC Bus / Power Supply] --> C
    G[STO / Safety Circuit] --> B
```

**Key Points**

- The drive almost always owns the innermost (current/torque) loop, which runs at 10 to 100 kHz; the host rarely closes that loop directly.
- The interface decides *which* loops the host closes (position, velocity, or none) and how fast reference updates arrive.
- Control mode, feedback type, and communication protocol must be chosen together as a coherent system design.
- Safety functions (such as Safe Torque Off) are implemented in hardware or certified firmware and are independent of the motion command path.

---

### Motor Types and Their Drive Requirements

| Motor type | Commutation | Typical drive features | Common use |
| --- | --- | --- | --- |
| Brushed DC | Mechanical brushes | H-bridge, current/PWM control | Low-cost actuators, legacy systems |
| BLDC (trapezoidal) | Six-step via Hall sensors | Six-step commutation, simple current loop | Fans, pumps, simple drives |
| PMSM (sinusoidal, often called AC servo) | Field-oriented control (FOC) with encoder | Three-phase inverter, dq current loops | Robot joints, CNC, precision stages |
| Stepper (open loop) | Step/direction, microstepping | Chopper current drive | Low-cost positioning, 3D printers |
| Stepper (closed loop) | Encoder-assisted | Torque/stall detection, position correction | Mid-range automation |
| Induction (vector control) | Field-oriented control | Slip estimation, flux control | Spindles, high power |
| Linear / voice-coil | Linear commutation | Same as PMSM with linear feedback | Semiconductor stages |

Naming note: "BLDC" and "PMSM" are used inconsistently in industry. BLDC often implies trapezoidal back-EMF and six-step control, while PMSM implies sinusoidal back-EMF and FOC, but a given product may be marketed under either name.

---

### Cascaded Control Architecture

A servo drive typically implements nested loops, with each inner loop faster than the one outside it:

```mermaid
flowchart LR
    R[Position Reference] --> P[Position Loop P / PI]
    P -->|Velocity ref| V[Velocity Loop PI]
    V -->|Torque / current ref| I[Current Loop PI in dq frame]
    I -->|Voltage ref| M[PWM + Inverter]
    M --> MOT[Motor]
    MOT --> ENC[Encoder]
    ENC -->|Position| P
    ENC -->|Velocity estimate| V
    MOT -->|Phase currents via ADC| I
    FF[Velocity and accel feedforward] --> V
    FF --> I
```

| Loop | Typical rate | Typical bandwidth | Output |
| --- | --- | --- | --- |
| Current (torque) | 10 to 100 kHz | 1 to 5 kHz | Voltage command to PWM |
| Velocity | 2 to 20 kHz | 100 to 1000 Hz | Current reference |
| Position | 1 to 10 kHz | 10 to 100 Hz | Velocity reference |

[Inference] Rates and bandwidths above are representative orders of magnitude; actual values depend on the drive hardware, motor inductance, mechanical resonances, and encoder resolution, and vary by product.

**Design rule of thumb:** each outer loop's bandwidth should be a factor of roughly 3 to 10 below the loop it commands, so the inner loop appears as a near-unity gain to the outer loop. The ratio depends on phase margin requirements and system damping.

#### Field-Oriented Control (FOC) Essentials

FOC regulates a three-phase AC motor like a DC motor by transforming phase currents into a rotating reference frame aligned with the rotor flux.

**Clarke transform** (three-phase $a,b,c$ to stationary $\alpha,\beta$), amplitude-invariant form:

$$\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix} = \begin{bmatrix} 1 & -\tfrac{1}{2} & -\tfrac{1}{2} \\ 0 & \tfrac{\sqrt{3}}{2} & -\tfrac{\sqrt{3}}{2} \end{bmatrix}\cdot\tfrac{2}{3}\begin{bmatrix} i_a \\ i_b \\ i_c \end{bmatrix}$$

**Park transform** (stationary to rotating $d,q$ using electrical angle $\theta_e$):

$$\begin{bmatrix} i_d \\ i_q \end{bmatrix} = \begin{bmatrix} \cos\theta_e & \sin\theta_e \\ -\sin\theta_e & \cos\theta_e \end{bmatrix}\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix}$$

For a surface-mounted PMSM, torque is proportional to the quadrature-axis current, and the direct-axis current is typically commanded to zero below base speed:

$$\tau = \tfrac{3}{2}\,p\,\lambda_{pm}\,i_q, \qquad i_d^{*} = 0$$

where $p$ is the number of pole pairs and $\lambda_{pm}$ is the permanent-magnet flux linkage. Above base speed, negative $i_d$ is injected for **field weakening**.

The electrical angle relates to the mechanical angle by $\theta_e = p\,\theta_m$ plus a commutation offset. Misestimating this offset reduces torque per amp and can cause instability, so drives perform an **auto-commutation or phase-finding procedure** on first power-up or when an incremental encoder lacks an absolute index.

PI current controller structure (per axis) with decoupling:

$$v_d = \mathrm{PI}(i_d^* - i_d) - \omega_e L_q i_q, \qquad v_q = \mathrm{PI}(i_q^* - i_q) + \omega_e (L_d i_d + \lambda_{pm})$$

The PI gains are commonly tuned from the electrical model: $K_p = \omega_c L$ and $K_i = \omega_c R$ for a target current-loop bandwidth $\omega_c$.

---

### Control Modes Exposed at the Interface

| Mode | Host commands | Drive closes | Host responsibility | Typical use |
| --- | --- | --- | --- | --- |
| Torque / current | Torque or current setpoint | Current loop | Velocity and position loops | Force control, impedance control, robot joints with high-level dynamics |
| Velocity | Speed setpoint | Current + velocity | Position loop | Conveyors, spindles, outer-loop position control |
| Position (profile or cyclic) | Target position or position stream | Current + velocity + position | Trajectory generation | Point-to-point, CNC with cyclic setpoints |
| Homing | Homing method | All loops plus homing logic | Initiate and monitor | Establishing reference at startup |
| Interpolated position | Time-stamped position stream | Current + velocity + position, interpolating between samples | Trajectory generation at the host rate | Coordinated multi-axis motion |

**Trade-off:** pushing more loops into the drive gives faster loop rates and lower host load. Keeping the position loop in the host allows custom control laws (such as dual-loop control and advanced feedforward), but requires deterministic, low-jitter communication.

#### Cyclic Synchronous Modes

In modern fieldbus drives, the host sends a new setpoint every communication cycle (for example, every 250 microseconds to 4 milliseconds):

- **Cyclic Synchronous Position (CSP):** host sends the target position each cycle; the drive closes position, velocity, and current loops.
- **Cyclic Synchronous Velocity (CSV):** host sends the target velocity; the drive closes velocity and current loops.
- **Cyclic Synchronous Torque (CST):** host sends the target torque; the drive closes the current loop.

Offset fields (velocity offset, torque offset) allow the host to inject feedforward terms alongside the primary setpoint.

---

### Command Interface Types

#### Analog Interface (±10 V or 4 to 20 mA)

A voltage proportional to the commanded velocity or torque.

- **Pros:** trivial to implement, no protocol, immediate response.
- **Cons:** susceptible to noise, ground loops, offset drift, and limited resolution (DAC bit depth), and carries no diagnostics.
- **Practices:** use shielded twisted pair, differential inputs, single-point shield grounding, and a drive-side deadband and offset trim.

Command scaling example: 10 V corresponds to 3000 rpm gives 300 rpm/V; a 12-bit DAC over ±10 V gives about 4.9 mV per count, which is about 1.46 rpm per count.

#### Pulse/Direction and Quadrature Pulse Train

The host emits pulses; each pulse commands a fixed position increment. Variants: pulse + direction, CW/CCW pulses, and A/B quadrature.

- **Pros:** simple, robust, widely supported on position-mode drives and steppers.
- **Cons:** one-way (no feedback of drive state), pulse frequency limits maximum speed, and lost pulses cause permanent position error.
- **Electronic gear ratio:** drives expose a numerator/denominator to map pulses to encoder counts:

$$\text{counts}_{motor} = N_{pulses}\cdot\frac{G_{num}}{G_{den}}$$

- **Maximum speed:** $v_{max} = f_{pulse,max}\cdot\dfrac{\text{distance}}{\text{pulse}}$. A 500 kHz line driver input and 10 microns per pulse gives 5 m/s.

#### PWM / Direction (Low-Level Drives)

A duty cycle encodes torque or speed, common for hobby and low-cost brushed/BLDC drivers. The PWM period must be consistent with the drive's input filter.

#### Serial Interfaces (UART, RS-485, RS-232)

Typically carry ASCII or binary command protocols for configuration, parameter access, and slow motion commands. Often used with Modbus RTU. Latency and determinism are limited, so they are better for configuration than for tight cyclic control.

#### CAN and CANopen

CAN is a multi-drop serial bus with message arbitration; CANopen adds an application layer. CANopen defines:

- **Object Dictionary (OD):** indexed table of parameters addressed by 16-bit index and 8-bit subindex.
- **SDO (Service Data Object):** acyclic, confirmed read/write access to the OD for configuration.
- **PDO (Process Data Object):** cyclic, unconfirmed, compact real-time data (setpoints, status).
- **NMT (Network Management):** state machine commands (start, stop, reset nodes).
- **SYNC:** broadcast message to align actuation or sampling across nodes.
- **Heartbeat / Emergency (EMCY):** liveness and fault reporting.

Classic CAN is limited to 1 Mbit/s and 8 data bytes per frame; CAN FD raises data length and bit rate. Bus load and arbitration (lower CAN ID wins) determine worst-case latency, so ID assignment and cycle times should be analyzed against bus utilization.

#### EtherCAT

An Ethernet-based fieldbus where a master sends a frame that passes through each slave, which reads and writes its portion "on the fly" in hardware, then the frame returns to the master.

- **Pros:** very low latency, microsecond-level cycle times with many nodes, high bandwidth efficiency, and distributed clocks for sub-microsecond synchronization.
- **Cons:** requires a dedicated master stack and NIC driver, topology constraints, and master-side real-time scheduling.
- **Distributed Clocks (DC):** slaves share a synchronized time base; the master configures a SYNC0 event so every drive latches inputs and applies outputs at the same instant, independent of frame arrival jitter.
- **CoE (CANopen over EtherCAT):** reuses the CiA 402 profile, object dictionary, SDO, and PDO concepts on EtherCAT hardware.
- **Other mailbox protocols:** SoE (Servo drive profile over EtherCAT, IEC 61800-7), FoE (file transfer), EoE (Ethernet tunneling).

#### Other Industrial Ethernet and Fieldbus Options

| Protocol | Character | Notes |
| --- | --- | --- |
| PROFINET IRT | Real-time Ethernet, scheduled isochronous | Common in Siemens ecosystems |
| EtherNet/IP with CIP Motion | CIP over standard Ethernet, time-synchronized | Common in Rockwell ecosystems |
| POWERLINK | Time-slot based, open source | Deterministic polling |
| SERCOS III | Ethernet-based motion bus | Long history in machine tools |
| Modbus RTU/TCP | Simple register access | Not deterministic; config and slow control |
| MECHATROLINK | Motion-oriented bus | Common in Japanese servo ecosystems |

[Inference] Latency, cycle time, and node count limits differ between versions and vendors; confirm against the specific product datasheet.

#### Protocol Selection Comparison

| Criterion | Analog | Pulse/Dir | CANopen | EtherCAT | Modbus |
| --- | --- | --- | --- | --- | --- |
| Determinism | Continuous | High | Moderate | Very high | Low |
| Typical cycle | Continuous | Pulse-rate-limited | 1 to 10 ms | 0.1 to 4 ms | 10+ ms |
| Multi-axis sync | Difficult | Difficult | SYNC message | Distributed clocks | Poor |
| Diagnostics | None | None | Rich (EMCY, SDO) | Rich | Basic |
| Wiring | One pair per axis | Several per axis | Shared bus | Daisy chain | Shared bus |
| Software complexity | Low | Low | Medium | High (master stack) | Low |

---

### CiA 402 / IEC 61800-7 Drive Profile

CiA 402 (CANopen device profile for drives and motion control, standardized in IEC 61800-7) defines a common state machine, control word, status word, and object dictionary so drives from different vendors are controlled similarly. It is used over CANopen and EtherCAT (CoE).

#### Power State Machine

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: Automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchedOn: Switch On
    SwitchedOn --> OperationEnabled: Enable Operation
    OperationEnabled --> SwitchedOn: Disable Operation
    SwitchedOn --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchOnDisabled: Disable Voltage
    OperationEnabled --> QuickStopActive: Quick Stop
    QuickStopActive --> SwitchOnDisabled: Disable Voltage
    OperationEnabled --> FaultReactionActive: Fault detected
    FaultReactionActive --> Fault
    Fault --> SwitchOnDisabled: Fault Reset
```

#### Key Objects

| Object (index) | Name | Purpose |
| --- | --- | --- |
| 0x6040 | Controlword | Host commands to the state machine (shutdown, switch on, enable operation, fault reset, mode-specific bits) |
| 0x6041 | Statusword | Drive state flags (ready, operation enabled, fault, target reached, etc.) |
| 0x6060 | Modes of operation | Requested mode (e.g., CSP, CSV, CST, profile position, homing) |
| 0x6061 | Modes of operation display | Active mode |
| 0x607A | Target position | Position setpoint |
| 0x60FF | Target velocity | Velocity setpoint |
| 0x6071 | Target torque | Torque setpoint |
| 0x6064 | Position actual value | Measured position |
| 0x606C | Velocity actual value | Measured velocity |
| 0x6077 | Torque actual value | Measured torque |
| 0x603F | Error code | Last error identifier |
| 0x6081 / 0x6083 / 0x6084 | Profile velocity / acceleration / deceleration | Parameters for profile modes |

Controlword values commonly used to walk the state machine (bit patterns follow the CiA 402 convention, but confirm against the drive manual):

| Transition | Controlword (typical) |
| --- | --- |
| Shutdown | 0x0006 |
| Switch on | 0x0007 |
| Enable operation | 0x000F |
| Fault reset | 0x0080 (rising edge on bit 7) |
| Quick stop | 0x0002 (bit 2 cleared while enabled) |

The **Statusword** bits are masked to identify state. A common decoding uses mask 0x006F:

| Statusword & 0x006F | State |
| --- | --- |
| 0x0000 | Not ready to switch on |
| 0x0040 | Switch on disabled |
| 0x0021 | Ready to switch on |
| 0x0023 | Switched on |
| 0x0027 | Operation enabled |
| 0x0007 | Quick stop active |
| 0x000F / 0x0008 | Fault reaction active / Fault |

[Inference] Some vendors extend or deviate from the bit assignments for mode-specific bits; always verify against the product's object dictionary documentation.

---

### Feedback Devices

| Device | Output | Resolution / Accuracy | Notes |
| --- | --- | --- | --- |
| Incremental encoder (quadrature A/B/Z) | Pulse train, index | Counts per rev (CPR) × 4 in quadrature decoding | Needs homing or index search; susceptible to missed counts |
| Absolute encoder (single-turn / multi-turn) | Serial position word | Typically 17 to 26 bits per rev | No homing needed; multi-turn needs battery or gearing |
| Hall sensors | 3 digital signals | 6 states per electrical cycle | Coarse commutation only |
| Resolver | Analog sine/cosine | Resolver-to-digital converter dependent | Robust in harsh, hot environments |
| Sin/Cos analog encoder | 1 Vpp sine/cosine | High via interpolation | High resolution, needs careful signal conditioning |
| Hall-effect magnetic encoder | SPI/PWM/analog | 12 to 14+ bits | Compact, common in robotic joints |
| Linear scale | Quadrature or serial | Sub-micron possible | Direct measurement of load position |

**Serial absolute protocols:** BiSS-C, EnDat 2.2, SSI, HIPERFACE, Nikon, and Tamagawa are common. They differ in clock rates, CRC protection, and whether the encoder supports an electronic nameplate (storing motor parameters).

**Quadrature decoding:** for an encoder with $N$ lines per revolution, 4× decoding yields $4N$ counts per revolution:

$$\theta_{mech} = \frac{2\pi}{4N}\cdot\text{count}$$

**Velocity estimation from position** is a classic trade-off:

| Method | Principle | Behavior |
| --- | --- | --- |
| Finite difference ($M$ method) | Count change over a fixed interval | Quantization noise at low speed: $\delta\omega = \dfrac{2\pi}{4N\,T_s}$ |
| Period measurement ($T$ method) | Time between encoder edges | Accurate at low speed, noisy at high speed |
| M/T method | Combination of both | Good across range |
| Observer / Kalman filter | Model-based estimate | Smooth, but model-dependent |

For example, $N = 2500$ lines and $T_s = 1$ ms gives a velocity quantization of about $\frac{2\pi}{10000\cdot 0.001} \approx 0.63$ rad/s (about 6 rpm), which is why low-resolution encoders limit low-speed smoothness.

**Dual-loop control:** a motor-side encoder closes the velocity loop for stability, while a load-side encoder (linear scale or output encoder) closes the position loop to compensate for backlash, compliance, and thermal growth.

---

### Power Stage and Protection

- **Inverter topology:** three-phase voltage-source inverter with six switches (MOSFET or IGBT) and gate drivers.
- **PWM:** center-aligned PWM with dead-time insertion prevents shoot-through. Typical switching frequencies: 8 to 40 kHz (higher with SiC/GaN devices).
- **Current sensing:** shunt resistors (inline or low-side) with amplifiers, or Hall-effect/flux-gate sensors. ADC sampling is synchronized to the PWM so measurements occur at the current-ripple midpoint.
- **DC bus:** rectified and filtered mains (or battery supply) with bulk capacitors; a **brake chopper and resistor** dissipates regenerative energy to prevent bus overvoltage.
- **Typical protections:** overcurrent, short circuit, overvoltage and undervoltage on the bus, over-temperature (drive and motor thermistor/PTC), encoder fault, following-error limit, and I²t thermal model.

**Safety functions** are defined in IEC 61800-5-2 and implemented in certified hardware or firmware:

| Function | Meaning |
| --- | --- |
| STO (Safe Torque Off) | Removes torque-producing energy to the motor (no energy to the gate drivers) |
| SS1 / SS2 (Safe Stop 1 / 2) | Monitored deceleration followed by STO (SS1) or a safe operational stop (SS2) |
| SLS (Safely Limited Speed) | Speed monitored against a limit |
| SBC (Safe Brake Control) | Safe control of the holding brake |
| SDI / SLP | Safe direction / safe limited position |

Safety signals are wired through dedicated safety inputs or safety fieldbus profiles (such as FSoE, Fail Safe over EtherCAT) and must not depend on the standard motion command path. Overall achievable Safety Integrity Level (SIL) or Performance Level (PL) depends on the complete safety chain, not just one drive.

---

### Software Architecture for Host-Side Drive Interfaces

#### Layered Hardware Abstraction

```mermaid
flowchart TD
    A[Application: trajectory generator, task logic] --> B[Axis / Joint Abstraction]
    B --> C[Drive Profile Layer: CiA 402 state machine]
    C --> D[Transport Layer: EtherCAT, CANopen, serial, pulse]
    D --> E[Hardware: NIC, CAN controller, GPIO]
    B --> F[Unit Conversion: counts, rad, meters, scaling]
    B --> G[Limits and Safety Supervisor]
```

Recommended separation:

- **Transport layer** knows only about bytes, PDOs/SDOs, and timing.
- **Profile layer** implements the drive state machine and mode switching, independent of the transport.
- **Axis layer** exposes SI-unit commands (rad, rad/s, N·m), handles encoder scaling, gear ratios, and sign conventions, and enforces software limits.
- **Application layer** never manipulates raw control words or counts.

#### Cyclic Real-Time Loop

```mermaid
sequenceDiagram
    participant RT as Real-time Master Thread
    participant NIC as Fieldbus Master / NIC
    participant D as Drive
    loop Every cycle Tc
        RT->>NIC: Receive process data (actual position, status)
        NIC-->>RT: Inputs from drive
        RT->>RT: Update state machine, run control or interpolation
        RT->>RT: Validate limits, following error, watchdog
        RT->>NIC: Write outputs (target, controlword)
        NIC->>D: Send frame
        D->>D: Apply at SYNC0, run internal loops
    end
```

Real-time requirements:

- A real-time scheduling policy (for example, `SCHED_FIFO` on a PREEMPT_RT Linux kernel, or an RTOS), memory locked with `mlockall`, and pre-allocated buffers.
- Absolute-deadline timing (`clock_nanosleep` with `TIMER_ABSTIME`) or hardware-triggered cycles, with the DC reference clock used for phase alignment.
- Isolation of the real-time thread from interrupts and other load (CPU affinity, `isolcpus`), and monitoring of cycle overruns.
- No heap allocation, blocking I/O, or logging calls in the cyclic path; use lock-free queues to a non-real-time logger.

#### Example: CiA 402 State Machine Driver (C++ Sketch)

**Example**

```cpp
#include <cstdint>

enum class DriveState {
    NotReadyToSwitchOn, SwitchOnDisabled, ReadyToSwitchOn,
    SwitchedOn, OperationEnabled, QuickStopActive,
    FaultReactionActive, Fault, Unknown
};

inline DriveState decode_state(uint16_t sw) {
    switch (sw & 0x006F) {
        case 0x0000: return DriveState::NotReadyToSwitchOn;
        case 0x0040: return DriveState::SwitchOnDisabled;
        case 0x0021: return DriveState::ReadyToSwitchOn;
        case 0x0023: return DriveState::SwitchedOn;
        case 0x0027: return DriveState::OperationEnabled;
        case 0x0007: return DriveState::QuickStopActive;
    }
    switch (sw & 0x004F) {
        case 0x000F: return DriveState::FaultReactionActive;
        case 0x0008: return DriveState::Fault;
    }
    return DriveState::Unknown;
}

// Returns the controlword to command in this cycle to move toward OperationEnabled.
inline uint16_t next_controlword_to_enable(DriveState s) {
    switch (s) {
        case DriveState::Fault:             return 0x0080; // fault reset
        case DriveState::SwitchOnDisabled:  return 0x0006; // shutdown
        case DriveState::ReadyToSwitchOn:   return 0x0007; // switch on
        case DriveState::SwitchedOn:        return 0x000F; // enable operation
        case DriveState::OperationEnabled:  return 0x000F; // hold
        default:                            return 0x0000;
    }
}

struct DriveIO {          // mapped onto PDOs
    // Outputs (master -> drive)
    uint16_t controlword;
    int32_t  target_position;   // counts
    int8_t   mode_of_operation; // 8 = CSP in CiA 402
    // Inputs (drive -> master)
    uint16_t statusword;
    int32_t  actual_position;   // counts
    int32_t  actual_velocity;
    int16_t  actual_torque;
};

void cyclic_step(DriveIO& io, int32_t commanded_counts, bool enable_request) {
    DriveState s = decode_state(io.statusword);
    io.mode_of_operation = 8; // CSP
    if (enable_request) {
        io.controlword = next_controlword_to_enable(s);
        if (s == DriveState::OperationEnabled)
            io.target_position = commanded_counts;
        else
            io.target_position = io.actual_position; // hold current position while enabling
    } else {
        io.controlword = 0x0006; // shutdown
        io.target_position = io.actual_position;
    }
}
```

Design notes: while the drive is enabling, `target_position` must be initialized to the current `actual_position`. Otherwise, the first enabled cycle commands a step to a stale target and causes a violent jump. The same applies when switching modes or re-enabling after a fault.

#### Unit Conversion

$$\text{counts} = \frac{\theta_{joint}}{2\pi}\cdot CPR_{enc}\cdot G, \qquad \theta_{joint} = \frac{2\pi\cdot\text{counts}}{CPR_{enc}\cdot G}$$

with $G$ the gear ratio (motor revolutions per joint revolution) and $CPR_{enc}$ the encoder counts per motor revolution (after 4× decoding for incremental types). Keep these constants in a single configuration source, and handle signed integer wraparound for multi-turn counters by using 64-bit accumulation or explicit unwrap logic.

---

### Tuning and Commissioning

#### Recommended Order

1. **Verify wiring and polarity:** motor phase order, encoder direction, and sign convention (positive command gives positive feedback).
2. **Enter motor and encoder parameters:** resistance, inductance, pole pairs, torque constant $K_t$, rated/peak current, encoder type and resolution.
3. **Phase/commutation alignment:** run the drive's auto-commutation routine, then confirm the electrical angle offset.
4. **Current loop:** tune or auto-tune; verify with a current step response.
5. **Velocity loop:** raise proportional gain until just below oscillation, then add integral action; add a low-pass or notch filter for resonances.
6. **Position loop:** set proportional gain, then add velocity and acceleration feedforward.
7. **Limits and protections:** current limit, following-error window, software position limits, thermal limits.
8. **Validation:** step, sine-sweep, and representative motion profiles; check tracking error and settling.

#### Feedforward

Feedforward feeds the reference derivatives forward to reduce tracking error without raising feedback gain:

$$i_q^{*} = K_{fb}(e) + \frac{J_{tot}}{K_t}\,\ddot{\theta}_{ref} + \frac{B}{K_t}\,\dot{\theta}_{ref} + \frac{\tau_{fric}\,\text{sgn}(\dot{\theta}_{ref})}{K_t}$$

where $J_{tot}$ is total inertia, $B$ is viscous damping, $\tau_{fric}$ is Coulomb friction, and $K_t$ is the torque constant. Acceleration feedforward in particular requires a smooth reference (C² or better), which links back to trajectory generation quality.

#### Resonance and Filtering

- **Notch filters:** attenuate a mechanical resonance (flexible coupling, belt, or structure) in the torque command path.
- **Low-pass filter** on torque command to reduce high-frequency noise at the cost of phase lag.
- **Inertia ratio:** the load-to-motor inertia ratio strongly influences achievable gain; large ratios (commonly above roughly 10:1 for direct drive heuristics) tend to reduce stability margins. [Inference] The acceptable ratio is application- and compliance-dependent.
- **Frequency-response analysis:** a swept-sine identification (Bode plot of the open loop) reveals resonances and phase margin objectively, and is preferred over trial-and-error tuning.

#### Anti-Windup

Integrator windup occurs when the actuator saturates (current limit) while the integrator continues accumulating. Common remedies: conditional integration (freeze the integrator when saturated) and back-calculation:

$$\dot{I} = K_i\,e + K_{aw}(u_{sat} - u)$$



---

### Fault Handling and Diagnostics

| Fault | Typical cause | Typical response |
| --- | --- | --- |
| Following error | Tracking error exceeds limit: collision, undertuned loop, saturated current, bad trajectory | Disable or quick-stop; investigate |
| Overcurrent | Short circuit, stall, wrong commutation | Immediate disable |
| Bus overvoltage | Regeneration without brake resistor | Add/size brake resistor; slow decel |
| Encoder fault | Cable break, noise, CRC error | Disable; check shielding |
| Overtemperature | Sustained overload | Reduce load, improve cooling |
| Communication loss | Cable fault, master crash, cycle overrun | Drive-side watchdog triggers a defined stop |
| Position limit | Software or hardware limit reached | Stop in direction-restricted mode |

Good practices:

- **Master-side watchdog:** drive-side communication watchdog ensures that if the master stops sending process data, the drive goes to a safe state, rather than holding the last command.
- **Following-error monitoring** in both the drive and the host.
- **Fault logging with timestamps** and an accessible fault history via SDO.
- **Heartbeat monitoring** on CANopen; **working counter (WKC) checking** on EtherCAT to detect incomplete frame processing.
- **Controlled shutdown sequence:** decelerate to rest, hold brake, then disable the power stage, versus an uncontrolled stop, which depends on the safety category required.

---

### Interface Design Checklist

| Area | Question |
| --- | --- |
| Control mode | Which loops should the drive close, and which should the host close? |
| Rate | What update rate does the reference require, and does the chosen bus guarantee it with margin? |
| Determinism | What jitter can the control law tolerate? |
| Synchronization | Do multiple axes need a shared time base (distributed clocks, SYNC)? |
| Feedback | Is motor-side or load-side feedback needed? Absolute or incremental? |
| Units | Is every conversion constant defined once and unit-tested? |
| Start-up | Does enabling initialize setpoints to the actual position? |
| Failure | What happens on communication loss, encoder loss, or host crash? |
| Safety | Are STO and safety functions independent of the command path? |
| Diagnostics | Can faults, temperatures, and limits be read and logged? |
| Tuning | Is there a repeatable commissioning procedure and parameter backup? |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Enabling with stale target position | Violent jump on enable | Initialize target to actual position before enable |
| Wrong encoder direction/polarity | Positive feedback, runaway | Verify sign at low current limit before enabling |
| Phase offset error | Reduced torque, instability | Run commutation alignment; verify with a torque-vs-angle test |
| Ignoring bus jitter | Velocity noise, vibration | Use distributed clocks or drive-side interpolation |
| Computing velocity by differencing a quantized position | Noisy velocity and derivative term | Filter, use an observer, or use drive-side velocity |
| Running host loop faster than reference updates | Stair-stepped references | Interpolate between samples; match rates |
| No brake resistor on regenerative axes | Bus overvoltage trips | Size resistor for regen energy |
| Hard stop via disable on a vertical axis | Axis drops | Engage the brake before disabling; use controlled stop |
| Treating CiA 402 bits as universal | Vendor-specific incompatibilities | Read the drive's object dictionary documentation |
| Logging in the real-time thread | Cycle overruns | Lock-free queue to non-RT logger |
| Integer overflow of position counters | Position jumps | Use 64-bit unwrap logic |
| Mixing units | Order-of-magnitude errors | Standardize on SI internally; convert at boundaries |

---

### Framework Integration

#### ROS 2 and ros2_control

In ros2_control, a **hardware interface** plugin communicates with the drive, exposing **state interfaces** (position, velocity, effort) and **command interfaces** (position, velocity, effort) to controllers. A `SystemInterface` implementation typically contains the fieldbus master (or an adapter to one), maps PDOs to interface variables in `read()` and `write()`, and manages the CiA 402 state machine in lifecycle transitions (`on_activate` enables the drive; `on_deactivate` disables it).

```text
Controller (e.g., joint_trajectory_controller)
        │  command interfaces (position / velocity / effort)
        ▼
Hardware Interface (SystemInterface plugin)
   read():  fieldbus inputs  → state interfaces
   write(): command interfaces → fieldbus outputs
        │
        ▼
Fieldbus master (EtherCAT / CANopen) → Drives
```

[Inference] Exact class names, lifecycle hooks, and available generic CiA 402 implementations vary between ros2_control distributions and third-party packages; consult the installed version's documentation.

#### Open-Source Stacks (Examples)

- **EtherCAT masters:** IgH EtherCAT Master (kernel module) and SOEM (Simple Open EtherCAT Master, user space) are commonly used on Linux.
- **CANopen:** CANopenNode and Lely CANopen are open-source stacks; SocketCAN provides the Linux CAN interface.
- **Embedded FOC:** SimpleFOC, ODrive, and VESC are open-source motor controller projects.

[Unverified] Maintenance status, licensing, and feature coverage of third-party stacks change over time; check each repository before adoption.

---

### Testing and Validation

| Level | Technique |
| --- | --- |
| Unit | Test unit conversions, state machine decoding, and wraparound logic with table-driven tests |
| Simulation | Use a drive/motor simulation (a plant model with current, velocity, and position loops) to validate the host loop without hardware |
| Hardware-in-the-loop | Run the real host against a real drive with the motor unloaded and current limited |
| Fault injection | Pull the cable, stall the rotor, overrun the cycle, exceed following error, and verify the safe state |
| Timing | Record per-cycle jitter and overruns over long runs (hours) under load |
| Performance | Step response, frequency response, and tracking error under representative trajectories |

```python
import pytest

def decode(sw):
    m = sw & 0x006F
    return {0x0000: "NOT_READY", 0x0040: "SWITCH_ON_DISABLED",
            0x0021: "READY", 0x0023: "SWITCHED_ON",
            0x0027: "OPERATION_ENABLED", 0x0007: "QUICK_STOP"}.get(m, "OTHER")

@pytest.mark.parametrize("sw,expected", [
    (0x0250, "SWITCH_ON_DISABLED"),   # extra bits outside the mask are ignored
    (0x0231, "READY"),
    (0x1237, "OPERATION_ENABLED"),
])
def test_statusword_decoding(sw, expected):
    assert decode(sw) == expected
```

**Conclusion**

Servo drive and motor control interfaces define how motion software shares control responsibility with power electronics. The drive owns the fast inner loops (current, and usually velocity), while the interface selects what the host commands: torque, velocity, or position, delivered through analog, pulse, CANopen, EtherCAT, or similar channels. Robust integrations use a standardized drive profile such as CiA 402, a layered host architecture that separates transport, profile, and axis logic, deterministic real-time cycles with synchronization and watchdogs, careful unit and feedback handling, and independent safety paths. Correct start-up sequencing (targets initialized to actual position), commissioning order, anti-windup, feedforward on smooth references, and systematic fault injection testing turn a working demo into a reliable machine.

---

**Related Topics**

- Field-oriented control implementation details: SVPWM, dead-time compensation, and sensorless observers
- EtherCAT master configuration: ESI/ENI files, PDO mapping, distributed clock tuning
- CANopen object dictionary design and EDS/DCF files
- Drive auto-tuning, frequency-response identification, and notch filter design
- Dual-loop and load-side feedback control
- Functional safety for drives: STO, SS1, SLS, FSoE, and SIL/PL verification
- Impedance and admittance control through torque-mode interfaces
- Friction, backlash, and cogging compensation
- Thermal modeling and I²t protection
- Real-time Linux (PREEMPT_RT) configuration for fieldbus masters
- ros2_control hardware interface development
- Regenerative energy management and DC bus sharing