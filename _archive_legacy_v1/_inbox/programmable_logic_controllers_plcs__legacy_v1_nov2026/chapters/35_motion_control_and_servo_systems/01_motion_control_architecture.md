## Motion Control Architecture


### Overview

**Motion control architecture** is the arrangement of hardware, software, communication links, and control loops that together command, coordinate, and supervise the movement of mechanical axes. It defines where trajectories are generated, where feedback loops are closed, how axes are synchronized, and how the PLC program interacts with drives, motors, and sensors.

A refresher on the baseline: a **servo system** is a closed-loop system in which a **motor** produces torque, a **feedback device** (encoder or resolver) reports position and velocity, and a **drive (amplifier)** regulates current to the motor. A **PLC** executes cyclic logic and, in motion-capable platforms, also exchanges setpoints and status with the drives or with an integrated motion engine. The architecture decides how these elements are partitioned.

A motion system must answer four design questions:

- **What is commanded?** Position, velocity, torque, or a synchronized relationship to another axis.
- **Who generates the trajectory?** The PLC motion engine, a dedicated motion controller, or the drive itself.
- **Where are the control loops closed?** In the drive, in the controller, or distributed between them.
- **How are axes kept in step?** Through a deterministic network with a shared time base (distributed clocks) or through a common backplane.

**Key Points**

- A motion axis is controlled by **cascaded loops**: an outer **position loop**, a middle **velocity loop**, and an inner **current (torque) loop**. Each inner loop must be faster than the loop around it.
- Architectures are commonly classified as **analog command (±10 V)**, **pulse-train (step/direction)**, **centralized (controller closes all loops)**, **distributed (drive closes loops)**, and **fully integrated (PLC runtime with motion kernel)**.
- Modern PLC-based motion most often uses **drive-based loop closure** with **cyclic synchronous setpoints** over a real-time fieldbus.
- Determinism (low jitter and bounded latency) matters more than raw bandwidth for coordinated multi-axis motion.
- **PLCopen Motion Control** (part of the PLCopen specification family, aligned with IEC 61131-3) defines a vendor-neutral set of function blocks such as `MC_Power`, `MC_MoveAbsolute`, and `MC_GearIn`. Block availability, parameter details, and behavior vary by vendor and firmware.
- Motion safety (safe torque off, safe stop, safe limited speed) is a **separate functional safety concern** and is implemented with certified drive or safety controller functions, not with standard motion code.

---

### Fundamental Building Blocks

| Block | Function | Typical Location |
| --- | --- | --- |
| Machine/process logic | Sequencing, modes, interlocks, recipes | PLC task |
| Motion planner (trajectory generator) | Computes position, velocity, and acceleration profiles over time | PLC motion engine, motion controller, or drive |
| Interpolator | Splits a profile into setpoints at each control cycle | Same as planner |
| Position controller | Computes velocity command from position error | Controller or drive |
| Velocity controller | Computes torque command from velocity error | Drive (typical) |
| Current (torque) controller | Regulates motor phase currents | Drive |
| Power stage | Inverter (IGBT or MOSFET bridge) delivering motor current | Drive |
| Motor | Converts current to torque (rotary or linear) | Machine |
| Feedback device | Measures position and speed (encoder, resolver, Hall sensors) | Motor or load |
| Mechanical transmission | Gearbox, belt, ballscrew, rack and pinion, coupling | Machine |
| Network/backplane | Carries setpoints, feedback, and status cyclically | Between controller and drives |
| Safety subsystem | Safe torque off and safe monitoring functions | Drive and safety controller |

---

### The Cascaded Control Loop Structure

#### Loop Hierarchy

The classic servo structure is a **cascade** in which each inner loop acts as the actuator for the next outer loop.

| Loop | Controlled Variable | Output | Typical Update Rate | Typical Bandwidth |
| --- | --- | --- | --- | --- |
| Current (torque) | Motor current $i$ | Voltage command to PWM | 8 to 62.5 µs (about 16 to 125 kHz sampling, tied to PWM) | Several kHz |
| Velocity | Shaft speed $\omega$ | Current (torque) command | 62.5 to 250 µs | Roughly 100 to 1000 Hz |
| Position | Position $\theta$ | Velocity command | 250 µs to 1 ms | Roughly 10 to 100 Hz |
| Trajectory/interpolation | Reference position | Position setpoint | 250 µs to 8 ms (network cycle) | Not applicable |

These numbers are common ranges, not limits. Actual values depend on drive hardware, motor, load inertia, and mechanical resonances.

**Bandwidth separation rule of thumb**: [Inference] each outer loop is designed with a bandwidth roughly three to ten times lower than the loop inside it, so that the inner loop can be approximated as a unity gain with small delay when tuning the outer loop.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="100%" role="img" aria-label="Cascaded servo control loops">
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Cascaded Servo Loops (svg_diagram)</text>
<circle cx="50" cy="130" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="50" y="135" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<rect x="90" y="100" width="100" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="140" y="127" text-anchor="middle" font-size="13" fill="currentColor">Position</text>
<text x="140" y="145" text-anchor="middle" font-size="13" fill="currentColor">controller</text>
<circle cx="230" cy="130" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="230" y="135" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<rect x="270" y="100" width="100" height="60" rx="6" fill="none" stroke="#2f7fd1" stroke-width="2" />
<text x="320" y="127" text-anchor="middle" font-size="13" fill="#2f7fd1">Velocity</text>
<text x="320" y="145" text-anchor="middle" font-size="13" fill="#2f7fd1">controller</text>
<circle cx="410" cy="130" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="410" y="135" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<rect x="450" y="100" width="100" height="60" rx="6" fill="none" stroke="#e08a00" stroke-width="2" />
<text x="500" y="127" text-anchor="middle" font-size="13" fill="#e08a00">Current</text>
<text x="500" y="145" text-anchor="middle" font-size="13" fill="#e08a00">controller</text>
<rect x="580" y="100" width="90" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="625" y="127" text-anchor="middle" font-size="13" fill="currentColor">Inverter</text>
<text x="625" y="145" text-anchor="middle" font-size="13" fill="currentColor">and motor</text>
<rect x="700" y="100" width="100" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="750" y="127" text-anchor="middle" font-size="13" fill="currentColor">Mechanics</text>
<text x="750" y="145" text-anchor="middle" font-size="13" fill="currentColor">and load</text>
<line x1="10" y1="130" x2="34" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#m1)" />
<text x="12" y="120" font-size="11" fill="currentColor">θ ref</text>
<line x1="64" y1="130" x2="88" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#m1)" />
<line x1="190" y1="130" x2="214" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#m1)" />
<text x="202" y="120" text-anchor="middle" font-size="11" fill="currentColor">ω ref</text>
<line x1="244" y1="130" x2="268" y2="130" stroke="#2f7fd1" stroke-width="2" marker-end="url(#m1)" />
<line x1="370" y1="130" x2="394" y2="130" stroke="#2f7fd1" stroke-width="2" marker-end="url(#m1)" />
<text x="382" y="120" text-anchor="middle" font-size="11" fill="#2f7fd1">i ref</text>
<line x1="424" y1="130" x2="448" y2="130" stroke="#e08a00" stroke-width="2" marker-end="url(#m1)" />
<line x1="550" y1="130" x2="578" y2="130" stroke="#e08a00" stroke-width="2" marker-end="url(#m1)" />
<line x1="670" y1="130" x2="698" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#m1)" />
<path d="M 625 162 L 625 215 L 410 215 L 410 146" fill="none" stroke="#e08a00" stroke-width="1.5" marker-end="url(#m1)" />
<text x="520" y="208" text-anchor="middle" font-size="11" fill="#e08a00">current feedback (innermost)</text>
<path d="M 750 162 L 750 255 L 230 255 L 230 146" fill="none" stroke="#2f7fd1" stroke-width="1.5" marker-end="url(#m1)" />
<text x="490" y="248" text-anchor="middle" font-size="11" fill="#2f7fd1">velocity feedback (derived from encoder)</text>
<path d="M 790 162 L 790 295 L 50 295 L 50 146" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#m1)" />
<text x="420" y="288" text-anchor="middle" font-size="11" fill="currentColor">position feedback (encoder or resolver)</text>
</svg>

