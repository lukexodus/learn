## CIP Motion and Kinetix Drives


### Overview

**CIP Motion** is the extension of the Common Industrial Protocol (CIP), maintained by ODVA, that carries real-time, synchronized motion control data over standard Ethernet. Rockwell Automation's implementation is called **Integrated Motion on EtherNet/IP**. A Logix controller runs a motion planner and exchanges time-stamped, cyclic motion data with drives over a connected (implicit, Class 1) CIP connection. Drives synchronize their clocks through **CIP Sync**, which is based on IEEE 1588 Precision Time Protocol (PTP), so many axes can follow one coordinated timeline.

**Kinetix drives** are Rockwell's servo and motor drive family. Models that support Integrated Motion on EtherNet/IP appear in Studio 5000 Logix Designer as drive modules with associated motion axes. Each axis is one tag of the `AXIS_CIP_DRIVE` data type, and motion is programmed with the standard Logix motion instruction set (MSO, MAM, MAJ, MAG, and so on).

**Key Points**

- The controller does the motion planning (trajectory generation, camming, gearing, coordinated motion). The drive closes the high-speed current, velocity, and position loops locally.
- Motion data is time-stamped. The drive interpolates between updates, which absorbs jitter in the network and the controller's coarse update.
- One Ethernet cable per drive carries motion, I/O, configuration, diagnostics, and (on supported models) CIP Safety traffic.
- Controllers, Add-On Profiles, drive firmware, and tooling must be compatible versions. Always check the compatibility matrix for your release.
- Supported features, axis counts, update periods, and dialog labels vary by controller family, drive model, firmware, and Studio 5000 revision.

---

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 440" width="840" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>CIP Motion System Architecture (svg_diagram)</title>
<text x="420" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">CIP Motion System Architecture (svg_diagram)</text>
<rect x="20" y="70" width="220" height="190" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="130" y="96" text-anchor="middle" font-weight="bold" fill="#000000">Logix Controller</text>
<text x="130" y="122" text-anchor="middle" fill="#000000">Motion Group</text>
<text x="130" y="142" text-anchor="middle" fill="#000000">Coarse Update Period</text>
<text x="130" y="168" text-anchor="middle" fill="#000000">Motion Planner</text>
<text x="130" y="188" text-anchor="middle" fill="#000000">Cam / Gear / Coordinated</text>
<text x="130" y="214" text-anchor="middle" fill="#000000">CIP Sync Grandmaster</text>
<text x="130" y="234" text-anchor="middle" fill="#000000">(typically the controller)</text>
<rect x="320" y="130" width="200" height="70" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="420" y="157" text-anchor="middle" font-weight="bold" fill="#000000">Managed Ethernet Switch</text>
<text x="420" y="177" text-anchor="middle" fill="#000000">PTP-aware, QoS, DLR option</text>
<rect x="600" y="50" width="220" height="110" rx="8" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="710" y="76" text-anchor="middle" font-weight="bold" fill="#000000">Kinetix 5700 (multi-axis)</text>
<text x="710" y="100" text-anchor="middle" fill="#000000">Current / Velocity / Position loops</text>
<text x="710" y="120" text-anchor="middle" fill="#000000">Interpolates time-stamped commands</text>
<text x="710" y="140" text-anchor="middle" fill="#000000">Axis 1 + Axis 2 on shared DC bus</text>
<rect x="600" y="200" width="220" height="100" rx="8" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="710" y="226" text-anchor="middle" font-weight="bold" fill="#000000">Kinetix 5500 (single/dual)</text>
<text x="710" y="250" text-anchor="middle" fill="#000000">Local loops, STO safety</text>
<text x="710" y="270" text-anchor="middle" fill="#000000">Linear or ring (DLR) topology</text>
<rect x="600" y="340" width="220" height="70" rx="8" fill="#f3e8ff" stroke="#581c87" stroke-width="2" />
<text x="710" y="366" text-anchor="middle" font-weight="bold" fill="#000000">Servo Motor + Feedback</text>
<text x="710" y="386" text-anchor="middle" fill="#000000">Encoder / Hiperface DSL</text>
<line x1="240" y1="165" x2="318" y2="165" stroke="#1f2937" stroke-width="2.5" marker-end="url(#cmarrow)" />
<line x1="520" y1="150" x2="598" y2="105" stroke="#1f2937" stroke-width="2.5" marker-end="url(#cmarrow)" />
<line x1="520" y1="180" x2="598" y2="245" stroke="#1f2937" stroke-width="2.5" marker-end="url(#cmarrow)" />
<line x1="710" y1="300" x2="710" y2="338" stroke="#1f2937" stroke-width="2.5" marker-end="url(#cmarrow)" />
<text x="420" y="330" text-anchor="middle" font-size="12" fill="currentColor">Controller to drive: time-stamped position/velocity/torque commands</text>
<text x="420" y="350" text-anchor="middle" font-size="12" fill="currentColor">Drive to controller: actual position, velocity, status, faults</text>
<text x="420" y="370" text-anchor="middle" font-size="12" fill="currentColor">CIP Sync (IEEE 1588) keeps all device clocks aligned</text>
</svg>

