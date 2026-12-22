## Instance Data and Reentrancy


### Introduction

Modular PLC programs depend on reusing the same logic many times without the copies interfering with one another. Two related concepts make this possible:

- **Instance data** is the private memory that belongs to one specific use (instance) of a reusable logic unit, such as a Function Block (FB), Add-On Instruction (AOI), or Derived Function Block (DFB). It holds internal variables, outputs, timers, counters, edge-detection memory, and state-machine steps.
- **Reentrancy** is the property that a unit of code can be safely entered again, whether by a second caller, a second task, or an interrupting task, without corrupting the data of an earlier or concurrent execution.

A **Function Block** is an IEC 61131-3 Program Organization Unit (POU) that combines an algorithm with its own persistent data and is used through declared instances. A **Function** is a POU with no persistent internal state, which returns a result computed from its inputs. A **scan cycle** is the repeated sequence of reading inputs, executing logic, and writing outputs. These definitions are the basis for everything below.

This topic covers how instance data is organized, how each vendor stores it, what makes code reentrant, the hazards of shared memory, preemption and multitasking, initialization and retention, and design patterns.

### Instance Data Fundamentals

#### Type Versus Instance

A reusable unit is defined **once as a type**. Each use **declares an instance**, which is a variable of that type with its own copy of the data.

```pascal
FUNCTION_BLOCK FB_Counter
VAR_INPUT
    countUp : BOOL;
    reset   : BOOL;
END_VAR
VAR_OUTPUT
    value   : DINT;
END_VAR
VAR
    edge    : R_TRIG;      (* instance data: edge memory *)
END_VAR

edge(CLK := countUp);
IF reset THEN
    value := 0;
ELSIF edge.Q THEN
    value := value + 1;
END_IF;
END_FUNCTION_BLOCK
```

```pascal
VAR
    cntParts  : FB_Counter;    (* instance 1: own value and edge memory *)
    cntRejects: FB_Counter;    (* instance 2: own value and edge memory *)
END_VAR

cntParts(countUp := sensorPart, reset := resetBtn);
cntRejects(countUp := sensorReject, reset := resetBtn);
```

`cntParts.value` and `cntRejects.value` are independent, because each instance owns a separate memory block holding `value` and `edge`.

#### What Belongs in Instance Data

| Category | Example | Why it must persist |
| --- | --- | --- |
| Output variables | `value`, `running`, `fault` | Callers read them after the call |
| Static local variables | `runLatch`, `Step` | State survives between scans |
| Nested FB instances | `TON`, `R_TRIG`, `CTU` | Elapsed time, edge history, and counts must persist |
| Internal flags | `firstScanDone`, `prevValue` | Detect changes and one-time events |
| Inputs (for FBs) | `cmdStart` | An FB input that is not rewritten on a call keeps its previous value |

#### What Does Not Belong in Instance Data

- **Temporary variables** (`VAR_TEMP`, Siemens `Temp`) exist only during one execution. They are not part of the instance and are not initialized automatically on some platforms.
- **Function locals** are temporary by definition.
- **Global shared data** is not owned by any instance. It is accessible to many units and creates coupling.

#### Memory Layout

```mermaid
flowchart TD
    TYPE["FB_Motor type: code and interface defined once"] --> I1["Instance mtrFeed: own data block"]
    TYPE --> I2["Instance mtrBelt: own data block"]
    TYPE --> I3["Instance mtrBank[3]: own data block"]
    I1 --> D1["runLatch, fault, tonFeedback, rtStart"]
    I2 --> D2["runLatch, fault, tonFeedback, rtStart"]
    I3 --> D3["runLatch, fault, tonFeedback, rtStart"]
    CODE["Shared executable code"] -.-> I1
    CODE -.-> I2
    CODE -.-> I3
```

In the typical model, **code is shared** and **data is per instance**. The controller runs the same compiled algorithm against whichever instance memory is selected for the call. The exact memory mapping (contiguous block, separate data block, heap, or tag structure) is platform-specific.

### Instance Data Across Platforms

