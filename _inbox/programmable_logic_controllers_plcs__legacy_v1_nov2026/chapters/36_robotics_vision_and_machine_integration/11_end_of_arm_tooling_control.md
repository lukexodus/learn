## End of Arm Tooling Control


### Overview

End of Arm Tooling (EOAT), also called an end effector, is the device mounted on the robot's mounting flange that physically interacts with the workpiece: a gripper, vacuum cup array, welding torch, dispensing nozzle, screwdriver, or tool changer assembly. **EOAT control** is the set of logic, I/O, signals, and safety functions that command the tool (open, close, grip, release, rotate, lock, unlock), read its sensors (position, part presence, pressure, force), and synchronize it with robot motion and the rest of the machine.

In a PLC-based cell, EOAT control is usually split between two controllers:

- **Robot controller:** owns motion, tool center point (TCP) definitions, and often the tool I/O wired to the robot flange.
- **PLC:** owns the cell sequence, interlocks, safety logic, HMI, diagnostics, and recovery, and often the tool I/O as well.

The control boundary must be decided at design time because it determines who can command the tool, who handles faults, and where interlocks live.

**Key Points**

- EOAT control is a closed-loop sequence: command, actuate, confirm by sensor, then continue, with a timeout for every step.
- A tool must never move the robot, release a part, or unlock a tool changer without confirmed feedback.
- Loss of air, power, or communication must leave the tool in a defined, safe state (hold the part, keep the changer locked).
- Tool-side diagnostics (cycle count, grip time, vacuum decay) support predictive maintenance.

### Architecture and Control Boundary

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>EOAT Control Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="26" font-family="Arial" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">EOAT Control Architecture (svg_diagram)</text>
<rect x="30" y="60" width="170" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="115" y="90" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">PLC</text>
<text x="115" y="110" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Cell sequence, interlocks, HMI</text>
<rect x="300" y="60" width="170" height="70" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="385" y="90" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Robot Controller</text>
<text x="385" y="110" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Motion, TCP, flange I/O</text>
<rect x="560" y="60" width="170" height="70" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="645" y="90" font-family="Arial" font-size="14" text-anchor="middle" fill="#111111">Safety Controller</text>
<text x="645" y="110" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">E-stop, guards, safe torque</text>
<line x1="200" y1="95" x2="300" y2="95" stroke="#111111" stroke-width="2" />
<text x="250" y="86" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">Fieldbus</text>
<line x1="470" y1="95" x2="560" y2="95" stroke="#111111" stroke-width="2" />
<text x="515" y="86" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">Safe I/O</text>
<rect x="30" y="200" width="170" height="60" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="115" y="226" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Valve Island / IO-Link Master</text>
<text x="115" y="245" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Pneumatics and tool I/O</text>
<line x1="115" y1="130" x2="115" y2="200" stroke="#111111" stroke-width="2" />
<rect x="300" y="200" width="170" height="60" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="385" y="226" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Tool Changer (master)</text>
<text x="385" y="245" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Lock, air and signal passthrough</text>
<line x1="385" y1="130" x2="385" y2="200" stroke="#111111" stroke-width="2" />
<line x1="200" y1="230" x2="300" y2="230" stroke="#111111" stroke-width="2" stroke-dasharray="6 4" />
<text x="250" y="222" font-family="Arial" font-size="10" text-anchor="middle" fill="#111111">Air / cable</text>
<rect x="300" y="320" width="170" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="385" y="348" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Tool (gripper / vacuum)</text>
<text x="385" y="368" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Actuators + sensors</text>
<line x1="385" y1="260" x2="385" y2="320" stroke="#111111" stroke-width="2" />
<rect x="560" y="320" width="170" height="70" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="645" y="348" font-family="Arial" font-size="13" text-anchor="middle" fill="#111111">Workpiece</text>
<text x="645" y="368" font-family="Arial" font-size="11" text-anchor="middle" fill="#111111">Part presence feedback</text>
<line x1="470" y1="355" x2="560" y2="355" stroke="#111111" stroke-width="2" />
<line x1="645" y1="130" x2="645" y2="320" stroke="#a16207" stroke-width="2" stroke-dasharray="3 3" />
</svg>