#### Division of Responsibility

| Function | Where it runs |
| --- | --- |
| Trajectory generation (profiles, S-curve, jerk limiting) | Logix controller motion planner |
| Gearing, camming, coordinated (multi-axis) motion, kinematics | Logix controller motion planner |
| Position command delivery | Cyclic CIP connection at the Coarse Update Period |
| Interpolation between updates | Drive |
| Current (torque) loop | Drive |
| Velocity loop | Drive |
| Position loop | Drive (in the Position Loop axis configuration) |
| Feedback processing (encoder, Hiperface DSL) | Drive |
| Safe Torque Off and safety functions | Drive, with CIP Safety or hardwired inputs on supported models |
| Registration and Watch events | Drive (latched in hardware, reported with timestamps) |

#### Cyclic Data Exchange

```mermaid
sequenceDiagram
    participant PLC as Logix Controller (Motion Planner)
    participant SW as PTP-aware Switch
    participant DRV as Kinetix Drive
    PLC->>DRV: Forward_Open (CIP Motion connection, update period, keying)
    DRV-->>PLC: Connection accepted, axis configuration applied
    loop Every Coarse Update Period
        PLC->>DRV: Controller-to-Drive packet (time-stamped command position, velocity, accel, control bits)
        DRV->>PLC: Drive-to-Controller packet (actual position, velocity, status, faults, event data)
    end
    Note over DRV: Drive interpolates commands between updates and closes the fast loops
    Note over PLC,DRV: CIP Sync aligns controller and drive clocks so timestamps are meaningful
```

---

### How CIP Motion Works

#### Time Synchronization (CIP Sync)

Each device on the motion network keeps a local clock disciplined by PTP. The controller commonly acts as the grandmaster, producing a **Coordinated System Time (CST)** that drives, I/O, and other controllers follow. Command packets and feedback packets carry timestamps relative to this common time base.

Why this matters:

- The drive knows exactly when a command is supposed to take effect, regardless of when the packet arrived.
- Network jitter within the design tolerance does not appear as motion jitter.
- Multiple drives execute the same moment's commands simultaneously. This is essential for gearing, camming, and coordinated motion.

#### Motion Group and Coarse Update Period

A **Motion Group** (`MOTION_GROUP` tag) collects the axes that the controller plans together. Its **Coarse Update Period** is how often the motion planner runs and how often motion packets are exchanged with the drives.

| Parameter | Role |
| --- | --- |
| Coarse Update Period | Planner execution and cyclic packet rate. A shorter period gives better responsiveness but uses more controller CPU and network bandwidth. |
| Auto Tag Update | When enabled, axis status tags are refreshed automatically on each planner execution. |
| General Fault Type | Determines the controller's response to a group-level motion fault (non-major or major). |
| Axis Assignment | Axes assigned to the group are planned together. An axis not assigned to a group is unusable. |

Typical coarse update periods range from about 1 ms to tens of milliseconds. The achievable minimum depends on controller model, axis count, and network design. [Unverified] for any specific controller, so consult the product's published axis capacity tables.

#### Drive-Side Interpolation

The drive's internal loops run much faster than the coarse update. The drive reconstructs a smooth command by interpolating (and, for brief gaps, extrapolating) between time-stamped samples. A missed packet may be tolerated for a limited number of cycles, after which the connection faults. The tolerance is configurable on some platforms and varies by model.

#### Cascaded Control Loops

```mermaid
flowchart LR
    CMD[Command Position and Velocity from Controller] --> PL[Position Loop]
    PL --> VL[Velocity Loop]
    VL --> CL[Current / Torque Loop]
    CL --> PWR[Power Stage and Motor]
    PWR --> FB[Feedback Device]
    FB --> CL
    FB --> VL
    FB --> PL
    CMD -. Velocity Feedforward .-> VL
    CMD -. Acceleration Feedforward .-> CL
```

The inner loops are faster than the outer loops. A common design rule of thumb is for each loop's bandwidth to be several times lower than the loop inside it. For example, position loop bandwidth is often kept at roughly one quarter to one third of the velocity loop bandwidth. This is a rule of thumb, not a guarantee, and platform autotune routines apply their own ratios.

---

### Kinetix Drive Family

Rockwell offers several Kinetix families. The table below summarizes the typical positioning of common EtherNet/IP models. Power ranges, axis counts, and feature sets (safety level, feedback types, indexing, and so on) change with product revisions, so verify against the current catalog.

