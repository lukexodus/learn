## Interrupts and Immediate I/O Updates

### Overview

While the standard scan cycle model provides predictable, image-table-based execution, many applications require faster or more precisely timed responses than the normal cyclic scan can guarantee. Interrupts and immediate I/O updates are two mechanisms that allow a PLC to deviate from strict sequential scan behavior — either by reacting instantly to a specific triggering event or by reading/writing physical I/O at a precise point within the program, bypassing the standard image-table timing.

### Key Points

- **Interrupts** temporarily suspend normal scan execution to run a dedicated interrupt service routine (ISR) in response to a specific triggering event, then return control to the point where normal execution was interrupted.
- **Immediate I/O instructions** allow a specific point in the program to read a physical input or write a physical output directly, without waiting for the standard input scan or output scan phase.
- Both mechanisms trade some of the scan cycle's inherent predictability for improved responsiveness to time-critical conditions.
- Overuse of either mechanism can complicate program behavior and make timing analysis more difficult, so they are generally reserved for situations where the standard scan cycle genuinely cannot meet timing requirements.

### Types of Interrupts

**Time-Based (Periodic) Interrupts**

Triggered at a fixed, configured time interval (e.g., every 5 ms), independent of the main continuous task's variable scan time. Commonly used for:

- PID control loops requiring consistent, predictable sample timing
- Data logging or calculations that must occur at a guaranteed regular interval regardless of main program scan time variability

**I/O Event Interrupts**

Triggered by a specific physical input transition (e.g., a rising edge on a designated input point), executing an interrupt service routine immediately upon detection rather than waiting for the next scheduled input scan. Commonly used for:

- Fast-moving part detection in high-speed packaging or sorting applications
- Immediate response to a safety-related input condition where standard scan-based response would be too slow [Inference] though genuine safety-critical response typically requires certified safety-rated hardware rather than standard interrupt logic alone, as discussed in functional safety standards

**High-Speed Counter (HSC) Interrupts**

Triggered when a dedicated high-speed counter reaches a configured preset value, commonly used for:

- Precise position-based triggering in motion applications (e.g., triggering a mechanism exactly when an encoder reaches a specific count)
- Batch or production counting applications requiring accurate counting faster than standard scan-based counting could reliably achieve

**Communication/Fault Interrupts**

Triggered by specific communication events or internal fault conditions, allowing the program to react immediately to conditions such as a detected module fault or a specific incoming network message, depending on platform capability.

```mermaid
flowchart TD
    A[Interrupt Types] --> B[Time-Based/Periodic]
    A --> C[I/O Event-Triggered]
    A --> D[High-Speed Counter Preset]
    A --> E[Communication/Fault Event]
    B --> B1[PID Loop Timing]
    C --> C1[Fast Part Detection]
    D --> D1[Position-Based Triggering]
    E --> E1[Module Fault Response]
```

### Interrupt Execution Flow

When a configured interrupt condition occurs, the CPU temporarily suspends whatever it is currently executing in the main continuous task, executes the dedicated interrupt service routine (ISR) from start to finish, and then resumes the main task exactly where it left off.

```mermaid
flowchart LR
    A[Main Continuous Task Executing] --> B{Interrupt Condition Occurs}
    B -->|Yes| C[Suspend Main Task]
    C --> D[Execute Interrupt Service Routine]
    D --> E[Resume Main Task at Suspension Point]
    B -->|No| A
    E --> A
```

[Inference] The exact preemption behavior — whether an interrupt can itself be interrupted by a higher-priority interrupt, and how multiple simultaneously pending interrupts are prioritized and queued — varies significantly by manufacturer and CPU model; platforms with more sophisticated real-time operating system foundations generally offer more configurable priority schemes than simpler embedded architectures. Specific behavior should be confirmed against the platform's programming manual.

### Interrupt Service Routine (ISR) Design Considerations

- **Keep ISRs short** — since the main task is suspended for the ISR's entire duration, a lengthy ISR delays the main task's resumption and can itself distort the main task's effective scan time, partially undermining the predictability the main scan cycle otherwise provides
- **Avoid complex logic in ISRs** — extensive branching, math operations, or communication calls within an ISR increase both its execution time and the difficulty of verifying its worst-case timing behavior
- **Consider re-entrancy and shared data access** — since an ISR can interrupt the main task at an arbitrary point, careful attention is needed regarding any data shared between the main task and the ISR to avoid inconsistent or partially updated values being read by one routine while the other is mid-update, a concern conceptually similar to race conditions in general software engineering

[Unverified] The extent to which a given platform provides built-in protections against such shared-data race conditions (versus requiring the programmer to manually manage this risk) varies by manufacturer and should be confirmed against platform-specific documentation and best-practice guidance.

### Immediate I/O Updates

**Immediate I/O instructions** allow a specific point within the program to bypass the standard input/output image table timing, reading a physical input's current state or writing a physical output's new state at that exact instant during program execution, rather than waiting for the scheduled input scan or output scan phase.

**Common Naming Conventions (platform-dependent):**

- Some platforms use terms like "Immediate Input" (IIN) and "Immediate Output" (IOT) instructions
- Others integrate immediate I/O behavior into specific high-speed or motion-related function blocks rather than as standalone generic instructions

