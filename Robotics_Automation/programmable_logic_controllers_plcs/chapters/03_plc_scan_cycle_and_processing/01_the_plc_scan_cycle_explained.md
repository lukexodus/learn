## The PLC Scan Cycle Explained

### Overview

The scan cycle is the fundamental, repeating execution loop that defines how a PLC operates. Every aspect of PLC behavior — from how quickly it responds to a field input change to how it handles internal timers and communication requests — stems from this cyclical process. A solid understanding of the scan cycle is foundational to writing correct, predictable control logic and diagnosing timing-related issues.

### Key Points

- The scan cycle consists of four repeating phases: input scan, program execution, output scan, and housekeeping/overhead.
- The CPU does not read inputs continuously in real time during logic execution; it reads them once per cycle into an input image table, meaning logic operates on a "snapshot" of inputs for that entire scan.
- Scan time — the total duration of one complete cycle — directly affects the system's responsiveness to changing field conditions.
- Understanding the scan cycle explains subtle but important behaviors, such as why a single input change might not be seen mid-scan, or why output changes do not take effect until the output scan phase.

### The Four Phases in Detail

```mermaid
flowchart LR
    A[1. Input Scan] --> B[2. Program Execution]
    B --> C[3. Output Scan]
    C --> D[4. Housekeeping/Overhead]
    D --> A
```

**Phase 1: Input Scan**

The CPU reads the electrical state of every physical input point connected to input modules and copies these values into an internal memory area called the **input image table** (also referred to as the input status file or process image input, depending on manufacturer terminology). This is effectively a snapshot — a single, fixed representation of all input states at that specific moment.

**Phase 2: Program Execution (Logic Solve)**

The CPU executes the user program — Ladder Diagram rungs, Structured Text statements, Function Block Diagram networks, or Sequential Function Chart steps — from the first instruction to the last, in the order determined by the program's organization (main routine, called subroutines, and configured task priorities on more advanced platforms). During this phase:

- The program reads values from the **input image table** (not directly from physical inputs)
- The program writes results to an **output image table** (not directly to physical outputs)
- Internal memory bits, timers, counters, and calculated tag values are updated as the logic dictates

**Phase 3: Output Scan**

The CPU copies the values now present in the output image table out to the physical output modules, energizing or de-energizing actual field devices such as motor starters, solenoids, and indicator lights.

**Phase 4: Housekeeping and Overhead**

The CPU performs internal tasks including:

- Watchdog timer reset (confirming normal scan completion within the configured maximum time)
- Communication servicing (responding to HMI polls, programming software connections, network protocol requests)
- Internal diagnostics and self-test routines
- Forced I/O processing, if any forces are active
- Preparation for the next scan cycle

### Why the Image Table Model Matters

Because logic operates exclusively on the input image table snapshot rather than live physical inputs, a critical behavioral consequence follows: **if a physical input changes state partway through program execution, that change will not be reflected in the current scan's logic evaluation.** The new state will only be captured at the beginning of the *next* scan's input phase.

**Practical Example:** Suppose a proximity sensor connected to input `I:1/0` changes from OFF to ON exactly midway through the CPU's logic execution phase. Any rung earlier in the program that already evaluated `I:1/0` in this scan used the OLD (OFF) value; any rung later in the same scan that also references `I:1/0` will still use that same OLD (OFF) value, because the input image table is not updated again until the next scan begins. Only on the following scan will the logic see the sensor's new ON state.

[Inference] This behavior is standard across traditional scan-based PLC architectures; however, some modern CPUs offer configurable "immediate I/O" instructions that bypass the image table and read/write physical I/O directly at a specific point in the program, which is an exception to this general rule and should be used deliberately and sparingly, as it can complicate program predictability if overused.

### Scan Time Components

$$T_{scan} = T_{input} + T_{logic} + T_{output} + T_{overhead}$$

| Component | Typical Influencing Factors |
| --- | --- |
| $T_{input}$ | Number of physical input points, module type (digital scans faster than analog conversion) |
| $T_{logic}$ | Program size, instruction complexity (math/string operations slower than simple boolean logic), number of active subroutines |
| $T_{output}$ | Number of physical output points |
| $T_{overhead}$ | Active communication connections, diagnostic routines, forced I/O handling |

[Inference] Typical total scan times for small-to-mid-sized programs commonly range from under a millisecond to a few tens of milliseconds, though this varies substantially based on program size, CPU model, and I/O configuration; actual scan time should always be measured using the programming software's built-in diagnostics rather than assumed from general figures.

