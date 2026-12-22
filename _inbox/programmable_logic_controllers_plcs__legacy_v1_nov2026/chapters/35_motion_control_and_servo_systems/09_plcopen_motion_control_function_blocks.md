## PLCopen Motion Control Function Blocks


### Overview

**PLCopen Motion Control** is a vendor-independent specification that defines a standard set of IEC 61131-3 **function blocks** for commanding drives and axes from a PLC program. Each block has an `MC_` prefix (for example `MC_Power`, `MC_MoveAbsolute`, `MC_GearIn`) and is bound to an axis through an axis reference (`AXIS_REF`). The program supplies command parameters and trigger signals. A **motion kernel** in the controller (or in an intelligent drive) arbitrates commands, runs the axis state machine, generates the motion profile, and exchanges setpoints and feedback with the drives.

The standard defines the **interface and behavior** of the blocks: inputs, outputs, edge and level semantics, state transitions, and how concurrent commands interact. It does not define the internal profile generator, the servo loop, or the fieldbus. Programs therefore share a common structure across platforms, but they are not binary or source compatible without adaptation.

**Key Points**

- Blocks are **commands**, not subroutines. Each instance holds state and must be called **every program cycle**, even while idle.
- Two trigger styles exist: **edge-triggered** blocks (`Execute`) and **level-triggered** blocks (`Enable`).
- Every axis follows a defined **state machine**: Disabled, Standstill, Homing, DiscreteMotion, ContinuousMotion, SynchronizedMotion, Stopping, ErrorStop.
- A new motion command normally **aborts** the one in progress, unless a `BufferMode` selects queuing or blending.
- Parameter units, data types (`REAL` versus `LREAL`), `ErrorID` codes, and optional blocks vary by vendor, library, and specification version. Verify against the documentation of the target platform.

### Specification Structure

| Part | Title | Scope |
| --- | --- | --- |
| Part 1 | Function Blocks for Motion Control | Core single-axis blocks: power, status, parameters, point-to-point and velocity moves, stop and halt, gearing, camming, homing hook, touch probe, and related blocks. |
| Part 2 | Extensions | Earlier standalone extension document. Later versions of Part 1 consolidated this content, so block placement depends on the version. |
| Part 3 | User Guidelines | Recommendations for application structure, naming, and use. |
| Part 4 | Coordinated Motion | Axes groups and path-based motion (linear, circular, group stop, group state machine). |
| Part 5 | Homing Procedures | Reference-run building blocks (limit switch, absolute switch, reference pulse, block stop, and others). |
| Part 6 | Fluid Power Extensions | Blocks for hydraulic and pneumatic axes (force/pressure control). |

Version 2.0 of Part 1 consolidated the earlier basic and extension content into a single document, and later revisions exist. Check the current PLCopen publication for the exact version your platform claims.

**Implementation levels:** Vendors rarely implement every block. A platform typically provides a core subset (power, reset, home, halt, stop, absolute/relative/velocity moves, gearing, camming) and may add proprietary extensions with a vendor prefix or different parameter lists. Check the vendor's conformance statement.

### Architecture

```mermaid
flowchart TD
    A["IEC 61131-3 application program"] --> B["PLCopen MC function blocks bound to AXIS_REF"]
    B --> C["Motion kernel: command arbitration, axis state machine, profile generator"]
    C --> D["Axis layer: scaling, limits, following-error monitoring"]
    D --> E["Drive interface: EtherCAT CoE CiA 402, Sercos, PROFIdrive, vendor buses"]
    E --> F["Servo drives and motors"]
    F --> G["Encoder and drive feedback"]
    G --> D
    D --> H["Status, errors, actual values"]
    H --> B
```

| Element | Role |
| --- | --- |
| `AXIS_REF` | Handle to an axis (a structure, technology object, or NC object reference, depending on the vendor). It is passed as `VAR_IN_OUT` to every block that commands or reads that axis, and all blocks for one axis must reference the same axis variable. |
| Motion kernel | Executes the commands. It runs in its own task or interrupt at a cycle time that is usually shorter than the PLC scan. |
| Axis configuration | Scaling (user units per revolution), software limits, maximum velocity, acceleration, jerk, modulo settings, and following-error limits. These are set in the vendor engineering tool and are not part of the function-block interface. |

**Command latency:** Setting a trigger variable at the end of a program scan means the block sees it on the next scan, and the kernel then picks the command up on its next motion cycle. As an estimate, the delay between a logic decision and the first changed setpoint is roughly one PLC cycle plus one motion cycle. For a 5 ms PLC task and a 1 ms motion cycle this is on the order of 6 ms. This latency affects reaction time only. Path accuracy is set by the kernel.

### Function Block Interface Conventions

#### Execute-Triggered and Enable-Triggered Blocks

| Style | Trigger | Parameter behavior | Typical blocks |
| --- | --- | --- | --- |
| Execute (edge) | Rising edge of `Execute` starts the command | Inputs are **latched at the rising edge**. Changing them while the command runs has no effect. | `MC_MoveAbsolute`, `MC_MoveVelocity`, `MC_Halt`, `MC_Stop`, `MC_Home`, `MC_GearIn`, `MC_CamIn`, `MC_Reset` |
| Enable (level) | Block is active while `Enable` is TRUE | Inputs are **sampled continuously** and update the output or action. | `MC_Power`, `MC_ReadStatus`, `MC_ReadAxisError`, `MC_ReadActualPosition`, `MC_ReadParameter`, `MC_SetOverride` |