| Family | Typical Positioning | Notable Characteristics |
| --- | --- | --- |
| Kinetix 5100 | Cost-focused single-axis servo | Compact EtherNet/IP servo drive aimed at simpler applications. Verify supported control modes and Integrated Motion capabilities for your firmware. [Unverified] for full feature set. |
| Kinetix 5300 | Single-axis servo, compact | EtherNet/IP servo drive for machine builders needing a smaller footprint. [Unverified] for specific safety and feedback options. |
| Kinetix 350 / 300 | Single-axis, lower power | EtherNet/IP drives, with indexing capability on some models. Check whether a given model supports full Integrated Motion or indexing only. |
| Kinetix 5500 | Compact single or dual-axis servo | EtherNet/IP with two Ethernet ports, shared-bus options, integrated STO, and a single-cable Hiperface DSL feedback option on supported motors. |
| Kinetix 5700 | Modular, multi-axis servo | Common DC bus, wide power range, single-cable motors, integrated safety options. Commonly used in larger machines with many axes. |
| Kinetix 6500 | Modular, higher-power multi-axis | EtherNet/IP successor in the Kinetix 6000-class modular line. The Kinetix 6000 generation used SERCOS. |
| Kinetix 7000 | High-power single-axis | Used for high-horsepower applications. Verify its network and control interface for your selection. |

**Kinetix 5500 vs. 5700 in Practice**

| Aspect | Kinetix 5500 | Kinetix 5700 |
| --- | --- | --- |
| Typical use | Machines with a few axes, compact panels | Machines with many axes or higher power, DC bus sharing |
| Bus architecture | Compact drives, with optional shared bus connections | Modular converter, inverters, and bus conditioners on a common DC bus |
| Safety | Integrated STO. Advanced safe functions depend on the model. | Integrated safety options, with safe stop and safe speed functions on supported variants |
| Network ports | Dual Ethernet for linear or ring topologies | Dual Ethernet for linear or ring topologies |
| Motors | Rockwell VP-series, MP-series, and compatible third-party motors via a supported feedback interface | Rockwell VP-series and others, with a single-cable option |

Selection details (supported motor catalog numbers, regenerative energy handling, shunt resistors, line filters, and cable lengths) belong in the drive's installation manual and Rockwell's motion sizing software. Rockwell's sizing tool is called **Kinetix Motion Analyzer** or **Motion Analyzer** depending on release.

---

### Axis Model in Studio 5000

#### Axis Configuration Types

Choose the axis configuration according to how much of the control loop the drive should perform.

| Configuration | Controller command | Typical use |
| --- | --- | --- |
| Feedback Only | None, the drive only reports feedback | Encoders used as masters or measurement axes |
| Frequency Control | Velocity (V/Hz style) | Induction motors with standard AC drive control |
| Position Loop | Position (and velocity) | Servo positioning applications, the default for most servos |
| Velocity Loop | Velocity | Spindles, conveyors, applications where the controller does not close the position loop |
| Torque Loop | Torque | Tension control, winders, press or clamp force |

Available options depend on the drive model and its firmware.

#### Configuration Workflow

1. **Install the Add-On Profile** (AOP) for the drive model and firmware family. The AOP version must be compatible with the Studio 5000 revision.
2. **Add the drive** in I/O Configuration under the controller's Ethernet port or an Ethernet bridge module. Set the name, IP address, drive module definition (including power structure and feedback options), and electronic keying.
3. **Create a Motion Group** in the Controller Organizer and set the Coarse Update Period.
4. **Create an axis** (`AXIS_CIP_DRIVE`) and assign it to the Motion Group.
5. **Associate the axis** with the drive module and channel in the drive's Associated Axes tab.
6. **Configure the motor**: pick the catalog number from the motor database, or enter nameplate data for custom motors.
7. **Configure scaling**: set units, conversion constant, travel limits, and unwind for rotary axes.
8. **Run hookup tests**: motor and feedback polarity, marker detection, and commutation.
9. **Autotune** the axis, then verify motion with Motion Direct Commands.
10. **Set fault actions, limits, and homing behavior**, then test faults before running production logic.

#### Axis Scaling

Scaling converts feedback counts into engineering units. The Conversion Constant is the number of feedback counts per position unit.

$$K_{conv} = \frac{N_{counts/rev}}{D_{units/rev}}$$

**Example:** A ballscrew has a 10 mm lead and the motor feedback provides $2^{20}$ counts per revolution. The motor is directly coupled to the screw.

$$K_{conv} = \frac{1{,}048{,}576}{10} = 104{,}857.6 \text{ counts/mm}$$

The command resolution is $1/104{,}857.6 \approx 9.5 \times 10^{-6}$ mm. Actual positioning accuracy is limited by mechanics (backlash, compliance, thermal growth) long before reaching this resolution.

For rotary axes that wrap, **Position Unwind** sets the number of position units per revolution of the unwind range (for example, 360 degrees for a rotary table).

---

### Motion Instruction Set

Motion instructions use a `MOTION_INSTRUCTION` control tag to hold status bits such as `.EN`, `.DN`, `.ER`, `.PC`, and `.IP`. Availability and parameter lists vary by revision, so confirm in the Logix 5000 Motion Instructions reference.

