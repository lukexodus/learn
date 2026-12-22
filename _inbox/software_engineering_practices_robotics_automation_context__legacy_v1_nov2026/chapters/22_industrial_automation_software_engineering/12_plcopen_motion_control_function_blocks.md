## PLCopen Motion Control Function Blocks


PLCopen Motion Control is a vendor-independent specification, built on IEC 61131-3, that standardizes how PLC programs command axes. It defines a library of function blocks (FBs) such as `MC_Power`, `MC_MoveAbsolute`, `MC_GearIn`, and `MC_CamIn`. It also defines a common axis state machine, uniform input and output semantics, and rules for how commands interact. The goal is portable motion code with a consistent vocabulary across drives, controllers, and vendors. The specification is a PLCopen recommendation, not an IEC standard.

This reference covers the specification parts, core concepts, the axis state diagram, the FB catalog, command timing and output semantics, buffering and blending, motion profile mathematics, administrative and parameter blocks, synchronized motion (gearing, camming, phasing, touch probes), coordinated motion, homing, drive and runtime integration, error handling, a complete axis manager in IEC 61131-3 Structured Text (ST), vendor mappings, testing, and anti-patterns. Library names, input names (for example `EnablePositive` versus `Enable_Positive`), data types (`REAL` versus `LREAL`), and optional inputs differ between CODESYS SoftMotion, TwinCAT 3, Siemens TIA Portal, Omron Sysmac, and others, so verify against your target library.

---

### Specification Landscape

| Part | Title | Scope |
| --- | --- | --- |
| Part 1 | Function Blocks for Motion Control | Core FBs: administrative, single-axis, and multi-axis (gearing, camming, phasing); the axis state diagram. Version 2.0 was published in 2011 [Unverified: confirm the latest edition on the PLCopen site] |
| Part 2 | Extensions | Additional FBs beyond the core set. [Unverified: the assignment of individual blocks (for example MC_DigitalCamSwitch, MC_TorqueControl) to Part 1 or Part 2 varies by edition] |
| Part 3 | User Guidelines | Application guidance and usage examples |
| Part 4 | Coordinated Motion | Axes groups, linear and circular interpolation, kinematic transformations, conveyor and rotary-table tracking |
| Part 5 | Homing Procedures | Standardized homing procedure FBs |
| Part 6 | Fluid Power Extensions | Hydraulic and pneumatic axis extensions |

Vendors usually implement a subset of Parts 1 and 4, plus vendor extensions. PLCopen also offers compliance testing with levels of conformance [Unverified: level definitions and the current program], so a library claiming PLCopen support may cover only part of the specification.

**Relationship to IEC 61131-3.** IEC 61131-3 supplies the language mechanism (function blocks, instances, `VAR_IN_OUT`, enumerations). PLCopen Motion Control supplies the semantics, meaning the names, parameters, and behavior of a motion library written in that mechanism. The motion kernel that interpolates setpoints usually runs in a separate, faster, vendor-specific task. The FBs act as a command interface to that kernel.

---

### Core Concepts

#### Axis reference

An axis is identified by a reference variable of the type `AXIS_REF`, a vendor-specific structure or handle that is bound to a configured axis (drive, encoder, scaling, limits) in the engineering tool. Every motion FB receives it as `VAR_IN_OUT`, which passes it by reference, so all FB instances commanding one axis operate on the same underlying axis object. Multi-axis blocks take `Master` and `Slave` axis references. Group blocks (Part 4) take an `AXES_GROUP_REF`.

#### Units

Positions, velocities, accelerations, and jerks are expressed in user-defined units.

| Quantity | Unit | Typical Input |
| --- | --- | --- |
| Position / Distance | $u$ (mm, degrees, counts) | `Position`, `Distance` |
| Velocity | $u/s$ | `Velocity` |
| Acceleration / Deceleration | $u/s^2$ | `Acceleration`, `Deceleration` |
| Jerk | $u/s^3$ | `Jerk` |

The specification types these values as `REAL`, while most vendor libraries use `LREAL`. Scaling from encoder increments to user units is configured in the axis, never in the application logic. For a drive with $N_{inc}$ encoder increments per motor revolution, gear ratio $i$ (motor revolutions per output revolution), and a lead screw advance $p$ per output revolution:

$$k = \frac{p}{N_{inc}\cdot i}$$

where $k$ is the user-unit distance per increment.

**Example**: $N_{inc}=2^{20}=1048576$, $i=10$, $p=20$ mm.

**Output**: $k = 20/(1048576 \times 10) \approx 1.907\times10^{-6}$ mm per increment, about 1.9 nm of resolution before considering mechanical error.

**Modulo axes** (rotary tables, endless belts) wrap their position within a modulo range. The `Direction` input of absolute moves is meaningful for modulo axes (`mcShortestWay`, `mcPositiveDirection`, `mcNegativeDirection`, `mcCurrentDirection`). Its handling on linear axes is implementation-specific.

#### Two families of function blocks

| Family | Trigger | Typical Outputs | Examples |
| --- | --- | --- | --- |
| Execute-type (command) | Rising edge of `Execute` | `Done`, `Busy`, `Active`, `CommandAborted`, `Error`, `ErrorID` | `MC_MoveAbsolute`, `MC_Home`, `MC_Halt`, `MC_Stop`, `MC_Reset`, `MC_GearIn` |
| Enable-type (continuous) | Level of `Enable` | `Valid`, `Busy`, `Error`, `ErrorID`, plus data outputs | `MC_Power`, `MC_ReadStatus`, `MC_ReadActualPosition`, `MC_ReadAxisError`, `MC_SetOverride` |

Input values of Execute-type blocks are captured at the rising edge of `Execute`. Changing `Position` or `Velocity` afterwards has no effect unless the block provides an optional `ContinuousUpdate` input (introduced in version 2.0 for selected blocks) or is re-triggered.

#### Command model

At any moment, one command controls the axis. A function block that controls the axis reports `Active`. A command that has been accepted but not yet in control, such as a buffered one, reports `Busy` without `Active`. A new motion command normally takes over, and the command it replaces reports `CommandAborted`.

---

### Axis State Diagram

PLCopen defines a single state machine per axis. Its states are Disabled, Standstill, Homing, Stopping, DiscreteMotion, ContinuousMotion, SynchronizedMotion, and ErrorStop. Which command is allowed, and which state results, is determined by this diagram.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill : MC_Power Status TRUE
    Standstill --> Disabled : MC_Power Enable FALSE
    Standstill --> Homing : MC_Home
    Homing --> Standstill : Done
    Standstill --> DiscreteMotion : MC_MoveAbsolute, MC_MoveRelative, MC_MoveAdditive
    DiscreteMotion --> Standstill : Done or MC_Halt Done
    Standstill --> ContinuousMotion : MC_MoveVelocity
    DiscreteMotion --> ContinuousMotion : MC_MoveVelocity
    ContinuousMotion --> DiscreteMotion : discrete move command
    ContinuousMotion --> Standstill : MC_Halt Done
    Standstill --> SynchronizedMotion : MC_GearIn, MC_CamIn
    SynchronizedMotion --> ContinuousMotion : MC_GearOut, MC_CamOut
    SynchronizedMotion --> DiscreteMotion : discrete move command
    SynchronizedMotion --> Standstill : MC_Halt Done
    Standstill --> Stopping : MC_Stop
    DiscreteMotion --> Stopping : MC_Stop
    ContinuousMotion --> Stopping : MC_Stop
    SynchronizedMotion --> Stopping : MC_Stop
    Homing --> Stopping : MC_Stop
    Stopping --> Standstill : Done and Execute FALSE
    state "Any state" as AnyState
    AnyState --> ErrorStop : axis error
    ErrorStop --> Standstill : MC_Reset, power on
    ErrorStop --> Disabled : MC_Reset, power off
