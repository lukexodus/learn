## Combining function block diagrams with other languages


### Overview

IEC 61131-3 defines five programming languages: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Instruction List (IL, deprecated in the third edition of the standard), and Sequential Function Chart (SFC). No single language is best for every task. FBD is strong at expressing signal flow, continuous control, and reusable blocks. It is weaker at complex arithmetic, string handling, loops, and state-machine logic. Modern PLC projects therefore mix languages at several levels of granularity:

1. **Project level:** different Program Organization Units (POUs) written in different languages that call each other.
2. **POU level:** a single POU with elements of more than one language (for example, SFC actions and transitions written in FBD, ST, or LD).
3. **Network level:** LD and FBD elements combined in one network (supported by many vendor environments).
4. **Block level:** user-defined Function Blocks (FBs) whose *bodies* are written in ST, LD, or SFC but that are *used* as graphical blocks in FBD.

Behavior, syntax, and supported combinations vary by vendor and firmware version. Always verify against the specific platform's documentation.

### Foundations: The POU Model That Makes Mixing Possible

Language mixing works because IEC 61131-3 separates a POU's **interface** (declaration) from its **body** (implementation).

| POU Type | Has State | Return Value | Typical Use |
| --- | --- | --- | --- |
| Function (FUN) | No | One (may have extra outputs in some platforms) | Stateless calculations |
| Function Block (FB) | Yes (instance data) | Multiple outputs | Stateful logic: timers, PID, motor control |
| Program (PRG) | Yes | None | Top-level task entry point |

An FBD network calling an FB sees only the interface: input pins, output pins, and in/out variables. The language used inside the FB body is invisible to the caller.

$$\text{Caller (FBD)} \rightarrow \text{Interface (VAR\_INPUT, VAR\_OUTPUT)} \rightarrow \text{Body (ST / LD / FBD / SFC)}$$

**Key Points**

- The declaration part of a POU is textual and identical regardless of body language.
- Any POU can be called from any other POU, in any language, if it is visible in scope.
- FB instances are variables; each instance has its own persistent memory.
- Data types on the interface must match at every call site (strong typing).

### Mixing Strategy Overview

```mermaid
flowchart TD
    A[Language Mixing Levels] --> B[Project Level]
    A --> C[POU Level]
    A --> D[Network Level]
    A --> E[Block Level]
    B --> B1[PRG in FBD calls FB in ST]
    B --> B2[PRG in ST calls FB in FBD]
    C --> C1[SFC steps/actions in FBD, LD, ST]
    C --> C2[SFC transitions in FBD, LD, ST]
    D --> D1[LD contacts feeding FBD blocks]
    D --> D2[FBD blocks driving LD coils]
    E --> E1[User FB body in ST]
    E --> E2[User FB body in LD]
    E --> E3[User FB body in FBD]
```

### Combining FBD with Structured Text (ST)

This is the most common pairing. ST handles algorithms, math, loops, arrays, and strings, and FBD provides a visual top-level data flow.

#### Pattern 1: ST-Bodied Function Block Used in FBD

A custom FB is written in ST and dropped into an FBD network as a block.

**Example: Scaling block written in ST**

```iecst
FUNCTION_BLOCK FB_ScaleLinear
VAR_INPUT
    rRaw      : REAL;   // raw input value (e.g., 0..27648 for a 4-20 mA analog card)
    rRawMin   : REAL;
    rRawMax   : REAL;
    rEngMin   : REAL;
    rEngMax   : REAL;
END_VAR
VAR_OUTPUT
    rEng      : REAL;
    xFault    : BOOL;
END_VAR
VAR
    rSpan     : REAL;
END_VAR

rSpan := rRawMax - rRawMin;

IF rSpan <= 0.0 THEN
    xFault := TRUE;
    rEng   := rEngMin;
ELSE
    xFault := FALSE;
    rEng   := rEngMin + (rRaw - rRawMin) * (rEngMax - rEngMin) / rSpan;
END_IF;
```

The FBD network then uses it graphically:

$$\text{rEng} = E_{min} + \frac{(R - R_{min})(E_{max} - E_{min})}{R_{max} - R_{min}}$$

```plaintext
FBD network (text representation):

  AI_Tank_Level_Raw ──►[rRaw         ]
  0.0 ─────────────────►[rRawMin      ] FB_ScaleLinear
  27648.0 ─────────────►[rRawMax      ]   (inst: Scale_Tank)
  0.0 ─────────────────►[rEngMin      ]
  100.0 ───────────────►[rEngMax      ]
                        [rEng     ]──► Tank_Level_Pct ──►[GT]──► High_Level_Alarm
                        [xFault   ]──► Scale_Fault              ▲
                                                        90.0 ───┘
```

**Conclusion:** The FBD engineer sees a block with pins; the ST implementation stays encapsulated and testable.

#### Pattern 2: ST Program Calling FBD-Bodied Blocks

A PRG written in ST can instantiate and call FBs whose bodies are FBD networks. Instances are called by name with formal parameter assignment.

```iecst
PROGRAM PRG_Main
VAR
    fbPID_Temp : FB_PIDLoop;      // body implemented in FBD
    fbTon      : TON;
    rPV, rSP   : REAL;
    rOut       : REAL;
    xAuto      : BOOL;
END_VAR

fbPID_Temp(
    PV   := rPV,
    SP   := rSP,
    AUTO := xAuto,
    OUT  => rOut
);
```

**Key Points**

- Use formal (named) parameters (`:=` for inputs, `=>` for outputs) to keep calls robust against pin re-ordering.
- An FB call executes the FB body once per call. Calling the same instance twice per scan is generally a design error, because internal state (timers, edge detectors) advances twice.

#### Pattern 3: Inline ST Inside an FBD Network (Vendor Extension)

Some environments allow an ST "expression block" or "code block" placed inside an FBD sheet (for example, custom blocks or inline text elements). This is a **vendor extension**, not part of the base standard, and portability is limited. [Unverified: availability depends on the specific platform and version.]

#### When to Choose ST vs. FBD Inside a Component

| Task | Preferred |
| --- | --- |
| Signal routing, interlocks, simple boolean gating | FBD or LD |
| PID loops using standard blocks | FBD |
| Array processing, loops, sorting | ST |
| String parsing, formatting, protocol frames | ST |
| Complex math (lookup tables, interpolation) | ST |
| Recipe management, data manipulation | ST |
| State machines with many states | SFC or ST `CASE` |

### Combining FBD with Ladder Diagram (LD)

LD and FBD are both graphical, data-flow-style languages. The standard permits LD and FBD elements to be combined within one network in ways defined by the platform. Boolean signals travel along "power flow" in LD and along wires in FBD.

#### Pattern 1: LD Contacts Feeding FBD Blocks

Contact logic conditions the enable input (`EN`) or a Boolean input of a function block.

```plaintext
LD/FBD hybrid network:

|--[ Start_PB ]--[/ Stop_PB ]--[ Guard_OK ]------+----[EN   TON   Q ]---( Motor_Delay_Done )
|                                                 |    [IN          ]
|                                                 |    [PT  T#5s    ]
```

**Example use case:** A safety-permissive rung is written in LD (familiar to electricians). The timer or math block it enables is drawn as a block.

#### Pattern 2: FBD Output Driving LD Coil

A comparison block (`GT`, `LT`, `EQ`) produces a Boolean that energizes a coil on the same network.

```plaintext
  Temperature ──►[GT]──────────────────────( Overtemp_Alarm )
  85.0 ─────────►[  ]
```

#### The EN/ENO Mechanism

Functions and FBs in LD (and FBD on platforms that support it) may expose two additional pins:

- **EN (Enable):** if FALSE, the body is not executed.
- **ENO (Enable Out):** TRUE if the block executed without error; used for chaining.

$$\text{ENO} = \text{EN} \wedge \neg\text{Error}$$

**Key Points**