| Category | Instructions | Purpose |
| --- | --- | --- |
| Axis state | MSO, MSF, MASD, MASR, MAFR | Servo on, servo off, shutdown, shutdown reset, fault reset |
| Motion control | MAH, MAJ, MAM, MAS, MCD, MRP | Home, jog, move, stop, change dynamics, redefine position |
| Gearing and camming | MAG, MCG, MAPC, MATC, MAOC, MDOC | Gear, change gear, position cam, time cam, output cam, disarm output cam |
| Event | MAW, MDW, MAR, MDR | Arm and disarm watch position, arm and disarm registration |
| Group | MGS, MGSD, MGSR, MGSP | Group stop, group shutdown, group shutdown reset, group strobe position |
| Coordinated | MCLM, MCCM, MCS, MCSD, MCSR, MCT | Linear and circular moves, coordinated stop, shutdown, reset, transform |
| Tuning and diagnostics | MAAT, MRAT, MAHD, MRHD | Apply and run autotune, apply and run hookup diagnostic |
| Direct drive | MDO, MDF | Motion direct drive on and off, used with Torque or Velocity loops |

#### Axis States

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting: MSO
    Starting --> Running: Loops closed and drive enabled
    Running --> Stopping: MSF or MAS stop with servo off
    Stopping --> Stopped: Motion complete
    Running --> Faulted: Axis fault detected
    Stopped --> Faulted: Fault detected
    Faulted --> Stopped: MAFR and cause cleared
    Running --> Shutdown: MASD
    Faulted --> Shutdown: MASD
    Shutdown --> Stopped: MASR
```

The axis must be in the Running state (servo on, loops closed) before motion instructions such as MAM, MAJ, and MAG will execute. In the Stopped, Faulted, and Shutdown states, those instructions typically return an error.

#### Useful Axis Status Members

These members are typical of `AXIS_CIP_DRIVE`. Exact names and availability vary by revision, so confirm in the tag browser.

| Member | Meaning |
| --- | --- |
| `ActualPosition` | Position measured from feedback, in position units |
| `CommandPosition` | Position commanded by the planner |
| `ActualVelocity` | Velocity measured from feedback |
| `PositionError` | Command minus actual position (following error) |
| `ServoActionStatus` | The axis has servo action (loops closed) |
| `DriveEnableStatus` | The drive power stage is enabled |
| `ShutdownStatus` | The axis is in the Shutdown state |
| `HomedStatus` | The axis has a valid home reference |
| `MoveStatus` | A move is in progress |
| `AxisFault` | Summary or detail of the axis faults |

---

### Complete Example

**Scenario:** A single-axis linear positioner (ballscrew, 10 mm lead, direct drive) driven by a Kinetix 5500 on EtherNet/IP. The program enables the axis, homes it, and then moves between two positions on a command, with a fault reset path.

#### Tag Plan

| Tag | Data Type | Purpose |
| --- | --- | --- |
| `Axis1` | `AXIS_CIP_DRIVE` | Axis tag associated with the Kinetix drive |
| `Axis1_MSO` | `MOTION_INSTRUCTION` | Servo on control |
| `Axis1_MSF` | `MOTION_INSTRUCTION` | Servo off control |
| `Axis1_MAH` | `MOTION_INSTRUCTION` | Home control |
| `Axis1_MAM` | `MOTION_INSTRUCTION` | Move control |
| `Axis1_MAS` | `MOTION_INSTRUCTION` | Stop control |
| `Axis1_MAFR` | `MOTION_INSTRUCTION` | Fault reset control |
| `Cmd_Enable`, `Cmd_Home`, `Cmd_GoA`, `Cmd_GoB`, `Cmd_Stop`, `Cmd_Reset` | `BOOL` | Operator or HMI commands |
| `Pos_A`, `Pos_B` | `REAL` | Target positions in mm |
| `Spd`, `Acc`, `Dec` | `REAL` | Speed (mm/s), acceleration and deceleration (mm/s²) |
| `Seq` | `DINT` | Sequence step |

#### Structured Text

```text
// Fault reset
IF Cmd_Reset AND Axis1.AxisFault <> 0 AND NOT Axis1_MAFR.IP THEN
    MAFR(Axis1, Axis1_MAFR);
END_IF;

// Servo on / off
IF Cmd_Enable AND NOT Axis1.ServoActionStatus AND NOT Axis1_MSO.IP THEN
    MSO(Axis1, Axis1_MSO);
ELSIF NOT Cmd_Enable AND Axis1.ServoActionStatus AND NOT Axis1_MSF.IP THEN
    MSF(Axis1, Axis1_MSF);
END_IF;