#### Mathematical Description

A rotary axis with total inertia $J$ (motor plus reflected load), viscous friction $B$, and torque constant $K_t$ is described by:

$$J\,\dot{\omega}(t) + B\,\omega(t) = K_t\,i_q(t) - T_L(t)$$



$$\dot{\theta}(t) = \omega(t)$$

where $i_q$ is the torque-producing current and $T_L$ is the load torque. Assuming the current loop is fast, $i_q \approx i_q^{*}$ and the plant seen by the velocity controller is:

$$\frac{\omega(s)}{i_q^{*}(s)} = \frac{K_t}{J s + B}$$

**PI velocity controller** and **P position controller** (a very common structure):

$$i_q^{*} = K_{pv}\left(e_\omega + \frac{1}{T_{iv}}\int e_\omega\,dt\right), \qquad \omega^{*} = K_{pp}\,e_\theta + \omega_{ff}$$

where $\omega_{ff}$ is the velocity feedforward, $e_\omega = \omega^{*} - \omega$, and $e_\theta = \theta^{*} - \theta$.

**Worked example (velocity loop gain)**: for $J = 0.0004\ \text{kg·m}^2$, $K_t = 0.5\ \text{N·m/A}$, and a desired velocity-loop bandwidth of $\omega_{bw} = 2\pi \times 200 = 1257\ \text{rad/s}$, with the integral term neglected and $B$ small, the proportional gain that gives that bandwidth for a pure-inertia plant is:

$$K_{pv} = \frac{J\,\omega_{bw}}{K_t} = \frac{0.0004 \times 1257}{0.5} \approx 1.01\ \text{A per rad/s}$$

**Worked example (position gain)**: with a velocity-loop bandwidth of $1257\ \text{rad/s}$, a position-loop bandwidth chosen at about one fifth of it gives $K_{pp} \approx 251\ \text{s}^{-1}$. A $0.01$ rad position error then produces a velocity command of about $2.5\ \text{rad/s}$.

#### Feedforward

Feedforward reduces following error by supplying the command that the trajectory already implies:

$$\omega_{ff} = K_{vff}\,\dot{\theta}^{*}, \qquad i_{ff} = \frac{J}{K_t}\,\ddot{\theta}^{*} + \frac{B}{K_t}\,\dot{\theta}^{*}$$

- **Velocity feedforward** removes the speed-proportional part of following error.
- **Acceleration (torque) feedforward** compensates inertia during acceleration.
- **Friction feedforward** can add a sign-dependent torque for Coulomb friction.

The **following (tracking) error** under constant velocity with a P position loop and no velocity feedforward is:

$$e_{ss} = \frac{\omega}{K_{pp}}$$

For $\omega = 100\ \text{rad/s}$ and $K_{pp} = 250\ \text{s}^{-1}$, $e_{ss} = 0.4\ \text{rad}$. With ideal velocity feedforward the steady-state following error at constant velocity approaches zero.

---

### Axis Command Modes

| Mode | Command Sent from Controller | Loops Closed in Drive | Typical Use |
| --- | --- | --- | --- |
| Torque / current | Torque reference | Current | Tension control, force control, direct-drive tests |
| Velocity | Speed reference | Current, velocity | Conveyors, spindles, simple positioning with outer loop in PLC |
| Position | Target position (profile in drive) | Current, velocity, position | Point-to-point positioning with drive-resident profiles |
| Cyclic synchronous position | Interpolated position every cycle | Current, velocity, position | Coordinated multi-axis motion |
| Cyclic synchronous velocity | Velocity every cycle | Current, velocity | Controller closes position loop |
| Cyclic synchronous torque | Torque every cycle | Current | Controller closes position and velocity loops |

In **CiA 402** (the CANopen drive profile used by EtherCAT CoE, CANopen, and other networks) these correspond to modes such as **Profile Position (PP)**, **Profile Velocity (PV)**, **Cyclic Synchronous Position (CSP)**, **Cyclic Synchronous Velocity (CSV)**, **Cyclic Synchronous Torque (CST)**, **Homing**, and **Interpolated Position**. Supported modes vary by drive.

---

### Motion Control Architecture Types

#### 1. Analog Command (±10 V) Architecture

The controller outputs an analog voltage proportional to speed or torque. The drive closes the velocity or current loop. Position feedback usually returns to the controller, which closes the position loop.

| Aspect | Characteristic |
| --- | --- |
| Wiring | One analog output plus encoder feedback lines per axis |
| Strengths | Simple, low latency, widely understood |
| Weaknesses | Offset and drift, noise susceptibility, limited resolution, no diagnostics, extensive wiring |
| Typical use | Legacy and retrofit systems |

#### 2. Pulse-Train (Step and Direction)

The controller sends pulses (one pulse per increment) plus a direction signal. A stepper or servo drive moves one increment per pulse.

| Aspect | Characteristic |
| --- | --- |
| Wiring | Pulse and direction outputs (or A/B quadrature outputs) per axis |
| Strengths | Simple, inexpensive, supported by many small PLCs |
| Weaknesses | Position loop closed in the drive without controller visibility, limited coordinated control, pulse frequency limits, no native synchronization |
| Typical use | Small positioning axes, stepper applications |

The maximum speed is limited by the pulse output rate. Pulse rate required:

$$f_{pulse} = \frac{v \cdot N_{ppr}}{60}$$

for speed $v$ in revolutions per minute and $N_{ppr}$ pulses per revolution. For $3000\ \text{rpm}$ and $10{,}000$ pulses per revolution, $f_{pulse} = 500\ \text{kHz}$, which may exceed a PLC's high-speed output capability.

#### 3. Centralized Motion Controller

