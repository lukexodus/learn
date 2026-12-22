## Vendor Robot Languages (RAPID, KRL, URScript, Karel)


### Overview

Industrial robot manufacturers ship proprietary programming languages tightly coupled to their controllers. Each language exposes the controller's motion planner, I/O system, frame model, and task scheduler through its own syntax and data types. Four widely deployed families are covered here:

| Vendor | Language | Controller / Runtime | Style |
| --- | --- | --- | --- |
| ABB | RAPID | IRC5, OmniCore (RobotWare) | Structured, Pascal-like, strongly typed |
| KUKA | KRL (KUKA Robot Language) | KRC4, KRC5 (KUKA System Software, KSS) | Structured, BASIC/Pascal-like, statically typed |
| Universal Robots | URScript | PolyScope (CB-series, e-Series) | Python-like, dynamically typed |
| FANUC | TP language and KAREL | R-30iB / R-30iB Plus | TP is a line-numbered teach language; KAREL is compiled, Pascal-like |

**Key Points**

- A vendor language is the contract between application logic and the controller's real-time motion system. Motion commands are *requests* to a trajectory planner, not direct servo commands.
- Vendor languages differ in syntax, but they share a small set of concepts: pose data, tool and work-object frames, motion primitives, path blending, I/O, interrupts, concurrency, and error handling.
- Behavior, option packages, and syntax details vary by controller software version. Always consult the manual revision that matches the installed software.

### Why Vendor Languages Exist

- **Deterministic motion semantics.** The controller tightly integrates path planning, kinematics, dynamics models, and safety supervision. The language exposes only what the planner can guarantee.
- **Teach-pendant workflows.** Operators jog the robot, record poses, and edit programs on the pendant. The languages therefore pair text syntax with pose "teaching" mechanisms.
- **Certified safety boundaries.** Programs cannot override safety-rated limits. Safety configuration lives outside the programming language (for example ABB SafeMove, KUKA SafeOperation, FANUC DCS, and the UR safety configuration).
- **Historical reasons.** Controllers predate common standards. No standard language is universally supported, although IEC 61131-3 with PLCopen robotics extensions and OPC UA Robotics provide vendor-neutral integration layers (see Related Topics).

### Common Concepts

#### Execution Model

All four stacks follow a similar pattern: the program is interpreted (or executed as p-code) by the controller, motion instructions are queued to a look-ahead planner, and the planner feeds the servo loop.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 322" width="780" height="322" font-family="sans-serif">
<rect x="0" y="0" width="780" height="322" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111">Vendor Runtime Stack Comparison (svg_diagram)</text>
<text x="105" y="52" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">ABB</text>
<text x="295" y="52" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">KUKA</text>
<text x="485" y="52" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">Universal Robots</text>
<text x="675" y="52" text-anchor="middle" font-size="12" font-weight="bold" fill="#111">FANUC</text>
<rect x="15" y="62" width="180" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="105" y="92" text-anchor="middle" font-size="10" fill="#111">RAPID modules (.mod, .sys)</text>
<rect x="205" y="62" width="180" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="295" y="92" text-anchor="middle" font-size="10" fill="#111">KRL files (.src + .dat)</text>
<rect x="395" y="62" width="180" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="485" y="92" text-anchor="middle" font-size="10" fill="#111">URScript (.script / .urp)</text>
<rect x="585" y="62" width="180" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="675" y="92" text-anchor="middle" font-size="10" fill="#111">TP (.TP/.LS) + KAREL (.KL)</text>
<rect x="15" y="122" width="180" height="50" rx="6" fill="#e6f4ea" stroke="#353" />
<text x="105" y="152" text-anchor="middle" font-size="10" fill="#111">RobotWare interpreter + tasks</text>
<rect x="205" y="122" width="180" height="50" rx="6" fill="#e6f4ea" stroke="#353" />
<text x="295" y="152" text-anchor="middle" font-size="10" fill="#111">KSS interpreter + SPS</text>
<rect x="395" y="122" width="180" height="50" rx="6" fill="#e6f4ea" stroke="#353" />
<text x="485" y="152" text-anchor="middle" font-size="10" fill="#111">PolyScope script runtime</text>
<rect x="585" y="122" width="180" height="50" rx="6" fill="#e6f4ea" stroke="#353" />
<text x="675" y="152" text-anchor="middle" font-size="10" fill="#111">Task scheduler + p-code (.PC)</text>
<rect x="15" y="182" width="180" height="50" rx="6" fill="#fff4e5" stroke="#653" />
<text x="105" y="212" text-anchor="middle" font-size="10" fill="#111">Path planner, zone blending</text>
<rect x="205" y="182" width="180" height="50" rx="6" fill="#fff4e5" stroke="#653" />
<text x="295" y="212" text-anchor="middle" font-size="10" fill="#111">Advance run, path planner</text>
<rect x="395" y="182" width="180" height="50" rx="6" fill="#fff4e5" stroke="#653" />
<text x="485" y="212" text-anchor="middle" font-size="10" fill="#111">Real-time trajectory control</text>
<rect x="585" y="182" width="180" height="50" rx="6" fill="#fff4e5" stroke="#653" />
<text x="675" y="212" text-anchor="middle" font-size="10" fill="#111">Motion planner, CNT blending</text>
<rect x="15" y="242" width="180" height="50" rx="6" fill="#fce8e6" stroke="#533" />
<text x="105" y="272" text-anchor="middle" font-size="10" fill="#111">IRC5 / OmniCore drive system</text>
<rect x="205" y="242" width="180" height="50" rx="6" fill="#fce8e6" stroke="#533" />
<text x="295" y="272" text-anchor="middle" font-size="10" fill="#111">KRC4 / KRC5 servo drives</text>
<rect x="395" y="242" width="180" height="50" rx="6" fill="#fce8e6" stroke="#533" />
<text x="485" y="272" text-anchor="middle" font-size="10" fill="#111">Joint drives, 125/500 Hz loop</text>
<rect x="585" y="242" width="180" height="50" rx="6" fill="#fce8e6" stroke="#533" />
<text x="675" y="272" text-anchor="middle" font-size="10" fill="#111">R-30iB / R-30iB Plus servo</text>