// Simple sequence, only runs while the servo is on and no fault is present
IF Axis1.ServoActionStatus AND Axis1.AxisFault = 0 THEN
    CASE Seq OF
        0:  // Idle, wait for command
            IF Cmd_Home AND NOT Axis1.HomedStatus THEN
                Seq := 10;
            ELSIF Cmd_GoA AND Axis1.HomedStatus THEN
                Seq := 20;
            ELSIF Cmd_GoB AND Axis1.HomedStatus THEN
                Seq := 30;
            END_IF;

        10: // Home
            IF NOT Axis1_MAH.IP AND NOT Axis1_MAH.DN THEN
                MAH(Axis1, Axis1_MAH);
            ELSIF Axis1_MAH.DN THEN
                Seq := 0;
            END_IF;

        20: // Absolute move to A
            IF NOT Axis1_MAM.IP AND NOT Axis1_MAM.DN THEN
                MAM(Axis1, Axis1_MAM,
                    0,          // Move type: absolute
                    Pos_A,      // Position (mm)
                    Spd, 0,     // Speed, units: units per second
                    Acc, 0,     // Accel, units: units per second squared
                    Dec, 0,     // Decel, units: units per second squared
                    0,          // Profile: trapezoidal
                    50, 50, 0,  // Accel jerk, decel jerk, jerk units (used by S-curve)
                    0, 0,       // Merge disabled, merge speed
                    0, 0, 0,    // Lock position, lock direction, event distance
                    0);         // Calculated data
            ELSIF Axis1_MAM.DN THEN
                Seq := 0;
            END_IF;

        30: // Absolute move to B (same pattern)
            IF NOT Axis1_MAM.IP AND NOT Axis1_MAM.DN THEN
                MAM(Axis1, Axis1_MAM, 0, Pos_B, Spd, 0, Acc, 0, Dec, 0,
                    0, 50, 50, 0, 0, 0, 0, 0, 0, 0);
            ELSIF Axis1_MAM.DN THEN
                Seq := 0;
            END_IF;
    END_CASE;
END_IF;

// Stop on command
IF Cmd_Stop AND NOT Axis1_MAS.IP THEN
    MAS(Axis1, Axis1_MAS, 0, 1, 500, 0, 0, 0, 0);   // Stop all motion, change decel to 500 units/s^2
    Seq := 0;
