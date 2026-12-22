## PLCopen Motion Control


### Overview

**PLCopen Motion Control** is a vendor-independent specification of standardized function blocks (FBs) for programming motion tasks in IEC 61131-3 environments. It is maintained by the PLCopen organization and defines a common set of blocks (`MC_Power`, `MC_MoveAbsolute`, `MC_GearIn`, `MC_CamIn`, and others), a shared **axis state machine**, and uniform **command-handshake semantics**. A motion program written against the specification can be understood, reviewed, and (within limits) ported across controller families, because the programmer describes *what motion is required* while the vendor runtime handles trajectory generation, drive communication, and real-time interpolation.

In Cyber-Physical Systems (CPS) and Industry 4.0, motion control is where digital logic becomes precise physical movement: packaging machines, CNC and robotics, converting lines, pick-and-place, and flying-saw or labeling applications. The standardized interface supports modular machine design, reusable equipment modules, simulation and virtual commissioning, and consistent exposure of axis data (position, torque, following error) to higher-level systems.

Motion FBs run inside the PLC **scan or motion-task cycle**. An FB is evaluated when called, its inputs are sampled at defined times (typically on the rising edge of `Execute`), and the vendor motion runtime converts accepted commands into cyclic setpoints for the drive. An FB that is not called in a cycle does not update its outputs.

**Key Points**

- The specification standardizes **FB interfaces and behavior**, while profile generation, interpolation, drive communication, and tuning remain vendor-specific.
- Every axis is represented by an `AXIS_REF` and follows a standardized **state machine** (Disabled, Standstill, Homing, DiscreteMotion, ContinuousMotion, SynchronizedMotion, Stopping, ErrorStop).
- Commands use **`Execute`** (rising-edge triggered) or **`Enable`** (level triggered) inputs, with a consistent set of status outputs (`Done`, `Busy`, `Active`, `CommandAborted`, `Error`, `ErrorID`).
- Commands interact through **buffer modes** that define whether a new command aborts, queues behind, or blends with the current one.
- The specification is organized in parts (basic FBs, extensions, user guidelines, coordinated motion, homing, and others). The part numbering and the scope of each edition have changed over time, so check the current PLCopen documents [Unverified for any specific edition].
- Vendor implementations differ in supported FBs, parameter data types, units, buffer-mode coverage, and online behavior. Verify against the target platform documentation.

---

### Architecture and Scope

#### Layered View

```mermaid
flowchart TD
    A[Application program: IEC 61131-3 logic, sequences, state machines] --> B[PLCopen MC function blocks: MC_Power, MC_MoveAbsolute, MC_GearIn, MC_CamIn]
    B --> C[Vendor motion runtime: axis state machine, trajectory generator, interpolator, cam and gear engines]
    C --> D[Cyclic setpoints: position, velocity, or torque plus control word]
    D --> E[Fieldbus or drive interface: EtherCAT, PROFINET IRT, SERCOS III, CIP Motion, CANopen]
    E --> F[Servo drive: position, velocity, and current loops]
    F --> G[Motor and mechanics]
    G --> H[Encoder feedback]
    H --> F
    H --> C
```

| Layer | Responsibility | Standardized by PLCopen? |
| --- | --- | --- |
| **Application logic** | Sequencing, recipes, interlocks, operator commands | No (user code) |
| **MC function blocks** | Command interface and axis behavior | **Yes** |
| **Motion runtime** | Profile generation, interpolation, synchronization | Behavior described, implementation not |
| **Fieldbus and drive profile** | Cyclic exchange with drives | No (separate standards, such as CiA 402 and PROFIdrive) |
| **Drive control loops** | Current, velocity, and position regulation | No |

#### Specification Parts (Conceptual Overview)

| Part | Typical content | Notes |
| --- | --- | --- |
| **Basic function blocks** | Administrative blocks and single-axis motion (power, move, halt, stop, velocity, home, gear, cam, phasing) | Core of most implementations |
| **Extensions** | Superimposed motion, torque control, profile blocks, touch probe, digital cam switch | Support varies by vendor |
| **User guidelines** | Application practices and examples | Informative |
| **Coordinated motion** | Axis groups, linear and circular interpolation, kinematic transformations, conveyor and rotary-table tracking | Used for robotics, gantries, and CNC-like tasks |
| **Homing procedures** | Standardized homing procedures as FBs | Block names and details vary [Unverified for exact FB names] |
| **Fluid power extensions** | Hydraulic and pneumatic axis control | Niche, limited tool support |

Editions merged some earlier parts, and conformance levels exist for testing implementations. Claims of "PLCopen compliance" should be checked against the specific blocks and the version tested [Unverified for any given vendor].

---

### Core Concepts

#### Axis Reference and Units

Each physical or virtual axis is identified by a variable of type `AXIS_REF`, passed to FBs through a `VAR_IN_OUT` input named `Axis` (or `Master` and `Slave` for multi-axis blocks). The `AXIS_REF` is a handle to the axis configuration and runtime data maintained by the controller. Its internal structure is vendor-defined.

| Concept | Description |
| --- | --- |
| **Real axis** | Mapped to a physical drive and motor |
| **Virtual axis** | Software-only axis, used as a **master** for synchronization (for example a virtual machine master) or for simulation |
| **Axis group** | Collection of axes moved together under coordinated motion (`AXES_GROUP_REF`) |
| **User units** | Position, velocity, and acceleration are expressed in application units (mm, degrees, revolutions), scaled in the axis configuration |

Position and velocity inputs are typically `LREAL` in the standard. Unit interpretation is configured per axis, so the same numeric value means different things on different axes.

The position resolution of a linear axis with feed $p$ per output revolution, encoder resolution $N$ counts per motor revolution, and gear ratio $i$ (motor revolutions per output revolution) is:

$$\Delta x = \frac{p}{N \cdot i}$$

**Example**: $p = 10\ \text{mm}$, $N = 2^{20} = 1{,}048{,}576$ counts per revolution, and $i = 1$ give $\Delta x \approx 9.5\times10^{-6}\ \text{mm}$. Practical accuracy is dominated by mechanics, thermal effects, and control quality rather than encoder resolution.

#### Execute and Enable Interfaces

