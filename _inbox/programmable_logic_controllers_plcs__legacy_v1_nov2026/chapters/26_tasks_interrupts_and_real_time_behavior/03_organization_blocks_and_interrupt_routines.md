## Organization Blocks and Interrupt Routines


### Overview

An **Organization Block (OB)** is a Siemens SIMATIC program block that serves as the interface between the CPU's operating system and the user program. The operating system calls an OB when a defined condition occurs: the CPU starts up, a cycle begins, a timer elapses, a hardware signal arrives, or a fault is detected. The OB then runs the user logic assigned to that condition. OBs are the Siemens implementation of the generic task, event, and interrupt concepts found in other PLC platforms.

An **interrupt routine** is user code that executes in response to an asynchronous event and temporarily suspends lower-priority code. In the Siemens model, interrupt routines are implemented as event-driven OBs (cyclic interrupt, hardware interrupt, time-delay interrupt, time-of-day interrupt, diagnostic and error interrupts). On other platforms the same function is delivered by event tasks, interrupt tasks, or user-interrupt routines.

This topic covers the OB model, OB categories, priority classes and preemption, the startup and main-cycle OBs, cyclic, time-of-day, time-delay, and hardware interrupts, error and diagnostic OBs, process image partitions, interrupt design rules, data exchange between OBs, equivalents on other platforms, and a commissioning procedure. Specifics (OB numbers, priority defaults, queue depths, and limits) vary by CPU family (S7-300/400, S7-1200, S7-1500), firmware, and TIA Portal version. Verify them against the documentation for the exact CPU.

**Key Points**

- The operating system, not the user program, calls an OB. The user cannot call an event-driven OB directly from other code (OB1 and similar program-cycle OBs are also operating-system-called).
- Each OB has a **priority class** (a number that decides which OB runs when several are pending). A higher-priority OB preempts a lower-priority one.
- The **main cycle OB** (OB1 by default; additional program-cycle OBs can be configured) runs at the lowest priority. All other OBs interrupt it.
- Cyclic interrupt OBs provide periodic execution (similar to periodic tasks). Hardware interrupt OBs provide low-latency reaction to module events (similar to event tasks).
- Interrupt OBs must be short. Their execution time is charged as interference to every lower-priority OB, including the main cycle.
- If an expected OB is not present in the project when its triggering condition occurs, the CPU behaves according to the event class (ignore, or go to STOP). This varies by OB type and CPU family.
- Process image partitions allow a fast cyclic OB to update only the I/O it needs.
- An OB that is not scheduled or not loaded does not run, so configuration (trigger, interval, phase, priority) is as important as the code.

---

### OB Concept and Execution Model

#### Role of the Operating System

The CPU operating system performs the following sequence repeatedly:

1. Detect an event (start of cycle, elapsed interval, module interrupt, error).
2. Look up the OB that is assigned to that event.
3. If that OB's priority is higher than the currently running OB, suspend the current OB at the next permitted preemption point and run the new one.
4. When the OB finishes, resume the interrupted OB (or run the next-highest pending OB).

#### OB Call Hierarchy

```mermaid
flowchart TD
    OS["CPU operating system"] --> SU["Startup OB (OB100)<br/>once at STOP to RUN"]
    OS --> MC["Program cycle OB (OB1)<br/>lowest priority, free-running"]
    OS --> CY["Cyclic interrupt OB (OB30..OB38, OB200+)<br/>fixed interval"]
    OS --> TD["Time-delay interrupt OB (OB20..OB23, OB200+)<br/>one-shot after delay"]
    OS --> TOD["Time-of-day OB (OB10..OB17, OB200+)<br/>scheduled date and time"]
    OS --> HW["Hardware interrupt OB (OB40..OB47, OB200+)<br/>module event"]
    OS --> ER["Diagnostic, error, and fault OBs<br/>(OB82, OB80, OB86, OB121, OB122, others)"]
    MC --> FC["FC and FB calls<br/>user logic"]
    CY --> FC
    HW --> FC
    ER --> FC
```

OB numbers above are representative. S7-1200 and S7-1500 allow many more user OBs numbered 123 and above (commonly 200 and above) for the cyclic, hardware, time-delay, and other classes. Verify supported numbers and counts for the exact CPU.

#### Execution Levels

| Level | Examples | Typical Behavior |
| --- | --- | --- |
| Highest | Hardware faults, rack failure, time-error OBs | Run quickly, typically stop or degrade on faults unless handled |
| High | Hardware interrupt OBs, fast cyclic OBs | Preempt cyclic program and slower interrupts |
| Medium | Slower cyclic interrupts, time-delay OBs, time-of-day OBs | Preempted by higher classes |
| Lowest | Program cycle OB (OB1) | Free-running; runs whenever nothing higher is pending |
| Startup | OB100 and related startup OBs | Run once on STOP to RUN transition, before cyclic execution begins |

#### Start Information (Temporary Variables)

When the operating system calls an OB, it passes **start information** through the OB's interface (the temporary section for classic OBs, or typed input parameters in TIA Portal). The content depends on the OB type. Common elements include:

| Element | Meaning |
| --- | --- |
| Event class and number | What kind of event triggered the call |
| Priority class | Current priority at which the OB runs |
| Interrupt source | Module, channel, or hardware address that caused the event |
| Timestamp or date-time | When the event occurred (resolution varies) |
| Event-specific data | For hardware interrupts, the module's status or edge data; for errors, fault codes |

