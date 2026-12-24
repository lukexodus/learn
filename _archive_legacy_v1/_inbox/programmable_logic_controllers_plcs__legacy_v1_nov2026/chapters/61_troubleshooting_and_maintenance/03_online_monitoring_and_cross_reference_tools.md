## Online Monitoring and Cross Reference Tools


### Overview

Online monitoring and cross reference tools are the two core diagnostic features of PLC programming software. **Online monitoring** shows the live state of a running controller's logic and data, such as bits, timers, counters, analog values, and instruction power flow. **Cross reference** is a static, project-wide index that shows where every tag, address, or variable is used and how (read, write, or both).

Used together, they let a technician move from a symptom ("the conveyor will not start") to a root cause ("a permissive contact on rung 14 is false because a guard switch input is off") quickly and safely.

**Key Points**

- Online monitoring answers **"What is the logic doing right now?"**
- Cross reference answers **"Where is this element used, and what can change it?"**
- Neither tool replaces physical verification (meter, scope, visual inspection) of field devices.
- Menu names, shortcuts, and some capabilities differ by vendor, product, and firmware version. Verify against your platform's documentation.

### Foundational Concepts

#### Offline vs. Online

- **Offline:** The project exists only on the engineering workstation. Edits do not affect any controller.
- **Online:** The programming software has an active communication session with a controller (over Ethernet, serial, USB, or fieldbus gateway). Live data is visible, and, with the right permissions, data values can be changed and logic edited.

#### Project Match

Live monitoring is only meaningful when the **project on the workstation matches the program in the controller**. If they differ, rung numbers, addresses, and highlighting may not correspond to what is actually executing. Most platforms detect a mismatch (by checksum, timestamp, or signature) when going online and offer these options:

| Option | Meaning |
| --- | --- |
| Upload | Copy the controller's program to the workstation |
| Download | Overwrite the controller's program with the workstation project |
| Go online anyway / Compare | View the differences first, or monitor without changing either side |

Choose carefully: a download can stop the controller and overwrite data values.

#### Scan Cycle Refresher

A PLC repeatedly executes a **scan cycle**: read inputs, execute the program, write outputs, and service communications. Monitoring data is delivered through the communications portion of this cycle, so what you see is a snapshot, not a continuous analog signal.

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

Here $T_{in}$ is input update time, $T_{prog}$ is program execution time, $T_{out}$ is output update time, and $T_{comm}$ is time spent servicing communications (including monitoring requests).

Two practical consequences:

1. **Short events can be missed.** A pulse shorter than roughly $T_{scan}$ plus any input filter time may never be seen by the program or by the monitor. As a rule of thumb, a pulse of width $t_p$ is reliably observable only if $t_p > T_{scan} + t_{filter}$.
2. **Heavy monitoring can add load.** Large watch lists, many open editors, and fast trends increase $T_{comm}$. Impact varies by platform.

### Online Monitoring Techniques

#### 1. Logic Editor Status Display (Power Flow)

When online, the graphical editor (ladder, function block diagram, or similar) shows the live state of elements:

- Contacts and coils are highlighted (commonly colored) when true or energized.
- Instruction blocks display live values (timer accumulated value, counter count, comparison operands).
- Rungs show continuity, so you can see where power flow stops.

**How to read a rung when troubleshooting**

1. Find the first element, reading left to right, that blocks power flow.
2. Confirm whether the blocking element is an **input** (check the field device) or **internal logic** (follow it upstream).
3. Repeat until you reach a physical input, a timer, a communication tag, or a manual setpoint.

Highlight colors, and whether Boolean state is shown on instructions or on rails, are platform-specific.

#### 2. Watch Tables / Data Monitoring Windows

A **watch table** (also called a watch window, data monitor, or animation table) lists selected addresses and shows their live values in one place. It is more efficient than scrolling through logic and lets you group related signals, such as all permissives for one machine.

**Example**

