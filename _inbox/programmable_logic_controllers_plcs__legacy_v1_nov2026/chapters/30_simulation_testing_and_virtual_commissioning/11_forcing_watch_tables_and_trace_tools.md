## Forcing, Watch Tables, and Trace Tools


### Overview

Forcing, watch tables, and trace tools are the three core online diagnostic and test instruments in a PLC engineering environment. They let an engineer observe and influence a running program (on real hardware or in a simulator) without changing the logic.

| Tool | Primary purpose | Direction | Time resolution | Typical risk |
| --- | --- | --- | --- | --- |
| Watch table (variable table, watch window, data monitor) | Observe and optionally modify tag values | Read / write | Snapshot or periodic refresh, typically 100 ms to several hundred ms (software-dependent) | Writes can be overwritten by the program on the next scan |
| Force | Override a value persistently, independent of program logic | Write (persistent) | Applied every scan | Bypasses interlocks and can persist after the test |
| Trace (trend, scope, data trace) | Record values over time with a trigger | Read | Per scan or per task cycle (sometimes faster on motion/high-speed tasks) | Limited memory; sampling can miss events shorter than one cycle |

**Key Points**

- **Watch tables** answer "what is the value now?"
- **Forcing** answers "what if this signal were stuck at this value?"
- **Trace** answers "what happened, and exactly when?"
- In simulation and virtual commissioning, all three are used to inject stimuli, verify sequences, and measure timing before the program meets physical equipment.
- Terminology and capabilities differ between vendors and firmware versions. Always consult the documentation for the specific CPU and engineering software in use.

### Where These Tools Fit in the Test Lifecycle

```mermaid
flowchart TD
    A[Write / modify PLC logic] --> B[Download to simulator or test CPU]
    B --> C[Create watch tables for test points]
    C --> D[Apply stimuli: modify values or force I/O]
    D --> E[Observe behaviour in watch table]
    E --> F{Timing or transient behaviour in question?}
    F -- Yes --> G[Configure trace: signals, trigger, sample rate]
    G --> H[Run test and capture trace]
    H --> I[Analyse timing, export evidence]
    F -- No --> I
    I --> J{Pass criteria met?}
    J -- No --> A
    J -- Yes --> K[Remove all forces and test values]
    K --> L[Document results and archive project]
```

### Core Concept: Scan Cycle Interaction

A conventional PLC executes a repeating scan cycle. Understanding where each tool acts on this cycle explains most of their behaviour.

1. **Input update:** physical inputs are copied into the input process image.
2. **Program execution:** logic reads the input image and writes to memory and the output image.
3. **Output update:** the output image is written to the physical outputs.
4. **Communications and housekeeping:** online tools are serviced here or in a background task, typically asynchronously to the program scan.