Use start information instead of assuming which channel fired. A hardware interrupt OB attached to several channels must read the start data to determine which one triggered.

---

### Main Cycle OB (OB1)

The program cycle OB is called continuously. One CPU cycle consists of:

1. Update the process image of inputs (PII) from the physical inputs.
2. Execute OB1 (and any other program-cycle OBs in order).
3. Write the process image of outputs (PIQ) to the physical outputs.
4. Perform housekeeping and communication services.

The **cycle time** is the duration of this loop. The CPU can be configured with:

| Setting | Purpose |
| --- | --- |
| Maximum cycle time | Watchdog. If exceeded, the CPU calls the time-error OB (OB80). If the time-error OB is absent or the limit is exceeded again, the CPU may go to STOP |
| Minimum cycle time | Pads short cycles with idle time to reduce jitter or limit CPU load |
| Communication load | Share of CPU reserved for communication and background tasks |

Interrupt OBs run **within** the cycle by suspending OB1, so they extend the measured OB1 cycle time:

$$T_{cycle,max} \approx T_{OB1} + \sum_{k}\left\lceil \frac{T_{cycle}}{T_k}\right\rceil C_k + T_{comm}$$

where $C_k$ and $T_k$ are the execution time and period (or minimum inter-arrival time) of each interrupt OB that can preempt OB1, and $T_{comm}$ is the communication and system share. The expression is implicit in $T_{cycle}$ and must be solved iteratively, exactly as in response-time analysis.

---

### Startup OBs

A startup OB runs once on the transition from STOP to RUN, before the first cycle of OB1. Typical uses:

- Initialize variables that must not retain a stale value.
- Clear latched alarms and sequence step counters.
- Set machines to a safe, known state before restart.
- Read retentive data and validate it.
- Establish initial communication parameters.

| Startup Type | Behavior |
| --- | --- |
| Cold restart | Memory is initialized to start values (S7-300/400 context; naming varies by family) |
| Warm restart | Retentive memory is preserved; non-retentive is initialized |
| Hot restart | Resumes from the point of interruption (specific older CPUs only) |

On S7-1200 and S7-1500, STOP to RUN performs a restart in which non-retentive data is initialized and retentive data is preserved, and the startup OB (OB100 or additional startup OBs numbered 123 and above) runs. The cycle OB does not begin until all startup OBs have completed.

```iecst
// Example startup OB logic (SCL)
ORGANIZATION_BLOCK "Startup"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      LostRetentiveData : Bool;
      LostRTC : Bool;
   END_VAR
BEGIN
   // Safe initial state
   "Machine".Mode := 0;
   "Machine".Step := 0;
   "Machine".AlarmLatched := FALSE;
   IF #LostRetentiveData THEN
      "Recipe".Valid := FALSE;           // force reload of recipe data
   END_IF;
END_ORGANIZATION_BLOCK
```

The available input parameters depend on the OB and the CPU family, so confirm the interface that TIA Portal generates for the block.

---

### Cyclic Interrupt OBs

#### Behavior

A cyclic interrupt OB runs at a fixed interval, independent of the OB1 cycle time. It corresponds to a periodic task. The configuration consists of:

| Parameter | Meaning |
| --- | --- |
| Cycle time | Interval between starts (typically in microseconds or milliseconds, with a minimum supported by the CPU) |
| Phase offset | Delay of the first and subsequent starts relative to the base clock, used to stagger several cyclic OBs |
| Priority | Priority class of the OB (configurable within a range) |
| Process image partition | Which part of the I/O image the OB updates (optional) |

#### Timing Quantities

$$J_{start,k} = t_{start,k} - (t_0 + \varphi + kT)$$

where $\varphi$ is the phase offset and $T$ the configured interval. Start jitter arises from higher-priority OBs, non-preemptible system operations, and the CPU's timer resolution.

If a cyclic OB is released again before the previous call finishes, the CPU cannot start it on schedule. This is a **time error**. The operating system can call the time-error OB (OB80) so the user program can react (counter, flag, fault). If the OB is not present, the behavior depends on the CPU family and the event.

#### Phase Offsets

Several cyclic OBs with harmonic intervals release at the same instant by default, producing the worst-case interference (critical instant). Staggering them with phase offsets reduces peak load.

| OB | Interval | Phase Offset |
| --- | --- | --- |
| Cyclic A | 10 ms | 0 ms |
| Cyclic B | 20 ms | 3 ms |
| Cyclic C | 100 ms | 6 ms |

With these values, B releases at 3, 23, 43 ms, and C releases at 6, 106 ms, so the three do not start at the same instant at $t=0$. The benefit depends on execution times and priority assignment. Worst-case analysis that assumes simultaneous release remains a safe upper bound.

#### Cyclic Control Loop Example

The sample time passed to a PID or integrator should equal the OB's configured interval:

```iecst
// OB "CyclicInterrupt_10ms" (SCL), interval configured as 10 ms
ORGANIZATION_BLOCK "CyclicInterrupt_10ms"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
BEGIN
   "ProcessLoopDB".Ts := 0.010;           // seconds; must match the configured interval
   "FB_PI_Loop_DB"(rSP := "Loop".SP,
                   rPV := "Loop".PV,
                   rTs := "ProcessLoopDB".Ts,
                   rOut => "Loop".Out);
END_ORGANIZATION_BLOCK
```

