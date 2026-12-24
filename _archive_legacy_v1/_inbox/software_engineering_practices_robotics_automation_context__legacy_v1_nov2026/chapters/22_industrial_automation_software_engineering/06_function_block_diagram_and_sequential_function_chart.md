## Function Block Diagram and Sequential Function Chart


### Overview

**Function Block Diagram (FBD)** and **Sequential Function Chart (SFC)** are two graphical languages of the IEC 61131-3 standard for programmable controllers, and they solve complementary problems:

- **FBD** describes **dataflow**. Blocks (functions and function block instances) are wired together so that signals flow from inputs through processing elements to outputs. It is the natural language for signal conditioning, analog processing, interlocks, and control loops.
- **SFC** describes **sequential control structure**. A process is organized into **steps** (states), **transitions** (conditions for moving between steps), and **actions** (what is done while a step is active). It derives from the GRAFCET method (IEC 60848) and is the natural language for machine and batch sequences.

The two are usually combined: an SFC coordinates the overall sequence, while the actions, transition conditions, and equipment logic are implemented as FBD networks, Structured Text, or reusable function blocks.

**Key Points**

- FBD networks are evaluated according to **data dependencies**; where dependencies do not fix the order, execution order is implementation dependent, so tools provide explicit ordering that engineers should review.
- Feedback in FBD must pass through an explicit variable and introduces a **one-evaluation delay**.
- SFC separates **what the process is doing (steps)** from **when it moves on (transitions)**, which makes sequences readable, monitorable, and testable.
- SFC supports **alternative branches** (selection) and **simultaneous branches** (parallel execution with a synchronizing join).
- Action qualifiers (`N`, `S`, `R`, `L`, `D`, `P`, and combinations) control when and how long actions execute relative to step activity.
- Both languages execute inside the PLC's cyclic **scan model**, so an SFC advances at a bounded rate and no network may wait for an event within a single execution.

### Execution Model Refresher

A PLC task repeatedly samples inputs, executes its programs, and writes outputs. Each program execution runs to completion, so graphical logic is evaluated once per task cycle against a consistent snapshot of the inputs (on platforms that use a process image). FBD networks and SFC steps are therefore **sampled** logic, not event-driven logic: an input pulse shorter than the task period can be missed, and a sequence cannot advance faster than the evaluation rate allows.

---

## Part 1: Function Block Diagram

### Elements of FBD

| Element | Description |
| --- | --- |
| **Block** | A rectangle representing a function (stateless) or a function block instance (stateful), with named input pins on the left and output pins on the right |
| **Connection (wire)** | A line carrying a value from an output pin or variable to one or more input pins |
| **Variable** | A named input, output, or internal value connected to a pin |
| **Literal / constant** | A fixed value wired to a pin |
| **Negation** | A small circle on a Boolean pin that inverts the signal |
| **EN / ENO** | Optional enable input and enable-out output used to conditionally execute a block and chain execution status |
| **Connector / label** | A named jump that links signals across a network without drawing a long wire (use sparingly) |
| **Network** | A connected set of blocks and wires that is evaluated as a unit |
| **Jump and return** | Elements that skip networks or leave the POU early |
| **Feedback variable** | A variable that routes an output back to an earlier input, making the loop explicit |

Unconnected inputs take their **declared default or initial value**, which is a frequent source of unintended behavior when a pin is left open.

### FBD Network Example (svg_diagram)

