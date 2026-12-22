## Hardware Interrupts


### Overview

A **hardware interrupt** is an asynchronous CPU event raised by a physical signal or by an intelligent I/O module, not by the program or by the controller's clock. When the event occurs, the operating system suspends lower-priority code at the next permitted preemption point, runs a user routine assigned to that event, and then resumes the interrupted code. In PLCs, hardware interrupts give a bounded and short reaction time to process events that a scan-based program would detect late, or miss entirely.

Typical sources of hardware interrupts:

- An edge (rising, falling, or both) on a fast digital input
- A high-speed counter reaching a compare value, a zero crossing, or an overflow
- An analog channel crossing a configured limit
- A position, registration, or capture event from a technology module or drive
- A communication or fieldbus event (data arrival, cycle synchronization pulse)
- A diagnostic event from a module (wire break, short circuit, supply fault), which is usually classed separately as a diagnostic interrupt

The hardware interrupt is the interrupt-driven implementation of an **event task**, a task started by an occurrence instead of by a timer or loop completion. On Siemens CPUs it is implemented through hardware interrupt Organization Blocks (OBs). On other platforms it appears as event tasks, interrupt tasks, or user-interrupt routines.

This topic covers the interrupt chain from field signal to user routine, latency and jitter analysis, event rate limits and queueing, configuration, handler design rules, capture-and-defer patterns, high-speed counter and registration applications, interaction with I/O update, data exchange, platform mappings, testing, and a design procedure. Details such as latency, minimum pulse width, queue depth, supported modules, and behavior on overload vary by vendor, CPU family, module, and firmware. Verify them in the documentation for the exact hardware and by measurement.

**Key Points**

- A hardware interrupt reacts to a **physical event**. Its latency does not depend on the main-cycle (scan) time, but it does depend on the input filter, module processing, bus delay, CPU dispatch time, and interference from higher-priority work.
- The handler is charged as **interference** to every lower-priority routine, including the main cycle. It must be short, bounded, and free of waiting loops.
- The most reliable pattern is **capture and defer**: record time-critical data in the handler (or, better, in hardware), set a flag or queue an entry, and process the data in a lower-priority routine.
- Pending interrupts are held in a **finite queue**. Events arriving faster than the handler can serve them are lost. Count events at the source when completeness matters.
- The input **filter time** limits the shortest detectable pulse. A filter that is too short admits noise, and one that is too long hides fast events.
- Hardware-latched values (timestamps, counter captures) are more accurate than reading a variable inside the handler, because the handler itself starts late by the interrupt latency.
- Higher priority reduces waiting. It does not shorten the execution time of the handler.
- Interrupt handlers must not be used for safety reactions unless they belong to a certified safety function. Standard interrupt routines are not certified for that purpose.

---

### The Interrupt Chain

#### Signal Path

```mermaid
flowchart LR
    A["Field device<br/>(sensor edge, limit, position)"] --> B["Input circuit and filter<br/>t_filter"]
    B --> C["Module logic<br/>edge detect, compare, latch<br/>t_module"]
    C --> D["Backplane or fieldbus<br/>interrupt message<br/>t_bus"]
    D --> E["CPU interrupt controller<br/>queue and dispatch<br/>t_dispatch"]
    E --> F{"Higher-priority routine<br/>running or non-preemptible<br/>section active?"}
    F -- Yes --> G["Wait: blocking B and<br/>interference I"]
    G --> H["Hardware interrupt routine starts"]
    F -- No --> H
    H --> I["Capture data, set flag,<br/>return"]
    I --> J["Deferred processing in<br/>lower-priority routine"]
```

#### Latency Model

The latency from the physical event to the first instruction of the handler is:

$$t_{lat} = t_{filter} + t_{module} + t_{bus} + t_{dispatch} + B + I$$

| Term | Meaning | Typical Influence |
| --- | --- | --- |
| $t_{filter}$ | Input filter delay (configurable on many modules) | Often the largest controllable term. Microseconds to milliseconds |
| $t_{module}$ | Module internal processing (edge detection, comparison, latching) | Fixed by hardware |
| $t_{bus}$ | Backplane or fieldbus delay to deliver the interrupt message | Zero for onboard CPU inputs. Larger for distributed I/O |
| $t_{dispatch}$ | CPU interrupt response and scheduler overhead | Hardware and firmware dependent |
| $B$ | Blocking by a non-preemptible section in progress | Bounded by the longest protected section |
| $I$ | Interference from higher-priority routines pending or running | Bounded by response-time analysis |