- Behavior of non-executed blocks (output retention vs. reset) can differ by vendor. Test on the target runtime.
- Outputs of a function block that is skipped by `EN = FALSE` typically hold their previous values (since FB instance data persists), but functions have no persistent outputs. [Unverified: verify per platform.]

### Combining FBD with Sequential Function Chart (SFC)

SFC structures sequential processes as steps, transitions, and actions. It is designed to coordinate other languages: the steps and transitions reference code in ST, LD, or FBD.

#### SFC Structure

```mermaid
flowchart TD
    S0([Step 0: Init]) --> T0{T0: Start_Cmd AND Ready}
    T0 --> S1[Step 1: Fill]
    S1 --> T1{T1: Level >= 80 %}
    T1 --> S2[Step 2: Heat]
    S2 --> T2{T2: Temp >= SP}
    T2 --> S3[Step 3: Drain]
    S3 --> T3{T3: Level <= 5 %}
    T3 --> S0
```

Each element can carry an implementation language:

| SFC Element | Language Options | Typical Content |
| --- | --- | --- |
| Transition condition | FBD, LD, ST (Boolean expression) | `Level >= 80.0`, or an FBD comparison block |
| Action (N, S, R, P qualifiers) | FBD, LD, ST | Valve command, PID enable, setpoint assignment |
| Step | Flag `.X`, elapsed time `.T` | Used as inputs in other networks |

#### Action Qualifiers

| Qualifier | Meaning |
| --- | --- |
| N | Non-stored (active while step active) |
| S | Set (stored) |
| R | Reset |
| L | Time-limited |
| D | Time-delayed |
| P | Pulse (one scan on activation) |
| SD, DS, SL | Combinations |

**Example: SFC step action written in FBD**

Step `Heat` has an N-qualified action `Act_Heat` implemented in FBD:

```plaintext
  Heater_Enable ◄── (constant TRUE while step active; N action)
  Temp_PV ──►[PV ]
  Temp_SP ──►[SP ]  FB_PIDLoop (inst: PID_Heat)
             [OUT]──► Heater_Output
```

The transition `T2` uses an ST expression:

```iecst
Temp_PV >= Temp_SP - 0.5
```

**Key Points**

- An N-qualified action executes every scan while the step is active, which suits continuous FBD control (for example, PID). Behavior when the step deactivates (output holding, FB instance state) needs explicit design.
- Use step flags (`StepName.X`) inside FBD or LD networks to gate logic on the process phase.
- Keep transitions free of side effects; they should be pure Boolean evaluations.

### Combining FBD with Instruction List (IL)

IL is a low-level assembly-like textual language. It is **deprecated** in IEC 61131-3 Edition 3 (2013), and many vendors have removed or de-emphasized it. Legacy projects may still mix IL with FBD.

```iecst
(* IL body of a small function: legacy example *)
LD    Input_A
AND   Input_B
ST    Output_Y
```

Migration guidance: convert IL bodies to ST when modernizing, keep the FB interface unchanged, and existing FBD callers will not need modification.

### Data Exchange Between Languages

All languages share the same variable model, so exchange is straightforward:

| Mechanism | Description | Recommended Use |
| --- | --- | --- |
| Interface pins (VAR_INPUT / VAR_OUTPUT) | Parameter passing via block calls | Preferred, explicit coupling |
| VAR_IN_OUT | Pass by reference | Large structures, arrays |
| Global variables (VAR_GLOBAL) | Shared memory | Limited; hardware I/O mapping, cross-task data |
| Direct addressing (`%IX0.0`, `%QW10`) | Absolute I/O addresses | Avoid in logic; map to symbolic names |
| Structures (STRUCT) and UDTs | Grouped data | Equipment modules, recipe data |
| Method / property calls (Edition 3, object-oriented extensions) | FB-attached methods | Platform-dependent support |

#### Example: Shared Structure

```iecst
TYPE ST_Motor :
STRUCT
    xStartCmd  : BOOL;
    xStopCmd   : BOOL;
    xRunning   : BOOL;
    xFault     : BOOL;
    rSpeedSP   : REAL;
    rSpeedPV   : REAL;
END_STRUCT
END_TYPE
```