A tank level loop: the raw analog level is scaled, filtered, controlled by a PID block to a limited valve command, and a high-level alarm is derived from the filtered value with a debounce timer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 370" role="img" font-family="Helvetica, Arial, sans-serif">
<title>FBD Network: Tank Level Loop with High-Level Alarm (svg_diagram)</title>
<rect x="0" y="0" width="980" height="370" fill="#f7f7f7" />
<text x="490" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#222222">FBD Network: Tank Level Loop with High-Level Alarm (svg_diagram)</text>
<g stroke="#222222" stroke-width="1.8" fill="none">
<line x1="92" y1="105" x2="130" y2="105" />
<line x1="250" y1="105" x2="290" y2="105" />
<line x1="410" y1="105" x2="470" y2="105" />
<line x1="362" y1="150" x2="470" y2="150" />
<line x1="590" y1="105" x2="650" y2="105" />
<line x1="770" y1="105" x2="830" y2="105" />
<line x1="430" y1="105" x2="430" y2="235" />
<line x1="430" y1="235" x2="470" y2="235" />
<line x1="436" y1="265" x2="470" y2="265" />
<line x1="570" y1="250" x2="610" y2="250" />
<line x1="730" y1="250" x2="790" y2="250" />
</g>
<circle cx="430" cy="105" r="3.5" fill="#222222" />
<rect x="130" y="75" width="120" height="60" rx="3" fill="#a9d2f0" stroke="#222222" stroke-width="1.8" />
<rect x="290" y="75" width="120" height="60" rx="3" fill="#a9d2f0" stroke="#222222" stroke-width="1.8" />
<rect x="470" y="75" width="120" height="100" rx="3" fill="#bfe3b4" stroke="#222222" stroke-width="1.8" />
<rect x="650" y="75" width="120" height="60" rx="3" fill="#f8d6a8" stroke="#222222" stroke-width="1.8" />
<rect x="470" y="215" width="100" height="70" rx="3" fill="#f6efa6" stroke="#222222" stroke-width="1.8" />
<rect x="610" y="215" width="120" height="70" rx="3" fill="#f6efa6" stroke="#222222" stroke-width="1.8" />
<g fill="#222222" text-anchor="middle">
<text x="190" y="100" font-size="13" font-weight="bold">FC_Scale</text>
<text x="190" y="118" font-size="11">raw to EU</text>
<text x="350" y="100" font-size="13" font-weight="bold">FB_LowPass</text>
<text x="350" y="118" font-size="11">Tf = 2.0 s</text>
<text x="530" y="125" font-size="13" font-weight="bold">FB_PID</text>
<text x="710" y="100" font-size="13" font-weight="bold">LIMIT</text>
<text x="710" y="118" font-size="11">0.0 to 100.0</text>
<text x="520" y="248" font-size="13" font-weight="bold">GT</text>
<text x="670" y="245" font-size="13" font-weight="bold">TON</text>
<text x="670" y="263" font-size="11">PT = 5 s</text>
</g>
<g fill="#222222" font-size="12">
<text x="12" y="109">AI_Level</text>
<text x="474" y="109" font-size="11">PV</text>
<text x="474" y="154" font-size="11">SP</text>
<text x="570" y="109" font-size="11">Out</text>
<text x="300" y="154">SP_Level</text>
<text x="474" y="239" font-size="11">In1</text>
<text x="474" y="269" font-size="11">In2</text>
<text x="372" y="269">HighLimit</text>
<text x="835" y="109">AO_Valve</text>
<text x="795" y="254">HighLevelAlarm</text>
</g>
<g fill="#222222" font-size="12" text-anchor="middle">
<text x="490" y="322">Filled dot = junction (the signal branches). A crossing without a dot is not a connection.</text>
<text x="490" y="342">Evaluation follows data flow: FC_Scale, FB_LowPass, FB_PID, LIMIT, then GT and TON.</text>
</g>
</svg>

### Execution Order and Feedback

**Evaluation order.** Within a network, a block can execute only after all blocks that produce its inputs have executed. When two blocks are independent, their relative order is not defined by the standard's dataflow rules, so engineering tools assign an order (typically by position or by an explicit order number). This order matters whenever two blocks write the same variable or share data through side channels, and it should be made explicit and reviewed.

**Feedback.** An output wired back to an earlier input creates a loop. IEC 61131-3 requires the loop to pass through a **variable**, and the consumer reads the value written in the **previous evaluation**. Using the signal-processing notation $y[k]$ for the value at evaluation $k$, a feedback block behaves like:

$$y[k] = f\bigl(x[k],\; y[k-1]\bigr)$$

This is intentional in filters, integrators, and latches, but it is a bug source when the delay is unintended. Some vendors offer explicit loop-resolution options in their FBD editors that change how data is latched inside loops, so confirm the behavior of the target tool.

### Equivalent Structured Text and Block Definitions

Because a network's behavior is easiest to verify by reading it as sequential code, the FBD above corresponds to the following Structured Text, in dependency order:

```iecst
// Network 1: signal conditioning
Level_pct := FC_Scale(Raw := AI_Level, RawMin := 0, RawMax := 27648,
                      EuMin := 0.0, EuMax := 100.0);
LowPass(In := Level_pct, Tf := 2.0, Ts := TaskPeriod_s);
Level_f := LowPass.Out;

// Network 2: control
PID(Enable := TRUE, SP := SP_Level, PV := Level_f, Ts := TaskPeriod_s);
AO_Valve := LIMIT(0.0, PID.Out, 100.0);

// Network 3: alarm
HighLevel := Level_f > HighLimit;
AlarmTmr(IN := HighLevel, PT := T#5S);
HighLevelAlarm := AlarmTmr.Q;
```

A reusable first-order filter used by the network follows the discrete form

$$y[k] = y[k-1] + \alpha\,\bigl(x[k] - y[k-1]\bigr), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

```iecst
FUNCTION_BLOCK FB_LowPass
VAR_INPUT
    In    : REAL;
    Tf    : REAL := 1.0;     // filter time constant, seconds (0.0 disables filtering)
    Ts    : REAL;            // sample time, seconds (equal to the task period)
    Reset : BOOL;
END_VAR
VAR_OUTPUT
    Out   : REAL;
END_VAR
VAR
    Initialized : BOOL;
    alpha       : REAL;
END_VAR

IF (Ts <= 0.0) OR Reset OR NOT Initialized THEN
    Out := In;               // initialize to the input to avoid a start-up transient
    Initialized := (Ts > 0.0);
    RETURN;
END_IF;

IF Tf > 0.0 THEN
    alpha := Ts / (Tf + Ts);
ELSE
    alpha := 1.0;
END_IF;

Out := Out + alpha * (In - Out);
END_FUNCTION_BLOCK
```