### Scan Cycle Timing Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Scan Cycle Timeline (svg_diagram)</text>
<rect x="50" y="70" width="120" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="110" y="105" text-anchor="middle" font-size="11">Input Scan</text>
<rect x="170" y="70" width="220" height="60" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="280" y="105" text-anchor="middle" font-size="11">Program Execution</text>
<rect x="390" y="70" width="120" height="60" fill="none" stroke="#b83280" stroke-width="2" />
<text x="450" y="105" text-anchor="middle" font-size="11">Output Scan</text>
<rect x="510" y="70" width="140" height="60" fill="none" stroke="#718096" stroke-width="2" />
<text x="580" y="105" text-anchor="middle" font-size="11">Housekeeping</text>
<line x1="50" y1="150" x2="650" y2="150" stroke="#333" stroke-width="1" marker-end="url(#arrow)" />
<text x="350" y="170" text-anchor="middle" font-size="11">One Complete Scan Cycle</text>
<path d="M 650 190 Q 350 210 50 190" fill="none" stroke="#999" stroke-width="1.5" stroke-dasharray="4" />
<text x="350" y="205" text-anchor="middle" font-size="10" fill="#666">Cycle Repeats</text>
</svg>

### Scan Cycle Impact on Program Design Practices

Understanding the scan cycle explains several common PLC programming conventions:

- **One-shot/edge-triggered instructions** (rising edge, falling edge detection) exist specifically to detect a single transition between one scan and the next, since without them, a rung condition that remains TRUE across many consecutive scans would re-trigger its action every single scan rather than once per transition
- **Latching logic** (seal-in circuits) is required for outputs that must remain energized after a momentary input (like a push-button) returns to its OFF state, since the output image table does not inherently "remember" a momentary condition across scans without explicit latching logic
- **Placement order of rungs/logic matters** in platforms that execute logic strictly top-to-bottom (or left-to-right, depending on convention), since a later rung can reference a value calculated by an earlier rung within the *same* scan, while a rung positioned earlier cannot see a value calculated by a rung positioned later until the *next* scan

### Example: Rung Order Dependency

Consider two rungs in a Ladder Diagram program, executed in this order:

**Rung 1:** `Sensor_Input` → sets `Internal_Flag`

**Rung 2:** `Internal_Flag` → energizes `Output_Coil`

Because Rung 1 executes before Rung 2 within the same scan, `Output_Coil` will correctly energize in the **same scan cycle** that `Sensor_Input` first goes true, since `Internal_Flag` is already updated by the time Rung 2 evaluates it.

If the rung order were reversed — Rung 2 (referencing `Internal_Flag`) placed before Rung 1 (which sets `Internal_Flag`) — then `Output_Coil` would lag behind by exactly one scan cycle, since Rung 2 would evaluate the *old* value of `Internal_Flag` from the previous scan before Rung 1 updates it later in the current scan.

[Inference] This one-scan lag behavior is characteristic of traditional sequential top-to-bottom Ladder Logic execution; platforms or configurations using different execution models (e.g., certain Function Block Diagram execution orders, or explicitly configured parallel task execution) may behave differently, so this specific example assumes conventional single-task Ladder Logic execution.

### Task-Based and Multitasking Considerations

Many modern CPUs support multiple **tasks** with configurable execution priority and triggering conditions (continuous, periodic, or event-based), rather than a single monolithic scan:

- **Continuous task** — runs repeatedly whenever CPU time is available, forming the baseline scan cycle behavior described above
- **Periodic task** — executes at a fixed, configured time interval (e.g., every 10 ms), useful for logic requiring consistent timing independent of the main continuous task's variable scan time
- **Event task** — triggered by a specific condition (e.g., a high-speed input transition) rather than running on a fixed schedule

[Unverified] The availability, naming, and configuration options for task types vary significantly across manufacturers and CPU model tiers; not all PLCs support multitasking, and those that do may implement priority and preemption behavior differently, so multitasking behavior should be verified against the specific platform's programming manual before being relied upon in a design.

### Conclusion

The scan cycle — input scan, program execution, output scan, and housekeeping — forms the operational heartbeat of every PLC. Its image-table-based, snapshot-driven execution model explains fundamental programming behaviors such as one-scan input lag, the need for edge-detection and latching instructions, and the importance of rung/logic ordering. A thorough understanding of this cycle is essential not only for writing correct control logic but also for diagnosing subtle timing-related bugs that arise from misunderstanding how and when the CPU actually reads and writes physical I/O.

**Related Topics**

- Central Processing Unit (CPU) Fundamentals
- Input/Output Image Tables and Immediate I/O Instructions
- Edge Detection and One-Shot Instructions in Ladder Logic
- Task Configuration: Continuous, Periodic, and Event-Driven Execution
- Timers and Counters in PLC Programming
- Scan Time Optimization Techniques