| Input type | Behavior | Used by |
| --- | --- | --- |
| **`Execute`** | The command starts on the **rising edge**. Parameters are sampled at that moment. A new rising edge is needed to apply new values | Motion commands (`MC_MoveAbsolute`, `MC_Home`, `MC_Halt`, and others) |
| **`Enable`** | The block is active **while TRUE**. Values are updated continuously | `MC_Power`, `MC_ReadActualPosition`, `MC_ReadStatus`, `MC_ReadParameter` |

#### Standard Output Semantics

| Output | Meaning |
| --- | --- |
| **`Done`** | The command completed successfully (for example, target position reached) |
| **`Busy`** | The block is working (set at the rising edge of `Execute`, until `Done`, `CommandAborted`, or `Error`) |
| **`Active`** | The block currently controls the axis (relevant when commands are buffered or aborted) |
| **`CommandAborted`** | The command was aborted by another command |
| **`Error`** | An error occurred in the block (invalid parameter, wrong axis state, and similar) |
| **`ErrorID`** | Error code (vendor-specific values, sometimes with a standardized core set) |
| **`Valid`** | For `Enable`-type blocks, the output values are valid |

The handshake rules:

- `Done`, `CommandAborted`, and `Error` are **mutually exclusive terminal outputs** for one command.
- A terminal output is held TRUE while `Execute` remains TRUE, and is cleared when `Execute` falls. Each terminal output is guaranteed to be TRUE for at least one cycle, even when `Execute` drops early.
- Commands from different FB instances to the same axis interact through the axis state machine and buffer mode, not through the FBs themselves.

```text
Execute          ___|‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾|___________
Busy             ___|‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾|_________________
Active           ___|‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾|_________________
Done             ___________________|‾‾‾‾‾‾‾‾|________
                    ^ start          ^ target  ^ Execute low clears Done
                      reached
```

**Key Points**

- Parameters latched at the rising edge are **not** re-read while the command runs. Changing `Position` mid-move has no effect until `Execute` is re-triggered (or until the block is retriggered per its specification).
- Always **call every FB instance every cycle**, so edge detection and handshake outputs update correctly.
- Use **one FB instance per command** (or per command type per axis), because each instance stores edge and state information.

#### FB Errors vs. Axis Errors

| Error class | Cause | Effect |
| --- | --- | --- |
| **Function block error** | Illegal parameter or illegal command in the current axis state (for example commanding motion on a disabled axis) | The FB's `Error` output is set, and the axis state generally does not change |
| **Axis error** | Drive fault, following-error limit, hardware limit, encoder fault, or fieldbus failure | The axis enters **ErrorStop**, and `MC_ReadAxisError` reports the code |

Leaving ErrorStop requires `MC_Reset` after the cause is cleared.

---

### The Axis State Machine

The state diagram constrains which commands are legal and how commands transition the axis. Each axis is in exactly one state at any time.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill: MC_Power Enable and Status
    Standstill --> Disabled: MC_Power disabled
    Standstill --> Homing: MC_Home
    Homing --> Standstill: Homing done
    Standstill --> DiscreteMotion: MC_MoveAbsolute, MC_MoveRelative, MC_MoveAdditive
    DiscreteMotion --> Standstill: Target reached
    Standstill --> ContinuousMotion: MC_MoveVelocity
    ContinuousMotion --> Standstill: MC_Halt done
    Standstill --> SynchronizedMotion: MC_GearIn, MC_CamIn
    SynchronizedMotion --> Standstill: MC_GearOut, MC_CamOut, MC_Halt done
    DiscreteMotion --> Stopping: MC_Stop
    ContinuousMotion --> Stopping: MC_Stop
    SynchronizedMotion --> Stopping: MC_Stop
    Stopping --> Standstill: Stop done and Execute low
    DiscreteMotion --> ErrorStop: Axis error
    ContinuousMotion --> ErrorStop: Axis error
    SynchronizedMotion --> ErrorStop: Axis error
    Standstill --> ErrorStop: Axis error
    ErrorStop --> Standstill: MC_Reset and Power enabled
    ErrorStop --> Disabled: MC_Reset and Power disabled