The same block can be authored with an FBD body. The graphical form is a good fit when the logic is mostly wiring of existing blocks, and the textual form is preferable when it contains conditional logic or arithmetic.

### FBD Usage Guidance

| Task | Suitability of FBD |
| --- | --- |
| Analog scaling, filtering, limiting, selection | Excellent: shows the signal chain directly |
| PID loops and cascaded control | Excellent: reuse vendor or library blocks |
| Boolean interlocks and permissives | Good, comparable to ladder |
| Motor and valve control wiring of library blocks | Good |
| Data structures, loops, string handling, complex algorithms | Poor: use Structured Text |
| Sequencing | Poor: use SFC or a state machine |

### FBD Design Guidelines

1. **Lay out left to right** with inputs on the left and outputs on the right, so the layout matches the dataflow.
2. **Keep networks small** (a screenful) and give each a title and comment describing its purpose.
3. **Avoid crossing wires**; where unavoidable, make junctions unambiguous. Use connectors only when a wire would otherwise span the whole sheet.
4. **Name intermediate signals** so the network can be debugged online by variable name.
5. **Wire every pin deliberately**; do not rely on defaults for unconnected inputs.
6. **Make execution order explicit** where order matters and verify it in the editor.
7. **Make feedback explicit** with a named feedback variable and document the intended one-evaluation delay.
8. **Write each output once**, and keep hardware addresses out of the networks by using a mapping layer.
9. **Wrap repeated network patterns** in user-defined function blocks (for example an analog input conditioner with scaling, filtering, range check, and quality output).

### FBD Pitfalls

- Implicit execution order producing results that differ between tools or after rearranging blocks.
- Unconnected inputs silently using defaults.
- Misreading negation circles on dense diagrams.
- Unintended one-evaluation delays in feedback paths.
- Sharing one timer or function block instance between unrelated networks.
- Very large networks with long connector chains that cannot be traced online.
- Mixing time bases: a filter or PID configured with a sample time `Ts` that does not match the task period.
- Misusing `EN/ENO` so that a disabled block leaves stale output values that downstream logic still uses.

---

## Part 2: Sequential Function Chart

### Elements of SFC

| Element | Description |
| --- | --- |
| **Step** | A state of the sequence. It is either active or inactive. Every SFC has exactly one **initial step**, active when the SFC starts. |
| **Transition** | The condition (a Boolean expression, or logic written in any IEC language) that must be TRUE for control to pass from preceding steps to following steps |
| **Action** | Code or a Boolean variable associated with a step, executed according to a qualifier |
| **Action block** | The association of an action with a step, together with a qualifier (and a duration where required) |
| **Directed link** | A line connecting steps and transitions, normally top to bottom |
| **Alternative branch (selection)** | A divergence where exactly one path is taken, chosen by transition conditions, with a convergence that merges the paths |
| **Simultaneous branch (parallel)** | A divergence drawn with a double horizontal bar that activates several paths at once, with a double-bar join that continues only when all paths are complete |
| **Jump** | A link back to an earlier step, forming loops |

Strict alternation is a core rule: **steps and transitions alternate**, so two steps are never directly connected and two transitions are never directly connected.

### SFC Example (svg_diagram)

