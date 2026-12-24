## Units, Equipment Modules, and Control Modules


### Overview

In the ISA-88 (ANSI/ISA-88, IEC 61512) Physical Model, the three lowest levels of the equipment hierarchy do the actual work of a batch plant:

- **Unit:** a collection of equipment modules and control modules in which one or more major processing activities (react, mix, crystallize, store) take place. A unit processes **one batch at a time** and is normally centered on a vessel or other major equipment item.
- **Equipment Module (EM):** a functional group of control modules that carries out a finite number of minor processing activities (dose, weigh, heat, transfer, agitate).
- **Control Module (CM):** the lowest level of basic control, a single device or small group of devices (sensors, actuators, and their logic) that acts as one entity (on/off valve, motor, PID loop, analog input).

Together they implement the principle of **separating equipment capability from product knowledge**. Control modules know how to operate a device safely. Equipment modules know how to coordinate devices to perform a function. Units know how to hold a batch, allocate resources, and host equipment phases. None of them knows which product is being made. That knowledge lives in the recipe.

**Key Points**

- The unit is the **allocation target** for batch scheduling: one batch occupies one unit at a time.
- Equipment modules provide **reusable functions** (dose, heat, transfer) and may be exclusive to one unit or shared among several.
- Control modules provide **device-level behavior**: command, feedback, mode, interlock, and fault handling. They contain no recipe or sequence knowledge.
- Command flow is **top-down** (phase to unit or equipment module to control module). Status and fault flow is **bottom-up**.
- Interlocks that protect equipment and people belong in the control module or equipment module, not in recipe or phase logic.
- Safety functions that require a defined integrity level belong in a separate safety-rated system. The batch hierarchy complements them and does not replace them.

### Hierarchy and Interaction

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" role="img">
<title>Unit, Equipment Module, and Control Module Hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="820" height="470" fill="#ffffff" />
<text x="410" y="26" font-family="Arial" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Unit, Equipment Module, and Control Module Hierarchy (svg_diagram)</text>
<rect x="250" y="50" width="320" height="64" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="410" y="78" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Unit R101 (Reactor)</text>
<text x="410" y="98" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Phases, mode, ownership, coordination</text>
<rect x="40" y="170" width="220" height="64" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="150" y="198" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">EM: Water Dose</text>
<text x="150" y="217" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Exclusive to R101</text>
<rect x="300" y="170" width="220" height="64" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="410" y="198" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">EM: Jacket Heating</text>
<text x="410" y="217" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Exclusive to R101</text>
<rect x="560" y="170" width="220" height="64" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="670" y="198" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">EM: Transfer Header</text>
<text x="670" y="217" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Shared-use (arbitrated)</text>
<rect x="20" y="320" width="120" height="56" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="80" y="345" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">CM: XV101</text>
<text x="80" y="363" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">On/off valve</text>
<rect x="160" y="320" width="120" height="56" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="220" y="345" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">CM: FT101</text>
<text x="220" y="363" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">Flow input</text>
<rect x="300" y="320" width="120" height="56" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="360" y="345" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">CM: TIC101</text>
<text x="360" y="363" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">PID loop</text>
<rect x="440" y="320" width="120" height="56" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="500" y="345" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">CM: XV102</text>
<text x="500" y="363" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">Steam valve</text>
<rect x="620" y="320" width="120" height="56" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="680" y="345" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">CM: P201</text>
<text x="680" y="363" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">Transfer pump</text>
<line x1="350" y1="114" x2="150" y2="170" stroke="#111111" stroke-width="2" marker-end="url(#arr3)" />
<line x1="410" y1="114" x2="410" y2="170" stroke="#111111" stroke-width="2" marker-end="url(#arr3)" />
<line x1="470" y1="114" x2="670" y2="170" stroke="#111111" stroke-width="2" marker-end="url(#arr3)" />
<line x1="120" y1="234" x2="80" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr3)" />
<line x1="180" y1="234" x2="220" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr3)" />
<line x1="380" y1="234" x2="360" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr3)" />
<line x1="440" y1="234" x2="500" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr3)" />
<line x1="670" y1="234" x2="680" y2="320" stroke="#111111" stroke-width="2" marker-end="url(#arr3)" />
<text x="410" y="415" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Commands flow down. Status, feedback, and faults flow up.</text>
<text x="410" y="436" font-family="Arial" font-size="12" text-anchor="middle" fill="#111111">Shared-use modules need allocation and arbitration.</text>
</svg>