#### Common Inputs

| Input | Type (typical) | Meaning |
| --- | --- | --- |
| `Axis` | `AXIS_REF` (`VAR_IN_OUT`) | Axis to command or read. |
| `Execute` / `Enable` | `BOOL` | Trigger. |
| `Position` | `LREAL`/`REAL` | Absolute target in axis user units. |
| `Distance` | `LREAL`/`REAL` | Relative displacement. |
| `Velocity` | `LREAL`/`REAL` | Maximum velocity of the move (a magnitude in user units per second). The move may not reach it on short distances. |
| `Acceleration`, `Deceleration` | `LREAL`/`REAL` | Ramp rates in user units per second squared. |
| `Jerk` | `LREAL`/`REAL` | Rate of change of acceleration. The behavior of zero or omitted jerk is vendor-dependent. |
| `Direction` | `MC_DIRECTION` | `mcPositiveDirection`, `mcNegativeDirection`, `mcShortestWay`, `mcCurrentDirection`. Applies to modulo axes and to velocity moves. |
| `BufferMode` | `MC_BUFFER_MODE` | How the command interacts with the one currently active. |

#### Common Outputs

| Output | Meaning |
| --- | --- |
| `Done` | Command completed successfully (target reached, standstill reached, and so on). |
| `InVelocity`, `InGear`, `InSync`, `InTorque`, `InEndVelocity` | The commanded goal state is reached, and the block continues to hold it until it is superseded. |
| `Busy` | The block is in progress. It is set at the rising edge of `Execute` and cleared when `Done`, `CommandAborted`, or `Error` is set. |
| `Active` | The block currently has control of the axis. A buffered command can be `Busy` without being `Active`. |
| `CommandAborted` | Another command took over, or an axis fault interrupted the move. |
| `Error` | The block itself failed (invalid parameter, command not allowed in the current state). |
| `ErrorID` | Code identifying the block error (value ranges are vendor-defined). |
| `Status`, `Valid` | Used by `Enable` blocks. `Valid` means the outputs are meaningful. |

`Done`, `CommandAborted`, and `Error` are mutually exclusive. They persist while `Execute` is TRUE and are reset when `Execute` falls. If `Execute` falls before the command finishes, the result outputs still pulse for at least one cycle.

#### Execute-Block Timing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img" aria-labelledby="tm1">
<title id="tm1">Execute-Triggered Block Timing (svg_diagram)</title>
<rect width="700" height="330" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1b2631">Execute-Triggered Block Timing (svg_diagram)</text>
<g stroke="#aab7b8" stroke-width="1" stroke-dasharray="4,4">
<line x1="140" y1="40" x2="140" y2="272" />
<line x1="380" y1="40" x2="380" y2="272" />
<line x1="500" y1="40" x2="500" y2="272" />
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#1b2631" text-anchor="end">
<text x="72" y="64">Execute</text>
<text x="72" y="124">Busy</text>
<text x="72" y="184">Active</text>
<text x="72" y="244">Done</text>
</g>
<polyline fill="none" stroke="#2874a6" stroke-width="2.5" points="80,75 140,75 140,45 500,45 500,75 660,75" />
<polyline fill="none" stroke="#c0392b" stroke-width="2.5" points="80,135 140,135 140,105 380,105 380,135 660,135" />
<polyline fill="none" stroke="#c0392b" stroke-width="2.5" points="80,195 140,195 140,165 380,165 380,195 660,195" />
<polyline fill="none" stroke="#229954" stroke-width="2.5" points="80,255 380,255 380,225 500,225 500,255 660,255" />
<g font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b2631" text-anchor="middle">
<text x="140" y="290">1</text>
<text x="380" y="290">2</text>
<text x="500" y="290">3</text>
</g>
<text x="350" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">1 rising edge: inputs latched 2 goal reached: Done set, Busy and Active cleared 3 Execute falls: Done cleared</text>
</svg>

#### Error Model

Two error levels exist, and a program should monitor both:

1. **Function-block error** (`Error`, `ErrorID` on a block): the command was rejected or failed. Examples are a block called while the axis is disabled, an out-of-range parameter, or a command that is not allowed in the present state.
2. **Axis error** (read through `MC_ReadAxisError` and `MC_ReadStatus.ErrorStop`): the axis itself faulted, such as a drive fault, following-error limit exceeded, hardware limit hit, or encoder failure. The axis enters **ErrorStop** and rejects motion commands until `MC_Reset`.

#### Calling Rules

- **Call every instance every cycle**, outside conditional branches. A block that is not called cannot update its outputs or detect completion.
- **One instance per concurrent command.** Do not share an instance between axes. Within one axis, reusing an instance for sequential moves is common, but keep logic simple enough that `Execute` is released between uses.
- Reset `Execute` after the block reports `Done`, `Error`, or `CommandAborted`, so the next rising edge can be recognized.
- Check `MC_Power.Status` before issuing motion commands.

### Axis State Machine