[Unverified] Exact instruction names, availability, and behavioral nuances vary substantially across manufacturers; not all platforms offer generic immediate I/O instructions, and those that do may restrict them to certain module types or communication configurations, so availability should be verified against the specific platform's instruction set reference.

### Immediate I/O vs. Standard Scan-Based I/O

| Aspect | Standard Scan-Based I/O | Immediate I/O |
| --- | --- | --- |
| Timing | Updated once per scan (input/output scan phase) | Updated at the exact instant the instruction executes |
| Execution Speed | Fast — simple memory reference to image table | Slower — direct backplane communication at that instant |
| Predictability | Highly predictable, consistent with overall scan model | Can complicate timing analysis if overused |
| Typical Use Case | The vast majority of standard control logic | Specific time-critical points requiring faster-than-scan response |

### Example: When to Use Immediate I/O vs. an Interrupt

**Scenario:** A high-speed conveyor sorting application must trigger a diverter gate output within 2 ms of a specific photo-eye sensor detecting a part, and the application's measured maximum scan time is 15 ms.

**Analysis:**

- Standard scan-based logic (reading the photo-eye via the input image table and writing the diverter output via the output image table) would be too slow, since a full scan cycle could introduce up to 15 ms of latency before the output actually changes
- An **I/O event interrupt** triggered directly by the photo-eye sensor's transition, with an ISR that immediately sets the diverter output (potentially using an immediate output instruction within that ISR for further speed), would provide a much faster and more consistent response than waiting for the next scheduled scan cycle
- [Inference] Whether an interrupt-based approach alone is sufficient, or whether truly hard real-time requirements would necessitate dedicated high-speed motion or specialty hardware entirely independent of the main CPU's scan cycle, depends on the specific timing tolerance and reliability requirements of the sorting application, and should be evaluated against the platform's documented interrupt latency specifications rather than assumed

### Interrupt Latency Considerations

**Interrupt latency** refers to the delay between when a triggering condition occurs and when the corresponding ISR actually begins executing. This latency is not zero, even for hardware-triggered interrupts, due to:

- Internal hardware detection and signal propagation delay
- Any currently executing instruction typically being allowed to complete before the interrupt is serviced (rather than being abruptly halted mid-instruction)
- Potential queuing delay if a higher-priority interrupt or the same interrupt is already being serviced

[Unverified] Specific interrupt latency figures are highly platform and configuration-dependent, and manufacturers may or may not publish detailed worst-case latency specifications; applications with genuinely stringent timing requirements should consult the specific CPU's technical specifications and, where necessary, conduct empirical latency testing rather than relying on general assumptions about interrupt responsiveness.

### Immediate I/O and Interrupt Interaction Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Interrupt-Driven Immediate Output (svg_diagram)</text>
<rect x="40" y="70" width="200" height="50" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="140" y="100" text-anchor="middle" font-size="11">Main Continuous Task</text>
<rect x="280" y="70" width="150" height="50" fill="none" stroke="#c53030" stroke-width="2" />
<text x="355" y="95" text-anchor="middle" font-size="10">Sensor Transition</text>
<text x="355" y="110" text-anchor="middle" font-size="10">Triggers Interrupt</text>
<line x1="240" y1="95" x2="280" y2="95" stroke="#333" stroke-width="2" />
<rect x="470" y="70" width="190" height="50" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="565" y="95" text-anchor="middle" font-size="10">ISR: Immediate Output</text>
<text x="565" y="110" text-anchor="middle" font-size="10">Sets Diverter Gate</text>
<line x1="430" y1="95" x2="470" y2="95" stroke="#333" stroke-width="2" />
<line x1="565" y1="120" x2="565" y2="150" stroke="#333" stroke-width="1.5" stroke-dasharray="3" />
<text x="565" y="170" text-anchor="middle" font-size="10">Returns to Main Task</text>
</svg>

### Practical Guidance on Appropriate Use

- Reserve interrupts and immediate I/O for genuinely time-critical situations where standard scan-based timing has been measured and confirmed insufficient, rather than applying them broadly as a default programming style
- Keep interrupt service routines as short and simple as reasonably possible to minimize their impact on main task timing
- Document interrupt and immediate I/O usage clearly within the program, since these mechanisms introduce non-obvious execution flow that can complicate troubleshooting for engineers unfamiliar with the specific design
- For genuinely safety-critical fast-response requirements, evaluate whether certified safety-rated hardware and Safety Instrumented System architecture is more appropriate than relying on standard interrupt or immediate I/O mechanisms alone

### Conclusion

Interrupts and immediate I/O updates provide essential mechanisms for addressing timing requirements that exceed what the standard scan cycle can reliably guarantee, from precise position-based triggering to sub-scan-time output response. However, both mechanisms introduce complexity and reduce the inherent predictability of the standard image-table scan model, making them tools to be applied deliberately and sparingly, backed by measured timing analysis, rather than default programming techniques for general application logic.

**Related Topics**

- The PLC Scan Cycle Explained
- Scan Time and Its Impact on Control Performance
- High-Speed Counters and Encoder Interfacing
- Task Configuration: Continuous, Periodic, and Event-Driven Execution
- Watchdog Timers and Fault Detection
- Safety Instrumented Systems and Functional Safety Standards