<text x="390" y="312" text-anchor="middle" font-size="10" fill="#444">Rows, top to bottom: program source, runtime, motion planning, servo/drive. Conceptual and simplified.</text>

</svg>

#### Frames and Transform Composition

Every language models the pose of the tool center point (TCP) relative to a reference frame as a chain of homogeneous transforms. A *homogeneous transform* $T$ is a $4 \times 4$ matrix combining rotation and translation.

$$T_{\text{base}\to\text{tcp}} = T_{\text{base}\to\text{flange}}\; T_{\text{flange}\to\text{tcp}}$$



$$T_{\text{robot}\to\text{target}} = T_{\text{robot}\to\text{frame}}\; T_{\text{frame}\to\text{target}}$$

The first equation is the tool definition (RAPID `tooldata`, KRL `$TOOL`, URScript `set_tcp`, FANUC `UTOOL`). The second is the work-object or base definition (RAPID `wobjdata`, KRL `$BASE`, URScript feature frames, FANUC `UFRAME`).

#### Orientation Encodings

| Language | Orientation encoding | Units |
| --- | --- | --- |
| RAPID | Unit quaternion `[q1,q2,q3,q4]` (scalar first) | mm, unitless |
| KRL | Euler angles `A, B, C` plus status `S` and turn `T` | mm, degrees |
| URScript | Rotation vector (axis-angle) `[rx, ry, rz]` | m, radians |
| FANUC | `W, P, R` Euler angles plus configuration string | mm, degrees |

A unit quaternion for a rotation of angle $\theta$ about unit axis $\hat{k}$ is:

$$q = \left[\cos\tfrac{\theta}{2},\; \hat{k}\sin\tfrac{\theta}{2}\right], \qquad \lVert q \rVert = 1$$

The URScript rotation vector is $\mathbf{r} = \theta\,\hat{\mathbf{k}}$ with $\theta = \lVert \mathbf{r} \rVert$. The corresponding rotation matrix follows Rodrigues' formula:

$$R = I + \sin\theta\,[\hat{k}]_\times + (1-\cos\theta)\,[\hat{k}]_\times^{2}$$

KUKA's `A, B, C` and FANUC's `W, P, R` are both consistent with an $R_z\,R_y\,R_x$ composition, with different naming:

$$R = R_z(A)\,R_y(B)\,R_x(C)$$

Verify axis order and sign conventions against the vendor manual before writing conversion code.

**Pitfall:** Near $\theta \approx \pi$, a rotation vector can flip between equivalent representations, which causes apparent discontinuities when logging or comparing poses.

#### Motion Primitives and Blending

| Primitive | RAPID | KRL | URScript | FANUC TP / KAREL |
| --- | --- | --- | --- | --- |
| Joint-interpolated | `MoveJ`, `MoveAbsJ` | `PTP` | `movej` | `J` / `$MOTYPE = JOINT` |
| Linear TCP | `MoveL` | `LIN` | `movel` | `L` / `$MOTYPE = LINEAR` |
| Circular | `MoveC` | `CIRC` | `movec` | `C` / `$MOTYPE = CIRCULAR` |
| Blending parameter | zone `z50` (mm) | `C_DIS` with `$APO.CDIS` (mm) | blend radius `r` (m) | `CNT0`–`CNT100` |
| Exact stop | `fine` | no approximation keyword | `r=0` | `FINE` |

#### Velocity Profile Behavior

A planner using a trapezoidal velocity profile with acceleration $a$ and commanded speed $v$ needs a ramp distance:

$$s_{\text{acc}} = \frac{v^{2}}{2a}$$

For a segment of length $L$:

- If $L \ge 2 s_{\text{acc}}$, the profile is trapezoidal with duration $t = \dfrac{L}{v} + \dfrac{v}{a}$.
- If $L < 2 s_{\text{acc}}$, the profile is triangular with peak speed $v_{\text{peak}} = \sqrt{aL}$ and duration $t = 2\sqrt{L/a}$.

Short segments therefore never reach the programmed speed. Vendor planners add jerk limiting, dynamic-model limits, and look-ahead, so actual timing differs from this idealization [Inference]. Treat the formulas as a first-order estimate and measure on the real controller or its virtual twin.

#### Cross-Vendor Concerns

- **Typing:** RAPID and KAREL are strongly typed. KRL is statically typed with `DECL`. URScript is dynamically typed. FANUC TP uses typeless registers (`R[n]`, `PR[n]`).
- **Concurrency:** RAPID has multitasking and TRAP routines. KRL has the Submit Interpreter and interrupts. URScript has threads. FANUC has background logic and KAREL tasks with condition handlers.
- **Error handling:** Only RAPID has structured handlers (`ERROR`, `RETRY`, `TRYNEXT`, `RAISE`). KRL and URScript rely on status variables, interrupts, and messages. KAREL uses `ERROR[n]` condition handlers.

### ABB RAPID

#### Program Structure

RAPID programs consist of modules (`MODULE ... ENDMODULE`) containing routines. The entry point is `main`.