**Control boundary options**

| Option | Tool I/O wired to | Pros | Cons |
| --- | --- | --- | --- |
| Robot-centric | Robot flange or controller I/O | Tool commands are inside robot programs and timing is tight | PLC has limited visibility; vendor-specific programming |
| PLC-centric | Valve island or IO-Link master on the fieldbus | Central diagnostics and one standard programming environment | Added fieldbus latency; the robot must wait on PLC handshakes |
| Hybrid | Robot commands the tool; PLC monitors and interlocks | Fast tool actions with central supervision | Requires clear signal ownership to avoid conflicts |

Behavior and achievable latency vary by robot brand, fieldbus, and cycle time, so verify against the vendor documentation.

### Types of EOAT and Their Control Characteristics

| Tool Type | Actuation | Typical Outputs | Typical Inputs | Control Notes |
| --- | --- | --- | --- | --- |
| Pneumatic parallel gripper | Compressed air, 5/2 or 5/3 valve | Open/close valve coils | Open and closed reed or inductive sensors | Single or double solenoid; define fail-safe state |
| Vacuum gripper (ejector) | Venturi ejector with valves | Vacuum on, blow-off | Vacuum switch or analog vacuum sensor | Needs leak and decay monitoring |
| Vacuum gripper (pump) | Central or onboard pump | Pump enable, valve | Analog vacuum | Higher flow; less compressed air use |
| Electric gripper | Servo or stepper motor | Digital I/O, fieldbus, or IO-Link commands | Position, force, status | Adjustable stroke, speed, and force; parameter-driven |
| Magnetic gripper | Permanent or electromagnet | Energize or de-energize | Part-present sensor | Power loss risk with electromagnets |
| Tool changer | Pneumatic lock piston | Lock and unlock valves | Locked, unlocked, tool-in-stand | Safety-critical interlocks |
| Process tools (welding, dispensing, screwdriving) | Dedicated controller | Start, enable, program select | Ready, fault, process OK | Often handshaked with the robot via fieldbus |
| Force/torque sensor | Strain gauge | None | Analog or fieldbus values | Used for compliance and insertion |

### Signal Interface Design

A typical pneumatic gripper tool uses the following signal set.

| Signal | Direction (PLC view) | Type | Description |
| --- | --- | --- | --- |
| `Tool_Close_Cmd` | Output | BOOL | Energize close valve |
| `Tool_Open_Cmd` | Output | BOOL | Energize open valve |
| `Tool_Open_Sns` | Input | BOOL | Fully open position confirmed |
| `Tool_Closed_Sns` | Input | BOOL | Fully closed (no part) position |
| `Tool_Part_Sns` | Input | BOOL | Part present or gripped position |
| `Vac_On_Cmd` | Output | BOOL | Vacuum generation valve |
| `Vac_Blow_Cmd` | Output | BOOL | Blow-off pulse for release |
| `Vac_Level` | Input | INT/REAL | Analog vacuum level (kPa or %) |
| `Tool_ID` | Input | BYTE/UINT | Tool identification code |

**Wiring practice**

- Use PNP (sourcing) sensors when the PLC input cards are sinking, and match the existing plant standard.
- Use M8 or M12 connectors with robot-flange-rated, flex-rated cable.
- Route a limited number of flange wires. Use IO-Link or a small I/O block on the tool to reduce cable count.
- Use double-solenoid valves with spring-return or detent when the fail-safe state must be preserved after power loss.

### Interfacing Options

#### Direct digital I/O

Each command and sensor uses a dedicated wire. This is simple and fast, but it limits the number of signals that can pass through the flange and tool changer.

#### IO-Link

IO-Link is a point-to-point serial protocol (standardized as IEC 61131-9) that runs over a standard 3-wire sensor cable. A master module connects to the fieldbus, and each tool-side device has a port. Benefits include:

- Cyclic process data (commands, status, analog values) and acyclic parameter data (stroke, force, speed).
- Device identification and replacement without manual re-parameterization.
- Reduced wiring through the tool changer.

Many electric grippers and vacuum ejectors provide IO-Link interfaces, and some vendors publish gripper profiles. Check the vendor's data sheet for the exact process data layout.

#### Fieldbus and industrial Ethernet

PROFINET, EtherNet/IP, EtherCAT, and Modbus TCP are used for process tools and smart grippers. Robot controllers can often act as a fieldbus device, exposing a signal table to the PLC.

#### Robot-integrated tool I/O

Some collaborative robots provide a flange connector with digital I/O, analog inputs, and a 24 V supply (and sometimes RS-485) so a gripper can be driven directly from the robot program.

### Gripping Force Calculation

For a friction-type gripper holding a part vertically, the required gripping force per contact surface depends on mass, acceleration, friction, and a safety factor:

$$F_{grip} = \frac{m\,(g + a)}{\mu \, n} \cdot SF$$

where:

- $m$ is the part mass (kg)
- $g = 9.81\ \text{m/s}^2$
- $a$ is the peak acceleration of the robot (m/s²)
- $\mu$ is the coefficient of friction between jaw and part
- $n$ is the number of friction contact surfaces (two for a typical two-jaw gripper)
- $SF$ is the safety factor

Commonly used safety factors range from about 1.5 to 4 depending on part variability, orientation, and vendor guidance. These values are practice guidelines, not guarantees, so consult the tool manufacturer.

**Example**

Part mass 2.0 kg, peak robot acceleration 5 m/s², $\mu = 0.3$, $n = 2$, $SF = 2$:

$$F_{grip} = \frac{2.0\,(9.81 + 5)}{0.3 \times 2} \cdot 2 = \frac{29.62}{0.6} \cdot 2 \approx 98.7\ \text{N}$$

The selected gripper must provide at least this total force at the actual operating air pressure and finger length, using the manufacturer's force-versus-pressure and force-versus-lever-arm curves.

### Vacuum Holding Force

The theoretical holding force of one suction cup is:

$$F_{vac} = \Delta P \cdot A \quad\text{with}\quad A = \frac{\pi d^2}{4}$$

where $\Delta P$ is the pressure difference between atmosphere and the cup interior (Pa) and $d$ is the effective cup diameter (m). The required total force with $k$ cups and safety factor $SF$ is:

$$k \cdot F_{vac} \ge m\,(g + a)\cdot SF$$

Real holding force is reduced by surface roughness, porosity, cup deformation, and leakage. Vendors commonly recommend higher safety factors for shear-loaded (side-pull) vacuum applications.

**Example**

Four cups of 30 mm diameter at $\Delta P = 60$ kPa lifting a 3 kg part with $a = 4\ \text{m/s}^2$, $SF = 2$:

$$A = \frac{\pi (0.03)^2}{4} = 7.07\times10^{-4}\ \text{m}^2,\quad F_{vac} = 60000 \times 7.07\times10^{-4} \approx 42.4\ \text{N}$$



$$4 \times 42.4 = 169.7\ \text{N} \ge 3\,(9.81+4)\cdot 2 = 82.9\ \text{N}$$

The design has a comfortable margin on paper. Verify in testing with the actual part surface.

### Gripper Sequence State Machine

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> OPENING: Open command
    OPENING --> OPEN: Open sensor ON
    OPENING --> FAULT: Timeout
    OPEN --> CLOSING: Close command
    CLOSING --> GRIPPED: Part sensor ON and closed position valid
    CLOSING --> FAULT: Timeout or closed without part
    GRIPPED --> OPENING: Open command
    GRIPPED --> FAULT: Part sensor lost during hold
    FAULT --> IDLE: Reset and conditions OK