| Name | Address | Display Format | Monitor Value | Modify Value |
| --- | --- | --- | --- | --- |
| Start_PB | `%I0.0` | Bool | TRUE |  |
| Stop_PB_NC | `%I0.1` | Bool | TRUE |  |
| Guard_Closed | `%I0.2` | Bool | FALSE |  |
| Overload_OK | `%I0.3` | Bool | TRUE |  |
| Conv_Run | `%Q0.0` | Bool | FALSE |  |
| Conv_Timer.ET | `DB1.DBD4` | Time | T#0ms |  |

In this table, `Guard_Closed = FALSE` is the visible blocker, so the next step is checking the guard switch and its wiring.

#### 3. Modifying Values Online

Most tools allow you to write a value to a data address while running. Typical uses:

- Changing a setpoint or preset (for example, a timer preset during commissioning).
- Setting a bit to test a sequence step.
- Writing a recipe value.

Modified values are generally **overwritten by program logic** on the next scan if the logic writes that address. Modification is therefore best suited to values the logic only reads.

#### 4. Forcing

**Forcing** overrides the value of an input or output (and, on some platforms, internal data) regardless of what the physical signal or logic dictates. The override persists until it is removed.

**Key Points**

- A forced input makes the program see a state that may not match the field device.
- A forced output can energize real equipment, including motors, valves, and robots.
- Most controllers indicate active forces with a status indicator or flag. Platforms differ on which address types can be forced and whether forced values survive a power cycle or mode change [version-dependent].
- Every force must be tracked and removed before returning the machine to service.

**Force vs. modify**

| Aspect | Modify (write) | Force |
| --- | --- | --- |
| Overridden by logic? | Yes, on the next write | No (held until removed) |
| Typical scope | Any writable data | I/O points (platform-specific) |
| Risk level | Moderate | High |
| Intended use | Setpoints, test data | Isolating field vs. logic faults |

#### 5. Trending and Trace

**Trends** plot values over time. Two broad categories exist:

- **Workstation-side trends:** The programming software polls the controller. Sampling is limited by communication timing and is usually not deterministic.
- **Controller-resident trace or data logging:** The controller samples per scan or per task and stores buffered data. This is more accurate for fast events and can use trigger conditions (for example, "capture 2 seconds before and after a fault").

To resolve an event of duration $t_{event}$ using polling, choose a sample period that satisfies the rule of thumb:

$$T_s \le \frac{t_{event}}{2}$$

If $T_s$ would have to be shorter than the achievable polling rate, use a controller-resident trace instead.

#### 6. Execution Control (Where Supported)

Some environments, especially IEC 61131-3 tools and text-based languages, provide:

- **Breakpoints:** halt execution at a chosen line or network.
- **Single-step / single-cycle:** advance execution one statement or one scan at a time.
- **Call stack inspection:** see the chain of program organization units (POUs) that led to the current position.

Halting a controller that drives real equipment can leave outputs in unsafe states. Use these features on simulators, test benches, or approved machine states only. Availability varies by platform and CPU.

#### 7. Online Editing

Many platforms allow logic changes while the controller runs (sometimes called online change, run-mode edit, or edit-in-run). Workflows commonly include a **pending/test/accept** sequence so edits can be reviewed or reverted.

**Key Points**

- Online edits take effect mid-run and can produce momentary output changes.
- Structural changes (adding or deleting I/O modules, changing data types, resizing arrays) are often not permitted online [platform-dependent].
- Always confirm the offline project is updated and saved after an online change. Otherwise the next download can silently remove the fix.

### Cross Reference Tools

#### What a Cross Reference Shows

A cross reference report is generated by the programming software from the project and typically lists, for a selected tag or address:

| Column | Description |
| --- | --- |
| Element | Tag, variable, or address (`Conv_Run`, `%Q0.0`) |
| Location | Program, routine, block, or network/rung number |
| Access type | Read (R), Write (W), or Read/Write |
| Instruction | The instruction using it (contact, coil, MOV, compare, and so on) |
| Description | Symbol comment or rung comment, if documented |

Cross references are **static analysis** of the project. They show where an element is used, not whether it is currently true. This is why they pair well with online monitoring: cross reference finds the candidates, and monitoring shows which one is actually active.

#### Core Uses