```mermaid
flowchart TD
    ANY["Any state"] -->|"MC_Power Enable = FALSE"| DIS["Disabled"]
    ANY -->|"Axis error detected"| ERR["ErrorStop"]
    DIS -->|"MC_Power Enable = TRUE and Status"| STD["Standstill"]
    ERR -->|"MC_Reset, power enabled, no error"| STD
    ERR -->|"MC_Reset, power disabled"| DIS
    STD -->|"MC_Home"| HOM["Homing"]
    HOM -->|"Done"| STD
    STD -->|"MC_MoveAbsolute, MC_MoveRelative, MC_MoveAdditive, MC_Halt"| DSC["DiscreteMotion"]
    DSC -->|"Done"| STD
    STD -->|"MC_MoveVelocity"| CON["ContinuousMotion"]
    DSC -->|"MC_MoveVelocity"| CON
    CON -->|"Discrete move or MC_Halt"| DSC
    STD -->|"MC_GearIn, MC_CamIn"| SYN["SynchronizedMotion"]
    CON -->|"MC_GearIn, MC_CamIn"| SYN
    SYN -->|"MC_GearOut, MC_CamOut"| CON
    STD -->|"MC_Stop"| STP["Stopping"]
    DSC -->|"MC_Stop"| STP
    CON -->|"MC_Stop"| STP
    SYN -->|"MC_Stop"| STP
    STP -->|"Velocity zero and Execute FALSE"| STD
```

| State | Meaning | Notes |
| --- | --- | --- |
| Disabled | No power stage enable | Motion commands are rejected. |
| Standstill | Powered, no active motion | Ready for commands. |
| Homing | A homing procedure is running | Entered by `MC_Home`. |
| DiscreteMotion | Point-to-point move or halt in progress | Ends at standstill. |
| ContinuousMotion | Velocity-controlled motion | Persists until another command replaces it. |
| SynchronizedMotion | Slave follows a master (gear or cam) | Left by decoupling, halt, stop, or fault. |
| Stopping | Controlled stop from `MC_Stop` | Remains until the stop is complete **and** `MC_Stop.Execute` is FALSE. New commands are rejected while `Execute` is TRUE. |
| ErrorStop | Axis fault | Requires `MC_Reset`. Behavior on entry (decelerate or cut torque) is configured in the axis or drive. |

Whether a given transition (for example from `SynchronizedMotion` after `MC_GearOut`) leaves the slave moving or stopped, and how ErrorStop decelerates, can differ between platforms. Verify these on the target system.

### Function Block Catalog

#### Administrative Blocks

| Block | Trigger | Purpose | Key outputs |
| --- | --- | --- | --- |
| `MC_Power` | Enable | Enables or disables the power stage. Inputs `Enable_Positive` and `Enable_Negative` allow or block movement in each direction. | `Status`, `Busy`, `Active`, `Error`, `ErrorID` (some versions include `Valid`) |
| `MC_Reset` | Execute | Clears axis errors and leaves ErrorStop if the cause is gone. | `Done`, `Busy`, `Error` |
| `MC_ReadStatus` | Enable | Reports the axis state as individual BOOL outputs. | `ErrorStop`, `Disabled`, `Stopping`, `Homing`, `Standstill`, `DiscreteMotion`, `ContinuousMotion`, `SynchronizedMotion` |
| `MC_ReadAxisError` | Enable | Returns the axis-level error code. | `AxisErrorID` |
| `MC_ReadActualPosition` | Enable | Actual position in user units. | `Position` |
| `MC_ReadActualVelocity` | Enable | Actual velocity. | `Velocity` |
| `MC_ReadActualTorque` | Enable | Actual torque or force. | `Torque` |
| `MC_ReadParameter`, `MC_ReadBoolParameter` | Enable | Reads a numbered axis parameter. | `Value` |
| `MC_WriteParameter`, `MC_WriteBoolParameter` | Execute | Writes a numbered axis parameter. | `Done` |
| `MC_SetPosition` | Execute | Redefines the position coordinate (absolute or relative offset) **without moving**. | `Done` |
| `MC_SetOverride` | Enable | Scales velocity, acceleration, and jerk of ongoing and new motion (`VelFactor`, `AccFactor`, `JerkFactor`). | `Enabled` |

**Standard parameter numbers** (as commonly listed in the specification; platforms may support only a subset or add their own):

| No. | Parameter | Type |
| --- | --- | --- |
| 1 | CommandedPosition | Value |
| 2 / 3 | SWLimitPos / SWLimitNeg | Value |
| 4 / 5 | EnableLimitPos / EnableLimitNeg | BOOL |
| 6 | EnablePosLagMonitoring | BOOL |
| 7 | MaxPositionLag | Value |
| 8 / 9 | MaxVelocitySystem / MaxVelocityAppl | Value |
| 10 / 11 | ActualVelocity / CommandedVelocity | Value |
| 12 / 13 | MaxAccelerationSystem / MaxAccelerationAppl | Value |
| 14 / 15 | MaxDecelerationSystem / MaxDecelerationAppl | Value |
| 16 / 17 | MaxJerkSystem / MaxJerkAppl | Value |

The "Appl" limits are application limits that must stay within the "System" limits.

#### Single-Axis Motion Blocks