A fill, heat-and-mix, drain sequence. The double border marks the initial step, the double horizontal bars mark the simultaneous branch, and each action box shows the qualifier and the action.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 570" role="img" font-family="Helvetica, Arial, sans-serif">
<title>SFC: Fill, Heat and Mix, Drain Sequence (svg_diagram)</title>
<rect x="0" y="0" width="760" height="570" fill="#f7f7f7" />
<text x="380" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#222222">SFC: Fill, Heat and Mix, Drain Sequence (svg_diagram)</text>
<g stroke="#222222" stroke-width="2" fill="none">
<line x1="300" y1="90" x2="300" y2="150" />
<line x1="285" y1="120" x2="315" y2="120" />
<line x1="300" y1="186" x2="300" y2="246" />
<line x1="285" y1="216" x2="315" y2="216" />
<line x1="150" y1="246" x2="450" y2="246" />
<line x1="150" y1="250" x2="450" y2="250" />
<line x1="200" y1="250" x2="200" y2="280" />
<line x1="400" y1="250" x2="400" y2="280" />
<line x1="200" y1="316" x2="200" y2="346" />
<line x1="400" y1="316" x2="400" y2="346" />
<line x1="150" y1="346" x2="450" y2="346" />
<line x1="150" y1="350" x2="450" y2="350" />
<line x1="300" y1="350" x2="300" y2="410" />
<line x1="285" y1="380" x2="315" y2="380" />
<line x1="300" y1="446" x2="300" y2="500" />
<line x1="285" y1="476" x2="315" y2="476" />
<path d="M 300 500 L 700 500 L 700 68 L 366 68" />
</g>
<polygon points="354,68 366,62 366,74" fill="#222222" />
<rect x="246" y="46" width="108" height="44" fill="none" stroke="#222222" stroke-width="1.5" />
<rect x="250" y="50" width="100" height="36" fill="#f6efa6" stroke="#222222" stroke-width="1.5" />
<rect x="250" y="150" width="100" height="36" fill="#bfe3b4" stroke="#222222" stroke-width="1.5" />
<rect x="150" y="280" width="100" height="36" fill="#bfe3b4" stroke="#222222" stroke-width="1.5" />
<rect x="350" y="280" width="100" height="36" fill="#bfe3b4" stroke="#222222" stroke-width="1.5" />
<rect x="250" y="410" width="100" height="36" fill="#bfe3b4" stroke="#222222" stroke-width="1.5" />
<g stroke="#222222" stroke-width="1.5" fill="#f8d6a8">
<rect x="370" y="150" width="170" height="36" />
<rect x="10" y="280" width="120" height="36" />
<rect x="470" y="280" width="140" height="36" />
<rect x="370" y="410" width="170" height="36" />
</g>
<g stroke="#222222" stroke-width="1.5">
<line x1="350" y1="168" x2="370" y2="168" />
<line x1="130" y1="298" x2="150" y2="298" />
<line x1="450" y1="298" x2="470" y2="298" />
<line x1="350" y1="428" x2="370" y2="428" />
</g>
<g fill="#222222" font-size="13" text-anchor="middle">
<text x="300" y="73">S0_Init</text>
<text x="300" y="173">S1_Fill</text>
<text x="200" y="303">S2a_Heat</text>
<text x="400" y="303">S2b_Mix</text>
<text x="300" y="433">S3_Drain</text>
<text x="455" y="173">N: FillValve</text>
<text x="70" y="303">N: Heater</text>
<text x="540" y="303">N: Mixer</text>
<text x="455" y="433">N: DrainValve</text>
</g>
<g fill="#222222" font-size="12">
<text x="325" y="124">T1: StartCmd AND TankEmpty</text>
<text x="325" y="220">T2: LevelHigh</text>
<text x="325" y="384">T3: TempOK AND (S2b_Mix.T above 2 s)</text>
<text x="325" y="480">T4: TankEmpty</text>
</g>
<text x="520" y="494" font-size="12" text-anchor="middle" fill="#222222">back to S0_Init</text>
<g fill="#222222" font-size="12" text-anchor="middle">
<text x="380" y="535">Double border = initial step. Double horizontal bars = simultaneous branch (parallel split and join).</text>
<text x="380" y="553">N = non-stored qualifier: the action runs while its step is active.</text>
</g>
</svg>

### Evolution Rules

SFC execution follows GRAFCET-style evolution rules:

1. **Initial situation**: at start-up, only the initial step(s) are active.
2. **Enabling**: a transition is **enabled** when **all** its immediately preceding steps are active.
3. **Clearing (firing)**: an enabled transition whose condition is TRUE is **cleared**. Clearing deactivates all preceding steps and activates all following steps.
4. **Simultaneous clearing**: all transitions that are cleared at the same evaluation fire together.
5. **Conflicts**: if a step would be deactivated by one transition and activated by another at the same time, activation takes priority and the step remains active. When several alternative transitions leave the same step, the tool defines how conflicts are resolved (typically a priority order or a requirement that conditions be mutually exclusive).

```mermaid
flowchart TD
    A["Start of SFC evaluation in this scan"] --> B["Update step flags .X and step elapsed times .T"]
    B --> C["Find enabled transitions: all preceding steps are active"]
    C --> D["Evaluate transition conditions against the current inputs"]
    D --> E["Fire cleared transitions together: deactivate preceding steps, activate following steps"]
    E --> F["Evaluate action qualifiers for active steps and for steps that just became inactive"]
    F --> G["Execute the qualified actions"]
    G --> H["Continue with the rest of the program scan"]
```

How many transitions may fire in a single evaluation is implementation dependent. A common behavior is that a step passes control at most once per evaluation, so a chain of $n$ consecutive steps whose transitions are already TRUE takes about $n$ evaluations:

$$T_{seq,min} \approx n \cdot T_{scan}$$

For fast sequences this lower bound belongs in the timing budget, and it is a reason to give SFC logic a periodic task of suitable rate.

### Step Flags

The standard defines two implicit variables for every step named `S`:

| Flag | Meaning |
| --- | --- |
| `S.X` | `BOOL`, TRUE while step `S` is active |
| `S.T` | `TIME`, the time elapsed since the step was activated |