- **Routine types:** `PROC` (no return value), `FUNC` (returns a value), `TRAP` (interrupt service routine).
- **Storage classes:** `CONST` (immutable), `VAR` (reset on program restart per language rules), `PERS` (persistent; value is written back to the program).
- **Scope:** local, task, and global.
- **Statements** end with `;`. Comments start with `!`. Assignment is `:=`.

#### Core Data Types

- `num` is a numeric type. Integers are represented exactly only within ±8,388,608 (a known limitation of `num`). `dnum` provides a larger exact integer range on newer RobotWare versions [version dependent].
- `robtarget` is `[trans, rot, robconf, extax]`: position in mm, quaternion, axis configuration, and external axes (`9E9` marks unused).
- `jointtarget` holds joint angles and external axes.
- `tooldata` is `[robhold, tframe, tload]`, with the load given by `loaddata` (mass, center of gravity, axes of moment, inertia).
- `wobjdata` is `[robhold, ufprog, ufmec, uframe, oframe]`.
- `speeddata` is `[v_tcp, v_ori, v_leax, v_reax]`. Predefined values include `v100`, `v1000`, and `vmax`.
- `zonedata` includes `z0`..`z200` and `fine`.

#### Motion and Process Instructions

- `MoveJ`, `MoveL`, `MoveC`, `MoveAbsJ`
- Synchronized I/O during motion: `TriggJ`, `TriggL`, `TriggC` with `TriggIO`
- Sensor search: `SearchL`
- Pose helpers: `Offs` (offset in the object frame), `RelTool` (offset in the tool frame)

#### Interrupts, Multitasking, and Error Handling

- Interrupts: `CONNECT intno WITH trapName;`, `ISignalDI`, `IWatch`, `ISleep`, `IDelete`
- Motion control from traps: `StopMove`, `StartMove`, `ClearPath`, `StorePath`, `RestoPath`
- Error handler sections: `ERROR` and `UNDO`, with `ERRNO`, `RETRY`, `TRYNEXT`, `RAISE`, and `RETURN`
- Background tasks require the RobotWare multitasking option [option dependent]. Persistent variables (`PERS`) are the standard shared-state mechanism between tasks.

#### Communication

- Sockets (`SocketCreate`, `SocketConnect`, `SocketSend`, `SocketReceive`) and file I/O usually require the PC Interface and related options [option dependent].
- Robot Web Services (REST) and Externally Guided Motion (EGM, UDP with Protobuf) provide external access and streaming.

**Example**

```rapid
MODULE PickPlace
    PERS tooldata tGripper := [TRUE,[[0,0,120],[1,0,0,0]],[1.2,[0,0,60],[1,0,0,0],0,0,0]];
    PERS wobjdata wobjConv := [FALSE,TRUE,"",[[800,-200,300],[1,0,0,0]],[[0,0,0],[1,0,0,0]]];

    CONST robtarget pHome  := [[600,0,700],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget pPick  := [[120,80,0],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget pPlace := [[-150,0,0],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST num nApproachZ := 100;
    CONST num nMaxRetries := 3;

    VAR num nRetries := 0;
    VAR intnum intPartLost;
    VAR bool bPartLost := FALSE;

    PROC main()
        InitCell;
        WHILE TRUE DO
            WaitDI diPartPresent, 1\MaxTime:=30;   ! raises ERR_WAIT_MAXTIME on timeout
            nRetries := 0;
            PickPart;
            IF bPartLost THEN
                bPartLost := FALSE;
                GOTO skipPlace;
            ENDIF
            PlacePart;
            skipPlace:
        ENDWHILE
    ERROR
        IF ERRNO = ERR_WAIT_MAXTIME THEN
            nRetries := nRetries + 1;
            IF nRetries <= nMaxRetries THEN
                TPWrite "No part detected, retry " \Num:=nRetries;
                RETRY;                              ! re-executes the failed WaitDI
            ELSE
                ErrWrite "Feeder timeout", "No part after retries";
                Stop;
            ENDIF
        ELSE
            RAISE;                                  ! propagate unknown errors upward
        ENDIF
    ENDPROC

    PROC InitCell()
        bPartLost := FALSE;
        IDelete intPartLost;
        CONNECT intPartLost WITH trPartLost;
        ISignalDI diGripperClosed, 0, intPartLost;
        ISleep intPartLost;                          ! armed only while carrying a part
        MoveJ pHome, v1000, fine, tGripper\WObj:=wobj0;
    ENDPROC

    PROC PickPart()
        MoveJ Offs(pPick,0,0,nApproachZ), v1000, z50, tGripper\WObj:=wobjConv;
        MoveL pPick, v100, fine, tGripper\WObj:=wobjConv;
        SetDO doGripperClose, 1;
        WaitDI diGripperClosed, 1\MaxTime:=2;
        IWatch intPartLost;                          ! start monitoring for part loss
        MoveL Offs(pPick,0,0,nApproachZ), v300, z20, tGripper\WObj:=wobjConv;
    ENDPROC

    PROC PlacePart()
        MoveJ Offs(pPlace,0,0,nApproachZ), v1000, z50, tGripper\WObj:=wobjConv;
        MoveL pPlace, v100, fine, tGripper\WObj:=wobjConv;
        ISleep intPartLost;                          ! releasing is expected
        SetDO doGripperClose, 0;
        WaitTime 0.3;
        MoveL Offs(pPlace,0,0,nApproachZ), v300, z20, tGripper\WObj:=wobjConv;
    ENDPROC

    TRAP trPartLost
        bPartLost := TRUE;                           ! keep traps short: set a flag and log
        TPWrite "Part lost during transport";
    ENDTRAP
ENDMODULE
```