| Block | Key inputs | Completion | Behavior |
| --- | --- | --- | --- |
| `MC_Home` | `Position`, `BufferMode` | `Done` | Runs the configured homing procedure and sets the axis position to `Position` at the reference point. |
| `MC_MoveAbsolute` | `Position`, `Velocity`, `Acceleration`, `Deceleration`, `Jerk`, `Direction`, `BufferMode` | `Done` when target reached | Moves to an absolute position. |
| `MC_MoveRelative` | `Distance` plus the dynamic inputs | `Done` | Moves by `Distance` from the **position at the rising edge** of `Execute`. |
| `MC_MoveAdditive` | `Distance` plus the dynamic inputs | `Done` | Adds `Distance` to the **target of the previous move** (or to the current position if none is active). Useful for repeated increments without accumulating stop errors. |
| `MC_MoveSuperimposed` | `Distance`, `VelocityDiff`, dynamics | `Done` | Adds a motion on top of an ongoing move without cancelling it. Output `CoveredDistance` reports the extra travel. |
| `MC_HaltSuperimposed` | Dynamics | `Done` | Stops only the superimposed component. |
| `MC_MoveVelocity` | `Velocity`, dynamics, `Direction` | `InVelocity` | Runs at constant velocity until replaced. |
| `MC_MoveContinuousAbsolute` / `MC_MoveContinuousRelative` | Target, `EndVelocity`, dynamics | `Done` at target, `InEndVelocity` after | Moves to the target and then continues at `EndVelocity` (no stop). |
| `MC_Halt` | `Deceleration`, `Jerk`, `BufferMode` | `Done` at zero velocity | Ordinary command. A later command can abort it. |
| `MC_Stop` | `Deceleration`, `Jerk` | `Done` at zero velocity | Highest priority. The axis stays in Stopping while `Execute` is TRUE. |
| `MC_TorqueControl` | `Torque`, `TorqueRamp`, `Velocity` limit | `InTorque` | Switches the axis to torque (force) mode. Availability is platform-dependent. |
| `MC_PositionProfile`, `MC_VelocityProfile`, `MC_AccelerationProfile` | Profile table, `TimeScale`, `PositionScale`/`VelocityScale`/`AccelerationScale`, `Offset` | `Done` | Executes a time-based profile defined as a table. |

**Stopping distance (jerk ignored):**

$$d_{stop}=\frac{v^2}{2\,a_{dec}}$$

**Example:** An axis moving at 200 mm/s halted with a deceleration of 1000 mm/s² travels $200^2/(2\cdot1000)=20$ mm before standstill. Jerk limiting lengthens this distance.

#### Multi-Axis Synchronized Blocks

| Block | Purpose | Completion |
| --- | --- | --- |
| `MC_GearIn` | Velocity-ratio coupling (`RatioNumerator` / `RatioDenominator`) | `InGear` |
| `MC_GearInPos` | Position-synchronous gearing to defined master and slave positions | `InSync` |
| `MC_GearOut` | Decouple from a gear | `Done` |
| `MC_CamTableSelect` | Select a cam table for a master/slave pair | `Done` (outputs `CamTableID`) |
| `MC_CamIn` | Engage the slave on the cam | `InSync`, `EndOfProfile` |
| `MC_CamOut` | Decouple from a cam | `Done` |
| `MC_PhasingAbsolute` / `MC_PhasingRelative` | Shift the slave phase relative to the master | `Done` |
| `MC_CombineAxes` | Slave position as sum or difference of two masters | `InSync` |

**Refresher:** Gearing couples slave to master as $\theta_s=\frac{N}{D}\theta_m+\theta_{off}$. Camming defines slave position as $y=f(x)$ of master position. Both put the slave into **SynchronizedMotion**.

#### Sensing and Output Blocks

| Block | Purpose |
| --- | --- |
| `MC_TouchProbe` | Captures the axis position at a hardware trigger edge (`TriggerInput`), optionally within a window (`WindowOnly`, `FirstPosition`, `LastPosition`). Output `RecordedPosition`. |
| `MC_AbortTrigger` | Cancels a pending touch-probe capture. |
| `MC_DigitalCamSwitch` | Switches digital outputs on and off at configured positions of the axis (position-dependent outputs with optional lead time compensation). |

### Command Interaction and Buffer Modes

When a command is issued while another one controls the axis, the `BufferMode` input defines what happens.

| BufferMode | Behavior |
| --- | --- |
| `mcAborting` (default) | New command replaces the active one immediately. The old block reports `CommandAborted`. |
| `mcBuffered` | New command starts after the active one completes. The axis is at standstill (zero velocity) between moves. |
| `mcBlendingLow` | Moves are blended. The junction velocity is the **lower** of the two programmed velocities. |
| `mcBlendingPrevious` | Junction velocity is that of the **previous** move. |
| `mcBlendingNext` | Junction velocity is that of the **next** move. |
| `mcBlendingHigh` | Junction velocity is the **higher** of the two. |

Blending avoids stopping at the junction. The new block is `Busy` as soon as it is queued and becomes `Active` when it takes control.

**Example:** Two consecutive absolute moves on one axis, starting at rest at 0 mm. Move 1 goes to 100 mm at 50 mm/s. Move 2 goes to 200 mm at 100 mm/s. Both use 100 mm/s² for acceleration and deceleration. The figures below assume ideal trapezoidal profiles and a junction at the lower programmed velocity.