| Platform | Reusable stateful unit | Where instance data lives | How an instance is created |
| --- | --- | --- | --- |
| CODESYS / TwinCAT 3 | `FUNCTION_BLOCK` | Allocated as a variable in the declaring POU or in global memory | Declare `inst : FB_Name;` |
| Siemens TIA Portal | Function Block (FB) | **Instance data block (DB)**, or **multi-instance** inside the parent's `Static` section, or **parameter instance** | Create an instance DB, or declare a `Static` variable of the FB type |
| Rockwell Studio 5000 | Add-On Instruction (AOI) | Tag of the AOI data type (structure holding parameters and local tags) | Create a tag whose data type is the AOI |
| Schneider Control Expert | Derived Function Block (DFB) | Variable of the DFB type | Declare a DFB instance variable |
| Mitsubishi GX Works3 | Function Block (FB) | Instance variable (label) of the FB type | Declare a label of the FB type |
| Omron Sysmac Studio | Function Block (FB) | Instance variable | Declare an FB-typed variable |

**Key Points**

- Behavior and terminology vary by vendor and version. Confirm instance-memory details in the target platform's manual.
- Siemens offers three instance styles, covered in the next section.
- Rockwell AOIs expose **Input**, **Output**, **InOut**, and **Local** parameters, and the instance tag holds all of them.

#### Siemens Instance Styles

| Style | Storage | Characteristics |
| --- | --- | --- |
| **Single instance (instance DB)** | A dedicated DB per FB instance | Simple, visible as a DB, one DB per call, so many DBs for many instances |
| **Multi-instance** | The instance lives inside the calling FB's own instance DB (in `Static`) | One DB for a whole parent; reduces DB count; callee data is nested |
| **Parameter instance** | Instance supplied as an `InOut` parameter | The caller decides where the instance memory lives, so one calling block can serve instances stored elsewhere |

```pascal
FUNCTION_BLOCK "FB_Line"
VAR_INPUT
    start : Bool;
END_VAR
VAR
    mtrA : "FB_Motor";      (* multi-instance: stored in FB_Line's instance DB *)
    mtrB : "FB_Motor";      (* multi-instance: a separate copy of FB_Motor data *)
END_VAR
BEGIN
    #mtrA(cmdStart := #start);
    #mtrB(cmdStart := #start);
END_FUNCTION_BLOCK
```

The parameter-instance style is **well suited to reentrant, generic handling** of arbitrary devices, because the calling block does not hard-code where the data resides.

#### Rockwell AOI Instance Data

An AOI instance is a tag of the AOI's data type. It stores:

| Parameter type | Direction | Notes |
| --- | --- | --- |
| Input | Into the AOI | Copied or referenced per scan. Behavior depends on the data type and version |
| Output | Out of the AOI | Written by the AOI logic |
| InOut | By reference | Caller's tag is used directly, with no copy |
| Local | Private | Persists in the instance between executions |

```text
Tag declarations:
  Motor_M1   : AOI_Motor     (* instance 1 *)
  Motor_M2   : AOI_Motor     (* instance 2 *)

Rung:
  AOI_Motor( Motor_M1, M1_Start, M1_Stop, M1_Fbk, M1_RunCmd )
  AOI_Motor( Motor_M2, M2_Start, M2_Stop, M2_Fbk, M2_RunCmd )
```

`Motor_M1.Local_Timer` and `Motor_M2.Local_Timer` are separate memory, so timers in different instances never interfere.

### Reentrancy

#### Definition and Conditions

A routine is **reentrant** if it can be executed more than once at the same time (or be interrupted and entered again) without the executions affecting each other. In general, a routine is reentrant when:

1. It **does not rely on static shared data** that it modifies, or any such data is protected.
2. Its **working data is held per call** (on a stack or in per-instance memory).
3. It does not call non-reentrant code in a way that exposes shared state.

#### Reentrancy in IEC 61131-3 Terms

| Unit | Reentrancy outlook |
| --- | --- |
| **Function** (pure) | Naturally reentrant: no persistent state, locals are temporary. Safe from multiple tasks if it touches only its own inputs and outputs |
| **Function Block, one instance per caller** | Reentrant **across instances**: each instance has separate data. Safe provided each instance is called from only one task |
| **Function Block, one instance shared by several callers or tasks** | **Not reentrant**: two executions modify one data block, so outputs and state mix |
| **Program** | One instance per configuration entry, so not reentrant across tasks. Instances can be created per task if the platform allows |
| **Subroutine using shared tags** | Not reentrant if two callers or tasks use it at the same time, because the data is shared |

**Key Points**