```

The diagram shows a simplified subset. The specification defines additional transitions, such as motion-to-motion transitions from `DiscreteMotion`, `ContinuousMotion`, and `SynchronizedMotion` when a new command aborts or blends with the active one, and a transition from most states to `Disabled` when power is removed. Consult the specification for the complete table.

| State | Meaning |
| --- | --- |
| **Disabled** | Power stage off, no motion commands accepted except `MC_Power` |
| **Standstill** | Powered, no motion command active, position control holding |
| **Homing** | A homing procedure is running |
| **DiscreteMotion** | Executing a position-targeted move (ends when the target is reached) |
| **ContinuousMotion** | Executing a velocity-targeted move (continues until another command) |
| **SynchronizedMotion** | Following a master by gear or cam |
| **Stopping** | `MC_Stop` is active (highest priority, rejects other motion commands while `Execute` is TRUE) |
| **ErrorStop** | An axis error stopped the axis. Only `MC_Reset` and administrative commands are accepted |

**Key Points**

- `MC_Stop` is the **highest-priority** motion command. While its `Execute` is TRUE, other motion commands on that axis are rejected, and the axis leaves `Stopping` only after the stop completes and `Execute` falls.
- `MC_Halt` brings the axis to standstill but, unlike `MC_Stop`, can be **aborted** by a new motion command.
- A motion command issued in an illegal state produces an FB `Error`, not a state change.

---

### Function Block Catalog

#### Administrative Blocks

| FB | Purpose |
| --- | --- |
| `MC_Power` | Enables or disables the power stage (`Enable`, `EnablePositive`, `EnableNegative`, outputs `Status`, `Valid`, `Error`) |
| `MC_Reset` | Clears axis errors and leaves ErrorStop |
| `MC_ReadStatus` | Reports the axis state (`ErrorStop`, `Disabled`, `Stopping`, `Standstill`, `DiscreteMotion`, `ContinuousMotion`, `SynchronizedMotion`, `Homing`) |
| `MC_ReadAxisError` | Reads the current axis error code |
| `MC_ReadActualPosition` | Reads the actual position |
| `MC_ReadActualVelocity` | Reads the actual velocity |
| `MC_ReadParameter`, `MC_ReadBoolParameter` | Reads standardized axis parameters |
| `MC_WriteParameter`, `MC_WriteBoolParameter` | Writes standardized axis parameters |
| `MC_SetPosition` | Redefines the axis position without moving (position offset) |
| `MC_SetOverride` | Scales velocity, acceleration, and jerk with override factors |

#### Single-Axis Motion Blocks

| FB | Purpose | Axis state during motion |
| --- | --- | --- |
| `MC_Home` | Runs the axis's configured homing procedure and sets the reference position | Homing |
| `MC_MoveAbsolute` | Moves to an absolute position | DiscreteMotion |
| `MC_MoveRelative` | Moves a distance relative to the position at the rising edge of `Execute` | DiscreteMotion |
| `MC_MoveAdditive` | Moves a distance relative to the **previous commanded target** | DiscreteMotion |
| `MC_MoveSuperimposed` | Adds a move on top of an ongoing motion | Stays in current state |
| `MC_MoveVelocity` | Runs at constant velocity until stopped or replaced | ContinuousMotion |
| `MC_MoveContinuousAbsolute`, `MC_MoveContinuousRelative` | Moves to a position, then continues at a given end velocity | Discrete, then Continuous |
| `MC_Halt` | Decelerates to standstill (abortable) | Standstill after completion |
| `MC_Stop` | Decelerates to standstill (non-abortable while active) | Stopping |
| `MC_HaltSuperimposed` | Halts only the superimposed component | Current state |
| `MC_TorqueControl` | Applies torque or force control | Vendor-dependent |
| `MC_PositionProfile`, `MC_VelocityProfile`, `MC_AccelerationProfile` | Follows a time-based profile table | DiscreteMotion or similar |

Support for the extension blocks varies widely. Check the vendor's FB list before designing around them [Unverified for any given toolchain].

#### Multi-Axis (Master-Slave) Blocks

| FB | Purpose |
| --- | --- |
| `MC_GearIn` | Electronic gearing: slave follows master with ratio $N/D$ |
| `MC_GearInPos` | Gearing with a defined **synchronization position** (the slave reaches a given relative position at a given master position) |
| `MC_GearOut` | Disengages gearing |
| `MC_CamTableSelect` | Selects and configures the cam table, master, and slave |
| `MC_CamIn` | Engages the cam relationship |
| `MC_CamOut` | Disengages the cam |
| `MC_PhasingAbsolute`, `MC_PhasingRelative` | Shifts the phase of the slave relative to the master |
| `MC_CombineAxes` | Slave position as the sum or difference of two masters |

#### Probe and Output-Timing Blocks

| FB | Purpose |
| --- | --- |
| `MC_TouchProbe` | Captures axis position on a trigger event (registration mark, product edge) using hardware latching where available |
| `MC_AbortTrigger` | Aborts a pending touch probe |
| `MC_DigitalCamSwitch` | Switches outputs as a function of axis position, with optional lead-time compensation |

Touch probes use drive or I/O hardware latching so that capture accuracy is independent of the PLC scan time. Software polling of a sensor in the scan loop has an uncertainty of up to one task period (see Timing).

---

### Motion Profiles and Dynamics

#### Command Parameters

| Parameter | Meaning |
| --- | --- |
| `Position` / `Distance` | Target position or distance |
| `Velocity` | Maximum (cruise) velocity |
| `Acceleration`, `Deceleration` | Ramp rates |
| `Jerk` | Rate of change of acceleration, which smooths the profile |
| `Direction` | For modulo (rotary) axes: positive, negative, shortest, or current direction |
| `BufferMode` | How the command combines with a running command |

Parameter limits are bounded by the axis configuration (drive and mechanical limits), and the effective limits are set by the **most restrictive** of command, axis, and override.

#### Trapezoidal Velocity Profile

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Trapezoidal Velocity Profile of a Point-to-Point Move (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Trapezoidal Velocity Profile of a Point-to-Point Move (svg_diagram)</text>
<line x1="80" y1="260" x2="700" y2="260" stroke="#000" stroke-width="2" />
<line x1="80" y1="260" x2="80" y2="50" stroke="#000" stroke-width="2" />
<text x="700" y="282" text-anchor="end" font-size="11">time t</text>
<text x="70" y="48" text-anchor="end" font-size="11">velocity v</text>
<polygon points="100,260 230,90 520,90 650,260" fill="#d6eaf8" stroke="#1b4f72" stroke-width="2" />
<line x1="230" y1="90" x2="230" y2="260" stroke="#555" stroke-dasharray="4,3" />
<line x1="520" y1="90" x2="520" y2="260" stroke="#555" stroke-dasharray="4,3" />
<line x1="80" y1="90" x2="230" y2="90" stroke="#555" stroke-dasharray="4,3" />
<text x="70" y="94" text-anchor="end" font-size="11">v</text>
<text x="165" y="195" text-anchor="middle" fill="#145a32">Accel (a)</text>
<text x="165" y="212" text-anchor="middle" font-size="10" fill="#145a32">T1 = v/a</text>
<text x="375" y="180" text-anchor="middle" fill="#1b4f72">Cruise at v</text>
<text x="375" y="198" text-anchor="middle" font-size="10" fill="#1b4f72">area under curve = distance D</text>
<text x="585" y="195" text-anchor="middle" fill="#6e2c00">Decel (d)</text>
<text x="585" y="212" text-anchor="middle" font-size="10" fill="#6e2c00">T3 = v/d</text>
<text x="165" y="278" text-anchor="middle" font-size="10">0 to T1</text>
<text x="375" y="278" text-anchor="middle" font-size="10">T1 to T1+T2</text>
<text x="585" y="278" text-anchor="middle" font-size="10">T1+T2 to T</text>
<text x="380" y="313" text-anchor="middle" font-size="11" fill="#555">With a jerk limit, the corners are rounded (S-curve), which lengthens the move slightly and reduces mechanical shock</text>
</svg>

For a move of distance $D$ with cruise velocity $v$, acceleration $a$, and deceleration $d$:

$$D_{acc} = \frac{v^2}{2a}, \qquad D_{dec} = \frac{v^2}{2d}, \qquad D_{cruise} = D - D_{acc} - D_{dec}$$

If $D_{cruise} \ge 0$ the profile is **trapezoidal**, with total time:

$$T = \frac{v}{a} + \frac{D_{cruise}}{v} + \frac{v}{d}$$

If $D_{cruise} < 0$ the cruise velocity is never reached and the profile is **triangular**, with peak velocity and time:

$$v_{pk} = \sqrt{\frac{2\,D\,a\,d}{a + d}}, \qquad T_{tri} = \frac{v_{pk}}{a} + \frac{v_{pk}}{d}$$

**Example**

Given $a = d = 5000\ \text{mm/s}^2$ and $v = 1000\ \text{mm/s}$:

- For $D = 500\ \text{mm}$: $D_{acc} = D_{dec} = 100\ \text{mm}$, $D_{cruise} = 300\ \text{mm}$, so $T = 0.2 + 0.3 + 0.2 = 0.7\ \text{s}$.
- For $D = 100\ \text{mm}$: $D_{acc} + D_{dec} = 200\ \text{mm} > D$, so the profile is triangular with $v_{pk} \approx 707\ \text{mm/s}$ and $T_{tri} \approx 0.283\ \text{s}$.

**Output**: the 100 mm move takes about 0.28 s and never reaches the commanded 1000 mm/s, which is why increasing `Velocity` does not speed up short moves. Only higher acceleration does.

#### Jerk-Limited (S-Curve) Profiles

With a jerk limit $J$, the time to accelerate to velocity $v$ using peak acceleration $a$ is:

$$T_{acc} = \begin{cases} \dfrac{v}{a} + \dfrac{a}{J} & v \ge \dfrac{a^2}{J} \\[2ex] 2\sqrt{\dfrac{v}{J}} & v < \dfrac{a^2}{J} \end{cases}$$

The first case has a constant-acceleration plateau, and the second case never reaches the acceleration limit. Jerk limiting reduces vibration excitation and wear, at the cost of longer move time. How a vendor's trajectory generator realizes the S-curve (symmetric or asymmetric, 7-segment or other) is implementation-specific [Unverified for any given toolchain].

#### Override

`MC_SetOverride` applies factors to velocity, acceleration, and jerk of active and subsequent commands:

$$v_{eff} = v_{cmd}\cdot f_{vel}, \qquad a_{eff} = a_{cmd}\cdot f_{acc}, \qquad J_{eff} = J_{cmd}\cdot f_{jerk}$$

Override is commonly used for operator speed trim and for reducing speed during setup. Factors greater than 1.0 may be limited by axis configuration.

---

### Buffer Modes and Command Sequencing

The `BufferMode` input of a motion FB defines how it combines with a command already active on the same axis.

| Buffer mode | Behavior |
| --- | --- |
| **Aborting** (default) | The new command aborts the active one immediately and takes over. The active FB sets `CommandAborted` |
| **Buffered** | The new command waits until the active command completes (`Done`), then starts, with the axis stopping between them |
| **BlendingLow** | The new command starts when the previous one completes, blending at the **lower** of the two velocities |
| **BlendingPrevious** | Blends at the velocity of the **previous** command |
| **BlendingNext** | Blends at the velocity of the **next** command |
| **BlendingHigh** | Blends at the **higher** of the two velocities |

```mermaid
flowchart TD
    A[Move 1 active, Move 2 triggered] --> B{BufferMode of Move 2}
    B -- Aborting --> C[Move 1 sets CommandAborted, Move 2 starts immediately]
    B -- Buffered --> D[Move 2 waits for Move 1 Done, axis comes to rest between moves]
    B -- Blending modes --> E[Move 2 queued, velocity at the junction chosen by mode, no stop between moves]
    E --> F[Move 1 Done at the junction, Move 2 Active]
