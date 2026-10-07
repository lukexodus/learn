## Online Monitoring and Cross-Reference Tools


### Overview

**Online monitoring** is the practice of connecting engineering software to a running controller and observing the live state of its program and data (logic status, tag values, I/O states, and diagnostic information) without stopping the process. **Cross-reference tools** are the static-analysis features of the engineering environment that report where every tag, address, block, or data structure is used in the program: which rungs or statements read it, which write it, and which blocks call which.

The two are complementary:

| Capability | Question answered | Nature |
| --- | --- | --- |
| Online logic view | "What is this rung or statement doing right now?" | Dynamic (runtime state) |
| Watch / monitor table | "What are the current values of these tags?" | Dynamic |
| Trace / trend | "How did these values change over time, and what happened first?" | Dynamic, time-resolved |
| Cross-reference | "Where is this tag written, read, or called?" | Static (project structure) |
| Call hierarchy / dependency view | "Which blocks call which, and in what order?" | Static |
| Program compare | "How does the running program differ from the baseline?" | Static comparison |
| Unused and undefined address reports | "What is declared but never used, or used but never declared?" | Static |

Cross-reference answers *where to look*, and online monitoring answers *what is happening there*. Most efficient logic troubleshooting alternates between the two: start at a misbehaving output, use cross-reference to find every place that writes it, then use online monitoring to see which of those writers is active and why.

**Key Points**

- Names, menus, display conventions (for example how energized rungs are highlighted), and capabilities differ between vendors and versions. The concepts here are general, and the specific behavior must be confirmed in the documentation of the engineering software and controller in use.
- Online monitoring is only trustworthy when the **online program matches the offline project**. A mismatch makes the displayed logic misleading.
- Monitoring can itself **load the controller and the network**. Large watch lists, fast update rates, and heavy traces can affect scan time or communication on constrained systems.
- Distinguish **monitoring** (read-only observation) from **modifying** (writing values, forcing, online edits, downloads). Monitoring is low risk. Modifying requires authorization and, on live systems, a change record.

### Safety and Access Considerations

- Confirm you are connected to the **correct controller** before doing anything. Verify station name, IP address, and device identity, since similar machines are often on the same network.
- Start in **read-only mode** where the software or the controller's access level allows it. Use individual accounts and least-privilege roles.
- Do not use monitoring tools to write or force values without following the site's override and change procedures. Writes and forces act outside the normal logic and can start equipment.
- A laptop connected to a control network is part of that network's security boundary. Use approved, malware-scanned equipment and approved remote access methods, and follow the site's cybersecurity policy (commonly aligned with IEC 62443).
- Be aware of **hazards when observing live equipment**. The person at the laptop should know whether equipment can move, and should coordinate with operations.
- Some platforms allow safety programs to be viewed but not modified online, and safety logic often has separate access and validation procedures. Follow the safety documentation.

### Connection Fundamentals

```mermaid
flowchart LR
    A["Engineering workstation"] -->|"Ethernet, USB, serial, or remote gateway"| B["Controller"]
    A --> C["Offline project (baseline)"]
    B --> D["Running program and data"]
    C --> E["Compare online vs offline"]
    D --> E
    E --> F{"Match?"}
    F -- "Yes" --> G["Online views are reliable"]
    F -- "No" --> H["Investigate difference before trusting the display"]
```

**Typical connection sequence**

1. Establish physical or network connectivity, and confirm addressing (correct subnet, no duplicate IP).
2. Select the target device by **name and address**, and verify its identity (module type, firmware, serial number where shown).
3. Go online with the **least privilege** needed. Observation does not require a download.
4. Perform an **online/offline comparison** if the software supports it. Where the offline project is missing or differs, an upload of the running program is an alternative, with limits (see the pitfalls section).
5. Open the monitoring views you need.
6. Record what you observe (screenshots, exports, notes with timestamps).

### Online Logic Monitoring

#### What It Shows

The online view overlays live state on the program:

- **Ladder diagram:** energized and de-energized contacts, coils, and rungs, often with distinct colors or highlighting
- **Function block diagram:** live values on connections between blocks
- **Structured text and instruction list:** live values of variables in the statement, sometimes with line-level execution indication
- **Sequential function chart:** the active step(s) and transition states
- **Function blocks and instances:** internal state of timers, counters, and PID blocks (elapsed time, accumulated count, output, mode)

#### Reading Ladder Logic Online