They allow transitions and other logic to refer to step state without extra variables, for example a timeout transition `S1_Fill.T >= T#120s`, or an interlock `NOT S3_Drain.X`.

### Action Qualifiers

| Qualifier | Name | Behavior |
| --- | --- | --- |
| `N` | Non-stored | Action is active while the step is active |
| `S` | Set (stored) | Action becomes active when the step activates and stays active until a reset |
| `R` | Reset | Deactivates a stored action; takes priority |
| `L` | Time-limited | Active for a specified duration after step activation, at most as long as the step is active |
| `D` | Time-delayed | Becomes active a specified duration after step activation, if the step is still active, and ends with the step |
| `P` | Pulse | Active for one evaluation when the step activates |
| `SD` | Stored and time-delayed | Becomes active after a delay and then stays stored until reset |
| `DS` | Delayed and stored | Starts after a delay (only if the step is still active) and stays stored |
| `SL` | Stored and time-limited | Becomes active at step activation and ends after a duration, even if the step is still active |
| `P1` / `P0` | Pulse on rising or falling edge of step activity | One-evaluation pulse at activation or at deactivation (third edition) |

For a step active from $t_0$ to $t_1$, with a 3 s duration for `L` and `D`:

```plaintext
Step active :  ______######################_______
                     t0                    t1
N action    :  ______######################_______
S action    :  ______##############################... (until an R action resets it)
L (3 s)     :  ______######_______________________
D (3 s)     :  _____________#################_____   (starts at t0 + 3 s, ends at t1)
P action    :  ______#_____________________________   (one evaluation at t0)
```

Qualifier semantics for stored and delayed combinations differ in detail between vendors, so confirm them in the platform documentation before relying on them.

**Action semantics warning.** An action body written as code (for example `FillValve := TRUE;`) is executed while it is qualified, but what happens to the variable when the step ends depends on the action type and platform. Two robust options avoid stuck or surprising outputs:

- Use **Boolean action variables** in action blocks (for example `FillValve` with qualifier `N`), which are driven FALSE automatically when the action is not active.
- Or drive outputs from **step flags in one output section**, such as `FillValve := S1_Fill.X;`.

### Textual SFC (IEC Form)

The standard defines a textual representation. It is shown here for clarity (most tools edit SFC graphically):

```plaintext
INITIAL_STEP S0_Init: END_STEP

STEP S1_Fill:    FillValve(N);   END_STEP
STEP S2a_Heat:   Heater(N);      END_STEP
STEP S2b_Mix:    Mixer(N);       END_STEP
STEP S3_Drain:   DrainValve(N);  END_STEP

TRANSITION T1 FROM S0_Init TO S1_Fill :=
    StartCmd AND TankEmpty;
END_TRANSITION

TRANSITION T2 FROM S1_Fill TO (S2a_Heat, S2b_Mix) :=
    LevelHigh;
END_TRANSITION

TRANSITION T3 FROM (S2a_Heat, S2b_Mix) TO S3_Drain :=
    TempOK AND (S2b_Mix.T >= T#2s);
END_TRANSITION

TRANSITION T4 FROM S3_Drain TO S0_Init :=
    TankEmpty;
END_TRANSITION
```

Parenthesized lists on `FROM` and `TO` denote simultaneous branches (join and split). `FillValve`, `Heater`, `Mixer`, and `DrainValve` are Boolean variables used directly as action blocks.

### Selection and Parallel Branches

**Alternative branch (selection)**: only one path is taken. The transition conditions at the divergence should be **mutually exclusive**, or the tool's priority rule decides. This models decisions such as pass versus reject after an inspection step.

**Simultaneous branch (parallel)**: all paths activate together and proceed independently. The join continues only when **every** branch has reached its last step, so a parallel branch synchronizes naturally. Parallel branches must not drive the same output with conflicting values, and shared resources need explicit interlocks.

**Fault and recovery paths** are usually modeled as alternative branches to a fault step triggered by a timeout (`S.T` above a limit) or a fault signal.

### Example: SFC Evolution Simulator (Python)

This educational interpreter implements the evolution rules, step elapsed times, and `N`-qualified actions, and runs the fill, heat-and-mix, drain sequence against a simple process model.