**Example (job dispatcher driven by a PLC group signal)**

```rapid
PROC Dispatcher()
    VAR num nJob;
    nJob := GInput(giJob);
    TEST nJob
    CASE 1:
        MoveJ pHome, v1000, fine, tGripper\WObj:=wobj0;
    CASE 12:
        PickPart;
        PlacePart;
    DEFAULT:
        SetGO goFault, 1;
    ENDTEST
ENDPROC
```

**Example (socket exchange with a vision system)**

```rapid
VAR socketdev sockVision;
VAR string sRx;

PROC AskVision()
    SocketCreate sockVision;
    SocketConnect sockVision, "192.168.125.10", 5000;
    SocketSend sockVision \Str:="TRIGGER\0A";
    SocketReceive sockVision \Str:=sRx \Time:=5;
    SocketClose sockVision;
ERROR
    IF ERRNO = ERR_SOCK_TIMEOUT THEN
        SocketClose sockVision;
        RETURN;
    ENDIF
ENDPROC
```

**Key Points**

- `RETRY` re-executes the instruction that caused the error, so reset retry counters after the first success.
- `fine` stops the robot; a zone (`z50`) lets the planner start the next segment before reaching the target.
- Signal names (`diPartPresent`, `doGripperClose`) are defined in the controller's I/O configuration, not in the program.
- The tool-down quaternion `[0,0,1,0]` (180° about Y) is illustrative; the correct value depends on the tool frame definition.

### KUKA KRL

#### Program Structure

KRL programs are split into two files with the same base name:

- `.src` holds executable code (`DEF name() ... END`).
- `.dat` holds declarations and taught points (`DEFDAT name ... ENDDAT`).

Taught motions on the smartPAD are stored as *folds* (`;FOLD ... ;ENDFOLD`). These are collapsible blocks of generated code, and the smartPAD inline form edits them. KRL is case-insensitive, and comments start with `;`.

#### Core Data Types

- `INT`, `REAL`, `BOOL`, `CHAR`, `ENUM`, and user-defined `STRUC`
- `AXIS`, `E6AXIS`: joint angles (`A1`..`A6`, external `E1`..`E6`)
- `FRAME`: `{X, Y, Z, A, B, C}`
- `POS`, `E6POS`: frame plus status `S` and turn `T` (and external axes for `E6POS`)

`S` and `T` select among multiple joint solutions for the same TCP pose. For `PTP` they are evaluated. For CP motions (`LIN`, `CIRC`) the configuration is determined by the start position [Unverified; confirm against the manual for the installed KSS version].

#### System Variables

KRL exposes controller state and motion parameters as `$`-prefixed system variables:

| Variable | Meaning |
| --- | --- |
| `$TOOL`, `$BASE` | Active tool and base frames (`TOOL_DATA[n]`, `BASE_DATA[n]`) |
| `$LOAD` | Payload data |
| `$VEL.CP`, `$ACC.CP` | Cartesian velocity (m/s) and acceleration |
| `$VEL.ORI1`, `$VEL.ORI2` | Orientation velocities |
| `$APO.CDIS`, `$APO.CPTP`, `$APO.CVEL` | Approximation criteria |
| `$IN[n]`, `$OUT[n]` | Digital inputs and outputs |
| `$TIMER[n]`, `$TIMER_STOP[n]` | Millisecond timers |
| `$ADVANCE` | Number of motion blocks the advance run may preprocess |

#### Advance Run

The *advance run* is the interpreter's look-ahead: it preprocesses instructions ahead of the motion currently executing. Instructions that read external state (for example `WAIT FOR`) can stop the advance run so that the interpreter and the motion stay synchronized. Position-dependent I/O must therefore be synchronized deliberately, for example with `TRIGGER` or `CONTINUE`.

#### Motion

- `PTP`, `LIN`, `CIRC`, and approximated variants (`C_PTP`, `C_DIS`, `C_VEL`, `C_ORI`).
- Spline motion (`SPTP`, `SLIN`, `SCIRC`, `SPLINE ... ENDSPLINE`) is available in KSS 8.x [version dependent].
- Relative moves: `LIN_REL`, `PTP_REL`.
- Path-synchronous switching: `TRIGGER WHEN DISTANCE=0|1 DELAY=n DO instruction`.

#### Interrupts and Concurrency

- `INTERRUPT DECL n WHEN condition DO routine()` declares an interrupt. `INTERRUPT ON n` and `INTERRUPT OFF n` enable and disable it.
- Priority values are restricted. Some ranges are reserved by the system [consult manual].
- The *Submit Interpreter* (`SPS.SUB`) runs cyclically in the background, independent of the robot program. It is typically used for I/O logic and monitoring.
- `BRAKE` stops the robot from inside an interrupt routine, and `RESUME` aborts the interrupted routine. Verify resume semantics for the installed KSS version [version dependent].

**Example (`PickPlace.dat`)**

```krl
DEFDAT PickPlace PUBLIC
  DECL E6POS pPick={X 500,Y 100,Z 200,A 0,B 0,C 180,S 2,T 10,E1 0,E2 0,E3 0,E4 0,E5 0,E6 0}
  DECL E6POS pPlace={X 500,Y -300,Z 200,A 0,B 0,C 180,S 2,T 10,E1 0,E2 0,E3 0,E4 0,E5 0,E6 0}
  DECL BOOL bPartLost=FALSE
ENDDAT
```

The `S` and `T` values above are illustrative. Teach real targets on the actual robot.