```

### Structured Text: Pneumatic Gripper Function Block

The following IEC 61131-3 function block implements a double-solenoid gripper with timeouts, part detection, and fault latching.

```iecst
TYPE E_GripState :
(
    IDLE     := 0,
    OPENING  := 1,
    OPEN     := 2,
    CLOSING  := 3,
    GRIPPED  := 4,
    FAULT    := 5
);
END_TYPE

FUNCTION_BLOCK FB_Gripper
VAR_INPUT
    xCmdOpen    : BOOL;      // rising edge or level command to open
    xCmdClose   : BOOL;      // rising edge or level command to close
    xSnsOpen    : BOOL;      // fully open sensor
    xSnsPart    : BOOL;      // part-present / gripped sensor
    xReset      : BOOL;      // fault reset
    tMoveTime   : TIME := T#1500MS;  // max allowed travel time
END_VAR

VAR_OUTPUT
    xValveOpen  : BOOL;
    xValveClose : BOOL;
    xIsOpen     : BOOL;
    xIsGripped  : BOOL;
    xFault      : BOOL;
    eState      : E_GripState;
END_VAR

VAR
    tonMove     : TON;
    rtOpen      : R_TRIG;
    rtClose     : R_TRIG;
    rtReset     : R_TRIG;
END_VAR

rtOpen(CLK := xCmdOpen);
rtClose(CLK := xCmdClose);
rtReset(CLK := xReset);

CASE eState OF

    E_GripState.IDLE:
        xValveOpen  := FALSE;
        xValveClose := FALSE;
        IF xSnsOpen THEN
            eState := E_GripState.OPEN;
        ELSIF rtOpen.Q THEN
            eState := E_GripState.OPENING;
        ELSIF rtClose.Q THEN
            eState := E_GripState.CLOSING;
        END_IF

    E_GripState.OPENING:
        xValveOpen  := TRUE;
        xValveClose := FALSE;
        tonMove(IN := TRUE, PT := tMoveTime);
        IF xSnsOpen THEN
            tonMove(IN := FALSE);
            eState := E_GripState.OPEN;
        ELSIF tonMove.Q THEN
            tonMove(IN := FALSE);
            eState := E_GripState.FAULT;
        END_IF

    E_GripState.OPEN:
        xValveOpen  := TRUE;     // keep open pressure applied
        xValveClose := FALSE;
        IF rtClose.Q THEN
            eState := E_GripState.CLOSING;
        END_IF

    E_GripState.CLOSING:
        xValveOpen  := FALSE;
        xValveClose := TRUE;
        tonMove(IN := TRUE, PT := tMoveTime);
        IF xSnsPart THEN
            tonMove(IN := FALSE);
            eState := E_GripState.GRIPPED;
        ELSIF tonMove.Q THEN
            tonMove(IN := FALSE);
            eState := E_GripState.FAULT;   // closed on nothing or jam
        END_IF

    E_GripState.GRIPPED:
        xValveOpen  := FALSE;
        xValveClose := TRUE;
        IF NOT xSnsPart THEN
            eState := E_GripState.FAULT;   // part lost while holding
        ELSIF rtOpen.Q THEN
            eState := E_GripState.OPENING;
        END_IF

    E_GripState.FAULT:
        xValveOpen  := FALSE;
        xValveClose := FALSE;   // define the safe state per application risk assessment
        IF rtReset.Q THEN
            eState := E_GripState.IDLE;
        END_IF

END_CASE

xIsOpen    := (eState = E_GripState.OPEN);
xIsGripped := (eState = E_GripState.GRIPPED);
xFault     := (eState = E_GripState.FAULT);
```

**Key Points**

- The `FAULT` state's valve outputs must follow the risk assessment. For a part held over a person or a fragile fixture, the safe state may be to keep the close valve energized rather than to de-energize it.
- Single-solenoid, spring-return grippers lose force on power loss, so select valves and grippers that match the required failure behavior.

### Structured Text: Vacuum Gripper Function Block

```iecst
FUNCTION_BLOCK FB_VacuumGripper
VAR_INPUT
    xGrip         : BOOL;    // request vacuum on (hold part)
    xRelease      : BOOL;    // request release (blow-off pulse)
    rVacuum_kPa   : REAL;    // analog vacuum level (positive kPa below atmospheric)
    rThreshGrip   : REAL := 55.0;   // kPa required to declare part gripped
    rThreshHold   : REAL := 40.0;   // kPa minimum during transport
    tGripTimeout  : TIME := T#2S;
    tBlowTime     : TIME := T#300MS;
    xReset        : BOOL;