- A function that reads or writes **global variables** loses its reentrancy guarantee. The IEC standard restricts functions to read-only constants for global access, but several platforms (for example Siemens FCs) allow more, so check the target.
- Reentrancy is about **data ownership**, not about the code itself. The same code is reentrant or not depending on whether callers share the data it works on.

#### The One-Instance-Per-Caller Rule

```pascal
(* UNSAFE: one instance called from two places in the same scan *)
mtr(cmdStart := iStartA, feedbackRun := iFbA);   (* call 1 *)
...
mtr(cmdStart := iStartB, feedbackRun := iFbB);   (* call 2 overwrites call 1's state *)
```

```pascal
(* SAFE: one instance per device *)
mtrA(cmdStart := iStartA, feedbackRun := iFbA);
mtrB(cmdStart := iStartB, feedbackRun := iFbB);
```

In the unsafe form, the second call changes the instance's inputs, edge memory, and timers, so the first call's history is lost. The timer sees alternating inputs and the edge detector sees spurious transitions.

#### Stack Versus Static Memory

| Memory | Lifetime | Reentrancy effect |
| --- | --- | --- |
| **Stack / temporary** (`VAR_TEMP`, function locals) | One execution | Each execution has its own copy: reentrant |
| **Instance (static)** | Life of the instance | Per instance: reentrant across instances, not within one instance |
| **Global / program-scope** | Controller or program lifetime | Shared by all: not reentrant if written by several executions |

Some small controllers allocate "local" variables **statically** at fixed addresses rather than on a stack. In that case a routine is not reentrant even if its variables are declared local. [Inference] This depends on the controller's compiler and memory model, so check the manual.

### Multitasking, Preemption, and Race Conditions

#### Why Reentrancy Matters More With Multiple Tasks

When a high-priority task **preempts** a lower-priority task, the low-priority task is suspended partway through its code. If the high-priority task then calls the same routine or instance, the two executions interleave. If the high-priority task modifies data that the suspended task was using, the resumed execution sees changed data.

```mermaid
sequenceDiagram
    participant Slow as Slow task (low priority)
    participant Fast as Fast task (high priority)
    participant D as Shared instance data
    Slow->>D: Read step = 10
    Note over Slow: Preempted midway
    Fast->>D: Read step = 10
    Fast->>D: Write step = 20
    Note over Fast: Fast task completes
    Slow->>D: Resumes, writes step = 11 (based on stale 10)
    Note over D: Result is wrong: update was lost
```

This is a **race condition** (a lost update). The outcome depends on timing and is hard to reproduce.

#### Typical Hazards

| Hazard | Description | Example |
| --- | --- | --- |
| **Lost update** | Two executions read, modify, and write the same value | Counter incremented from two tasks |
| **Torn read/write** | Multi-word data is read while partly updated | A 32-bit or 64-bit value, or a structure, updated across several instructions |
| **Inconsistent snapshot** | Related values are read at different times | Position and velocity from different scans |
| **Shared timer corruption** | Two tasks drive one timer | Elapsed time resets unexpectedly |
| **Output contention** | Two tasks write one output | Last writer wins, unpredictably |

Whether a read or write of a given size is **atomic** (indivisible) depends on the CPU word size, data type, and runtime. [Inference] Single-word BOOL, INT, and DINT accesses are commonly atomic on typical controllers, while structures, arrays, strings, and 64-bit types usually are not. Verify on the target.

#### Mitigation Strategies

| Strategy | How it works | Trade-off |
| --- | --- | --- |
| **Single owner per data item** | Only one task writes a given variable | Requires design discipline; cheapest and most robust |
| **One instance per task** | Separate FB instances for each task | More memory; fully isolates state |
| **Buffered hand-off (producer/consumer)** | Producer fills a buffer, then sets a "ready" flag; consumer copies the buffer, then clears it | Needs a protocol; avoids torn data |
| **Double buffering** | Two copies swapped by a flag or index | Memory cost; consistent snapshot |
| **Sequence counter (seqlock style)** | Writer increments a counter before and after writing; reader retries if the counter changed or was odd | Slightly complex; no blocking |
| **Semaphores / mutexes / critical sections** | Platform or library primitives that serialize access | Can add jitter or priority inversion; availability varies |
| **Copy to local, then compute** | Take one snapshot into local variables at the start of a task | Cheap; consistency only as good as the snapshot |
| **Disable interrupts briefly** | Platform instruction that prevents preemption around a short block | Increases latency; use only for very short sections |