```python
DT = 1.0   # seconds per scan

class Transition:
    def __init__(self, name, sources, targets, cond):
        self.name, self.sources, self.targets, self.cond = name, sources, targets, cond

class SFC:
    def __init__(self, steps, initial, transitions, actions, dt):
        self.steps = steps
        self.active = {initial}
        self.t = {s: 0.0 for s in steps}          # the .T flag of each step
        self.transitions = transitions
        self.actions = actions                    # step -> set of N-qualified outputs
        self.dt = dt

    def scan(self, ctx):
        # 1. Step timers: count while active, clear while inactive
        for s in self.steps:
            self.t[s] = self.t[s] + self.dt if s in self.active else 0.0
        # 2. Enabled transitions with TRUE conditions, decided on the pre-scan state
        cleared = [tr for tr in self.transitions
                   if all(s in self.active for s in tr.sources) and tr.cond(ctx, self.t)]
        # 3. Fire simultaneously (list order resolves conflicts on shared source steps)
        consumed = set()
        for tr in cleared:
            if consumed.intersection(tr.sources):
                continue
            consumed.update(tr.sources)
            self.active.difference_update(tr.sources)
            self.active.update(tr.targets)
            for s in tr.targets:
                self.t[s] = 0.0
        # 4. N-qualified actions of the steps that are active after evolution
        outputs = set()
        for s in self.active:
            outputs |= self.actions.get(s, set())
        return outputs

steps = ["S0_Init", "S1_Fill", "S2a_Heat", "S2b_Mix", "S3_Drain"]
actions = {
    "S1_Fill":  {"FillValve"},
    "S2a_Heat": {"Heater"},
    "S2b_Mix":  {"Mixer"},
    "S3_Drain": {"DrainValve"},
}
transitions = [
    Transition("T1", ["S0_Init"], ["S1_Fill"],
               lambda c, t: c["StartCmd"] and c["TankEmpty"]),
    Transition("T2", ["S1_Fill"], ["S2a_Heat", "S2b_Mix"],
               lambda c, t: c["LevelHigh"]),
    Transition("T3", ["S2a_Heat", "S2b_Mix"], ["S3_Drain"],
               lambda c, t: c["TempOK"] and t["S2b_Mix"] >= 2.0),
    Transition("T4", ["S3_Drain"], ["S0_Init"],
               lambda c, t: c["TankEmpty"]),
]

sfc = SFC(steps, "S0_Init", transitions, actions, DT)
level, temp = 0, 20                                  # simple process model

for n in range(12):
    ctx = {"StartCmd": n == 1,
           "TankEmpty": level <= 0,
           "LevelHigh": level >= 3,
           "TempOK": temp >= 50}
    out = sfc.scan(ctx)
    if "FillValve" in out:  level += 1
    if "DrainValve" in out: level -= 1
    if "Heater" in out:     temp += 10
    print(f"scan={n} active={','.join(sorted(sfc.active))} "
          f"outputs={','.join(sorted(out)) or '-'} level={level} temp={temp}")
```

**Output**

```text
scan=0 active=S0_Init outputs=- level=0 temp=20
scan=1 active=S1_Fill outputs=FillValve level=1 temp=20
scan=2 active=S1_Fill outputs=FillValve level=2 temp=20
scan=3 active=S1_Fill outputs=FillValve level=3 temp=20
scan=4 active=S2a_Heat,S2b_Mix outputs=Heater,Mixer level=3 temp=30
scan=5 active=S2a_Heat,S2b_Mix outputs=Heater,Mixer level=3 temp=40
scan=6 active=S2a_Heat,S2b_Mix outputs=Heater,Mixer level=3 temp=50
scan=7 active=S3_Drain outputs=DrainValve level=2 temp=50
scan=8 active=S3_Drain outputs=DrainValve level=1 temp=50
scan=9 active=S3_Drain outputs=DrainValve level=0 temp=50
scan=10 active=S0_Init outputs=- level=0 temp=50
scan=11 active=S0_Init outputs=- level=0 temp=50
```

The trace shows the parallel split at scan 4 (both branch steps activate together), the join at scan 7 (it waits until the temperature condition and the mix-step timer are both satisfied), and the return to the initial step at scan 10.

### SFC Emulation in Structured Text

When a platform lacks SFC support, or when SFC logic must be unit-tested as plain code, the same semantics can be written in Structured Text using one Boolean flag per step. The key is to compute **all transitions first** from the pre-scan state, then apply them together:

```iecst
FUNCTION_BLOCK FB_FillHeatDrain
VAR_INPUT
    StartCmd, TankEmpty, LevelHigh, TempOK : BOOL;
END_VAR
VAR_OUTPUT
    FillValve, Heater, Mixer, DrainValve : BOOL;
END_VAR
VAR
    S0_Init  : BOOL := TRUE;               // initial step
    S1_Fill, S2a_Heat, S2b_Mix, S3_Drain : BOOL;
    T1, T2, T3, T4 : BOOL;
    MixStepTmr : TON;                      // provides S2b_Mix.T as MixStepTmr.ET
END_VAR

// Step elapsed time for S2b_Mix
MixStepTmr(IN := S2b_Mix, PT := T#1H);

// Phase 1: evaluate all transitions on the current step states
T1 := S0_Init AND StartCmd AND TankEmpty;
T2 := S1_Fill AND LevelHigh;
T3 := S2a_Heat AND S2b_Mix AND TempOK AND (MixStepTmr.ET >= T#2S);
T4 := S3_Drain AND TankEmpty;

// Phase 2: apply all cleared transitions together (deactivate sources, activate targets)
IF T1 THEN S0_Init := FALSE;  S1_Fill := TRUE; END_IF;
IF T2 THEN S1_Fill := FALSE;  S2a_Heat := TRUE;  S2b_Mix := TRUE; END_IF;
IF T3 THEN S2a_Heat := FALSE; S2b_Mix := FALSE;  S3_Drain := TRUE; END_IF;
IF T4 THEN S3_Drain := FALSE; S0_Init := TRUE; END_IF;

// Phase 3: outputs derived from step flags in exactly one place
FillValve  := S1_Fill;
Heater     := S2a_Heat;
Mixer      := S2b_Mix;
DrainValve := S3_Drain;
END_FUNCTION_BLOCK
```