1. **Trace the cause of an output.** Find every location that writes a coil or output.
2. **Detect double-coil or multiple-writer conditions.** Two writers to the same output often cause erratic behavior because the last one executed wins each scan.
3. **Impact analysis before a change.** See everything that depends on a tag before renaming, re-typing, or removing it.
4. **Find unused elements.** Identify tags and I/O points that are declared but never referenced, useful for cleanup or spare-point identification.
5. **Locate all uses of a physical I/O address.** Confirm which logic depends on a given sensor or actuator before replacing hardware.
6. **Navigate quickly.** Double-clicking an entry normally jumps to the exact rung or line.

#### Related Reports

| Report | Purpose |
| --- | --- |
| **Assignment / address usage list** | Shows which I/O, bit memory, or device addresses are occupied, and by which access type, often as a bit-level map |
| **Call hierarchy / call tree** | Shows which blocks or routines call which others |
| **Dependency / usage structure** | Shows which blocks use or are used by others |
| **Unused tags / "not used" filter** | Lists declared but unreferenced elements |
| **Program compare** | Compares offline and online (or two project versions) to identify differences |

#### Limitations

- **Indirect addressing** (array indexing with variables, pointers, indirect register addressing, string-built addresses) may not resolve to specific elements. The report may show only the base address or array as accessed.
- **External consumers** such as HMI, SCADA, historians, OPC servers, and other PLCs are generally **not** included in the PLC project's cross reference.
- **Stale reports:** some tools require the cross reference to be regenerated or compiled after edits. Confirm the report reflects the current project.
- Elements accessed via system functions, messaging instructions, or communication mappings may be listed differently or not at all [platform-dependent].

### Vendor Tool Examples

The table below summarizes commonly encountered tools. Names and capabilities change between versions, so treat it as a starting point, not an authoritative menu map.

| Platform / Software | Online Monitoring | Cross Reference |
| --- | --- | --- |
| Rockwell Automation Studio 5000 Logix Designer | Rung status highlighting, Tag Monitor/Watch, Trends, Forces, online edits (test/assemble/finalize) | Cross Reference for a selected tag (`Ctrl+E` in many versions), Find All/Go To |
| Siemens TIA Portal (S7-1200/1500) | Monitoring on/off, Watch tables, Force tables, Trace, Test with program status | Cross-references (Inspector window and project tools), Assignment list, Call structure |
| CODESYS-based environments | Login, online monitoring in editors, write/force values, breakpoints, single cycle, online change | Cross Reference List, Call Tree |
| Mitsubishi GX Works | Monitor mode, device test, sampling trace | Cross reference by device |
| Omron Sysmac Studio | Online monitoring, data trace, online edit | Cross reference tab |
| Schneider Electric (Machine Expert / Control Expert) | Animation tables, online monitoring, online modification | Cross references |

### Practical Workflow: Tracing a Fault from Symptom to Root Cause

```mermaid
flowchart TD
    A["Symptom: Conveyor will not run"] --> B["Go online and confirm project match"]
    B --> C["Find output tag Conv_Run"]
    C --> D["Cross reference: list all writers"]
    D --> E{"More than one writer?"}
    E -- "Yes" --> F["Inspect each writer; resolve multiple-writer conflict"]
    E -- "No" --> G["Go to the single writing rung"]
    F --> G
    G --> H["Monitor rung: find first false condition"]
    H --> I{"Condition is physical input?"}
    I -- "Yes" --> J["Check field device, wiring, module LED"]
    I -- "No" --> K["Cross reference that internal tag and repeat upstream"]
    K --> H
    J --> L["Correct fault and verify normal operation"]
    L --> M["Remove forces and document the finding"]
```

### Worked Example: Conveyor Motor Will Not Start

**Scenario:** A conveyor motor output `Conv_Run` never energizes, though the operator presses Start.

**Example**

Program (IEC 61131-3 Structured Text, shown for clarity; the same logic could be ladder):

```pascal
// Network 1: Manual start/stop with seal-in
Conv_Run := (Start_PB OR Conv_Run)
            AND Stop_PB_NC
            AND Overload_OK
            AND Guard_Closed
            AND NOT EStop_Active;

// Network 2: Auto sequence (added during a later modification)
IF Auto_Mode AND Seq_Step = 3 THEN
    Conv_Run := FALSE;
END_IF;
```