A rung is "true" (power flows) when a path of conditions is satisfied from the left rail to the output instruction. When debugging why an output is not energized:

1. Locate the output coil in the online view.
2. Trace **backward** from the coil to the leftmost contact that breaks the path.
3. That contact identifies the **first unsatisfied condition**. Then ask why that specific condition is false, and repeat by finding its source (an input, an internal bit, or another rung's output).

This is the logic-level equivalent of tracing a signal from the load back to the source.

**Example**

| Element | Tag | State | Meaning |
| --- | --- | --- | --- |
| Contact | `Auto_Mode` | TRUE | Auto selected |
| Contact | `Start_Cmd` | TRUE | Start requested |
| Contact | `Guard_Closed` | FALSE | Blocks the rung |
| Contact | `Overload_OK` | TRUE | Not tripped |
| Coil | `Motor_Run` | FALSE | Not energized |

The first false condition is `Guard_Closed`. The next step is to find what drives that tag, using the cross-reference tool, and then its physical input.

#### Limitations of the Online Logic View

- **Snapshot and refresh rate:** The display refreshes at the software's polling rate, not at the scan rate. Fast pulses and short glitches are not visible. Use a trace or trigger capture for these.
- **Scan-order effects:** A value written later in the scan than it is read appears with a one-scan delay. What the display shows at one instant may combine values from different parts of the scan. The exact update model is platform-specific.
- **Displayed coil state vs. physical output:** The coil in the logic reflects the program's result. The physical output may differ because of a force, output disable, module fault, or field problem.
- **Not all logic is visible:** Optimized, know-how-protected, or compiled blocks may not display internal logic.
- **Mismatched programs:** If offline and online versions differ, the display can be wrong.

### Watch Tables and Monitor Lists

A **watch table** (also called a monitor list, tag monitor, or variable table) is a user-defined list of tags whose values are displayed together in real time.

**Uses**

- Observe several related values at once (for example a sequence step number, its transition conditions, and the associated I/O)
- Monitor analog values, setpoints, and process variables in engineering units and raw counts
- View data structures, arrays, and recipes
- Compare expected and actual values during commissioning
- Keep a standard troubleshooting view per machine or area

**Good practice**

- **Group tags logically**, by machine section or by sequence, and save the tables as part of the project.
- Show **address, symbolic name, data type, and display format** (decimal, hexadecimal, binary, floating point) so values can be interpreted correctly.
- Include both **raw** and **scaled** values for analog signals, to separate module or wiring problems from scaling problems.
- Include **input, internal, and output** stages of the same signal path, so the point where the value changes or is lost is visible.
- Keep lists **short** when the network or controller is heavily loaded, since each monitored item adds communication and processing load.
- Use **read-only** monitor views for routine observation, and separate any table used for writing or forcing.

**Example: A watch table for a motor start problem**

| Tag | Format | Purpose |
| --- | --- | --- |
| `DI_Guard_ZS` | BOOL | Raw input from the guard sensor |
| `Guard_Closed` | BOOL | Logic permissive derived from the input |
| `Overload_OK` | BOOL | Overload contact status |
| `Seq_Step` | INT | Active sequence step |
| `Start_Permissive` | BOOL | Combined permissive |
| `DO_M1_Run` | BOOL | Output command to contactor |
| `M1_Feedback` | BOOL | Contactor auxiliary feedback |
| `M1_FaultCode` | INT | Application fault code |

Reading this list from top to bottom follows the signal path from field input to output and feedback. The point where the chain stops being true localizes the fault.

#### Number Formats and Data Interpretation

Misreading data formats is a frequent monitoring error.

- **Signed and unsigned integers:** A 16-bit word holds $0$ to $65535$ unsigned, or $-32768$ to $32767$ signed. The same bit pattern `16#FFFF` is $65535$ or $-1$.
- **Two's complement:** For an $n$-bit signed integer, a value with the top bit set represents $x - 2^{n}$, where $x$ is the unsigned interpretation.
- **Floating point:** Values are displayed with limited precision. A REAL holds roughly seven significant decimal digits.
- **Byte order:** Data exchanged with other devices may be big-endian or little-endian, so values from a network device can appear scrambled if the byte or word order is wrong.
- **Bit fields:** Status words are best viewed in binary or as individual bits.

**Example**

A watch table shows `16#FF38` in a 16-bit signed INT tag.

- Unsigned value: $65336$
- Signed value: $65336 - 65536 = -200$

If the tag is meant to represent a temperature offset, the signed reading of $-200$ is the meaningful one. If the format is set to unsigned, the same data appears as $65336$ and can be mistaken for a fault.

### Cross-Reference Tools

#### What a Cross-Reference Reports

A cross-reference lists, for a selected tag or address, every location that uses it. Typical fields:

| Field | Meaning |
| --- | --- |
| Object | Tag, address, block, or data structure name |
| Location | Program, routine, network, rung, or line number |
| Usage type | Read (contact, source operand), Write (coil, destination operand), or Both |
| Access detail | Bit, byte, word, or element accessed |
| Instruction | Which instruction uses it (for example an output coil, a move, a compare) |
| Block / caller | The containing block and, sometimes, its caller |

Many tools also provide:

- **Usage summary by access type** (Read, Write, Read/Write)
- **Unused address list:** declared but never referenced
- **Undefined or unresolved references:** referenced but missing
- **Overlapping or shared memory:** where different data types access the same memory area
- **Call structure / hierarchy:** which blocks call which
- **Cross-reference with online status:** live values shown in the reference listing, where supported

#### Using Cross-Reference Effectively

**1. Find the writers of an output or tag**

Any tag that behaves unexpectedly should be checked for **how many places write to it**. The number of writers is a central diagnostic fact.

| Writers | Typical implication |
| --- | --- |
| 0 | Nothing sets the tag. It may be driven externally (I/O, HMI, another controller) or is dead logic |
| 1 | Simple and predictable |
| 2 or more | Possible conflict: the last writer in the scan wins, and earlier writes are overwritten |

Multiple writers to the same bit or output are a classic cause of "the output flickers" or "the logic looks right but the output is wrong." Some platforms flag duplicate output coils, and some allow them silently.

**2. Trace a dependency chain**

Start from the failing output. For each condition in the rung, run a cross-reference to find its writers. Continue upstream until reaching a physical input, an HMI command, a communication tag, or a constant.

```mermaid
flowchart TD
    A["Symptom: Motor_Run is FALSE"] --> B["Cross-reference: writers of Motor_Run"]
    B --> C["Single rung found: rung 42 in block FC_Motor"]
    C --> D["Online view: first false condition is Start_Permissive"]
    D --> E["Cross-reference: writers of Start_Permissive"]
    E --> F["Rung 17: AND of Guard_Closed, Overload_OK, No_EStop"]
    F --> G["Online view: Guard_Closed is FALSE"]
    G --> H["Cross-reference: writers of Guard_Closed"]
    H --> I["Rung 9: copies DI_Guard_ZS with debounce timer"]
    I --> J["Online view: DI_Guard_ZS FALSE"]
    J --> K["Physical input check: sensor and wiring"]
```

**3. Assess the impact of a planned change**

Before modifying a tag, address, or block, cross-reference all its uses to see what else depends on it. This supports impact analysis in change management.

**4. Find where a setpoint, timer, or constant is used**

Locate every place a preset or limit is applied, to confirm a change will affect only what is intended.

**5. Locate HMI-driven and communication-driven writes**

Tags written by an HMI, SCADA system, or another controller may not appear as writes in the PLC program cross-reference, since the write happens outside the logic. A tag with **no program writers** that still changes is a signal to look at HMI scripts, communication mappings, and external clients.

**6. Find unused and orphaned items**

Unused tags, blocks, and addresses point to dead code or incomplete cleanup. Removing them reduces confusion, but do so under change control, since a tag may be referenced by an external system that the PLC cross-reference cannot see.

#### Cross-Reference Limitations

| Limitation | Consequence |
| --- | --- |
| Indirect addressing (pointers, array indexes, indexed addressing) | Accesses through a computed index may not be listed at the element level. The tool may only show that the array is accessed |
| External writers (HMI, OPC, communication, other PLCs) | Not shown in the program's own cross-reference |
| Symbolic versus absolute addressing | A tool may list symbolic and absolute uses separately. Search both forms |
| Protected or compiled blocks | Contents may be hidden, and references inside them missed |
| Stale reference data | If the project has not been recompiled or refreshed, the listing can be out of date |
| Overlapping memory | Use of the same memory through different data types may not be reported as a conflict |
| Dynamic or generated code | References created at runtime are not visible |

Because of these limits, treat the cross-reference as strong evidence, not proof. An empty writer list does not prove that nothing changes the tag.

**Example: Detecting multiple writers with a script**

Where a text export of the program is available (for example an XML export), a small script can approximate a multiple-writer check. The format below is a simplified, hypothetical export, and real formats and their fidelity vary by platform.

```python
import csv
from collections import defaultdict

def load_references(path):
    refs = defaultdict(lambda: {"read": [], "write": []})
    with open(path, newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            kind = row["access"].strip().lower()   # "read" or "write"
            if kind in ("read", "write"):
                refs[row["tag"]][kind].append(row["location"])
    return refs

def find_multiple_writers(refs):
    return {tag: r["write"] for tag, r in refs.items() if len(r["write"]) > 1}

def find_never_written(refs):
    return [tag for tag, r in refs.items() if r["read"] and not r["write"]]

if __name__ == "__main__":
    refs = load_references("xref_export.csv")
    for tag, where in find_multiple_writers(refs).items():
        print(f"Multiple writers: {tag} -> {', '.join(where)}")
    for tag in find_never_written(refs):
        print(f"Read but never written in program: {tag}")
```

**Output**

```plaintext
Multiple writers: Motor_Run -> FC_Motor.rung42, FC_Manual.rung7
Read but never written in program: Recipe_Setpoint
```

`Recipe_Setpoint` having no program writer is not automatically an error. It may be written by the HMI or a recipe system. `Motor_Run` having two writers is a finding that deserves review of scan order and intent.

### Program Compare and Version Verification

Comparison tools contrast two versions of a program or configuration: online versus offline, or offline versus offline (for example the current version against the approved baseline).

| Compared item | Reveals |
| --- | --- |
| Logic and blocks | Changed, added, or removed rungs and statements |
| Tags and data types | Renamed, retyped, or resized data |
| Hardware configuration | Modules or parameters that differ |
| Constants and initial values | Presets, limits, and recipe defaults |
| Safety program (where supported) | Signature or checksum differences |

**Practical points**

- Run a comparison **before** troubleshooting logic from an offline copy, and again **after** any change.
- Comparison scope varies: some tools compare logic only, and skip retentive values, force tables, or parameters.
- A difference is a **finding to explain**, not necessarily an error. Some differences arise from compile timestamps or comments.
- Record comparison results with the change record or fault report.

### Trace, Trend, and Triggered Capture

Watch tables show the present. Traces and trends show the **history and timing**, which is indispensable for intermittent faults and for events faster than the display refresh.

| Tool | Description | Best for |
| --- | --- | --- |
| Trend view | Plots selected values against time, sampled at a chosen interval | Slow analog behavior, process trends, noise, drift |
| Trace / data capture | Records selected tags at the controller's cycle rate, often triggered by a condition | Fast events, sequences, short glitches |
| Trigger and pre-trigger | Starts or stops capture on a condition, and keeps data from before the trigger | Catching the cause of an event that already began |
| Logic analyzer style trace | Multiple BOOL signals shown as timing waveforms | Sequence and interlock timing |
| Historian trends | Long-term data collected by SCADA or a historian | Correlating events over days or weeks |

**Sampling and what can be seen**

A sampled system can only show events longer than its sampling interval. If a trace samples at interval $T_s$, a pulse shorter than $T_s$ can be missed entirely. As a rule of thumb, to observe a signal component of frequency $f$, the sample rate should exceed $2f$ (the Nyquist criterion), and a much higher rate is needed to see pulse shape and timing. For a discrete signal, the minimum pulse width that is guaranteed to be captured is at least one sample interval:

$$t_{pulse,min} \geq T_s$$

When the controller samples at scan rate, $T_s$ is the scan time, so pulses shorter than one scan can be invisible to the program itself. Fast pulses need hardware-level capture (high-speed counters, interrupt inputs, timestamped inputs) or external instruments.

**Example**

A machine trips about once per shift with no obvious cause.

1. Configure a trace with these signals: `DI_Guard_ZS`, `Guard_Closed`, `Start_Permissive`, `Motor_Run`, `Seq_Step`.
2. Set the **trigger** to the falling edge of `Motor_Run` while `Seq_Step` is in the running range.
3. Set a **pre-trigger** window (for example 5 seconds) to capture what preceded the trip.
4. Leave the capture armed. After the next trip, review the waveform.
5. The trace shows `DI_Guard_ZS` dropping for 40 ms, 12 ms before `Motor_Run` fell. The debounce timer is too short. The raw input glitch, invisible in the live monitor, is the trigger.

#### Sequence Timing and Response Measurement

Traces also measure timing. Response time between a command and its feedback is the difference between two edge timestamps:

$$\Delta t = t_{feedback} - t_{command}$$

Comparing $\Delta t$ over many cycles shows drift, for example a valve whose stroke time increases over weeks. A growing $\Delta t$ can be an early warning of mechanical wear.

### Live Diagnostics Through Monitoring Tools

Engineering software usually offers views that go beyond program logic:

- **Hardware and module diagnostics:** rack layout with fault symbols, module status, and channel diagnostics
- **Diagnostic buffer:** time-stamped controller events
- **Communication status:** connection states, device lists, and error counters
- **Controller resources:** scan time (current, minimum, maximum), memory usage, and communication load
- **Mode and status information:** Run/Stop state, force indicators, battery and memory card status
- **Network topology views:** device positions and link states

**Scan time monitoring**

Scan time is a key health indicator. Observe the current, minimum, and maximum values, and compare the maximum to the watchdog setting. The safety margin is:

$$M_{WD} = \frac{T_{WD} - T_{scan,max}}{T_{WD}} \times 100\%$$

**Example**

With a watchdog $T_{WD} = 150$ ms and a maximum observed scan of $T_{scan,max} = 48$ ms:

$$M_{WD} = \frac{150 - 48}{150} \times 100\% = 68\%$$

A comfortable margin. If the maximum creeps toward the watchdog after a program change or a network change, the load has increased and needs attention. Reading the maximum only means something if it has been observed over a long enough period, including the busiest operating conditions.

### Online Editing and Its Relationship to Monitoring

Many platforms allow **online editing** (also called run-mode edit): modifying logic while the controller runs. It is convenient, and it belongs under change control, not under monitoring.

| Aspect | Monitoring | Online editing |
| --- | --- | --- |
| Effect on process | None (read-only) | Changes behavior immediately or on acceptance |
| Risk | Low | Moderate to high |
| Authorization | Read access | Modify access, change record |
| Traceability | Notes and screenshots | Version control, baseline update |
| Reversibility | Not applicable | Requires a backout plan |

If an online edit is made, update the offline baseline immediately, so the project and the controller do not drift apart. Partial or pending edits can leave the running program in an intermediate state, and platform behavior varies. Follow the site's change management procedure.

### Monitoring Controllers Without Engineering Software

Other tools provide observation without opening the full engineering environment.

| Tool | Typical use | Considerations |
| --- | --- | --- |
| Embedded web server pages | Status, diagnostics, and sometimes tag viewing through a browser | Enable only where needed, restrict and authenticate access |
| HMI diagnostic screens | Operator-level view of system health and interlocks | Depends on the quality of the HMI design |
| SCADA and historian | Trends, alarms, and event history | Limited to tags that are exposed and logged |
| OPC or gateway browsing tools | Read tags via a standard interface | Read-only use preferred, mind load on the server |
| Network monitoring tools | Communication health and device status | Use approved passive methods on live control networks |
| OT asset and configuration monitoring | Detect program changes and configuration drift across controllers | Capabilities and platform support vary |

### Structured Monitoring Workflow

```mermaid
flowchart TD
    A["Fault or unexpected behavior"] --> B["Confirm correct controller and read-only access"]
    B --> C["Compare online program to baseline"]
    C --> D{"Programs match?"}
    D -- "No" --> E["Record and explain differences before proceeding"]
    D -- "Yes" --> F["Read diagnostic buffer and status"]
    E --> F
    F --> G["Identify the misbehaving output or tag"]
    G --> H["Cross-reference: list writers and readers"]
    H --> I["Online logic view: find first false condition"]
    I --> J["Build a watch table along the signal path"]
    J --> K{"Fast or intermittent event?"}
    K -- "Yes" --> L["Set up triggered trace with pre-trigger"]
    K -- "No" --> M["Identify the point where the value diverges from expected"]
    L --> M
    M --> N["Confirm with physical measurement if a field or I/O issue is suspected"]
    N --> O["Correct through change process, verify, document"]
```

**Step-by-step summary**

1. **Connect safely:** correct device, least privilege, read-only where possible.
2. **Verify the program:** online versus baseline comparison.
3. **Read diagnostics:** buffer, mode, forces, resources.
4. **Locate the symptom** in the logic using cross-reference.
5. **Trace backward** using the online view to the first false condition.
6. **Group values** in a watch table across the signal path.
7. **Capture** fast or intermittent behavior with a triggered trace.
8. **Confirm physically** when the evidence points to I/O, wiring, or a field device.
9. **Change under control**, then verify and document.
10. **Save** useful watch tables, trace setups, and findings for reuse.

### Worked Example: Output Flickers Although the Logic Looks Correct

**Symptom:** The output `Valve_Open` turns on and immediately off during the fill sequence, though the rung in the main sequence is true.

1. **Connect and compare.** The online and offline programs match, so the display can be trusted.
2. **Online view.** In the sequence rung, the `Valve_Open` coil is true during step 3. The physical output LED flickers.
3. **Cross-reference `Valve_Open`.** Two writers are listed: the sequence rung in `FC_Sequence`, and a rung in `FC_Manual` that writes the same output when manual mode is inactive.
4. **Reasoning.** `FC_Manual` executes after `FC_Sequence` in the scan. When manual mode is off, its rung drives the output false, overwriting the sequence result.
5. **Confirm with a trace.** A trace of `Valve_Open` in both blocks (via temporary intermediate tags) shows the true value from the sequence, followed by the false value from the manual block, in every scan.
6. **Correction.** Combine both conditions into a single output rung, or route both requests through one selection block. This is a logic change, so it goes through the change process with an offline edit, review, test, and baseline update.
7. **Verification.** After the change, the cross-reference shows a single writer, and the trace shows a stable output.

**Lesson:** The online view alone showed a correct rung, and the cross-reference exposed the second writer. Together they explained the behavior.

**Example: The pattern in Structured Text**

A safe pattern makes one block the single owner of an output, and selects among requests:

```st
FUNCTION_BLOCK FB_ValveOutput
VAR_INPUT
    AutoMode     : BOOL;
    AutoOpenReq  : BOOL;   // From the sequence
    ManualOpenReq: BOOL;   // From the manual control screen
    Interlock_OK : BOOL;   // Permissive that must be true to open
END_VAR
VAR_OUTPUT
    OpenCmd      : BOOL;   // The only writer of the physical output tag
END_VAR

IF NOT Interlock_OK THEN
    OpenCmd := FALSE;
ELSIF AutoMode THEN
    OpenCmd := AutoOpenReq;
ELSE
    OpenCmd := ManualOpenReq;
END_IF;
END_FUNCTION_BLOCK
```

Making one function block the sole writer of the output removes the ambiguity, and it puts the interlock in a single, visible place. The same output is then easy to find with a cross-reference, since it has exactly one writer.

### Choosing Between the Tools

| Situation | First tool | Then |
| --- | --- | --- |
| Output not turning on | Online logic view, trace back to first false condition | Cross-reference the false condition's writers |
| Output behaves inconsistently | Cross-reference for multiple writers | Trace to observe the overwriting |
| Intermittent fault | Triggered trace with pre-trigger | Watch table for related values |
| Unknown side effects of a planned change | Cross-reference for all uses | Program compare after the change |
| Suspicion that the controller differs from the documentation | Program compare | Upload and review, then version control |
| Analog value looks wrong | Watch table with raw and scaled values | Loop measurement at the terminal |
| Slow or unstable scan | Scan time and resource view | Cross-reference call structure, review heavy blocks |
| Communication problem | Communication status and diagnostic buffer | Network tools, error counters |
| Tag changing without a program writer | Cross-reference (no writers) | Check HMI, communication mappings, and external clients |

### Performance and Load Considerations

- Each monitored item requires communication between the workstation and the controller. Large lists at fast update rates can add measurable load.
- Trace functions may use controller memory and processing time, and the maximum trace length and sampling rate are limited by the platform.
- Multiple simultaneous engineering connections can compete for controller communication resources. Platforms limit the number of concurrent connections.
- On a heavily loaded controller, watch scan time while adding monitoring, and reduce the scope if scan time rises.
- Prefer **event-driven** or **triggered** capture over continuous high-rate logging when hunting rare events.

### Documentation and Record Keeping

- Save **standard watch tables** with the project for each machine and sequence, so a technician starts from a known-good view.
- Export **traces** (screenshots or data files) and attach them to fault reports.
- Record the **cross-reference findings** (writers, readers, conflicts) in the troubleshooting notes.
- Keep **comparison reports** with change records.
- Note the **date, controller, program version, and user** for each session, so results can be reproduced.

### Cybersecurity Aspects

- Engineering connections are **privileged**. Restrict who can go online, and log connections where the platform supports it.
- Use **encrypted communication** and authenticated sessions when the controller supports them.
- Avoid leaving **persistent online sessions** open on unattended laptops.
- Control **remote access** to engineering functions with approval, time limits, and monitoring.
- Treat **exported programs, traces, and cross-reference files** as sensitive, since they reveal the control logic and the plant structure.
- Detect unauthorized changes through periodic online-versus-baseline comparisons.

Available features vary by product and version, and requirements often follow IEC 62443 or the site's security policy.

### Common Mistakes and Best Practices

| Common mistake | Consequence | Best practice |
| --- | --- | --- |
| Trusting the online view without comparing to the baseline | Diagnosing logic that is not what is running | Compare online to offline first |
| Connecting to the wrong controller | Observations (or changes) on the wrong machine | Verify identity by name, address, and module data |
| Reading a coil as the physical output state | Missed force, disable, or wiring fault | Compare logic state, force table, output LED, and field measurement |
| Ignoring the number of writers | Missed overwriting conflicts | Check the writer list of every misbehaving tag |
| Assuming an empty writer list means nothing changes the tag | Missed HMI or external writes | Check HMI scripts, communication tags, and other controllers |
| Using the live monitor for fast events | Missed glitches | Use triggered traces with pre-trigger |
| Misreading data formats | Wrong conclusions (signed versus unsigned, byte order) | Display both raw and formatted values, verify data types |
| Oversized watch lists and fast traces | Increased scan time and communication load | Keep lists focused, watch controller resources |
| Writing or forcing values from a monitor table | Unplanned equipment action | Use read-only tables for observation, follow override procedures |
| Making online edits without a record | Program and baseline drift apart | Change control, immediate baseline update |
| Leaving unsaved findings in a session | Lost evidence and knowledge | Save tables, export traces, note results |
| Relying only on software for I/O faults | Overlooked wiring and field issues | Confirm with measurements at terminals |
| Removing unused tags without checking external users | Broken HMI or gateway links | Check external references before cleanup |

### Monitoring and Cross-Reference Checklist

- Correct controller identified, connection secured, least privilege used
- Online program compared to the approved baseline, and differences understood
- Diagnostic buffer, mode, force status, and resource use reviewed first
- Cross-reference run on the failing tag: writers, readers, and call context
- Number of writers checked for every suspect output
- External writers considered (HMI, communication, other controllers)
- Online logic traced back to the first false condition
- Watch table built along the full signal path, with raw and scaled values
- Data types and display formats verified
- Trace with trigger and pre-trigger used for intermittent or fast events
- Controller scan time and communication load observed while monitoring
- Physical confirmation performed for suspected I/O or field faults
- Any change made through the change process, with baseline and backups updated
- Findings, watch tables, and traces saved with the fault report

### Conclusion

Online monitoring shows what a running program is doing, and cross-reference tools show how its parts are connected. Used together, they turn logic troubleshooting into a disciplined search: start from the misbehaving output, list every writer, follow the first false condition upstream, group the related values in a watch table, and capture fast or intermittent behavior with triggered traces. Reliability depends on a few habits: verify that the online program matches the baseline, confirm the controller identity, observe read-only, distinguish the logic's view of an output from the physical state, treat multiple writers and external writers as prime suspects, and keep monitoring loads modest. When the evidence points beyond the software, confirm with measurements, and make any correction through the change process so that documentation, baselines, and backups stay aligned with the running system.

**Next Steps**

- Build standard watch tables and trace templates for each machine type on your site
- Practice tracing an output back to its physical input using cross-reference and online view on a simulator or training rig
- Run a multiple-writer and unused-tag review on an existing project and document the findings
- Set up a routine online-versus-baseline comparison for critical controllers

**Related Topics**

- Systematic troubleshooting methodology
- Using status indicators and diagnostic displays
- Fault codes and error handling
- Force and override functions and their risks
- Program compare and configuration drift detection
- Trace, trend, and data logging for intermittent faults
- Scan time, watchdog, and controller resource monitoring
- Change management on live systems
- HMI/SCADA diagnostic screens and historian trends
- Industrial network diagnostics
- Access control and cybersecurity for engineering connections
- Program structure and single-writer design principles