- **Buffered:** Move 1 takes $100/50+50/100=2.5$ s. Move 2 takes $100/100+100/100=2.0$ s (the profile is exactly triangular). Total: **4.5 s**, with a stop at 100 mm.
- **BlendingLow:** Move 1 reaches 100 mm at 50 mm/s after 2.25 s (0.5 s ramp, 1.75 s cruise, no deceleration). Move 2 accelerates from 50 to 100 mm/s (37.5 mm, 0.5 s), cruises for 12.5 mm (0.125 s), and decelerates to rest (50 mm, 1.0 s), taking 1.625 s. Total: **3.875 s**, a saving of 0.625 s.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img" aria-labelledby="bv1">
<title id="bv1">Buffered vs BlendingLow Velocity Profiles (svg_diagram)</title>
<rect width="700" height="330" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1b2631">Buffered vs BlendingLow Velocity Profiles (svg_diagram)</text>
<g stroke="#d5dbdb" stroke-width="1">
<line x1="70" y1="50" x2="650" y2="50" />
<line x1="70" y1="150" x2="650" y2="150" />
<line x1="198.9" y1="50" x2="198.9" y2="250" />
<line x1="327.8" y1="50" x2="327.8" y2="250" />
<line x1="456.7" y1="50" x2="456.7" y2="250" />
<line x1="585.6" y1="50" x2="585.6" y2="250" />
</g>
<line x1="70" y1="250" x2="650" y2="250" stroke="#1b2631" stroke-width="2" />
<line x1="70" y1="50" x2="70" y2="250" stroke="#1b2631" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="11" fill="#1b2631" text-anchor="middle">
<text x="70" y="268">0</text>
<text x="198.9" y="268">1</text>
<text x="327.8" y="268">2</text>
<text x="456.7" y="268">3</text>
<text x="585.6" y="268">4</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#1b2631" text-anchor="end">
<text x="62" y="254">0</text>
<text x="62" y="154">50</text>
<text x="62" y="54">100</text>
</g>
<text x="360" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1b2631">Time (s)</text>
<text x="20" y="150" text-anchor="middle" transform="rotate(-90 20 150)" font-family="Arial, sans-serif" font-size="12" fill="#1b2631">Velocity (mm/s)</text>
<polyline fill="none" stroke="#2874a6" stroke-width="2.5" stroke-dasharray="7,4" points="70,250 134.4,150 327.8,150 392.3,250 521.2,50 650,250" />
<polyline fill="none" stroke="#c0392b" stroke-width="2.5" points="70,250 134.4,150 360,150 424.5,50 440.6,50 569.5,250" />
<line x1="400" y1="62" x2="430" y2="62" stroke="#c0392b" stroke-width="2.5" />
<text x="436" y="66" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">BlendingLow: 3.875 s</text>
<line x1="400" y1="80" x2="430" y2="80" stroke="#2874a6" stroke-width="2.5" stroke-dasharray="7,4" />
<text x="436" y="84" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">Buffered: 4.5 s</text>
<text x="300" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">junction at 100 mm: 50 mm/s</text>
<text x="350" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">Move 1: 100 mm at 50 mm/s. Move 2: 100 mm at 100 mm/s. Acceleration 100 mm/s^2.</text>
</svg>

**Priority and interaction notes:**

- `MC_Stop` has the highest priority. While its `Execute` is TRUE, other motion commands generate errors. Releasing `Execute` after the axis has stopped returns the axis to Standstill.
- `MC_Halt` is an ordinary command. A subsequent motion command can abort it, which is a common cause of an axis that "restarts" unexpectedly after a halt.
- A block aborted by another command reports `CommandAborted`. Program logic that interprets this as a failure or as a completion should be written explicitly.
- Precise behavior of blending at very short segments or with inconsistent parameters is implementation-dependent.

### Homing

`MC_Home` brings the axis to a defined reference and sets its position coordinate. The procedure is configured in the axis (or chosen through a `HomingMode` input in later versions). Part 5 of the specification adds individual **homing step blocks** that can be composed into custom sequences. Names commonly given for these include `MC_StepAbsoluteSwitch`, `MC_StepLimitSwitch`, `MC_StepRefPulse`, `MC_StepDistanceCoded`, and `MC_StepBlock`. Block availability and exact names vary, so check the vendor documentation.

| Homing method | Principle | Typical use |
| --- | --- | --- |
| Limit switch | Move to a hardware limit, back off, optionally find the encoder index | Linear axes without a dedicated home sensor |
| Absolute (home) switch | Search for a dedicated reference switch edge | General-purpose linear and rotary axes |
| Reference pulse (index) | Use the encoder index pulse for fine alignment | High repeatability after a switch search |
| Block (hard stop) | Drive against a mechanical stop and detect torque or following error | Axes without switches, with robust mechanics |
| Direct / set position | Define the current position as the reference | Absolute encoders, already-known positions |

Absolute (multiturn) encoders usually need no homing after commissioning, but the offset between encoder zero and machine zero still has to be established once.

### Coordinated Motion (Part 4)

Part 4 extends the single-axis model to **axes groups**. A group is a set of axes treated as a kinematic unit (for example an XY gantry), referenced by a variable such as `AXES_GROUP_REF`. **Interpolation** is the generation of intermediate setpoints for several axes so that a tool point follows a straight line or circular arc at a controlled speed. Part 4 blocks use this to move groups along defined paths.

| Block | Purpose |
| --- | --- |
| `MC_AddAxisToGroup`, `MC_RemoveAxisFromGroup` | Build the group and assign axis order. |
| `MC_GroupEnable`, `MC_GroupDisable` | Enable or disable the group. |
| `MC_MoveLinearAbsolute` / `MC_MoveLinearRelative` | Straight-line path moves. |
| `MC_MoveCircularAbsolute` / `MC_MoveCircularRelative` | Circular arcs (border, center, or radius mode). |
| `MC_MoveDirectAbsolute` / `MC_MoveDirectRelative` | Move without a defined path (each axis on its own profile). |
| `MC_GroupStop`, `MC_GroupHalt`, `MC_GroupInterrupt`, `MC_GroupContinue` | Group stop, halt, pause, and resume. |
| `MC_GroupSetOverride` | Scale path dynamics. |
| `MC_GroupReadActualPosition`, `MC_GroupReadError`, `MC_GroupReset` | Monitoring and recovery. |