A dedicated motion controller or a PLC with an integrated motion engine computes trajectories and closes position (and possibly velocity) loops. The drive acts as a torque or velocity amplifier.

| Aspect | Characteristic |
| --- | --- |
| Strengths | Tight coordination, advanced kinematics and interpolation, high-speed servo updates at the controller |
| Weaknesses | High computational load on the controller, scaling limits as axis count grows, loss of the controller affects all axes |
| Typical use | Robotics, CNC-style interpolation, high-axis-count machines |

#### 4. Distributed (Drive-Based) Architecture

Each drive closes the position, velocity, and current loops. The controller sends setpoints (positions or profile parameters) over a real-time network.

| Aspect | Characteristic |
| --- | --- |
| Strengths | Scalable, lower controller load, local fast loops independent of network jitter, simple wiring |
| Weaknesses | Dependence on drive firmware features, tuning spread across devices, vendor-specific behavior |
| Typical use | Packaging machines, conveyors, general PLC-based machines |

#### 5. Integrated PLC and Motion Runtime

A single runtime executes IEC 61131-3 logic and a motion kernel in one device, with synchronized tasks. The motion kernel generates profiles and sends setpoints to drives over the fieldbus.

| Aspect | Characteristic |
| --- | --- |
| Strengths | One engineering tool, direct access to axis data from the logic, unified diagnostics |
| Weaknesses | CPU and scheduling constraints, vendor lock-in for tool and library |
| Typical use | Most modern PLC-based motion applications |

#### 6. Drive-Embedded Motion (Drive-Based PLC)

Intelligent drives run programmable logic and motion profiles locally. A supervisory PLC issues high-level commands.

| Aspect | Characteristic |
| --- | --- |
| Strengths | Minimal communication dependence, fast local response, modular machine design |
| Weaknesses | Distributed programming and maintenance, coordination across drives requires a common time base |
| Typical use | Modular machine segments, standalone axes, decentralized automation |

#### Comparison Summary

| Criterion | Analog | Pulse Train | Centralized | Distributed | Integrated PLC | Drive-Embedded |
| --- | --- | --- | --- | --- | --- | --- |
| Wiring | High | Medium | Medium to low | Low | Low | Low |
| Multi-axis sync | Poor | Poor | Excellent | Excellent with distributed clocks | Excellent | Good, needs shared time |
| Diagnostics | Minimal | Minimal | Good | Excellent | Excellent | Good |
| Scalability | Low | Low | Medium | High | High | High |
| Controller load | Medium | Low | High | Low | Medium | Low |
| Typical axis count | 1 to 8 | 1 to 4 | Up to dozens | Dozens to 100+ | Up to dozens | Many |

Axis counts shown are illustrative and depend on platform and cycle time.

```mermaid
flowchart TB
    subgraph PLC["PLC and Motion Controller"]
        LOGIC["Machine logic: IEC 61131-3"]
        PLAN["Motion planner and interpolator"]
        SYNC["Synchronization: cams, gearing, kinematics"]
    end
    subgraph NET["Real-time Network with distributed clocks"]
        BUS["Cyclic process data: setpoints, feedback, status"]
    end
    subgraph D1["Servo Drive 1"]
        P1["Position loop"]
        V1["Velocity loop"]
        C1["Current loop"]
    end
    subgraph D2["Servo Drive 2"]
        P2["Position loop"]
        V2["Velocity loop"]
        C2["Current loop"]
    end
    LOGIC --> PLAN
    PLAN --> SYNC
    SYNC --> BUS
    BUS --> P1
    BUS --> P2
    P1 --> V1 --> C1 --> M1["Motor 1 and encoder"]
    P2 --> V2 --> C2 --> M2["Motor 2 and encoder"]
    M1 -->|feedback| BUS
    M2 -->|feedback| BUS
    SAFE["Safety controller: STO, SS1, SLS"] -.-> D1
    SAFE -.-> D2
```

---

### Trajectory Generation

The **trajectory generator** converts a motion request (move to position $X$ with maximum velocity $V$, acceleration $A$, and jerk $J_{max}$) into a time-sampled set of position setpoints.

#### Profile Types

| Profile | Description | Characteristics |
| --- | --- | --- |
| Trapezoidal (constant acceleration) | Acceleration ramp, constant velocity, deceleration ramp | Simple, discontinuous acceleration (infinite jerk) |
| Triangular | Trapezoid with no constant-velocity phase (short moves) | Peak velocity below the limit |
| S-curve (jerk-limited) | Acceleration itself ramps up and down | Smoother, lower vibration and wear |
| Polynomial (cubic, quintic) | Smooth position function with boundary conditions | Common for point-to-point smooth moves |
| Cam profile (table-based) | Position follows a master position through a table | Electronic cam synchronization |

#### Trapezoidal Profile Equations

For distance $D$, maximum velocity $V$, and acceleration $A$ (with deceleration equal to $A$):

Acceleration time and distance:

$$t_a = \frac{V}{A}, \qquad d_a = \frac{V^{2}}{2A}$$

If $D \ge 2 d_a$ (a full trapezoid is reached), the constant-velocity time is:

$$t_c = \frac{D - 2 d_a}{V}$$

and the total move time is:

$$T = 2 t_a + t_c$$

If $D < 2 d_a$ (triangular profile), the peak velocity and total time are:

$$V_{peak} = \sqrt{A\,D}, \qquad T = 2\sqrt{\frac{D}{A}}$$

**Worked example**: $D = 500\ \text{mm}$, $V = 1000\ \text{mm/s}$, $A = 5000\ \text{mm/s}^2$.

$$t_a = \frac{1000}{5000} = 0.2\ \text{s}, \qquad d_a = \frac{1000^{2}}{2 \times 5000} = 100\ \text{mm}$$

Since $2 d_a = 200\ \text{mm} < 500\ \text{mm}$, the profile is a full trapezoid.

$$t_c = \frac{500 - 200}{1000} = 0.3\ \text{s}, \qquad T = 0.2 + 0.3 + 0.2 = 0.7\ \text{s}$$

**Short-move example**: $D = 100\ \text{mm}$ with the same $V$ and $A$. Here $2 d_a = 200\ \text{mm} > 100\ \text{mm}$, so:

$$V_{peak} = \sqrt{5000 \times 100} = 707\ \text{mm/s}, \qquad T = 2\sqrt{\frac{100}{5000}} = 0.283\ \text{s}$$

#### S-Curve Considerations

With jerk limit $J_{max}$, the acceleration ramp takes $t_j = A / J_{max}$ and the total acceleration phase becomes longer. For the same $D$, $V$, and $A$, the move takes longer than the trapezoid but excites less mechanical resonance. Exact S-curve equations have multiple cases (with or without constant-acceleration and constant-velocity segments), and implementations vary by vendor.

#### Peak Torque and RMS Torque Sizing

The required torque during acceleration for inertia $J_{tot}$ is:

$$T_{acc} = J_{tot}\,\alpha + T_{load}, \qquad \alpha = \frac{A}{r}$$