The worst-case latency uses the maximum of every term, including the full execution of any higher-priority routine that can be active at that moment.

[Inference] Onboard fast inputs on a compact CPU commonly show lower latency than interrupts from distributed I/O, because the fieldbus and remote-module terms are absent. The difference should be confirmed by measurement.

#### Start Jitter

$$J_{start} = t_{lat,max} - t_{lat,min}$$

Jitter is dominated by the variable terms $B$ and $I$. A deterministic fixed latency can be compensated in software. Jitter cannot.

---

### Latency Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" role="img">
<title>Hardware Interrupt Latency Components (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Hardware Interrupt Latency Components (svg_diagram)</text>
<line x1="60" y1="60" x2="60" y2="170" stroke="#d9534f" stroke-width="2" />
<text x="60" y="52" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#d9534f">physical event</text>
<rect x="60" y="90" width="120" height="36" fill="#ffd58a" stroke="#555" />
<text x="120" y="112" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">t_filter</text>
<rect x="180" y="90" width="60" height="36" fill="#9ecbff" stroke="#555" />
<text x="210" y="112" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">t_module</text>
<rect x="240" y="90" width="50" height="36" fill="#b7e08a" stroke="#555" />
<text x="265" y="112" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">t_bus</text>
<rect x="290" y="90" width="50" height="36" fill="#9ecbff" stroke="#555" />
<text x="315" y="112" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">t_disp</text>
<rect x="340" y="90" width="150" height="36" fill="#ff9e9e" stroke="#555" />
<text x="415" y="112" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">B + I (variable)</text>
<rect x="490" y="90" width="90" height="36" fill="#b7e08a" stroke="#555" />
<text x="535" y="112" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">handler runs</text>
<line x1="490" y1="60" x2="490" y2="170" stroke="#555" stroke-dasharray="4,4" />
<text x="490" y="52" font-family="sans-serif" font-size="11" text-anchor="middle" fill="currentColor">handler start</text>
<line x1="60" y1="150" x2="490" y2="150" stroke="currentColor" />
<line x1="60" y1="145" x2="60" y2="155" stroke="currentColor" />
<line x1="490" y1="145" x2="490" y2="155" stroke="currentColor" />
<text x="275" y="168" font-family="sans-serif" font-size="11" text-anchor="middle" fill="currentColor">t_lat (event to first instruction)</text>
<text x="20" y="205" font-family="sans-serif" font-size="11" fill="currentColor">Fixed terms (filter, module, bus, dispatch) can be compensated. The variable term (B + I) is the jitter.</text>
<text x="20" y="223" font-family="sans-serif" font-size="11" fill="currentColor">Relative widths are illustrative, not to scale for any specific hardware.</text>
</svg>

---

### Input Filtering and Minimum Pulse Width

Digital input modules apply a configurable filter that suppresses noise and contact bounce. The filter sets the shortest pulse that is recognized.

| Filter Setting | Effect |
| --- | --- |
| Short (microsecond range) | Low latency and high maximum frequency. Higher susceptibility to noise and bounce |
| Long (millisecond range) | Strong noise immunity. Added latency and a lower maximum pulse frequency |

Relationships (illustrative, assuming a symmetric signal):

$$t_{pulse,min} \gtrsim t_{filter} \qquad f_{max} \lesssim \frac{1}{2\,t_{filter}}$$

**Example**

A photo-eye signal is a 400 µs pulse. A module filter of 3.2 ms would swallow the pulse entirely, so the interrupt never fires. A filter of 50 µs passes it and adds about 50 µs to the latency, at the cost of reduced noise immunity. Choose the longest filter that still passes the shortest valid pulse with margin, and verify the wiring and shielding if the filter must be very short. Available filter values and exact behavior depend on the module.

---

### Event Rate, Queueing, and Lost Interrupts

#### Maximum Sustainable Rate

Each interrupt costs the handler's execution time plus dispatch and context-switch overhead:

$$f_{event,max} \le \frac{1}{C_{OB} + C_{overhead}}$$

The CPU load contributed by an interrupt of rate $f$ is:

$$U_{int} = f \cdot (C_{OB} + C_{overhead})$$

**Example**

A handler takes $C_{OB} = 40$ µs with 10 µs of dispatch overhead. The maximum sustainable rate is $1/50\ \mu\text{s} = 20{,}000$ events/s, which would consume 100 percent of the CPU. At a realistic design limit of 20 percent load, the allowable event rate is $0.20/50\ \mu\text{s} = 4{,}000$ events/s. Higher rates need a hardware counter or a technology module instead of per-event interrupts.

#### Queue Behavior

Pending hardware interrupts are held by the operating system or the module until the handler can run. The queue is **finite**. Possible behaviors when it is full:

| Behavior | Consequence |
| --- | --- |
| New events are discarded | Events are lost silently unless a loss indicator exists |
| Oldest events are overwritten | Data from the most recent events is kept, older ones are lost |
| A module diagnostic or CPU time-error event is raised | The program can detect the loss |
| The CPU enters STOP on repeated violations | Process interruption |

The actual behavior depends on the CPU and module. Determine it from the documentation, and test it by driving the event rate above the design limit during commissioning.

#### Rules to Avoid Losing Events

1. Keep the handler short so the sustainable rate is high.
2. Count events at the source (hardware counter, module counter) when every event matters, instead of counting executions of the handler.
3. Monitor loss indicators and expose a lost-event counter to diagnostics.
4. Limit the event rate at the source where possible (mechanical design, signal conditioning, debounce).
5. Treat a lost event as a fault with a defined reaction, not as an acceptable condition.

---

### Configuration

#### Typical Configuration Steps

| Step | Action |
| --- | --- |
| 1 | Enable interrupt generation for the channel in the module properties |
| 2 | Select the triggering condition (rising edge, falling edge, both, limit high or low, compare match, overflow) |
| 3 | Set the input filter time to balance latency and noise immunity |
| 4 | Create or select the hardware interrupt routine and assign it to the event |
| 5 | Set the routine's priority relative to other routines |
| 6 | Optionally assign a process image partition so the routine sees consistent I/O |
| 7 | Load the time-error and diagnostic routines so overload is detected |
| 8 | Test with a signal generator at the maximum event rate |

One routine can serve several events, or each event can have its own routine. A shared routine must read the **start information** (the data the operating system passes at the call) to determine which module and channel fired.

#### Start Information

| Element | Meaning |
| --- | --- |
| Source address or identifier | Module or channel that raised the interrupt |
| Event type or status word | Edge direction, limit crossed, compare match flag |
| Timestamp (where provided) | Time of the event, with a resolution that depends on the module |
| Priority class | Priority at which the routine runs |

Use the start information to identify the source. Never assume which channel fired when several share a routine.

---

### Handler Design Rules

1. **Keep it short.** Capture, flag, and return. Heavy computation belongs in a lower-priority routine.
2. **Bound the execution time.** Avoid unbounded loops, large array copies, string handling, floating-point-intensive math where avoidable, and communication calls.
3. **Never wait.** No polling loops inside a handler, because a wait blocks every lower-priority routine.
4. **Avoid blocking system calls** whose duration is unpredictable (file access, acyclic communication, database access).
5. **Capture the most time-critical data first.** Record the hardware timestamp, counter value, or position before anything else.
6. **Prefer hardware-latched values.** A counter capture or timestamp latched by the module at the instant of the edge is not affected by the handler's start latency. Reading a variable inside the handler includes the latency and jitter.
7. **Use dedicated data.** Give the handler its own data block or memory area to reduce shared-state conflicts.
8. **Handle bursts.** Define what happens when events arrive faster than they can be processed (counter, status flag, discard policy).
9. **Own each output.** Assign each physical output to exactly one routine to avoid last-writer-wins behavior.
10. **Make shared function blocks reentrant.** If a function block is called from routines of different priority, use a separate instance for each caller.
11. **Provide diagnostics.** Count executions, track maximum execution time, and expose lost-event and time-error counters.

---

### Capture-and-Defer Pattern

The handler records data into a single-producer, single-consumer ring buffer. A cyclic routine or the main cycle consumes it. Each index is written by exactly one routine, so no lock is required.

```mermaid
sequenceDiagram
    participant HW as Module hardware
    participant H as Hardware interrupt routine
    participant RB as Ring buffer
    participant C as Cyclic routine (consumer)
    HW->>H: Edge event (start information)
    H->>RB: Write captured value at WriteIdx
    H->>RB: Advance WriteIdx
    H-->>HW: Return
    Note over C: Next cyclic release
    C->>RB: Read entries from ReadIdx to WriteIdx
    C->>C: Process (reject window, tracking offset, counting)
    C->>RB: Advance ReadIdx
```

```iecst
// Global buffer data block (conceptual layout)
// RegBuf.Pos      : Array[0..15] of DInt
// RegBuf.WriteIdx : Int   (written only by the hardware interrupt routine)
// RegBuf.ReadIdx  : Int   (written only by the consumer routine)
// RegBuf.Lost     : UDInt
// RegBuf.Count    : UDInt (total events handled)

// Hardware interrupt routine (SCL)
ORGANIZATION_BLOCK "HW_Interrupt_Reg"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      LADDR : HW_ANY;           // module or channel that raised the event (start information)
   END_VAR
   VAR_TEMP
      next : Int;
   END_VAR
BEGIN
   #next := ("RegBuf".WriteIdx + 1) MOD 16;
   IF #next <> "RegBuf".ReadIdx THEN
      "RegBuf".Pos["RegBuf".WriteIdx] := "HSC".LatchedPosition;   // hardware-latched value preferred
      "RegBuf".WriteIdx := #next;                                  // publish after the data is written
      "RegBuf".Count := "RegBuf".Count + 1;
   ELSE
      "RegBuf".Lost := "RegBuf".Lost + 1;                          // buffer full: record the loss
   END_IF;
END_ORGANIZATION_BLOCK
```

```iecst
// Consumer: cyclic routine, bounded work per call (SCL)
VAR_TEMP count : Int; pos : DInt; END_VAR
BEGIN
   #count := 0;
   WHILE ("RegBuf".ReadIdx <> "RegBuf".WriteIdx) AND (#count < 4) DO
      #pos := "RegBuf".Pos["RegBuf".ReadIdx];
      // ... compute rejection window, product tracking offset, and similar ...
      "RegBuf".ReadIdx := ("RegBuf".ReadIdx + 1) MOD 16;
      #count := #count + 1;
   END_WHILE;
END_ORGANIZATION_BLOCK
```

The pattern assumes single-word index updates are atomic and that the memory model orders the data write before the index write. Both must be confirmed on the target CPU, particularly on multi-core runtimes. The depth of 16 must cover the largest burst that can arrive between two consumer calls:

$$N_{buf} \ge \left\lceil f_{event,burst} \cdot T_{consumer} \right\rceil + 1$$

**Example**

A burst of up to 6 events in 10 ms drains by a consumer with $T = 10$ ms: $N_{buf} \ge \lceil 600 \times 0.010 \rceil + 1 = 7$. A depth of 16 provides a comfortable margin.

---

### High-Speed Counters and Compare Interrupts

For pulse rates beyond what per-event interrupts can sustain, a **high-speed counter (HSC)** counts pulses in hardware, independent of the CPU. The CPU is then interrupted only on meaningful events: a compare value, a zero or index pulse, an overflow, or a direction change.

| HSC Interrupt Event | Typical Use |
| --- | --- |
| Compare value reached | Cut or fill at a set position or count |
| Index (zero) pulse | Reference or home position capture |
| Counter overflow or underflow | Extend the counter range in software |
| Direction change | Reversal detection |
| Capture on external edge | Latch the counter value at a registration signal |

#### Capacity Comparison

| Approach | Maximum Event Rate | CPU Load | Accuracy Source |
| --- | --- | --- | --- |
| Per-pulse interrupt | Limited to a few thousand per second | High | Handler start latency and jitter |
| HSC with compare interrupt | Pulse rates in the hundreds of kHz or higher (hardware dependent) | Very low | Hardware count, with the interrupt only triggering the reaction |
| HSC with hardware capture register | Same as HSC | Very low | Value latched at the instant of the edge |

**Example: Position Resolution**

An encoder produces 4096 counts per revolution. At 3000 rpm the pulse rate is $4096 \times 3000/60 = 204{,}800$ counts/s, or one count every 4.9 µs. A per-pulse interrupt at this rate with a 50 µs cycle cost would exceed 100 percent CPU load, so an HSC is mandatory.

#### Compare Interrupt Position Error

If the handler acts at a compare match, the actuator reaction occurs after the latency plus the output delay. At line speed $v$, the position error is:

$$\Delta x = v \cdot (t_{lat} + t_{out})$$

**Example**

A conveyor moves at $v = 1.5$ m/s. With $t_{lat} = 120$ µs and $t_{out} = 200$ µs (valve or module delay), $\Delta x = 1.5 \times 320\times10^{-6} = 0.48$ mm. A constant part of this error can be compensated by triggering early, and the jitter part cannot.

---

### Registration (Product Tracking) Application

Registration records the position of a product when a sensor detects it, so later actions (reject, label, cut) can be timed against position and not against time.

| Step | Where | Action |
| --- | --- | --- |
| 1 | Module hardware | Sensor edge latches the encoder count in a capture register |
| 2 | Hardware interrupt routine | Read the latched count and push it to the ring buffer |
| 3 | Cyclic routine | Compute the product's tracked position as the current encoder count minus the captured count, plus an offset |
| 4 | Cyclic routine or compare interrupt | When tracked position reaches the reject station, fire the actuator |

Tracked position:

$$x_{prod}(t) = \left(N_{enc}(t) - N_{capture}\right) \cdot \frac{L_{rev}}{N_{rev}}$$

where $N_{enc}$ is the current counter value, $N_{capture}$ the latched value, $L_{rev}$ the conveyor travel per encoder revolution, and $N_{rev}$ the counts per revolution. Counter subtraction on a signed integer type of the same width handles roll-over correctly as long as the true difference stays below half the counter range.

---

### Worked Example: Latency and Load Budget

An S7-1500-style CPU runs a registration application:

| Routine | Type | Priority (higher number = higher priority) | $T$ or min inter-arrival (ms) | $C$ (ms) | $D$ (ms) |
| --- | --- | --- | --- | --- | --- |
| HW_Reg | Hardware interrupt | 26 | 2 | 0.05 | 0.30 |
| HW_Reject | Hardware interrupt (HSC compare) | 25 | 5 | 0.08 | 0.50 |
| Cyclic_5ms | Cyclic interrupt | 24 | 5 | 0.60 | 5 |
| OB1 | Program cycle | 1 | n/a | 6.00 | n/a |

System-service blocking is estimated at $B = 0.05$ ms. The input filter is 25 µs, the module processing time is 20 µs, the onboard bus term is 0 µs, and the dispatch overhead is 15 µs.

**Utilization of the interrupts**

$$U = \frac{0.05}{2} + \frac{0.08}{5} + \frac{0.60}{5} = 0.025 + 0.016 + 0.120 = 0.161$$

**Response time of HW_Reg (highest priority)**

$$R = C + B = 0.05 + 0.05 = 0.10\ \text{ms} \le 0.30\ \text{ms}$$

**Response time of HW_Reject**

$R^{(0)} = 0.08 + 0.05 = 0.13$. Interference from HW_Reg: $\lceil 0.13/2 \rceil \cdot 0.05 = 0.05$. $R^{(1)} = 0.18$. Recompute: $\lceil 0.18/2 \rceil \cdot 0.05 = 0.05$, so $R = 0.18$ ms, below $D = 0.50$ ms.

**Response time of Cyclic_5ms**

$R^{(0)} = 0.60 + 0.05 = 0.65$.

$R^{(1)} = 0.65 + \lceil 0.65/2 \rceil(0.05) + \lceil 0.65/5 \rceil(0.08) = 0.65 + 0.05 + 0.08 = 0.78$.

$R^{(2)} = 0.65 + \lceil 0.78/2 \rceil(0.05) + \lceil 0.78/5 \rceil(0.08) = 0.78$. Converged, so $R = 0.78$ ms, below $D = 5$ ms.

**Worst-case event latency for HW_Reg**

$$t_{lat,max} = 25 + 20 + 0 + 15\ \mu\text{s} + 50\ \mu\text{s (blocking)} = 110\ \mu\text{s}$$

Because HW_Reg has the highest user priority, no higher-priority routine adds interference in this model.

**Worst-case OB1 cycle**

Solving $T_{cycle} = C_{OB1} + B + \sum_j \lceil T_{cycle}/T_j \rceil C_j$, starting from $T^{(0)} = 6.05$ ms:

- $T^{(1)} = 6.05 + \lceil 6.05/2 \rceil(0.05) + \lceil 6.05/5 \rceil(0.08) + \lceil 6.05/5 \rceil(0.60) = 6.05 + 0.20 + 0.16 + 1.20 = 7.61$
- $T^{(2)} = 6.05 + \lceil 7.61/2 \rceil(0.05) + \lceil 7.61/5 \rceil(0.08) + \lceil 7.61/5 \rceil(0.60) = 6.05 + 0.20 + 0.16 + 1.20 = 7.61$. Converged.

The worst-case OB1 cycle is about 7.6 ms, excluding the communication share.

**Output**

| Routine | $R$ (ms) | $D$ (ms) | Slack (ms) | Verdict |
| --- | --- | --- | --- | --- |
| HW_Reg | 0.10 | 0.30 | 0.20 | Meets deadline |
| HW_Reject | 0.18 | 0.50 | 0.32 | Meets deadline |
| Cyclic_5ms | 0.78 | 5 | 4.22 | Meets deadline |
| OB1 (worst-case cycle) | 7.61 | configured maximum | Within limit | Acceptable |

Illustrative result only. The execution times must be confirmed by measurement on the target, and the analysis assumes the stated blocking and event rates are never exceeded.

---

### I/O Update and Data Consistency

| Item | Consideration |
| --- | --- |
| Process image in a handler | A handler reading the standard process image sees values from the last image update, which can be older than the event. Use a process image partition updated at the handler's start, or peripheral access |
| Peripheral access | Reads the physical input immediately and costs more time per access. The value can change between two reads |
| Output timing | Outputs written in the handler become physical at the routine's output update, or immediately with peripheral output access |
| Multi-element data | A structure or array copy is not automatically atomic. A higher-priority routine can change it mid-copy |
| Single-word access | Typically atomic for standard types on the CPU word size, but this is platform specific |

Techniques for safe exchange between a handler and lower-priority routines:

| Technique | Description | Notes |
| --- | --- | --- |
| Single-writer ownership | One routine writes each variable | Removes write conflicts |
| Ring buffer | Separate read and write indices | Best for event streams |
| Double buffering | Producer fills the inactive buffer, then flips an index | Flip must be one atomic write |
| Snapshot at start | Consumer copies inputs once into local variables | Protects against changes mid-routine |
| Short protected section | Briefly disable interrupts around a small copy | Adds blocking for every other routine |
| Sequence counter | Writer increments before and after the update, reader retries on mismatch | Writer must not be preemptible by the reader |

---

### Interrupt Faults and Diagnostics

| Event | Typical Indicator | Typical Response |
| --- | --- | --- |
| Lost hardware interrupt (queue full) | Module diagnostic, time-error event, or user counter | Raise an alarm, reduce the event rate, verify handler length |
| Handler overrun of a lower-priority routine | Time-error routine or overlap counter | Shorten the handler, lengthen intervals, rerun response-time analysis |
| Module diagnostic (wire break, short circuit, supply fault) | Diagnostic interrupt | Set a fault flag, choose a safe state |
| Module removed or station failed | Insert-remove or rack-failure event | Raise an alarm, select safe values |
| Spurious events | Counter exceeds expected count | Check wiring, shielding, and filter settings |
| Unexpected CPU stop | Diagnostic buffer entry | Check for missing fault routines and for programming errors in the handler |

Fault routines must stay short and set flags for the main logic to evaluate. Safety-related reactions belong in the certified safety program or in safety hardware, not in standard fault routines.

---

### Measuring Interrupt Behavior

| Metric | Method |
| --- | --- |
| Event-to-output latency (end-to-end) | Signal generator on the input and an oscilloscope or logic analyzer on the output, measuring the delay between edges. This is the most trustworthy method |
| Handler execution time | Timestamp at start and end of the handler, accumulating the maximum |
| Latency from software timestamps | Difference between the module's event timestamp (where provided) and the handler's clock read |
| Event count versus generated count | Compare the handler's counter with the number of pulses generated to detect lost events |
| Jitter | Repeated end-to-end measurements, reporting min, max, and standard deviation |
| CPU load | Controller diagnostics under the maximum event rate |

Software timestamps are limited by the clock's resolution and read cost, so they cannot resolve latency below that resolution. External measurement avoids this limit.

```iecst
// Handler instrumentation (SCL). The clock instruction and resolution are platform specific.
VAR_TEMP tStart : LTime; tEnd : LTime; tExec : LTime; END_VAR
BEGIN
   #tStart := RUNTIME_TIMESTAMP();      // illustrative placeholder for a platform clock read
   // ... capture and queue logic ...
   #tEnd := RUNTIME_TIMESTAMP();
   #tExec := #tEnd - #tStart;
   IF #tExec > "Mon".tMaxExec THEN "Mon".tMaxExec := #tExec; END_IF;
   "Mon".Calls := "Mon".Calls + 1;
END_IF
```

**Output**

Illustrative commissioning record for a registration input driven at 500 events/s for 10 minutes:

| Metric | Value |
| --- | --- |
| Events generated | 300,000 |
| Events counted by the handler | 300,000 |
| Lost events (`RegBuf.Lost`) | 0 |
| Handler execution time, max | 62 µs |
| End-to-end latency (input edge to output edge), min | 95 µs |
| End-to-end latency, max | 148 µs |
| Peak-to-peak jitter | 53 µs |
| Time-error count | 0 |

The generated and counted totals must match exactly. Any difference indicates lost or spurious events.

---

### Platform Mapping

| Concept | IEC 61131-3 | Siemens (TIA Portal) | Rockwell Logix | CODESYS-based runtimes |
| --- | --- | --- | --- | --- |
| Hardware interrupt routine | Task with `SINGLE` bound to a Boolean (implementation defined whether polled or interrupt driven) | Hardware interrupt OB (classic OB40 to OB47, additional user OBs on newer CPUs), attached to module or channel events | Event task triggered by module input data change, consumed tag, axis registration or watch event | Event task, external event task bound to a hardware event |
| Source configuration | Not defined | Module and channel properties (edge, limit, compare) | Module properties and event trigger selection | Device and task configuration |
| Start information | Not defined | Passed to the OB interface (source address, event data) | Task and module status data | Runtime and device specific |
| Queueing and loss | Not defined | Finite queue per OB, loss indication through diagnostics or time-error events (family dependent) | Event task overlap handling and fault behavior by configuration | Watchdog and event handling by runtime |
| Priority direction | Lower number is higher priority | Higher number is higher priority on S7-1200 and S7-1500 (verify per family) | 1 (highest) to 15 (lowest) | 0 (highest) to 31 (lowest) |
| Fast counting | Vendor specific | HSC on onboard inputs or technology modules, with compare and capture interrupts | Counter modules and motion-axis registration inputs | Vendor and device specific |

#### IEC 61131-3 Event Task Example

```iecst
CONFIGURATION PlcConfig
    VAR_GLOBAL
        xPhotoEye AT %IX0.0 : BOOL;
    END_VAR

    RESOURCE Res1 ON PLC
        TASK tCapture (SINGLE   := xPhotoEye, PRIORITY := 0);   // event, highest
        TASK tFast    (INTERVAL := T#5ms,     PRIORITY := 1);   // periodic consumer

        PROGRAM pCapture WITH tCapture : PRG_Capture;
        PROGRAM pFast    WITH tFast    : PRG_Process;
        PROGRAM pMain    : PRG_Main;                              // free-running, lowest
    END_RESOURCE
END_CONFIGURATION
```

How the runtime detects the `SINGLE` condition (by polling the variable at a scheduler or scan boundary, or through a true hardware interrupt) is implementation defined. A polled implementation adds up to one polling period of latency, so a true hardware interrupt requires a platform and module that actually generate one.

**Priority direction hazard.** Siemens S7-1200 and S7-1500 treat a higher number as a higher priority, while IEC 61131-3, Logix, and CODESYS treat a lower number as a higher priority. Translate priorities by ordering, not by copying numbers.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Long processing in the handler | Starves lower-priority routines, inflates jitter, risks lost events | Capture and defer |
| Counting executions of the handler to count products or pulses | Lost events cause wrong counts | Count in hardware (HSC or module counter) |
| Input filter longer than the shortest pulse | Events never detected | Select a filter below the shortest valid pulse with margin |
| Input filter too short | Noise or bounce triggers false interrupts | Increase the filter, improve shielding and grounding |
| Reading position from a variable inside the handler | Position error from latency and jitter | Use the hardware-latched capture value |
| Per-pulse interrupt on a high-frequency signal | CPU overload and lost events | Use a high-speed counter with compare or capture interrupts |
| Assuming the handler runs exactly once per physical event | Missed or duplicated handling under bursts | Verify queue semantics and monitor loss counters |
| Ring buffer too small for the burst | Overflow and lost data | Size from burst rate and consumer period |
| Standard process image used in a fast handler | Stale inputs | Use a process image partition or peripheral access |
| Peripheral access everywhere | Long execution time and bus load | Use it only for latency-critical values |
| Shared function block instance across priority levels | State corruption through preemption | One instance per calling routine |
| Several routines writing one output | Unpredictable output | One owning routine per output |
| Missing time-error or diagnostic routines | CPU may stop on faults or overruns | Load the routines and define the handling |
| Hardware interrupt used for a safety reaction | Not certified for safety | Implement in the safety program or safety hardware |
| Not testing at the maximum event rate | Overload appears only in production | Drive the input with a signal generator above the design rate |
| Copying priority numbers between platforms | Hierarchy inverted | Translate by ordering |
| Assuming equal behavior across CPU families and modules | Wrong latency and queue assumptions | Verify per module and CPU, and measure |

---

### Design and Commissioning Procedure

1. **Identify the events** that require interrupt-level reaction, and record the required latency, maximum rate, shortest pulse width, and consequence of a lost event.
2. **Decide the mechanism.** Use a hardware counter or technology module for high rates and position-accurate actions. Use per-event interrupts only for low and moderate rates.
3. **Confirm platform limits.** Check supported modules, filter values, queue depth, minimum latency, priority range and direction, and overload behavior.
4. **Set the input filter** to pass the shortest valid pulse with margin while rejecting noise.
5. **Choose priorities.** Put capture handlers at the top of the user priority range with minimal execution time, and keep cyclic and main routines below.
6. **Design the handler.** Capture first, queue or flag, return. Use hardware-latched values where available.
7. **Design the consumer.** Bound its work per call, and size the buffer from burst rate and consumer period.
8. **Plan the I/O access** (process image partition or peripheral access) so that data freshness meets the requirement.
9. **Estimate execution times and blocking**, then run utilization and response-time checks, including the latency budget.
10. **Load fault routines** (time error, diagnostic, module or station failure), and define safe states.
11. **Instrument** handler execution time, event counts, lost-event counters, and time-error counters.
12. **Test under worst-case conditions.** Drive the maximum and burst event rates, enable all communications and alarms, and exercise fault conditions. Compare generated and counted events, and measure end-to-end latency externally.
13. **Document and re-verify.** Record the configuration, assumptions, measured values, and repeat the verification after any change that affects execution time or event rate.

**Conclusion**

Hardware interrupts give a PLC a bounded reaction time to physical events that a scan-based program cannot observe precisely. Their latency is the sum of filter, module, bus, dispatch, blocking, and interference terms, and their cost is the interference they impose on every lower-priority routine. Reliable designs keep handlers short, use hardware counters and latched captures for accuracy and high rates, defer processing to lower-priority routines through safe data exchange, size queues and buffers for worst-case bursts, monitor lost events and overruns, keep safety reactions out of standard handlers, and confirm the analytical timing by end-to-end measurement on the target hardware.

**Related Topics**

- Organization blocks and interrupt routines on Siemens CPUs
- Time and cyclic interrupts, including time-delay and time-of-day events
- Task priorities and scheduling, including rate-monotonic assignment and response-time analysis
- High-speed counters, encoder interfaces, and capture registers
- Registration, product tracking, and reject timing
- Interrupt latency measurement, jitter analysis, and worst-case execution time
- Process image partitions and peripheral I/O access
- Diagnostic interrupts, system diagnostics, and fault handling
- Isochronous mode and fieldbus-synchronized event timing
- Safety program execution and separation from the standard program