### Units

#### Definition and Properties

A unit is the batch-oriented equipment grouping at which processing happens. Its defining properties:

| Property | Description |
| --- | --- |
| One batch at a time | A unit holds and processes a single batch during a given period, so it is the natural resource for allocation and scheduling |
| Vessel-centered | Typically built around a reactor, tank, mixer, centrifuge, dryer, or similar major item |
| Contains modules | Composed of equipment modules and control modules, and may share some equipment modules with other units |
| Hosts equipment phases | Equipment phases and operations reside in the unit or in its equipment modules |
| Has state and ownership | Tracks who owns it (which batch), its mode (Automatic, Semi-automatic, Manual), and its status |
| Independent from other units | Adjacent units may run different batches at the same time, within shared-resource limits |

#### Unit Responsibilities (Coordination and Unit Supervision)

| Responsibility | Description |
| --- | --- |
| Allocation | Accept an acquire request from a batch, record the owner, and release on completion |
| Mode management | Enforce Automatic, Semi-automatic, and Manual modes and the rules for switching |
| Phase hosting | Provide the equipment phase interface (command, state, parameters, reports) for the batch manager |
| Phase coordination | Prevent conflicting phases (for example, Discharge while Charge is running) |
| Unit-level exception handling | Propagate aborts, holds, and failures to the active phases |
| Status | Present unit state (Idle, In Use, Held, Faulted, In Cleaning) to operators and higher systems |

#### Defining a Unit: Guidance

1. Define a unit around a vessel or major equipment item that can process an independent batch.
2. Do **not** split one vessel into several units because it performs different activities at different times. Model those as operations or phases within one unit.
3. Do **not** make every device a unit. Valves, pumps, and instruments are control modules.
4. Define **equipment classes** for similar units (for example "Jacketed Reactor with Load Cell") so recipes can bind to a class instead of one fixed unit.

#### Unit Data Structure

```iecst
TYPE E_UnitMode :
(
    UM_MANUAL   := 0,
    UM_SEMIAUTO := 1,
    UM_AUTO     := 2
);
END_TYPE

TYPE E_UnitStatus :
(
    US_IDLE     := 0,
    US_INUSE    := 1,
    US_HELD     := 2,
    US_FAULTED  := 3,
    US_CLEANING := 4
);
END_TYPE

TYPE ST_UnitIF :
STRUCT
    dBatchOwner : DINT;           // 0 = not allocated
    eMode       : E_UnitMode;
    eStatus     : E_UnitStatus;
    xAcquire    : BOOL;           // request from the batch manager
    xRelease    : BOOL;           // release request
    xAcquired   : BOOL;           // acknowledgment to the batch manager
END_STRUCT
END_TYPE
```

#### Unit Allocation Logic

```iecst
FUNCTION_BLOCK FB_UnitAllocator
VAR_INPUT
    xAcquire    : BOOL;       // pulse or level from the batch manager
    xRelease    : BOOL;
    dRequester  : DINT;       // batch ID of the requester
    xUnitFaulted: BOOL;
    xCleaning   : BOOL;
END_VAR

VAR_OUTPUT
    dOwner      : DINT;       // 0 = free
    xAcquired   : BOOL;
    xDenied     : BOOL;
END_VAR

VAR
    rtAcquire   : R_TRIG;
    rtRelease   : R_TRIG;
END_VAR

rtAcquire(CLK := xAcquire);
rtRelease(CLK := xRelease);
xDenied := FALSE;

IF rtRelease.Q AND (dOwner = dRequester) THEN
    dOwner := 0;
END_IF

IF rtAcquire.Q THEN
    IF (dOwner = 0) AND NOT xUnitFaulted AND NOT xCleaning THEN
        dOwner := dRequester;
    ELSIF dOwner <> dRequester THEN
        xDenied := TRUE;          // already owned or not available
    END_IF
END_IF

xAcquired := (dOwner <> 0) AND (dOwner = dRequester);
```

**Key Points**

- `dOwner` should be stored in retentive memory (or reconstructable) so a PLC restart does not lose track of which batch occupies a unit.
- A denied request should be reported to the batch manager, which can queue the batch or select another unit of the same class.
- Release must verify that the requester is the owner, which prevents one batch from freeing another batch's unit.

### Equipment Modules

#### Definition and Properties

An equipment module groups control modules to perform a finite set of minor processing activities, such as dosing, weighing, heating, agitating, or transferring. An equipment module may be able to carry out one or more equipment phases itself.