```

**Key Points**

- Buffered and blending modes let a sequence of moves run without PLC-side handshaking between them, and without the dead time of a scan-by-scan "wait for Done, then start" pattern.
- The number of commands the runtime can queue is **vendor-limited**, and some vendors support only a subset of buffer modes [Unverified for any given toolchain].
- Blending modes require compatible move types and parameters, and an incompatible combination produces an FB error.

---

### Homing

An incremental encoder gives no absolute position at power-up, so the axis must be **homed** to establish the reference.

| Homing approach | Description |
| --- | --- |
| **Home switch plus index pulse** | Move toward the switch, reverse, then capture the encoder index pulse |
| **Limit switch homing** | Use a hardware end limit as the reference |
| **Hard-stop (block) homing** | Drive against a mechanical stop and detect it by torque or following-error threshold |
| **Index-pulse only** | Reference to the encoder's marker pulse |
| **Absolute encoder** | Position is known at power-up. Homing is replaced by a one-time offset calibration |
| **Direct set** | `MC_SetPosition` or the equivalent redefines the current position (only safe if the actual position is known by other means) |

`MC_Home` triggers the **configured** homing mode, and the detailed procedure (speeds, directions, switch polarity) is part of the axis configuration or the extended homing blocks.

**Key Points**

- Hard-stop homing needs reduced torque and speed limits to avoid mechanical damage.
- Absolute encoders (single-turn or multi-turn) can lose their multi-turn count if the backup battery or energy storage fails, so validate the reference after a power loss [Unverified for any given encoder model].
- A successful home should be recorded as a status flag, and motion commands should be inhibited until the axis is referenced.

---

### Multi-Axis Synchronization

#### Electronic Gearing

`MC_GearIn` makes the slave follow the master with the ratio $N/D$ (`RatioNumerator` over `RatioDenominator`):

$$x_{slave}(t) = \frac{N}{D}\,x_{master}(t) + x_0$$

and for velocity:

$$v_{slave}(t) = \frac{N}{D}\,v_{master}(t)$$

The `InGear` output is TRUE once the slave has reached the commanded ratio, after the acceleration phase set by `Acceleration`, `Deceleration`, and `Jerk`. The master can be a real axis, a virtual axis, or an encoder-only axis.

#### Synchronization Lag and Compensation

When the slave starts from rest while the master moves at constant velocity $v_m$, the slave must accelerate to $v_m$ with acceleration $a$. During the time $t = v_m/a$:

- the master travels $v_m \cdot t = \dfrac{v_m^2}{a}$,
- the slave travels $\dfrac{v_m^2}{2a}$,

so the slave falls behind the ideal synchronous position by:

$$\Delta x_{lag} = \frac{v_m^2}{2a}$$

`MC_GearInPos` (and cam equivalents with a start distance) lets the controller **start the slave early** so that synchronism is reached at a specified master position. This is the basis of flying-saw, flying-shear, and rotary-knife applications.

**Example**

A flying saw with master line speed $v_m = 1\ \text{m/s}$ and slave acceleration $a = 5\ \text{m/s}^2$ gives:

$$\Delta x_{lag} = \frac{1^2}{2\cdot 5} = 0.1\ \text{m}$$

The slave must begin accelerating at least 100 mm of master travel before the cut position (the exact start offset depends on the synchronization mode and the block parameters).

A fixed system latency $\tau$ between master measurement and slave setpoint produces a steady-state synchronization error:

$$e_{sync} = \frac{N}{D}\,v_m\,\tau$$

For $v_m = 1\ \text{m/s}$, $N/D = 1$, and $\tau = 2\ \text{ms}$, the error is 2 mm. Many controllers apply **master position extrapolation** or latency compensation to reduce this [Unverified for any given toolchain].

#### Electronic Cams

A cam defines the slave position as a function of the master position, $y = f(x)$, typically through a table of points interpolated between entries. With linear interpolation between table points $(x_i, y_i)$ and $(x_{i+1}, y_{i+1})$:

$$y(x) = y_i + \frac{y_{i+1}-y_i}{x_{i+1}-x_i}\,(x - x_i), \qquad x_i \le x < x_{i+1}$$

Many runtimes also support polynomial or spline interpolation, which provides smoother velocity and acceleration than linear segments. The cam is applied with master and slave **scaling** and **offset** parameters:

$$y_{slave} = y_{off} + S_{s}\cdot f\!\left(\frac{x_{master} - x_{off}}{S_{m}}\right)$$

where $S_m$, $S_s$ are master and slave scaling factors and $x_{off}$, $y_{off}$ are the offsets. The exact scaling convention and the relative/absolute options (`MasterAbsolute`, `SlaveAbsolute`, `Periodic`, `StartMode`) are defined by the block specification and vendor implementation [Unverified for any given toolchain].

| Cam application | Characteristic |
| --- | --- |
| Packaging (crimping, cutting) | Periodic cam with a constant-velocity section during the process step |
| Pick-and-place | Non-periodic motion profile referenced to a conveyor |
| Printing and converting | Registration correction through phasing blocks |

**Key Points**

- Cam tables are stored as objects (`MC_CAM_ID` or vendor types) whose creation and editing (often through a cam editor or generated in code) are vendor-specific.
- A cam with discontinuities in velocity or acceleration excites mechanical resonances. Verify smoothness at the cam boundaries.
- Periodic cams need continuity at the wrap-around point.

#### Phasing

`MC_PhasingAbsolute` and `MC_PhasingRelative` shift the **phase** of the slave relative to the master without breaking synchronization, for example to correct registration errors detected by a touch probe. The shift is applied as a smoothly profiled offset.

---

### Coordinated Motion and Axis Groups

The coordinated-motion part of the specification handles multi-axis path motion with axis groups.

| FB (typical) | Purpose |
| --- | --- |
| `MC_AddAxisToGroup`, `MC_RemoveAxisFromGroup`, `MC_UngroupAllAxes` | Group membership management |
| `MC_GroupEnable`, `MC_GroupDisable` | Enable and disable the group |
| `MC_GroupHome`, `MC_GroupStop`, `MC_GroupHalt` | Group-level homing and stopping |
| `MC_MoveLinearAbsolute`, `MC_MoveLinearRelative` | Straight-line interpolation |
| `MC_MoveCircularAbsolute`, `MC_MoveCircularRelative` | Circular and arc interpolation |
| `MC_MoveDirectAbsolute` | Point-to-point move without path control |
| `MC_SetKinTransform`, `MC_SetCartesianTransform` | Kinematic and coordinate transformations (for example delta robots or SCARA) |
| `MC_TrackConveyorBelt`, `MC_TrackRotaryTable` | Tracking a moving frame |

The names and coverage follow the coordinated-motion part, and vendor implementation of these blocks is far less uniform than for single-axis blocks [Unverified for any given toolchain].

#### Path Velocity Limits

For a linear move in $n$ axes with displacement components $\Delta x_i$, the path length is:

$$L = \sqrt{\sum_{i=1}^{n}\Delta x_i^{\,2}}$$

and the direction cosines $u_i = \Delta x_i / L$. The maximum path velocity is limited by each axis's own maximum $v_{i,max}$:

$$v_{path,max} = \min_i \frac{v_{i,max}}{|u_i|}$$

A similar expression applies to path acceleration. The axis with the smallest limit relative to its share of the motion is the bottleneck.

#### Group States

Axis groups follow a state machine analogous to the single-axis model, with states such as GroupDisabled, GroupStandby, GroupMoving, GroupHoming, GroupStopping, and GroupErrorStop. A fault in any member axis typically drives the whole group into GroupErrorStop.

---

### Control Loops, Following Error, and Drive Interface

#### Cascaded Servo Control

```mermaid
flowchart LR
    A[Trajectory generator: x_cmd, v_cmd] --> B[Position loop P]
    B --> C[Velocity loop PI]
    C --> D[Current / torque loop PI]
    D --> E[Power stage and motor]
    E --> F[Mechanics]
    F --> G[Encoder]
    G -->|x_act| B
    G -->|v_act| C
    E -->|i_act| D
    A -->|velocity and acceleration feedforward| C