```

**State semantics:**

- **Disabled**: the power stage is off. Motion commands are rejected with an error.
- **Standstill**: powered with no motion command active. It is the only state from which homing can start.
- **Homing**: a homing procedure is running. Only `MC_Stop` (and an error) can interrupt it.
- **DiscreteMotion**: a motion with a defined end (absolute, relative, additive moves, and `MC_Halt`).
- **ContinuousMotion**: a motion with no defined end (`MC_MoveVelocity`, or the axis after `MC_GearOut` or `MC_CamOut`). The axis keeps moving until another command changes it.
- **SynchronizedMotion**: the axis follows a master (gearing or camming).
- **Stopping**: an `MC_Stop` is in progress, and the axis stays here while `Execute` of `MC_Stop` is TRUE. Other motion commands are rejected, and the axis returns to Standstill only when the stop has completed and `Execute` is FALSE.
- **ErrorStop**: an axis error occurred. The axis performs the configured error reaction, motion commands are rejected, and `MC_Reset` is required.

#### Command acceptance matrix (illustrative)

| Current State | MC_Home | MC_MoveAbsolute | MC_MoveVelocity | MC_Halt | MC_Stop | MC_GearIn | MC_Reset |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Disabled | Error | Error | Error | Error | Error | Error | No effect |
| Standstill | Homing | DiscreteMotion | ContinuousMotion | Done, remains Standstill | Stopping | SynchronizedMotion | No effect |
| DiscreteMotion | Error | New move aborts the old one | ContinuousMotion | Slows to Standstill | Stopping | SynchronizedMotion | No effect |
| ContinuousMotion | Error | DiscreteMotion | Velocity changes | Slows to Standstill | Stopping | SynchronizedMotion | No effect |
| SynchronizedMotion | Error | DiscreteMotion | ContinuousMotion | Slows to Standstill | Stopping | New gear replaces the old | No effect |
| Homing | Error | Error | Error | Error | Stopping | Error | No effect |
| Stopping | Error | Error | Error | Error | Remains Stopping | Error | [Inference: vendor-dependent] |
| ErrorStop | Error | Error | Error | Error | Error | Error | Standstill or Disabled |

The matrix summarizes the usual behavior of the state diagram. Individual libraries can differ at the edges (for example `MC_Halt` in Standstill, or `MC_Reset` in Stopping), so derive your test matrix from the vendor's documentation.

---

### Function Block Catalog

#### Administrative blocks

| Function Block | Type | Purpose | Key Inputs | Key Outputs |
| --- | --- | --- | --- | --- |
| `MC_Power` | Enable | Enables or disables the power stage and control loop | `Enable`, `EnablePositive`, `EnableNegative` | `Status`, `Valid`, `Error`, `ErrorID` |
| `MC_Reset` | Execute | Clears axis errors and leaves ErrorStop | `Execute` | `Done`, `Busy`, `Error`, `ErrorID` |
| `MC_Home` | Execute | Executes the configured homing procedure | `Position`, `BufferMode` | `Done`, `Busy`, `Active`, `CommandAborted`, `Error` |
| `MC_Stop` | Execute | Stops the axis and locks it in Stopping while `Execute` is TRUE | `Deceleration`, `Jerk` | `Done`, `Busy`, `Active`, `Error` |
| `MC_Halt` | Execute | Decelerates to standstill; can be aborted by later motion commands | `Deceleration`, `Jerk`, `BufferMode` | `Done`, `Busy`, `Active`, `CommandAborted`, `Error` |
| `MC_SetPosition` | Execute | Redefines the axis position without moving | `Position`, `Relative`, `ExecutionMode` | `Done`, `Busy`, `Error` |
| `MC_SetOverride` | Enable | Scales velocity, acceleration, and jerk by factors | `VelFactor`, `AccFactor`, `JerkFactor` | `Enabled`, `Busy`, `Error` |
| `MC_ReadStatus` | Enable | Reports the axis state as Boolean flags | `Enable` | `Valid`, `ErrorStop`, `Disabled`, `Stopping`, `Homing`, `Standstill`, `DiscreteMotion`, `ContinuousMotion`, `SynchronizedMotion` |
| `MC_ReadAxisError` | Enable | Reports the axis-level error | `Enable` | `Valid`, `Error`, `ErrorID`, `AxisErrorID` |
| `MC_ReadActualPosition`, `MC_ReadActualVelocity`, `MC_ReadActualTorque` | Enable | Reads actual values | `Enable` | `Valid`, `Position` / `Velocity` / `Torque` |
| `MC_ReadParameter`, `MC_ReadBoolParameter`, `MC_WriteParameter`, `MC_WriteBoolParameter` | Enable / Execute | Reads or writes axis parameters by number | `ParameterNumber`, `Value` | `Valid` / `Done`, `Value` |
| `MC_TouchProbe`, `MC_AbortTrigger` | Execute | Captures axis position on a trigger input | `TriggerInput`, `WindowOnly`, `FirstPosition`, `LastPosition` | `Done`, `RecordedPosition` |
| `MC_DigitalCamSwitch` | Enable | Switches outputs on position ranges | Switch and track configurations | `InOperation`, `Busy`, `Error` |

#### Single-axis motion blocks

| Function Block | Motion Type | Behavior | Completion Output |
| --- | --- | --- | --- |
| `MC_MoveAbsolute` | Discrete | Moves to an absolute position | `Done` |
| `MC_MoveRelative` | Discrete | Moves by a distance relative to the position when the command starts | `Done` |
| `MC_MoveAdditive` | Discrete | Adds a distance to the target of the previous (still running) move | `Done` |
| `MC_MoveSuperimposed` | Discrete | Adds a distance on top of a running move without aborting it | `Done`, `CoveredDistance` |
| `MC_HaltSuperimposed` | Discrete | Halts only the superimposed part of the motion | `Done` |
| `MC_MoveVelocity` | Continuous | Runs at a constant velocity until another command | `InVelocity` |
| `MC_MoveContinuousAbsolute` | Continuous | Moves to a position, then continues at an end velocity | `InEndVelocity` |
| `MC_MoveContinuousRelative` | Continuous | Same, with a relative distance | `InEndVelocity` |
| `MC_PositionProfile`, `MC_VelocityProfile`, `MC_AccelerationProfile` | Profile | Follows a time-based profile table | `Done` |
| `MC_TorqueControl` | Torque | Applies a torque or force with ramp and velocity limit | `InTorque` |

#### Multi-axis blocks

| Function Block | Purpose | Key Inputs | Completion Output |
| --- | --- | --- | --- |
| `MC_GearIn` | Velocity-synchronous gearing of a slave to a master | `Master`, `Slave`, `RatioNumerator`, `RatioDenominator`, dynamics | `InGear` |
| `MC_GearOut` | Disengages the gearing | `Slave` | `Done` |
| `MC_GearInPos` | Gearing with a defined synchronization position pair | `MasterSyncPosition`, `SlaveSyncPosition`, `SyncMode`, `MasterStartDistance` | `StartSync`, `InSync` |
| `MC_CamTableSelect` | Selects a cam profile and returns a table identifier | `CamTable`, `Periodic`, `MasterAbsolute`, `SlaveAbsolute` | `Done`, `CamTableID` |
| `MC_CamIn` | Engages the cam coupling | `MasterOffset`, `SlaveOffset`, `MasterScaling`, `SlaveScaling`, `StartMode`, `CamTableID` | `InSync`, `EndOfProfile` |
| `MC_CamOut` | Disengages the cam | `Slave` | `Done` |
| `MC_Phasing` | Shifts the slave phase relative to the master | `PhaseShift`, `Velocity`, `Acceleration`, `Deceleration`, `Jerk` | `Done`, `CoveredPhaseShift` |
| `MC_CombineAxes` | Superimposes two axes' motions into a third | `Master1`, `Master2`, `CombineMode`, `GearRatio` | `InSync` |

---

### Command Semantics

#### Execute-type timing

For an Execute-type block, the following output rules apply:

- `Busy` is TRUE from the rising edge of `Execute` until the command ends through `Done`, `CommandAborted`, or `Error`.
- `Active` is TRUE while the block has control of the axis.
- `Done`, `CommandAborted`, `Error`, and the `In...` outputs are mutually exclusive.
- The ending output stays TRUE for at least one cycle, and it stays TRUE as long as `Execute` is TRUE. It resets when `Execute` goes FALSE.
- Setting `Execute` FALSE before the command completes does not cancel the motion. It only releases the instance, and the result outputs still pulse for one cycle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 370" width="100%" role="img" aria-label="Timing of an Execute-type motion function block">
<title>Execute-Type Function Block Timing (svg_diagram)</title>
<rect x="0" y="0" width="760" height="370" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Execute-Type Function Block Timing (svg_diagram)</text>
<text x="20" y="75" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Execute</text>
<text x="20" y="145" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Busy</text>
<text x="20" y="215" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Active</text>
<text x="20" y="285" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Done</text>
<line x1="170" y1="44" x2="170" y2="312" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="520" y1="44" x2="520" y2="312" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="600" y1="44" x2="600" y2="312" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<polyline points="130,90 170,90 170,50 600,50 600,90 740,90" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<polyline points="130,160 185,160 185,120 520,120 520,160 740,160" fill="none" stroke="#a16207" stroke-width="2.5" />
<polyline points="130,230 185,230 185,190 520,190 520,230 740,230" fill="none" stroke="#15803d" stroke-width="2.5" />
<polyline points="130,300 520,300 520,260 600,260 600,300 740,300" fill="none" stroke="#b91c1c" stroke-width="2.5" />
<text x="170" y="337" font-family="sans-serif" font-size="11" fill="#1a1a1a">t1: Execute rising edge</text>
<text x="520" y="337" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">t2: target reached, Done set, Busy and Active cleared</text>
<text x="600" y="355" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">t3: Execute cleared, Done cleared</text>
</svg>

Busy and Active are drawn one step after the Execute edge for visibility. In most libraries they rise in the same scan. After t1, the motion kernel takes over the command, so `Done` at t2 can occur many scans later. The caller must keep calling the instance every scan until the command ends.

#### Output summary

| Output | Meaning | Common Pitfall |
| --- | --- | --- |
| `Done` | Command completed successfully | Not set for aborted or failed commands |
| `InVelocity`, `InGear`, `InSync`, `InTorque`, `InEndVelocity` | The commanded steady condition is reached | Does not mean the command ended; the axis keeps running |
| `Busy` | Command accepted and not yet finished | Also TRUE for a queued (buffered) command that is not yet active |
| `Active` | This block controls the axis | Use it, not `Busy`, to detect "my command is moving the axis" |
| `CommandAborted` | Another command took over the axis | Must be handled in sequencer logic |
| `Error`, `ErrorID` | Block-level failure (invalid input, illegal state) | `ErrorID` values are vendor-specific |

#### Command-level versus axis-level errors

A block-level error (for example an invalid velocity, or a command issued in the wrong state) sets that block's `Error` and leaves the axis state unchanged. An axis-level error (following error, limit violation, drive fault) puts the axis into ErrorStop. In that case the active blocks report an error and `MC_ReadAxisError` returns the cause. A block-level error clears when its `Execute` or `Enable` goes FALSE. An axis-level error is cleared by `MC_Reset` after the cause is removed.

#### Calling rules

- Call every instance every scan. A block that is skipped does not update its outputs and may not reset.
- Do not call one instance for more than one axis. An instance holds state tied to the axis it controls.
- Use one task to command a given axis. Two tasks writing commands to one axis create race conditions.
- Re-triggering a busy instance is implementation-specific. Prefer a fresh instance, a falling edge followed by a rising edge, or `ContinuousUpdate`.
- Execution order matters. The order in which instances are called in one scan can determine which command wins or how buffered commands queue. [Inference: confirm in your library's documentation.]

**Example**: minimal single-move handshake.

```iecst
// Called every scan
fbMoveAbs(Axis         := Axis1,
          Execute      := bGo,
          Position     := 250.0,
          Velocity     := 400.0,
          Acceleration := 2000.0,
          Deceleration := 2000.0,
          Jerk         := 20000.0,
          Direction    := mcCurrentDirection,
          BufferMode   := mcAborting);