where $\alpha$ is angular acceleration and $r$ is the conversion from linear to angular units (for example a pulley or screw lead factor). The motor's **RMS torque** over a duty cycle must remain below its continuous rated torque:

$$T_{rms} = \sqrt{\frac{\sum_{i} T_i^{2}\,t_i}{\sum_{i} t_i}}$$

Peak torque must stay below the drive and motor peak ratings.

---

### Multi-Axis Coordination

#### Coordination Methods

| Method | Description | Example |
| --- | --- | --- |
| Independent axes | Each axis moves on its own command | Individual conveyors |
| Master/slave (electronic gearing) | Slave position follows master position with a fixed ratio | Roller synchronization |
| Electronic camming | Slave position is a function of master position through a profile table | Flying shear, cut-to-length, packaging |
| Linear interpolation | Several axes move along a straight path in coordinated fashion | Pick-and-place, gantry |
| Circular and helical interpolation | Coordinated arcs | CNC-style contouring |
| Coordinated kinematics | Cartesian commands transformed into joint motion | Delta robots, SCARA, gantries |
| Gantry (tandem) | Two axes drive the same mechanical axis and are kept aligned | Wide gantry cross-beams |
| Camming with phase shift | Dynamic shift of master or slave offsets | Registration correction |

#### Electronic Gearing

$$\theta_{slave}(t) = \frac{N_{num}}{N_{den}}\,\theta_{master}(t) + \theta_{offset}$$

A gear ratio change can be applied with a ramp to avoid a step in slave velocity. Gear functions typically provide options for how the slave catches up to the master (velocity-based, position-based, or ramp-based).

#### Electronic Camming

The slave follows $\theta_s = f(\theta_m)$, where $f$ is a table or spline over one master cycle. A **flying shear** application, for example, requires the slave (cutter) to match the product speed during the cut zone, then return.

**Worked example (flying shear velocity match)**: product speed $v_p = 600\ \text{mm/s}$, cut length $L = 300\ \text{mm}$, so one cut every $0.5\ \text{s}$. The cutter must run at $600\ \text{mm/s}$ over the cutting window, then reposition. The return motion must fit in the remaining cycle time while the average cutter velocity over the full cycle equals the product velocity. This sets minimum acceleration requirements for the cutter axis.

#### Gantry Synchronization

| Concept | Description |
| --- | --- |
| Master axis | Receives the commanded trajectory |
| Slave axis | Follows the master through a coupling function |
| Skew (difference) monitoring | Position difference between the two axes is compared to a limit |
| Skew correction | A small additional command reduces the difference |
| Skew fault | A trip or stop if the difference exceeds the allowed limit |

Skew limits protect the mechanics from binding or damage. Skew tolerance depends on the structure's stiffness.

---

### Communication Networks for Motion

#### Requirements

| Requirement | Meaning |
| --- | --- |
| Determinism | Bounded and repeatable latency |
| Low jitter | Small variation in cycle start time across nodes |
| Synchronization | A shared time base so that all axes update setpoints at the same instant |
| Cycle time | Typically 250 µs to 8 ms for servo applications |
| Bandwidth | Enough for setpoints, feedback, status, and diagnostics for all nodes |
| Topology and wiring | Line, ring, star, or tree depending on protocol |

#### Common Motion-Capable Industrial Networks

| Network | Type | Synchronization Mechanism | Notes |
| --- | --- | --- | --- |
| EtherCAT | Ethernet-based, processing on the fly | Distributed clocks | Often used for tight multi-axis control; CiA 402 over CoE or SoE profile |
| PROFINET IRT | Ethernet-based, isochronous real-time | Time-slotted communication | Used with PROFIdrive profile |
| SERCOS III | Ethernet-based | Cyclic telegrams with synchronization | Drive profile defined in the SERCOS family |
| Ethernet POWERLINK | Ethernet-based | Time-slot scheduling | Open protocol |
| CC-Link IE Field and TSN variants | Ethernet-based | Time-synchronized variants | Used with specific vendor ecosystems |
| CANopen (CiA 402) | CAN-based | SYNC message | Lower bandwidth, suited to modest axis counts |
| EtherNet/IP with CIP Motion and CIP Sync | Ethernet-based | IEEE 1588 time synchronization | Used with specific vendor ecosystems |
| TSN-based motion (emerging) | Standard Ethernet with time-sensitive extensions | IEEE 802.1AS time synchronization and scheduled traffic | [Unverified] Adoption in motion applications is growing, and maturity and interoperability vary by product |

Specific cycle-time capabilities, node counts, and features differ across vendor implementations and network configurations.

#### Distributed Clocks and Synchronization

All nodes share a **common system time** so that each drive samples feedback and applies new setpoints at the same instant, within a small jitter window. Without synchronization, nodes would update at unrelated times, producing **inter-axis position error** during coordinated motion. For two axes moving at velocity $v$ with a relative timing offset $\Delta t$, the induced position mismatch is approximately:

$$\Delta x \approx v\,\Delta t$$

**Worked example**: at $v = 2\ \text{m/s}$ and $\Delta t = 50\ \mu\text{s}$, $\Delta x \approx 0.1\ \text{mm}$. Synchronization at the microsecond or sub-microsecond level reduces this mismatch.

#### Cyclic Data Flow

```mermaid
sequenceDiagram
    participant PLC as PLC / Motion Task
    participant NET as Network (Distributed Clocks)
    participant DRV as Servo Drive
    PLC->>PLC: Compute next setpoint (cycle n)
    PLC->>NET: Send controlword, target position
    NET->>DRV: Deliver at synchronized instant
    DRV->>DRV: Apply setpoint, run position, velocity, current loops
    DRV->>NET: Return statusword, actual position, torque
    NET->>PLC: Deliver feedback for cycle n
    PLC->>PLC: Update axis state, check errors
```

#### Latency Budget

The effective delay from a trajectory update to its effect includes:

$$t_{total} = t_{task} + t_{network} + t_{drive\ sampling} + t_{loop}$$

where each term is the delay contributed by the controller task timing, network transport, drive input latching, and the control loop computation. Fixed delays can be compensated by predictive or interpolated setpoints. Variable delays (jitter) cannot be compensated fully and reduce achievable performance.

---

### Feedback Devices and Interfaces

| Device | Principle | Typical Resolution | Characteristics |
| --- | --- | --- | --- |
| Incremental encoder (optical) | A/B quadrature pulses with index | 1000 to 10,000+ pulses per revolution, times 4 in quadrature | Needs homing, simple, widely used |
| Absolute encoder (single-turn) | Absolute code within one revolution | 12 to 24 bits | Retains position over a revolution |
| Absolute encoder (multi-turn) | Absolute plus revolution counter (battery or gear based) | Multi-turn counter plus single-turn bits | No homing after power cycle |
| Sin/Cos encoder | Analog sine and cosine signals, interpolated | Very high effective resolution | High interpolation accuracy |
| Resolver | Rotary transformer, analog | Moderate | Rugged, tolerates heat and vibration |
| Hall sensors | Magnetic field sensing | Coarse | Commutation support |
| Linear scale | Optical or magnetic on a linear axis | Sub-micron possible | Direct measurement of load position |
| Digital serial encoders (EnDat, BiSS, Hiperface DSL, and similar) | Digital serial protocols | High resolution, with diagnostics | Position data plus temperature or other data in the same link |