```

The **following error** is the difference between commanded and actual position:

$$e_f(t) = x_{cmd}(t) - x_{act}(t)$$

For a pure proportional position loop with gain $K_v$ (units of 1/s) and no feedforward, the steady-state following error at constant velocity is:

$$e_{ss} = \frac{v}{K_v}$$

Velocity feedforward reduces this error substantially, which matters for synchronized motion because the slave's following error directly adds to the synchronization error.

**Key Points**

- A following-error limit is a standard axis monitoring function. Exceeding it produces an axis error and drives the axis to ErrorStop.
- Where the position loop runs depends on the architecture. It may be in the drive (cyclic velocity or torque interface is rarer), in the controller (cyclic synchronous velocity or torque), or in the drive with the controller sending interpolated position setpoints (the common case for synchronous position mode).
- PLCopen standardizes the command layer, not the tuning, so axis tuning and drive parameterization remain vendor-tool tasks.

#### Drive Interfaces

| Interface | Typical mapping |
| --- | --- |
| **EtherCAT with CiA 402** | Cyclic synchronous position, velocity, and torque modes. Distributed clocks provide sub-microsecond synchronization (hardware- and configuration-dependent) |
| **PROFINET IRT with PROFIdrive** | Isochronous real-time cyclic data with the PROFIdrive application profile |
| **SERCOS III** | Real-time Ethernet motion bus with the SERCOS drive profile |
| **CIP Motion (EtherNet/IP)** | Time-synchronized motion over EtherNet/IP |
| **CANopen with CiA 402** | Lower-speed motion networks |
| **Analog or pulse and direction** | Legacy interfaces with limited feedback |

CiA 402 and PROFIdrive define drive-side state machines (for example Switch On Disabled, Ready to Switch On, Operation Enabled, Fault) and operating modes. The controller's axis state machine maps onto these. For example, `MC_Power` enabling corresponds to the controller walking the drive through its state transitions via the control word, and an axis error corresponds to a drive fault state. Details of the mapping are vendor-specific.

---

### Timing and Determinism

| Concept | Description |
| --- | --- |
| **Motion task period** | Fixed cyclic interval (commonly in the range of about 250 µs to a few milliseconds, depending on the controller and application) in which the motion runtime computes setpoints |
| **Bus cycle** | Fieldbus update interval, usually synchronized with the motion task |
| **Interpolation** | Controller or drive fills in between coarse setpoints, so the drive loop runs faster than the setpoint rate |
| **Jitter** | Variation in task start time. Low jitter is critical for synchronized axes |

The worst-case command-to-response latency from an FB command to the first drive movement is approximately:

$$T_{cmd} \lesssim T_{task} + T_{bus} + T_{drive}$$

where $T_{task}$ is the motion task period (the command is accepted at the next evaluation), $T_{bus}$ is the fieldbus cycle, and $T_{drive}$ is the drive's internal setpoint processing delay. A command issued from a slow PLC task adds up to one period of that task in front of this chain.

For software event capture by polling a sensor in a task of period $T_{task}$, the position uncertainty is:

$$\Delta x_{poll} \le v\cdot T_{task}$$

At $v = 1\ \text{m/s}$ and $T_{task} = 4\ \text{ms}$, that is up to 4 mm, which is why `MC_TouchProbe` with hardware latching is used for registration.

**Key Points**

- Run the application logic that issues motion commands in a task whose period is compatible with the process. A slow supervisory task is acceptable for point-to-point moves, but not for latency-critical event reactions.
- Keep the motion task free of heavy computation, string handling, or blocking communication, since overruns cause jitter or faults.
- Motion runtime and PLC application may execute in different tasks with different priorities, so shared data between them needs consistent handling. Vendor documentation defines the I/O and data consistency model.

---

### Worked Example: Positioning Axis with Homing and Fault Handling

**Example**

**Requirements**

- Power the axis, home it, then shuttle between positions A and B on a start command.
- Stop immediately on a stop command, and recover from axis faults through an explicit reset.
- Keep every FB called every cycle, with `Execute` driven by state.

```iecst
TYPE E_AxStep : (AX_OFF, AX_HOME, AX_IDLE, AX_TO_A, AX_TO_B, AX_STOPPING, AX_FAULT); END_TYPE