IF fbMoveAbs.Done OR fbMoveAbs.Error OR fbMoveAbs.CommandAborted THEN
    bGo := FALSE;      // release Execute so the instance resets and can be re-triggered
END_IF
```

**Output**: `bGo` returns to FALSE after the command ends, which clears `Done` on the next scan. Ignoring `Error` and `CommandAborted` here would leave `bGo` TRUE forever after a failure.

---

### Buffering and Blending

The `BufferMode` input controls how a new command relates to a command already running on the same axis. The setting determines whether the previous move is aborted, queued, or blended.

| BufferMode | Behavior |
| --- | --- |
| `mcAborting` | The new command takes over immediately. The previous command reports `CommandAborted`. This is the default. |
| `mcBuffered` | The new command starts after the previous one is `Done`, so the axis stops at the first target. |
| `mcBlendingLow` | At the first target, the axis transitions without stopping, at the lower of the two velocities. |
| `mcBlendingPrevious` | The blending velocity is the velocity of the previous command. |
| `mcBlendingNext` | The blending velocity is the velocity of the next command. |
| `mcBlendingHigh` | The blending velocity is the higher of the two velocities. |

Blending avoids a stop at each waypoint. A blended command reports `Busy` while queued and becomes `Active` when it takes control. Not all libraries implement every mode, and unsupported modes return an error or fall back to another behavior.

**Example**: three-move pick path with blending. Each move needs its own instance, because each is a separate command with its own parameters.

```iecst
PROGRAM PRG_PickPath
VAR
    Axis1   : AXIS_REF;
    fbMv1   : MC_MoveAbsolute;
    fbMv2   : MC_MoveAbsolute;
    fbMv3   : MC_MoveAbsolute;
    iStep   : INT;
    bStart  : BOOL;
    rtStart : R_TRIG;
END_VAR

rtStart(CLK := bStart);

CASE iStep OF
    0:  IF rtStart.Q THEN iStep := 10; END_IF
    10: // first move starts immediately
        fbMv1.Execute := TRUE;
        IF fbMv1.Active THEN iStep := 20; END_IF
    20: // queue the next two moves while the first is active
        fbMv2.Execute := TRUE;
        fbMv3.Execute := TRUE;
        IF fbMv3.Done THEN iStep := 30; END_IF
    30: // release all Execute inputs so the instances reset
        fbMv1.Execute := FALSE;
        fbMv2.Execute := FALSE;
        fbMv3.Execute := FALSE;
        iStep := 0;
END_CASE

fbMv1(Axis := Axis1, Position := 100.0, Velocity := 500.0, Acceleration := 5000.0,
      Deceleration := 5000.0, Jerk := 50000.0, BufferMode := mcAborting);
fbMv2(Axis := Axis1, Position := 250.0, Velocity := 300.0, Acceleration := 5000.0,
      Deceleration := 5000.0, Jerk := 50000.0, BufferMode := mcBlendingNext);
fbMv3(Axis := Axis1, Position := 400.0, Velocity := 500.0, Acceleration := 5000.0,
      Deceleration := 5000.0, Jerk := 50000.0, BufferMode := mcBlendingPrevious);