#### Quadrature Resolution

For an encoder with $N$ lines per revolution, decoding the A and B edges gives $4N$ counts per revolution:

$$\text{counts/rev} = 4N, \qquad \text{resolution} = \frac{360^{\circ}}{4N}$$

For $N = 2500$: $10{,}000$ counts per revolution, a resolution of $0.036^{\circ}$ per count.

#### Position Resolution and Velocity Estimation

At low speed, velocity estimated from the **difference of position counts per sample** is coarse:

$$\omega_{est} = \frac{\Delta\theta}{T_s}$$

The minimum measurable speed corresponds to one count per sample, $\omega_{min} = \dfrac{2\pi/\text{counts per rev}}{T_s}$. Finer resolution, longer sample windows, or observers improve low-speed behavior but add delay.

#### Motor-Side versus Load-Side Feedback

| Configuration | Description | Trade-offs |
| --- | --- | --- |
| Motor-side (semi-closed loop) | Encoder on the motor shaft | Stable, simple, but does not detect backlash, belt stretch, or compliance |
| Load-side (full closed loop) | Encoder or scale on the load | Accurate load position, but compliance within the loop can reduce stability margins |
| Dual-loop | Motor encoder for the velocity loop, load encoder for the position loop | Combines stability with accuracy, needs a more complex tuning process |

---

### Motors and Drives

#### Motor Types

| Motor Type | Characteristics | Typical Use |
| --- | --- | --- |
| Permanent magnet synchronous motor (PMSM, "brushless servo") | High torque density, high dynamic performance, requires commutation feedback | General servo applications |
| Brushed DC motor | Simple drive, mechanical commutation, brush wear | Legacy and low-cost applications |
| Stepper motor (open loop) | Moves in discrete steps, no feedback needed under normal loading | Low-cost positioning |
| Closed-loop stepper | Stepper with encoder feedback | Small axes needing step-loss protection |
| Linear motor | Direct linear force, no transmission | High-speed, high-precision linear stages |
| Torque (direct-drive) motor | High torque at low speed | Rotary tables, direct-drive stages |
| Induction motor with vector control | Rugged, lower cost, lower dynamic performance than PMSM | Spindles, high-power applications |

#### Field-Oriented Control (FOC) Concept

In FOC, three-phase currents are transformed into a rotating reference frame aligned with the rotor flux, so torque and flux producing components can be controlled independently:

$$\begin{bmatrix} i_d \\ i_q \end{bmatrix} = \mathbf{T}_{dq}(\theta_e)\,\begin{bmatrix} i_\alpha \\ i_\beta \end{bmatrix}$$

For a PMSM, torque is proportional to the $q$-axis current (with surface-mounted magnets and $i_d = 0$):

$$T = \tfrac{3}{2}\,p\,\psi_{m}\,i_q = K_t\,i_q$$

where $p$ is the number of pole pairs and $\psi_m$ is the permanent-magnet flux linkage.

#### Drive Functions Relevant to Architecture

- **Commutation and current control** with PWM switching.
- **Velocity and position loops** (selectable, depending on mode).
- **Filters**: notch filters, low-pass filters, and other resonance suppression.
- **Gain scheduling or adaptive features** (vendor dependent).
- **Homing routines**, touch probes, and registration inputs (latching of position on an external event).
- **Dynamic braking and regenerative handling**: braking resistors or regeneration to the supply.
- **Safe functions**: Safe Torque Off (STO), Safe Stop 1 (SS1), Safely Limited Speed (SLS), and others as defined by IEC 61800-5-2. Availability depends on drive hardware and certification.
- **DC bus sharing** among multiple drives to exchange regenerative energy.

---

### Axis Model and State Machine

Most PLC motion libraries represent each axis with a **state machine** defined in PLCopen Motion Control. Exact state names and transitions can vary between vendors, but the standard model includes the following states.

| State | Meaning |
| --- | --- |
| Disabled | Power stage off |
| Standstill | Power stage enabled, no motion command active |
| Homing | Homing sequence executing |
| Discrete Motion | A point-to-point move is executing |
| Continuous Motion | A velocity move is executing |
| Synchronized Motion | Gearing or camming active |
| Stopping | A stop command is being executed |
| Error Stop | An error has occurred, the axis is stopping or stopped |

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill: MC_Power Enable
    Standstill --> Disabled: MC_Power Disable
    Standstill --> Homing: MC_Home
    Homing --> Standstill: Done
    Standstill --> DiscreteMotion: MC_MoveAbsolute or Relative
    DiscreteMotion --> Standstill: Done
    Standstill --> ContinuousMotion: MC_MoveVelocity
    ContinuousMotion --> Standstill: MC_Halt Done
    Standstill --> SynchronizedMotion: MC_GearIn or MC_CamIn
    SynchronizedMotion --> Standstill: MC_GearOut or MC_CamOut
    DiscreteMotion --> Stopping: MC_Stop
    ContinuousMotion --> Stopping: MC_Stop
    SynchronizedMotion --> Stopping: MC_Stop
    Stopping --> Standstill: Stop done and Execute low
    DiscreteMotion --> ErrorStop: Fault
    ContinuousMotion --> ErrorStop: Fault
    SynchronizedMotion --> ErrorStop: Fault
    Standstill --> ErrorStop: Fault
    ErrorStop --> Standstill: MC_Reset and fault cleared
```

---

### Programming Motion in the PLC

#### PLCopen Function Block Categories

| Category | Typical Blocks |
| --- | --- |
| Administrative | `MC_Power`, `MC_Reset`, `MC_ReadStatus`, `MC_ReadAxisError`, `MC_ReadActualPosition` |
| Single-axis motion | `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveAdditive`, `MC_MoveVelocity`, `MC_Halt`, `MC_Stop`, `MC_Home` |
| Multi-axis (synchronization) | `MC_GearIn`, `MC_GearOut`, `MC_CamIn`, `MC_CamOut`, `MC_CamTableSelect`, `MC_Phasing` |
| Parameter access | `MC_ReadParameter`, `MC_WriteParameter` |
| Coordinated motion (interpolation) | Group and path blocks for linear and circular paths (in the coordinated-motion part of the specification) |

Block names, extended inputs, and optional features differ by vendor. Blocks are normally called every cycle in the motion task and use **edge-triggered `Execute`** inputs with **`Done`, `Busy`, `Active`, `CommandAborted`, and `Error`** outputs.

#### Buffer Modes

When a new command arrives while another is active, the **BufferMode** input defines the behavior:

| BufferMode | Behavior |
| --- | --- |
| Aborting | New command replaces the active one immediately |
| Buffered | New command starts after the active one completes |
| BlendingLow, BlendingPrevious, BlendingNext, BlendingHigh | New command starts before the previous one ends, with blended velocity at the transition |

#### Structured Text Example: Point-to-Point Positioning Sequence

```iecst
PROGRAM PRG_AxisSequence
VAR
    Axis1       : AXIS_REF;
    fbPower     : MC_Power;
    fbHome      : MC_Home;
    fbMoveA     : MC_MoveAbsolute;
    fbReset     : MC_Reset;

    nStep       : INT := 0;
    bStart      : BOOL;
    bFaultReset : BOOL;
    rPosA       : LREAL := 100.0;
    rPosB       : LREAL := 400.0;
