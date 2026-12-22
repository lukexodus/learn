## Diagnostics and Trace Tools


### Overview

Siemens TIA Portal (STEP 7) and the S7-1200/S7-1500 CPUs provide a layered set of tools for finding faults, observing program behavior and recording signals over time. They fall into four groups:

| Group | Purpose | Representative Tools |
| --- | --- | --- |
| System diagnostics | Automatic detection and reporting of hardware, network and system faults | Diagnostic buffer, diagnostic LEDs, module and station diagnostics, system alarms |
| Online program observation | Watching and changing live values while the CPU runs | Program status, watch tables, force tables, call hierarchy, cross-references |
| Time-based recording | Capturing signals with timestamps to analyze dynamics | Trace, measurements, logic analyzer (Trace and logic analyzer function) |
| Program and plant diagnostics | Application-level fault detection and operator messages | Program alarms, ProDiag, Web Server diagnostic pages, user-defined diagnostic OBs |

**Key Points**

- System diagnostics are enabled by default and require no programming. Program-based diagnostics (ProDiag, program alarms) need engineering effort.
- Online tools add communication and CPU load. Monitoring many values, forcing and recording fast traces can change scan time and behavior. Behavior varies by CPU, firmware and TIA Portal version, so verify on the target hardware.
- Tools that write to the process (modify, force, set outputs) can start or stop machinery. Use them only with a known-safe plant state and under your site's procedures.

```mermaid
flowchart TD
    A["Fault or unexpected behavior"] --> B{"Hardware or network symptom?"}
    B -- "Yes" --> C["LEDs, diagnostic buffer, Online and diagnostics view"]
    B -- "No" --> D{"Logic or value problem?"}
    D -- "Yes" --> E["Program status, watch table, cross-reference"]
    D -- "No" --> F{"Timing or dynamic problem?"}
    F -- "Yes" --> G["Trace or measurement recording"]
    F -- "No" --> H["Program alarms, ProDiag, communication analysis"]
    C --> I["Correct cause, then document"]
    E --> I
    G --> I
    H --> I
```

---

### System Diagnostics

#### Concept

**System diagnostics** is the built-in function of S7-1200/S7-1500 CPUs that detects errors in hardware modules, distributed I/O, the PROFINET and PROFIBUS networks and the CPU itself. Events are written to the **diagnostic buffer**, shown in the engineering tool, the CPU display (S7-1500), the Web Server and HMI diagnostic controls. On S7-1500, system diagnostic messages can also be displayed as alarms on HMI devices without any program code, because the diagnostic text is generated from the hardware configuration.

#### Diagnostic LEDs

| LED | Typical Meaning |
| --- | --- |
| RUN/STOP | Green for RUN, yellow for STOP, flashing during startup or memory reset |
| ERROR | Red flashing indicates an error such as a hardware fault or a diagnostic event |
| MAINT | Yellow indicates a maintenance request |
| SF (system fault) | Group indication of a fault on a device |
| BF (bus fault) | Fault on the fieldbus connection |
| LINK/ACT (port LEDs) | Link established and data traffic |

[Unverified] LED colors and flashing patterns differ between product families and generations. Refer to the manual of the specific device.

#### Diagnostic Buffer

The diagnostic buffer is a ring buffer in the CPU holding timestamped events in chronological order. Typical events include mode changes, module insertion or removal, wire breaks, station failures, program errors, memory card events and communication faults. Entries have a number, a date and time, an event text and detail information such as the affected hardware identifier or address.

To read it:

1. Go online with the CPU through **Online access**, then **Accessible devices**, or through the project's online connection.
2. Open **Online & diagnostics**, then **Diagnostics**, then **Diagnostic buffer**.
3. Select an event and read its **Details**. The detail pane shows the event text, the module or interface, and often the next required action.
4. Use **Save** or **Export** to store the buffer content with a case record.

**Key Points**

- Read the buffer from the **oldest relevant event forward** to find the first cause. Later entries are often consequences of an earlier event.
- The buffer size is limited and older entries are overwritten. [Unverified] The size depends on the CPU. Retention settings (such as keeping entries across power cycles) vary, so verify behavior on your CPU.
- After a power cycle or a CPU stop, the timestamps may show the CPU's internal clock. A wrong clock makes correlation with plant events difficult, so keep the time synchronized (for example through NTP).