| Property | Description |
| --- | --- |
| Functional grouping | Defined by what it does (dose water), not by where it is |
| Contains control modules | Valves, pumps, instruments, and loops that together deliver the function |
| Reusable | One function block design, instantiated for each occurrence |
| Exclusive-use or shared-use | Belongs to one unit, or serves several units under arbitration |
| Self-protective | Enforces its own interlocks and supervises its function (for example no-flow or over-temperature detection) |
| Recipe-independent | Takes commands and parameters from a phase and returns status and reports |

#### Exclusive-Use versus Shared-Use

| Aspect | Exclusive-Use EM | Shared-Use EM |
| --- | --- | --- |
| Owner | One unit | Several units, one at a time (or several simultaneously for non-conflicting use) |
| Allocation | Follows unit allocation | Requires its own acquire, release, and arbitration |
| Examples | Agitator, jacket heating loop, dedicated dose line | Common transfer header, vacuum system, CIP skid, steam or nitrogen supply manifold |
| Risks | Few | Deadlock, starvation, cross-contamination, route conflicts |
| Design need | Standard interface | Queue, priority, timeout, route validation, release verification |

#### Common Equipment Module Types

| EM Type | Typical Control Modules | Typical Functions |
| --- | --- | --- |
| Weigh and dose | Feed valve, load cell input, flow meter | Add material by mass or volume with pre-act and no-flow supervision |
| Heating and cooling | Temperature input, control valve, PID loop, circulation pump | Heat to setpoint, hold, cool |
| Agitation | Motor or VFD, speed feedback, seal flush | Start, set speed, stop |
| Transfer | Source and destination valves, pump, flow meter | Move material by route with leak and line-clearing checks |
| Vacuum or pressure | Vacuum pump, control valve, pressure transmitter | Pull vacuum, hold pressure, vent |
| CIP supply | Supply and return valves, pump, conductivity and temperature inputs | Run clean-in-place sequences |

#### Equipment Module Interface

A standard interface makes equipment modules interchangeable and testable.

| Element | Direction | Notes |
| --- | --- | --- |
| Command | In | Enable, start, stop, or an enumerated request |
| Setpoint and parameters | In | Target, rate, and limits supplied by the phase |
| Mode | In | Automatic, Manual, or Out of Service |
| Interlock status | In | Permissive inputs from the process (for example vessel level OK) |
| State and feedback | Out | Ready, Running, Done, Faulted |
| Actuals and reports | Out | Delivered quantity, elapsed time, measured values |
| Fault code | Out | Reason a failure was detected |

#### Example: Weigh and Dose Equipment Module

```iecst
FUNCTION_BLOCK FB_EM_Dose
VAR_INPUT
    xEnable     : BOOL;       // run request from the phase
    xAuto       : BOOL;       // TRUE = automatic, FALSE = manual (no automatic control)
    rTarget     : REAL;       // kg to add
    rPreAct     : REAL;       // kg, early-close compensation
    rMass       : REAL;       // kg, scale reading
    xSupplyOk   : BOOL;       // permissive: supply available
    xVesselOk   : BOOL;       // permissive: vessel can receive (level, vent open)
    xResetFault : BOOL;
    tNoFlow     : TIME := T#30S;
    rMinStep    : REAL := 0.05;
END_VAR

VAR_OUTPUT
    xValveCmd   : BOOL;       // to the valve control module
    xDone       : BOOL;
    xFault      : BOOL;
    iFaultCode  : INT;        // 0 none, 1 no flow, 2 permissive lost
    rDelivered  : REAL;       // kg, report value
END_VAR

VAR
    rStartMass  : REAL;
    rLast       : REAL;
    xProgress   : BOOL;
    xWasEnabled : BOOL;
    tonNoFlow   : TON;
END_VAR

// capture the tare reference on the rising edge of the enable
IF xEnable AND NOT xWasEnabled THEN
    rStartMass := rMass;
    rLast      := rMass;
    xDone      := FALSE;
END_IF
xWasEnabled := xEnable;

// report value follows the scale while active and is frozen when disabled
IF xEnable THEN
    rDelivered := rMass - rStartMass;
END_IF

// permissive supervision
IF xEnable AND NOT (xSupplyOk AND xVesselOk) THEN
    xFault := TRUE;
    iFaultCode := 2;
END_IF

// no-flow supervision
xProgress := rMass >= (rLast + rMinStep);
IF xProgress OR NOT xEnable THEN
    rLast := rMass;
END_IF
tonNoFlow(IN := xEnable AND xValveCmd AND NOT xProgress, PT := tNoFlow);
IF tonNoFlow.Q THEN
    xFault := TRUE;
    iFaultCode := 1;
END_IF

IF xResetFault AND NOT xEnable THEN
    xFault := FALSE;
    iFaultCode := 0;
END_IF

// completion and valve command
IF xEnable AND xAuto AND NOT xFault AND (rDelivered >= (rTarget - rPreAct)) THEN
    xDone := TRUE;
END_IF

xValveCmd := xEnable AND xAuto AND NOT xFault AND NOT xDone;
```