An ST supervisory routine can fill `ST_Motor.rSpeedSP`, while an FBD motor-control block reads it and writes back `xRunning`. The structure is the contract between the two implementations.

### Scan Cycle and Execution Order Considerations

Mixed-language programs still execute in one scan model: read inputs, execute POUs in task order, write outputs.

- **FBD execution order:** within a network, block execution order is determined by data dependency and by the platform's ordering rules (often top-to-bottom, left-to-right, or an explicit numbered order). Feedback loops (a block output wired back to an earlier input) must be resolved by an explicit feedback variable, which then introduces a one-scan delay.
- **ST execution order:** strictly sequential by statement.
- **LD execution order:** rung by rung, top to bottom.

$$T_{scan} = T_{input} + \sum_{i=1}^{n} T_{POU_i} + T_{output} + T_{overhead}$$

**Key Points**

- Language choice does not change scan-model semantics; it changes how *ordering* is expressed.
- Communicating values between POUs in different tasks (different priorities or cycle times) can produce race conditions or inconsistent snapshots unless data is exchanged in a controlled way.
- Retentive variables (`VAR RETAIN`) persist across power cycles regardless of body language.

### Worked Example: Batch Heater Station With Four Languages

**Requirement:** A tank fills, heats to setpoint under PID control, holds for a set time, then drains. Alarms and scaling are also needed.

#### Architecture

```mermaid
flowchart LR
    subgraph PRG_Main [PRG_Main in FBD]
        A[FB_ScaleLinear inst - ST body] --> B[FB_BatchSeq inst - SFC body]
        B --> C[FB_PIDLoop inst - FBD body]
        B --> D[FB_Interlocks inst - LD body]
    end
    IO[(Analog and Digital IO)] --> A
    D --> OUT[(Outputs)]
    C --> OUT
```

| Component | Language | Reason |
| --- | --- | --- |
| `PRG_Main` | FBD | Clear top-level signal flow |
| `FB_ScaleLinear` | ST | Arithmetic and fault check |
| `FB_BatchSeq` | SFC | Sequential batch phases |
| `FB_PIDLoop` | FBD | Standard PID, filter, limit blocks |
| `FB_Interlocks` | LD | Electrician-friendly permissive and trip logic |

#### SFC Body of `FB_BatchSeq`

```iecst
FUNCTION_BLOCK FB_BatchSeq
VAR_INPUT
    xStart    : BOOL;
    rLevelPct : REAL;
    rTemp     : REAL;
    rTempSP   : REAL;
    tHoldTime : TIME;
END_VAR
VAR_OUTPUT
    xFillValve  : BOOL;
    xPIDEnable  : BOOL;
    xDrainValve : BOOL;
    xDone       : BOOL;
END_VAR
```

SFC logic (conceptual; graphical SFC shown as text):

```plaintext
[Step INIT]  --T0: xStart-->
[Step FILL]      action N: xFillValve := TRUE            --T1: rLevelPct >= 80.0-->
[Step HEAT]      action N: xPIDEnable := TRUE            --T2: rTemp >= rTempSP-->
[Step HOLD]      action N: xPIDEnable := TRUE            --T3: HOLD.T >= tHoldTime-->
[Step DRAIN]     action N: xDrainValve := TRUE           --T4: rLevelPct <= 5.0-->
[Step INIT]      action P: xDone := TRUE
```

#### Top-Level FBD Network (Text Representation)

```plaintext
AI_Level_Raw ──►[ FB_ScaleLinear ]──► Level_Pct ──┬──►[ FB_BatchSeq ]
AI_Temp_Raw  ──►[ FB_ScaleLinear ]──► Temp_PV  ───┤        │
Start_PB ─────────────────────────────────────────┘        │
                                                           ├─ xFillValve  ──►[ FB_Interlocks ]──► Fill_Valve_DO
                                                           ├─ xPIDEnable  ──►[ FB_PIDLoop    ]──► Heater_AO
                                                           └─ xDrainValve ──►[ FB_Interlocks ]──► Drain_Valve_DO
```