#### Time Synchronization and Its Effect on Diagnostics

Accurate timestamps are essential when correlating events across devices. The CPU clock can be synchronized by NTP on supported versions. The clock offset between two devices directly limits the accuracy of any cross-device analysis. A deviation of $\Delta t$ means that event ordering is only reliable when events are separated by more than $\Delta t$.

#### Online & Diagnostics View

For each device, the Online & diagnostics view groups the following functions. The available entries depend on the device type.

| Area | Content |
| --- | --- |
| Diagnostics, General | Identification, hardware status |
| Diagnostics, Diagnostic buffer | Event list |
| Diagnostics, Cycle time | Minimum, current and maximum cycle time |
| Diagnostics, Memory | Load, work and retentive memory usage |
| Diagnostics, Interface | PROFINET interface parameters, port status, statistics |
| Functions, Set time of day | Sets the CPU clock |
| Functions, Assign IP address and device name | Online parameter assignment |
| Functions, Reset to factory settings | Resets the device, which erases the program and settings |
| Functions, Firmware update | Updates the firmware |
| Functions, Flash LED | Identifies the physical device |
| Functions, Format memory card | Formats the card. This deletes the card content |

Functions such as factory reset, memory reset, format and firmware update are destructive or disruptive. Back up the project and CPU data first.

#### Cycle Time and Memory Diagnostics

The cycle time display shows the shortest, longest and current scan time. The configured **maximum cycle time** (cycle monitoring time) triggers a time error when exceeded. In that case the CPU calls the time-error OB (OB 80) if present, or goes to STOP when it is missing or when the limit is exceeded a second time, depending on the configuration. The communication load setting, which reserves a percentage of the cycle for communication tasks, affects the cycle as well.

Typical causes of high cycle time:

- Long loops in SCL.
- Heavy use of direct peripheral access (`:P`).
- Large online monitoring sessions.
- Many communication jobs and Web Server activity.
- Large array copies and string operations.

---

### Diagnostic Organization Blocks

Diagnostic events can call OBs so the program can react. If an OB is missing for an event that requires one, the CPU may go to STOP. Behavior depends on the event and the CPU configuration.

| OB | Event | Typical Reaction |
| --- | --- | --- |
| OB 80 | Time error (cycle monitoring exceeded, missed interrupt, and others) | Log the event, set an alarm, check the cause of the overload |
| OB 82 | Diagnostic error interrupt of a module | Evaluate the channel fault, such as a wire break or short circuit |
| OB 83 | Insertion or removal of a module | Set a maintenance message, re-initialize the module data |
| OB 86 | Rack or station failure | Mark the station as failed and move to a safe machine state |
| OB 121 | Programming error | Handle an invalid operation, for example an array index out of range. [Unverified] Not every error calls OB 121. Some set ENO instead |
| OB 122 | I/O access error | Handle a failed direct peripheral access |

**Example: Reading Startup Information in a Diagnostic OB (SCL)**

```pascal
// OB 82 "Diagnostic_Error": the start information contains the hardware identifier of the faulty module.
"Diag".LastFaultHwId := #laddr;     // hardware identifier of the faulty component
"Diag".FaultCount    := "Diag".FaultCount + 1;
"Diag".NewFault      := TRUE;
```

The names of the OB's start information (such as `laddr`) are typical. Confirm the actual interface of the OB in your project.

#### Diagnostic Instructions

| Instruction | Purpose |
| --- | --- |
| `GET_DIAG` | Reads diagnostic information of a hardware component, identified by its hardware identifier |
| `DeviceStates` | Reports the state of all IO devices in one IO system |
| `ModuleStates` | Reports the state of the modules of one device |
| `LOG2GEO` / `GEO2LOG` | Converts a hardware identifier to a geographical address (rack, slot) and back |
| `Get_Name` / `Get_IM_Data` | Reads the device name and identification data |
| `RD_SYS_T` / `WR_SYS_T` | Reads or sets the CPU system time |
| `RUNTIME` | Measures the runtime of a program section or block |
| `GetError` / `GetErrorID` | Evaluates the error information within an SCL or ladder error handling structure |