- **Modify/write** operations from a watch table are applied at a defined point in the cycle. The program may then overwrite the value in the same or the next scan.
- **Forces** are re-applied every cycle, so the program cannot override them. For inputs the forced value replaces the real signal state seen by the logic. For outputs the forced value replaces what the logic computed before reaching the physical terminal.
- **Trace** samples at a defined point (for example at the end of each program cycle), so its resolution is limited by the scan or task cycle time.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 320" width="860" height="320" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Forcing and Monitoring Points in the Scan Cycle (svg_diagram)</title>
<text x="430" y="24" text-anchor="middle" font-size="16" font-weight="bold">Forcing and Monitoring Points in the Scan Cycle (svg_diagram)</text>
<rect x="20" y="110" width="120" height="60" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="2" />
<text x="80" y="136" text-anchor="middle">Physical</text>
<text x="80" y="154" text-anchor="middle">Inputs</text>
<rect x="190" y="110" width="120" height="60" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="2" />
<text x="250" y="136" text-anchor="middle">Input</text>
<text x="250" y="154" text-anchor="middle">Image</text>
<rect x="360" y="110" width="140" height="60" fill="#e6f4ea" stroke="#1e6b34" stroke-width="2" />
<text x="430" y="136" text-anchor="middle">Program</text>
<text x="430" y="154" text-anchor="middle">Execution</text>
<rect x="550" y="110" width="120" height="60" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="2" />
<text x="610" y="136" text-anchor="middle">Output</text>
<text x="610" y="154" text-anchor="middle">Image</text>
<rect x="720" y="110" width="120" height="60" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="2" />
<text x="780" y="136" text-anchor="middle">Physical</text>
<text x="780" y="154" text-anchor="middle">Outputs</text>
<line x1="140" y1="140" x2="190" y2="140" stroke="#333" stroke-width="2" />
<line x1="310" y1="140" x2="360" y2="140" stroke="#333" stroke-width="2" />
<line x1="500" y1="140" x2="550" y2="140" stroke="#333" stroke-width="2" />
<line x1="670" y1="140" x2="720" y2="140" stroke="#333" stroke-width="2" />
<rect x="150" y="60" width="80" height="34" fill="#fde8e8" stroke="#b00020" stroke-width="2" />
<text x="190" y="82" text-anchor="middle" fill="#b00020">Input force</text>
<line x1="190" y1="94" x2="170" y2="140" stroke="#b00020" stroke-width="2" stroke-dasharray="4 3" />
<rect x="680" y="60" width="90" height="34" fill="#fde8e8" stroke="#b00020" stroke-width="2" />
<text x="725" y="82" text-anchor="middle" fill="#b00020">Output force</text>
<line x1="725" y1="94" x2="700" y2="140" stroke="#b00020" stroke-width="2" stroke-dasharray="4 3" />
<rect x="340" y="200" width="180" height="40" fill="#fff4d6" stroke="#8a6d00" stroke-width="2" />
<text x="430" y="224" text-anchor="middle" fill="#6b5400">Watch table read / modify</text>
<line x1="430" y1="200" x2="430" y2="170" stroke="#8a6d00" stroke-width="2" />
<rect x="340" y="258" width="180" height="40" fill="#efe6fa" stroke="#5b2a91" stroke-width="2" />
<text x="430" y="282" text-anchor="middle" fill="#42207a">Trace sample point (per cycle)</text>
<line x1="520" y1="278" x2="570" y2="278" stroke="#5b2a91" stroke-width="2" />
<line x1="570" y1="278" x2="570" y2="170" stroke="#5b2a91" stroke-width="2" stroke-dasharray="4 3" />
<text x="20" y="300" font-size="11" fill="#555">Exact application points vary by vendor, CPU family, and firmware.</text>
</svg>

### Watch Tables

#### Definition and Purpose

A **watch table** is a user-defined list of tags (variables, addresses, or symbols) that the engineering software reads from the controller and displays. Depending on the vendor it is called a *watch table* or *monitor table* (Siemens TIA Portal), *watch list* (CODESYS), *watch window* or *data monitor* (Mitsubishi, Omron, Rockwell Quick Watch), or *variable table* (older Siemens STEP 7).

Typical uses include the following.

- Verifying that inputs and outputs map to the expected addresses.
- Exercising logic by setting values and observing the response.
- Monitoring process values such as setpoints, actual values, and statuses during commissioning.
- Comparing the current value with a stored start value or snapshot.
- Building reusable test benches for acceptance testing.

#### Typical Table Structure

| Column | Meaning |
| --- | --- |
| Name / Symbol | Symbolic tag name |
| Address | Absolute address (for example `%I0.0`, `%MW10`, `DB1.DBX0.0`) |
| Display format | Bool, Dec, Hex, Binary, Float, String, Time |
| Monitor value | Live value read from the controller |
| Modify value | Value the user wants to write |
| Modify (checkbox) | Selects which rows are written when a modify command is issued |
| Comment | Test note or expected behaviour |

#### Monitoring and Modifying Modes

- **Monitor once (snapshot):** a single read of all rows, useful when the exact moment of observation does not matter.
- **Monitor continuously:** cyclic refresh with a rate set by the tool and communication load.
- **Modify once:** the modify value is written one time. If logic writes the same tag, the program value takes over again.
- **Modify continuously / at trigger point:** values are written every cycle or at a chosen point in the cycle (for example start or end of scan). Some platforms offer a choice of trigger point such as cycle start, cycle end, or transition to STOP.
- **Modify in STOP:** some controllers allow writing outputs while the CPU is stopped, which is useful for wiring checks ("output test").

Important behavioural distinction:

> A watch table *modify* does not guarantee that the value persists. A *force* does.

#### Example: Watch Table for a Conveyor Start/Stop Test

**Example**