Verify that the programmed `Ts` matches the actual OB interval. A mismatch silently scales integral and derivative action. When using the platform's integrated PID instructions, the sample time is typically handled by the instruction itself, but the calling OB's interval still has to be compatible with it.

---

### Time-Delay Interrupt OBs

A time-delay interrupt starts an OB once after a programmable delay following a start instruction. It is useful for single-shot, timing-precise actions that do not fit a periodic grid, such as releasing a solenoid a fixed time after a trigger, independent of OB1 cycle time.

| Aspect | Detail |
| --- | --- |
| Start | An instruction (for example `SRT_DINT` in classic STEP 7, or the equivalent system instruction in TIA Portal) starts the delay with a given duration and an identifier |
| Cancel | A cancel instruction (for example `CAN_DINT`) stops the pending delay |
| Status | A status instruction returns whether a delay is active |
| Expiry | The OS calls the assigned OB once |
| Resolution | Typically in the millisecond range; verify the CPU's resolution |

The delay is not "scan-quantized": it expires according to the CPU timer regardless of where OB1 is in its cycle, subject to the OB's priority and the current preemption state. [Inference] Typical latency from expiry to first instruction is short (microseconds to low milliseconds on modern CPUs), but it depends on the CPU, load, and other pending OBs.

#### Comparison With a TON Timer

| Property | Time-delay interrupt | TON in OB1 |
| --- | --- | --- |
| Start-to-expiry accuracy | High (hardware or OS timer) | Evaluated once per cycle, so error up to one scan |
| Cycle dependence | Independent of OB1 cycle time | Dependent on OB1 cycle time |
| Execution context | Separate OB, can preempt OB1 | Inside the OB1 scan |
| Complexity | Higher (OB, start/cancel, state) | Lower |
| Appropriate when | Fixed-time reaction independent of scan | Delay tolerates scan-time error |

---

### Time-of-Day Interrupt OBs

A time-of-day OB runs at a configured date and time, with optional repetition (once, every minute, hourly, daily, weekly, monthly, yearly, or at the end of the month, depending on CPU family). Uses include scheduled reports, shift changeovers, nightly cleanup, and time synchronization checks.

| Setting | Meaning |
| --- | --- |
| Start date and time | First execution |
| Repetition | Periodicity (once, minutely, hourly, daily, and so on) |
| Active/inactive | The event must be activated with a system instruction or at configuration time |
| Priority | Priority class for the OB |

Key considerations:

- The OB depends on the CPU's real-time clock. If the clock is changed, set incorrectly, or lost, scheduled events can be missed or repeated.
- A time-of-day interrupt whose scheduled time falls while the CPU is in STOP is handled according to a configurable behavior (execute once on next start, or skip), depending on the CPU family.
- Time zone and daylight-saving handling is a configuration concern. A schedule in local time may shift relative to UTC at transitions.

---

### Hardware Interrupt OBs

#### Behavior

A hardware interrupt OB runs when a module detects a configured process event: a rising or falling edge on a fast digital input, a counter value reaching a compare value, an analog limit crossing, or a technology-module event (high-speed counter, positioning). It is the Siemens equivalent of an event task triggered by an input.

The latency from the physical event to the first OB instruction is:

$$t_{lat} = t_{filter} + t_{module} + t_{bus} + t_{dispatch} + B$$

where $t_{filter}$ is the input filter time, $t_{module}$ is the module processing time, $t_{bus}$ is the backplane or fieldbus delay, $t_{dispatch}$ is the CPU's interrupt response time, and $B$ is blocking from non-preemptible sections or higher-priority OBs currently running. The worst case adds the full execution of any higher-priority OB.

#### Configuration

| Step | Action |
| --- | --- |
| 1 | Enable hardware interrupt generation for the channel in the module's properties |
| 2 | Select the edge or event (rising, falling, both, limit, compare) |
| 3 | Assign the hardware interrupt OB to the event |
| 4 | Set the OB's priority |
| 5 | Optionally set the filter time to match noise immunity and speed requirements |

Multiple events can be mapped to one OB, or each event can have its own OB. Reading the start information identifies the source.

#### Event Queue and Lost Interrupts

Pending hardware interrupts are queued by the operating system. The queue is **finite**. If events arrive faster than the OB can process them, the queue fills and further events are discarded. On many CPUs a configurable number of pending interrupts per OB is supported (a "queue depth"). A **lost** interrupt is signaled to the user program through a diagnostic or time-error mechanism on some modules and CPU families.

Design rules to avoid lost events:

- Keep the handler short so the maximum event rate it can sustain is high.
- Count events at the source where completeness matters (for example, using a hardware counter module) instead of counting executions of the OB.
- Monitor lost-event indicators in commissioning.

The maximum sustainable event rate is bounded by:

$$f_{event,max} \le \frac{1}{C_{OB} + C_{overhead}}$$

where $C_{OB}$ is the OB's execution time and $C_{overhead}$ is the interrupt dispatch and context-switch overhead.

#### Example: Registration Capture and Deferral

