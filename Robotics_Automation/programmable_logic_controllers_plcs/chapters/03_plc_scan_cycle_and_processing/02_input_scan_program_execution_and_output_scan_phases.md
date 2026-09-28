## Input Scan, Program Execution, and Output Scan Phases

### Overview

The three core operational phases of the PLC scan cycle — input scan, program execution, and output scan — form a strict sequential process repeated continuously during RUN mode. Each phase has a distinct function, timing characteristic, and set of internal mechanisms that together determine how a PLC translates field conditions into control actions. Examining each phase in isolation clarifies exactly what the CPU is doing at each moment and why certain programming behaviors and constraints exist.

### Key Points

- Each of the three phases operates on a distinct data structure: physical I/O terminals, the input image table, the program logic itself, and the output image table.
- Program execution never directly touches physical I/O terminals during normal operation; it interacts exclusively with the image tables.
- The duration of each phase is influenced by different factors — input/output phase duration scales with I/O point count, while program execution duration scales with logic complexity.
- Some platforms allow selective bypass of the standard image-table behavior via immediate I/O instructions for time-critical applications.

### Phase 1: Input Scan

**Function:** Capture the current electrical state of all physical input points and store them in the input image table.

**Process Detail:**

1. The CPU sequentially (or in parallel, depending on backplane architecture) polls each installed input module
2. Each module reports the current state of its input channels — a single bit for digital inputs, or a converted numeric value for analog inputs
3. The CPU writes these values into the corresponding locations in the **input image table**, a reserved block of CPU memory mirroring the physical input configuration

**Digital vs. Analog Input Scan Timing:**

- Digital input scanning is typically very fast, since it involves reading simple bit states already latched by the input module's circuitry
- Analog input scanning can take measurably longer, since the module's Analog-to-Digital Converter (ADC) must complete a conversion cycle for each channel; some analog modules perform conversions continuously in the background and simply report the most recent value, while others perform conversion on-demand during the scan

[Inference] The exact input scan mechanism (whether analog conversion happens continuously in the background versus on-demand during the scan) is module and manufacturer-specific; system designers concerned with analog signal timing for fast-changing processes should consult the specific analog module's datasheet for its conversion time and update rate characteristics rather than assuming a particular behavior.

### Phase 2: Program Execution (Logic Solve)

**Function:** Execute the compiled user program, reading from the input image table and writing to the output image table and internal memory.

**Process Detail:**

1. The CPU begins at the first instruction of the main program routine (or the highest-priority task, on multitasking-capable platforms)
2. Instructions execute sequentially in the order they appear in the program — top-to-bottom and left-to-right for Ladder Diagram, or statement-by-statement for Structured Text
3. Called subroutines execute at the point they are invoked, then return control to the calling routine
4. All intermediate values — internal bits, timer/counter accumulators, calculated tag values — are updated as logic dictates
5. Values ultimately intended for physical outputs are written to the **output image table**, not directly to physical output terminals

**Execution Order Significance:** Because logic executes in a defined sequence within a single scan, a rung or statement can "see" the result of any earlier-executed logic within that same scan, but cannot see the result of logic that executes later until the following scan cycle.

```mermaid
flowchart TD
    A[Input Image Table - Snapshot] --> B[Rung/Statement 1]
    B --> C[Rung/Statement 2]
    C --> D[Rung/Statement 3]
    D --> E[...]
    E --> F[Output Image Table - Final Values]
```

**Program Organization Elements Commonly Involved:**

- **Main routine** — the primary logic sequence executed every scan
- **Subroutines** — reusable logic blocks called conditionally or unconditionally from the main routine or other subroutines
- **Function blocks** — encapsulated, reusable logic with defined inputs/outputs, commonly used for standardized functions like motor control or PID loops
- **Interrupt service routines** — logic triggered by specific hardware events (high-speed counter thresholds, timed interrupts) that can execute outside the normal sequential scan flow on platforms supporting this feature

### Phase 3: Output Scan

**Function:** Transfer the finalized values in the output image table to the physical output modules, actuating real-world field devices.

**Process Detail:**

1. Once program execution completes, the CPU reads the final state of every value in the output image table
2. These values are transmitted to the corresponding output modules over the backplane
3. Output modules then physically energize or de-energize their respective points — closing relay contacts, switching transistor outputs, or producing analog voltage/current signals

**Why Outputs Don't Change Mid-Logic:** Because outputs are only updated during this dedicated phase — after program execution fully completes — an output's physical state during a given scan reflects the *final* result of all logic affecting it in the *previous* completed scan, not any intermediate state that might have existed briefly during logic execution. This ensures outputs reflect a fully resolved, consistent logic state rather than a rapidly fluctuating mid-calculation value.

