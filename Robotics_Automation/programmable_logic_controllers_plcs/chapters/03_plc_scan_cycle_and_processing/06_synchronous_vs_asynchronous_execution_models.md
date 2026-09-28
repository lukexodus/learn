## Synchronous vs Asynchronous Execution Models

### Overview

PLC program execution can follow either a synchronous or asynchronous model, each governing how logic timing relates to the physical scan cycle and to other concurrently running program elements. Understanding this distinction clarifies why some platforms offer strictly deterministic single-task execution while others support multiple independently timed tasks running in parallel, and helps engineers select the appropriate execution structure for a given control application.

### Key Points

- **Synchronous execution** ties all logic processing to a single, unified scan cycle, where every instruction executes in a fixed, predictable sequence relative to the same input/output image table update.
- **Asynchronous execution** allows multiple tasks to run with independent timing — different priorities, trigger conditions, or execution rates — potentially interrupting or interleaving with one another rather than following one single sequential flow.
- Most modern PLC platforms support a hybrid model: a primary synchronous continuous task combined with optional asynchronous periodic or event-driven tasks.
- Choosing between synchronous-only and multitasking asynchronous designs involves trade-offs between simplicity/predictability and responsiveness/flexibility.

### Synchronous Execution Model

In a purely synchronous model, all program logic executes within a single, continuously repeating scan cycle. Every instruction runs in a fixed order, once per scan, referencing the same input image table snapshot and contributing to the same output image table before the next scan begins.

**Characteristics:**

- **Deterministic ordering** — the same sequence of instructions executes in the same order every single scan, making program behavior highly predictable and straightforward to reason about
- **Single timing domain** — there is only one scan time to consider; all logic shares the same effective sample rate
- **Simplicity** — easier to design, test, and troubleshoot, since there is no need to consider interactions between separately timed program elements

```mermaid
flowchart LR
    A[Input Scan] --> B[Sequential Logic Execution - Single Task]
    B --> C[Output Scan]
    C --> D[Housekeeping]
    D --> A
```

**Limitation:** Because all logic shares a single scan time, a synchronous-only model cannot easily accommodate situations requiring different timing needs simultaneously — for example, a fast PID control loop needing a consistent 5 ms sample rate alongside slower, less time-critical logic such as HMI data preparation that would be fine executing at whatever the overall (possibly variable and longer) main scan time happens to be.

### Asynchronous (Multitasking) Execution Model

Many modern CPUs support multiple independently configured **tasks**, each with its own trigger condition and execution priority, running somewhat independently of one another rather than as a single unified sequential flow.

**Common Task Types:**

- **Continuous task** — executes repeatedly whenever CPU processing time is available, forming a baseline similar to the traditional synchronous scan, but now potentially interrupted by higher-priority tasks
- **Periodic task** — executes at a fixed, configured time interval (e.g., every 10 ms), regardless of what the continuous task is currently doing, preempting it as needed to maintain its guaranteed timing
- **Event task** — triggered by a specific condition (a designated input transition, a high-speed counter preset, a communication event) rather than running on a fixed schedule, executing immediately when its trigger condition occurs

```mermaid
flowchart TD
    A[CPU Task Scheduler] --> B[Continuous Task - Lowest Priority]
    A --> C[Periodic Task - Fixed Interval]
    A --> D[Event Task - Triggered by Condition]
    C -->|Preempts When Due| B
    D -->|Preempts When Triggered| B
    D -->|May Preempt| C
```

[Inference] The specific preemption rules — whether a periodic task can interrupt an in-progress event task, how simultaneously due tasks are prioritized relative to one another, and whether task priority is fixed or configurable — vary considerably across manufacturers and CPU model tiers. Platforms built on more sophisticated real-time operating system foundations generally provide more granular, configurable priority and preemption behavior than simpler embedded architectures, so exact behavior should be verified against the specific platform's task configuration documentation.

### Synchronous vs. Asynchronous Comparison

| Attribute | Synchronous (Single Task) | Asynchronous (Multitasking) |
| --- | --- | --- |
| Timing Predictability | Very high — one scan time governs everything | More complex — each task has its own timing, tasks can interact |
| Design Complexity | Lower | Higher — requires careful task priority and shared-data planning |
| Suitability for Mixed Timing Needs | Poor — all logic shares one scan time | Good — different logic can run at appropriately different rates |
| Risk of Shared-Data Conflicts | Minimal (single sequential flow) | Present — requires careful design around data shared between tasks |
| Typical Application Fit | Small to moderate machines with uniform timing needs | Complex systems with mixed fast/slow control requirements |

### Shared Data Considerations in Multitasking

When multiple tasks run asynchronously relative to one another, particular care is needed regarding data shared between tasks, since a value being read by one task could be in a partially updated state if another task is modifying it concurrently — conceptually similar to race conditions encountered in general concurrent software engineering.