**Key Points**

- The module supervises its own function (permissives and no-flow) and reports a fault code. The **phase** decides the response (typically a Hold). The module does not decide what to do about the batch.
- `rPreAct` is a fixed approximation of in-flight material. A production design should capture the settled value after the valve closes, and may tune pre-act adaptively.
- The module outputs a **command** to the valve control module. It does not drive the physical output directly, so the control module's interlocks always apply.

#### Shared-Use Equipment Module Arbitration

```iecst
FUNCTION_BLOCK FB_SharedEM_Arbiter
VAR_INPUT
    aRequest : ARRAY[1..4] OF BOOL;     // one request per unit, TRUE while wanted or held
    xFaulted : BOOL;                    // shared module unavailable
END_VAR

VAR_OUTPUT
    iOwner   : INT;                     // 0 = free
    aGranted : ARRAY[1..4] OF BOOL;
END_VAR

VAR
    i        : INT;
    diWait   : ARRAY[1..4] OF DINT;     // scan-count aging
    iBest    : INT;
    diBest   : DINT;
END_VAR

// The owner releases by dropping its request
IF (iOwner <> 0) THEN
    IF NOT aRequest[iOwner] THEN
        iOwner := 0;
    END_IF
END_IF

// age waiting requesters
FOR i := 1 TO 4 DO
    IF aRequest[i] AND (i <> iOwner) THEN
        diWait[i] := diWait[i] + 1;
    ELSE
        diWait[i] := 0;
    END_IF
END_FOR

// grant to the longest-waiting requester when free and available
IF (iOwner = 0) AND NOT xFaulted THEN
    iBest := 0;
    diBest := 0;
    FOR i := 1 TO 4 DO
        IF aRequest[i] AND (diWait[i] > diBest) THEN
            iBest  := i;
            diBest := diWait[i];
        END_IF
    END_FOR
    iOwner := iBest;
END_IF

FOR i := 1 TO 4 DO
    aGranted[i] := (i = iOwner);
END_FOR
```

Production arbiters add priorities, timeouts, route and contamination checks, and a retained owner. Scan-count aging is a simple stand-in for time stamps.

### Control Modules

#### Definition and Properties

A control module is the lowest level of basic control. It acts as one entity from the viewpoint of the layers above, even if it contains several devices.

| Property | Description |
| --- | --- |
| Single entity | One valve with position switches, one motor with its starter, one PID loop with its transmitter and valve |
| Basic control only | Interlocks, device monitoring, fault detection, mode handling |
| No recipe or sequence knowledge | Responds to commands from an equipment module, a unit, or an operator |
| Standard interface | Command, feedback, mode, interlock, fault, reset |
| Owns the device interface | Direct connection to physical I/O (or to a fieldbus device) |
| Reusable | One function block (or add-on definition) per device type |

#### Common Control Module Types

| CM Type | Inputs | Outputs | Typical Functions |
| --- | --- | --- | --- |
| On/off valve | Open and closed limit switches | Open command | Travel-time supervision, interlocks, fault |
| Valve with position feedback | Analog position | Position command | Position control, limit checks |
| Motor, fixed speed | Run feedback, overload | Run command | Start and stop, run-feedback supervision |
| Motor with VFD | Speed feedback, drive status | Speed reference, run command | Ramp, limits, drive fault handling |
| Analog input | Raw analog value | Scaled value | Scaling, range check, alarms, quality |
| PID loop | Process variable | Control valve or drive output | Auto and manual, setpoint limits, tracking |
| Discrete input | Switch | Status | Debounce, alarm |

#### Control Module Modes

| Mode | Meaning |
| --- | --- |
| Automatic | Accepts commands from equipment modules and phases |
| Manual | Accepts commands from the operator through the HMI, and ignores automatic commands |
| Out of Service (or Maintenance) | Blocked from operation, and can be bypassed in logic under rules |
| Simulation | Used for testing without moving real equipment |