```

Here `fbMv2` is blended at the velocity of the second move (300 units/s), and `fbMv3` blends at the velocity of the previous move (`fbMv2`'s 300 units/s). A fault or `CommandAborted` in the chain is not handled in this sketch. A production sequence must check `Error` and `CommandAborted` for each instance.

**Output**: with blending, the axis passes position 100 at 300 units/s without stopping, then passes 250 at 300 units/s, and finally decelerates to rest at 400. Using `mcBuffered` for the same sequence would stop the axis at 100 and 250.

#### Changing a target on the fly

| Technique | Mechanism | Caution |
| --- | --- | --- |
| New instance with `mcAborting` | The new command aborts the old one | The old instance reports `CommandAborted`; clear its `Execute` |
| Re-trigger one instance | Drop `Execute` for one scan, then raise it with new inputs | Behavior while busy is implementation-specific |
| `ContinuousUpdate` input | Input changes are applied while `Execute` stays TRUE | Available only on selected blocks and libraries (version 2.0 feature) |
| `MC_MoveSuperimposed` | Adds a distance to the running move | Result is a combined profile; check `CoveredDistance` |

---

### Motion Profile Mathematics

A point-to-point move is generated by the motion kernel from the commanded `Velocity` (the maximum velocity, which is not always reached), `Acceleration`, `Deceleration`, and optionally `Jerk`.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="100%" role="img" aria-label="Trapezoidal and S-curve velocity profiles">
<title>Velocity Profiles for a Point-to-Point Move (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Velocity Profiles for a Point-to-Point Move (svg_diagram)</text>
<line x1="80" y1="280" x2="700" y2="280" stroke="#374151" stroke-width="2" />
<line x1="80" y1="280" x2="80" y2="60" stroke="#374151" stroke-width="2" />
<text x="708" y="284" font-family="sans-serif" font-size="13" fill="#1a1a1a">t</text>
<text x="70" y="56" text-anchor="end" font-family="sans-serif" font-size="13" fill="#1a1a1a">v</text>
<polygon points="80,280 200,90 460,90 580,280" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2.5" />
<path d="M80,280 C140,280 150,90 230,90 L430,90 C510,90 520,280 600,280" fill="none" stroke="#c2410c" stroke-width="2.5" stroke-dasharray="7,4" />
<line x1="200" y1="90" x2="200" y2="280" stroke="#888888" stroke-width="1" stroke-dasharray="4,4" />
<line x1="460" y1="90" x2="460" y2="280" stroke="#888888" stroke-width="1" stroke-dasharray="4,4" />
<text x="74" y="94" text-anchor="end" font-family="sans-serif" font-size="13" fill="#1a1a1a">V</text>
<line x1="80" y1="304" x2="200" y2="304" stroke="#444444" stroke-width="1.5" />
<line x1="200" y1="304" x2="460" y2="304" stroke="#444444" stroke-width="1.5" />
<line x1="460" y1="304" x2="580" y2="304" stroke="#444444" stroke-width="1.5" />
<text x="140" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">T_a = V / a</text>
<text x="330" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">T_c (constant velocity)</text>
<text x="520" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">T_d = V / d</text>
<text x="330" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Area under the curve = distance D</text>
<line x1="520" y1="48" x2="548" y2="48" stroke="#1d4ed8" stroke-width="2.5" />
<text x="556" y="52" font-family="sans-serif" font-size="12" fill="#1a1a1a">Trapezoid (no jerk limit)</text>
<line x1="520" y1="68" x2="548" y2="68" stroke="#c2410c" stroke-width="2.5" stroke-dasharray="7,4" />
<text x="556" y="72" font-family="sans-serif" font-size="12" fill="#1a1a1a">S-curve (jerk limited)</text>
<text x="380" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Illustrative shapes, not to scale. The S-curve takes slightly longer for the same limits.</text>
</svg>

#### Trapezoidal profile

With acceleration $a$, deceleration $d$, maximum velocity $V$, and distance $D$:

$$s_a=\frac{V^2}{2a}\qquad s_d=\frac{V^2}{2d}$$

The profile reaches $V$ only if $D \ge s_a + s_d$, which is the critical distance:

$$D_{crit}=\frac{V^2}{2}\left(\frac{1}{a}+\frac{1}{d}\right)$$

For $D \ge D_{crit}$ the move time is:

$$T=\frac{D}{V}+\frac{V}{2}\left(\frac{1}{a}+\frac{1}{d}\right)$$

For $D < D_{crit}$ the profile is triangular, with peak velocity:

$$v_{peak}=\sqrt{\frac{2Dad}{a+d}}\qquad T=\frac{v_{peak}}{a}+\frac{v_{peak}}{d}$$

#### Jerk-limited (S-curve) profile

With jerk limit $J$, and provided $V \ge a^2/J$ (the acceleration limit is reached), the acceleration time is:

$$T_a=\frac{V}{a}+\frac{a}{J}$$

The symmetric acceleration phase has an average velocity of $V/2$, so $s_a = V T_a/2$ (and similarly for deceleration). The move time becomes:

$$T=\frac{D}{V}+\frac{T_a+T_d}{2}$$

**Example**: $D=500$ mm, $V=200$ mm/s, $a=d=1000$ mm/s², $J=10000$ mm/s³.

- Trapezoid: $s_a=s_d=200^2/2000=20$ mm, so the cruise distance is $460$ mm.
- Critical distance: $D_{crit}=\tfrac{200^2}{2}\cdot\tfrac{2}{1000}=40$ mm, so $D>D_{crit}$ and the profile is trapezoidal.
- $T=500/200+0.2=2.7$ s.
- S-curve: $V=200\ge a^2/J=100$, so $T_a=T_d=0.2+0.1=0.3$ s and $T=2.5+0.3=2.8$ s.

**Output**: the trapezoidal move takes 2.7 s and the jerk-limited move takes 2.8 s. The S-curve costs $(a/J + d/J)/2 = 0.1$ s here, and in return it removes the acceleration step that excites mechanical resonances.

**Example**: short move, $D=10$ mm with the same $V$, $a$, and $d$.

**Output**: $D<D_{crit}=40$ mm, so the profile is triangular with $v_{peak}=\sqrt{2\cdot10\cdot1000\cdot1000/2000}=100$ mm/s and $T=2\times0.1=0.2$ s. The commanded 200 mm/s is never reached.

#### Setpoint resolution

A kernel with cycle $T_{mc}$ advances the position setpoint by about $\Delta p = v\,T_{mc}$ per cycle. At $v=200$ mm/s and $T_{mc}=1$ ms, the step is 0.2 mm per cycle. The motion cycle time therefore bounds how smoothly the drive can follow a profile.

#### Following error

For a position loop with proportional gain $K_v$ (units 1/s) and no velocity feedforward, the steady-state following error at constant velocity is:

$$e_f=\frac{v}{K_v}$$

**Example**: $v=200$ mm/s and $K_v=50$ 1/s give $e_f=4$ mm. Feedforward in the drive or kernel normally reduces this considerably. `MaxPositionLag` (parameter) and position-lag monitoring turn an excessive $e_f$ into an axis error.

---

### Administrative Blocks in Practice

#### Power-up, homing, move

```mermaid
sequenceDiagram
    participant APP as PLC application
    participant FB as MC function blocks
    participant MK as Motion kernel
    participant DR as Drive
    APP->>FB: MC_Power Enable TRUE
    FB->>MK: power request
    MK->>DR: enable operation
    DR-->>MK: operation enabled
    MK-->>FB: axis state Standstill
    FB-->>APP: Status TRUE and Valid TRUE
    APP->>FB: MC_Home Execute rising edge
    FB->>MK: start homing procedure
    MK->>DR: homing motion and reference capture
    DR-->>MK: reference found
    FB-->>APP: Done TRUE
    APP->>FB: MC_Home Execute FALSE
    APP->>FB: MC_MoveAbsolute Execute rising edge
    FB->>MK: profile parameters
    loop each motion cycle
        MK->>DR: position setpoint
        DR-->>MK: actual position
    end
    FB-->>APP: Done TRUE
```

#### Stop versus Halt

| Aspect | `MC_Halt` | `MC_Stop` |
| --- | --- | --- |
| Intent | Normal controlled stop within a sequence | Stop that locks the axis out of further motion |
| Can later commands interrupt it | Yes, a new motion command aborts it | No, other motion commands are rejected while Stopping |
| Release | Completes on its own (`Done`) | Remains in Stopping while `Execute` is TRUE; leaves Stopping after `Done` and `Execute` FALSE |
| Typical trigger | End of production step, operator pause | Machine stop request, fault reaction |
| Safety classification | Not a safety function | Not a safety function |

#### Power control rules

- `MC_Power.Enable` is a level input. Dropping it while the axis moves removes the power stage, and the stopping behavior is a drive or kernel setting (for example coast or brake) and may not be a controlled ramp. Bring the axis to standstill with `MC_Halt` or `MC_Stop` first.
- `Status` indicates the effective state of the power stage and `Valid` indicates that `Status` is meaningful. Wait for both before commanding motion.
- `EnablePositive` and `EnableNegative` allow motion only in the enabled direction. Libraries differ on names and on how the directional enables interact with limit switches.

#### Parameter access

`MC_ReadParameter` and `MC_WriteParameter` select a parameter by number. The specification defines a numbered list. Vendor-specific parameters use numbers outside that range.

| Number | Parameter | Type |
| --- | --- | --- |
| 1 | CommandedPosition | REAL |
| 2 / 3 | SWLimitPos / SWLimitNeg | REAL |
| 4 / 5 | EnableLimitPos / EnableLimitNeg | BOOL |
| 6 | EnablePosLagMonitoring | BOOL |
| 7 | MaxPositionLag | REAL |
| 8 / 9 | MaxVelocitySystem / MaxVelocityAppl | REAL |
| 10 / 11 | ActualVelocity / CommandedVelocity | REAL |
| 12 / 13 | MaxAccelerationSystem / MaxAccelerationAppl | REAL |
| 14 / 15 | MaxDecelerationSystem / MaxDecelerationAppl | REAL |
| 16 / 17 | MaxJerkSystem / MaxJerkAppl | REAL |

The numbers above follow the version 2.0 parameter list as commonly published. Confirm them against the library you use. A write of an application limit (the `Appl` variants) must not exceed the corresponding system limit, and the library normally rejects it with an error if it does.

#### Override

`MC_SetOverride` multiplies velocity, acceleration, and jerk by factors (`VelFactor`, `AccFactor`, `JerkFactor`). It is useful for a speed potentiometer or for slowing a machine in a reduced-speed mode. The factors apply to the whole axis, including commands already running.

---

### Axis Manager Example

A common practice is to wrap the PLCopen blocks for each axis in one function block (a device module) that exposes a small command and status interface to the sequencer. The sequencer then never touches `MC_` instances directly. The manager below owns the axis state machine, calls every block every scan, derives each `Execute` from its own state, and requires a reset after a fault.

#### Types

```iecst
TYPE E_AxisMgr :
(
    AM_DISABLED   := 0,
    AM_POWERING   := 1,
    AM_STANDSTILL := 2,
    AM_HOMING     := 3,
    AM_MOVING     := 4,
    AM_HALTING    := 5,
    AM_STOPPING   := 6,
    AM_ERROR      := 7,
    AM_RESETTING  := 8
) UINT;
END_TYPE