END_IF;
```

Structured Text evaluates a motion instruction every time execution reaches it, unlike ladder logic, where the instruction triggers on a rung transition. The `.IP` and `.DN` guards above prevent the instruction from retriggering each scan. The control bits `.DN` and `.IP` must also be cleared between commands, for example by resetting the command bit or by using the `.PC` bit with a one-shot. The positional parameter order and enumerations shown are representative, so confirm them in the instruction reference for your revision before use.

**Output**

| Condition | Observable result |
| --- | --- |
| `Cmd_Enable` set, no faults | `ServoActionStatus` becomes 1 and the motor holds position. |
| `Cmd_Home` set | The axis runs the configured homing sequence, `HomedStatus` becomes 1, and `Axis1_MAH.DN` sets. |
| `Cmd_GoA` set after homing | `Axis1_MAM.IP` is 1 during motion, and `.DN` sets when the move completes. `ActualPosition` approaches `Pos_A`. |
| Axis fault occurs | `AxisFault` becomes nonzero, the configured fault action runs, and the `Faulted` state blocks further moves until `MAFR` clears it. |
| `Cmd_Stop` set | The axis decelerates at the stop rate and the sequence returns to idle. |

---

### Sizing and Performance Calculations

#### Torque During Acceleration

$$T_{peak} = (J_{motor} + J_{load,refl}) \cdot \alpha + T_{friction} + T_{external}$$

where $\alpha$ is angular acceleration in rad/s², and reflected load inertia for a linear mass on a screw of lead $p$ (m/rev) is:

$$J_{mass} = m \left(\frac{p}{2\pi}\right)^2$$

**Example:** A 40 kg carriage on a 10 mm lead screw, screw inertia $0.8 \times 10^{-4}$ kg·m², motor rotor inertia $1.0 \times 10^{-4}$ kg·m², accelerating to 3000 rpm in 0.1 s, friction torque 0.1 N·m.

$$J_{mass} = 40 \left(\frac{0.010}{2\pi}\right)^2 \approx 1.01 \times 10^{-4} \text{ kg·m}^2$$



$$J_{load} \approx 1.01 \times 10^{-4} + 0.8 \times 10^{-4} = 1.81 \times 10^{-4} \text{ kg·m}^2$$



$$\alpha = \frac{2\pi \cdot (3000/60)}{0.1} \approx 3142 \text{ rad/s}^2$$



$$T_{accel} = (1.0 \times 10^{-4} + 1.81 \times 10^{-4}) \cdot 3142 \approx 0.88 \text{ N·m}$$



$$T_{peak} \approx 0.88 + 0.10 = 0.98 \text{ N·m}$$

Linear speed at 3000 rpm is $3000/60 \times 0.010 = 0.5$ m/s. The load-to-motor inertia ratio is about 1.8:1. Many servo applications aim for a ratio below roughly 10:1 for good tunability, but acceptable ratios depend on the drive, feedback resolution, and mechanical stiffness. [Inference] This is a general guideline. Always confirm with the motor and drive manufacturer's sizing software, including RMS torque, peak torque, bus power, and regenerative energy.

#### Following Error

For a position loop that behaves as a proportional gain $K_{pp}$ (1/s) with no velocity feedforward, the steady-state following error at constant velocity is:

$$E_f = \frac{v}{K_{pp}}$$

With a position loop bandwidth of 20 Hz, $K_{pp} \approx 2\pi \cdot 20 \approx 125.7$ 1/s, so at 100 mm/s:

$$E_f \approx \frac{100}{125.7} \approx 0.80 \text{ mm}$$

Enabling **velocity feedforward** removes most of this error during constant-velocity motion, which is one of the main reasons coordinated and camming applications use feedforward. Actual relationships between configured bandwidth and $K_{pp}$ vary by platform. [Inference] The formula is a conceptual model for design discussion.

#### Network Bandwidth Estimate

$$BW \approx \frac{N_{axes} \cdot (S_{c2d} + S_{d2c}) \cdot 8}{T_{coarse}}$$

For 16 axes with illustrative 200-byte packets in each direction at a 4 ms coarse update period:

$$BW \approx \frac{16 \cdot 400 \cdot 8}{0.004} = 12.8 \text{ Mbps}$$

The packet sizes here are illustrative, and real CIP Motion packet sizes depend on the axis configuration and connection format. [Unverified] for specific drives. The result shows why motion traffic belongs on a well-designed, preferably dedicated, 100 Mbps or faster network.

---

### Tuning

#### Autotune Procedure

1. Complete the motor and feedback hookup tests so that polarity and commutation are correct.
2. Verify that the axis moves freely and safely in both directions, with travel limits configured.
3. Run the autotune (MAAT and MRAT instructions, or the Autotune tab on the Axis Properties dialog). Select the application type and loop response (low, medium, or high bandwidth, depending on the options your drive offers).
4. Review the resulting gains, load ratio, and system inertia estimates.
5. Test representative moves at full speed and acceleration, and look at following error, overshoot, and audible noise.
6. Adjust filters, bandwidth, and feedforward if needed, then store the final parameters in the project.

#### Typical Tuning Parameters

| Parameter | Effect | Typical consideration |
| --- | --- | --- |
| Position loop bandwidth | Stiffness and tracking of position | Limited by velocity loop bandwidth and mechanics |
| Velocity loop bandwidth | Response to velocity disturbances | Limited by torque loop, feedback resolution, and resonance |
| Integrator bandwidth / hold | Eliminates steady-state error | Excessive integral action causes overshoot |
| Velocity feedforward | Reduces following error in motion | Important for tracking and camming |
| Acceleration feedforward | Compensates for inertial torque | Requires accurate inertia values |
| Torque low-pass filter | Reduces high-frequency noise | Adds phase lag, which reduces stability margin |
| Notch filter | Suppresses a mechanical resonance | Requires the right frequency and depth |
| Load ratio / inertia | Autotune scaling | Must be set correctly, or gains will be wrong |

**Practical tips**

- Mechanical resonance (coupling compliance, belt stretch, and structural flex) usually limits achievable bandwidth. Fix the mechanics first where possible.
- Increase gains gradually, and stop when oscillation or audible buzzing appears.
- Re-tune after any change to mass, gearing, couplings, or product load.
- Some Kinetix drives offer adaptive or notch auto-configuration features. Treat these as aids, and verify behavior across the full operating range.

---

### Homing and Position Reference

Homing establishes the relationship between feedback counts and machine position. The **MAH** instruction runs the homing sequence configured in the Axis Properties Homing tab.

| Homing Mode | How it works | Notes |
| --- | --- | --- |
| Active, Home Switch | Moves until a switch is found, then sets the reference | Needs a reliable switch input |
| Active, Marker (encoder index) | Uses the encoder marker pulse | Good repeatability, depends on feedback type |
| Active, Switch then Marker | Uses a switch for coarse location and a marker for precision | Common for incremental encoders |
| Active, Immediate | Sets the current position as home | Useful for absolute systems already referenced |
| Passive | Sets home on an externally triggered event while the axis is moved by other means | Used when another device moves the axis |
| Absolute feedback | The reference is retained in the feedback device | Requires a multi-turn absolute encoder, and an initial reference procedure |

Define **travel limits** (hardware or software) and verify them before running motion in production.

---

### Gearing, Camming, and Coordinated Motion

#### Gearing (MAG)

An electronic gear locks a slave axis to a master with a ratio $R$:

$$\theta_{slave} = R \cdot \theta_{master}$$

The master can be a physical axis, a virtual axis, or a feedback-only axis. The ratio can be changed on the fly with MCG, and the slave's dynamics (clutch ramp) control how smoothly it engages.

#### Camming (MAPC, MATC, MAOC)

A **position cam** defines slave position as a function of master position. A **time cam** defines slave position as a function of time. A cam is stored as a `CAM` array of points, which can be built in the Cam Profile Editor or computed in logic. Typical uses: flying shears, rotary knives, packaging motions, and indexers. **Output cams** (MAOC) trigger digital outputs at defined master positions, using drive-level outputs for precision.

#### Coordinated Motion (MCLM, MCCM, MCS, MCT)

Coordinate systems group axes into Cartesian, articulated, delta, or SCARA kinematic models. A coordinate system tag (`COORDINATE_SYSTEM`) lets the controller plan linear and circular paths with blended segments. Kinematics support is licensed or feature-limited on some controller families, so verify availability.

---

### Network Design for CIP Motion

#### Topologies

| Topology | Description | Considerations |
| --- | --- | --- |
| Linear (daisy chain) | Drive to drive through dual-port drives | Simple and low cost, but a device or cable failure breaks the chain beyond it. |
| Device Level Ring (DLR) | Ring of dual-port devices with a ring supervisor | Fast recovery from a single break. Recovery time must fit the application, and it is typically specified in the low millisecond range. [Unverified] for any given supervisor and device mix. |
| Star | Each drive connects to a managed switch | Easy diagnostics, with a managed switch as a central point of failure. |

#### Design Guidelines

- Use **managed, industrial switches** with PTP support (boundary clock or transparent clock) where CIP Sync accuracy is critical. Non-PTP-aware switches in a motion path can add timing variation.
- Prefer a **dedicated motion subnet or VLAN**, separated from enterprise and HMI traffic, or apply QoS (DSCP) if traffic is shared.
- Use **100 Mbps full duplex** or faster, with auto-negotiation settings consistent on both ends.
- Keep the **hop count** and the number of cascaded drives within the manufacturer's recommended limits.
- Configure **IGMP snooping** and a querier if multicast traffic is present, so that multicast frames do not flood every port.
- Use shielded Ethernet cables suited to the environment, and keep them away from motor power cables where practical.
- Check that the **Ethernet bridge or controller port** has enough connection and throughput capacity for the total number of axes.

#### Controller Capacity

Axis capacity depends on controller family, coarse update period, and the axis types and features (camming, coordinated motion, and so on). Published capacity tables from the manufacturer, rather than rules of thumb, should drive the controller selection. Add margin for task execution time, other communications load, and future expansion.

---

### Safety Features

Kinetix drives offer different levels of safety capability by model.

| Safety Function | Description | Availability |
| --- | --- | --- |
| Safe Torque Off (STO) | Removes torque-producing power from the motor | Common on current Kinetix drives, hardwired or networked, by model |
| Safe Stop 1 (SS1), Safe Stop 2 (SS2) | Controlled stop followed by torque removal or safe operating stop | Available on drives with integrated safety options |
| Safely-Limited Speed (SLS), Safe Direction (SDI) | Monitors speed or direction against a limit | Depends on model and safety option |
| Safe Brake Control (SBC) | Controls and monitors holding brakes safely | Depends on model |

Safety functions use **CIP Safety** or hardwired safety inputs. They must be validated according to the machine's risk assessment and the applicable standards (for example, ISO 13849-1 and IEC 62061), with the safety configuration signature and safety network number managed properly. Standard motion instructions are not safety functions, and a standard axis fault action must not be relied upon for a safety-rated stop.

---

### Faults, Diagnostics, and Troubleshooting

#### Fault Action Configuration

Each axis fault can be mapped to a **fault action** in Axis Properties. The following options are typical.

| Action | Behavior |
| --- | --- |
| Ignore | No response. This is not recommended for serious faults. |
| Alarm | Reports the condition without stopping |
| Minor Fault | Sets a minor fault bit, and logic decides what to do |
| Stop Planner | The motion planner stops commanded motion at the configured rate |
| Stop Drive | The drive stops the motor using its configured stopping action |
| Shutdown | The drive power stage is disabled, and a reset is required |

The actions available for a particular fault vary by drive model and axis configuration.

#### Common Problems

| Symptom | Likely Causes | Typical Resolution |
| --- | --- | --- |
| Drive module shows a connection fault | IP conflict, cabling, wrong electronic keying, firmware or AOP mismatch | Verify IP address, link status, keying settings, and compatible versions |
| Axis will not enable (MSO fails) | Drive not connected, axis not in a Motion Group, STO active, pending fault | Check connection status, STO and enable inputs, and axis faults |
| Excessive following error fault | Gains too low, mechanical binding, move dynamics too aggressive, torque limit reached | Reduce acceleration or speed, review tuning, check mechanics |
| Overspeed or runaway fault | Wrong feedback polarity, wrong motor data, bad commutation | Re-run hookup tests and verify motor and feedback configuration |
| Feedback loss or encoder fault | Cable damage, connector problem, noise | Inspect the cable and shield, check the connector, and verify grounding |
| Bus overvoltage | Excess regenerative energy | Add or resize the shunt or regenerative capacity, and soften decelerations |
| Overcurrent or drive overload | Undersized drive or motor, jam, short circuit | Verify sizing, check wiring and mechanics |
| Motor buzzing or oscillating | Gains too high, resonance, wrong inertia estimate | Lower bandwidth, apply a notch filter, correct the load ratio |
| Intermittent motion jitter | Network congestion, non-PTP-aware switch, coarse update too short | Isolate motion traffic, review switch configuration, lengthen the coarse update |
| Axis not homed after power-up | Incremental feedback, no absolute reference | Run the homing sequence or use an absolute feedback device |

#### Troubleshooting Flow

```mermaid
flowchart TD
    A[Axis will not move] --> B{Drive connection healthy?}
    B -- No --> C[Check IP, cabling, keying, firmware and AOP compatibility]
    B -- Yes --> D{Axis in Motion Group and configured?}
    D -- No --> E[Assign axis to Motion Group and associate with drive]
    D -- Yes --> F{Axis faulted?}
    F -- Yes --> G[Read fault code, correct cause, run MAFR]
    F -- No --> H{Servo on? ServoActionStatus = 1}
    H -- No --> I[Check STO, enable inputs, run MSO]
    H -- Yes --> J{Instruction error on motion command?}
    J -- Yes --> K[Check instruction parameters, axis state, and dynamics limits]
    J -- No --> L[Check scaling, travel limits, tuning, and mechanics]