```pascal
(* Buffered hand-off: producer in the fast task, consumer in the slow task *)

(* Producer (fast task) *)
IF NOT bufReady THEN
    buf.Pos      := currentPos;       (* fill the whole structure first *)
    buf.Velocity := currentVel;
    buf.Stamp    := buf.Stamp + 1;
    bufReady     := TRUE;             (* publish last *)
END_IF;

(* Consumer (slow task) *)
IF bufReady THEN
    local := buf;                     (* copy out the whole structure *)
    bufReady := FALSE;                (* release the buffer *)
    (* use 'local' from here on *)
END_IF;
```

The ready flag is written **last** by the producer and cleared **only** by the consumer. The structure copy itself may not be atomic on every platform, but because the producer does not touch the buffer while `bufReady` is TRUE, the consumer's copy is consistent. [Inference] This relies on the flag write being observed after the data writes, which is expected on a single-core sequential runtime but should be confirmed on multi-core controllers.

#### Sequence Counter Pattern

```pascal
(* Writer *)
seq := seq + 1;           (* odd: update in progress *)
shared.A := newA;
shared.B := newB;
seq := seq + 1;           (* even: update complete *)

(* Reader *)
REPEAT
    s1 := seq;
    snap := shared;
    s2 := seq;
UNTIL (s1 = s2) AND ((s1 MOD 2) = 0) END_REPEAT;
```

The retry loop must be bounded in practice (add a maximum attempt count) so that scan time stays predictable.

### Shared Instances and Intentional Sharing

Sometimes several callers must use **one** instance, for example a single communication channel, a single shared resource, or a single message queue. In that case, treat the instance as a **protected resource**:

- Use a **request/grant arbiter** that allows exactly one client at a time.
- Give each client its own **request and result interface** and let the arbiter copy data into the single instance.
- Never let two tasks call the shared instance directly.

```pascal
(* Simple arbiter: one shared instance, three clients, round-robin grant *)
FUNCTION_BLOCK FB_Arbiter3
VAR_INPUT
    req    : ARRAY[1..3] OF BOOL;
    busy   : BOOL;                   (* shared resource busy *)
END_VAR
VAR_OUTPUT
    grant  : ARRAY[1..3] OF BOOL;
END_VAR
VAR
    last   : INT := 3;
    i      : INT;
    n      : INT;
    cand   : INT;
    found  : BOOL;
END_VAR

FOR i := 1 TO 3 DO grant[i] := FALSE; END_FOR;

IF NOT busy THEN
    found := FALSE;
    FOR n := 1 TO 3 DO
        cand := ((last - 1 + n) MOD 3) + 1;
        IF req[cand] AND NOT found THEN
            grant[cand] := TRUE;
            last  := cand;
            found := TRUE;
        END_IF;
    END_FOR;
END_IF;
END_FUNCTION_BLOCK
```

The round-robin start point rotates with `last`, so no client is starved.

### Initialization, Retention, and Lifecycle

#### Initialization

Instance data starts from **declared initial values**, or from type defaults (0 or FALSE) when none is given.

```pascal
FUNCTION_BLOCK FB_Heater
VAR_INPUT
    setpoint : REAL := 60.0;     (* initial value applied at instance creation *)
END_VAR
VAR
    state    : INT  := 0;
    lockout  : TIME := T#10s;
END_VAR
```

| Event | Typical effect on instance data |
| --- | --- |
| **Cold start / download** | Instances reset to initial values |
| **Warm start** | Non-retained data resets; `RETAIN` and `PERSISTENT` data keeps its value |
| **Power loss** | Retained data survives if battery or non-volatile memory is available |
| **Online change** | Platform-dependent: data may be preserved, re-initialized, or relocated |

The precise behavior of each event differs by controller. Consult the manual for the cold, warm, and hot restart semantics of the target.

#### Retaining Instance Data

```pascal
VAR RETAIN
    totalRuntime : TIME;            (* kept across power cycles *)
END_VAR
```

When an entire FB instance is declared `RETAIN`, all its members are retained, including nested timers and counters. This is sometimes not desired, because a retained timer or step variable can resume in an unexpected state after a restart. Design restart behavior deliberately: retain accumulating values (runtime, totals) but reinitialize sequence steps and command latches unless a controlled resume is required.

#### Changing an FB Interface

Adding, removing, or reordering variables in an FB changes the layout of every instance. Effects depend on the platform:

- Instance data may be **re-initialized** after a download or online change.
- Data in an **instance DB** may need regenerating (Siemens regenerates the instance DB when the FB interface changes).
- Retained values may be lost for the changed instances.

Plan interface changes, back up retained data, and test the change procedure before applying it to a running plant.

#### Reset and Re-Initialization Methods

For an instance that must return to a known state at runtime, provide an explicit reset input or a dedicated method:

```pascal
FUNCTION_BLOCK FB_Sequencer
VAR_INPUT
    reset : BOOL;
END_VAR
VAR
    step : INT := 0;
    tmr  : TON;
END_VAR

IF reset THEN
    step := 0;
    tmr(IN := FALSE, PT := T#0s);    (* drop the timer *)
    RETURN;
END_IF;

(* normal sequence logic *)
END_FUNCTION_BLOCK
```

Resetting an instance explicitly avoids relying on a restart to clear its state.

### Instance Data and Parameter Passing

| Parameter kind | Copy or reference | Effect on instance data |
| --- | --- | --- |
| `VAR_INPUT` | Copy (value) | Value is stored in or read into the instance; later changes to the caller's variable do not reach the instance until the next call |
| `VAR_OUTPUT` | Copy out | Value is stored in the instance and read by the caller |
| `VAR_IN_OUT` | Reference | Instance works on the caller's variable directly; the data is **not** part of the instance |
| Instance passed as `VAR_IN_OUT` | Reference | Callee operates on the caller's instance data; this is the pattern for **generic handlers** |

```pascal
(* Generic handler: operates on any FB_Motor instance supplied by the caller *)
FUNCTION_BLOCK FB_MotorSupervisor
VAR_IN_OUT
    mtr : FB_Motor;                 (* reference to the caller's instance *)
END_VAR
VAR_OUTPUT
    needsService : BOOL;
END_VAR

needsService := mtr.fault OR (mtr.runHours > 8000);
END_FUNCTION_BLOCK
```

The supervisor owns no motor data. It reads the instance it was given, so one supervisor instance (or several) can inspect many motors. Pass-by-reference of instances is supported in the IEC standard for `VAR_IN_OUT`, while passing instances by `VAR_INPUT` varies by platform and edition.

**Key Points**

- An FB input that the caller omits keeps its **previous value**, which is instance state. A Function's omitted input takes its default.
- Passing a **large structure** or **array** as `VAR_IN_OUT` avoids copying and keeps one authoritative copy.
- A reference parameter that points to a variable the caller also modifies elsewhere in the same scan reintroduces shared-data hazards.

### Arrays of Instances and Indexed Access

Repeated equipment is commonly handled with an **array of instances**.

```pascal
VAR
    valves : ARRAY[1..8] OF FB_Valve;     (* eight independent instances *)
    i      : INT;
END_VAR

FOR i := 1 TO 8 DO
    valves[i](cmdOpen := openReq[i],
              feedbackOpen := fbOpen[i],
              feedbackClosed := fbClosed[i]);
    valveFault[i] := valves[i].fault;
END_FOR;
```

Each element has its own state. The same call statement executes eight times against eight memory blocks, which is reentrant use of one algorithm.

| Concern | Guidance |
| --- | --- |
| **Call every scan** | Each element must be called every scan for its timers and edges to be valid |
| **Index range** | Validate indices; an out-of-range index may fault or corrupt neighbouring memory depending on the platform |
| **Scan time** | Loop cost scales with the element count, so budget it |
| **Configuration data** | Keep per-instance settings (limits, times) in a parallel structure or in each instance's inputs |

Some platforms do not support arrays of FB instances or AOIs in every language. Check the manual.

### Instance Data in Rockwell Add-On Instructions: Further Details

- Every **AOI instance** consumes memory for its parameters and local tags. Large numbers of instances, or AOIs with large local arrays, increase memory use.
- An AOI has special **Prescan** and **EnableInFalse** logic routines. **EnableInFalse** runs when the instruction's rung condition is false, which provides a place to clear or hold instance outputs predictably. **Prescan** runs when the controller moves from program mode to run mode. Availability and exact semantics depend on the controller and software version.
- An AOI cannot be called recursively. This is a documented limit of AOIs, and nested AOI calls are limited by platform rules.
- Because the AOI body reads and writes through its own instance tag, two rungs invoking the **same instance tag** share one memory block and run into the same shared-instance problem described above.