| Name | Address | Format | Monitor value | Modify value | Comment |
| --- | --- | --- | --- | --- | --- |
| StartPB | `%I0.0` | Bool | FALSE | TRUE | Momentary start |
| StopPB_NC | `%I0.1` | Bool | TRUE | FALSE | Normally closed stop, FALSE = pressed |
| EStopOK | `%I0.2` | Bool | TRUE |  | Must stay TRUE |
| MotorRun | `%Q0.0` | Bool | FALSE |  | Expect TRUE after start |
| RunTimer_ET | `%MD20` | Time | T#0ms |  | Elapsed time of the run timer |
| FaultCode | `%MW30` | Dec | 0 |  | Expect 0 in normal operation |

Test procedure:

1. Confirm `EStopOK = TRUE` and `StopPB_NC = TRUE`.
2. Modify `StartPB` to TRUE, then back to FALSE after approximately one second.
3. Observe `MotorRun` becomes TRUE and `RunTimer_ET` begins counting.
4. Modify `StopPB_NC` to FALSE and confirm `MotorRun` drops.
5. Record results in the comment column or an external test sheet.

#### Organizing Watch Tables

- Create one table per function or test scenario (for example "Start-up Sequence", "Alarm Tests", "Analog Scaling") rather than a single large table.
- Use symbolic names and keep absolute addresses visible for traceability.
- Group inputs, internal states, and outputs in consistent order.
- Store watch tables in the project so they are archived with the program and reusable across test sessions.
- Use consistent display formats. Float values displayed as hexadecimal are a frequent source of confusion.

#### Limitations

- **Refresh rate vs. scan time:** the display may miss values that change within a single scan or between refreshes.
- **Asynchronous reading:** tags in one table may be read at slightly different instants, so related values might not be a coherent snapshot of the same scan. Some platforms offer consistent reading within a single request, but this is version-dependent.
- **Optimized data blocks:** in some Siemens CPUs, optimized blocks have no fixed absolute address, so symbolic access is required, and the tag must be accessible from HMI/OPC UA/online tools to be visible. [Inference: other vendors with symbolic-only access have analogous constraints.]
- **Access rights:** protection levels or passwords may block write access.

### Forcing

#### Definition

**Forcing** assigns a fixed value to an input or output that the controller applies on every cycle, overriding both the physical signal and the program's logic for that point. Forcing is different from writing a value, because a written value can be overwritten by the next scan, while a forced value cannot.

#### What Can Be Forced

Capabilities differ by platform, so verify them for the specific controller.

| Platform (examples) | Forcing capability (summary) |
| --- | --- |
| Siemens S7-1200 / S7-1500 | Force table focused on peripheral I/O addresses (for example `%I0.0:P`, `%Q0.0:P`). Other memory areas are generally modified through watch tables rather than forced. |
| Siemens S7-300/400 | Variable table "force" function for inputs/outputs and other areas depending on CPU. |
| Rockwell Logix 5000 | I/O tags (including aliases to I/O, and produced/consumed tags where supported) can be forced. Force enable/disable is a controller-level operation. Non-I/O tags are typically changed by logic or data monitor writes. |
| CODESYS-based | "Force Values" function writes a value that is held until released, applicable to variables in the online view. |
| Mitsubishi (GX Works) | Forced ON/OFF for devices through device test functions. |
| Omron (Sysmac Studio) | Forced refreshing of I/O and variables, with set/reset behaviour. |

[Unverified] Exact scope (which memory areas, whether fail-safe I/O is excluded, whether forces survive power cycles) varies between firmware versions. Consult the manufacturer's current documentation before relying on any behaviour.

#### Force Lifecycle

1. **Define:** enter the force value in the force table or I/O tag.
2. **Enable:** a master enable may be needed (for example Rockwell "Enable All Forces"). Some platforms apply a force immediately once started.
3. **Active:** the controller applies the force every cycle. Most controllers indicate this with a dedicated LED, status flag, or an online icon.
4. **Remove:** the force is explicitly removed. On many platforms forces persist through mode changes and, in some cases, power cycles, so removal is a manual responsibility.

#### Typical Workflow in a Simulator

In a software simulator (for example a PLC simulation runtime combined with a simulation table), the simulator often provides its own mechanism to set input values. These act as the external process "driving" the inputs and are conceptually separate from a force. Use each tool for its intended role.

- **Simulation table / virtual I/O panel:** emulates the field device (sensor, push-button).
- **Force:** overrides a signal to test an abnormal condition regardless of what the emulated field device is doing.
- **Watch table:** observes results and sets internal parameters.

#### Fault Injection Examples

**Example**