PROGRAM AxisSequence
VAR
    Axis1      : AXIS_REF;
    Power      : MC_Power;
    Home       : MC_Home;
    MoveA      : MC_MoveAbsolute;
    MoveB      : MC_MoveAbsolute;
    StopFB     : MC_Stop;
    ResetFB    : MC_Reset;
    ReadSts    : MC_ReadStatus;
    ReadPos    : MC_ReadActualPosition;

    Step       : E_AxStep := AX_OFF;
    EnableCmd  : BOOL;       // Operator or machine enable
    StartCmd   : BOOL;
    StopCmd    : BOOL;
    ResetCmd   : BOOL;
    StartEdge  : R_TRIG;

    Pos_A      : LREAL := 100.0;   // User units (for example mm)
    Pos_B      : LREAL := 400.0;
    Vel        : LREAL := 800.0;
    Acc        : LREAL := 4000.0;
    Dec        : LREAL := 4000.0;
    Jrk        : LREAL := 50000.0;
END_VAR

StartEdge(CLK := StartCmd);

// ---- FB calls: every scan, Execute derived from state ----
Power(Axis := Axis1, Enable := EnableCmd AND Step <> AX_FAULT,
      EnablePositive := TRUE, EnableNegative := TRUE);

ReadSts(Axis := Axis1, Enable := TRUE);
ReadPos(Axis := Axis1, Enable := TRUE);

Home(Axis := Axis1, Execute := (Step = AX_HOME), Position := 0.0);

MoveA(Axis := Axis1, Execute := (Step = AX_TO_A), Position := Pos_A,
      Velocity := Vel, Acceleration := Acc, Deceleration := Dec, Jerk := Jrk);

MoveB(Axis := Axis1, Execute := (Step = AX_TO_B), Position := Pos_B,
      Velocity := Vel, Acceleration := Acc, Deceleration := Dec, Jerk := Jrk);

StopFB(Axis := Axis1, Execute := (Step = AX_STOPPING),
       Deceleration := Dec * 2.0, Jerk := Jrk);

ResetFB(Axis := Axis1, Execute := (Step = AX_FAULT) AND ResetCmd);

// ---- Fault supervision (any state) ----
IF ReadSts.ErrorStop OR Power.Error THEN
    Step := AX_FAULT;
ELSIF StopCmd AND Step <> AX_OFF AND Step <> AX_FAULT AND Step <> AX_STOPPING THEN
    Step := AX_STOPPING;
END_IF;