**Step 1: Cross reference `Conv_Run`.**

**Output**

| Element | Location | Access | Instruction | Comment |
| --- | --- | --- | --- | --- |
| Conv_Run | Main / Network 1 | Read | Contact (seal-in) | Start seal-in |
| Conv_Run | Main / Network 1 | Write | Coil / assignment | Motor run command |
| Conv_Run | Main / Network 2 | Write | Assignment | Auto sequence stop |
| Conv_Run | Output_Map / Network 4 | Read | Move to `%Q0.0` | Output mapping |

The report shows **two writers** (Network 1 and Network 2) plus one reader. This is a potential multiple-writer conflict.

**Step 2: Monitor online.**

| Tag | Live Value |
| --- | --- |
| Start_PB | TRUE (during press) |
| Stop_PB_NC | TRUE |
| Overload_OK | TRUE |
| Guard_Closed | FALSE |
| EStop_Active | FALSE |
| Auto_Mode | FALSE |

`Guard_Closed = FALSE` blocks Network 1. Network 2 is inactive because `Auto_Mode = FALSE`.

**Step 3: Cross reference `Guard_Closed`.** It maps to `%I0.2`. Check the module channel LED, then the guard switch and wiring.

**Step 4: Correct the fault and verify.** Realign the guard switch, then observe that `Guard_Closed` becomes TRUE and `Conv_Run` seals in.

**Step 5: Address the latent defect.** The second writer in Network 2 can override the run command whenever `Auto_Mode` is active and the sequence is at step 3. Whether this is intended or a bug depends on design intent. Document it and refer it to the responsible engineer instead of changing it while diagnosing an unrelated fault.

**Conclusion:** Cross reference revealed the logic structure and the multiple writers. Online monitoring identified the live blocking condition. Neither alone would have been as fast.

### Illustration: Cross Reference Relationship

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="13">
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Cross Reference of Conv_Run (svg_diagram)</text>
<rect x="20" y="60" width="170" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />
<text x="105" y="82" text-anchor="middle" fill="currentColor">Network 1</text>
<text x="105" y="99" text-anchor="middle" fill="currentColor">Write: motor run command</text>
<rect x="20" y="140" width="170" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />
<text x="105" y="162" text-anchor="middle" fill="currentColor">Network 2</text>
<text x="105" y="179" text-anchor="middle" fill="currentColor">Write: auto sequence stop</text>
<rect x="235" y="100" width="170" height="70" rx="6" fill="none" stroke="#d9822b" stroke-width="2.5" />
<text x="320" y="130" text-anchor="middle" font-weight="bold" fill="currentColor">Conv_Run</text>
<text x="320" y="150" text-anchor="middle" fill="currentColor">(selected tag)</text>
<rect x="450" y="60" width="170" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />
<text x="535" y="82" text-anchor="middle" fill="currentColor">Network 1</text>
<text x="535" y="99" text-anchor="middle" fill="currentColor">Read: seal-in contact</text>
<rect x="450" y="140" width="170" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />
<text x="535" y="162" text-anchor="middle" fill="currentColor">Output_Map, Net 4</text>
<text x="535" y="179" text-anchor="middle" fill="currentColor">Read: copy to %Q0.0</text>
<line x1="190" y1="85" x2="235" y2="125" stroke="#888" stroke-width="1.5" />
<line x1="190" y1="165" x2="235" y2="145" stroke="#888" stroke-width="1.5" />
<line x1="405" y1="125" x2="450" y2="85" stroke="#888" stroke-width="1.5" />
<line x1="405" y1="145" x2="450" y2="165" stroke="#888" stroke-width="1.5" />
<text x="105" y="220" text-anchor="middle" fill="currentColor">WRITERS</text>
<text x="535" y="220" text-anchor="middle" fill="currentColor">READERS</text>
<text x="320" y="260" text-anchor="middle" fill="currentColor">Two writers to one tag = review for conflict</text>
</svg>

### Symptom-to-Tool Quick Reference