TYPE ST_AxisMgrCfg :
STRUCT
    rVelocity     : LREAL := 100.0;     // units/s
    rAcceleration : LREAL := 1000.0;    // units/s^2
    rDeceleration : LREAL := 1000.0;    // units/s^2
    rJerk         : LREAL := 10000.0;   // units/s^3
    rHomePosition : LREAL := 0.0;       // position assigned at the reference
END_STRUCT
END_TYPE
```

#### Function block

```iecst
FUNCTION_BLOCK FB_AxisManager
VAR_INPUT
    bEnable   : BOOL;       // level: power requested
    bCmdHome  : BOOL;       // rising edge: start homing
    bCmdMove  : BOOL;       // rising edge: start absolute move to rTarget
    bCmdHalt  : BOOL;       // rising edge: controlled halt
    bStop     : BOOL;       // level: holds the axis in Stopping while TRUE
    bCmdReset : BOOL;       // rising edge: reset after a fault
    rTarget   : LREAL;      // absolute target position
END_VAR
VAR_OUTPUT
    eState    : E_AxisMgr := AM_DISABLED;
    bPowered  : BOOL;
    bHomed    : BOOL;
    bMoveDone : BOOL;       // one-scan pulse when a move completes
    bRejected : BOOL;       // one-scan pulse when a command is refused
    dwErrorId : DWORD;      // first error code (type conversion may be needed per library)
    rActPos   : LREAL;
END_VAR
VAR_IN_OUT
    Axis      : AXIS_REF;
    stCfg     : ST_AxisMgrCfg;
END_VAR
VAR
    fbPower   : MC_Power;
    fbReset   : MC_Reset;
    fbHome    : MC_Home;
    fbMove    : MC_MoveAbsolute;
    fbHalt    : MC_Halt;
    fbStop    : MC_Stop;
    fbStatus  : MC_ReadStatus;
    fbAxErr   : MC_ReadAxisError;
    fbActPos  : MC_ReadActualPosition;
    rtHome    : R_TRIG;
    rtMove    : R_TRIG;
    rtHalt    : R_TRIG;
    rtReset   : R_TRIG;
    bPowerReq : BOOL;
    bStopReq  : BOOL;
END_VAR

// ---- 1. Edge detection and per-scan defaults ----
rtHome(CLK := bCmdHome);
rtMove(CLK := bCmdMove);
rtHalt(CLK := bCmdHalt);
rtReset(CLK := bCmdReset);
bRejected := FALSE;
bMoveDone := FALSE;

// ---- 2. Call every block every scan; Execute is derived from the state ----
fbPower(Axis := Axis, Enable := bPowerReq, EnablePositive := TRUE, EnableNegative := TRUE);
fbStatus(Axis := Axis, Enable := TRUE);
fbAxErr(Axis := Axis, Enable := TRUE);
fbActPos(Axis := Axis, Enable := TRUE);
fbHome(Axis := Axis, Execute := (eState = AM_HOMING), Position := stCfg.rHomePosition);
fbMove(Axis := Axis, Execute := (eState = AM_MOVING), Position := rTarget,
       Velocity := stCfg.rVelocity, Acceleration := stCfg.rAcceleration,
       Deceleration := stCfg.rDeceleration, Jerk := stCfg.rJerk,
       Direction := mcCurrentDirection, BufferMode := mcAborting);
fbHalt(Axis := Axis, Execute := (eState = AM_HALTING),
       Deceleration := stCfg.rDeceleration, Jerk := stCfg.rJerk);
fbStop(Axis := Axis, Execute := (eState = AM_STOPPING),
       Deceleration := stCfg.rDeceleration, Jerk := stCfg.rJerk);
fbReset(Axis := Axis, Execute := (eState = AM_RESETTING));

bPowered := fbPower.Status;
rActPos  := fbActPos.Position;

// A power-down request while moving first becomes a controlled stop
bStopReq := bStop OR ((NOT bEnable) AND ((eState = AM_HOMING) OR (eState = AM_MOVING)
                                      OR (eState = AM_HALTING)));

// ---- 3. Transitions: faults first, then stop, then the per-state logic ----
IF (fbStatus.ErrorStop OR fbPower.Error OR fbHome.Error OR fbMove.Error
    OR fbHalt.Error OR fbStop.Error)
   AND (eState <> AM_ERROR) AND (eState <> AM_RESETTING) THEN

    IF fbPower.Error THEN
        dwErrorId := fbPower.ErrorID;
        bPowerReq := FALSE;                // dropping Enable clears a block-level power error
    ELSIF fbHome.Error THEN
        dwErrorId := fbHome.ErrorID;
    ELSIF fbMove.Error THEN
        dwErrorId := fbMove.ErrorID;
    ELSIF fbHalt.Error THEN
        dwErrorId := fbHalt.ErrorID;
    ELSIF fbStop.Error THEN
        dwErrorId := fbStop.ErrorID;
    ELSE
        dwErrorId := fbAxErr.AxisErrorID;  // axis in ErrorStop
    END_IF
    eState := AM_ERROR;

ELSIF bStopReq AND (eState <> AM_DISABLED) AND (eState <> AM_POWERING)
      AND (eState <> AM_STOPPING) AND (eState <> AM_ERROR) AND (eState <> AM_RESETTING) THEN
    eState := AM_STOPPING;

ELSE
    CASE eState OF
        AM_DISABLED:
            IF bEnable THEN
                bPowerReq := TRUE;
                eState    := AM_POWERING;
            END_IF

        AM_POWERING:
            IF NOT bEnable THEN
                bPowerReq := FALSE;
                eState    := AM_DISABLED;
            ELSIF fbPower.Status AND fbPower.Valid THEN
                eState := AM_STANDSTILL;
            END_IF

        AM_STANDSTILL:
            IF NOT bEnable THEN
                bPowerReq := FALSE;
                bHomed    := FALSE;        // conservative: re-home after power loss
                eState    := AM_DISABLED;
            ELSIF rtHome.Q THEN
                eState := AM_HOMING;
            ELSIF rtMove.Q THEN
                IF bHomed THEN
                    eState := AM_MOVING;
                ELSE
                    bRejected := TRUE;     // absolute move requires a known reference
                END_IF
            END_IF

        AM_HOMING:
            IF fbHome.Done THEN
                bHomed := TRUE;
                eState := AM_STANDSTILL;
            ELSIF rtMove.Q OR rtHome.Q THEN
                bRejected := TRUE;
            END_IF

        AM_MOVING:
            IF fbMove.Done THEN
                bMoveDone := TRUE;
                eState    := AM_STANDSTILL;
            ELSIF fbMove.CommandAborted THEN
                eState := AM_HALTING;      // unexpected takeover: bring the axis to rest
            ELSIF rtHalt.Q THEN
                eState := AM_HALTING;
            ELSIF rtMove.Q OR rtHome.Q THEN
                bRejected := TRUE;         // no on-the-fly retarget in this manager
            END_IF

        AM_HALTING:
            IF fbHalt.Done THEN
                eState := AM_STANDSTILL;
            ELSIF rtMove.Q OR rtHome.Q THEN
                bRejected := TRUE;
            END_IF

        AM_STOPPING:
            IF fbStop.Done AND (NOT bStop) THEN
                IF bEnable THEN
                    eState := AM_STANDSTILL;
                ELSE
                    bPowerReq := FALSE;
                    bHomed    := FALSE;
                    eState    := AM_DISABLED;
                END_IF
            END_IF

        AM_ERROR:
            IF rtReset.Q THEN
                eState := AM_RESETTING;
            END_IF

        AM_RESETTING:
            IF fbReset.Done THEN
                IF bEnable AND bPowerReq AND fbPower.Status THEN
                    eState := AM_STANDSTILL;
                ELSE
                    bPowerReq := FALSE;
                    eState    := AM_DISABLED;
                END_IF
            ELSIF fbReset.Error THEN
                dwErrorId := fbReset.ErrorID;
                eState    := AM_ERROR;
            END_IF
    END_CASE