// ---- Sequence ----
CASE Step OF
    AX_OFF:
        IF Power.Status THEN Step := AX_HOME; END_IF;

    AX_HOME:
        IF Home.Done THEN Step := AX_IDLE;
        ELSIF Home.Error THEN Step := AX_FAULT; END_IF;

    AX_IDLE:
        IF NOT Power.Status THEN Step := AX_OFF;
        ELSIF StartEdge.Q THEN Step := AX_TO_A; END_IF;

    AX_TO_A:
        IF MoveA.Done THEN Step := AX_TO_B;
        ELSIF MoveA.Error THEN Step := AX_FAULT; END_IF;

    AX_TO_B:
        IF MoveB.Done THEN Step := AX_IDLE;
        ELSIF MoveB.Error THEN Step := AX_FAULT; END_IF;

    AX_STOPPING:
        IF StopFB.Done AND NOT StopCmd THEN Step := AX_IDLE; END_IF;

    AX_FAULT:
        IF ResetFB.Done AND NOT ReadSts.ErrorStop THEN
            Step := AX_OFF;      // Re-enable power and re-home (conservative recovery)
        END_IF;
END_CASE;
END_PROGRAM
```

**Output**

1. With `EnableCmd` TRUE, `Power.Status` goes TRUE and the sequence moves to `AX_HOME`, where `Home.Execute` rises.
2. When `Home.Done` is TRUE, the axis is referenced and the sequence waits in `AX_IDLE`.
3. A rising edge on `StartCmd` drives `MoveA` (the axis enters DiscreteMotion). When `MoveA.Done` is TRUE, `MoveA.Execute` falls (state change), `Done` clears, and `MoveB.Execute` rises.
4. `MC_Stop` is invoked in `AX_STOPPING`, and the sequence returns to idle only after the stop has completed and the stop command is released.
5. An axis error (`ReadSts.ErrorStop` TRUE) forces `AX_FAULT`. After the cause is cleared, a reset command executes `MC_Reset`, and recovery goes back through power-up and homing.

**Conclusion**: driving `Execute` from the state variable, calling every FB every cycle, and treating `Done`, `Error`, and `ErrorStop` explicitly gives deterministic handshakes that match the specification. The `Stop` handling is a process-level stop and not a personnel-safety function. Whether the axis must be re-homed after a fault depends on the mechanics and encoder type, so adapt the recovery policy to the application.

---

### Worked Example: Electronic Gearing with Engage and Disengage

**Example**

**Requirements**

- A slave axis follows a virtual master (machine line speed) with a 2:1 ratio when engaged.
- Engagement uses a smooth ramp, and disengagement decelerates the slave to standstill.

```iecst
PROGRAM GearControl
VAR
    MasterAx   : AXIS_REF;     // Virtual master
    SlaveAx    : AXIS_REF;
    MasterVel  : MC_MoveVelocity;
    SlavePower : MC_Power;
    Gear       : MC_GearIn;
    GearOff    : MC_GearOut;
    SlaveHalt  : MC_Halt;
    RunMaster, EngageCmd, DisengageCmd : BOOL;
    LineSpeed  : LREAL := 500.0;
END_VAR

SlavePower(Axis := SlaveAx, Enable := TRUE, EnablePositive := TRUE, EnableNegative := TRUE);

MasterVel(Axis := MasterAx, Execute := RunMaster, Velocity := LineSpeed,
          Acceleration := 1000.0, Deceleration := 1000.0, Jerk := 10000.0);

Gear(Master := MasterAx, Slave := SlaveAx, Execute := EngageCmd,
     RatioNumerator := 2, RatioDenominator := 1,
     Acceleration := 5000.0, Deceleration := 5000.0, Jerk := 100000.0);

GearOff(Slave := SlaveAx, Execute := DisengageCmd);
SlaveHalt(Axis := SlaveAx, Execute := GearOff.Done,
          Deceleration := 5000.0, Jerk := 100000.0);