```iecst
// Hardware interrupt OB: capture and defer (SCL)
ORGANIZATION_BLOCK "HW_Interrupt_Reg"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      LADDR : HW_ANY;       // which module/channel fired (start information)
      Event_Type : Byte;    // event details; content depends on the module
   END_VAR
   VAR_TEMP
      next : Int;
   END_VAR
BEGIN
   #next := ("RegBuf".WriteIdx + 1) MOD 16;
   IF #next <> "RegBuf".ReadIdx THEN
      "RegBuf".Pos["RegBuf".WriteIdx] := "Encoder".Position;   // capture immediately
      "RegBuf".WriteIdx := #next;                              // publish after data is written
   ELSE
      "RegBuf".Lost := "RegBuf".Lost + 1;                      // buffer full: record loss
   END_IF;
END_ORGANIZATION_BLOCK
```

A cyclic OB or OB1 then consumes entries from `ReadIdx` to `WriteIdx`. The pattern assumes each index is written by exactly one OB and that single-word access is atomic on the target CPU. Verify on the actual hardware, and consider using the module's timestamp or hardware-latched value where available for higher accuracy than reading a variable in the OB.

---

### Diagnostic, Error, and Fault OBs

These OBs allow the user program to respond to faults instead of letting the CPU stop. Names and numbers vary between S7-300/400 and S7-1200/1500.

| Typical OB | Event | Typical Content | If OB Is Absent (representative) |
| --- | --- | --- | --- |
| OB80 | Time error (cycle time exceeded, missed cyclic start, time jump) | Increment overrun counter, set alarm, adjust load | CPU may go to STOP on max cycle time violation |
| OB82 | Diagnostic interrupt (module fault, wire break, short circuit) | Set a fault flag, select safe values | CPU usually continues; behavior is module and family dependent |
| OB83 | Insert/remove module | Re-parameterize, flag maintenance | Behavior varies |
| OB85 | Program execution error (I/O access error, missing block) | Flag, substitute values | May continue or go to STOP depending on the error |
| OB86 | Rack or station failure | Raise alarm, select safe state | CPU may go to STOP on some families |
| OB121 | Programming error (S7-300/400 style) | Handle the faulted instruction | CPU goes to STOP if not handled |
| OB122 | I/O access error | Substitute values, flag | CPU goes to STOP if not handled in some contexts |

On S7-1200 and S7-1500, several of these OBs are replaced or supplemented by system diagnostics, program error handling inside blocks (error handling with `GET_ERROR`-style instructions in SCL), and optional OBs such as the diagnostic error interrupt, pull/plug, rack or station failure, and time-error OBs. Whether the CPU stops or continues when no OB is loaded depends on the event type and the CPU family.

#### Fault Handler Template

```iecst
// Diagnostic interrupt OB (SCL)
ORGANIZATION_BLOCK "Diagnostic_Interrupt"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      LADDR : HW_ANY;           // module that reported the diagnostic
      Channel : UInt;
      MultiError : Bool;
   END_VAR
BEGIN
   "Diag".LastModule := #LADDR;
   "Diag".LastChannel := #Channel;
   "Diag".Count := "Diag".Count + 1;
   "Diag".Active := TRUE;
   // Do not stop the process here. Set flags for the main sequence to select a safe state.
END_ORGANIZATION_BLOCK
```

Keep fault OBs short. Complex decisions belong in the main logic, which evaluates the flags. For machines with safety functions, safety-related reactions must be implemented in the certified safety program or hardware, not in standard fault OBs.

---

### Process Image Partitions

A **process image partition** (PIP) groups a subset of I/O so that a specific OB updates only those addresses at its own start and end, instead of the whole process image. This reduces update time and makes a fast OB's I/O handling independent of OB1.

| Aspect | Detail |
| --- | --- |
| Default | All I/O belongs to the OB1 process image (PIP 0, "automatic update") |
| Assignment | I/O modules or addresses are assigned to a partition in module properties |
| Update | The assigned OB updates its partition inputs before executing and its partition outputs after finishing (when configured to do so) |
| Benefit | Shorter I/O handling for fast OBs, consistent data snapshot at OB start |
| Consideration | I/O not assigned to the OB's partition is read directly or via OB1's image, with different timing |

An OB that needs deterministic I/O can also bypass the image entirely using peripheral access (`:P` addressing in Siemens notation), which reads the physical input or writes the physical output immediately. Peripheral access costs more time per access than image access, so use it only where latency matters.

| Access Type | Source/Destination | Timing |
| --- | --- | --- |
| Process image (`%I`, `%Q`) | Image table | Updated at OB1 or PIP boundaries; consistent within one OB execution |
| Peripheral (`%I...:P`, `%Q...:P`) | Physical module | Immediate; value can change between two reads in the same OB |

---

### Priority Management

#### Default and Configurable Priorities

Each OB class has a default priority, and many classes allow the user to change it within a range. A higher priority number means a higher priority on S7-1200 and S7-1500 (verify per CPU family and documentation, because other platforms use the opposite direction).

A representative assignment strategy:

| OB Type | Representative Priority Rule |
| --- | --- |
| Time-error, diagnostic, and fault OBs | Highest, with very short handlers |
| Hardware interrupt capture OBs | High, minimal execution time |
| Fast cyclic OB (motion, fast loop) | High-medium, shortest interval gets the highest priority among cyclic OBs |
| Slower cyclic OBs | Medium, in rate-monotonic order |
| Time-delay and time-of-day OBs | Medium, according to the required response |
| Program cycle OB (OB1) | Lowest |

#### Rate-Monotonic Rule

When several cyclic OBs exist, give the shortest interval the highest priority. This is optimal among fixed-priority schemes for independent periodic tasks with deadlines equal to periods. Document and justify any exception (for example, a data-capture OB given higher priority for criticality reasons).

#### Preemption Rules

- An OB of **higher** priority preempts a running OB of lower priority.
- An OB of **equal** priority does not preempt. It is queued and runs after the current OB finishes (first in, first out within the class, on most families).
- A preempted OB resumes where it left off after all higher-priority work completes.
- Some system operations are not preemptible. The longest such operation contributes to blocking time $B$.

---

### Schedulability and Load Analysis

The response-time recurrence for OB $i$, with higher-priority OB set $hp(i)$ and blocking $B_i$, is:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Total utilization is $U=\sum C_j/T_j$, and the Liu and Layland bound for $n$ rate-monotonic cyclic OBs is $U \le n(2^{1/n}-1)$ (a sufficient test only).

#### Worked Example

An S7-1500 style CPU has these OBs, with priority numbers where a higher number is higher priority. System-service blocking is estimated at 0.1 ms.

| OB | Type | Priority | $T$ (ms) | $C$ (ms) | $D$ (ms) | $U$ |
| --- | --- | --- | --- | --- | --- | --- |
| HW_Interrupt_Reg | Hardware interrupt (min inter-arrival 5 ms) | 26 | 5 | 0.10 | 0.5 | 0.020 |
| Cyclic_2ms | Cyclic interrupt | 25 | 2 | 0.25 | 2 | 0.125 |
| Cyclic_10ms | Cyclic interrupt | 24 | 10 | 1.20 | 10 | 0.120 |
| Cyclic_100ms | Cyclic interrupt | 23 | 100 | 8.00 | 100 | 0.080 |
| OB1 | Program cycle | 1 | n/a | 12.00 | n/a | n/a |

Total interrupt utilization: $U = 0.020 + 0.125 + 0.120 + 0.080 = 0.345$. The four-task bound is $0.757$, so the set passes the sufficient test.

Response times with $B = 0.1$ ms:

- **HW_Interrupt_Reg**: $R = 0.10 + 0.1 = 0.2$ ms, below $D = 0.5$ ms.
- **Cyclic_2ms**: $R^{(0)} = 0.35$. Interference from the hardware OB: $\lceil 0.35/5 \rceil \cdot 0.10 = 0.10$. $R^{(1)} = 0.45$. Recompute: $\lceil 0.45/5 \rceil \cdot 0.10 = 0.10$, so $R = 0.45$ ms, below $D = 2$ ms.
- **Cyclic_10ms**: $R^{(0)} = 1.30$.
  - $R^{(1)} = 1.30 + \lceil 1.30/5 \rceil(0.10) + \lceil 1.30/2 \rceil(0.25) = 1.30 + 0.10 + 0.25 = 1.65$.
  - $R^{(2)} = 1.30 + \lceil 1.65/5 \rceil(0.10) + \lceil 1.65/2 \rceil(0.25) = 1.65$. Converged, so $R = 1.65$ ms.
- **Cyclic_100ms**: $R^{(0)} = 8.10$.
  - $R^{(1)} = 8.10 + \lceil 8.10/5 \rceil(0.10) + \lceil 8.10/2 \rceil(0.25) + \lceil 8.10/10 \rceil(1.20) = 8.10 + 0.20 + 1.25 + 1.20 = 10.75$.
  - $R^{(2)} = 8.10 + \lceil 10.75/5 \rceil(0.10) + \lceil 10.75/2 \rceil(0.25) + \lceil 10.75/10 \rceil(1.20) = 8.10 + 0.30 + 1.50 + 2.40 = 12.30$.
  - $R^{(3)} = 8.10 + \lceil 12.30/5 \rceil(0.10) + \lceil 12.30/2 \rceil(0.25) + \lceil 12.30/10 \rceil(1.20) = 8.10 + 0.30 + 1.75 + 2.40 = 12.55$.
  - $R^{(4)} = 8.10 + \lceil 12.55/5 \rceil(0.10) + \lceil 12.55/2 \rceil(0.25) + \lceil 12.55/10 \rceil(1.20) = 8.10 + 0.30 + 1.75 + 2.40 = 12.55$. Converged, so $R = 12.55$ ms.

The OB1 cycle time is estimated by solving the same recurrence for a task with no period:

$$T_{cycle} = C_{OB1} + B + \sum_{j}\left\lceil \frac{T_{cycle}}{T_j}\right\rceil C_j$$

Starting from $T^{(0)} = 12.1$ ms:

- $T^{(1)} = 12.1 + \lceil 12.1/5 \rceil(0.10) + \lceil 12.1/2 \rceil(0.25) + \lceil 12.1/10 \rceil(1.20) + \lceil 12.1/100 \rceil(8.00) = 12.1 + 0.30 + 1.75 + 2.40 + 8.00 = 24.55$.
- $T^{(2)} = 12.1 + \lceil 24.55/5 \rceil(0.10) + \lceil 24.55/2 \rceil(0.25) + \lceil 24.55/10 \rceil(1.20) + \lceil 24.55/100 \rceil(8.00) = 12.1 + 0.50 + 3.25 + 3.60 + 8.00 = 27.45$.
- $T^{(3)} = 12.1 + \lceil 27.45/5 \rceil(0.10) + \lceil 27.45/2 \rceil(0.25) + \lceil 27.45/10 \rceil(1.20) + 8.00 = 12.1 + 0.60 + 3.50 + 3.60 + 8.00 = 27.80$.
- $T^{(4)} = 12.1 + \lceil 27.80/5 \rceil(0.10) + \lceil 27.80/2 \rceil(0.25) + \lceil 27.80/10 \rceil(1.20) + 8.00 = 12.1 + 0.60 + 3.50 + 3.60 + 8.00 = 27.80$. Converged.

So the worst-case OB1 cycle is about 27.8 ms, compared with a pure OB1 execution time of 12 ms. This excludes the communication share, which would lengthen it further. Configure the maximum cycle time well above this value, with margin for communication load and rare long paths.

**Output**

| OB | $R$ or $T_{cycle}$ (ms) | $D$ (ms) | Verdict |
| --- | --- | --- | --- |
| HW_Interrupt_Reg | 0.20 | 0.5 | Meets deadline |
| Cyclic_2ms | 0.45 | 2 | Meets deadline |
| Cyclic_10ms | 1.65 | 10 | Meets deadline |
| Cyclic_100ms | 12.55 | 100 | Meets deadline |
| OB1 (worst-case cycle) | 27.80 | configured maximum (for example 150) | Within the maximum cycle time |