END_VAR

// Axis power management (called every cycle)
fbPower(Axis := Axis1, Enable := TRUE, Enable_Positive := TRUE, Enable_Negative := TRUE);

// Reset on request
fbReset(Axis := Axis1, Execute := bFaultReset);

CASE nStep OF
    0: // Idle
        IF bStart AND fbPower.Status THEN
            nStep := 10;
        END_IF;

    10: // Homing
        fbHome(Axis := Axis1, Execute := TRUE, Position := 0.0);
        IF fbHome.Done THEN
            fbHome(Axis := Axis1, Execute := FALSE);
            nStep := 20;
        ELSIF fbHome.Error THEN
            fbHome(Axis := Axis1, Execute := FALSE);
            nStep := 900;
        END_IF;

    20: // Move to position A
        fbMoveA(Axis := Axis1, Execute := TRUE, Position := rPosA,
                Velocity := 500.0, Acceleration := 2000.0,
                Deceleration := 2000.0, Jerk := 20000.0);
        IF fbMoveA.Done THEN
            fbMoveA(Axis := Axis1, Execute := FALSE);
            nStep := 30;
        ELSIF fbMoveA.Error OR fbMoveA.CommandAborted THEN
            fbMoveA(Axis := Axis1, Execute := FALSE);
            nStep := 900;
        END_IF;

    30: // Move to position B
        fbMoveA(Axis := Axis1, Execute := TRUE, Position := rPosB,
                Velocity := 500.0, Acceleration := 2000.0,
                Deceleration := 2000.0, Jerk := 20000.0);
        IF fbMoveA.Done THEN
            fbMoveA(Axis := Axis1, Execute := FALSE);
            nStep := 0;
            bStart := FALSE;
        ELSIF fbMoveA.Error OR fbMoveA.CommandAborted THEN
            fbMoveA(Axis := Axis1, Execute := FALSE);
            nStep := 900;
        END_IF;

    900: // Error handling
        IF bFaultReset THEN
            nStep := 0;
        END_IF;
END_CASE;
END_PROGRAM
```

Notes:

- Function block instances **must be called every cycle** even when idle, otherwise outputs are not updated.
- The `Execute` input is normally edge-sensitive. It must be set `FALSE` after `Done`, `Error`, or `CommandAborted` so that a new rising edge can trigger the next command.
- Re-using one instance (`fbMoveA`) for consecutive moves relies on the vendor's handling of the edge reset between steps. Using separate instances per move is often clearer and less error-prone.
- Units for position, velocity, and acceleration come from the axis configuration (for example mm, mm/s, mm/s²). Parameter lists and optional inputs (such as `BufferMode` or `Direction`) vary by vendor.

#### Structured Text Example: Electronic Gearing

```iecst
PROGRAM PRG_GearSync
VAR
    Master      : AXIS_REF;
    Slave       : AXIS_REF;
    fbPowerM    : MC_Power;
    fbPowerS    : MC_Power;
    fbGearIn    : MC_GearIn;
    fbGearOut   : MC_GearOut;
    bSync       : BOOL;
END_VAR

fbPowerM(Axis := Master, Enable := TRUE, Enable_Positive := TRUE, Enable_Negative := TRUE);
fbPowerS(Axis := Slave,  Enable := TRUE, Enable_Positive := TRUE, Enable_Negative := TRUE);

fbGearIn(Master := Master, Slave := Slave,
         Execute := bSync AND fbPowerM.Status AND fbPowerS.Status,
         RatioNumerator := 3, RatioDenominator := 2,
         Acceleration := 5000.0, Deceleration := 5000.0, Jerk := 50000.0);