The group has its own state machine (for example GroupDisabled, GroupStandby, GroupMoving, GroupHoming, GroupStopping, GroupErrorStop), analogous to the single-axis model. Buffer and transition modes apply between path segments, and `TransitionMode` with `TransitionParameter` controls corner behavior.

### Complete Example: Pick-and-Place Axis

**Example:** A linear axis (user units: mm) powers up, homes, and then repeatedly moves to a pick position (250 mm) and a place position (50 mm) on each cycle-start request. A controlled stop request uses `MC_Stop`. Any fault leads to a state from which the operator can reset and re-home. Data types, enumerator names, and the `ErrorID` type vary by library, so adjust them to the target platform.

```iecst
TYPE E_AxisSeq :
(
    SEQ_INIT,
    SEQ_POWER,
    SEQ_HOME,
    SEQ_READY,
    SEQ_MOVE_PICK,
    SEQ_MOVE_PLACE,
    SEQ_STOPPING,
    SEQ_FAULT
);
END_TYPE

PROGRAM Prg_PickPlaceAxis
VAR
    axLinear     : AXIS_REF;

    fbPower      : MC_Power;
    fbReset      : MC_Reset;
    fbHome       : MC_Home;
    fbMovePick   : MC_MoveAbsolute;
    fbMovePlace  : MC_MoveAbsolute;
    fbStop       : MC_Stop;
    fbReadSts    : MC_ReadStatus;
    fbReadErr    : MC_ReadAxisError;

    eSeq         : E_AxisSeq := SEQ_INIT;

    xEnable      : BOOL;     // machine enable (after safety release)
    xCycleStart  : BOOL;     // request one pick-and-place cycle
    xStopReq     : BOOL;     // request controlled stop
    xFaultReset  : BOOL;     // operator reset

    xHomeExec, xPickExec, xPlaceExec, xStopExec, xResetExec : BOOL;

    udiBlockErr  : UDINT;    // match the library's ErrorID type
    udiAxisErr   : UDINT;
END_VAR

// ---- Cyclic block calls (every scan, never inside conditionals) ----
fbPower(Axis := axLinear, Enable := xEnable,
        Enable_Positive := TRUE, Enable_Negative := TRUE);
fbReadSts(Axis := axLinear, Enable := TRUE);
fbReadErr(Axis := axLinear, Enable := TRUE);
fbReset(Axis := axLinear, Execute := xResetExec);
fbHome(Axis := axLinear, Execute := xHomeExec, Position := 0.0);
fbMovePick(Axis := axLinear, Execute := xPickExec, Position := 250.0,
           Velocity := 500.0, Acceleration := 2000.0,
           Deceleration := 2000.0, Jerk := 20000.0);
fbMovePlace(Axis := axLinear, Execute := xPlaceExec, Position := 50.0,
            Velocity := 500.0, Acceleration := 2000.0,
            Deceleration := 2000.0, Jerk := 20000.0);
fbStop(Axis := axLinear, Execute := xStopExec,
       Deceleration := 5000.0, Jerk := 50000.0);

// ---- Supervision: enable loss, faults, controlled stop ----
IF NOT xEnable AND eSeq <> SEQ_FAULT THEN
    xHomeExec := FALSE; xPickExec := FALSE; xPlaceExec := FALSE;
    xStopExec := FALSE; xResetExec := FALSE;
    eSeq := SEQ_INIT;

ELSIF eSeq <> SEQ_FAULT AND eSeq <> SEQ_INIT AND
      (fbPower.Error OR fbHome.Error OR fbMovePick.Error OR
       fbMovePlace.Error OR fbStop.Error OR fbReadSts.ErrorStop) THEN
    xHomeExec := FALSE; xPickExec := FALSE; xPlaceExec := FALSE;
    xStopExec := FALSE;
    udiAxisErr := fbReadErr.AxisErrorID;
    IF fbHome.Error THEN udiBlockErr := fbHome.ErrorID;
    ELSIF fbMovePick.Error THEN udiBlockErr := fbMovePick.ErrorID;
    ELSIF fbMovePlace.Error THEN udiBlockErr := fbMovePlace.ErrorID;
    ELSIF fbStop.Error THEN udiBlockErr := fbStop.ErrorID;
    ELSIF fbPower.Error THEN udiBlockErr := fbPower.ErrorID;
    END_IF
    eSeq := SEQ_FAULT;

ELSIF xStopReq AND (eSeq = SEQ_HOME OR eSeq = SEQ_READY OR
                    eSeq = SEQ_MOVE_PICK OR eSeq = SEQ_MOVE_PLACE) THEN
    xHomeExec := FALSE; xPickExec := FALSE; xPlaceExec := FALSE;
    xStopExec := TRUE;
    eSeq := SEQ_STOPPING;
END_IF

// ---- Sequence ----
CASE eSeq OF
    SEQ_INIT:
        xCycleStart := FALSE;
        IF xEnable THEN
            eSeq := SEQ_POWER;
        END_IF

    SEQ_POWER:
        IF fbPower.Status THEN
            xHomeExec := TRUE;
            eSeq := SEQ_HOME;
        END_IF

    SEQ_HOME:
        IF fbHome.Done THEN
            xHomeExec := FALSE;
            eSeq := SEQ_READY;
        END_IF

    SEQ_READY:
        IF xCycleStart AND NOT xStopReq THEN
            xPickExec := TRUE;
            eSeq := SEQ_MOVE_PICK;
        END_IF

    SEQ_MOVE_PICK:
        IF fbMovePick.Done THEN
            xPickExec  := FALSE;
            xPlaceExec := TRUE;
            eSeq := SEQ_MOVE_PLACE;
        ELSIF fbMovePick.CommandAborted THEN
            xPickExec := FALSE;
            eSeq := SEQ_READY;
        END_IF

    SEQ_MOVE_PLACE:
        IF fbMovePlace.Done THEN
            xPlaceExec  := FALSE;
            xCycleStart := FALSE;
            eSeq := SEQ_READY;
        ELSIF fbMovePlace.CommandAborted THEN
            xPlaceExec := FALSE;
            eSeq := SEQ_READY;
        END_IF

    SEQ_STOPPING:
        IF fbStop.Done AND NOT xStopReq THEN
            xStopExec   := FALSE;
            xCycleStart := FALSE;
            eSeq := SEQ_READY;
        END_IF

    SEQ_FAULT:
        IF xFaultReset THEN
            xResetExec := TRUE;
        END_IF
        IF fbReset.Done THEN
            xResetExec  := FALSE;
            xFaultReset := FALSE;
            eSeq := SEQ_INIT;     // re-power and re-home after a fault
        END_IF
END_CASE
```