END_IF
```

**Design notes:**

- Each `Execute` is a pure function of the state, and the blocks are called before the transition logic. A state change takes effect in the next scan, which gives every command a clean rising edge and a clean reset of `Done`.
- `bStop` is a level input matching `MC_Stop` semantics. The axis stays in Stopping while it is TRUE.
- A fault routes through AM_ERROR and AM_RESETTING. A reset leads to Standstill, so no pending request restarts motion automatically.
- A block-level power error clears only when `Enable` drops, which is why the fault branch lowers `bPowerReq`.
- Absolute moves are refused until the axis is homed. Whether to clear the homed flag on power loss depends on the encoder type (an absolute encoder may retain its reference) and on whether the axis can move while unpowered (for example a vertical axis without a brake).
- A move that is replaced by another command is stopped through AM_HALTING rather than assumed to be at rest.
- `ErrorID` types differ between libraries (`WORD`, `DWORD`, `UDINT`), so add explicit conversions where the library requires them.
- This manager is standard control logic. Emergency stop, safe torque off, and safely limited speed belong to a certified safety function (see Safety Considerations).

**Example**: scan-level trace at a 10 ms task cycle.

| Event | Input | State After | Note |
| --- | --- | --- | --- |
| Power requested | `bEnable` TRUE | `AM_POWERING` | `bPowerReq` set; `MC_Power.Enable` TRUE in the next scan |
| Power stage ready | `fbPower.Status` and `Valid` TRUE | `AM_STANDSTILL` | Axis in Standstill |
| Home command | `bCmdHome` rising edge | `AM_HOMING` | `MC_Home.Execute` TRUE in the next scan |
| Homing finished | `fbHome.Done` | `AM_STANDSTILL` | `bHomed` TRUE |
| Move command | `rTarget`=250.0, `bCmdMove` rising edge | `AM_MOVING` | Accepted because `bHomed` is TRUE |
| Move finished | `fbMove.Done` | `AM_STANDSTILL` | `bMoveDone` pulses for one scan |
| Drive fault | `fbStatus.ErrorStop` | `AM_ERROR` | `dwErrorId` holds `AxisErrorID` |
| Reset after the cause is fixed | `bCmdReset` rising edge, `fbReset.Done` | `AM_RESETTING` then `AM_STANDSTILL` | No automatic restart |

**Output**: the manager exposes only `eState`, `bHomed`, `bMoveDone`, `bRejected`, `dwErrorId`, and `rActPos` to the sequencer. A sequencer written against this interface can run against a real axis or a simulated one without change.

---

### Synchronized Motion

#### Gearing

`MC_GearIn` couples a slave to a master with a ratio. Conceptually:

$$\theta_s(t)=\frac{n}{d}\,\theta_m(t)+c\qquad\omega_s=\frac{n}{d}\,\omega_m$$

where $n$ is `RatioNumerator`, $d$ is `RatioDenominator`, and $c$ is a constant offset that depends on when the slave caught up. The base specification gives the ratio as an integer numerator and denominator, and some libraries provide a `REAL` ratio. `MC_GearIn` synchronizes velocity, not position. The slave accelerates using the block's `Acceleration`, `Deceleration`, and `Jerk` inputs until the velocity ratio is reached (`InGear`), which leaves a phase offset that depends on the engage moment. When the phase relationship matters (for example, a cut at a defined product position), use `MC_GearInPos`, which synchronizes at a defined master and slave position pair, or `MC_CamIn`.

#### Camming

A cam defines the slave position as a function of the master position. Conceptually, with scaling and offsets:

$$y_s = S_s\,f\!\left(\frac{x_m-x_{off}}{S_m}\right)+y_{off}$$

where $f$ is the cam profile, $S_m$ and $S_s$ are master and slave scalings, and $x_{off}$ and $y_{off}$ are the master and slave offsets. [Inference: the exact way offsets, scaling, and the absolute or relative flags combine differs per library; use the vendor's definition.]

`MC_CamTableSelect` binds a cam table to the master and slave, and returns a `CamTableID`. `MC_CamIn` engages it. `StartMode` selects how the slave joins the profile (`mcAbsolute`, `mcRelative`, or `mcRampIn`). `InSync` signals that synchronization is established, and `EndOfProfile` pulses at the end of a non-periodic cam.

**Example**: flying-saw cam engagement.

```iecst
PROGRAM PRG_FlyingSaw
VAR
    AxisM     : AXIS_REF;          // conveyor (master)
    AxisS     : AXIS_REF;          // saw carriage (slave)
    CamSaw    : MC_CAM_REF;        // vendor-specific cam table reference
    fbCamSel  : MC_CamTableSelect;
    fbCamIn   : MC_CamIn;
    fbCamOut  : MC_CamOut;
    bSelect   : BOOL;
    bEngage   : BOOL;
    bDisengage: BOOL;
END_VAR

fbCamSel(Master := AxisM, Slave := AxisS, CamTable := CamSaw, Execute := bSelect,
         Periodic := TRUE, MasterAbsolute := TRUE, SlaveAbsolute := TRUE);

fbCamIn(Master := AxisM, Slave := AxisS, Execute := bEngage,
        MasterOffset := 0.0, SlaveOffset := 0.0,
        MasterScaling := 1.0, SlaveScaling := 1.0,
        StartMode := mcAbsolute, CamTableID := fbCamSel.CamTableID,
        BufferMode := mcAborting);

fbCamOut(Slave := AxisS, Execute := bDisengage);
```

The sequencer selects the table once, engages the cam when the carriage is in its start region, and monitors `InSync` before enabling the cut. A periodic cam repeats every master cycle. `MC_CamOut` leaves the slave in a free (typically continuous-velocity) motion, so a following `MC_Halt` or `MC_Stop` should bring it to rest.

#### Phasing and registration

`MC_Phasing` shifts the slave relative to the master by `PhaseShift` without breaking the coupling, using its own velocity and acceleration limits. `MC_TouchProbe` captures an axis position on a trigger input, such as a registration mark sensor.

A registration correction computes the phase error from the recorded position and applies it:

$$\Delta\phi=x_{expected}-x_{recorded}$$

(the sign convention depends on the axis direction and on the library).

```iecst
fbProbe(Axis := AxisM, TriggerInput := TrigMark, WindowOnly := FALSE, Execute := bArmProbe);

IF fbProbe.Done THEN
    rPhaseErr := rExpectedMark - fbProbe.RecordedPosition;
    IF ABS(rPhaseErr) <= rMaxCorrection THEN     // reject implausible captures
        bShift := TRUE;                           // arms the MC_Phasing instance
    END_IF
    bArmProbe := FALSE;
END_IF

fbPhase(Master := AxisM, Slave := AxisS, Execute := bShift, PhaseShift := rPhaseErr,
        Velocity := 50.0, Acceleration := 500.0, Deceleration := 500.0, Jerk := 5000.0);