fbGearOut(Slave := Slave, Execute := NOT bSync);
END_PROGRAM
```

A 3:2 ratio means the slave moves 1.5 units for each master unit. Parameter and signal conventions vary by vendor.

---

### Task Scheduling and Timing

Motion performance depends on predictable execution of the PLC and motion tasks.

| Task | Typical Period | Contents |
| --- | --- | --- |
| Motion/IO task (high priority) | 250 µs to 4 ms | Axis updates, interpolation, cyclic network exchange |
| Logic task | 5 to 20 ms | Machine sequencing, interlocks |
| Background task | 50 ms and above | HMI communication, diagnostics, recipe handling |

Guidelines:

- The motion task period normally **equals the network cycle** or is an integer multiple of it.
- A task overrun (execution time exceeds the period) can cause lost cycles, a following error, or a fault. Monitor **task execution time** and **jitter**.
- Heavy computations (for example cam table generation or kinematics transformations) belong in lower-priority tasks or should be precomputed, with the results handed over at a safe point.
- **Data consistency**: values shared between tasks (for example target positions) should be updated atomically or through handshake bits to avoid partial updates.

Behavior of task scheduling, jitter, and prioritization varies by platform and firmware.

---

### Following Error, Monitoring, and Protection

#### Following Error

The **following (tracking) error** is the difference between commanded and actual position:

$$e_f(t) = \theta_{cmd}(t) - \theta_{act}(t)$$

A **following error limit** triggers a fault when $|e_f|$ exceeds a threshold. Typical causes of a following error fault include a jammed mechanism, a poorly tuned loop, a saturated drive, an overly aggressive trajectory, or a feedback fault.

#### Typical Axis Monitoring Functions

| Function | Purpose |
| --- | --- |
| Following error monitor | Detects tracking loss or mechanical blockage |
| Software limit switches | Position limits enforced by the motion software |
| Hardware limit switches | Physical end-of-travel switches wired to the drive or the safety circuit |
| Velocity and acceleration limits | Prevent exceeding mechanical or process limits |
| Torque and current limits | Protect mechanics and the drive |
| Overload (I²t) and thermal monitoring | Motor and drive protection |
| Feedback monitoring | Detects encoder faults, cable breaks, and signal loss |
| Position window and in-position monitoring | Confirms the target was reached within tolerance |
| Standstill monitoring | Detects drift when holding position |
| Communication monitoring | Detects network or cycle loss, with a defined drive response |

#### Safety Functions Overview

| Function | Abbreviation | Description |
| --- | --- | --- |
| Safe Torque Off | STO | Removes torque-producing energy from the motor |
| Safe Stop 1 | SS1 | Controlled deceleration, then STO |
| Safe Stop 2 | SS2 | Controlled deceleration, then safe operating stop |
| Safe Operating Stop | SOS | Holds position under monitoring |
| Safely Limited Speed | SLS | Monitors that speed stays below a limit |
| Safe Direction | SDI | Monitors that motion occurs only in the permitted direction |
| Safe Brake Control | SBC | Safe control of a holding brake |

These functions are defined in **IEC 61800-5-2**. They must be implemented with certified drive or safety-controller functions and validated according to the applicable safety standard. Standard motion blocks and standard PLC logic **must not** be used as the sole means of providing a safety function.

---

### Homing and Reference Management

An incremental feedback system needs a **homing procedure** to establish the machine-coordinate origin after power-up. Absolute (multi-turn) encoders can retain position, though they still need an initial **calibration** to align encoder values with machine coordinates.

| Homing Method | Description |
| --- | --- |
| Limit switch | Move to a limit switch, then back off to the index |
| Home sensor and index | Detect a reference sensor, then the encoder index pulse |
| Hard stop (torque or current) | Drive against a mechanical stop and detect a torque rise |
| Index only | Use the encoder index pulse directly |
| Absolute offset | Set position from an absolute encoder with a stored offset |
| Immediate / manual set | Position set directly, common for rotary applications with no fixed reference |

Homing methods for CiA 402 drives are numbered (for example methods 1 to 35), with specific sequences defined in the profile. Supported methods vary by drive.

#### Scaling to Engineering Units

The conversion between encoder counts and user units is configured once and used everywhere:

$$\text{user units} = \frac{\text{counts}}{\text{counts per rev}} \times \frac{1}{i_{gear}} \times \text{feed per output rev}$$

**Worked example**: a ballscrew with $20\ \text{mm}$ lead, a $5{:}1$ gearbox, and a motor encoder of $2^{20} = 1{,}048{,}576$ counts per motor revolution. One motor revolution moves the load $20/5 = 4\ \text{mm}$, so the resolution is:

$$\frac{4\ \text{mm}}{1{,}048{,}576} \approx 3.8 \times 10^{-6}\ \text{mm per count}$$

For modulo (rotary) axes, a **modulo range** (for example 0 to 360 degrees) lets position wrap without overflow. Mixed units or poorly chosen scaling can cause numeric precision loss, especially with large travel in single-precision floating point.

---

### Mechanical Considerations in Architecture Design

Mechanical behavior limits what the control architecture can achieve.

| Factor | Effect on Control | Typical Mitigation |
| --- | --- | --- |
| Load-to-motor inertia ratio | A high ratio reduces achievable bandwidth and stability margins | Gearbox, smaller load inertia, larger motor, or dual-loop feedback |
| Resonance (finite stiffness) | Oscillation at a mechanical natural frequency | Notch filters, lower bandwidth, stiffer coupling |
| Backlash | Dead zone on reversal, limit cycles, position error | Preloaded gearboxes, anti-backlash control, load-side feedback |
| Friction (static, Coulomb, viscous) | Stick-slip at low speed, following error | Friction compensation, integral action, better lubrication |
| Compliance in belts and couplings | Delay between motor and load motion | Load-side feedback, observers, filtering |
| Cogging and torque ripple | Velocity ripple at low speed | Motor selection, ripple compensation in the drive |
| Gravity and vertical loads | Requires holding torque and brake handling | Brakes, counterweights, feedforward, safe brake control |

A two-mass (motor and load coupled by a spring) system has an anti-resonance and a resonance frequency:

$$f_{ar} = \frac{1}{2\pi}\sqrt{\frac{k}{J_L}}, \qquad f_{r} = \frac{1}{2\pi}\sqrt{k\,\frac{J_M + J_L}{J_M J_L}}$$

where $k$ is the coupling stiffness, $J_M$ the motor inertia, and $J_L$ the load inertia. Velocity-loop bandwidth should stay well below $f_{ar}$ unless notch filters or other compensation are applied.

---

### Servo Tuning Workflow

1. **Verify mechanics and wiring**: encoder direction, motor phasing, brake operation, and limit switch function.
2. **Configure scaling and limits**: units, velocity, acceleration, torque, and following-error limits.
3. **Check motor commutation**: run any available auto-commutation or phase-finding routine, and confirm the direction convention.
4. **Auto-tune or estimate inertia** where the drive supports it, and store the estimates.
5. **Tune the current loop**: normally set by the drive based on motor parameters, with little user adjustment.
6. **Tune the velocity loop**: increase proportional gain until the response is fast but not oscillatory, then set the integral time. Apply notch filters at measured resonances.
7. **Tune the position loop**: increase proportional gain while observing overshoot and following error.
8. **Add feedforward**: velocity feedforward first, then acceleration feedforward, verifying with reduced following error.
9. **Test the real motion profile**: run the actual machine cycle, measure following error, settling time, and torque utilization.
10. **Test disturbances and limits**: check behavior with load changes, stop commands, power loss, and fault conditions.
11. **Record the final parameters** and the operating conditions in which they were set.

Tools such as **step responses**, **frequency response (Bode) measurements**, and **oscilloscope traces of position, velocity, and current** are standard supports for this process, and are often built into drive commissioning software.

---

### Performance Metrics

| Metric | Definition | Typical Use |
| --- | --- | --- |
| Following error (max and RMS) | Command minus actual position during motion | Overall tracking quality |
| Settling time | Time to reach and stay within a tolerance band after a move | Cycle time and positioning quality |
| Overshoot | Peak excursion beyond the target | Mechanical and process safety |
| Positioning accuracy | Difference between commanded and measured final position | Machine precision |
| Repeatability | Spread of final position across repeated moves | Process capability |
| Velocity ripple | Variation of velocity at constant speed | Surface finish, web quality |
| Bandwidth | Frequency at which loop gain falls to the −3 dB point | Responsiveness |
| Phase and gain margins | Distance from instability | Robustness |
| Torque utilization (peak, RMS) | Fraction of available torque used | Sizing margin and thermal limits |
| Synchronization error | Position difference between coordinated axes | Camming, gearing, gantry |

---

### Architecture Selection Guidance

```mermaid
flowchart TD
    A["Start: define axis count, synchronization needs, and cycle time"] --> B{"Coordinated multi-axis motion needed?"}
    B -- No --> C{"Simple positioning only?"}
    C -- Yes --> D["Drive-embedded motion or pulse-train for small axes"]
    C -- No --> E["Drive-based loops with profile or velocity mode"]
    B -- Yes --> F{"Interpolation, kinematics, or robotics?"}
    F -- Yes --> G["Centralized or integrated motion runtime with cyclic synchronous modes"]
    F -- No --> H{"Gearing, camming, or tight synchronization?"}
    H -- Yes --> I["Integrated PLC and motion runtime over a synchronized real-time network"]
    H -- No --> J["Distributed drive-based architecture"]
    G --> K["Choose a network with distributed clocks and verify cycle time and jitter"]
    I --> K
    J --> K
    E --> K
    D --> L["Verify scalability and diagnostics needs"]
    K --> M["Define safety architecture: STO, SS1, SLS via certified functions"]
    L --> M