Scenario: verify the program reacts correctly if a limit switch is stuck closed.

1. Run the simulated process so the cylinder retracts normally.
2. Force `%I0.4:P` (retract limit) to TRUE while the cylinder is extended.
3. Observe that the controller raises a "position implausible" alarm after the configured supervision time.
4. Remove the force.
5. Verify the alarm can be reset and normal cycle resumes.

Other useful injections: wire break on analog input (force the raw value below the live-zero threshold), double-sensor conflict, motor feedback loss, communication loss status bit.

#### Safety Considerations

Forcing bypasses the program's protection logic, so safe handling is critical.

- **Never force on a live machine without a risk assessment.** Forced outputs can start motion regardless of interlocks.
- **Never force safety functions.** Fail-safe I/O and safety-rated logic generally cannot be forced and should not be circumvented. Use documented bypass procedures instead.
- **Lockout/tagout and permits:** follow site procedures. A forced output may energize equipment that people assume is isolated.
- **Document every force:** record the tag, value, reason, person, and time. Track removal.
- **Check for active forces before handover.** Active forces are a classic root cause of "it works on the bench but not in production".
- **Prefer simulation first.** Virtual commissioning exists precisely so abnormal and hazardous conditions can be tested without physical risk.
- **Plan for restart behaviour.** [Inference] A force that persists through a power cycle can cause unexpected behaviour at restart, so verify how the specific controller handles this.

**Key Points**

- A force overrides the program; a modify does not.
- Forced values stay active until explicitly removed.
- Fail-safe I/O is typically excluded from forcing.
- Always maintain a force log, and verify none remain before release.

### Trace Tools

#### Definition and Purpose

A **trace tool** records the values of selected signals over time, synchronized to the controller's cycle or task clock, and presents them as waveforms or tables. It is the PLC equivalent of a logic analyzer or low-speed oscilloscope.

Common product names include *Trace* and *Logic Analyzer* (Siemens TIA Portal), *Trend* (Rockwell Studio 5000), *Trace* (CODESYS), *Scope View* (Beckhoff TwinCAT), and *Data Trace* or *Synchronized Data Trace* (Omron Sysmac Studio).

Typical uses include the following.

- Measuring sequence step durations and timer behaviour.
- Tuning PID loops (setpoint, process value, output).
- Diagnosing intermittent faults by capturing the moments before and after a trigger.
- Validating drive and motion profiles.
- Collecting objective evidence for acceptance reports.

#### Key Trace Parameters

| Parameter | Description |
| --- | --- |
| Signals / channels | Variables to record, with limits on count and data types depending on the controller |
| Sampling clock | Per OB/task cycle, every Nth cycle, or fixed interval |
| Record length | Number of samples that fit in trace memory |
| Trigger | Condition that starts recording (for example rising edge of a bit, value comparison) |
| Pre-trigger (post-trigger) | Portion of the buffer captured before the trigger event |
| Storage | Volatile controller memory, retentive memory, or memory card; limits vary |
| Transfer / display | Upload to the engineering tool for plotting, cursors, and export |

#### Timing and Resolution

The resolution of a cycle-synchronous trace is bounded by the sample period $T_s$, which equals the cycle (or task) time multiplied by the sampling divider:

$$T_s = n \cdot T_{cycle}$$

where $n$ is the sampling divider (1 samples every cycle). Total recording duration is:

$$T_{record} = N \cdot T_s$$

where $N$ is the number of samples in the buffer.

An observed time interval between two events is accurate to roughly $\pm T_s$ (each edge is located within one sample period). For example, with $T_{cycle} = 10\ \text{ms}$, $n = 1$, and $N = 500$:

$$T_{record} = 500 \cdot 10\ \text{ms} = 5\ \text{s}$$

A 3000 ms on-delay timer would be measured as approximately 3000 ms $\pm$ 10 ms.

For periodic signals, the Nyquist criterion applies. To reconstruct a signal component of frequency $f_{max}$, the sampling frequency must satisfy:

$$f_s \ge 2 f_{max}$$

Because $f_s = 1 / T_s$, signals changing faster than about half the cycle rate will be aliased or missed entirely. A pulse shorter than one cycle may not be seen by cyclic trace at all.

#### Trigger Strategy