**Example: Measuring Block Runtime with RUNTIME (SCL)**

```pascal
// #memory is an LReal in Static, used internally by RUNTIME. #runtime receives seconds.
#runtime := RUNTIME(#memory);       // first call (start) returns 0.0 after memory is initialized to 0.0
"Filter_Block"();                   // block under test
#runtime := RUNTIME(#memory);       // second call returns the elapsed time in seconds
```

Initialize `#memory` to `0.0` for the first measurement. The resolution and the usefulness of the result depend on the CPU. [Unverified] Results on a single scan can vary, so average several measurements.

---

### Online Program Observation

#### Program Status

**Program status** (monitoring blocks) displays live values and power flow directly in the block editor for LAD, FBD and SCL. In LAD, a green solid line marks power flow, and a blue dashed line marks a path without flow. Values of operands appear next to them.

| Feature | Notes |
| --- | --- |
| Activation | Go online, open the block, and enable **Monitoring on/off** |
| Scope | The block must be identical to the version in the CPU, otherwise the tool shows a mismatch. Compile and download first |
| Call environment | For function blocks, select the instance to monitor. Use the call path to see the instance of a specific call |
| SCL | Values appear beside the code. Breakpoints and single stepping exist on supported CPUs |
| Cost | Each monitored value consumes communication resources. [Unverified] A very large number of simultaneously monitored values can slow the CPU or reduce the update rate |

#### Debugging with Breakpoints (SCL)

On supported CPUs (typically S7-1500), SCL blocks that are compiled with the debug option can use **breakpoints** and **single steps** in the **Test with program** mode:

1. Compile the block with **Support for debug information** enabled in the block properties. [Unverified] This may require the CPU to support it and affects performance.
2. Go online, set a breakpoint at a statement and run in test mode.
3. When the CPU reaches the breakpoint it halts the call of the block, and the program shows variable values at that point. [Inference] A halted block can freeze the cyclic program and trigger watchdogs, so use it only on a safe or simulated setup.
4. Use **Step over**, **Step into**, and **Resume** to continue.

Never use breakpoints on a CPU that is controlling a running machine unless the effects are understood.

#### Watch Tables

A **watch table** is a user-defined list of tags for monitoring and modifying values online.

| Function | Description |
| --- | --- |
| Monitor variables | Displays current values continuously, with a selectable trigger such as cyclic at the start or end of the scan, or only on demand |
| Modify variables | Writes a value once or continuously, according to the modify trigger |
| Enable peripheral outputs | In STOP mode, writes directly to output modules. Hazardous, and requires safe conditions |
| Display format | Binary, hexadecimal, decimal, floating point, or tag-specific, with an optional comment |
| Control values | Defines test values that can be applied to many tags at once |
| Export and import | Tables can be saved and reused |

**Trigger points** determine when the CPU reads or writes values in the cycle, for example **Cycle start**, **Cycle end**, **Switch to RUN**, **Switch to STOP** and **Permanent**. Choose a trigger that matches the intended test, since values changed at the start of the cycle can be overwritten by the program later in the same cycle. A modified value that the program writes every scan is overwritten again, so the modify seems to have no effect.

#### Force Table

**Forcing** permanently overrides the value of an input or output peripheral address. The forced value is applied by the CPU independent of the program until the force is removed.

| Aspect | Modify | Force |
| --- | --- | --- |
| Applies to | Any tag | Peripheral inputs and outputs (physical I/O) |
| Persistence | Until the program overwrites it | Remains active and is stored in the CPU until removed |
| Can be overwritten by the program | Yes | No |
| Risk | Medium | High |

Forced values survive a mode change. [Unverified] Whether a force persists after a power cycle depends on the CPU and version. Forced I/O is indicated by a distinct LED state on some CPUs (for example the MAINT LED) and an entry in the diagnostic buffer. Remove all forces before leaving a machine in service. A forced input hides the real signal state, and a forced output can drive actuators regardless of interlocks written in the program.

#### Cross-References and Call Hierarchy

