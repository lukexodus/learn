## Function Block Diagram Programming


### Overview

Function Block Diagram (FBD) is a graphical programming language defined in IEC 61131-3. A program is drawn as a network of **blocks** (functions and function blocks) whose outputs are wired to the inputs of other blocks, describing a **data-flow** between signals. FBD originated in process-control and signal-processing practice, where engineers documented control strategies as block schematics. In Cyber-Physical Systems (CPS) and Industry 4.0, FBD is widely used for continuous and regulatory control (PID loops, analog scaling, filtering, interlocks, motor and valve templates) because its structure matches how control engineers think about signals.

A PLC executes FBD cyclically within the scan model: inputs are copied into an input image, networks are evaluated in a defined order, and results are copied to the output image. The **evaluation order** of blocks is therefore a core concept in FBD, much as rung order is in Ladder Diagram.

**Key Points**

- FBD expresses logic as **blocks connected by wires**, read left to right by convention.
- Blocks are either **functions** (stateless, no memory between calls) or **function block instances** (stateful, with internal memory).
- Execution order is determined by data dependencies and, where independent, by a vendor-defined or user-set order.
- FBD is well suited to analog control, signal conditioning, and reusable equipment modules, and is less convenient for string handling or heavy algorithmic code.
- IEC 61131-3 standardizes semantics and standard blocks, while editors, execution-order rules, and some behaviors vary by vendor.

---

### FBD Fundamentals