#### SVG Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Mixed-Language Batch Station (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Mixed-Language Batch Station (svg_diagram)</text>
<rect x="20" y="50" width="120" height="50" fill="#e8f0fe" stroke="#1a56db" />
<text x="80" y="72" text-anchor="middle">PRG_Main</text>
<text x="80" y="88" text-anchor="middle">(FBD)</text>
<rect x="200" y="30" width="130" height="45" fill="#fef3c7" stroke="#b45309" />
<text x="265" y="50" text-anchor="middle">FB_ScaleLinear</text>
<text x="265" y="66" text-anchor="middle">(ST)</text>
<rect x="200" y="95" width="130" height="45" fill="#dcfce7" stroke="#15803d" />
<text x="265" y="115" text-anchor="middle">FB_BatchSeq</text>
<text x="265" y="131" text-anchor="middle">(SFC)</text>
<rect x="200" y="160" width="130" height="45" fill="#e8f0fe" stroke="#1a56db" />
<text x="265" y="180" text-anchor="middle">FB_PIDLoop</text>
<text x="265" y="196" text-anchor="middle">(FBD)</text>
<rect x="200" y="215" width="130" height="35" fill="#fce7f3" stroke="#be185d" />
<text x="265" y="237" text-anchor="middle">FB_Interlocks (LD)</text>
<rect x="430" y="100" width="170" height="60" fill="#f3f4f6" stroke="#374151" />
<text x="515" y="125" text-anchor="middle">Physical I/O</text>
<text x="515" y="143" text-anchor="middle">valves, heater, sensors</text>
<line x1="140" y1="75" x2="200" y2="52" stroke="#111" marker-end="url(#a)" />
<line x1="140" y1="75" x2="200" y2="117" stroke="#111" marker-end="url(#a)" />
<line x1="140" y1="80" x2="200" y2="182" stroke="#111" marker-end="url(#a)" />
<line x1="140" y1="85" x2="200" y2="232" stroke="#111" marker-end="url(#a)" />
<line x1="330" y1="52" x2="430" y2="125" stroke="#111" marker-end="url(#a)" />
<line x1="330" y1="182" x2="430" y2="140" stroke="#111" marker-end="url(#a)" />
<line x1="330" y1="232" x2="430" y2="150" stroke="#111" marker-end="url(#a)" />
</svg>

**Output (expected behavior)**

| Phase | Level (%) | Temp | Fill | PID | Drain |
| --- | --- | --- | --- | --- | --- |
| INIT | any | any | OFF | OFF | OFF |
| FILL | rising to 80 | any | ON | OFF | OFF |
| HEAT | ~80 | rising to SP | OFF | ON | OFF |
| HOLD | ~80 | at SP | OFF | ON | OFF |
| DRAIN | falling to 5 | any | OFF | OFF | ON |

### Vendor Implementation Notes

Language mixing rules differ by platform. The following are general characteristics; confirm against current documentation.

| Platform Family | Notes |
| --- | --- |
| CODESYS-based (many OEMs) | FBD, LD, ST, SFC, IL; plus CFC (Continuous Function Chart) with free block placement; object-oriented extensions (methods, properties, interfaces) |
| Siemens TIA Portal | LAD, FBD, SCL (ST-like), GRAPH (SFC-like); FBD and LAD can be interchanged per block; SCL blocks callable from FBD |
| Rockwell Studio 5000 | Ladder, FBD, ST, SFC; language is selected **per routine**; routines call each other via JSR, and AOIs (Add-On Instructions) encapsulate logic |
| Beckhoff TwinCAT 3 | IEC 61131-3 languages plus CFC; OOP extensions; C/C++ modules callable |
| Mitsubishi GX Works | Ladder, ST, FBD, SFC |
| Omron Sysmac Studio | Ladder, ST; FBD support through function blocks depending on version |
| Schneider EcoStruxure Control Expert / Machine Expert | LD, FBD, ST, SFC, IL |

**Key Points**