### Worked Example: Two Pumps Sharing One Algorithm

**Example**

A pumping station has two identical pumps. Each pump needs a start permissive, a run-feedback timeout, a fault latch, and a run-hours counter. A single Function Block provides this logic, and one instance is declared per pump.

```pascal
FUNCTION_BLOCK FB_Pump
VAR_INPUT
    cmdRun      : BOOL;
    permissive  : BOOL;
    feedbackRun : BOOL;
    faultReset  : BOOL;
    fbTimeout   : TIME := T#4s;
END_VAR
VAR_OUTPUT
    runCmd   : BOOL;
    fault    : BOOL;
    runSecs  : UDINT;        (* accumulated run seconds *)
END_VAR
VAR
    tonFb    : TON;          (* instance data: feedback timer *)
    tonSec   : TON;          (* instance data: 1 second tick *)
    rtReset  : R_TRIG;       (* instance data: reset edge memory *)
END_VAR

rtReset(CLK := faultReset);
IF rtReset.Q THEN
    fault := FALSE;
END_IF;

runCmd := cmdRun AND permissive AND NOT fault;

(* Feedback supervision *)
tonFb(IN := runCmd AND NOT feedbackRun, PT := fbTimeout);
IF tonFb.Q THEN
    fault  := TRUE;
    runCmd := FALSE;
END_IF;

(* Run-hours accumulation using a free-running one second tick *)
tonSec(IN := runCmd AND feedbackRun AND NOT tonSec.Q, PT := T#1s);
IF tonSec.Q THEN
    runSecs := runSecs + 1;
END_IF;
END_FUNCTION_BLOCK
```

Program using one instance per pump:

```pascal
PROGRAM PRG_PumpStation
VAR
    pumpA : FB_Pump;
    pumpB : FB_Pump;
END_VAR
VAR_EXTERNAL
    iRunA, iFbA, iRunB, iFbB, iReset : BOOL;
    qPumpA, qPumpB                   : BOOL;
END_VAR

pumpA(cmdRun := iRunA, permissive := TRUE, feedbackRun := iFbA,
      faultReset := iReset, fbTimeout := T#4s);
pumpB(cmdRun := iRunB, permissive := TRUE, feedbackRun := iFbB,
      faultReset := iReset, fbTimeout := T#6s);

qPumpA := pumpA.runCmd;
qPumpB := pumpB.runCmd;
END_PROGRAM
```

**Output**

Scenario: Pump A runs normally. Pump B is commanded but its feedback never arrives. The reset input is pulsed later.

| Time (s) | Event | `pumpA.runCmd` | `pumpA.fault` | `pumpB.runCmd` | `pumpB.fault` |
| --- | --- | --- | --- | --- | --- |
| 0.0 | Both idle | FALSE | FALSE | FALSE | FALSE |
| 1.0 | Both commanded; A feedback arrives at 1.3 | TRUE | FALSE | TRUE | FALSE |
| 5.0 | A still running; B feedback absent for 4 s | TRUE | FALSE | TRUE | FALSE |
| 7.0 | B feedback timeout (6 s) expires | TRUE | FALSE | FALSE | TRUE |
| 9.0 | Reset pulse | TRUE | FALSE | FALSE | FALSE |
| 9.0+ | B command still present, feedback still absent; new 6 s timeout begins | TRUE | FALSE | TRUE | FALSE |

Pump B's timeout of 6 s does not affect pump A, which uses 4 s and a separate timer, because `pumpA.tonFb` and `pumpB.tonFb` live in separate instance memory. If a single shared instance had been used for both pumps, each call would overwrite the other's inputs and the timer would never accumulate correctly. After the reset at 9.0 s, pump B restarts its command because the command input is still true and the fault is clear, so its feedback timer begins again. In a real design, a latched start request or an operator acknowledgement would normally prevent such automatic restarts.

For the run-hours accumulation, the total run time in hours follows:

$$H = \frac{runSecs}{3600}$$

For example, $runSecs = 7200$ gives $H = 2.0$ hours.

### Design Guidelines