| Tool | Purpose |
| --- | --- |
| Cross-reference list | Shows where each tag, block or hardware address is used, and whether it is read or written. Essential for finding double assignments |
| Assignment list | Shows which I/O and memory addresses are occupied |
| Call structure | Shows which block calls which, to find unused or recursive structures |
| Dependency structure | Shows block interdependencies, which helps with consistency problems |
| Resources | Shows how much of each memory area is used by the program |

#### Compare Functions

**Compare offline/online** shows differences between the project and the CPU program, hardware configuration and data. Use it before online work to avoid editing a stale project, and to find who changed the CPU outside the project. Program status requires matching blocks.

---

### Trace and Measurements

#### Concept

The **Trace** function records the values of PLC tags over time with timestamps and displays them as curves, for analyzing dynamic behavior such as drive speed, PID loops, valve movement and signal sequences. The CPU records the data itself. The values are transferred to the PC when the recording is finished or by request. This allows high-resolution recording that is independent of the connection to the PC.

The **Measurements** function stores the recorded trace data in the project for later comparison. The **Logic analyzer** view shows binary signals as a timing diagram. In the TIA Portal project tree, these appear under **Traces** (with **Trace configuration** entries) and **Measurements**.

#### Trace Configuration Elements

| Element | Description |
| --- | --- |
| Signals | The tags to record. They can be from the PLC, and, on supported CPUs and for technology objects, from drives or technology object data |
| Recording condition (trigger) | When the recording starts: immediately, or on a tag condition (rising edge, falling edge, or value comparison) |
| Pre-trigger | Records samples before the trigger event, so the cause of a fault is visible |
| Recording duration | Defined by the number of samples (the **record depth**) multiplied by the sampling time |
| Acquisition cycle (sampling clock) | How often values are sampled, for example in each cycle of an OB, or at a multiple of a cycle clock |
| Recording mode | Single recording or **continuous (cyclic) recording** where the buffer is overwritten until a stop condition occurs |
| Storage | Trace data is kept in the CPU's memory, and optionally on the memory card, with a limit on the total size |

[Unverified] The permitted signal count, the shortest acquisition cycle and the maximum record depth depend on the CPU family and firmware, and on whether the recording is made by the CPU or by a technology object.

#### Recording Time

The total recording time is

$$T_{rec} = N_{samples} \times T_{sample}$$

where $N_{samples}$ is the record depth and $T_{sample}$ is the sampling time. With a pre-trigger of fraction $p$ (between 0 and 1) of the record depth, the time recorded before the trigger event is $p \cdot T_{rec}$ and the time after is $(1-p) \cdot T_{rec}$.

**Worked example.** A recording of 4 signals with a record depth of 10,000 samples and a 1 ms sampling time covers

$$T_{rec} = 10{,}000 \times 1\ \text{ms} = 10\ \text{s}$$

With a pre-trigger of $p = 0.2$, the trace holds 2 s before the trigger and 8 s after it.

#### Sampling Considerations

By the Nyquist sampling theorem, a signal can only be reconstructed from samples when the sampling frequency is more than twice its highest frequency component:

$$f_s > 2 f_{max}$$

In practice, use at least 5 to 10 samples per period of the fastest event of interest. A sampling time tied to the program cycle cannot show events shorter than one cycle, because values change only once per cycle. [Inference] Faster internal events, such as signals that pulse inside a single scan, will not appear in a cycle-based recording, so use hardware interrupts, technology object traces or the logic analyzer with a dedicated acquisition cycle where available.