```

#### Selection Criteria

| Criterion | Questions to Ask |
| --- | --- |
| Performance | What following error, settling time, and synchronization accuracy are required? |
| Axis count and growth | How many axes now, and how many with future expansion? |
| Coordination | Are gearing, camming, or interpolation needed? |
| Network | Does the network support the cycle time, node count, and synchronization? |
| Platform | Which PLC and drive families are in use, and what motion libraries do they provide? |
| Diagnostics | What level of drive and network diagnostics is required for maintenance? |
| Safety | Which safe motion functions are required, and is the drive certified for them? |
| Engineering effort | Single tool chain versus multiple tools |
| Lifecycle and support | Vendor roadmap, availability of spares, backward compatibility |
| Cost | Drive cost, wiring cost, license cost, engineering cost |

---

### Commissioning Sequence

1. **Review documentation**: motor and drive data sheets, mechanical drawings, and the control specification.
2. **Inspect mechanics**: couplings, brakes, end stops, and lubrication.
3. **Power-up without motion**: verify supply, communication, and drive identification on the network.
4. **Configure the network** and verify cycle time and synchronization status of all nodes.
5. **Configure drive parameters**: motor data, feedback type, limits, and brake settings.
6. **Test safety functions** (STO and others) according to the validated safety plan before running motion.
7. **Jog axes at low speed** and confirm direction, scaling, and limit switch behavior.
8. **Perform homing** and verify the repeatability of the reference position.
9. **Tune loops** per the tuning workflow.
10. **Run the full motion program** at reduced speed, then at full speed.
11. **Run fault tests**: network interruption, encoder fault, emergency stop, over-travel, and power loss.
12. **Back up configurations** of the PLC, drives, and network, and document parameter values.

---

### Common Pitfalls

- **Wrong scaling or units**: leads to unexpected speed or position values, sometimes dangerous. Verify at low speed first.
- **Mismatched task and network cycle**: causes jitter, repeated or skipped setpoints, and rough motion.
- **Unsynchronized axes in coordinated motion**: omitting a distributed clock configuration causes inter-axis errors proportional to speed.
- **Task overruns in the motion task**: intermittent faults that are hard to reproduce. Monitor execution time.
- **Function blocks not called every cycle**: stale outputs and missed `Done` or `Error` signals.
- **`Execute` input not reset**: a block never retriggers, or retriggers unexpectedly.
- **Overly aggressive tuning on resonant mechanics**: sustained oscillation or noise. Use notch filters and reduce bandwidth.
- **Ignoring load-to-motor inertia ratio**: a large ratio yields poor stability and settling.
- **Relying on standard logic for safety**: safe stops must come from certified safety functions.
- **Homing without verifying direction and limit logic**: can drive an axis into a mechanical stop.
- **Insufficient torque or thermal margin**: derating at high duty cycles, hot motors, and drive overload faults.
- **Neglecting regenerative energy**: DC bus overvoltage faults when decelerating high inertia without adequate braking resistors.
- **No following error limit**: a jam or encoder failure can lead to uncontrolled motion or damage.
- **Parameters not backed up**: drive replacement or a firmware change leads to lost tuning.
- **Mixing vendor-specific behaviors without checking documentation**: axis state transitions, buffer modes, and homing details differ across platforms.

---

### Typical Applications

| Application | Architecture Features |
| --- | --- |
| Packaging and cartoning | Distributed drives, electronic camming, registration, high axis count |
| Printing and converting | Electronic line shaft with gearing and phase correction, tension control |
| Flying shear and cut-to-length | Cam or velocity-synchronized profile with return motion |
| Pick-and-place and gantries | Interpolated multi-axis paths, gantry skew monitoring |
| Robotics (delta, SCARA, Cartesian) | Centralized kinematics and coordinate transformations |
| CNC and machining | Interpolation (linear and circular), look-ahead, tool-path control |
| Winders and unwinders | Torque or velocity mode with diameter-based compensation and tension control |
| Material handling and conveyor systems | Velocity mode with positioning and synchronization to product tracking |
| Test benches and simulators | High-bandwidth torque and position control with load emulation |
| Semiconductor and precision stages | Linear motors, load-side feedback, high resolution, active vibration control |

---

### Diagnostics and Maintenance

| Item | Use |
| --- | --- |
| Drive fault codes and warning history | Rapid root-cause identification |
| Scope and trace functions | Capture position, velocity, current, and following error around an event |
| Network statistics | Lost frames, working counter errors, synchronization status, and jitter |
| Task execution time monitoring | Detect scan-time growth before overruns |
| Thermal and load data | Plan maintenance, detect mechanical wear through rising torque |
| Encoder diagnostics | Signal quality and cable condition (for digital encoders) |
| Brake test routines | Verify the holding brake's torque capability |
| Parameter version control | Compare current drive settings to the approved baseline |
| Periodic mechanical inspection | Lubrication, backlash, belt tension, coupling wear |

Trending torque or current per cycle for a repeatable motion can reveal developing mechanical problems such as increased friction, misalignment, or bearing wear. [Inference] A sustained rise in required torque for an unchanged move is often an early indicator of mechanical degradation, though it can also reflect temperature or lubrication changes.

---

**Conclusion**

Motion control architecture defines how trajectory generation, control loops, feedback, communication, and safety are distributed across the controller, network, and drives. The servo itself is always a cascade of current, velocity, and position loops, and the key architectural choice is **where each loop and the trajectory generator reside**. Modern PLC-based machines most commonly use **drive-closed loops** with **cyclic synchronous setpoints** over a **deterministic, synchronized network**, programmed through **PLCopen Motion Control** function blocks. Reliable results depend on correct scaling, task and network cycle alignment, appropriate feedback placement, matched mechanical design, disciplined tuning from the inner loop outward, protective monitoring, and independent certified safety functions. Specific blocks, modes, cycle times, and diagnostic features vary by vendor and firmware, so every design should be checked against the documentation of the selected platform.

**Related Topics**

- PLCopen Motion Control function blocks and axis state machine
- CiA 402 drive profile and cyclic synchronous modes
- EtherCAT, PROFINET IRT, SERCOS III, and TSN for motion
- Servo loop tuning: current, velocity, and position loops
- Trajectory generation: trapezoidal, S-curve, and polynomial profiles
- Electronic gearing and camming
- Gantry synchronization and skew control
- Interpolation, kinematics, and robotics control
- Feedback devices: encoders, resolvers, and digital serial interfaces
- Servo motor and drive sizing (inertia ratio, RMS torque)
- Resonance suppression and notch filtering
- Homing methods and absolute encoder management
- Functional safety for motion (IEC 61800-5-2: STO, SS1, SLS)
- Tension control and winder applications