| Symptom | Primary Tool | Typical Action |
| --- | --- | --- |
| Output never energizes | Logic editor power flow + cross reference of the output | Find the first false condition upstream |
| Output flickers or behaves erratically | Cross reference (multiple writers), trend | Look for competing writers or oscillating conditions |
| Intermittent or one-scan faults | Controller-resident trace/data log with trigger | Capture before/after the event |
| Input appears stuck | Watch table + module diagnostics + meter | Compare logical state with the physical signal |
| Unknown tag usage before a change | Cross reference, call tree | Perform impact analysis |
| Suspected spare I/O point | Assignment list / unused filter | Confirm the address is unused before wiring |
| Timer or counter not reaching preset | Watch table (ET/ACC, preset, enable) | Verify the enable and reset conditions |
| Logic on controller differs from documentation | Program compare | Reconcile before any edit |

### Safety and Change-Control Considerations

**Key Points**

- **Treat every online action as a potential machine movement.** Modifying, forcing, or online-editing can start equipment without warning.
- **Follow the site's lockout/tagout and permit procedures**, and use the actual machine state, not only the screen, to decide whether an action is safe.
- **Use forces sparingly and track them.** Record who applied each force, why, and when. Remove all forces before restart.
- **Never bypass safety functions** (e-stops, guard interlocks, safety PLC logic) using monitoring or force features. Safety-rated logic typically has separate access protections and rules.
- **Back up before changing.** Save a copy of the controller program and data before online edits or downloads.
- **Match offline to online.** After any online change, upload or save so the project archive reflects the running program.
- **Respect access control.** Use passwords, roles, and source protection as defined by your organization's policy. Do not circumvent them.
- **Document findings.** Note the symptom, the tools used, the root cause, and the fix in the maintenance record.

Behavior may vary by controller model, firmware, and software version; confirm force persistence, online edit limits, and mode-change effects in the vendor's documentation for your hardware.

### Best Practices

1. Build **standing watch tables** for each machine or station (permissives, interlocks, key analogs, alarms) so diagnostics start from a known view.
2. Maintain **meaningful symbol names and comments** so cross reference results are readable without guesswork.
3. Run an **unused-element** and **multiple-writer** review as part of program acceptance and periodic maintenance.
4. Prefer **controller-resident trace** for fast or intermittent faults; use polled trends for slow processes.
5. Confirm **project match** before trusting any online display.
6. **Cross-check outside the PLC.** HMI, SCADA, and other controllers can read or write the same data and will not appear in the PLC cross reference.
7. **Verify physically.** If the display and the field disagree, suspect wiring, power, module configuration, or a forced value before suspecting the logic.
8. Keep **version-controlled archives** of known-good programs for comparison during troubleshooting.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Forgetting to remove a force | Machine behaves unexpectedly later, and the logic appears to be ignored | Check force indicators; use a force register |
| Trusting a mismatched project | Wrong rung or address investigated | Compare offline and online first |
| Assuming a cross reference is complete | Indirect or external uses missed | Search indirect addressing; check HMI/SCADA tags |
| Modifying a value that logic overwrites | Change "does not stick" | Cross reference to find the writer |
| Polling a trend too slowly | Short events not seen | Use controller-resident trace |
| Online edit not saved offline | Fix lost at next download | Upload or save immediately after the change |
| Heavy monitoring load | Increased scan or comms time | Limit watch lists and open editors |

### Next Steps and Practice

1. Build a watch table for one machine and label each entry as physical input, internal permissive, or output.
2. Pick one output, run a cross reference, and list every writer and reader. Identify any multiple-writer condition.
3. Practice a controlled forcing exercise on a simulator or test rig, including documenting and removing the force.
4. Configure a triggered trace and capture a simulated intermittent fault.
5. Compare two versions of a project and summarize the differences before any change.

**Related Topics**

- Program Compare and Version Control for PLC Projects
- Forcing I/O: Procedures, Limits, and Safety
- Data Logging and Trace Configuration
- Online Editing and Run-Mode Change Management
- Diagnosing Hardware Faults with Module Status and Diagnostic Buffers
- Ladder Logic Troubleshooting Strategies
- HMI and SCADA Tag Cross-Referencing
- PLC Program Backup, Restore, and Archival
- Simulation and Test Environments for PLC Programs