When a device is in Manual, the layers above must be told, because an equipment module cannot dose through a valve that the operator controls. The control module should expose `xInAuto` upward so the module and phase can raise a hold or a message.

#### Example: Motor with Run Feedback

```iecst
FUNCTION_BLOCK FB_CM_Motor
VAR_INPUT
    xCmdRun     : BOOL;       // automatic command
    xManRun     : BOOL;       // operator command, honored in manual mode
    xAuto       : BOOL;       // TRUE = automatic, FALSE = manual
    xInterlock  : BOOL;       // TRUE = permitted to run
    xRunFb      : BOOL;       // contactor or drive running feedback
    xOverload   : BOOL;       // TRUE = overload tripped (healthy = FALSE)
    xResetFault : BOOL;
    tStartup    : TIME := T#3S;
END_VAR

VAR_OUTPUT
    xOutRun     : BOOL;
    xRunning    : BOOL;
    xFault      : BOOL;
    iFaultCode  : INT;        // 1 no run feedback, 2 overload, 3 unexpected run
END_VAR

VAR
    tonNoRun    : TON;
    tonUnexp    : TON;
    xDemand     : BOOL;
END_VAR

xDemand := (xAuto AND xCmdRun) OR (NOT xAuto AND xManRun);

tonNoRun(IN := xOutRun AND NOT xRunFb, PT := tStartup);
tonUnexp(IN := NOT xOutRun AND xRunFb, PT := T#2S);

IF xOverload THEN
    xFault := TRUE;
    iFaultCode := 2;
ELSIF tonNoRun.Q THEN
    xFault := TRUE;
    iFaultCode := 1;
ELSIF tonUnexp.Q THEN
    xFault := TRUE;
    iFaultCode := 3;
END_IF

IF xResetFault AND NOT xOverload THEN
    xFault := FALSE;
    iFaultCode := 0;
END_IF

xOutRun  := xDemand AND xInterlock AND NOT xFault;
xRunning := xRunFb;
```

#### Example: On/Off Valve with Modes

```iecst
FUNCTION_BLOCK FB_CM_OnOffValve
VAR_INPUT
    xCmdOpen    : BOOL;       // automatic command
    xManOpen    : BOOL;       // operator command, honored in manual mode
    xAuto       : BOOL;       // TRUE = automatic, FALSE = manual
    xFbOpen     : BOOL;       // open limit switch
    xFbClosed   : BOOL;       // closed limit switch
    xInterlock  : BOOL;       // TRUE = permitted to open
    xResetFault : BOOL;
    tTravel     : TIME := T#5S;
END_VAR

VAR_OUTPUT
    xOutOpen    : BOOL;
    xIsOpen     : BOOL;
    xIsClosed   : BOOL;
    xFault      : BOOL;
    iFaultCode  : INT;        // 1 failed to open, 2 failed to close, 3 both switches active
END_VAR

VAR
    tonOpen     : TON;
    tonClose    : TON;
    xDemand     : BOOL;
END_VAR

xDemand := (xAuto AND xCmdOpen) OR (NOT xAuto AND xManOpen);

tonOpen(IN  := xOutOpen AND NOT xFbOpen,       PT := tTravel);
tonClose(IN := NOT xOutOpen AND NOT xFbClosed, PT := tTravel);

IF xFbOpen AND xFbClosed THEN
    xFault := TRUE;
    iFaultCode := 3;
ELSIF tonOpen.Q THEN
    xFault := TRUE;
    iFaultCode := 1;
ELSIF tonClose.Q THEN
    xFault := TRUE;
    iFaultCode := 2;
END_IF

IF xResetFault THEN
    xFault := FALSE;
    iFaultCode := 0;
END_IF

xOutOpen  := xDemand AND xInterlock AND NOT xFault;
xIsOpen   := xFbOpen;
xIsClosed := xFbClosed;
```

A fault latches the output closed here. For valves where a failed output should hold position, or where a fail-open state is safer, define the fault action per valve from the process safety analysis.

#### Example: PID Loop Control Module

A PID control module wraps the control algorithm with mode handling, limits, and tracking. The module below shows the wrapper structure. The algorithm itself is standard, and the platform's own PID instruction can be substituted.