**Output**

- After `xEnable` is set, the axis is powered and homed, and the sequence waits in `SEQ_READY`.
- Each `xCycleStart` produces one move to 250 mm followed by a move to 50 mm. The program releases each block's `Execute` as soon as that block reports `Done`.
- `xStopReq` triggers `MC_Stop`. The sequence stays in `SEQ_STOPPING` until the axis has stopped **and** `xStopReq` is released, which matches the Stopping-state rule.
- Any block error or axis ErrorStop moves the sequence to `SEQ_FAULT`. After the cause is removed, `xFaultReset` triggers `MC_Reset`, and the sequence restarts from `SEQ_INIT` (re-power and re-home).
- Behavior of individual outputs (for example when `CommandAborted` appears) can differ slightly between libraries, so test each path on the target system.

### Common Pattern: Jog

Jogging uses `MC_MoveVelocity` while a button is held and `MC_Halt` when it is released.

```iecst
PROGRAM Prg_Jog
VAR
    axJog        : AXIS_REF;
    fbJogMove    : MC_MoveVelocity;
    fbJogHalt    : MC_Halt;
    ftJog        : F_TRIG;
    xJogFwd      : BOOL;     // momentary pushbutton
    xJogRev      : BOOL;
    xJogActive   : BOOL;
    eJogDir      : MC_DIRECTION := mcPositiveDirection;
END_VAR

xJogActive := xJogFwd XOR xJogRev;     // opposing buttons cancel
IF xJogRev THEN
    eJogDir := mcNegativeDirection;
ELSE
    eJogDir := mcPositiveDirection;
END_IF

ftJog(CLK := xJogActive);

fbJogMove(Axis := axJog, Execute := xJogActive, Velocity := 100.0,
          Acceleration := 500.0, Deceleration := 500.0, Jerk := 5000.0,
          Direction := eJogDir);

fbJogHalt(Axis := axJog, Execute := ftJog.Q,
          Deceleration := 500.0, Jerk := 5000.0);
```

**Output:** Pressing a jog button starts a velocity move. Releasing it produces a one-scan `Execute` pulse on `MC_Halt`, which aborts the velocity command (`CommandAborted` on `fbJogMove`) and decelerates the axis to standstill. The direction is latched at the rising edge, so the program does not change direction while a jog is active.

### Platform Implementations

| Platform | Library or technology | Notes |
| --- | --- | --- |
| Beckhoff TwinCAT | `Tc2_MC2` / `Tc3_MC2` libraries, `AXIS_REF` | `MC_Power` also provides an `Override` input. Extensions with `_BK` suffix or `MC_` additions exist. |
| Siemens S7-1500 / S7-1500T | Technology objects (for example `TO_PositioningAxis`, `TO_SynchronousAxis`) | The technology object is passed as the `Axis` input. Blocks such as `MC_Power` have additional parameters (for example `StartMode`, `StopMode`). Some blocks are Siemens-specific (for example jog and command-table blocks). |
| CODESYS SoftMotion | `SoftMotion` libraries with `AXIS_REF_SM3` | PLCopen blocks plus CNC and robotics extensions. Used by many OEM controllers. |
| Omron Sysmac | `_sAXIS_REF`, `MC_` blocks | Motion runs on the NJ/NX motion core. Group blocks (for example `MC_MoveLinear`) cover coordinated motion. |
| B&R Automation Studio | `Acp10_MC` library with `MC_BR_` prefixed blocks | Axis reference is typically an NC object reference. Many blocks have B&R-specific parameter structures. |
| Rockwell Logix | Native motion instructions (`MSO`, `MSF`, `MAS`, `MAH`, `MAM`, `MAJ`, `MAG`, `MAPC`, `MCLM`, `MCCM`) | Not PLCopen blocks, but the concepts map: `MSO` to `MC_Power`, `MAH` to `MC_Home`, `MAM` to `MC_MoveAbsolute`/`MC_MoveRelative`, `MAJ` to `MC_MoveVelocity`, `MAG` to `MC_GearIn`, `MAPC` to `MC_CamIn`. State models and instruction behavior differ. |