END_VAR

VAR_OUTPUT
    xVacOn        : BOOL;
    xBlowOff      : BOOL;
    xPartGripped  : BOOL;
    xLeakAlarm    : BOOL;
    xFault        : BOOL;
END_VAR

VAR
    tonGrip   : TON;
    tonBlow   : TON;
    tonDebounce : TON;
    iState    : INT;   // 0 idle, 1 gripping, 2 holding, 3 releasing, 9 fault
END_VAR

CASE iState OF

    0: // IDLE
        xVacOn := FALSE;
        xBlowOff := FALSE;
        xPartGripped := FALSE;
        IF xGrip THEN
            iState := 1;
        END_IF

    1: // GRIPPING: wait for vacuum threshold
        xVacOn := TRUE;
        tonGrip(IN := TRUE, PT := tGripTimeout);
        IF rVacuum_kPa >= rThreshGrip THEN
            tonGrip(IN := FALSE);
            xPartGripped := TRUE;
            iState := 2;
        ELSIF tonGrip.Q THEN
            tonGrip(IN := FALSE);
            xVacOn := FALSE;
            iState := 9;   // no part or bad seal
        END_IF

    2: // HOLDING: monitor leak with debounce
        xVacOn := TRUE;
        tonDebounce(IN := (rVacuum_kPa < rThreshHold), PT := T#100MS);
        IF tonDebounce.Q THEN
            xLeakAlarm := TRUE;
            iState := 9;
        ELSIF xRelease THEN
            iState := 3;
        END_IF

    3: // RELEASING: stop vacuum and apply blow-off pulse
        xVacOn := FALSE;
        xBlowOff := TRUE;
        tonBlow(IN := TRUE, PT := tBlowTime);
        IF tonBlow.Q THEN
            tonBlow(IN := FALSE);
            xBlowOff := FALSE;
            xPartGripped := FALSE;
            iState := 0;
        END_IF

    9: // FAULT
        xFault := TRUE;
        xBlowOff := FALSE;
        IF xReset THEN
            xFault := FALSE;
            xLeakAlarm := FALSE;
            iState := 0;
        END_IF

END_CASE
```

**Key Points**

- Hysteresis (grip threshold above hold threshold) prevents chatter near the setpoint.
- A short debounce avoids nuisance faults from transient pressure dips when the robot accelerates.
- Pump-driven and ejector-driven systems differ in how quickly vacuum builds, so tune `tGripTimeout` per application.

### Tool Changer Control

A robotic tool changer consists of a master unit on the robot and a tool unit on each EOAT. Control logic must guarantee that the tool is never released while it is carrying load or when it is not safely seated in its stand.

**Unlock permissive conditions (all must be TRUE)**

1. Robot is in the tool stand location (position confirmed by the robot controller).
2. Tool-in-stand sensor is ON (the stand supports the tool).
3. Tool is not holding a part (gripper open or vacuum off, part sensor OFF).
4. Robot is stationary (zero-speed or program in a defined wait state).
5. Air supply pressure for the lock piston is within range.

**Lock confirmation conditions**

1. Lock command applied.
2. Locked sensor ON and unlocked sensor OFF.
3. Tool ID read and verified against the expected tool for the current recipe.

```iecst
FUNCTION_BLOCK FB_ToolChanger
VAR_INPUT
    xReqLock       : BOOL;
    xReqUnlock     : BOOL;
    xSnsLocked     : BOOL;
    xSnsUnlocked   : BOOL;
    xToolInStand   : BOOL;
    xRobotAtStand  : BOOL;
    xRobotStopped  : BOOL;
    xToolHasPart   : BOOL;
    xAirOk         : BOOL;
    uiToolId       : UINT;
    uiExpectedId   : UINT;
END_VAR

VAR_OUTPUT
    xValveLock     : BOOL;
    xValveUnlock   : BOOL;
    xToolLocked    : BOOL;
    xIdMismatch    : BOOL;
    xFault         : BOOL;
END_VAR

VAR
    tonLock   : TON;
    xUnlockOk : BOOL;
END_VAR

xUnlockOk := xRobotAtStand AND xToolInStand AND xRobotStopped
             AND NOT xToolHasPart AND xAirOk;

// Default is locked: the unlock valve is energized only when all permissives are true
IF xReqUnlock AND xUnlockOk THEN
    xValveUnlock := TRUE;
    xValveLock   := FALSE;
ELSIF xReqLock THEN
    xValveUnlock := FALSE;
    xValveLock   := TRUE;
ELSE
    xValveUnlock := FALSE;
END_IF

tonLock(IN := xValveLock AND NOT xSnsLocked, PT := T#2S);
xFault := tonLock.Q;

xToolLocked := xSnsLocked AND NOT xSnsUnlocked;
xIdMismatch := xToolLocked AND (uiToolId <> uiExpectedId);
```

Many tool changers include mechanical features such as a locking mechanism that holds the tool if air is lost. This is vendor-specific, so confirm it in the data sheet and still design the interlocks as if the mechanical feature might fail.

### Cell-Level Pick-and-Place Sequence

The following Structured Text shows a PLC supervising the gripper while the robot performs motion, using handshaking flags.

```iecst
PROGRAM PRG_PickPlace
VAR
    fbGrip      : FB_Gripper;
    iStep       : INT := 0;
    xRobAtPick  : BOOL;   // from robot controller
    xRobAtPlace : BOOL;   // from robot controller
    xRobGoPick  : BOOL;   // to robot controller
    xRobGoPlace : BOOL;
    xRobGoHome  : BOOL;
    xCycleStart : BOOL;
    xCmdOpen    : BOOL;
    xCmdClose   : BOOL;
END_VAR

fbGrip(xCmdOpen := xCmdOpen, xCmdClose := xCmdClose,
       xSnsOpen := I_Tool_Open, xSnsPart := I_Tool_Part, xReset := I_Reset);

CASE iStep OF
    0: // wait for start with gripper open
        IF xCycleStart AND fbGrip.xIsOpen THEN
            xRobGoPick := TRUE;
            iStep := 10;
        END_IF

    10: // robot moving to pick
        IF xRobAtPick THEN
            xRobGoPick := FALSE;
            xCmdClose := TRUE;
            iStep := 20;
        END_IF

    20: // closing and confirming grip
        IF fbGrip.xIsGripped THEN
            xCmdClose := FALSE;
            xRobGoPlace := TRUE;
            iStep := 30;
        ELSIF fbGrip.xFault THEN
            iStep := 99;
        END_IF

    30: // transport with part (gripper monitored by FB)
        IF xRobAtPlace THEN
            xRobGoPlace := FALSE;
            xCmdOpen := TRUE;
            iStep := 40;
        ELSIF fbGrip.xFault THEN
            iStep := 99;   // part lost, request robot stop in the robot interface
        END_IF

    40: // release
        IF fbGrip.xIsOpen THEN
            xCmdOpen := FALSE;
            xRobGoHome := TRUE;
            iStep := 50;
        END_IF

    50:
        IF NOT xRobGoHome THEN   // robot clears the flag when finished
            iStep := 0;
        END_IF

    99: // fault handling
        xRobGoPick := FALSE;
        xRobGoPlace := FALSE;
        // Hold in fault until reset and operator recovery
END_CASE
```

**Output**

Example trace of the happy path (times illustrative):

| Time (s) | Step | Event |
| --- | --- | --- |
| 0.00 | 0 | Cycle start, gripper open confirmed |
| 0.05 | 10 | Robot commanded to pick |
| 1.40 | 20 | Robot at pick, close commanded |
| 1.72 | 30 | Part sensor ON, gripper reports `GRIPPED`, robot to place |
| 3.10 | 40 | Robot at place, open commanded |
| 3.35 | 50 | Open sensor ON, robot returns home |
| 4.30 | 0 | Cycle complete |

### Sensing and Feedback

| Sensor | Principle | Use |
| --- | --- | --- |
| Magnetic reed or Hall sensor on cylinder | Piston magnet | Open and closed position |
| Inductive proximity | Metal detection | Jaw position or part presence on metal parts |
| Analog position (linear) | Potentiometric or magnetic | Part size verification, stroke measurement |
| Vacuum switch / analog vacuum sensor | Pressure transducer | Grip validation, leak detection |
| Optical / fiber sensor | Through-beam or reflective | Part presence in fingers |
| Current feedback (electric gripper) | Motor current | Force estimation and collision detection |
| Force/torque sensor | Strain gauge | Insertion, compliance, weight verification |
| RFID or coded connector | ID read | Tool identification |

**Part-size verification:** with an analog position sensor or an electric gripper reporting position, the PLC can compare finger position at grip with a recipe window to detect wrong parts, double picks, or misgrips:

$$P_{min} \le P_{grip} \le P_{max}$$

If the measured position falls outside the window, raise a fault before the robot moves.

### Electric and Servo Gripper Control

Electric grippers expose parameters rather than only on/off valves. Typical parameters:

- Target position or stroke (mm)
- Grip force (N or % of maximum)
- Speed (mm/s)
- Acceleration
- Part-detection window and behavior on part loss

**Command patterns**

1. **Digital I/O mode:** preset recipes are stored in the gripper and selected by a few input bits. This is quick to implement but less flexible.
2. **IO-Link process data:** the PLC writes a control word (position, force, command) and reads a status word (in position, part detected, fault) every cycle.
3. **Acyclic parameters:** teach positions or change force on recipe change using IO-Link parameter access (ISDU) or fieldbus services.

**Recipe handling:** a recipe change for a new part number should write force, speed, and position window to the gripper before the robot is allowed to pick. Block the pick until the gripper reports that the parameters were accepted.

### Safety Considerations

- **Standards:** ISO 10218-1 and ISO 10218-2 cover industrial robot and robot system safety. For collaborative applications, ISO/TS 15066 gives guidance, including limits for contact force and pressure, and the end effector and the part it carries are part of the risk assessment.
- **Hazards from EOAT:** crush and pinch between fingers, ejected parts from loss of grip, sharp or hot tools, energy release when air is lost, unexpected tool changer release.
- **Loss of energy:** choose valves, check valves, or mechanical locking so the grip is retained after air or power loss where the risk assessment requires it.
- **Safe state definition:** document for every actuator whether it must hold, release, or freeze on emergency stop, protective stop, and power loss.
- **Safety functions:** if the tool state is part of a safety function (for example, enabling a tool changer unlock only with a safe-stop state), use safety-rated I/O and a safety PLC with an appropriate performance level (ISO 13849-1) or SIL (IEC 62061), as determined by the risk assessment.
- **Collaborative grippers:** limit force and speed, add finger guards or rounded geometry, and evaluate the maximum force on the human body regions.

Safety requirements vary by jurisdiction and application, so a documented risk assessment by a qualified person is required.

### Diagnostics and Predictive Maintenance

Useful tool health data a PLC can calculate:

| Metric | Method | Indicates |
| --- | --- | --- |
| Open/close travel time | Time from command to sensor | Air leak, valve wear, friction |
| Cycle count | Counter on grip events | Scheduled maintenance of jaws, cups, seals |
| Vacuum build-up time | Time to reach threshold | Cup wear, filter clogging, ejector problem |
| Vacuum decay rate | Slope while holding | Leak at cup or part surface |
| Grip position at part | Analog or electric gripper data | Part variation, finger wear |
| Motor current (electric) | Drive data | Mechanical binding, overload |
| Air pressure | Pressure transducer | Supply problems |

The vacuum decay rate can be estimated over a hold window $\Delta t$:

$$\dot{P} = \frac{P(t_0) - P(t_0 + \Delta t)}{\Delta t}$$

A rising $\dot{P}$ over many cycles can signal developing leakage. Alarm thresholds should be established empirically for each application [Inference].

### Commissioning Procedure

1. Verify mechanical installation: flange pattern (commonly ISO 9409-1), payload, center of gravity, and cable routing.
2. Enter tool payload data and TCP in the robot controller. Incorrect payload values can degrade path accuracy and trigger safety stops.
3. Check pneumatic circuit: pressure regulator set, flow control valves tuned, no leaks.
4. Check I/O: force each output and confirm the matching input and the wiring polarity.
5. Verify fail-safe behavior: remove air, remove 24 V, and trigger emergency stop, then record the tool state each time.
6. Tune speeds: use flow controls (meter-out for cylinders) to avoid part impact and bounce.
7. Run a dry cycle with no part, then with a part at reduced robot speed, and finally at production speed.
8. Test fault paths: block the gripper, remove the part mid-transport, and simulate sensor failures.
9. Record baseline times and vacuum curves for later diagnostics.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Gripper does not close | No air, valve coil failed, wrong output address | Measure pressure, force output, check coil LED |
| Closes but no part signal | Sensor misaligned, wrong part, jaw stroke wrong | Adjust sensor, verify part dimensions |
| Part drops during motion | Insufficient force, low pressure, low friction, high acceleration | Recalculate force, increase pressure, add jaw pads, reduce acceleration |
| Vacuum never reaches threshold | Leak, clogged filter, worn cup, ejector supply low | Inspect cups and filter, check supply pressure |
| Intermittent grip fault | Threshold too tight, no debounce, noise | Add hysteresis and debounce, review thresholds |
| Tool changer will not unlock | Permissive not met, low air | Check interlock bits and lock air pressure |
| Tool changer faults with ID mismatch | Wrong tool, ID wiring | Verify tool ID code and coding connector |
| Slow cycle time | Excessive tube length, small fittings, restrictive flow controls | Optimize tubing and valve location |

### Best Practices

- Use a reusable, tested function block per tool type and instantiate it for every tool or gripper in the cell.
- Put a timeout on every commanded movement and every wait step.
- Confirm results with sensors, not only with timers.
- Keep one owner for each output signal to prevent conflicting commands.
- Define clear signal handshakes between PLC and robot (request, acknowledge, done, error).
- Reduce flange wiring with IO-Link or a tool-side I/O block.
- Mount valves and vacuum generators as close to the tool as practical to reduce response time, within the payload limits.
- Log faults with timestamps, step number, and sensor states to speed up root cause analysis.
- Version-control recipes and tool parameters, and verify them on tool change.
- Revalidate after any change to tool mass, air supply, or part material.

**Conclusion**

End of Arm Tooling control combines actuator sequencing, sensor-confirmed feedback, safe-state design, and clear PLC-to-robot handshaking. Reusable function blocks, timeouts, interlocked tool changing, and tool-health diagnostics deliver reliable and maintainable handling cells, while correct force and vacuum sizing and a documented risk assessment keep parts and people safe.

**Related Topics**

- Robot-to-PLC handshake and I/O mapping (PROFINET, EtherNet/IP)
- Safety PLC integration with robot cells (ISO 13849-1, IEC 62061)
- IO-Link master configuration and device parameterization
- Collaborative robot gripper selection and ISO/TS 15066 force limits
- Vision-guided picking and part offset correction
- Force/torque sensing and compliant assembly
- Vacuum system design: ejector sizing, cup selection, filtration
- Recipe management and product changeover
- Predictive maintenance and condition monitoring for tooling
- Multi-tool and quick-change strategies for flexible cells