END_PROGRAM
```

**Output**

1. The virtual master accelerates to the commanded line speed.
2. On the rising edge of `EngageCmd`, the slave accelerates and `Gear.InGear` becomes TRUE when its velocity equals $2\,v_{master}$.
3. While engaged, the slave tracks the master through speed changes. The slave's following error grows with acceleration unless feedforward is active.
4. `GearOut` releases the relationship, and `MC_Halt` decelerates the slave to standstill.

Gear ratio parameter types (`INT` versus `DINT`), whether the master axis can be virtual, and the availability of `MC_GearOut` differ between vendors [Unverified for any given toolchain].

---

### Industry 4.0 Integration

| Aspect | Description |
| --- | --- |
| **Modular machine design** | Standardized axis commands let motion modules be developed, tested, and reused independently of the controller brand within the limits of vendor support |
| **Virtual commissioning** | Simulated or virtual axes replace real drives, so sequences and cam logic can be validated against plant models before hardware is available |
| **Condition monitoring** | Axis torque, following error, and velocity data feed predictive maintenance models (wear, friction increase, belt tension loss) |
| **OEE and traceability** | Motion cycle counts, move times, and fault events are aggregated for higher-level systems |
| **Information-model exposure** | PLCopen and OPC Foundation have worked on mapping IEC 61131-3 and motion concepts into OPC UA information models, so axes and motion commands can appear as typed objects [Unverified for the exact specification status]. Check the vendor's OPC UA support for motion data |
| **Data exchange** | **PLCopen XML** transfers project content between tools, though vendor-specific motion objects and cam tables may not transfer losslessly [Unverified for any given toolchain] |
| **Time-sensitive networking** | Convergence of motion and IT traffic over standardized Ethernet is an active area [Speculation: adoption timelines and real-time guarantees vary by vendor and application] |

Design considerations:

- Expose axis data as **structures** (position, velocity, torque, state, error code) for consistent snapshots.
- Restrict write access to motion commands and parameters over network interfaces, and apply the principle of least privilege (see IEC 62443).
- Treat remote motion commands as **hazardous**, so they must pass interlocks and operating-mode checks in the PLC, never directly reach the drive.

---

### Safety Considerations

- PLCopen Motion Control FBs are **not safety functions**. `MC_Stop` and `MC_Halt` are normal-operation stopping commands, executed by standard (non-safety) logic.
- Personnel-protection functions such as safe torque off (STO), safe stop 1 (SS1), safely limited speed (SLS), and safe direction are defined for power drive systems in **IEC 61800-5-2** and are implemented in safety-rated drives and safety controllers.
- PLCopen publishes separate safety-related function block guidance. Safety-rated FBs must come from certified safety libraries, and their use is governed by the applicable safety standards (for example IEC 62061 and ISO 13849).
- Hard limit switches, mechanical stops, and brake control are hardware or safety-layer responsibilities, since a software limit in the motion runtime can be bypassed by faults.
- Never rely on software limits alone to prevent mechanical collision where injury or major damage is possible.

---

### Common Pitfalls and Troubleshooting

| Issue | Cause | Remedy |
| --- | --- | --- |
| Command ignored | `Execute` already TRUE (no rising edge), or FB not called every scan | Drive `Execute` from state, drop it between commands, call all FBs unconditionally |
| FB `Error` on a move | Axis not powered, not homed, or in ErrorStop | Check `MC_ReadStatus`, follow the state machine, and read `ErrorID` |
| Axis stuck in ErrorStop | Cause not cleared before `MC_Reset`, or `Power` still faulted | Clear the cause (drive fault, limit), then reset, then re-enable power |
| Motion never reaches `Done` | Target outside software limits, or the move is aborted by another command | Validate targets, check `CommandAborted` on other FBs |
| Two FBs fight over the same axis | Multiple blocks issue commands with the default Aborting mode | Centralize axis command arbitration, or use buffer modes deliberately |
| Wrong target after a parameter change | Parameters latched at the rising edge only | Re-trigger `Execute` (or use the specified retrigger mechanism) |
| Short moves run slower than expected | Triangular profile, since acceleration limits peak velocity | Increase acceleration or jerk limits, not `Velocity` |
| Vibration or noise at stop | Jerk too high, or loop poorly tuned | Reduce jerk, retune drive loops, or add filters |
| Slave drifts from master | Gear ratio rounding, scaling mismatch, or lost counts | Use exact rational ratios, check scaling configuration, check for modulo wrap handling |
| Synchronization error scales with line speed | Fixed latency between master and slave | Use latency compensation or extrapolation, feedforward, and low-jitter bus synchronization |
| Registration mark captured inaccurately | Software polling instead of hardware probe | Use `MC_TouchProbe` with drive or I/O latching |
| Position lost after power cycle | Incremental encoder or lost multi-turn data | Re-home, or use a proper absolute encoder with backup |
| Different behavior on another PLC | Vendor-specific defaults, unit handling, buffer-mode support | Test on the target platform, isolate vendor specifics in an adapter layer |
| Scan overrun or jitter | Heavy code in the motion task | Move non-motion logic to a slower task |
| Rotary axis takes the long way | Wrong `Direction` input for a modulo axis | Set direction explicitly (shortest, positive, or negative) |
| Cam jerks at the wrap-around | Discontinuity at the cam boundary | Design the cam for continuity of position, velocity, and acceleration |

**Debugging tools**: axis state and error monitoring in the engineering tool, trace and oscilloscope functions (commanded versus actual position, velocity, torque, following error), drive diagnostics, bus diagnostics (cycle time and jitter), and forcing or jogging functions (use with extreme caution, since they can bypass interlocks and create hazards).

---

### Best Practices

- Use **one FB instance per command** and **call every instance every cycle**, with `Execute` driven by a state variable or clear edge logic.
- Check axis state (`MC_ReadStatus`) and enforce **power, homing, and permissive conditions** before issuing moves.
- Handle **`Done`, `Error`, `CommandAborted`, and axis errors** explicitly in every sequence, and define a recovery strategy (reset, re-home, operator confirmation).
- Centralize axis command arbitration in an **axis-control function block** that owns the FBs for one axis and presents a clean command and status interface to the application.
- Keep **units, scaling, limits, and homing configuration** in version-controlled documentation alongside the program.
- Choose **buffer modes** deliberately, and test command interactions (abort, buffered, blending) at realistic speeds.
- Validate **target positions and velocities** against software limits and mechanical constraints before issuing commands.
- Use **jerk limiting** to protect mechanics, and verify cam profiles for smoothness.
- Use **hardware touch probes** for registration and event capture, and avoid polling.
- Keep the **motion task deterministic** with low jitter, and measure task execution time and bus synchronization quality.
- Provide **hardware limit switches and safety-rated stopping functions** independent of the motion software, and do not treat `MC_Stop` as a personnel-safety function.
- Isolate **vendor-specific blocks and parameters** behind an adapter layer to ease portability.
- Test in **simulation or virtual commissioning** before hardware, then validate on the target controller and firmware.
- Apply **least privilege** to motion commands and parameters exposed over networks (see IEC 62443).

**Key Points**

- PLCopen Motion Control standardizes the **command interface, axis state machine, and handshake semantics**, so motion logic is portable in concept even though the runtime internals are vendor-specific.
- Correct use depends on understanding the **axis states**, **edge-triggered `Execute` semantics**, **buffer modes**, and the **timing chain** from task to drive.
- Move time follows the **trapezoidal and S-curve profile** equations, so short moves are acceleration-limited and long moves are velocity-limited.
- Synchronization quality depends on **latency, jitter, feedforward, and start-offset strategy**, not only on the gear or cam definition.
- Vendor implementations differ in supported FBs, buffer modes, units, parameter types, cam objects, group motion coverage, and online behavior. Behavior may vary by platform and firmware version.

---

**Related Topics**

- Servo drive tuning, cascaded control loops, and feedforward
- CiA 402 and PROFIdrive drive profiles
- EtherCAT, PROFINET IRT, SERCOS III, and CIP Motion synchronization
- Cam design, spline interpolation, and flying-saw applications
- Robotics, kinematic transformations, and coordinated multi-axis motion
- G-code, CNC interpreters, and path planning
- Safe motion functions (IEC 61800-5-2: STO, SS1, SLS) and functional safety (IEC 61508, IEC 62061, ISO 13849)
- PLCopen XML exchange and PLC library portability
- OPC UA information models for machines and motion
- Condition monitoring and predictive maintenance from axis data
- Virtual commissioning and digital twins for motion systems
- Function block design, libraries, and object-oriented PLC programming
- Industrial cybersecurity for networked motion systems (IEC 62443)