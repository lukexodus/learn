## Ladder Diagram Programming


### Overview

**Ladder Diagram (LD)** is a graphical PLC programming language that represents control logic as a set of horizontal **rungs** between two vertical **power rails**, modeled on the relay-logic wiring diagrams that electricians used before programmable controllers existed. It is one of the five languages of the IEC 61131-3 standard (alongside Function Block Diagram, Structured Text, Instruction List, and Sequential Function Chart) and remains the most widely recognized PLC language in discrete manufacturing, machine control, and building automation.

Ladder logic persists for practical reasons: maintenance technicians can read it, online monitoring shows live power flow through every contact, and Boolean interlock logic maps directly onto it. Its weakness is the reverse: arithmetic, loops, string handling, and large data structures become awkward and sprawling, which is why modern projects combine LD with Structured Text and function blocks.

**Key Points**

- Ladder logic is **software evaluation of Boolean conditions**, not electrical current. "Power flow" is a metaphor for the logical state of a rung.
- A PLC evaluates ladder code inside its **scan cycle**: inputs are sampled into an image, rungs are evaluated in order (left to right, top to bottom), and outputs are written afterward. This cyclic, sequential execution explains most ladder behavior and most ladder bugs.
- Series contacts implement AND, parallel branches implement OR, and normally-closed contacts implement NOT.
- Good ladder code is **modular, documented, and free of duplicate coils**; it keeps safety functions in dedicated safety hardware and uses LD for what it does best (interlocks, permissives, sequencing).

### Execution Model Refresher

A PLC in RUN mode repeats a **scan cycle**: it copies physical inputs into an input image, executes the user program against that image and internal memory, and then copies the output image to the physical outputs. The ladder program is part of the "execute" phase. Consequences for ladder programmers:

1. Each rung sees a consistent snapshot of the inputs (in the classic synchronous-image model; some platforms update I/O asynchronously, so check the vendor documentation).
2. Rungs execute in program order. A rung can use a value computed by an earlier rung in the same scan, but a rung that reads a value written by a **later** rung sees the previous scan's value.
3. Physical outputs change only after the program has finished the scan (except for immediate-I/O instructions).
4. Events shorter than the scan time can be missed.

### Ladder Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 310" role="img" font-family="Helvetica, Arial, sans-serif">
<title>Ladder Diagram: Motor Start/Stop Seal-In (svg_diagram)</title>
<rect x="0" y="0" width="760" height="310" fill="#f7f7f7" />
<text x="380" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#222222">Ladder Diagram: Motor Start/Stop Seal-In (svg_diagram)</text>
<g stroke="#222222" stroke-width="2" fill="none">
<line x1="60" y1="50" x2="60" y2="270" />
<line x1="700" y1="50" x2="700" y2="270" />
</g>
<g stroke="#222222" stroke-width="2" fill="none">

<line x1="60" y1="100" x2="140" y2="100" />
<line x1="160" y1="100" x2="240" y2="100" />
<line x1="240" y1="100" x2="330" y2="100" />
<line x1="350" y1="100" x2="440" y2="100" />
<line x1="460" y1="100" x2="570" y2="100" />
<line x1="590" y1="100" x2="700" y2="100" />

<line x1="140" y1="86" x2="140" y2="114" />
<line x1="160" y1="86" x2="160" y2="114" />

<line x1="330" y1="86" x2="330" y2="114" />
<line x1="350" y1="86" x2="350" y2="114" />

<line x1="440" y1="86" x2="440" y2="114" />
<line x1="460" y1="86" x2="460" y2="114" />
<line x1="436" y1="116" x2="464" y2="84" />

<path d="M 572 84 Q 556 100 572 116" />
<path d="M 588 84 Q 604 100 588 116" />

<line x1="100" y1="100" x2="100" y2="170" />
<line x1="100" y1="170" x2="140" y2="170" />
<line x1="140" y1="156" x2="140" y2="184" />
<line x1="160" y1="156" x2="160" y2="184" />
<line x1="160" y1="170" x2="240" y2="170" />
<line x1="240" y1="170" x2="240" y2="100" />