**Common Mitigation Approaches:**

- Minimizing data shared across multiple tasks where practical, keeping each task's critical calculations as self-contained as possible
- Using platform-specific mechanisms (where available) designed to ensure atomic or consistent data access across task boundaries
- Carefully documenting which tags are shared across tasks and reviewing this interaction deliberately during program design and testing, rather than treating multitasking data sharing as a trivial extension of single-task programming habits

[Unverified] The specific tools, instructions, or built-in protections a given platform provides for managing cross-task data consistency vary significantly by manufacturer; some platforms provide relatively little built-in protection, placing the responsibility largely on the programmer's design discipline, while others may offer more structured mechanisms. This should be confirmed against the specific platform's programming manual and best-practice guidance before undertaking a complex multitasking design.

### Example: Hybrid Execution Design

A packaging machine application might combine both models in practice:

- **Continuous task** — handles general machine sequencing logic, HMI data preparation, and non-time-critical alarm monitoring, running at whatever variable scan time results from its logic complexity and current communication load
- **Periodic task (10 ms)** — handles a PID-based tension control loop for a web-fed material, requiring consistent sample timing that the variable continuous task scan time could not reliably guarantee
- **Event task (triggered by photo-eye input)** — handles time-critical diverter gate actuation for high-speed product sorting, responding immediately to the sensor transition rather than waiting for either the continuous or periodic task's next scheduled execution

```mermaid
flowchart TD
    A[Packaging Machine Application] --> B[Continuous Task]
    A --> C[Periodic Task - 10ms]
    A --> D[Event Task - Photo-Eye Trigger]
    B --> B1[General Sequencing, HMI Prep, Alarms]
    C --> C1[Tension Control PID Loop]
    D --> D1[Diverter Gate Actuation]
```

[Inference] This kind of hybrid task allocation is a common real-world design pattern for applications with genuinely mixed timing requirements; however, the specific decision of which logic belongs in which task type requires careful analysis of each function's actual timing tolerance, and over-segmenting simple applications into unnecessary multiple tasks can introduce complexity without meaningful benefit if the underlying timing requirements do not actually demand it.

### Execution Model Selection Guidance (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Choosing an Execution Model (svg_diagram)</text>
<rect x="60" y="60" width="260" height="140" fill="none" stroke="#2b6cb0" stroke-width="2" rx="6" />
<text x="190" y="85" text-anchor="middle" font-size="12" font-weight="bold">Synchronous (Single Task)</text>
<text x="190" y="110" text-anchor="middle" font-size="10">Uniform timing needs</text>
<text x="190" y="130" text-anchor="middle" font-size="10">Simpler troubleshooting</text>
<text x="190" y="150" text-anchor="middle" font-size="10">Small-to-moderate machines</text>
<rect x="380" y="60" width="260" height="140" fill="none" stroke="#2f855a" stroke-width="2" rx="6" />
<text x="510" y="85" text-anchor="middle" font-size="12" font-weight="bold">Asynchronous (Multitask)</text>
<text x="510" y="110" text-anchor="middle" font-size="10">Mixed fast/slow needs</text>
<text x="510" y="130" text-anchor="middle" font-size="10">PID loops, event response</text>
<text x="510" y="150" text-anchor="middle" font-size="10">Complex, larger systems</text>
</svg>

### Practical Decision Guidance

- Default to a **synchronous, single-task design** for straightforward applications where all logic reasonably shares similar timing tolerances, prioritizing simplicity and ease of troubleshooting
- Introduce **asynchronous multitasking** only when a specific, identified timing requirement (a control loop needing consistent sample timing, an event needing faster-than-scan response) genuinely cannot be met by the standard continuous task alone
- When multitasking is used, invest deliberate design effort in managing cross-task shared data and documenting task interactions clearly, since these interactions are a common source of subtle, hard-to-diagnose bugs if not carefully considered
- Verify the specific task configuration options, priority behavior, and any built-in data consistency protections offered by the specific platform being used, since these details vary meaningfully across manufacturers

### Conclusion

Synchronous execution provides a simple, highly predictable single-scan-cycle model well suited to applications with uniform timing needs, while asynchronous multitasking execution offers the flexibility to accommodate mixed fast and slow control requirements within a single CPU, at the cost of increased design complexity and the need for careful management of cross-task data interactions. Most modern PLC platforms support a hybrid approach, and selecting the appropriate execution structure — and correctly allocating specific logic to the appropriate task type — is a key architectural decision in control system design for applications with non-uniform timing demands.

**Related Topics**

- The PLC Scan Cycle Explained
- Interrupts and Immediate I/O Updates
- Scan Time and Its Impact on Control Performance
- PID Control Loop Fundamentals in PLC Programming
- Task Configuration: Continuous, Periodic, and Event-Driven Execution
- Watchdog Timers and Fault Detection