```

#### Diagnostic Tools

- **Axis Properties dialogs** (Status, Faults and Alarms, Tuning, Hookup).
- **Module Properties** for drive connection status and extended error codes.
- **Motion Direct Commands** for manual jog and move tests without writing logic.
- **Trending** (controller trends, or the drive's built-in scope in Studio 5000 where available) to capture command and actual position, velocity, current, and following error.
- **GSV and SSV** instructions for reading and writing axis attributes from logic.
- Drive display or web page, where available, for local fault code readout.

---

### Best Practices

- Install compatible versions of the controller firmware, Studio 5000, Add-On Profile, and drive firmware, and record them for the project.
- Size the motor and drive with the manufacturer's sizing software, using real mechanical data, and include margin.
- Start commissioning with hookup tests and low-speed, low-torque moves, with the mechanics free of hazards.
- Set sensible **travel limits, torque limits, and fault actions** before any high-speed test.
- Use **absolute feedback** where re-homing after power loss is unacceptable.
- Minimize the **Coarse Update Period** only as far as the application needs, because shorter periods increase CPU and network load.
- Keep motion on a **managed, segregated network** and verify the switch configuration (QoS, IGMP, PTP).
- Document **tuning parameters and axis scaling** so that replacements can be commissioned consistently.
- Gate motion logic on **axis status** (servo on, no fault, homed) instead of assuming the previous command succeeded.
- Validate all **safety functions** independently of the motion program.
- Test **fault recovery paths** (cable disconnect, STO trip, overtravel) before handover.

---

### Comparison with Other Motion Interfaces

| Interface | Command type | Strengths | Limitations |
| --- | --- | --- | --- |
| CIP Motion (Integrated Motion on EtherNet/IP) | Digital, time-stamped, cyclic | One network for control, I/O, safety, and motion, plus standard Ethernet infrastructure and diagnostics | Needs a properly designed network, with compatible controller and drive versions |
| SERCOS (SERCOS III on older Kinetix 6000-class systems) | Digital, deterministic | Mature, deterministic ring or line | Separate network type and cabling, less common in new Rockwell designs |
| Analog (±10 V) with encoder feedback | Analog velocity or torque | Simple and well understood | Wiring-heavy, noise-sensitive, limited diagnostics |
| Pulse and direction | Digital steps | Simple for stepper-style positioning | No closed-loop information in the command path, limited coordination |

---

**Conclusion**

CIP Motion places trajectory planning in the Logix controller and the fast control loops in the Kinetix drive, linked by time-stamped, cyclic messages over standard EtherNet/IP and kept coherent by CIP Sync. This architecture lets one network carry motion, I/O, configuration, diagnostics, and safety, and it scales from single-axis machines to complex multi-axis systems with gearing, camming, and coordinated motion. Reliable results depend on correct drive and motor selection, proper scaling and tuning, a well-designed network, compatible software and firmware versions, and clearly defined fault and safety behavior.

**Next Steps**

- Commission one Kinetix axis on a bench: add the drive, create a Motion Group and axis, run the hookup tests, autotune, and exercise it with Motion Direct Commands.
- Practice sizing a real mechanism (ballscrew, belt, or rotary table) using both hand calculations and the manufacturer's sizing software, and compare the results.
- Build a state-machine program that handles enable, homing, moves, stops, and fault recovery with proper status gating.
- Design a motion network for a multi-axis machine, including topology, switch configuration, and bandwidth estimates.

**Related Topics**

- Studio 5000 Motion Group and Axis Configuration
- Motion Instruction Set Reference (MAM, MAJ, MAS, MAG, MAPC)
- Servo Tuning and Loop Bandwidth
- Motor Sizing and Inertia Matching
- Homing Methods and Absolute Feedback
- Electronic Gearing and Cam Profile Design
- Coordinated Motion and Kinematics
- CIP Sync and IEEE 1588 Time Synchronization
- Device Level Ring (DLR) and EtherNet/IP Network Design
- CIP Safety and Integrated Safety on Kinetix Drives
- Kinetix 5500 and 5700 Hardware Installation and Wiring
- Motion Fault Handling and Diagnostics