Design points: step flags are one-hot (exactly one initial step active), transitions are side-effect free, outputs are written once, and the parallel join is simply an AND of the branch step flags. Add a **supervision check** that detects an illegal step combination (no step active, or conflicting steps) and forces a recovery.

### Aborting, Holding, Resetting, and Fault Handling

Real sequences need more than a happy path.

| Concern | Typical approach |
| --- | --- |
| **Initialization and reset** | Return to the initial step and deactivate all other steps; platform flags or functions exist for this (for example CODESYS offers implicit SFC flags such as `SFCInit`, `SFCReset`, and `SFCPause`; Siemens S7-GRAPH uses its own block controls) |
| **Abort / emergency recovery** | Alternative transitions from every step (or a global abort condition) to a safe or recovery step; reset stored (`S`) actions with `R` on exit |
| **Hold / pause** | Freeze transition evaluation using a platform pause flag, or add a hold condition to every transition |
| **Step supervision** | A timeout alternative transition using `S.T` that leads to a fault step, plus a supervision condition per step on platforms that support it |
| **Interlocks** | Conditions that block step activation or require a fault if violated, defined at step or action level |
| **Manual/automatic modes** | Keep manual operation in separate logic with explicit mode logic, and ensure the transition between modes leaves outputs in a defined state |
| **Restart after power loss** | Decide per step whether it is retentive; usually restart in a defined safe step instead of resuming |

Stored actions (`S`, `SD`, `DS`, `SL`) must have a corresponding reset on every exit path, including abort and fault paths.

### SFC Design Patterns

1. **One SFC per equipment module or unit**, each with a clear interface of commands (start, abort, hold, reset) and status (idle, running, done, faulted).
2. **Hierarchy through commands**: a master sequence commands equipment sequences and waits on their `Done` and `Fault` status signals instead of reaching into their internals. Many tools also allow an action body to be an SFC, which enables nested sequences.
3. **Step granularity**: one step per distinguishable, observable state of the process. Avoid steps that only exist to delay one scan, and avoid steps that contain several unrelated activities.
4. **Pure transitions**: transition conditions read inputs, step flags, and timers, and never perform assignments.
5. **Explicit wait steps**: when the process waits for a condition, represent it as a step with a timeout transition to a fault step.
6. **State model alignment**: align sequence states with a recognized machine state model (for example PackML states: idle, starting, execute, holding, aborting) for consistent operator interfaces.
7. **Separate outputs from sequencing**: use Boolean action blocks or an output section driven by step flags, so each output has one writer.

### Combining FBD and SFC

```mermaid
flowchart TD
    subgraph Seq["Sequence layer (SFC)"]
        S["Master sequence: steps, transitions, timeouts"]
    end
    subgraph Eq["Equipment layer (FBD / ST function blocks)"]
        P["FB_Pump"]
        V["FB_Valve"]
        L["FB_PID level loop"]
        A["FB_AnalogInput conditioning"]
    end
    subgraph IO["I/O mapping layer"]
        I["Inputs to named variables"]
        O["Named variables to outputs"]
    end
    S -->|"commands, setpoints"| P
    S -->|"commands"| V
    S -->|"enable, setpoint"| L
    P -->|"status, faults"| S
    V -->|"status, faults"| S
    L -->|"process value, saturation"| S
    A -->|"scaled signals"| L
    I --> A
    I --> P
    I --> V
    L --> O
    P --> O
    V --> O
```

A common arrangement: the SFC owns the sequence and the high-level commands, FBD networks or function blocks implement continuous control and equipment logic, and Structured Text handles calculations and data. Transitions typically test equipment **status** (`Done`, `AtSetpoint`, `Fault`) rather than raw field signals, which decouples the sequence from device details.

### Comparison with Other Languages

| Aspect | FBD | SFC | Ladder Diagram | Structured Text |
| --- | --- | --- | --- | --- |
| Primary view | Signal flow | State and transition flow | Boolean rungs | Statements |
| Strength | Analog and loop signal chains | Sequences, batch, startup and shutdown | Interlocks, discrete logic | Algorithms, data, state machines |
| Online monitoring | Live values on wires | Active steps highlighted | Power flow highlighted | Values in watch windows |
| Weakness | Execution order subtleties, large diagrams | Branch-heavy charts get hard to read | Math and data handling | Less visual for non-programmers |
| Typical size per unit | One screen per network | One chart per sequence | Short rungs | Short POUs |