```

**Example**: a mark is expected at master position 1000.0 and the probe records 1003.5.

**Output**: $\Delta\phi = 1000.0-1003.5=-3.5$. The slave is shifted by $-3.5$ units (subject to sign convention) over the phasing profile, and the shift stays in effect while the coupling remains engaged. Limiting the correction, as with `rMaxCorrection` above, prevents one bad capture from causing a large jump.

---

### Coordinated Motion (Part 4)

Part 4 extends the single-axis model to groups of axes that move along a path.

| Concept | Function Blocks | Notes |
| --- | --- | --- |
| Group management | `MC_AddAxisToGroup`, `MC_RemoveAxisFromGroup`, `MC_UngroupAllAxes` | Each axis receives an identifier within the group |
| Group state | `MC_GroupEnable`, `MC_GroupDisable`, `MC_GroupReadStatus`, `MC_GroupReadError`, `MC_GroupHalt`, `MC_GroupStop`, `MC_GroupSetPosition` | The group has its own state diagram analogous to the axis one |
| Path motion | `MC_MoveLinearAbsolute`, `MC_MoveLinearRelative`, `MC_MoveCircularAbsolute`, `MC_MoveCircularRelative`, `MC_MoveDirectAbsolute` | Interpolated motion of the whole group |
| Transformations | `MC_SetKinTransform`, `MC_SetCartesianTransform` | Maps between axis space and Cartesian space for robots and gantries |
| Tracking | `MC_TrackConveyorBelt`, `MC_TrackRotaryTable` | Moves a group relative to a moving product coordinate system |

A transition mode (for example none, constant velocity, or corner distance) controls how consecutive path segments are blended. Exact block sets, enumerations, and data types for positions are library-specific, so check your library.

For a linear move over displacement components $\Delta p_i$, the path length and axis velocity components are:

$$L=\sqrt{\sum_i \Delta p_i^2}\qquad v_i=v_{path}\,\frac{\Delta p_i}{L}$$

**Example**: a move from $(0,0)$ to $(300,400)$ mm at a path velocity of 250 mm/s.

**Output**: $L=\sqrt{300^2+400^2}=500$ mm, so $v_x=250\cdot300/500=150$ mm/s and $v_y=250\cdot400/500=200$ mm/s. At constant velocity the path takes about $500/250=2$ s, plus acceleration and deceleration. The per-axis limits (in particular the slower axis) restrict the path velocity the kernel can actually achieve.

**Example**: illustrative coordinated linear move. The data types and parameter names are a sketch and vary by library.

```iecst
fbLin(AxesGroup    := Grp1,
      Execute      := bGo,
      Position     := aTarget,          // position vector, e.g. ARRAY[1..3] OF LREAL
      Velocity     := 250.0,
      Acceleration := 2000.0,
      Deceleration := 2000.0,
      Jerk         := 20000.0,
      BufferMode   := mcAborting);