- **Edge trigger on the event of interest** (for example `FaultActive` rising) with high pre-trigger (50% to 90%) captures the cause.
- **Edge trigger on a command** (for example `StartCmd` rising) with low pre-trigger captures the effect and response time.
- **Value trigger** (for example `Pressure > 8.0 bar`) captures excursions.
- **Manual or immediate trigger** is used for simple continuous recordings and tuning.
- Use **repeated/measurement series** features where available to compare multiple runs.

#### Example: Verifying a Timer and Valve Sequence

**Example**

Requirement: after `StartCmd` goes TRUE, `Valve1` must open immediately and `Pump1` must start 3.0 s later.

Trace configuration (illustrative):

| Setting | Value |
| --- | --- |
| Signals | `StartCmd`, `Valve1`, `Pump1`, `SeqStep` |
| Sample period | 1 x cycle (assume 10 ms) |
| Records | 500 |
| Trigger | Rising edge of `StartCmd` |
| Pre-trigger | 10% |

Procedure:

1. Download the program to the simulator or test CPU and set the trace to armed.
2. Modify (or force) `StartCmd` to TRUE to generate the trigger.
3. Wait until the trace completes, then upload the recording.
4. Use cursors to measure the time between `Valve1` rising and `Pump1` rising.

**Output**

| Measurement | Expected | Measured | Result |
| --- | --- | --- | --- |
| `StartCmd` to `Valve1` | $\le$ 1 cycle | 10 ms | Pass |
| `Valve1` to `Pump1` | 3000 ms $\pm$ 10 ms | 3010 ms | Pass (within sampling resolution) |
| `SeqStep` sequence | 0, 10, 20 | 0, 10, 20 | Pass |

[Inference] The values in this table are illustrative and not from a specific system.

#### Practical Tips

- Trace the same variables the watch table shows, since the combination of a snapshot and a recording is the most useful in debugging.
- Keep the number of signals modest. More signals reduce the achievable record length on some controllers.
- Choose symbolic names, and rename or comment traces so exported evidence is understandable later.
- Export recordings (commonly as CSV or in a native trace file) and store them with the test report.
- When simulating, remember that the simulated cycle time and the real controller's cycle time differ, so timing measurements in simulation validate logic sequencing but not real-time performance. [Inference: the extent of the discrepancy depends on the simulator and host load.]

### Comparison of Tools in Common Platforms

| Capability | Siemens TIA Portal | Rockwell Studio 5000 | CODESYS | Omron Sysmac Studio |
| --- | --- | --- | --- | --- |
| Watch / monitor | Watch tables | Quick Watch, Data Monitor | Watch lists | Watch Tab Page |
| Force | Force table (peripheral I/O) | I/O force with Enable All Forces | Force Values | Forced refreshing |
| Trace | Trace and Logic Analyzer | Trends | Trace object | Data Trace |
| Simulation partner | PLCSIM / PLCSIM Advanced | Emulate | CODESYS Control Win/SoftPLC | Sysmac Simulation |

[Unverified] Feature names, limits, and behaviour change between product versions. Treat this table as orientation, not a substitute for current vendor documentation.

### Test Harness Pattern (Structured Text)

A common practice is to embed simulation hooks in the program so tests can be driven from a watch table without relying on forces. The following Structured Text (IEC 61131-3) function block shows a conveyor with a test-injection mode.

**Example**

```iecst
FUNCTION_BLOCK FB_Conveyor
VAR_INPUT
    StartPB     : BOOL;   // Momentary start
    StopPB_NC   : BOOL;   // NC stop, FALSE = pressed
    EStopOK     : BOOL;   // TRUE = healthy
    FeedbackRun : BOOL;   // Auxiliary contact from contactor
END_VAR
VAR_OUTPUT
    MotorRun    : BOOL;
    Fault       : BOOL;
END_VAR
VAR
    Latched     : BOOL;
    tFeedback   : TON;    // Supervision timer
    // Test hooks: writable from a watch table
    SimEnable   : BOOL;   // TRUE = use simulated feedback
    SimFeedback : BOOL;
END_VAR

Latched := (StartPB OR Latched) AND StopPB_NC AND EStopOK AND NOT Fault;
MotorRun := Latched;

// Feedback supervision: motor commanded but no feedback within 2 s
tFeedback(IN := MotorRun AND NOT (SELECT(SimEnable, FeedbackRun, SimFeedback)),
          PT := T#2s);
Fault := tFeedback.Q OR Fault AND NOT (StopPB_NC = FALSE);
END_FUNCTION_BLOCK
```

How the tools combine for this block:

- **Watch table:** set `SimEnable = TRUE`, then toggle `SimFeedback` to emulate presence or loss of contactor feedback.
- **Trace:** capture `MotorRun`, `SimFeedback`, `tFeedback.ET`, and `Fault` to confirm the 2 s supervision.
- **Force:** force `EStopOK` to FALSE to confirm immediate stop (temporary and logged).

Design note: test hooks like `SimEnable` should be disabled or compiled out for production, because leaving them accessible is a risk. [Inference: the best way to enforce this depends on the organization's code-release process.]

### Using the Tools in Simulation and Virtual Commissioning

| Activity | Preferred tool | Rationale |
| --- | --- | --- |
| Emulate sensors and pushbuttons | Simulator I/O table or virtual plant model | Mimics real devices without touching the program |
| Verify logic step by step | Watch table | Immediate visibility of states and parameters |
| Reproduce rare conditions | Force or test-hook variables | Holds a condition steady |
| Measure sequence timing | Trace | Timestamped, trigger-based evidence |
| Tune controller parameters | Trace plus watch table | Visualise response, adjust parameters live |
| Regression testing | Saved watch tables and trace configurations | Repeatable scripts across software versions |

Virtual commissioning workflows often connect the PLC (real or virtual) to a plant simulation. In that case:

- The plant model drives inputs, so avoid forcing inputs that the model also writes. Conflicts produce confusing results.
- Align the simulation time base with the PLC cycle. If the plant model runs slower than real time, timing results from trace are scaled accordingly. [Inference]
- Capture a trace on both sides (PLC variables and plant variables) where tooling permits, to cross-check cause and effect.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Modified value reverts immediately | Program writes the same tag each scan | Use a test hook, force (if supported), or temporarily break the write path |
| Output does not move despite forced TRUE | Force not enabled, output disabled, wrong address (missing `:P` where required), or safety/hardware lock | Check force status indicators, address form, and module state |
| Machine behaves oddly after test | Residual forces still active | Open the force table or force status and remove all forces |
| Trace shows no trigger | Trigger condition never met or signal changes within one cycle | Use a longer-lived signal, or lower the trigger threshold |
| Trace buffer too short | Too many signals or high sampling rate | Reduce signals, increase sampling divider, or use pre-trigger wisely |
| Watch values look inconsistent | Non-coherent reads or display refresh lag | Use trace for time-correlated data |
| Tag not visible online | Optimized/non-accessible variable, or symbolic info mismatch | Enable access settings, recompile, and download |
| Forced values vanish after restart | Controller clears forces on power cycle or mode change (platform-specific) | Reapply and verify behaviour in documentation |

### Best Practices Checklist

1. Prepare watch tables and trace configurations *before* the test session and store them in the project.
2. Define pass/fail criteria and expected values in the comment column or in a separate test plan.
3. Use simulation first. Move to hardware only after logic passes in the simulator.
4. Prefer test-hook variables over forcing where practical, because they are explicit, version-controlled, and removable.
5. When forcing is necessary, obtain permission, log each force, and verify removal.
6. Never force or bypass safety-rated I/O.
7. Capture trace evidence (screenshots, exported data) with timestamps, software version, and controller identification.
8. Record the cycle time during the test, since timing results depend on it.
9. Verify the final downloaded program is free of test hooks, forces, and leftover watch modifications.
10. Review the online/offline compare to ensure the tested program equals the release candidate.

### Conclusion

Watch tables, forcing, and trace tools form a complementary set. Watch tables provide visibility and controlled stimulation. Forcing provides persistent override for stress testing and fault injection, with significant safety implications. Trace provides time-resolved evidence for sequence verification, tuning, and fault analysis. Combined with a simulator or virtual plant model, they allow most logic and timing defects to be found and corrected before the program ever controls real equipment.

### Related Topics

**Related Topics**

- PLC simulation environments (software PLC runtimes and simulation tables)
- Virtual commissioning with plant models and digital twins
- Scan cycle, process image, and cycle-time monitoring
- Online/offline compare and download change management
- Test case design and acceptance test documentation for PLC programs
- PID tuning using trace and trend data
- Diagnostic buffers, alarm logs, and event timestamping
- High-speed and motion tracing (drive-level scopes, synchronized traces)
- Data logging and historian integration
- Safety program validation and bypass procedures
- Lockout/tagout and risk assessment for online changes
- OPC UA and symbolic access configuration for monitoring tools