```iecst
FUNCTION_BLOCK FB_CM_PID
VAR_INPUT
    rPV         : REAL;       // process variable (scaled)
    rSP_Auto    : REAL;       // setpoint from the phase
    rOut_Man    : REAL;       // operator output in manual, percent
    xAuto       : BOOL;
    xEnable     : BOOL;       // loop enabled by the equipment module
    rKp         : REAL := 2.0;
    rTi_s       : REAL := 60.0;     // seconds, 0 = integral off
    rSPmin      : REAL := 0.0;
    rSPmax      : REAL := 100.0;
    rOutMin     : REAL := 0.0;
    rOutMax     : REAL := 100.0;
    rCycle_s    : REAL := 0.1;      // scan period in seconds
END_VAR

VAR_OUTPUT
    rOut        : REAL;       // percent
    rSP         : REAL;       // limited active setpoint
    xSaturated  : BOOL;
END_VAR

VAR
    rErr        : REAL;
    rIntegral   : REAL;
    rUnsat      : REAL;
END_VAR

// clamp the setpoint to its allowed range
IF rSP_Auto < rSPmin THEN
    rSP := rSPmin;
ELSIF rSP_Auto > rSPmax THEN
    rSP := rSPmax;
ELSE
    rSP := rSP_Auto;
END_IF

rErr := rSP - rPV;

IF NOT xEnable THEN
    // loop disabled: output at minimum, integral cleared
    rIntegral := 0.0;
    rOut := rOutMin;
ELSIF NOT xAuto THEN
    // manual: output follows the operator, integral tracks for a bumpless transfer
    rOut := rOut_Man;
    IF (rTi_s > 0.0) AND (rKp <> 0.0) THEN
        rIntegral := rOut - rKp * rErr;
    END_IF
ELSE
    // automatic: PI with conditional-integration anti-windup
    rUnsat := rKp * rErr + rIntegral;
    xSaturated := (rUnsat >= rOutMax) OR (rUnsat <= rOutMin);
    IF (rTi_s > 0.0) AND NOT (xSaturated AND ((rUnsat >= rOutMax AND rErr > 0.0) OR (rUnsat <= rOutMin AND rErr < 0.0))) THEN
        rIntegral := rIntegral + rKp * rErr * rCycle_s / rTi_s;
    END_IF
    rOut := rKp * rErr + rIntegral;
END_IF

IF rOut > rOutMax THEN
    rOut := rOutMax;
ELSIF rOut < rOutMin THEN
    rOut := rOutMin;
END_IF
```

The PID discrete form used for the integral term is:

$$u(k) = K_p\,e(k) + \frac{K_p}{T_i}\sum_{j=0}^{k} e(j)\,\Delta t$$

where $u$ is the controller output, $e = SP - PV$, $K_p$ is the proportional gain, $T_i$ is the integral time, and $\Delta t$ is the scan period. Anti-windup stops the sum from growing while the output is saturated in the direction of the error. Tuning values vary by process and must be established during commissioning.

#### Interlocks in Control Modules

Interlocks are **basic control** and live at the lowest level that can enforce them reliably.

| Interlock Type | Example | Where It Lives |
| --- | --- | --- |
| Device protection | Do not run the pump with its suction valve closed | Control module (pump) or equipment module (transfer) |
| Process protection | Do not open the bottom valve when the discharge route is not set | Equipment module |
| Product protection | Do not open the CIP return while a product route is active | Equipment module or unit |
| Personnel and environment protection | Emergency shutdown, high-high pressure trips | Safety-rated system (safety PLC), not batch logic |

**Principle:** a command from above passes through the interlock and can be refused. It must never bypass the interlock. A phase cannot force a valve open against its interlock.

### Command, Status, and Fault Flow

```mermaid
sequenceDiagram
    participant PH as Equipment Phase (Unit)
    participant EM as Equipment Module (Dose)
    participant CM as Control Module (Valve XV101)
    participant HW as Field Device
    PH->>EM: Enable dose, target, pre-act
    EM->>CM: Command open (if permissives OK)
    CM->>HW: Output open (if interlock OK)
    HW-->>CM: Open limit switch ON
    CM-->>EM: Is open, no fault
    EM-->>PH: Dosing, delivered quantity
    EM-->>PH: Done (target reached)
    PH->>EM: Disable
    EM->>CM: Command closed
    CM->>HW: Output closed
    HW-->>CM: Closed limit switch ON
    CM-->>EM: Is closed
```