**Example (`PickPlace.src`)**

```krl
&ACCESS RVP
&REL 1
&PARAM EDITMASK = *
DEF PickPlace( )
  DECL E6POS pApproach
  DECL INT nRetry

  INI                                    ; standard initialization

  $TOOL = TOOL_DATA[1]
  $BASE = BASE_DATA[1]
  $VEL.CP = 0.5                          ; m/s
  $ACC.CP = 2.0                          ; m/s^2
  $APO.CDIS = 20                         ; mm approximation distance

  INTERRUPT DECL 10 WHEN $IN[2]==FALSE DO PartLostISR()

  PTP XHOME                              ; HOME position (system variable $H_POS)

  LOOP
    WAIT FOR $IN[3]                      ; part present
    nRetry = 0

    pApproach = pPick
    pApproach.Z = pApproach.Z + 100

    PTP pApproach
    LIN pPick
    $OUT[1] = TRUE                       ; close gripper

    $TIMER[1] = 0
    $TIMER_STOP[1] = FALSE
    WAIT FOR ($IN[1] OR $TIMER[1] > 2000) ; feedback with a 2 s timeout
    $TIMER_STOP[1] = TRUE

    IF NOT $IN[1] THEN
      $OUT[1] = FALSE
      MsgNotify = 1                      ; placeholder: report fault via the message API
      CONTINUE
    ENDIF

    INTERRUPT ON 10
    LIN pApproach C_DIS

    pApproach = pPlace
    pApproach.Z = pApproach.Z + 100
    PTP pApproach
    LIN pPlace
    INTERRUPT OFF 10
    $OUT[1] = FALSE                      ; open gripper
    WAIT SEC 0.3
    LIN pApproach C_DIS
  ENDLOOP
END

DEF PartLostISR( )
  BRAKE                                  ; stop motion immediately
  bPartLost = TRUE
END
```

The `MsgNotify` line is a placeholder, not a real KRL construct. Production code should use the KSS message API available for the installed version (for example the `KrlMsg` structures) [version dependent].

**Example (job dispatch from a PLC-provided number)**

```krl
SWITCH nJob
  CASE 1
    PTP XHOME
  CASE 12
    PickPlace()
  DEFAULT
    $OUT[10] = TRUE                      ; signal fault to PLC
ENDSWITCH
```

**Key Points**

- KRL has no structured exception handling. Fault handling relies on status variables, interrupts, and the controller message API.
- In External Automation mode, a PLC typically selects programs through a `Cell.src` dispatcher driven by a program-number handshake. Signal names and details are configuration dependent.
- KUKA's `RSI` (real-time sensor interface) and `EKI` (Ethernet KRL Interface, XML over TCP/UDP) are separate technology packages for external control [option dependent].

### Universal Robots URScript

#### Program Structure

URScript is an interpreted, Python-like scripting language. A program is typically a `def ... end` block. It can be created in PolyScope or sent as plain text to the controller over TCP.

| Interface | Port | Purpose |
| --- | --- | --- |
| Primary / Secondary / Real-time | 30001 / 30002 / 30003 | Script submission and robot state streams |
| Dashboard server | 29999 | Program load, play, stop, power commands |
| RTDE | 30004 | Real-time data exchange (inputs, outputs, registers) |
| Interpreter mode | 30020 | Incrementally sent statements (newer software) |

Network exposure and authentication behavior for these ports vary by software version and configuration [version dependent]. Isolate the robot network and review the vendor's security guidance.

#### Units and Data

- Lengths are in meters, angles in radians, and speeds in m/s or rad/s.
- Joint targets are lists: `[q1, q2, q3, q4, q5, q6]`.
- Poses are written `p[x, y, z, rx, ry, rz]`, where `rx, ry, rz` is a rotation vector.
- Useful helpers: `pose_trans`, `pose_inv`, `get_actual_tcp_pose`, `get_forward_kin`, `get_inverse_kin`.

#### Motion

- `movej(q, a, v, t, r)`, `movel(pose, a, v, t, r)`, `movep`, `movec`
- Streaming control: `servoj`, `speedj`, `speedl` (control loop 125 Hz on CB-series, 500 Hz on e-Series)
- `r` is the blend radius in meters. Blending applies between consecutive motion commands. Behavior when non-motion statements sit between moves should be validated on the target software version [version dependent].
- Tool and payload: `set_tcp(p[...])`, `set_payload(mass, [cx, cy, cz])`

#### Concurrency

- Threads: `thread name(): ... end`, `run name()`, `join`, `kill`.
- A thread loop must call `sync()` or `sleep()` so the controller can schedule it.

**Example**

```python
def pick_and_place():
  global part_lost = False
  set_tcp(p[0, 0, 0.12, 0, 0, 0])
  set_payload(1.2, [0, 0, 0.06])

  home  = [0, -1.5708, 1.5708, -1.5708, -1.5708, 0]
  pick  = p[0.40, -0.20, 0.15, 0, 3.1416, 0]       # tool pointing down
  place = p[0.40,  0.25, 0.15, 0, 3.1416, 0]
  lift  = p[0, 0, -0.10, 0, 0, 0]                  # offset along tool z (away from the part)

  thread monitor():
    while True:
      if get_standard_digital_in(1) == False:
        part_lost = True
      end
      sync()
    end
  end

  movej(home, a=1.2, v=1.0)

  while True:
    # wait for part presence with a 30 s timeout
    t = 0.0
    while get_standard_digital_in(0) == False and t < 30.0:
      sleep(0.05)
      t = t + 0.05
    end
    if t >= 30.0:
      popup("No part detected", title="Feeder timeout", warning=True)
      halt
    end

    movel(pose_trans(pick, lift), a=1.2, v=0.25, r=0.02)
    movel(pick, a=0.5, v=0.05)
    set_standard_digital_out(0, True)               # close gripper
    sleep(0.3)

    part_lost = False
    th = run monitor()
    movel(pose_trans(pick, lift), a=1.0, v=0.25, r=0.02)
    movel(pose_trans(place, lift), a=1.0, v=0.5, r=0.02)
    movel(place, a=0.5, v=0.05)
    kill th
    set_standard_digital_out(0, False)              # open gripper
    sleep(0.3)
    movel(pose_trans(place, lift), a=1.0, v=0.25)

    if part_lost:
      textmsg("Part lost during transport")
      part_lost = False
    end
  end
end
```