### Testing Strategy

**FBD**

- Unit-test reusable blocks with scan-by-scan scenarios (inputs, expected outputs, internal state).
- Test boundary values of limits, scaling, and filters, and verify behavior with unconnected or invalid inputs.
- Verify timing assumptions by running the network in a task whose period equals the configured sample time.

**SFC**

| Test | Purpose |
| --- | --- |
| Every step reached | Verifies that each step is reachable |
| Every transition fired | Verifies each condition can become TRUE and routes correctly |
| Parallel join waits | The join must wait for the slowest branch |
| Alternative branch exclusivity | Only one path is taken for each combination of conditions |
| Timeout paths | Each supervised step moves to a fault step when its time limit passes |
| Abort and reset from every step | Outputs and stored actions reach a defined safe state |
| Restart behavior | Power cycle in each step leads to the documented recovery |
| Qualifier checks | `L`, `D`, `P`, `S`, `R` behave as specified, including stored-action resets |

Use simulation to step the sequence deterministically, and track **step and transition coverage** as a test metric.

### Vendor Implementations

| Platform (typical) | FBD | SFC |
| --- | --- | --- |
| CODESYS-based, Beckhoff TwinCAT 3 | FBD plus the free-placement CFC editor | Full IEC SFC with implicit control flags |
| Siemens TIA Portal | FBD networks in blocks | S7-GRAPH (a sequencer language with per-step interlock and supervision conditions, structured differently from the IEC SFC) |
| Rockwell Studio 5000 (Logix) | FBD routines made of sheets, with explicit options for loop resolution and data latching | SFC routines with vendor-specific execution and reset options |
| Other vendors | Usually FBD in IEC-conformant form | Varies; some provide only a sequencer-style language |

This is a general summary. Details differ across product families and versions, so confirm editor behavior, execution order rules, loop handling, qualifier semantics, and reset mechanics in current vendor documentation before relying on them.

### Common SFC Pitfalls

- **Side effects in transitions**, which make evaluation order and testing unreliable.
- **Stored actions never reset** on abort or fault exits, leaving outputs on.
- **Parallel branches** driving the same output or competing for a shared resource without interlocks.
- **Overlapping alternative conditions** that rely on an undocumented priority.
- **No supervision**: a step waits forever for a sensor that failed.
- **Assuming several transitions fire in one scan** when the platform advances one step per evaluation.
- **No defined restart state** after power loss or a mode change.
- **Action semantics assumed instead of verified**, especially final-scan and deactivation behavior of code actions.
- **Huge flat charts** mixing the sequence, mode handling, and fault handling in one diagram.
- **Direct hardware addresses inside actions** instead of a mapping layer.

### Design Checklist

1. Choose FBD for dataflow and loops, SFC for sequences, and Structured Text for calculation and data.
2. Define each equipment module's interface of commands and status before drawing the sequence.
3. Keep FBD networks small, left-to-right, with explicit execution order and explicit feedback variables.
4. Wire every FBD pin deliberately and match configured sample times to the task period.
5. Model each SFC step as an observable process state, with pure transitions and a timeout on every waiting step.
6. Make outputs single-writer by using Boolean action blocks or step-flag output sections.
7. Reset every stored action on all exit paths, including abort and fault.
8. Define initialization, reset, hold, abort, and restart behavior for every sequence.
9. Estimate sequence timing from scan or task period, including the one-transition-per-scan case.
10. Test blocks and sequences with scripted scenarios, fault injection, and coverage tracking.

**Conclusion**

Function Block Diagram and Sequential Function Chart give automation engineers two visual ways of structuring logic that match how processes are actually thought about: signals flowing through processing elements, and a process moving through states. FBD excels at analog chains, control loops, and reusable signal-processing blocks, provided execution order and feedback are handled explicitly. SFC excels at sequencing, with steps, transitions, branches, and qualified actions that make a machine's behavior readable and monitorable online, provided transitions are pure, outputs have a single writer, stored actions are reset on every exit, and supervision and recovery paths are designed in. Combining them in a layered structure (sequence on top, equipment function blocks beneath, an I/O mapping layer at the bottom) yields control software that is modular, testable, and maintainable across vendors, with vendor-specific semantics checked against the platform documentation.

**Related Topics**

- PLCopen coding guidelines for graphical languages
- GRAFCET (IEC 60848) and its relationship to SFC
- PackML state model and machine sequencing frameworks
- ISA-88 batch control: procedural, equipment, and recipe models
- Continuous Function Chart (CFC) and vendor graphical extensions
- Reusable equipment modules (motor, valve, analog input) as function blocks
- PID control block implementation and tuning in PLCs
- Siemens S7-GRAPH and vendor-specific sequencer languages
- Simulation, virtual commissioning, and automated testing of sequences
- Alarm, interlock, and permissive design for sequential processes