### Three-Phase Data Flow Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Scan Phase Data Flow (svg_diagram)</text>
<rect x="40" y="70" width="140" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" rx="4" />
<text x="110" y="95" text-anchor="middle" font-size="11">Physical Inputs</text>
<text x="110" y="112" text-anchor="middle" font-size="10">(Field Devices)</text>
<line x1="180" y1="100" x2="230" y2="100" stroke="#333" stroke-width="2" marker-end="url(#a1)" />
<rect x="230" y="70" width="140" height="60" fill="none" stroke="#2f855a" stroke-width="2" rx="4" />
<text x="300" y="95" text-anchor="middle" font-size="11">Input Image</text>
<text x="300" y="112" text-anchor="middle" font-size="10">Table</text>
<line x1="370" y1="100" x2="420" y2="100" stroke="#333" stroke-width="2" />
<rect x="420" y="70" width="140" height="60" fill="none" stroke="#b83280" stroke-width="2" rx="4" />
<text x="490" y="95" text-anchor="middle" font-size="11">Program Logic</text>
<text x="490" y="112" text-anchor="middle" font-size="10">Execution</text>
<line x1="490" y1="130" x2="490" y2="170" stroke="#333" stroke-width="2" />
<rect x="420" y="170" width="140" height="60" fill="none" stroke="#718096" stroke-width="2" rx="4" />
<text x="490" y="195" text-anchor="middle" font-size="11">Output Image</text>
<text x="490" y="212" text-anchor="middle" font-size="10">Table</text>
<line x1="420" y1="200" x2="180" y2="200" stroke="#333" stroke-width="2" />
<rect x="40" y="170" width="140" height="60" fill="none" stroke="#c05621" stroke-width="2" rx="4" />
<text x="110" y="195" text-anchor="middle" font-size="11">Physical Outputs</text>
<text x="110" y="212" text-anchor="middle" font-size="10">(Field Devices)</text>
</svg>

### Timing Comparison Across Phases

| Phase | Typical Relative Duration | Primary Scaling Factor |
| --- | --- | --- |
| Input Scan | Short to moderate | Number and type (digital/analog) of input points |
| Program Execution | Often the largest portion of total scan time | Program size and instruction complexity |
| Output Scan | Short to moderate | Number and type (digital/analog) of output points |

[Inference] In many typical applications, program execution consumes the largest share of total scan time, particularly for programs with extensive math operations, string handling, or large data structure manipulation; however, systems with very large analog I/O counts or extensive communication overhead can shift this balance, so actual phase-by-phase timing breakdowns should be measured using platform-specific diagnostic tools rather than assumed.

### Immediate I/O: The Exception to Standard Phase Behavior

Most IEC 61131-3 platforms provide special **immediate I/O instructions** that bypass the standard image-table update timing, allowing a specific instruction to read a physical input or write a physical output at the exact moment it executes within the program, rather than waiting for the next scheduled input or output scan phase.

**Use Cases:**

- Time-critical safety interlocks requiring the fastest possible response to a specific input condition
- Coordinating a specific output change precisely with another time-sensitive calculation mid-program

**Trade-offs:**

- Immediate I/O instructions typically take longer to execute than a standard image-table reference, since they must communicate directly with the module over the backplane at that exact instant rather than referencing already-available memory
- Overuse of immediate I/O can make program behavior harder to reason about, since it partially breaks the clean "snapshot" execution model that makes standard scan-based logic predictable

[Unverified] The specific instruction names, availability, and exact behavior of immediate I/O features vary by manufacturer and platform; not all PLC platforms offer this capability, and those that do may implement it differently, so its use should be confirmed against the specific platform's instruction set documentation.

### Practical Troubleshooting Implications

Understanding these three phases individually helps diagnose common field issues:

- **"The output didn't change when I expected"** — often traceable to output image table logic not yet being updated due to rung/logic ordering, or a delay of one full scan cycle before the change propagates
- **"The input seems to be missed sometimes"** — often related to very short-duration input pulses (shorter than one scan time) not being reliably captured during the input scan phase, which is why fast, transient signals often require dedicated high-speed input hardware rather than relying on standard scan-based input reading
- **Analog signal lag** — often traceable to the analog input module's own conversion time and update rate, which is independent of and in addition to the PLC's own input scan phase timing

### Conclusion

The input scan, program execution, and output scan phases together form the operational core of the PLC scan cycle, each governed by distinct mechanisms and timing characteristics. Input scan captures a snapshot of field conditions into the input image table; program execution processes that snapshot into calculated results in the output image table; and output scan commits those results to physical field devices. This structured, image-table-based approach underlies the predictable, deterministic behavior that makes PLCs suitable for reliable industrial control, while understanding its nuances — including exceptions like immediate I/O — is essential for both correct program design and effective troubleshooting.

**Related Topics**

- The PLC Scan Cycle Explained
- Central Processing Unit (CPU) Fundamentals
- High-Speed Counters and Interrupt-Driven Subroutines
- Edge Detection and One-Shot Instructions in Ladder Logic
- Digital and Analog Input Modules
- Scan Time Optimization Techniques