- **One instance per physical device or logical entity**: never share an instance across unrelated callers.
- **Call every instance every scan**: do not hide a stateful instance inside a conditional branch unless the platform's behavior for skipped calls is understood and intended.
- **Keep instance data private**: expose results through outputs, and avoid writing into another unit's internal variables from outside.
- **Prefer explicit interfaces** (`VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`) over global variables, so that data ownership is visible.
- **Declare instances in the same task context that calls them**. An instance called from two tasks needs protection or a redesign.
- **Treat structured and multi-word data as non-atomic** when crossing task boundaries, and use a hand-off protocol.
- **Define restart behavior explicitly**: decide per variable whether it is retained, reinitialized, or resumed.
- **Provide a reset path** for state machines and latches so the instance can be returned to a known state without a restart.
- **Plan interface changes**: version reusable FBs and document the effect of changes on existing instances and retained data.
- **Use library FBs and AOIs for stateful reuse**, and plain routines for organization, as described by each platform's guidelines.
- **Budget memory**: multiply instance size by instance count, particularly for AOIs and FBs with arrays.
- **Document ownership**: for each shared variable, note which task or routine writes it and which read it.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| One FB instance called from two places | State, timers, and edges are corrupted | One instance per caller or device |
| Calling an instance conditionally | Timers and edge detectors freeze or miss transitions | Call every scan; gate behavior with inputs |
| Assuming omitted FB inputs revert to defaults | Stale inputs persist between calls | Pass every input explicitly each call |
| Sharing an instance between tasks without protection | Lost updates, torn reads | Single owner, buffering, or arbitration |
| Writing global variables from reusable Functions | Hidden coupling; loss of reentrancy | Pass values by parameter and return results |
| Declaring a whole FB instance `RETAIN` without review | Timers and steps resume in unexpected states after restart | Retain only accumulating data; reinitialize sequence state |
| Changing an FB interface on a running system without a plan | Instance data re-initialized or lost | Stage the change, back up retained values, test offline |
| Relying on `VAR_TEMP` or `Temp` values persisting | Values are undefined on the next call | Use static `VAR` for anything that must persist |
| Not initializing temporary variables | Garbage from a previous execution | Initialize before use |
| Using unbounded retry loops in lock-free read patterns | Scan-time overrun or watchdog fault | Bound the retries and handle the failure case |
| Assuming multi-word writes are atomic | Torn data | Use a hand-off flag or a sequence counter |
| Passing an array index out of range | Fault or memory corruption, depending on the platform | Validate indices before use |

### Testing and Verification

- **Isolation tests**: create two instances of one FB, drive them with different inputs on the same scans, and confirm that outputs and internal state do not interact.
- **Scan-sequence tests**: drive inputs through scripted scans and compare outputs to expected values, including start, fault, reset, and restart.
- **Restart tests**: perform cold and warm restarts and confirm which variables are retained or reinitialized as designed.
- **Preemption tests**: for multi-task designs, run with short task periods and heavy load, and check that shared data stays consistent over a long run. A single clean run does not prove absence of a race, so use [Inference] long-duration and stress testing as supporting evidence.
- **Interface-change tests**: after modifying an FB, download to a test controller and verify the state of every instance, including retained values.
- **Code review checklist**: confirm one instance per device, calls every scan, no hidden globals, defined owner for each shared variable, and a documented restart policy.

### Conclusion

Instance data is the private, persistent memory that lets a single Function Block or Add-On Instruction serve many devices, each with its own timers, counters, latches, and states. Reentrancy is the property that makes that reuse safe: code is reentrant when each execution works on data that no other execution modifies. Pure Functions are naturally reentrant, Function Blocks are reentrant across instances, and shared instances or shared global tags are not. The practical rules are to give each device its own instance, call every instance every scan, make data ownership explicit through interfaces, protect or avoid sharing across tasks, and define initialization and retention behavior on purpose. Vendors store and manage instance memory differently (instance DBs, AOI tags, FB variables), and the details of atomicity, restart, and online change vary by controller, so confirm them against the target platform's documentation.

**Related Topics**

- Programs, Functions, and Function Blocks (IEC 61131-3 POU types)
- Subroutines and Routines
- Add-On Instructions and Derived Function Blocks
- Siemens instance data blocks and multi-instance design
- Tasks, priorities, preemption, and interrupt-driven execution
- Variable scope, retention, and persistent data
- Cold, warm, and hot restart behavior
- Atomic access, synchronization, and inter-task communication
- Online change and version management of library blocks
- User-defined data types and arrays of structures
- Object-oriented extensions: methods, inheritance, and interfaces
- Memory budgeting and scan-time analysis