```

---

### Homing

Homing establishes the relationship between the measuring system and the machine coordinate system. `MC_Home` starts the homing procedure configured for the axis, and `Position` is the value assigned to the reference. Part 5 defines standardized procedure blocks as alternatives.

| Method | Description | Typical Use |
| --- | --- | --- |
| Reference switch plus index pulse | Search the switch, then the encoder index | Incremental encoders on linear axes |
| Limit switch | Search a hardware limit, then back off | Axes without a dedicated reference switch |
| Hard stop (block) | Drive against a mechanical stop with a current or following-error criterion | Compact axes with no sensors; mechanically robust designs only |
| Absolute encoder set | Assign a position to the current absolute reading | Absolute encoders after commissioning |
| Direct set (`MC_SetPosition`) | Redefine the coordinate without motion | Teach, or after a known mechanical position |

Part 5 names procedure blocks such as `MC_StepAbsSwitch`, `MC_StepLimitSwitch`, `MC_StepRefPulse`, and `MC_StepBlock`. [Unverified: exact names and the full list should be checked against the published Part 5.] With CiA 402 drives, homing is often executed inside the drive in homing mode, with `MC_Home` triggering and monitoring it.

**Design guidance:**

- Define the homing direction, speed, and switch logic in axis configuration, not in application code.
- Provide a timeout for homing in the sequencer, because a missing switch otherwise leaves the axis in Homing.
- Re-home after events that can invalidate the reference (encoder battery loss, brake release on a vertical axis, mechanical collision).
- Software limits are generally referenced to the homed coordinate, so check whether limits are valid before homing completes.

---

### Drive Interface and Runtime Architecture

<br>

| Layer | Role |
| --- | --- |
| PLC application | Sequencing, commands, status |
| PLCopen FB library | Command interface, input validation, state checks |
| Motion kernel | Axis state machine, profile generation, interpolation, cam and gear engines, limit checks |
| Fieldbus | EtherCAT, PROFINET IRT, SERCOS, CANopen, or similar |
| Drive | Current and velocity loops, optionally the position loop |

**CiA 402 mapping.** For CANopen-style drive profiles (commonly used over EtherCAT), the kernel maps axis behavior onto drive modes and the control and status words.

| Concern | Typical CiA 402 Element |
| --- | --- |
| `MC_Power` | State machine transitions to Operation Enabled via the control word |
| `MC_Reset` | Fault reset bit |
| Cyclic position control from the kernel | Cyclic Synchronous Position mode |
| Cyclic velocity or torque | Cyclic Synchronous Velocity or Torque mode |
| Drive-internal point-to-point | Profile Position or Profile Velocity mode |
| `MC_Home` with drive-side homing | Homing mode |

In cyclic synchronous modes, the kernel computes a new setpoint every motion cycle and the drive closes the loops. In profile modes, the drive generates the profile and the kernel supplies targets. The second approach limits what multi-axis synchronization the kernel can guarantee.

**Timing.** The latency from a rising `Execute` to the first setpoint is roughly bounded by the PLC task cycle plus the motion cycle plus the drive update:

$$T_{cmd,max}\approx T_{plc}+T_{mc}+T_{drive}$$

[Inference: real values depend on how the runtime schedules the PLC and motion tasks and on fieldbus synchronization, so measure on target hardware.] A typical motion cycle is in the range of 1 to 4 ms, and the PLC task is often slower. Applications that require tight timing between a sensor event and a motion response should use drive- or kernel-level features (touch probes, cam switches) rather than PLC-scan logic.

**Distributed clocks and synchronization.** Multi-axis coordination relies on the fieldbus synchronizing drives to a common time base (for example EtherCAT distributed clocks). Without it, gearing and camming across drives show jitter, so verify synchronization status as part of commissioning.

---

### Error Handling and Diagnostics

| Class | Detected By | Reported Through | Axis Effect | Cleared By |
| --- | --- | --- | --- | --- |
| Invalid input (velocity above limit, bad ratio) | FB input checks | FB `Error`, `ErrorID` | None | `Execute` FALSE |
| Illegal state (command refused in the current axis state) | FB or kernel | FB `Error`, `ErrorID` | None | `Execute` FALSE |
| Axis error (following error, limit hit, drive fault, encoder error) | Kernel or drive | Axis ErrorStop; `MC_ReadAxisError`; `Error` on active blocks | ErrorStop with the configured reaction | `MC_Reset` after the cause is removed |
| Power stage error | `MC_Power` | `MC_Power.Error` | Disabled or ErrorStop | `Enable` FALSE, then `MC_Reset` as needed |
| Communication loss | Fieldbus master or kernel | Axis error, bus diagnostics | ErrorStop | Restore communication, then `MC_Reset` |

**Practices:**

- Latch the first error code and read `MC_ReadAxisError` as well as the block's `ErrorID`. The first is the cause, and the later ones are often consequences.
- Define the axis error reaction (ramp, torque off, brake) in configuration, and review it for each mechanical design. The reaction in ErrorStop is vendor- and configuration-dependent.
- Surface the manager state, `ErrorID`, actual position, and following error to the HMI and a central alarm manager.
- Monitor following error, torque, and move durations over time. Increasing values often precede a fault.

---

### Safety Considerations

`MC_Stop`, `MC_Halt`, software limits, and ErrorStop reactions are standard control functions. None of them is a safety function. Emergency stop, safe torque off (STO), safe stop (SS1/SS2), safely limited speed (SLS), and similar functions must be implemented with certified safety devices or drive-integrated safety, and designed to the required performance level or safety integrity level (ISO 13849-1, IEC 61508, IEC 61800-5-2 for drive safety). PLCopen also publishes separate safety function blocks (for example for emergency stop and safely limited speed) that run in a safety controller.

**Architectural rules:**

- Treat the safety function's result as a read-only permissive for the standard program (for example `bEnergyOk`).
- Do not rely on `MC_Power.Enable` FALSE as a safety function. It is a control action.
- Make sure the standard program handles an externally forced stop (for example drive STO) by observing the resulting axis error, then requiring `MC_Reset` and a deliberate restart.

---

### Vendor Mapping

| Platform | Motion Library or Concept | Notes |
| --- | --- | --- |
| Beckhoff TwinCAT 3 | `Tc2_MC2` (single-axis and multi-axis PLCopen blocks), `Tc3_McCoordinatedMotion` for groups | `AXIS_REF` is a structure linked to an NC axis; extra vendor inputs such as `Options` exist |
| CODESYS | SoftMotion (`SM3_Basic`, plus CNC and robotics add-ons) | `AXIS_REF_SM3` as axis type; some inputs and outputs differ in name and addition |
| Siemens TIA Portal (S7-1500) | Technology objects (for example positioning axis, synchronous axis, cam) with PLCopen-based motion instructions | Parameter names and some behaviors (for example `Mode` inputs, `MC_MoveJog`, `MC_CommandTable`) differ from the specification |
| Omron Sysmac Studio | PLCopen-based motion blocks on NJ/NX controllers | Axes configured in the Sysmac motion setup |
| Rockwell Studio 5000 | Native motion instructions (the MSO/MAM/MAS family) | Not PLCopen by name; PLCopen-style wrappers may exist in some ecosystems [Unverified] |
| B&R Automation Studio | PLCopen-based motion with vendor extensions and higher-level motion components | [Unverified: verify the current library names] |

The behavior differences that most often matter when porting code are the supported `BufferMode` values, the handling of `Direction` for linear axes, the `ErrorID` types, `MC_Power` directional enables, the behavior of `MC_Halt` in Standstill, and whether an instance can be re-triggered while busy.

---

### Testing and Commissioning

#### Simulation

Most runtimes offer virtual or simulated axes. Application and manager logic can then be driven through every axis state without hardware. A drive simulation or hardware-in-the-loop setup validates tuning, scaling, and timing.

#### Test categories

| Category | Examples |
| --- | --- |
| Command acceptance | Every motion block in every axis state (compare against the acceptance matrix) |
| Completion and outputs | `Done`, `Busy`, `Active`, `CommandAborted`, and `Error` ordering and exclusivity |
| Buffering | Each supported `BufferMode`, including abort of the previous command |
| Faults | Following error, software limit, drive fault, communication loss; reaction and reset |
| Stop behavior | `MC_Halt` interrupted by another command; `MC_Stop` locking; release conditions |
| Homing | Each homing method, timeout, loss and restoration of the reference |
| Synchronization | `InGear` and `InSync` conditions, engage and disengage, phase correction limits |
| Timing | Jitter in the motion cycle, command latency, cycle overruns |
| Boundary values | Zero velocity, jerk of zero, distance below the critical distance, modulo wrap |

#### Expected-value checks

- Compare the measured move time with the profile equations. A mismatch can indicate an axis limit overriding the commanded value (for example `MaxVelocityAppl`).
- Compare commanded and actual position after `Done`. The difference is bounded by in-position tolerance and following behavior.
- Verify that `Done` never appears together with `Error` or `CommandAborted`.

---

### Anti-Patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| Calling a block only inside an `IF` | Outputs freeze and the block never resets | Call every instance every scan; gate only `Execute` and `Enable` |
| Holding `Execute` TRUE after completion | The instance cannot be re-triggered | Clear `Execute` on `Done`, `Error`, or `CommandAborted` |
| One instance used for several axes | State from one axis leaks into another | One instance per command per axis |
| Waiting only for `Done` | Deadlock on `Error` or `CommandAborted` | Handle all three ending outputs |
| Using `Busy` to detect motion in progress | Queued commands are also Busy | Use `Active` for control of the axis |
| Removing `MC_Power.Enable` to stop a moving axis | Uncontrolled stop with a drive-specific reaction | `MC_Halt` or `MC_Stop` first, then disable |
| Treating `InVelocity` as end of command | The axis keeps running | End the motion with `MC_Halt`, `MC_Stop`, or another command |
| Two tasks commanding one axis | Race between commands | Single command owner per axis |
| Ignoring axis limits when choosing parameters | The kernel silently clips or errors | Compare with `MaxVelocityAppl`, `MaxAccelerationAppl`, and similar |
| Hard-coded motion values spread through the code | Retuning requires code changes | Configuration structures per axis or per motion type |
| Confusing `MC_MoveRelative` and `MC_MoveAdditive` | Wrong target when the axis is already moving | Use `MoveAdditive` to extend the previous target and `MoveRelative` to move from the start position of the command |
| Calling `MC_Reset` in a loop without removing the cause | Immediate re-fault | Show the cause and require the operator to remove it first |
| Using `MC_Stop` as a routine stop | Axis stays locked until `Execute` is released | Use `MC_Halt` for normal stops and `MC_Stop` for fault or machine-stop reactions |
| Treating a standard stop as a safety function | Not certifiable | Certified safety layer; PLCopen logic observes the result |

---

### Design Review Checklist

- Is each axis wrapped in one manager function block that owns its state and all its `MC_` instances?
- Is every instance called every scan, from one task only?
- Is each `Execute` derived from state, and released after `Done`, `Error`, or `CommandAborted`?
- Is the first error latched, with a reset leading to Standstill and no automatic restart?
- Are `MC_Halt`, `MC_Stop`, and power-off used for the right purposes?
- Are velocity, acceleration, and jerk set within the axis application limits?
- Are scaling, modulo range, software limits, and following-error monitoring configured and tested?
- Is the homing method defined, bounded by a timeout, and re-done when the reference may be lost?
- Are buffer modes used deliberately, and supported by the target library?
- Are synchronized motions engaged only after the required `InGear` or `InSync` condition?
- Is safety implemented separately and observed by the standard program?
- Has every axis state and command combination been exercised in simulation?

---

**Key Points**

- PLCopen Motion Control standardizes motion function blocks, their input and output semantics, and a single axis state machine. It is built on IEC 61131-3 but is not an IEC standard.
- Execute-type blocks act on a rising edge and report `Done`, `Busy`, `Active`, `CommandAborted`, and `Error`. Enable-type blocks run while their level input is TRUE.
- The axis state diagram (Disabled, Standstill, Homing, Stopping, DiscreteMotion, ContinuousMotion, SynchronizedMotion, ErrorStop) determines which commands are accepted and which state results.
- Call every instance every scan, use one instance per command per axis, command each axis from one task, and handle `Done`, `Error`, and `CommandAborted`.
- `BufferMode` selects abort, queue, or blend behavior. Blending avoids stops between waypoints, and library support varies.
- Move time follows the trapezoidal and S-curve equations. A short move may be triangular and never reach the commanded velocity.
- Gearing synchronizes velocity, while position-defined synchronization needs `MC_GearInPos` or `MC_CamIn`. Phasing and touch probes support registration.
- Part 4 adds axes groups, interpolation, kinematics, and tracking, and Part 5 standardizes homing.
- A manager function block that owns the axis state, derives each `Execute` from that state, and requires a reset after faults gives the rest of the program a small, stable interface.
- `MC_Stop` and `MC_Halt` are not safety functions. Safety is a separate, certified layer.
- Library names, input names, data types, supported options, and error behavior differ by vendor and firmware, so verify against your platform's documentation.

**Conclusion**

PLCopen Motion Control gives automation software a common contract for commanding axes. Its function blocks, uniform output semantics, and axis state machine turn motion programming from drive-specific parameter handling into reviewable, portable logic. Applied with disciplined calling rules, an axis manager that wraps the blocks, buffered and synchronized motion where the process needs it, a clear fault and reset policy, and an independent safety layer, the specification scales from a single positioning axis to multi-axis coordinated machines. It also supports simulation-based testing before the machine exists.

**Related Topics**

- Axis Configuration, Scaling, and Tuning of Position Loops
- CiA 402 Drive Profile and EtherCAT Motion Integration
- Electronic Gearing, Camming, and Cam Profile Design
- Coordinated Motion, Interpolation, and Kinematic Transformations (PLCopen Part 4)
- Homing Procedures and Reference Systems (PLCopen Part 5)
- Trajectory Planning: Trapezoidal, S-Curve, and Higher-Order Profiles
- Registration Control and Touch Probe Applications
- State Machine Design for Machine Control
- PackML and ISA-88 Batch Standards
- Functional Safety for Motion (IEC 61800-5-2, ISO 13849-1, PLCopen Safety)
- Distributed Clocks and Real-Time Fieldbus Synchronization
- Virtual Commissioning and Drive Simulation