#### Anatomy of an FBD Network

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Anatomy of an FBD Network (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Anatomy of an FBD Network (svg_diagram)</text>
<text x="70" y="75" text-anchor="middle" fill="#1b4f72">Start_PB</text>
<line x1="110" y1="72" x2="190" y2="72" stroke="#000" stroke-width="2" />
<text x="70" y="125" text-anchor="middle" fill="#1b4f72">Motor_Run</text>
<line x1="120" y1="122" x2="190" y2="122" stroke="#000" stroke-width="2" />
<rect x="190" y="55" width="70" height="85" rx="4" fill="#f9e79f" stroke="#7d6608" stroke-width="2" />
<text x="225" y="102" text-anchor="middle" font-weight="bold">OR</text>
<line x1="260" y1="97" x2="320" y2="97" stroke="#000" stroke-width="2" />
<text x="70" y="190" text-anchor="middle" fill="#1b4f72">Stop_OK</text>
<line x1="110" y1="187" x2="320" y2="187" stroke="#000" stroke-width="2" />
<rect x="320" y="70" width="70" height="140" rx="4" fill="#aed6f1" stroke="#1b4f72" stroke-width="2" />
<text x="355" y="145" text-anchor="middle" font-weight="bold">AND</text>
<line x1="320" y1="97" x2="320" y2="97" stroke="#000" />
<line x1="390" y1="140" x2="470" y2="140" stroke="#000" stroke-width="2" />
<rect x="470" y="105" width="90" height="70" rx="4" fill="#abebc6" stroke="#145a32" stroke-width="2" />
<text x="515" y="145" text-anchor="middle" font-weight="bold">Conveyor</text>
<line x1="560" y1="140" x2="640" y2="140" stroke="#000" stroke-width="2" />
<text x="690" y="144" text-anchor="middle" fill="#145a32">Motor_Run</text>
<text x="225" y="165" text-anchor="middle" font-size="10">function</text>
<text x="515" y="195" text-anchor="middle" font-size="10">assignment to output variable</text>
<text x="380" y="260" text-anchor="middle" font-size="11" fill="#555">Signals flow left to right: input variables, then blocks, then output variables (seal-in via feedback)</text>
</svg>

An FBD network consists of:

- **Input variables and constants** on the left (located variables such as `%IX0.0`, or symbolic tags).
- **Blocks** (functions or function block instances) with named input and output pins.
- **Connection lines** (wires) carrying values between pins. A wire carries a single data type.
- **Output variables** on the right, or **assignments** that store a block output into a variable.
- **Negation circles** on pins to invert Boolean signals.
- **Feedback connections**, where an output is wired back to an earlier input (for example, a seal-in).

#### Functions vs. Function Blocks

| Aspect | **Function (FC)** | **Function Block (FB)** |
| --- | --- | --- |
| **Memory** | None. Output depends only on current inputs | Retains internal state between calls |
| **Instantiation** | Called directly | Requires a declared **instance** |
| **Outputs** | Single return value (plus optional extra outputs) | Multiple outputs, accessible as `Instance.Output` |
| **Examples** | `ADD`, `AND`, `LIMIT`, `SEL`, `MUX`, `GT` | `TON`, `CTU`, `R_TRIG`, `SR`, PID blocks |
| **Reuse caution** | Safe to call many times | Each use needs its own instance, or states will collide |

Because a function block stores state in its instance, two edge detectors, timers, or counters that share an instance would corrupt each other. **Each logical use requires its own instance.**

#### Block Pin Conventions



```
        +-----------+
  IN1 --|           |-- OUT
  IN2 --|   BLOCK   |-- OUT2
  IN3 --|           |
        +-----------+
```

- Inputs appear on the **left**, outputs on the **right**.
- **EN / ENO** (enable and enable-out): an optional Boolean input and output supported by many IEC 61131-3 editors. The block executes only when `EN` is TRUE, and `ENO` indicates successful completion. Support and exact behavior are implementation-dependent.
- Unconnected inputs take their declared default or initial values.
- Pin data types must match, or an explicit type-conversion function (for example `INT_TO_REAL`) is required.

---

### Execution Model and Evaluation Order

#### Network Evaluation

```mermaid
flowchart TD
    A[Input scan: physical inputs copied to input image] --> B[Evaluate network 1: blocks in dependency order]
    B --> C[Evaluate network 2]
    C --> D[Evaluate network N]
    D --> E[Output scan: output image copied to physical outputs]
    E --> F[Housekeeping and communications]
    F --> A
```

Key execution rules:

1. **Data dependency**: a block is evaluated only after all blocks that feed its inputs have been evaluated.
2. **Independent blocks**: when no dependency exists, IEC 61131-3 leaves the relative order to the implementation. Many tools expose an **execution-order number** on each block that the programmer can inspect or edit.
3. **Networks** are evaluated in sequence (top to bottom) within a program organization unit.
4. **Feedback loops**: when a wire loops back to an earlier input, the value used at the loop-back point is the value from the **previous evaluation**, introducing a one-cycle delay. Many editors require an explicit memory element or flag the loop-back to make this visible.

**Key Points**

- Two blocks with no wired dependency can execute in either order, so never rely on an implicit order between them. Make the dependency explicit by wiring through a variable or by setting the execution order.
- A signal consumed *before* it is produced in the same scan carries the previous scan's value, producing a one-scan delay.
- Outputs reach the field only at the **output scan**, regardless of when blocks assign them.

#### Execution Order Example



```
Network 1:  [ADD]  (order 1)  --> Sum
Network 2:  [GT: Sum > Limit] (order 2) --> Alarm
```

`GT` depends on `Sum`, so it must follow `ADD`. If instead `GT` read a variable written by a block later in the program, it would use the prior scan's value.

---

### Standard Blocks in FBD

#### Boolean Functions

| Block | Logic | Boolean form |
| --- | --- | --- |
| `AND` | All inputs TRUE | $Y = A \cdot B$ |
| `OR` | Any input TRUE | $Y = A + B$ |
| `XOR` | Odd number of inputs TRUE | $Y = A \oplus B$ |
| `NOT` | Inversion | $Y = \overline{A}$ |

Negation circles on pins produce NAND, NOR, and inverted-input variants without extra blocks.

#### Comparison and Selection

| Category | Blocks |
| --- | --- |
| **Comparison** | `GT`, `GE`, `EQ`, `NE`, `LE`, `LT` |
| **Selection** | `SEL` (binary select), `MAX`, `MIN`, `LIMIT` (clamp), `MUX` (multiplexer) |

`LIMIT(MN, IN, MX)` clamps `IN` between `MN` and `MX`:

$$Y = \min\bigl(\max(IN, MN), MX\bigr)$$

#### Arithmetic and Conversion

`ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `EXPT`, `ABS`, `SQRT`, and type-conversion functions such as `INT_TO_REAL` and `REAL_TO_INT`. Guard `DIV` against a zero divisor, and note that overflow and conversion rounding behavior vary by platform.

#### Timers, Counters, Edge Detectors, and Bistables

| Block | Purpose |
| --- | --- |
| `TON` | On-delay timer: `Q` TRUE after `IN` has been TRUE for `PT` |
| `TOF` | Off-delay timer: `Q` stays TRUE for `PT` after `IN` falls |
| `TP` | Pulse timer: `Q` TRUE for exactly `PT` after a rising edge |
| `CTU` / `CTD` / `CTUD` | Up, down, and up/down counters with `CV`, `PV`, and `Q` |
| `R_TRIG` / `F_TRIG` | One-scan pulse on rising or falling edge of `CLK` |
| `SR` / `RS` | Set-dominant and reset-dominant bistable latches |

Timer accuracy is bounded by the execution period of the task running the block, since elapsed time is evaluated when the block is called.

#### Vendor and Library Blocks

Most platforms provide additional blocks outside the core standard: PID controllers, ramp generators, filters, scaling blocks, motion blocks (for example PLCopen motion control), and communication blocks. Names, pins, and behavior are **vendor-specific**, so consult the target platform's library documentation.

---

### Core FBD Patterns

#### Pattern 1: Seal-In Start/Stop Using Boolean Blocks



```
Start_PB ----+
             +--[ OR ]--+
Motor_Run ---+          +--[ AND ]--- Motor_Run
|      |
Stop_OK ----------------+      |
Overload_OK -------------------+
```

- `OR` combines the start request with the feedback of `Motor_Run` (the seal-in).
- `AND` gates the result with healthy-circuit permissives (`Stop_OK`, `Overload_OK`).
- `Stop_OK` and `Overload_OK` are TRUE when the field circuits are healthy, which supports fail-safe normally-closed field wiring.
- The feedback wire carries the previous scan's `Motor_Run`, which is what holds the output on.

#### Pattern 2: Analog Scaling

Converting a raw ADC count to engineering units:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}\,(EU_{max} - EU_{min})$$



```
Raw_AI --[INT_TO_REAL]--[SUB Raw_min]--[MUL (EU_span / Raw_span)]--[ADD EU_min]--[LIMIT]--> Temp_EU
```

Typical practice is to wrap this in a reusable **scaling function block** and add range and wire-break checks.

#### Pattern 3: Hysteresis (Dead-Band) Comparison



```
PV --[ GT  SP + DB ]--+
                      +--[ SR: S1 , R ]--- Heater_Off
PV --[ LT  SP - DB ]--+
```

A bistable (`SR` or `RS`) between two comparisons prevents rapid output chatter around a setpoint. The dead-band $DB$ sets the switching gap $2\,DB$.

#### Pattern 4: Debounce and Delay Using Timers



```
Raw_Input --[ TON  PT=T#20ms ]--> Debounced_Input
```

An on-delay timer requires the input to remain TRUE for the debounce time before `Q` is asserted.

#### Pattern 5: One-Shot Event Counting



```
Photoeye --[ R_TRIG ]--> Pulse --[ CTU  PV=10 ]--> Batch_Done
Reset_PB ------------------------------------^ R
```

Edge detection ensures each part increments the counter exactly once, even if the sensor stays TRUE for many scans.

#### Pattern 6: Closed-Loop PID Control

```mermaid
flowchart LR
    SP[Setpoint SP] --> SUM((Error e = SP - PV))
    PV[Process variable PV] --> SUM
    SUM --> PID[PID block: Kp, Ti, Td]
    PID --> LIM[LIMIT: output clamp]
    LIM --> AO[Analog output to valve or drive]
    AO --> PROC[Process]
    PROC --> SENS[Sensor and scaling]
    SENS --> PV
```

The textbook parallel-form PID law is:

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

where $e(t) = SP - PV$. Many vendor PID blocks use the equivalent standard (ideal) form with integral time $T_i$ and derivative time $T_d$:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

Parameter conventions, anti-windup methods, derivative filtering, and bumpless-transfer behavior differ between vendors, so verify them in the specific block's documentation. A PID block should run in a **fixed-interval cyclic task**, because the discrete integral and derivative terms assume a constant sample time $T_s$:

$$u_k = K_p\,e_k + K_i\,T_s\sum_{j=0}^{k} e_j + K_d\,\frac{e_k - e_{k-1}}{T_s}$$



---

### Worked Example: Tank Level Control with Pump and Alarm

**Example**

**Requirements**

- A level transmitter (4–20 mA) measures tank level (0–100 %).
- A pump starts when the level falls below 30 % and stops when it rises above 70 % (hysteresis).
- A high-level alarm activates if the level exceeds 90 % for more than 5 s.
- A fault in the transmitter (below about 3.8 mA) inhibits the pump.

**Variable table**

| Name | Type | Role |
| --- | --- | --- |
| `Level_Raw` | INT | Raw analog input count |
| `Level_Pct` | REAL | Scaled level in percent |
| `Sensor_OK` | BOOL | Transmitter healthy flag |
| `Pump_Cmd` | BOOL | Pump output |
| `High_Alarm` | BOOL | High-level alarm |
| `PumpLatch` | SR | Bistable instance |
| `AlarmDelay` | TON | Timer instance |

**FBD network**



```
Network 1: Scaling
Level_Raw --[ Scale_4_20 (FB) ]--+--> Level_Pct
                                 +--> Sensor_OK

Network 2: Pump hysteresis with sensor permissive
Level_Pct --[ LT 30.0 ]---------> PumpLatch.SET1
Level_Pct --[ GT 70.0 ]---------> PumpLatch.RESET
PumpLatch.Q --[ AND ]--- Sensor_OK --> Pump_Cmd

Network 3: High-level alarm with delay
Level_Pct --[ GT 90.0 ]--[ TON  PT=T#5s ]--> High_Alarm
```

`SR` is set-dominant, meaning that if both `SET1` and `RESET` were TRUE simultaneously, the output would be TRUE. Here the two comparisons cannot be TRUE together, but a reset-dominant `RS` is often chosen when stopping should take priority.

**Output / behavior**

1. At startup with a level below 30 %, `SET1` is asserted, and the pump runs if `Sensor_OK` is TRUE.
2. The pump keeps running as the level rises through the 30–70 % band, because the latch retains its state.
3. At a level above 70 %, `RESET` clears the latch and the pump stops.
4. The pump restarts only after the level falls below 30 % again.
5. A level above 90 % sustained for 5 s asserts `High_Alarm`.
6. A transmitter fault forces `Sensor_OK` FALSE, blocking `Pump_Cmd` regardless of the latch.

**Conclusion**: this network combines scaling, comparison, a bistable latch, a timer, and a permissive gate. The data-flow layout makes the signal path from sensor to actuator traceable, which is the main readability advantage of FBD.

---

### Structured Text Equivalent

The same logic in Structured Text (ST), illustrating the language mapping:

```iecst
PROGRAM TankControl
VAR
    Level_Raw  AT %IW0 : INT;
    Pump_Cmd   AT %QX0.0 : BOOL;
    Level_Pct  : REAL;
    Sensor_OK  : BOOL;
    High_Alarm : BOOL;
    PumpLatch  : SR;
    AlarmDelay : TON;
END_VAR

// Network 1: scaling (assumes 0..27648 raw counts for 4..20 mA; platform-specific)
Level_Pct := INT_TO_REAL(Level_Raw) * 100.0 / 27648.0;
Sensor_OK := Level_Raw >= 0;   // placeholder wire-break check, platform-specific

// Network 2: pump hysteresis
PumpLatch(SET1 := Level_Pct < 30.0, RESET := Level_Pct > 70.0);
Pump_Cmd := PumpLatch.Q1 AND Sensor_OK;

// Network 3: high-level alarm
AlarmDelay(IN := Level_Pct > 90.0, PT := T#5s);
High_Alarm := AlarmDelay.Q;
END_PROGRAM
```

The raw-count range (such as 0–27648) and the wire-break detection method depend on the analog module and are platform-specific, so confirm them in the hardware documentation.

---

### Building Reusable Function Blocks in FBD

User-defined function blocks are the main structuring tool in FBD:

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    Start    : BOOL;
    Stop_OK  : BOOL;
    Fault_OK : BOOL;
END_VAR
VAR_OUTPUT
    Run      : BOOL;
END_VAR

Run := (Start OR Run) AND Stop_OK AND Fault_OK;
END_FUNCTION_BLOCK
```

The body of this block can itself be drawn in FBD using the OR/AND network from Pattern 1.

**Key Points**

- Instantiate one `FB_Motor` per physical motor, for example `Conveyor1 : FB_Motor;`.
- Use `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, and `VAR` to define the interface and internal state.
- Mark values that must survive a power cycle as `RETAIN`. Restart semantics (warm and cold) vary by vendor.
- Standardizing block interfaces across equipment improves consistency, testing, and maintainability, which supports modular plant design in Industry 4.0.

---

### FBD Compared with Other IEC 61131-3 Languages

| Criterion | **FBD** | **Ladder Diagram** | **Structured Text** | **Sequential Function Chart** |
| --- | --- | --- | --- | --- |
| **Paradigm** | Data-flow of blocks | Relay-style power flow | Textual, procedural | Step and transition state machine |
| **Strength** | Analog and continuous control, signal paths | Discrete interlocks, troubleshooting | Algorithms, math, strings | Sequential processes |
| **Weakness** | Large networks become hard to follow | Awkward for math and data handling | Less approachable for some technicians | Needs other languages for actions |
| **Typical user** | Process and control engineers | Electricians, maintenance staff | Software-oriented engineers | Process and machine sequence designers |

Mixed-language projects are common. For example, SFC may sequence a process while FBD handles regulatory loops and ST handles calculations.

---

### Common Pitfalls and Troubleshooting

| Issue | Cause | Remedy |
| --- | --- | --- |
| Unexpected one-scan delay | Feedback wire or consumer evaluated before producer | Inspect execution order, reorder blocks, or document the delay |
| Erratic timer or counter behavior | Single instance shared by multiple uses | Declare a separate instance per use |
| Non-deterministic result between independent blocks | Reliance on implicit order of unconnected blocks | Wire dependencies explicitly or set execution order |
| Output chatter near a setpoint | Plain comparison without hysteresis | Add a bistable with dead-band |
| PID oscillation or integral windup | Variable sample time, saturated output, poor tuning | Run in a fixed-interval task, enable anti-windup, retune |
| Type mismatch errors | Wiring INT to REAL pins directly | Insert explicit conversion functions |
| Division fault or invalid result | Zero divisor or out-of-range value | Guard inputs and check `ENO` or fault flags where supported |
| Sprawling, unreadable network | Too much logic in one network | Encapsulate into function blocks and split into networks |
| Edge pulse missed | Pulse shorter than the scan or input filter time | Use interrupts, high-speed counters, or a faster task |

**Debugging tools**: online value display on wires, execution-order display, breakpoints and single-cycle stepping (where supported), forcing (use with extreme caution because it bypasses logic and can create hazards), and cross-reference listings.

---

### Best Practices

- Use **symbolic, descriptive names** for variables and instances, following a documented naming convention.
- Keep each network **single-purpose** and limited in size, and add network titles and comments describing intent.
- Make execution order **explicit** wherever blocks interact.
- Encapsulate repeated equipment logic into **reusable function blocks** with standardized interfaces.
- Run control loops (PID, filters, integrators) in a **fixed-interval cyclic task**.
- Provide **range checks, limit clamps, and sensor-fault handling** on analog paths, and define a safe substitute behavior.
- Define explicit **startup, shutdown, and fault** behavior for every output.
- Do not implement **personnel-safety functions** (emergency stop, light curtains, guard interlocks) in standard FBD alone. Use safety-rated hardware and logic per applicable standards (for example IEC 62061 and ISO 13849).
- Test in simulation before deployment, and version-control programs.
- Exchange FBD projects between tools using the **PLCopen XML** format where supported, noting that graphical layout and vendor-specific blocks may not transfer perfectly [Unverified for any given toolchain].

**Key Points**

- FBD's data-flow notation makes signal paths and analog control strategies easy to follow and review.
- Correct behavior depends on understanding **evaluation order**, **function block instances**, and the **scan cycle**.
- Vendor implementations differ in block libraries, editor features, EN/ENO support, and execution-order handling, even though IEC 61131-3 provides the common semantic foundation. Behavior may vary by platform and firmware version.

---

**Related Topics**

- Structured Text (ST) programming
- Sequential Function Chart (SFC) and state-machine design
- Ladder Diagram programming
- Instruction List (IL) and its deprecation in recent editions of the standard
- IEC 61131-3 data types, variables, and Program Organization Units
- Task configuration, scheduling, and interrupt-driven execution
- PID tuning, anti-windup, and cascade or feed-forward control
- Analog signal conditioning, scaling, and filtering
- PLCopen XML exchange and PLCopen motion control blocks
- Safety logic and functional safety (IEC 61508, IEC 62061, ISO 13849)
- Object-oriented extensions in IEC 61131-3 (3rd edition)
- Simulation, testing, and version control for PLC projects