`pose_trans(pick, lift)` offsets along the pick pose's own z axis, which points down for a tool-down pose, so a negative z offset retreats upward.

**Example (socket exchange with a vision system)**

```python
if socket_open("192.168.1.50", 30000, "vision"):
  socket_send_string("TRIGGER\n", "vision")
  result = socket_read_ascii_float(6, "vision")   # returns [count, v1..v6]
  socket_close("vision")
end
```

**Key Points**

- URScript has no `try`/`except`. Error conditions typically end in a protective stop or a program halt, so guard calls with explicit checks and timeouts.
- Fieldbus and RTDE registers (`read_input_integer_register`, `write_output_integer_register`) are the common route for PLC job numbers and status words.
- Newer PolyScope generations may change the extension and URCap model; consult current vendor documentation [version dependent].

### FANUC TP and KAREL

FANUC offers two complementary programming layers:

- **TP programs** (`.TP`, readable listing `.LS`) are line-numbered motion and logic programs edited on the teach pendant. Poses are stored as position data `P[n]` or position registers `PR[n]`.
- **KAREL** (`.KL` source) is a Pascal-like compiled language. The translator (`KTRANS`) produces p-code (`.PC`), which is loaded onto the controller. Variable data lives in `.VR` files. KAREL typically requires an optional software package [option dependent]. Offline development is commonly done in ROBOGUIDE.

Typical division of labor: TP for taught motion and operator-editable sequences, KAREL for protocol handling, data processing, file I/O, and logic that is awkward in TP.

#### TP Language

**Example**



```
 1:  UFRAME_NUM=1 ;
 2:  UTOOL_NUM=1 ;
 3:  J P[1] 100% FINE ;
 4:  L P[2] 500mm/sec CNT50 ;
 5:  L P[3] 100mm/sec FINE ;
 6:  DO[1]=ON ;
 7:  WAIT 0.30(sec) ;
 8:  L P[2] 500mm/sec CNT50 ;
 9:  WAIT DI[2]=ON TIMEOUT,LBL[10] ;
10:  CALL PLACE ;
11:  JMP LBL[20] ;
12:  LBL[10] ;
13:  R[5]=R[5]+1 ;
14:  IF R[5]<3,JMP LBL[1] ;
15:  LBL[20] ;
```

Line 9 relies on the wait timeout configured in the controller (`$WAITTMOUT`) [configuration dependent]. TP also offers `SELECT` for dispatching on a register value and `Offset,PR[n]` motion options for applying position-register offsets.

CNT values (0–100) control corner rounding as a percentage-style parameter, not a distance in millimeters. Behavior depends on speed and segment geometry.

#### KAREL Structure

A KAREL program has a header with directives, `CONST`, `TYPE`, and `VAR` declarations, routines, and a main `BEGIN ... END name` body.

- **Directives:** `%COMMENT`, `%ENVIRONMENT` (include environment files for built-ins used, for example register operations), `%NOLOCKGROUP` (for programs that do no motion).
- **Types:** `INTEGER`, `REAL`, `BOOLEAN`, `STRING[n]`, `ARRAY[n] OF`, `XYZWPR`, `JOINTPOS`, `POSITION`, `VECTOR`, `FILE`, `PATH`.
- **Comments** start with `--`. Assignment and comparison both use `=` depending on context.
- **Motion:** `MOVE TO`, `MOVE ALONG`, `MOVE NEAR`, `MOVE AWAY`, `MOVE RELATIVE`, controlled by system variables such as `$MOTYPE`, `$SPEED`, `$TERMTYPE`, `$MNUFRAMENUM[1]`, `$MNUTOOLNUM[1]`.
- **I/O:** `DIN[n]`, `DOUT[n]`, `GIN[n]`, `GOUT[n]`, `AIN[n]`, `AOUT[n]`.
- **Condition handlers:** `CONDITION[n]: WHEN ... DO ... ENDCONDITION`, activated with `ENABLE CONDITION[n]`. Conditions can test port transitions (`DIN[3]-` for a falling edge), timers, and errors (`ERROR[n]`).

**Example**