<line x1="60" y1="240" x2="140" y2="240" />
<line x1="160" y1="240" x2="570" y2="240" />
<line x1="590" y1="240" x2="700" y2="240" />
<line x1="140" y1="226" x2="140" y2="254" />
<line x1="160" y1="226" x2="160" y2="254" />
<path d="M 572 224 Q 556 240 572 256" />
<path d="M 588 224 Q 604 240 588 256" />
</g>
<g font-size="12" text-anchor="middle" fill="#222222">
<text x="150" y="76">StartPB</text>
<text x="150" y="150">Motor</text>
<text x="340" y="76">StopOK</text>
<text x="450" y="76">Fault</text>
<text x="580" y="76">Motor</text>
<text x="150" y="216">Motor</text>
<text x="580" y="216">RunLamp</text>
<text x="380" y="135" font-size="11">Rung 1: seal-in start/stop</text>
<text x="380" y="272" font-size="11">Rung 2: indicator driven by Motor</text>
<text x="380" y="298" font-size="11">Power flow is a logical TRUE state evaluated by software, not electrical current</text>
</g>
</svg>

### Elements of Ladder Logic

#### Core Symbols

| Element | Symbol | Meaning |
| --- | --- | --- |
| Power rails | Vertical lines | Left rail is logical TRUE source; right rail is the return |
| Normally open contact | `--[ X ]--` | Passes power when variable `X` is TRUE |
| Normally closed contact | `--[/ X ]--` | Passes power when variable `X` is FALSE |
| Positive edge contact | `--[P X ]--` | Passes power for one evaluation on FALSE to TRUE |
| Negative edge contact | `--[N X ]--` | Passes power for one evaluation on TRUE to FALSE |
| Coil | `--( Y )--` | Writes the rung state to variable `Y` |
| Negated coil | `--(/ Y )--` | Writes the inverse of the rung state |
| Set (latch) coil | `--(S Y )--` | Sets `Y` TRUE when power flows; holds it TRUE afterward |
| Reset (unlatch) coil | `--(R Y )--` | Sets `Y` FALSE when power flows |
| Function / function block box | `--[ TON ... ]--` | Timers, counters, math, compare, move, and user blocks |
| Branch | Parallel paths | OR of the paths |

In the IEC model a contact tests a BOOL, and "normally open" and "normally closed" refer to the **logical** test applied to the variable, not to the physical device wired to the input. This distinction matters when wiring is considered (see the fail-safe wiring section).

#### Vendor Terminology Mapping

| IEC 61131-3 LD | Rockwell (Logix) | Siemens (LAD) | Description |
| --- | --- | --- | --- |
| NO contact | XIC (Examine If Closed) | NO contact | TRUE when bit is 1 |
| NC contact | XIO (Examine If Open) | NC contact | TRUE when bit is 0 |
| Coil | OTE (Output Energize) | Assignment coil | Writes rung state |
| Set coil | OTL (Output Latch) | Set coil | Latches TRUE |
| Reset coil | OTU (Output Unlatch) | Reset coil | Latches FALSE |
| Positive edge | ONS or OSR | P contact or P_TRIG | Rising-edge one-shot |
| Negative edge | OSF | N contact or N_TRIG | Falling-edge one-shot |
| On-delay timer | TON | TON | Standard timer |

Names, edge-instruction mechanics (some require an explicit storage bit), and available instructions vary by vendor and version. Mitsubishi, Omron, and other platforms use their own mnemonics but the same Boolean semantics.

### Rung Evaluation Semantics

A rung is evaluated as a Boolean expression, and its result drives the coil(s) or function blocks on its right side.

| Ladder Structure | Boolean Equivalent |
| --- | --- |
| Contacts in series | AND |
| Branches in parallel | OR |
| Normally closed contact | NOT |
| Series of NC contacts | NOR-like composition (all must be FALSE) |

For the seal-in rung drawn above, the behavior across scans $k$ and $k+1$ is:

$$Run[k+1] = \bigl(StartPB[k] \lor Run[k]\bigr) \land StopOK[k] \land \lnot Fault[k]$$

The `Run` contact in the parallel branch reads the value written by the coil in the **previous** evaluation, which is why the rung "remembers" its state. This is memory built from feedback.

De Morgan's laws are useful when simplifying or converting logic:

$$\overline{A \cdot B} = \bar{A} + \bar{B} \qquad \overline{A + B} = \bar{A} \cdot \bar{B}$$

**Conversion example**: $Y = (A + B)\cdot\bar{C}$ becomes

```plaintext
|--[ A ]--+--[/ C ]--( Y )--|
|--[ B ]--+
```

**Rules of evaluation**

1. Rungs execute top to bottom in program order within a routine or network sequence.
2. Within a rung, power flows left to right. PLC ladder has no reverse ("sneak") paths, unlike hand-drawn relay circuits.
3. If multiple coils write the same variable, the **last executed write wins** (the "double coil" problem).
4. A coil's output value is committed to the output image; the physical output updates at the end of the scan.

### Fundamental Ladder Circuits

#### 1. Start/Stop with Seal-In

```plaintext
|--[ StartPB ]--+--[ StopOK ]--[/ Fault ]--( Motor )--|
|                |
|--[ Motor ]-----+
```

`StopOK` is TRUE while the stop circuit is intact (see fail-safe wiring). Pressing start energizes `Motor`; the parallel `Motor` contact keeps it energized after release. Opening `StopOK` or setting `Fault` drops it.

#### 2. Interlocked Forward/Reverse

```plaintext
|--[ FwdPB ]--+--[ StopOK ]--[/ RevRun ]--( FwdRun )--|
|              |
|--[ FwdRun ]--+

|--[ RevPB ]--+--[ StopOK ]--[/ FwdRun ]--( RevRun )--|
|              |
|--[ RevRun ]--+
```

Each direction is blocked when the opposite one is active (software interlock). Reversing contactors for motors also require a **hardware interlock** (mechanical or electrical), because software alone cannot protect against a welded contactor or a PLC fault.

#### 3. Latch with Set and Reset (Alarm with Acknowledge)

```plaintext
|--[ AlarmCond ]--------------------------( S AlarmLatch )--|

|--[ AckPB ]--[/ AlarmCond ]--------------( R AlarmLatch )--|

|--[ AlarmLatch ]--------------------------( Horn )--------|
```

The alarm latch sets when the condition occurs and clears only after the operator acknowledges **and** the condition has cleared. A set coil and reset coil on one variable is a deliberate pattern, unlike an accidental duplicate coil; document the intent and make the priority explicit (the later rung wins if both are active).

#### 4. One-Shot Edge for Counting

Counting a level signal without edge detection increments on every scan:

```plaintext
|--[ P PartSensor ]--[ ADD  In1:=PartCount  In2:=1  Out:=PartCount ]--|
```

The positive edge contact passes power for a single evaluation, so the addition occurs once per part. For IEC counter blocks, the counter already detects edges on its count input:

```plaintext
|--[ PartSensor ]--[ CTU  CU  R:=ResetPB  PV:=100 ]--( BatchFull := Q )--|
```

#### 5. On-Delay Timer

```plaintext
|--[ PumpRun ]--[ TON  T_Prime  PT:=T#5s ]--( PumpPressureCheckEnable := Q )--|
```

`TON` begins timing when its input is TRUE. Its output `Q` goes TRUE after the preset elapses, and the timer resets when the input goes FALSE.

#### 6. Flasher (Two-Timer Oscillator)

```plaintext
|--[/ T2.Q ]--[ TON  T1  PT:=T#500ms ]--|

|--[ T1.Q ]--[ TON  T2  PT:=T#500ms ]--|

|--[ T1.Q ]--( Blink )--|
```