#### OB Preemption Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img">
<title>OB Preemption Timeline (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">OB Preemption Timeline (svg_diagram)</text>
<text x="10" y="70" font-family="sans-serif" font-size="12" fill="currentColor">Hardware OB</text>
<text x="10" y="120" font-family="sans-serif" font-size="12" fill="currentColor">Cyclic OB</text>
<text x="10" y="170" font-family="sans-serif" font-size="12" fill="currentColor">OB1</text>
<line x1="100" y1="40" x2="100" y2="195" stroke="#888" stroke-dasharray="4,4" />
<line x1="300" y1="40" x2="300" y2="195" stroke="#888" stroke-dasharray="4,4" />
<line x1="500" y1="40" x2="500" y2="195" stroke="#888" stroke-dasharray="4,4" />
<text x="100" y="36" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">cyclic release</text>
<text x="300" y="36" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">cyclic release</text>
<text x="500" y="36" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">cyclic release</text>
<rect x="100" y="100" width="40" height="30" fill="#9ecbff" stroke="#555" />
<rect x="140" y="150" width="160" height="30" fill="#b7e08a" stroke="#555" />
<rect x="300" y="100" width="10" height="30" fill="#9ecbff" stroke="#555" />
<rect x="310" y="50" width="15" height="30" fill="#ff9e9e" stroke="#555" />
<rect x="325" y="100" width="30" height="30" fill="#9ecbff" stroke="#555" />
<rect x="355" y="150" width="145" height="30" fill="#b7e08a" stroke="#555" />
<rect x="500" y="100" width="40" height="30" fill="#9ecbff" stroke="#555" />
<rect x="540" y="150" width="160" height="30" fill="#b7e08a" stroke="#555" />
<line x1="310" y1="46" x2="310" y2="196" stroke="#d9534f" stroke-width="2" />
<text x="314" y="208" font-family="sans-serif" font-size="10" fill="#d9534f">hardware event</text>
<line x1="100" y1="215" x2="720" y2="215" stroke="currentColor" />
<line x1="100" y1="215" x2="100" y2="220" stroke="currentColor" />
<line x1="300" y1="215" x2="300" y2="220" stroke="currentColor" />
<line x1="500" y1="215" x2="500" y2="220" stroke="currentColor" />
<line x1="700" y1="215" x2="700" y2="220" stroke="currentColor" />
<text x="100" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">0</text>
<text x="300" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">10</text>
<text x="500" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">20</text>
<text x="700" y="233" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">30 ms</text>
<text x="20" y="254" font-family="sans-serif" font-size="11" fill="currentColor">The hardware OB preempts the running cyclic OB, which resumes afterward. OB1 runs only in the gaps.</text>
</svg>

---

### Data Exchange Between OBs

Because an OB can be interrupted by a higher-priority OB at almost any point, data shared between OBs of different priority can be read in an inconsistent state.

| Technique | Description | Notes |
| --- | --- | --- |
| Single-writer ownership | Only one OB writes each variable or structure | Eliminates write conflicts |
| Snapshot at start | Consumer copies required inputs into local temporary variables once, then uses the copies | Protects against changes during the OB |
| Consistent copy instructions | Use block-move or copy instructions designed for consistent transfer, or the system's data-consistency settings | Consistency guarantees depend on data size and CPU family; verify the documented limit |
| Double buffering | Producer fills the inactive buffer, then flips an index | Flip must be a single atomic write |
| Ring buffer | Single-producer, single-consumer queue with separate read and write indices | Producer and consumer are different priorities, each owns one index |
| Short protected section | Temporarily disable or delay interrupts around a small copy (system instructions exist for this) | Adds to blocking time for all OBs; keep to a minimum |

A structure copy is not automatically atomic. Individual elements of standard data types (Bool, Int, DInt, Real) are generally accessed atomically, but a multi-element structure or array can be torn when a higher-priority OB writes it mid-copy. Optimized-access data blocks and the specific CPU determine what is guaranteed, so check the documented consistency rules.

---

### Interrupt Routine Design Rules

1. **Keep it short.** Capture time-critical data, set a flag or queue an entry, and return. Do heavy computation in OB1 or a slower cyclic OB.
2. **Bound execution time.** Avoid unbounded loops, large array operations, string handling, and communication calls in interrupt OBs.
3. **Do not wait.** Never poll for a condition inside an interrupt OB (no busy-wait loops). Waiting blocks every lower-priority OB.
4. **Do not use blocking system calls** that can take unpredictable time (file operations, acyclic communication, long database access).
5. **Use dedicated data.** Give interrupt OBs their own data blocks where possible to avoid shared-state conflicts.
6. **Handle the burst case.** Define behavior when events arrive faster than the handler can run (counter of lost events, status flag).
7. **Reentrancy.** An OB does not preempt itself. The same OB is not reentered, but a function block or function called from several OBs of different priority can be reentered. Make shared function blocks safe by using instance data per caller, and avoid static or global state in shared functions.
8. **One owner per output.** Assign each physical output to exactly one OB or program to prevent unpredictable last-writer-wins behavior.
9. **Respect I/O update timing.** An OB reading the process image sees data from its last image update. Use peripheral access or a process image partition where freshness matters.
10. **Provide a diagnostic path.** Count executions, track maximum execution time, and expose lost-event or time-error counters to the HMI or diagnostics.

#### Reentrancy Example

```iecst
// Function block shared by two OBs at different priorities.
// Each OB uses its own instance data block, so internal state is not shared.
FUNCTION_BLOCK "FB_Filter"
VAR_INPUT  rIn : Real; rAlpha : Real; END_VAR
VAR_OUTPUT rOut : Real; END_VAR
VAR        rState : Real; END_VAR
BEGIN
   #rState := #rState + #rAlpha * (#rIn - #rState);
   #rOut   := #rState;
END_FUNCTION_BLOCK

// OB_Fast:  "FB_Filter_DB_Fast"(rIn := ..., rAlpha := 0.2);
// OB_Slow:  "FB_Filter_DB_Slow"(rIn := ..., rAlpha := 0.05);
```

If both OBs shared a single instance, a preemption mid-update could corrupt `rState`. Separate instances remove the conflict.

---

### Instrumentation of OBs

Measure what actually happens on the target:

| Metric | How to obtain |
| --- | --- |
| Cycle time of OB1 (current, min, max) | CPU diagnostics, online view, or a system function that reads cycle statistics |
| Cyclic OB interval and jitter | Timestamp difference between successive calls using a runtime or system-time instruction, accumulated into min, max, and average |
| OB execution time | Timestamp at OB start and end, difference accumulated into maximum |
| Time-error count | Counter incremented in the time-error OB |
| Lost interrupt count | Module diagnostics or user counters at the event source |
| CPU load | CPU diagnostic buffer and system status (family dependent) |

```iecst
// Cyclic OB instrumentation (SCL). Time source and resolution are platform specific.
ORGANIZATION_BLOCK "Cyclic_10ms"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_TEMP
      tNow : LTime;
      tInterval : LTime;
   END_VAR
BEGIN
   #tNow := RUNTIME_TIMESTAMP();     // illustrative placeholder; use the runtime/clock instruction supported by the CPU
   IF "Mon".HavePrev THEN
      #tInterval := #tNow - "Mon".tPrev;
      IF #tInterval > "Mon".tMaxInterval THEN "Mon".tMaxInterval := #tInterval; END_IF;
   END_IF;
   "Mon".tPrev := #tNow;
   "Mon".HavePrev := TRUE;

   // ... user logic ...

   // At the end: execution time = RUNTIME_TIMESTAMP() - #tNow, accumulate the maximum.
END_ORGANIZATION_BLOCK
```

The time-source instruction name, resolution, and wrap-around behavior are platform specific (for example, the CPU's runtime-measurement system functions or the system time). Confirm the correct function and its accuracy for the target CPU before relying on the measured values.

---

### Equivalents on Other Platforms

| Siemens Concept | IEC 61131-3 | Rockwell Logix | CODESYS-based runtimes |
| --- | --- | --- | --- |
| Program cycle OB (OB1) | Free-running program without a task association | Continuous task | Freewheeling task |
| Cyclic interrupt OB | Task with `INTERVAL` | Periodic task | Cyclic task |
| Hardware interrupt OB | Task with `SINGLE` bound to a Boolean | Event task (input data change, consumed tag, motion event) | Event task, external event task |
| Time-delay interrupt OB | Timer-triggered `SINGLE` | Event task with a timer-driven trigger | Cyclic or event task with a software timer |
| Time-of-day interrupt OB | Not defined in the standard | Scheduled logic using the controller clock | Time-triggered application logic |
| Startup OB | Initialization in the first scan or a start-up program | Prescan and first-scan logic, power-up handler | `Application initialization`, first-cycle logic |
| Diagnostic and fault OBs | Not defined | Fault routines, program fault handling | Exception handlers, runtime callbacks |
| Priority direction | Lower number is higher priority | 1 (highest) to 15 (lowest) | 0 (highest) to 31 (lowest) |

The most important translation hazard is the **priority direction**. Siemens S7-1200 and S7-1500 use a higher number for a higher priority, while IEC 61131-3 and the vendors above use a lower number for a higher priority. Copying priority numbers when migrating between platforms inverts the hierarchy.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Long processing in a hardware interrupt OB | Starves lower-priority OBs, raises jitter, risks lost events | Capture and defer the work to a cyclic OB or OB1 |
| Calling a time-critical function from OB1 and expecting fixed timing | OB1 cycle time varies with load | Move the logic to a cyclic interrupt OB |
| Cyclic interval shorter than the OB's worst-case execution plus interference | Time errors, missed starts, CPU STOP on repeated violations | Increase the interval, shorten the OB, run response-time analysis |
| No time-error OB loaded | CPU may stop on a cycle-time violation | Load OB80 (or the family equivalent) and handle it deliberately |
| Mismatch between OB interval and coded sample time | Wrong integral and derivative action | Use the same value and keep it synchronized |
| Same output written from several OBs | Unpredictable output state | Assign one owning OB per output |
| Assuming a structure copy is atomic | Torn reads between OBs | Use snapshot, double buffering, or documented consistent-copy mechanisms |
| Relying on the process image in a fast OB | Stale input values | Use a process image partition or peripheral access |
| Peripheral access everywhere | Large execution time and bus load | Use only for latency-critical I/O |
| Forgetting startup initialization | Machine restarts with stale state | Initialize in the startup OB and validate retentive data |
| Time-of-day OB with an unsynchronized clock | Missed, shifted, or duplicate events | Synchronize time (NTP or master clock) and verify daylight-saving behavior |
| Using fault OBs for safety reactions | Standard OBs are not certified for safety functions | Implement safety reactions in the safety program or hardware |
| Reusing one function-block instance across priority levels | State corruption by preemption | Use a separate instance per calling OB |
| Assuming OB numbers and priorities are identical across CPU families | Wrong configuration after a migration | Verify OB numbers, priority ranges, and defaults for each CPU |
| Not testing under worst-case load | Timing issues appear only in production | Test with all communications active, maximum alarms, and longest program paths |

---

### Design and Commissioning Procedure

1. **List the functions** and classify them: sequencing and logic (OB1), periodic control (cyclic OBs), asynchronous capture (hardware interrupt OBs), one-shot timing (time-delay OBs), scheduled actions (time-of-day OBs), initialization (startup OBs), fault handling (diagnostic and error OBs).
2. **Confirm the CPU's limits**: supported OB numbers and counts, minimum cyclic interval, priority range and direction, queue depths, preemption behavior, and process image partition support.
3. **Choose intervals and priorities.** Set cyclic intervals from process dynamics and the I/O update capability, use rate-monotonic ordering, and put capture handlers at the top.
4. **Assign phase offsets** to stagger harmonic cyclic OBs where supported.
5. **Plan the I/O access.** Decide which I/O is read through the OB1 image, through a process image partition, or through peripheral access.
6. **Define data exchange** between OBs, ownership of outputs, and the mechanism for shared data.
7. **Estimate execution times** (measurement on the target, longest paths) and blocking, then run utilization and response-time checks.
8. **Load the fault OBs** (time error, diagnostic, rack or station failure) and define the handling for each, including safe states.
9. **Set the cycle monitoring**: maximum cycle time with margin above the analytical worst case, and minimum cycle time if jitter reduction is needed.
10. **Instrument** execution times, intervals, time-error counts, and lost-event counters.
11. **Test under worst-case conditions**: all communications active, maximum alarm bursts, maximum event rates, all product variants, and simulated module or rack failures.
12. **Document and re-verify**: record the OB table, priorities, intervals, assumptions, measured maxima, and repeat verification after any change that alters execution time.

**Conclusion**

Organization Blocks are the Siemens mechanism for tying program logic to CPU events, and they implement the same scheduling concepts found in any real-time PLC runtime: a free-running main cycle, periodic execution, asynchronous event response, one-shot and scheduled timing, startup initialization, and fault handling. Dependable behavior comes from keeping interrupt OBs short, assigning priorities deliberately, giving fast OBs controlled I/O access through process image partitions or peripheral access, protecting data shared across priority levels, loading and handling the error OBs, and verifying calculated timing against measurements taken on the actual CPU under worst-case load.

**Related Topics**

- Task priorities and scheduling, including rate-monotonic and deadline-monotonic assignment
- Continuous, periodic, and event task models on other PLC platforms
- Interrupt latency, jitter, and worst-case execution time measurement
- Process image partitions and peripheral I/O access
- Isochronous mode and PROFINET IRT synchronization with cyclic OBs
- Technology objects, high-speed counters, and motion control interrupt OBs
- System diagnostics, the diagnostic buffer, and error handling in SCL
- Startup behavior, retentive memory, and restart types
- Multi-core CPU execution and cross-core data consistency
- Safety program execution and its separation from the standard program