```
PROGRAM pick_cycle
%COMMENT = 'Pick and place'
%ENVIRONMENT regope

CONST
  c_approach_z = 100
  c_pr_pick    = 1     -- PR[1] holds the taught pick pose
  c_pr_place   = 2     -- PR[2] holds the taught place pose

VAR
  p_pick     : XYZWPR
  p_place    : XYZWPR
  p_approach : XYZWPR

ROUTINE get_pose(pr_idx : INTEGER) : XYZWPR
VAR
  p  : XYZWPR
  st : INTEGER
BEGIN
  p = GET_POS_REG(pr_idx, st)
  IF st <> 0 THEN
    WRITE('Position register read failed, status ', st, CR)
    ABORT
  ENDIF
  RETURN(p)
END get_pose

ROUTINE pick_part
BEGIN
  $MNUFRAMENUM[1] = 1
  $MNUTOOLNUM[1] = 1
  $MOTYPE = LINEAR
  $SPEED = 500
  $TERMTYPE = NODECEL
  MOVE TO p_approach
  $SPEED = 100
  $TERMTYPE = FINE
  MOVE TO p_pick
  DOUT[1] = ON
  DELAY 300
  $SPEED = 300
  MOVE TO p_approach
END pick_part

ROUTINE place_part
BEGIN
  $MOTYPE = LINEAR
  $SPEED = 500
  $TERMTYPE = NODECEL
  p_approach = p_place
  p_approach.z = p_approach.z + c_approach_z
  MOVE TO p_approach
  $SPEED = 100
  $TERMTYPE = FINE
  MOVE TO p_place
  DOUT[1] = OFF
  DELAY 300
  MOVE TO p_approach
END place_part

BEGIN
  p_pick  = get_pose(c_pr_pick)
  p_place = get_pose(c_pr_place)
  p_approach = p_pick
  p_approach.z = p_approach.z + c_approach_z

  CONDITION[1]:
    WHEN DIN[3]- DO
      DOUT[4] = ON       -- report part loss to the PLC
  ENDCONDITION
  ENABLE CONDITION[1]

  WHILE TRUE DO
    WAIT FOR DIN[1]      -- part present
    pick_part
    place_part
  ENDWHILE
END pick_cycle
```

The `$SPEED` units for joint motion differ from linear motion. Confirm the exact meaning of each motion-related system variable in the KAREL reference for the installed software [version dependent].

**Key Points**

- Always set the active frame and tool numbers before motion, or poses will be interpreted in whichever frames were last active.
- FANUC poses carry a configuration (for example flip/non-flip, up/down, top/bottom) that must match between the taught target and the start pose.
- A program that performs motion must hold the motion group lock. Use `%NOLOCKGROUP` only for non-motion tasks such as communication.
- System I/O (UOP: `UI[n]`/`UO[n]`) supports external program selection through PNS (Program Number Selection) and RSR (Robot Service Request) mechanisms.

### Side-by-Side Comparison

| Concern | RAPID | KRL | URScript | FANUC TP / KAREL |
| --- | --- | --- | --- | --- |
| Source files | `.mod`, `.sys` | `.src` + `.dat` | text `.script`, `.urp` | `.TP`/`.LS`, `.KL`→`.PC`, `.VR` |
| Typing | Strong | Static (`DECL`) | Dynamic | Registers (TP), strong (KAREL) |
| Tool / base frames | `tooldata` / `wobjdata` | `$TOOL` / `$BASE` | `set_tcp` / feature poses | `UTOOL` / `UFRAME` |
| Orientation | Quaternion | A, B, C + S, T | Rotation vector | W, P, R + config |
| Digital I/O | `SetDO`, `WaitDI` | `$OUT[n]`, `$IN[n]` | `set_standard_digital_out` | `DO[n]`, `DI[n]`, `DOUT[n]` |
| Wait with timeout | `WaitDI ... \MaxTime` | `WAIT FOR (cond OR $TIMER[n]>t)` | Poll loop with `sleep` | `WAIT ... TIMEOUT,LBL[n]` |
| In-motion I/O | `TriggL` + `TriggIO` | `TRIGGER WHEN DISTANCE` | Not directly; split moves or use threads [Inference] | Motion options, condition handlers |
| Concurrency | Tasks, TRAP | Submit Interpreter, interrupts | Threads | Background logic, KAREL tasks |
| Exceptions | `ERROR` / `RETRY` / `RAISE` | Status checks, messages | Protective stop, checks | `ERROR[n]` conditions |
| External streaming | EGM, RWS | RSI, EKI | RTDE, `servoj` | Stream motion, PCDK, KAREL sockets [option dependent] |
| Virtual controller | RobotStudio | KUKA.Sim, OfficeLite | URSim | ROBOGUIDE |

### Cell Integration Patterns

A robot program rarely runs in isolation. A PLC usually orchestrates the cell, and the robot executes jobs requested over a fieldbus (PROFINET, EtherNet/IP, EtherCAT) or discrete I/O.

#### Job Handshake

A job-based interface keeps cell logic in the PLC and robot logic in the robot program. A request/acknowledge handshake avoids lost or duplicated commands.

```mermaid
sequenceDiagram
    participant PLC
    participant RC as Robot Controller
    PLC->>RC: JobNumber = 12, Start = 1
    RC->>RC: Validate job, latch parameters
    RC-->>PLC: Busy = 1, Ack = 1
    PLC->>RC: Start = 0
    RC->>RC: Execute routine for job 12
    alt success
        RC-->>PLC: Done = 1
    else fault
        RC-->>PLC: Fault = 1, ErrorCode = n
    end
    PLC->>RC: Reset
    RC-->>PLC: Busy = 0, Done = 0
```

#### Vendor-Specific Entry Points

- **ABB:** read a group input (`GInput`), dispatch with `TEST ... CASE`, write status with `SetGO`.
- **KUKA:** External Automation mode with a program-number handshake and a `Cell.src` dispatcher using `SWITCH`.
- **UR:** fieldbus or RTDE registers consumed by a looping script, or scripts submitted over a socket.
- **FANUC:** PNS/RSR through UOP system signals, or a TP/KAREL dispatcher reading a register.

#### Handshake Design Rules