| Direction | Content | Example |
| --- | --- | --- |
| Down | Commands, setpoints, parameters, mode requests | Open valve, set speed, enable loop |
| Up | State, feedback, actual values, faults | Valve is open, delivered 648.6 kg, no-flow fault |
| Sideways (avoid) | Direct communication between peers | Two equipment modules switching each other's devices |

Sideways coupling should go through the owning unit or a defined interface, so the dependency is visible and testable.

### Fault Propagation

```mermaid
flowchart TD
    A[Device fault detected in Control Module] --> B[CM latches fault and drives safe output]
    B --> C[CM reports fault code up to Equipment Module]
    C --> D[EM stops its function and reports failure]
    D --> E[Equipment Phase requests Hold]
    E --> F[Unit propagates Held status and raises alarm]
    F --> G{Operator decision}
    G -- Correct and restart --> H[Reset fault, Restart phase]
    G -- Cannot continue --> I[Stop or Abort, record deviation]
```

| Level | Detects | Responds By |
| --- | --- | --- |
| Control module | Travel timeout, overload, feedback mismatch, sensor out of range | Latching the fault, driving the output to its defined safe state, reporting the code |
| Equipment module | No flow, lost permissive, loop not controlling | Stopping its function, reporting a failure |
| Unit or phase | Equipment module failure, process deviation | Requesting Hold or Abort, raising an alarm, recording a reason code |

Each fault should carry a **code** that is meaningful to the operator and to the batch record (for example "XV101 failed to open" and not "Error 3").

### Naming, Tagging, and Organization

A consistent scheme makes the hierarchy visible in code, HMI, and alarms. Adapt to the plant standard.

| Object | Pattern | Example |
| --- | --- | --- |
| Unit | `<Unit>` | `R101` |
| Equipment module | `<Unit>_EM_<Function>` | `R101_EM_Dose` |
| Control module | `<Unit>_<ISA tag>` | `R101_XV101` |
| Shared equipment module | `<Area>_EM_<Function>` | `AREA1_EM_Transfer` |
| Equipment phase | `<Unit>_PH_<Action>` | `R101_PH_ADD` |

Instrument tagging commonly follows ISA-5.1 symbols and identification, so the control module names align with the P&ID.

### Implementation Mapping in a PLC

| Element | Typical Implementation |
| --- | --- |
| Unit | A program or add-on instruction instance with a UDT (owner, mode, status, phase array) |
| Equipment module | A function block with a standard interface, instantiated per occurrence |
| Control module | A function block or library object per device type, with an HMI faceplate |
| Shared equipment module | A function block in a shared scope, with an arbiter and a per-unit request and grant interface |
| I/O mapping | A thin layer that connects physical inputs and outputs (or fieldbus data) to control module instances |

**Libraries.** Mature projects build a library of control module types (valves, motors, drives, analog inputs, PID loops) with matching HMI faceplates, and a library of equipment module types. Version the library and track which projects use which version. Several vendors provide ISA-88-style tooling (such as Rockwell PhaseManager and FactoryTalk Batch, Siemens SIMATIC BATCH, and AVEVA Batch Management). Terminology and features vary by product and version, so check the vendor documentation.

### Design Procedure

1. **Define units** around vessels and major equipment that process independent batches. Group similar units into equipment classes.
2. **List the minor processing functions** each unit needs (dose, heat, agitate, transfer) and define an **equipment module** for each.
3. **Decide exclusive or shared** use for each equipment module, and design arbitration for shared ones.
4. **List the devices** in each equipment module and define a **control module** for each, using standard types.
5. **Define interfaces**: command, state, parameters, reports, mode, and fault codes at each level.
6. **Allocate interlocks** to the lowest level that can enforce them, and move any safety-integrity functions to a safety-rated system.
7. **Define safe states** for every output on Hold, Stop, Abort, loss of communication, and power loss.
8. **Define fault codes and messages** with operator-meaningful text.
9. **Build and test the libraries**, then instantiate them.
10. **Verify** with simulated I/O, then with water or a surrogate material, before real product.

### Testing Strategy

| Level | What to Test | Method |
| --- | --- | --- |
| Control module | Command and feedback, interlock blocking, timeouts, mode changes, fault and reset | Simulated I/O, forced inputs |
| Equipment module | Normal function, permissive loss, no-flow, reports, arbitration for shared modules | Simulated devices, then wet test with water |
| Unit | Allocation and release, mode switching, phase coordination, abort propagation | Test harness that acts as the batch manager |
| Integrated | Full recipe, hold and restart, power cycle, communication loss | Water batch, then pilot batch |