`T1` times while `T2.Q` is FALSE. When `T1.Q` is TRUE, `T2` starts and `Blink` is on. When `T2.Q` goes TRUE, `T1` resets, which resets `T2`, and the cycle repeats. The period is about one second plus a couple of scans, because each reset propagates one rung per scan. Many platforms provide a dedicated pulse-generator or system clock bit, which is preferable.

#### 7. Mutual Exclusion with Priority

```plaintext
|--[ ReqA ]--[/ GrantB ]--( GrantA )--|
|--[ ReqB ]--[/ GrantA ]--[/ ReqA ]--( GrantB )--|
```

When both requests arrive, `A` has priority because `B` is also blocked by `ReqA`. Without the extra `ReqA` condition on `B`, whichever grant was evaluated first in a given scan would win, with timing-dependent results.

### Timers, Counters, and Data Instructions in Ladder

#### Timer Behavior

| Block | Behavior (IEC) |
| --- | --- |
| `TON` | Q TRUE after IN has been TRUE for PT; resets when IN FALSE |
| `TOF` | Q TRUE immediately with IN; falls PT after IN goes FALSE |
| `TP` | Rising edge of IN gives a fixed-length pulse on Q |

Some vendors add **retentive timers** (for example Rockwell's `RTO`) that keep their accumulated value when the input goes FALSE and need an explicit reset. Timer resolution is limited by the scan or task period because elapsed time is updated when the block is evaluated.

#### Counter Behavior

| Block | Behavior (IEC) |
| --- | --- |
| `CTU` | Counts up on rising edge of CU; R resets; Q when CV >= PV |
| `CTD` | Counts down on rising edge of CD; LD loads PV; Q when CV <= 0 |
| `CTUD` | Up/down with QU and QD outputs |

#### EN/ENO and Function Boxes

Function and function block boxes have an **EN** (enable) input and **ENO** (enable out) output in ladder. If `EN` is FALSE the box is not executed and `ENO` is FALSE; if it executes without error `ENO` is TRUE, which allows chaining:

```plaintext
|--[ ScaleEnable ]--[ FC_Scale  Raw:=AI0  RawMin:=0  RawMax:=27648  EuMin:=0.0  EuMax:=100.0 ]--[ GT  In1:=Result  In2:=80.0 ]--( HighTemp )--|
```

Comparison, math, move, and conversion boxes work the same way. Keep complex arithmetic in Structured Text function blocks and call them from ladder; long math chains in ladder are hard to read and verify.

### Structuring Ladder Programs

#### Modularity

- Divide programs into routines or networks by **function** (for example inputs mapping, equipment control, sequences, alarms, outputs mapping).
- Wrap repeatable equipment logic (a motor, a valve, an analog input) in **function blocks or add-on instructions** with clear interfaces, then instantiate per device.
- Use a single **I/O mapping layer**: physical inputs are copied into named internal tags, and outputs are driven from named tags, so field changes touch one place.
- Place output coils in one section, with **each output driven by exactly one coil**, and compute intermediate conditions elsewhere.

#### Documentation Standards

- Give each rung or network a **title and comment** describing its purpose, not its mechanics.
- Use consistent, descriptive tag names (for example `Line1_Conveyor2_Run`) and populate tag descriptions.
- Keep rungs short: if a rung needs horizontal scrolling or deep nesting, restructure it.
- Document assumptions about wiring polarity (NC or NO field devices) next to the mapping rung.

#### Jump and Subroutine Instructions

Jump (`JMP/LBL`) and subroutine call (`JSR`) instructions skip or branch execution. When rungs are **skipped**, their outputs and timers are not updated; outputs keep their last state and timers freeze, which can lead to stuck outputs. Prefer structured calls with explicit enable logic, and design for the state of skipped logic.

### Sequencing in Ladder (Step-Bit Pattern)

For machine sequences, a common ladder pattern gives each step its own bit (one-hot encoding): a step is set by the previous step's transition, and it resets the previous step.

```plaintext
|--[ Step0_Idle ]--[ StartCmd ]--[ TankEmpty ]-----------( S Step10_Fill )--|
|                                                         ( R Step0_Idle )--|

|--[ Step10_Fill ]--[ LevelHigh ]------------------------( S Step20_Mix )---|
|                                                         ( R Step10_Fill )-|

|--[ Step20_Mix ]--[ MixTimer.Q ]------------------------( S Step30_Drain )-|
|                                                         ( R Step20_Mix )--|

|--[ Step30_Drain ]--[ TankEmpty ]-----------------------( S Step0_Idle )---|
|                                                         ( R Step30_Drain )|

|--[ Step10_Fill ]--( FillValve )--|
|--[ Step20_Mix ]--( Mixer )--|
|--[ Step30_Drain ]--( DrainValve )--|
```

```mermaid
stateDiagram-v2
    [*] --> Step0_Idle
    Step0_Idle --> Step10_Fill: StartCmd AND TankEmpty
    Step10_Fill --> Step20_Mix: LevelHigh
    Step20_Mix --> Step30_Drain: MixTimer elapsed
    Step30_Drain --> Step0_Idle: TankEmpty
```

Design rules for this pattern:

- Exactly one step bit must be TRUE at any time. Initialize to the idle step at startup and add a **supervision rung** that detects zero or multiple active steps and forces a safe recovery.
- Resetting the previous step in the **same rung** that sets the next one keeps the transition atomic within a scan.
- Drive outputs from the step bits in a separate output section, never from inside transition rungs.
- Handle abort, fault, and manual modes explicitly by resetting all step bits and returning to idle (or a defined safe step).
- For long or branching sequences, Sequential Function Chart or a Structured Text state machine is usually clearer.

### Fail-Safe Wiring and Safety Considerations

A key practical point: PLC ladder logic cannot detect what the **field device** is. A stop pushbutton wired as a normally closed (NC) contact delivers a TRUE input while healthy and unpressed, and a FALSE input when pressed **or when a wire breaks**. Programming that input as a normally open (examine-if-closed) test of its bit therefore makes the stop function **fail-safe**:

```plaintext
Field: Stop pushbutton wired NC  ->  input bit StopOK = 1 when healthy and not pressed
Logic: --[ StopOK ]--   in series with the run condition; a pressed button or broken wire opens the rung
```

This is why the examples use `StopOK` (TRUE when healthy) in series with the start logic rather than a negated "StopPressed" signal.

Further considerations:

- Standard (non-safety) PLC ladder logic must **not** be the only means of implementing emergency stop or other safety functions. Safety functions use certified safety relays or safety PLCs designed to the applicable standards (for example ISO 13849 and IEC 62061), with hardwired or certified safety I/O.
- Define **output behavior on STOP, fault, and power loss** in module configuration (outputs off, hold last value, or substitute value).
- Provide **manual override and forcing policies** that follow site procedures. Forced I/O bypasses logic and can create hazardous conditions if left in place.
- Use hardware interlocks in addition to software interlocks for opposing actuators.

### Debugging and Online Monitoring

Ladder's main advantage is visual online monitoring: energized elements are highlighted, so a technician can trace why an output is off by following the power flow from the coil backward to the first open contact.

```mermaid
flowchart TD
    A["Output not behaving as expected"] --> B["Find the coil that drives it: use cross-reference"]
    B --> C{"More than one write to the output?"}
    C -- "yes" --> D["Resolve duplicate coils or set/reset conflicts"]
    C -- "no" --> E["Trace power flow right to left to first open contact"]
    E --> F{"Contact value correct for the field state?"}
    F -- "no" --> G["Check upstream rung, I/O mapping, wiring polarity, forced values"]
    F -- "yes" --> H["Check scan order, edge detection, timer/counter state, restart behavior"]
    D --> I["Retest and record the fix"]
    G --> I
    H --> I
```

Useful techniques:

- **Cross-reference** to find every read and write of a tag.
- **Trend or watch** variables over time to catch intermittent faults.
- **Force** only with authorization and a removal plan; record every force.
- **Compare online and offline** programs to confirm the running version matches the documented one.
- Check **scan time and I/O diagnostics** when behavior is timing dependent.

### Example: Mini Ladder Interpreter (Python)

This educational interpreter evaluates ladder structures scan by scan. It shows how series, parallel, contact, coil, and timer elements reduce to Boolean evaluation with state kept between scans.

```python
class NO:                                   # normally open contact
    def __init__(self, name): self.name = name
    def power(self, mem, flow): return flow and mem[self.name]

class NC:                                   # normally closed contact
    def __init__(self, name): self.name = name
    def power(self, mem, flow): return flow and not mem[self.name]

class Series:                               # AND
    def __init__(self, *items): self.items = items
    def power(self, mem, flow):
        for item in self.items:
            flow = item.power(mem, flow)
        return flow

class Parallel:                             # OR of branches (all evaluated)
    def __init__(self, *branches): self.branches = branches
    def power(self, mem, flow):
        results = [b.power(mem, flow) for b in self.branches]
        return any(results)

class Coil:                                 # writes rung state to a variable
    def __init__(self, name): self.name = name
    def power(self, mem, flow):
        mem[self.name] = flow
        return flow

class TON:                                  # IEC-style on-delay timer
    def __init__(self, name, preset_s, dt_s):
        self.name, self.pt, self.dt = name, preset_s, dt_s
        self.et = 0.0
    def power(self, mem, flow):
        self.et = min(self.et + self.dt, self.pt) if flow else 0.0
        mem[self.name + ".ET"] = self.et
        mem[self.name + ".Q"] = flow and self.et >= self.pt
        return mem[self.name + ".Q"]

DT = 0.5   # seconds per scan in this simulation

program = [
    # Rung 1: seal-in start/stop
    Series(Parallel(NO("StartPB"), NO("Run")), NO("StopOK"), NC("Fault"), Coil("Run")),
    # Rung 2: after a 1.0 s delay with Run active, turn on the at-speed lamp
    Series(NO("Run"), TON("T1", 1.0, DT), Coil("Lamp")),
]

mem = {"StartPB": False, "StopOK": True, "Fault": False,
       "Run": False, "Lamp": False, "T1.ET": 0.0, "T1.Q": False}

def stimulus(n, m):
    if n == 1: m["StartPB"] = True
    if n == 2: m["StartPB"] = False
    if n == 6: m["StopOK"] = False       # NC stop opens
    if n == 7: m["StopOK"] = True

for scan in range(8):
    stimulus(scan, mem)
    for rung in program:                  # rungs execute in order, top to bottom
        rung.power(mem, True)             # left rail is TRUE
    print(f"scan={scan} StartPB={int(mem['StartPB'])} StopOK={int(mem['StopOK'])} "
          f"Run={int(mem['Run'])} Lamp={int(mem['Lamp'])} ET={mem['T1.ET']:.1f}")
```

**Output**

```text
scan=0 StartPB=0 StopOK=1 Run=0 Lamp=0 ET=0.0
scan=1 StartPB=1 StopOK=1 Run=1 Lamp=0 ET=0.5
scan=2 StartPB=0 StopOK=1 Run=1 Lamp=1 ET=1.0
scan=3 StartPB=0 StopOK=1 Run=1 Lamp=1 ET=1.0
scan=4 StartPB=0 StopOK=1 Run=1 Lamp=1 ET=1.0
scan=5 StartPB=0 StopOK=1 Run=1 Lamp=1 ET=1.0
scan=6 StartPB=0 StopOK=0 Run=0 Lamp=0 ET=0.0
scan=7 StartPB=0 StopOK=1 Run=0 Lamp=0 ET=0.0
```

Rung 2 uses the value of `Run` that rung 1 wrote in the same scan, so the lamp timer starts in the scan where the motor starts. If the rung order were reversed, the timer would begin one scan later.

### Test Cases for the Seal-In Rung

A truth-table style test verifies the rung before commissioning. Each row is one scan, with `Run(prev)` being the coil state from the previous scan.

| StartPB | StopOK | Fault | Run (prev) | Run (next) | Purpose |
| --- | --- | --- | --- | --- | --- |
| 0 | 1 | 0 | 0 | 0 | Idle stays off |
| 1 | 1 | 0 | 0 | 1 | Start energizes |
| 0 | 1 | 0 | 1 | 1 | Seal-in holds after release |
| 0 | 0 | 0 | 1 | 0 | Stop drops the motor (also covers a broken stop wire) |
| 1 | 0 | 0 | 0 | 0 | Start ignored while stop is open |
| 0 | 1 | 1 | 1 | 0 | Fault drops the motor |
| 1 | 1 | 1 | 0 | 0 | Start ignored while faulted |

Additional tests: power cycle (state after restart if the coil is non-retentive versus retentive), restart after a fault clears (does the motor restart automatically? it should not), and simultaneous start and stop.

### Design Guidelines

1. **One coil per output**: drive each output from exactly one rung; combine conditions with parallel branches.
2. **Order for dataflow**: place rungs that compute a value before rungs that consume it unless a one-scan delay is intended.
3. **Edge-detect events**: use one-shots for counting, triggering, and message sending.
4. **No restart surprises**: after power loss or fault recovery, equipment should not start automatically unless explicitly designed to do so.
5. **Defined initial state**: initialize latches, step bits, and counters at startup in a defined way.
6. **Fail-safe polarity**: wire stop, guard, and permissive inputs so that wire break or device loss de-energizes the function.
7. **Keep logic simple and local**: move math, data handling, and complex algorithms into Structured Text blocks.
8. **Review with the maintenance team**: ladder is read by technicians; clarity beats cleverness.
9. **Version and test**: store projects in version control, simulate before download, and record test results.

### Common Pitfalls

- **Duplicate coils**: two rungs writing the same output so that the last one overrides the first.
- **Reading an output before it is written** in the same scan and getting the previous scan's value unintentionally.
- **Missing edge detection** causing counters or messages to fire every scan.
- **Misunderstanding NC versus NO**: confusing the field device contact type with the logical contact symbol, resulting in a stop that fails unsafe on wire break.
- **Set/reset without a guaranteed reset path** or with undefined power-up state.
- **Skipped rungs** (jumps) that freeze timers and leave outputs stuck.
- **Shared timer or one-shot storage bits** between unrelated rungs.
- **Overusing forces** or leaving forces active after commissioning.
- **Race conditions between rungs** that depend on evaluation order without the order being documented.
- **Very large, flat ladder routines** with no structure or comments.
- **Treating the PLC as the only safety layer** for hazardous functions.
- **Assuming identical instruction semantics across vendors** (timers, edge instructions, math overflow, retentive behavior).

**Conclusion**

Ladder Diagram programming expresses control logic as relay-style rungs of series and parallel contacts driving coils and function blocks. Its Boolean semantics are simple, but correct use depends on the PLC scan model: rungs evaluate in order against an input snapshot, outputs are committed afterward, and state is carried between scans through feedback contacts, latches, timers, and counters. Reliable ladder code follows a small set of disciplines: one coil per output, fail-safe wiring polarity, explicit edge detection, defined startup and fault behavior, modular structure with clear documentation, and testing against truth tables and fault scenarios. Combined with Structured Text for computation and dedicated safety hardware for protective functions, ladder remains an effective language for readable, maintainable machine and process logic.

**Related Topics**

- Function Block Diagram programming for signal-flow and analog control
- Structured Text for algorithms and ladder-callable function blocks
- Sequential Function Chart and state machine design for machine sequences
- PLC scan cycle, task scheduling, and timing analysis
- Add-on instructions and reusable equipment modules (motor, valve, analog input)
- Alarm management design (acknowledge, shelving, priorities) in PLC logic
- Safety logic and safety PLC programming (ISO 13849, IEC 62061)
- Ladder-to-text migration and PLCopen XML exchange
- Virtual commissioning and simulation of ladder programs
- Static analysis, coding standards, and code review for ladder logic