- Make every command level-triggered with an explicit acknowledge, so a missed edge cannot lose a job.
- Report an error code and a state word, not only a fault bit.
- Define the safe state on communication loss, and test it.
- Keep PLC-to-robot data types and units documented in one interface specification.

### Engineering Practices

#### Source Control and Structure

- Version-control program text (`.mod`, `.src`/`.dat`, `.script`, `.KL`/`.LS`) and export binary or listing forms where the controller does not store plain text (for example FANUC `.TP` exported as `.LS`).
- Separate **data** (poses, tool and frame definitions, job tables) from **logic** (routines). RAPID `PERS` data, KRL `.dat` files, and FANUC position registers all support this split.
- Keep routines small and named for behavior (`PickPart`, `PlacePart`, `Recover`). Pass parameters rather than relying on global state where the language allows it.

#### Simulation and Testing

- Use the vendor virtual controller (RobotStudio, OfficeLite/KUKA.Sim, URSim, ROBOGUIDE) to execute real controller code without hardware. Virtual controllers run the vendor's actual interpreter, but cycle times and I/O timing can still differ from the physical cell [Inference].
- Test fault paths deliberately: sensor timeout, lost part, E-stop recovery, communication loss.
- Validate reachability, singularity proximity, and collision clearance in simulation before commissioning.

#### Code Generation and Offline Programming

- Generate vendor code from a neutral model (templates, a domain-specific language, or a post-processor from a CAD/CAM or offline-programming tool). Keep generated files separate from hand-written routines.
- Centralize **unit and orientation conversion** in one library. Mixing meters/radians (URScript) with millimeters/degrees (KRL, RAPID, FANUC) is a frequent source of errors.

#### Safety and Security

- Safety-rated functions (speed and separation limits, zone monitoring) are configured in the safety system, not in the program. A program cannot bypass them.
- Restrict network access to script-submission and dashboard interfaces, and place the robot on an isolated cell network.
- Gate any remote or streamed control behind explicit operating modes, and test behavior when the connection drops.

### Common Pitfalls

- **Advance run and I/O timing (KRL):** reading an input right after a motion instruction can execute before the motion physically completes. Use triggers or deliberate synchronization.
- **`num` precision (RAPID):** integer counters above 8,388,608 can silently lose exactness. Use `dnum` where available.
- **Rotation vector flips (URScript):** near 180° rotations, equivalent encodings can cause apparent jumps when comparing or filtering poses.
- **Configuration mismatch (KRL S/T, FANUC config):** the same TCP pose can be reached with several joint solutions, and a taught target may be unreachable from the current configuration without a reconfiguring move.
- **Blending and I/O ordering:** blended or fly-by moves do not stop at the programmed point, so an output set "at the point" may fire before or after the TCP actually passes it.
- **Retry loops without limits:** unbounded `RETRY` (RAPID) or polling loops (URScript) can mask a persistent fault. Always bound retries and report.
- **Frames not set:** motion in the wrong active tool or base frame is a common commissioning error on every platform.
- **Version assumptions:** options, built-ins, and port behavior differ by software release. Check the release notes for the installed version.

### Portability and Translation

- There is no lossless automatic translation between vendor languages. Differences in frames, configuration handling, blending semantics, and I/O timing mean a translated program must be re-validated.
- Practical strategies: describe tasks in a neutral model and generate per-vendor code; keep the PLC-robot interface identical across vendors; use ROS-Industrial or vendor external-control interfaces when the logic lives on a PC; consider OPC UA Robotics and PLCopen robotics function blocks for PLC-side orchestration.
- Expect to re-tune speeds, accelerations, blending values, and tool/payload data per platform, since planners and dynamic models differ.

**Conclusion**

RAPID, KRL, URScript, and FANUC TP/KAREL expose the same underlying concepts (poses, frames, motion primitives, blending, I/O, concurrency, error handling) through different syntax, data models, and safety integration. Effective cell programming means mastering each controller's motion semantics (blending, advance run, configuration handling), keeping data and logic separate, standardizing the PLC-robot handshake, and validating on the vendor's virtual controller before touching hardware. Unit and orientation conversion is the most common hidden source of cross-vendor bugs.

**References**

Consult the manual revision that matches the installed controller software, since syntax, options, and behavior are version dependent.

- ABB: *Technical Reference Manual – RAPID Instructions, Functions and Data Types*; *RAPID Overview*; *Application Manual – Controller Software*
- KUKA: *KUKA System Software 8.x Operating and Programming Instructions for System Integrators*; *KRL Reference Guide*; *KUKA.RobotSensorInterface* and *KUKA.Ethernet KRL* manuals
- Universal Robots: *URScript Programming Language* manual; *Client Interfaces* documentation (ports, RTDE, dashboard server); *User Manual* for the installed PolyScope version
- FANUC: *KAREL Reference Manual*; *Operator's Manual (TP programming)* for the installed R-30iB family software; *ROBOGUIDE* documentation

**Related Topics**

- Robot kinematics and singularity handling for TCP path planning
- Tool Center Point and work-object calibration procedures
- PLC-robot fieldbus integration (PROFINET, EtherNet/IP, EtherCAT)
- External control and streaming: ABB EGM, KUKA RSI/EKI, UR RTDE and `servoj`, FANUC stream motion
- Offline programming and simulation (RobotStudio, KUKA.Sim, URSim, ROBOGUIDE, RoboDK)
- ROS-Industrial drivers and vendor-neutral integration
- OPC UA Robotics companion specification and PLCopen robotics function blocks
- Safety configuration and risk assessment (ISO 10218, ISO/TS 15066 for collaborative operation)
- Code generation and post-processor design for multi-vendor cells