**Output** (example test log for one dose equipment module):

| Test | Stimulus | Expected | Result |
| --- | --- | --- | --- |
| Normal dose | Enable, target 100 kg | Valve opens, closes at about 98 kg (2 kg pre-act), Done | Pass |
| No flow | Enable with supply closed | Fault code 1 after 30 s, valve closed | Pass |
| Permissive loss | Drop vessel-OK while dosing | Fault code 2, valve closed immediately | Pass |
| Manual mode | Valve CM in Manual | EM cannot dose, reports not in Auto | Pass |
| Reset | Reset after disable | Fault cleared, ready | Pass |

### Common Mistakes

| Mistake | Consequence | Remedy |
| --- | --- | --- |
| Treating every device as a unit | Excess allocation overhead, unclear batch ownership | Make valves, pumps, and instruments control modules |
| Putting recipe or product logic in an equipment module | A new product requires PLC changes | Keep modules generic and parameter-driven |
| Interlocks only in phases | A manual or other command can bypass protection | Place interlocks in control and equipment modules |
| Equipment modules writing physical outputs directly | Control module interlocks are bypassed | Route every output through a control module |
| No shared-resource arbitration | Two batches collide on a header or skid | Allocate shared equipment modules explicitly |
| Devices in Manual not reported upward | Phases wait for equipment that will never act | Expose mode status and raise a hold or message |
| Unclear fault codes | Slow diagnosis | Use specific, operator-readable codes |
| Undefined safe states | Unpredictable behavior on abort or power loss | Define every output's state for each condition |
| Batch logic used for safety functions | Safety integrity not demonstrated | Use a safety-rated system designed under a risk assessment |

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Valve will not open from the recipe | Interlock false, control module in Manual, latched fault | Check `xInterlock`, `xAuto`, `xFault` on the control module |
| Dose phase goes to Held with no-flow | Empty supply, closed manual valve, scale not responding, `rMinStep` too large | Check supply, scale signal, and no-flow threshold and time |
| Two units cannot use the transfer header | Arbiter owner stuck, release not issued | Check the arbiter owner and request bits |
| Unit refuses acquisition | Owned by another batch, faulted, in cleaning | Check owner, status, and cleaning flags |
| Delivered quantity differs from target | Pre-act wrong, scale lag, in-flight material | Review the pre-act and the settled value capture |
| PID output saturates and stays there | Actuator limits, wrong action direction, windup | Check the action direction, output limits, and anti-windup |
| Fault will not clear | Cause still present, reset conditions not met | Check the reset logic and the underlying condition |
| Control module ignores commands | Mode set to Manual or Out of Service | Check the mode and the HMI faceplate |

### Best Practices

- Define units around vessels and major equipment, and keep their boundaries stable.
- Build equipment modules from reusable function blocks with a standard interface.
- Build control modules as a versioned library, with matching HMI faceplates.
- Enforce interlocks and device diagnostics at the lowest level possible, and never let a higher layer bypass them.
- Route all commands through the hierarchy: phase to unit or equipment module to control module to device.
- Report status, actual values, modes, and fault codes upward in a consistent format.
- Treat shared-use equipment modules as allocated resources with explicit ownership and release.
- Define safe states and fault actions for every output, and document them.
- Retain ownership, mode, and critical state data across restarts, or define an operator-verified recovery.
- Keep safety functions in a separate safety-rated system.
- Test each level independently with simulated I/O before integration.

**Conclusion**

Units, equipment modules, and control modules form the executable layer of the ISA-88 Physical Model. Control modules provide reliable, interlocked device behavior. Equipment modules coordinate control modules to deliver reusable process functions and supervise those functions. Units hold the batch, host the equipment phases, and serve as the allocation target for scheduling. Keeping each level focused on its own responsibility, with commands flowing down and status and faults flowing up, yields code that is reusable, testable, and independent of any particular product. Combined with clear interfaces, defined safe states, and arbitration of shared equipment, this structure supports flexible and maintainable batch automation.

**Related Topics**

- Equipment phases and the phase state model
- Equipment classes and recipe equipment requirements
- Allocation and arbitration of shared resources
- Control module libraries and HMI faceplate design
- Table-driven recipe executors and batch server integration
- Interlock design and the boundary with safety instrumented systems (IEC 61511)
- Alarm management for batch equipment (ISA-18.2)
- ISA-5.1 instrument identification and tagging
- Clean-in-place (CIP) as a shared equipment module
- Batch records, traceability, and fault code reporting