Names, versions, and parameter lists change between releases. Consult the current manual of the specific firmware and library.

### Best Practices

1. **Structure by axis:** Group an axis, its block instances, and its sequence into one program organization unit (POU) or function block, so that commands for one axis come from one place.
2. **Guarantee single control:** Have exactly one piece of logic issue motion commands to an axis at a time. Mixing manual and automatic modes needs an explicit hand-over.
3. **Release `Execute` deliberately:** Drop it after `Done`, `Error`, or `CommandAborted`. A block stuck at TRUE cannot be re-triggered.
4. **Monitor both error levels:** Read block `Error` and axis state (`MC_ReadStatus`, `MC_ReadAxisError`).
5. **Re-establish a safe state after faults:** Decide whether to re-home after an ErrorStop. If the position reference may be lost (encoder fault, power loss, collision), re-home.
6. **Validate parameters:** Keep velocity, acceleration, and jerk within the axis application limits, and check the range before triggering a command.
7. **Prefer buffered and blending modes over polling:** Queuing the next move avoids dead time between segments and removes timing dependence on the PLC scan.
8. **Commission with simulated or virtual axes** where the platform supports them, then with the real axis at low velocity and override.
9. **Log `ErrorID` values** with the axis state at the moment of failure to speed up diagnosis.

### Troubleshooting

| Symptom | Likely causes | Actions |
| --- | --- | --- |
| Block never completes (no `Done`) | Block not called every cycle, called conditionally, or `Execute` never saw a rising edge | Call the instance unconditionally each scan. Toggle `Execute` FALSE then TRUE. |
| Command rejected with `Error` | Axis disabled, in ErrorStop, or in Stopping | Check `MC_Power.Status` and `MC_ReadStatus`. Reset and release `MC_Stop.Execute`. |
| Axis stays in Stopping | `MC_Stop.Execute` still TRUE | Release `Execute` after `Done`. |
| Move stops early or restarts unexpectedly | A later command aborted it (`mcAborting`), often from a second block or `MC_Halt` | Look for `CommandAborted`. Use `mcBuffered` or blending. Ensure only one source issues commands. |
| New values ignored while running | Inputs latched at the rising edge | Re-trigger the command, or use `MC_SetOverride` or a superimposed move. |
| Position drifts between cycles | Repeated `MC_MoveRelative` with stop errors, rounding, or slip | Use `MC_MoveAbsolute` or `MC_MoveAdditive`. Re-home periodically. |
| Axis will not leave ErrorStop | Cause of the error is still present, or power remained enabled with the drive fault latched | Remove the cause, run `MC_Reset`, and toggle `MC_Power` if the drive requires it. |
| Sequence skips steps | `Done` still TRUE from the previous cycle | Release `Execute`, and gate state transitions on the specific instance's outputs. |
| Velocity lower than programmed | Short travel (triangular profile), axis application limits, or override below 100 percent | Compare $L$ with $v^2/a$. Check `MaxVelocityAppl` and the `MC_SetOverride` factors. |
| Unexpected jolt on a velocity command | Zero or missing `Jerk` interpreted as unlimited | Provide a jerk value, or check the library default. |

### Safety and Reliability Considerations

- **Safety functions are independent:** Safe Torque Off, Safe Stop, and Safely Limited Speed are implemented in the drive or a safety controller. PLCopen blocks must not be relied on for personnel protection. `MC_Stop` and `MC_Halt` are functional stops.
- **Controlled stop versus ErrorStop:** Define how the axis decelerates on a fault and whether the brake is applied. Verify the actual ErrorStop behavior of the drive, because it is configured outside the function blocks.
- **Limits stay active:** Keep software limits, hardware limit inputs, and following-error monitoring enabled during motion commands.
- **Gravity and vertical axes:** On power loss or `MC_Power` disable, a vertical axis can fall unless a brake engages. Sequence brake release with `MC_Power` and verify the platform's brake handling.
- **Program task and watchdog:** Motion blocks depend on regular scan execution. A long or stalled task delays command handling, so keep the motion-related task cycle time bounded and monitored.
- **Behavior may vary:** Edge cases (abort during blending, `MC_SetPosition` while moving, power-off during motion) differ between platforms and should be tested on the target system.

**Conclusion**

PLCopen Motion Control provides a common command vocabulary for axes: administrative blocks to power and monitor, motion blocks to move and stop, synchronization blocks to couple axes, and coordinated blocks to move groups along paths. The key to using it correctly is understanding its semantics rather than its names: edge and level triggering, parameter latching, the axis state machine, command arbitration through buffer modes, and the separation between block errors and axis errors. Structured sequences that call every block every cycle, release `Execute` deliberately, and handle faults explicitly are portable in structure, while parameter types, library behavior, and drive-level actions still need to be verified against the documentation of each platform.

**Related Topics**

- Axis configuration: scaling, modulo axes, software limits, and following-error limits
- Servo drive profiles and fieldbus interfaces (CiA 402 over EtherCAT, Sercos III, PROFIdrive)
- Electronic gearing and camming in depth
- Linear, circular, and helical interpolation with axes groups
- Motion profile generation: trapezoidal, S-curve, and jerk-limited trajectories
- Homing methods and absolute encoder commissioning
- Touch-probe, registration, and digital cam switch applications
- Torque and force control modes
- Fault handling, diagnostics, and ErrorID management for motion systems
- Safe motion functions (STO, SS1, SLS) in servo drives