(svg_diagram) Trace recording with pre-trigger and post-trigger portions:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" role="img" aria-label="Trace Recording Window (svg_diagram)">
<title>Trace Recording Window (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="2">
<line x1="50" y1="200" x2="650" y2="200" />
<line x1="50" y1="200" x2="50" y2="50" />
<polyline points="50,170 150,168 230,172 280,170 300,120 340,70 400,60 480,80 560,110 650,120" />
<line x1="300" y1="50" x2="300" y2="200" stroke-dasharray="6 4" />
<line x1="50" y1="215" x2="300" y2="215" />
<line x1="300" y1="215" x2="650" y2="215" />
</g>
<g fill="currentColor" font-family="monospace" font-size="12" text-anchor="middle">
<text x="350" y="24" font-size="15" font-weight="bold">Trace window (svg_diagram)</text>
<text x="300" y="42">Trigger event</text>
<text x="175" y="235">Pre-trigger samples</text>
<text x="475" y="235">Post-trigger samples</text>
<text x="30" y="55">Value</text>
<text x="640" y="192">Time</text>
</g>
</svg>

#### Creating a Trace Step by Step

1. In the project tree, open the PLC, then **Traces**, then **Add new trace**.
2. Select the signals. Add the tags to the **Signals** table, optionally with a color and a display factor.
3. Configure the **Recording** settings: acquisition cycle, record duration or depth, and the memory location.
4. Set the **Trigger**: for example a rising edge on `"Machine".FaultActive` with a pre-trigger of 20 percent.
5. Download the trace configuration to the CPU. Go online.
6. **Activate recording**. The CPU shows the state "Waiting for trigger".
7. Reproduce the event or wait for it. When the trigger fires and the buffer fills, the trace changes to "Completed".
8. Upload the trace to the PC, analyze it, and **Save** it as a **Measurement**.

```mermaid
stateDiagram-v2
    [*] --> Inactive
    Inactive --> Waiting: Activate recording
    Waiting --> Recording: Trigger condition met
    Recording --> Completed: Record depth reached
    Recording --> Waiting: Cyclic mode (restart)
    Completed --> Inactive: Upload and clear
    Waiting --> Inactive: Deactivate
```

#### Analyzing a Trace

| Function | Use |
| --- | --- |
| Cursors and measuring lines | Read exact values and time differences between two points |
| Zoom and scroll | Inspect details around events |
| Multiple Y axes | Display signals with different scales, such as a boolean and an analog value |
| Signal overlay | Compare a measurement with a previous one, for example before and after a parameter change |
| Bode diagram and FFT | Frequency analysis on supported versions. [Unverified] Availability depends on the TIA Portal version and the device type |
| Export | Save as a CSV or another format for use in external tools |
| Combine measurements | Open a saved measurement as a reference trace |

**Example: Using a Trace to Tune a Drive Axis**

1. Record `ActualPosition`, `ActualVelocity` and the following error of a positioning axis with a 1 ms sampling time (a motion-related trace can use the servo cycle).
2. Trigger on the `MC_MoveAbsolute` execute signal.
3. Measure the settling time from the trigger to the moment the position stays within a tolerance band.
4. Change one dynamic parameter, repeat the move, and overlay the new measurement on the old one.
5. Keep the setting that gives the shortest settling time with an acceptable overshoot.

#### Trace Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Trigger never fires | Condition never true, wrong tag, wrong edge, tag optimized differently | Verify the trigger in a watch table and check the tag path |
| Signal looks stair-stepped | Sampling is tied to the program cycle | Use a faster acquisition cycle or a technology object trace |
| Trace configuration cannot be downloaded | Too many signals or too much memory | Reduce signals or record depth, or use a memory card |
| Recording stops early | Memory limit, CPU mode change, or a configured stop condition | Review the trace settings and the CPU mode |
| Values look wrong | Mismatch between data type and display scaling, or a wrong tag | Check the data type and the display factor |
| Trace is not saved | The trace is not uploaded or stored as a measurement | Upload the trace and save it |

---

### Program-Based Diagnostics and Alarms

#### Program Alarms

**Program alarms** are messages generated by instructions in the user program, for example `Program_Alarm`. They are displayed on HMI devices, the CPU display and the Web Server, with a timestamp and associated values.

| Property | Description |
| --- | --- |
| Trigger | A program instruction call with a state input, for example `Program_Alarm` in a function block |
| Text | Static text with up to a limited number of inserted values (associated values), defined in the **Program alarm text lists** |
| Classes | Alarm classes such as errors and warnings, with acknowledgment settings |
| Acknowledgment | Configurable, with an acknowledgment tag or a user action on the HMI |
| Distribution | Sent to connected HMIs (supported on S7-1500 for Unified and Comfort panels), the CPU display, and the Web Server |

[Unverified] The number of associated values and text length limits depend on the CPU.

**Example: Raising a Program Alarm When a Valve Fails to Open (SCL)**

```pascal
// #alarm is an instance of Program_Alarm in Static. The text refers to the associated value.
#alarm(SD_1 := "Valve1".Id,          // associated value 1
       SIG  := "Valve1".OpenTimeout);// state: TRUE raises, FALSE clears
```

The call must be made every scan for the state to be tracked. Parameter names follow the instruction interface in the project. Confirm them in the online help.

#### ProDiag

**ProDiag** (Process Diagnostics) is a function of S7-1500 CPUs for defining plant diagnostics from supervisions on tags, using the engineering tool instead of writing alarm logic by hand. A **supervision** compares a signal to a condition, for example "valve commanded open but the limit switch not reached within 3 s", and raises a message when the condition holds.

| Element | Description |
| --- | --- |
| Supervision type | Operand, interlock, reaction, and others, which differ in their trigger logic. [Unverified] Exact names depend on the version |
| Supervision template | A reusable supervision definition, applied to many instances through a function block's **ProDiag** attributes or a **type** |
| Alarm | The generated message, with text, class and associated values |
| Display | On HMI, CPU display and the Web Server, together with the system diagnostics |

The benefit of ProDiag is a consistent set of diagnostic messages on all instances of a block type, with plant-specific texts derived automatically from tag names and comments.

---

### Other Diagnostic Interfaces

| Interface | Use |
| --- | --- |
| **Web Server** diagnostic pages | Read the diagnostic buffer, module states, and tag values from a browser, without TIA Portal |
| **CPU display (S7-1500)** | Shows diagnostic buffer, alarms, IP settings and operating state at the device, and allows basic functions such as setting the IP address, when enabled |
| **HMI system diagnostic view** | A control on the HMI shows the system diagnostics of the plant, with direct navigation to the fault location |
| **SNMP** | Network devices and CPUs offer SNMP information for monitoring tools. [Unverified] The supported objects depend on the device |
| **Syslog and logging** | Some products can send events to a logging server. [Unverified] Availability varies |
| **Packet capture** | A PC tool such as Wireshark captures PROFINET, S7 communication, and OPC UA traffic, and the user analyzes frames. The capture is done from a mirrored switch port, a network tap, or on the PC that takes part in the traffic |

#### Network Diagnostics

| Tool | Purpose |
| --- | --- |
| Accessible devices scan | Lists nodes with their MAC address, IP address and device name |
| Topology view (online) | Compares configured and actual cabling and shows port status |
| Port statistics | Shows counters such as received frames, CRC errors and collisions. Rising error counters point to bad cables or connectors |
| Network load | Estimates bandwidth use on a link. Spot checks help to find overloaded segments |
| Ping and ARP | Basic reachability and address-resolution checks from the PC |

---

### Structured Troubleshooting Method

1. **Define the symptom.** Record what the machine does, and when it started, with exact alarm texts and times.
2. **Check the obvious.** Power supplies, LEDs, cables, link LEDs, and the operating mode.
3. **Read the diagnostic buffer.** Find the first relevant event.
4. **Localize.** Use Online & diagnostics, network topology and module states to find the faulty device or interface.
5. **Observe the program.** Use program status or a watch table to see which condition blocks the logic. Use cross-references to find all writers of a tag.
6. **Record the dynamics.** If the problem is timing-related or intermittent, set up a trace with a trigger on the fault and a pre-trigger.
7. **Change one thing at a time.** Test the fix, and verify that the symptom is gone.
8. **Document and prevent.** Save the buffer and trace, update the documentation, and add a program alarm or ProDiag supervision if the cause was not visible enough.

#### Common Fault Patterns

| Pattern | Typical Evidence | Tool |
| --- | --- | --- |
| Intermittent station failure | Repeated OB 86 events, rising port error counters | Diagnostic buffer, port statistics |
| Output not switching | Program shows power flow, but the module output is off | Program status, module diagnostics, forced output check |
| Output switching unexpectedly | Double assignment in the program | Cross-reference list, program status |
| Random STOP | Time error or programming error, no corresponding OB | Diagnostic buffer, cycle time diagnostics |
| Cycle time grows | Heavy loops, online monitoring, communication load | RUNTIME instruction, Cycle time display |
| Oscillation in a control loop | Gain, sampling, or actuator behavior | Trace of setpoint, process value and output |
| Value mismatch after download | Retentive data or initial values changed | Compare offline/online, check retentivity |
| Wire-break messages | Analog module with a missing or damaged sensor cable | Module diagnostics, channel diagnostics |

---

### Safety and Operational Cautions

- Before **forcing**, **modifying**, or **enabling peripheral outputs**, confirm that moving parts cannot harm people or equipment. Follow the site's lockout and change procedures.
- Do not use **breakpoints** on a CPU that controls a live process.
- **Remove all forces and temporary modifications** before leaving the plant, and check the force table.
- Be careful with **Reset to factory settings**, **Format memory card** and **Firmware update**. They can erase data or interrupt the process. Create a backup first.
- For **F-CPUs** (fail-safe), safety program changes, debugging and the force function are restricted and follow special rules. [Unverified] Details depend on the safety system version. Refer to the safety manual.
- Protect online access with **access levels** and passwords. A connected programming device should not be able to change a running machine without authorization.

---

### Best Practices

- Keep the **project and the CPU in sync**. Run an offline/online compare before online work.
- Keep **CPU time synchronized** with NTP so that diagnostic and application timestamps match.
- Create the **diagnostic OBs** (OB 80, 82, 83, 86, 121, 122) your machine needs, so that foreseeable faults are handled and logged and do not stop the CPU.
- Provide **HMI diagnostic access** (system diagnostics view and alarm view) so that operators and maintenance staff see faults without a laptop.
- Use **program alarms or ProDiag** for process-related faults such as timeouts, interlocks and sensor mismatches, with clear texts that name the location and the likely cause.
- Name tags, blocks and networks meaningfully, and comment network logic. Good names make program status and diagnostics readable.
- Use **watch tables** that are stored in the project for recurring checks, for example commissioning and service tables with comments.
- Prefer **trace with a trigger and pre-trigger** over manual observation for intermittent problems.
- Keep **trace measurements** from the commissioning phase as a baseline for later comparison.
- Record **performance baselines**: normal cycle time, memory use, communication load and network port counters.
- Document **diagnostic procedures** for the machine, including where to find buffers, which tools to use and who to call.

**Conclusion**

Diagnostics on Siemens controllers work in layers. System diagnostics report hardware and network faults automatically, with LEDs, the diagnostic buffer and diagnostic OBs. Program status, watch tables and cross-references show what the logic is doing right now. Trace and measurements capture timing and dynamics that cannot be seen by eye. Program alarms and ProDiag turn process-level faults into clear messages for operators. A disciplined approach, which starts with the diagnostic buffer, localizes the fault, then observes and records, finds causes faster and keeps online changes safe. Tool features, limits and sampling performance vary with the CPU, firmware and TIA Portal version, so verify them against the documentation for your target hardware.

**Hands-On Exercises**

1. Go online with a CPU, open the diagnostic buffer, and note the events for a CPU stop and start. Then disconnect an IO-Device and identify the corresponding events and their timestamps.
2. Create OB 82 and OB 86, write the fault location into a diagnostic data block, and test it by removing a module or a cable.
3. Build a watch table with five tags, test the **Cycle start** and **Cycle end** modify triggers, and observe how a value that the program rewrites behaves.
4. Create a double assignment in a test project and find it using the cross-reference list and program status.
5. Configure a trace with a rising-edge trigger and a 25 percent pre-trigger on a boolean fault tag. Calculate the recording time from the record depth and the sampling time, and compare it with the real recording.
6. Measure the runtime of a block with the `RUNTIME` instruction, add a long loop, and compare the cycle time shown in Online & diagnostics.
7. Add a program alarm to a function block that detects a valve open timeout, and view the alarm in the Web Server and on a simulated HMI.

**Related Topics**

- PROFINET diagnostics, topology comparison and port statistics
- ProDiag configuration with supervision templates and types
- Web Server diagnostic pages and the Web API
- Technology object diagnostics and drive trace for motion control
- PLCSIM and PLCSIM Advanced for offline debugging
- Time synchronization with NTP and clock-related event analysis
- Safety program diagnostics and F-CPU specifics
- Network analysis with Wireshark and SNMP-based monitoring
- Data logs and recipes for long-term process records
- Alarm management, HMI alarm classes and system diagnostic controls