- In Rockwell environments, mixing occurs at the **routine** level, with each routine having one language, whereas Siemens and CODESYS also allow language-specific bodies per block.
- Some platforms allow converting between LD and FBD views of the same logic; conversion is generally lossless only for supported constructs. [Unverified: check conversion warnings.]

### Design Guidelines for Mixed-Language Projects

1. **Choose the language per unit of behavior, not per project.** Interlocks in LD, continuous control in FBD, algorithms in ST, sequences in SFC.
2. **Keep interfaces clean.** Use typed structures, named parameters, and avoid hidden global variable coupling.
3. **Encapsulate.** Wrap language-specific logic in FBs with descriptive names, documenting inputs, outputs, and units.
4. **Limit language count.** Two or three languages per project is easier to maintain than five.
5. **Match the team's skills.** Maintenance technicians typically read LD and FBD more easily than ST.
6. **Standardize libraries.** Create a shared library of tested FBs (scaling, alarm, motor, valve, PID) usable from any language.
7. **Version-control interfaces.** Changing a pin affects every caller in every language.
8. **Comment at the boundaries.** Note units, ranges, and behavior on fault at each interface.
9. **Test units in isolation.** Simulate each FB with test harnesses (often in ST) before integrating.
10. **Avoid duplicate logic.** The same interlock implemented in two languages invites divergence.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Calling one FB instance multiple times per scan | State advances twice; edge detectors and timers misbehave | One call per instance per scan |
| Sharing instance variables across tasks | Inconsistent data; race conditions | Use synchronization or snapshot copies |
| Implicit type conversions | Loss of precision, overflow | Explicit conversion functions (`INT_TO_REAL`, etc.) |
| FBD feedback loops without explicit memory | Ambiguous execution order | Use an explicit feedback variable, accept one-scan delay |
| Overuse of globals | Hard-to-trace dependencies | Pass data through interfaces |
| Mixing scaled and raw values | Wrong units downstream | Naming convention (`_raw`, `_eng`, `_pct`) |
| Long ST code hidden in an FBD-heavy project | Maintenance surprises | Document, and name the FB descriptively |
| Relying on vendor extensions | Portability loss | Isolate extension-dependent code in dedicated blocks |

### Debugging Across Languages

- **Online monitoring:** most platforms show live values in each editor, with FBD wires colored by Boolean state and ST variables shown inline.
- **Breakpoints and stepping:** typically available in ST and sometimes in FBD/LD, with support varying by platform and runtime. Halting the scan may be restricted on production controllers.
- **Force values:** useful for testing but hazardous on live equipment; follow site procedures.
- **Trace / data logging:** capture interface variables of FBs across language boundaries to see cause and effect.
- **Cross-reference tools:** find every caller of an FB regardless of language.

### Testing Strategy

1. **Unit test each FB** against its interface contract (ST test harness or vendor unit-test framework).
2. **Integration test** the calling network with simulated I/O.
3. **Sequence test** SFC transitions through forced inputs.
4. **Fault injection:** test the `xFault` outputs and `EN = FALSE` behavior.
5. **Regression test** after any interface change.

### Conclusion

Combining FBD with other IEC 61131-3 languages is central to practical PLC design. The POU model separates interface from implementation so FBD networks can call blocks written in ST, LD, or SFC without knowing their internals. ST supplies algorithmic power, LD provides familiar permissive logic, and SFC organizes sequential phases whose steps, actions, and transitions can be written in FBD, LD, or ST. The engineering discipline lies in choosing the right language per task, keeping interfaces explicit, respecting the scan model, and verifying vendor-specific mixing rules.

### Related Topics

- IEC 61131-3 POU model: functions, function blocks, programs
- Continuous Function Chart (CFC) as an FBD extension
- User-defined function blocks and Add-On Instructions (AOIs)
- Sequential Function Chart actions, qualifiers, and transitions
- Structured Text control statements (`IF`, `CASE`, `FOR`, `WHILE`)
- EN/ENO handling and error propagation
- Object-oriented extensions: methods, properties, interfaces
- PLC library design and version management
- Task configuration, priorities, and data consistency
- Unit testing and simulation of PLC code