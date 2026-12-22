## Reverse Engineering Undocumented Code


### Overview

Reverse engineering undocumented PLC code is the disciplined recovery of *what a control system does and why* from the artifacts that remain: the running controller, its program, the field wiring, the HMI, and the people who operate it. The deliverable is not a translated program. It is a verified functional description from which a replacement can be designed, built, and tested.

The task is harder than reading code because PLC logic has properties that hide intent:

- **Scan-order dependence:** results depend on rung or network execution order within a cyclic scan, not only on logic structure.
- **Stateful memory:** retentive bits, latches, and step registers carry behavior across power cycles.
- **Implicit I/O contracts:** a contact instruction's meaning depends on the field device's wiring (normally open or normally closed).
- **External writers:** HMIs, SCADA, other PLCs, and message instructions can modify tags that no ladder rung writes.
- **Accumulated patches:** decades of workarounds for failed sensors, mechanical issues, and process quirks are encoded as logic with no comments.

**Key Points**

- Treat the legacy system as a *source of requirements*, not as a specification to be copied blindly.
- Preserve first, observe second, hypothesize third, verify last. Never modify the running system while investigating it.
- Combine three evidence streams (static code, dynamic behavior, human and document knowledge) and treat disagreements as investigation triggers.
- Document confidence levels. Every inferred meaning should be labeled as confirmed, probable, or unknown.
- Latent defects and unsafe behaviors will be found. Record them and decide explicitly whether to preserve or correct them.
- Behavior described here varies by PLC platform, firmware, and software version. Verify against the vendor documentation for the specific hardware.

### Why Documentation Goes Missing

| Cause | Typical consequence |
| --- | --- |
| OEM machine delivered without source or with only a compiled project | Only the controller image exists |
| Original integrator no longer exists | No design records, no contact |
| Offline project lost, only controller contents remain | Symbols, comments, and descriptions missing |
| Years of undocumented online edits | Controller differs from any archived project |
| Obsolete programming software or media (floppy, proprietary file formats) | Project cannot be opened on modern PCs |
| Staff turnover | Tribal knowledge leaves the plant |
| Proprietary or protected blocks | Logic not viewable |

### Prerequisites: Authorization, Safety, and Ground Rules

Before touching any system, establish these ground rules:

1. **Authorization and ownership.** Confirm the organization has the right to analyze the code. Licensing terms for OEM software, know-how or block protection, and applicable law may restrict analysis. Bypassing protection mechanisms without authorization may be illegal and is out of scope for this topic. The legitimate route is to request unprotected sources or password recovery through the vendor or OEM, with proof of ownership.
2. **Observe-only policy.** Use read-only or monitor-only connections where the platform allows. Do not force I/O, edit online, change modes (RUN/PROGRAM or RUN/STOP), or download to the controller on a production system.
3. **Management of change.** Log every connection to the controller, every tool used, and every artifact produced.
4. **Lockout and process safety.** Any test requiring actuation (stimulus experiments) is done on a bench, a simulator, or a de-energized, locked-out, and approved process state.
5. **Safety functions are separate.** Hardwired safety circuits and safety PLC logic are analyzed for understanding only. They are never altered or bypassed during analysis.
6. **Data handling.** Do not upload proprietary logic to external services (including AI assistants) unless policy permits.

### The Reverse-Engineering Workflow

```mermaid
flowchart TD
    A["Scope, authorize, define safety rules"] --> B["Acquire and preserve: backups, hashes, hardware inventory"]
    B --> C["Static analysis: inventory, cross-reference, call graph, idioms"]
    B --> D["Hardware and I/O survey: panels, wiring, networks"]
    C --> E["Dynamic analysis: read-only monitoring, logging, simulation"]
    D --> E
    E --> F["Behavioral model: state machines, cause-and-effect, timing"]
    F --> G["Document: tags, I/O list, functional spec, open questions"]
    G --> H["Validate: operator review, replay, shadow run"]
    H -->|Gaps found| C
    H -->|Accepted| I["Migration-ready functional specification"]
```

The workflow is iterative. Validation almost always exposes gaps that send the team back to static or dynamic analysis.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 380" width="660" height="380" role="img" aria-label="Evidence Triangulation (svg_diagram)">
<title>Evidence Triangulation (svg_diagram)</title>
<rect x="0" y="0" width="660" height="380" fill="#ffffff" stroke="#999999" />
<text x="330" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Evidence Triangulation (svg_diagram)</text>
<rect x="20" y="55" width="190" height="95" rx="8" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="115" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Static Evidence</text>
<text x="115" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Offline project, uploads,</text>
<text x="115" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">cross-references, call graph</text>
<rect x="235" y="55" width="190" height="95" rx="8" fill="#eaf6ea" stroke="#3a7d3a" />
<text x="330" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Dynamic Evidence</text>
<text x="330" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Live data, trends, captured</text>
<text x="330" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">I/O logs, simulation results</text>
<rect x="450" y="55" width="190" height="95" rx="8" fill="#fdf1e3" stroke="#a8641a" />
<text x="545" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Human and Documents</text>
<text x="545" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Operators, schematics, HMI,</text>
<text x="545" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">P and ID, maintenance logs</text>
<line x1="115" y1="150" x2="250" y2="206" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="330" y1="150" x2="330" y2="206" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="545" y1="150" x2="410" y2="206" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="190" y="210" width="280" height="60" rx="8" fill="#f3f3f3" stroke="#555555" />
<text x="330" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Candidate Behavior Model</text>
<text x="480" y="245" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#000000">Conflict: re-investigate</text>
<line x1="330" y1="270" x2="330" y2="310" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="170" y="312" width="320" height="50" rx="8" fill="#e6e0f5" stroke="#5b3f9e" />
<text x="330" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#000000">Validated Functional Specification</text>
</svg>

### Phase 1: Scoping

Define the boundary before collecting data:

- **Assets in scope:** controllers, remote I/O racks, drives with embedded logic, HMIs, safety relays, gateways.
- **Objective:** like-for-like replacement, functional upgrade, or consolidation. The objective determines how much behavior must be preserved exactly.
- **Criticality ranking:** classify functions as safety, product quality, equipment protection, throughput, or convenience. Higher classes demand higher verification rigor.
- **Success criteria:** for example, "all documented sequences reproduced on a simulator, 100% of safety interlocks traced to a verified source."
- **Time windows:** identify when the plant allows connection, monitoring, and observation of rare modes (start-up, changeover, cleaning, fault recovery).

### Phase 2: Acquisition and Preservation

The first technical action is to capture and freeze everything available.

**Acquisition checklist**

1. Record controller identity: catalog or part number, firmware revision, serial number, memory size, battery status, installed memory card.
2. Upload the program and configuration with the vendor's software. Store the raw file untouched, then work on copies.
3. Locate every archived project in file servers, engineering laptops, vendor emails, and backup tapes. Compare any found copy against the controller (offline-versus-online compare) to determine whether it is current.
4. Compute and record cryptographic hashes (for example SHA-256) of every artifact. Store in version control or write-once storage.
5. Export to open or text formats where supported (XML, ASCII, instruction-list text) for diffing and scripting.
6. Photograph panels, rack layouts, nameplates, DIP switch and jumper settings, and terminal labels.
7. Archive HMI/SCADA projects, alarm lists, recipe files, and historian configuration. They are often the best surviving documentation.
8. Capture the data-table state (values and retentive memory) at a known plant state, since initial values may encode set points and calibration.

**Platform-specific acquisition notes** (behavior varies by CPU family, firmware, and software version):

| Platform family | Typical considerations |
| --- | --- |
| Rockwell PLC-5 / SLC 500 | Upload retrieves ladder and data table. Symbols and descriptions typically live only in the offline project database, so a missing offline file means addresses without names. |
| Rockwell Logix (ControlLogix/CompactLogix) | Upload typically recovers tag names and many descriptions. Source-protected routines may not be viewable. Export to L5X (XML) enables scripting. |
| Siemens S7-300/400 (STEP 7 Classic) | Block upload yields code without symbol table or most comments, because those reside in the offline project. Hardware configuration can be read from the station. Know-how-protected blocks cannot be viewed. |
| Siemens S7-1200/1500 (TIA Portal) | Upload from device can recover blocks and hardware configuration. Comments and some symbolic details may be incomplete. Behavior is version-dependent. |
| Mitsubishi (GX Works) | Comments may be stored in a separate memory area or only offline. Check how the project was originally configured. |
| Omron, Schneider, and others | Some platforms optionally store symbols and comments in controller memory or on a memory card. Check each vendor's upload behavior. |
| IEC 61131-3 runtime-based (CODESYS family) | The project archive may be retrievable from the target. Behavior is vendor-implementation-specific. |

When logic is **compiled or protected** and cannot be read, fall back to black-box characterization: stimulus-and-response observation of I/O, plus vendor or OEM recovery channels.

### Phase 3: Static Analysis

Static analysis extracts structure and candidate meaning from the code without running experiments.

#### Step 1: Inventory

Build a catalog of program organization units: tasks and their periods or priorities, programs, routines or function blocks, interrupt and startup blocks, and the hardware configuration. Note the language of each unit (ladder, structured text, function block diagram, instruction list, sequential function chart).

#### Step 2: Cross-reference analysis

For every address or tag, determine who reads it and who writes it:

- **Written but never read** may be a dead output, or may be consumed externally (HMI, another PLC).
- **Read but never written** may be a physical input, an HMI-written command, a constant, or evidence of missing or removed logic.
- **Written from multiple places** needs scrutiny for double-coil conflicts, last-writer-wins behavior, and the latch/unlatch pairs that are legitimate.

Cross-reference tools built into vendor software are useful but limited to the project. They cannot show external consumers, so supplement with HMI tag databases, communication configurations, and message instructions.

#### Step 3: Call graph and execution order

Map which routines call which, and in what order the scheduler executes them. Because scan order determines results, record the rung or network sequence for every routine that writes shared state.

#### Step 4: Idiom recognition

Most legacy logic is assembled from a small set of recurring patterns. Recognizing them accelerates comprehension.

| Pattern | Signature | Likely intent | Verification |
| --- | --- | --- | --- |
| Seal-in (latch) | Output contact in parallel with start condition, stop in series | Start/stop motor or sequence control | Confirm stop wiring polarity |
| Set/reset latch | Separate set and reset instructions on one bit | Memory of event or fault | Find the reset path (may be external) |
| One-shot | Bit true for one scan on a transition | Edge-triggered action | Check scan-order placement |
| On-delay timer | Timer with enable and done bit gating an output | Debounce, startup delay, timeout | Compare preset to process timing |
| Step register | Integer compared to constants, moved on conditions | Sequencer or state machine | Build the state table |
| Shift register or drum | Bit-shift on a pulse | Product tracking, sequencing | Trace the clock source |
| Scaling | Multiply/divide or linear-scale blocks on analog values | Raw counts to engineering units | Check sensor range |
| Indirect addressing | Index or pointer used in an address | Table-driven logic, recipes | Enumerate the index range |
| Interlock chain | Many permissives in series on an output | Equipment protection | Trace each condition to a field device |
| Workaround patch | Odd condition with a magic number or timer | Compensation for a hardware problem | Interview maintenance staff |

#### Step 4a: Extract Boolean equations

Convert rungs to Boolean expressions to reveal intent. A start/stop seal-in rung becomes:

$$RUN = (START + RUN) \cdot STOP_{NC} \cdot \overline{FAULT}$$

where $+$ denotes OR, $\cdot$ denotes AND, and $\overline{FAULT}$ denotes the normally-true "no fault" condition. The notation also highlights the wiring dependence: an `XIC` on a stop input implies the field contact is wired normally closed (so the input is ON when healthy).

**Example**

An undocumented SLC 500-style program controls a tank fill-and-discharge cycle. Only the following ladder listing was recovered, with no symbols or comments. The notation is textual and abbreviated (`||` means parallel branch).

```text
0000  [ XIC I:1/0 || XIC B3:0/0 ]  XIC I:1/1  XIO B3:0/5   -> OTE B3:0/0
0001  XIC B3:0/0  EQU N7:0 0  XIO I:1/4                      -> MOV 1 N7:0
0002  EQU N7:0 1  XIC I:1/4                                   -> MOV 2 N7:0
0003  EQU N7:0 2                                              -> TON T4:1 (base 1.0, pre 3)
0004  EQU N7:0 2  XIC T4:1/DN                                 -> MOV 3 N7:0
0005  EQU N7:0 3  XIC I:1/5                                   -> CTU C5:0 (pre 9999)  MOV 0 N7:0
0006  EQU N7:0 1                                              -> OTE O:2/1
0007  EQU N7:0 3                                              -> OTE O:2/2
0008  EQU N7:0 1                                              -> TON T4:2 (base 1.0, pre 60)
0009  XIC T4:2/DN                                             -> OTL B3:0/5
```

The analysis proceeds as follows:

1. **Step register found.** `N7:0` is compared to 0, 1, 2, 3 and loaded with successive values: a four-state sequencer.
2. **Outputs mapped to states.** `O:2/1` is on only in state 1, and `O:2/2` is on only in state 3.
3. **Timers interpreted.** `T4:1` (3 s) runs in state 2 and advances to state 3, so it is a settling delay. `T4:2` (60 s) runs in state 1 and sets `B3:0/5`, so it is a fill timeout fault.
4. **Counter interpreted.** `C5:0` counts once per completed cycle. Rungs on the same scan are evaluated in order, and `MOV 0 N7:0` makes the rung false on the next scan, which produces exactly one count.
5. **Cross-reference check.** `B3:0/5` is latched by `OTL` but has no `OTU` anywhere, so the reset must come from outside the logic (HMI write, force, or program-mode edit). The HMI tag database must be searched.

**Proposed symbol dictionary**

| Address | Proposed symbol | Evidence | Confidence |
| --- | --- | --- | --- |
| I:1/0 | Start_PB | Parallel with seal-in on run latch | Probable |
| I:1/1 | Stop_PB_NC | `XIC` in series with run latch, so wired normally closed | Probable; verify at terminals |
| I:1/4 | Tank_High_Level | Advances step 1 to step 2 | Probable |
| I:1/5 | Tank_Empty | Ends discharge, advances cycle | Probable; verify polarity |
| B3:0/0 | Run_Latch | Seal-in structure | Confirmed by logic |
| B3:0/5 | Fill_Timeout_Fault | Set by 60 s timer, no reset in logic | Probable |
| N7:0 | Cycle_Step | Compared and loaded as a sequencer | Confirmed by logic |
| O:2/1 | Fill_Valve | On only in step 1 | Probable; verify field device |
| O:2/2 | Discharge_Pump | On only in step 3 | Probable; verify field device |
| C5:0 | Batch_Count | Increments once per cycle | Confirmed by logic |

**Output**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Filling : Run latch on, tank not high
    Filling --> Settling : High level reached
    Settling --> Discharging : 3 s timer done
    Discharging --> Idle : Tank empty, batch count plus 1
    Filling --> Filling : 60 s timeout sets fault, valve stays open
```

**Findings recorded from this example**

- **Latent hazard:** output rungs 0006 and 0007 are gated only by the step register, not by the run latch. After a fill timeout the run latch drops, but `N7:0` remains 1 and the fill valve stays open. Whether this was intentional must be determined with the process owner. It must be documented and either preserved (with justification) or deliberately corrected in the replacement, never silently changed.
- **Open question:** if the tank is already at high level when the run latch turns on, rung 0001 cannot start the cycle (it requires `I:1/4` to be false). The condition may be an intentional "must be empty" precondition or an oversight.
- **External dependency:** the fault reset path is unknown until the HMI is analyzed.

#### Step 5: Automate with scripting

When the project exports to a text or XML format, scripts can build cross-references and call graphs across thousands of rungs. The following Python script processes a Rockwell L5X export (ladder routines only) and reports tags with multiple writers, written-but-unread tags, read-but-unwritten tags, and a Graphviz DOT call graph.

```python
#!/usr/bin/env python3
"""Cross-reference and call-graph extractor for L5X ladder (RLL) exports.

Limitations: operands containing nested parentheses (for example CPT
expressions) are not fully parsed. Structured Text and FBD are skipped.
"""
import re
import sys
import xml.etree.ElementTree as ET
from collections import defaultdict

# instruction -> index of the operand that is written
WRITE_OPERAND = {
    "OTE": 0, "OTL": 0, "OTU": 0,
    "TON": 0, "TOF": 0, "RTO": 0,
    "CTU": 0, "CTD": 0, "RES": 0,
    "MOV": 1, "COP": 1, "CPT": 0,
    "ADD": 2, "SUB": 2, "MUL": 2, "DIV": 2,
}
INSTR_RE = re.compile(r"([A-Z_][A-Z0-9_]*)\(([^()]*)\)")


def analyze(path):
    root = ET.parse(path).getroot()
    reads, writes = defaultdict(list), defaultdict(list)
    calls = []
    for prog in root.iter("Program"):
        pname = prog.get("Name")
        for rout in prog.iter("Routine"):
            if rout.get("Type") != "RLL":
                continue
            rname = rout.get("Name")
            for rung in rout.iter("Rung"):
                text_el = rung.find("Text")
                if text_el is None or not text_el.text:
                    continue
                loc = f"{pname}/{rname}/rung {rung.get('Number')}"
                for instr, arglist in INSTR_RE.findall(text_el.text):
                    args = [a.strip() for a in arglist.split(",")]
                    if instr == "JSR":
                        calls.append((f"{pname}/{rname}", f"{pname}/{args[0]}"))
                        continue
                    w = WRITE_OPERAND.get(instr)
                    for i, a in enumerate(args):
                        if not re.match(r"[A-Za-z_]", a):
                            continue  # skip literals and '?' placeholders
                        (writes if i == w else reads)[a].append((loc, instr))
    return reads, writes, calls


def report(reads, writes, calls):
    print("== Tags written from more than one location ==")
    for tag, sites in sorted(writes.items()):
        if len({s[0] for s in sites}) > 1:
            print(f"{tag}: " + "; ".join(f"{l} [{i}]" for l, i in sites))
    print("\n== Written but never read in logic ==")
    for tag in sorted(set(writes) - set(reads)):
        print(tag)
    print("\n== Read but never written in logic ==")
    for tag in sorted(set(reads) - set(writes)):
        print(tag)
    print("\ndigraph calls {")
    for a, b in sorted(set(calls)):
        print(f'  "{a}" -> "{b}";')
    print("}")


if __name__ == "__main__":
    r, w, c = analyze(sys.argv[1])
    report(r, w, c)
```

**Output** (illustrative, from a hypothetical export)

```text
== Tags written from more than one location ==
Fault_Latch: MainProg/Alarms/rung 4 [OTL]; MainProg/Alarms/rung 9 [OTL]; MainProg/Reset/rung 2 [OTU]

== Written but never read in logic ==
Batch_Count

== Read but never written in logic ==
HMI_Reset_Cmd
Tank_High_Level

digraph calls {
  "MainProg/MainRoutine" -> "MainProg/Alarms";
  "MainProg/MainRoutine" -> "MainProg/Sequence";
}
```

Interpretation: `Batch_Count` is likely consumed by the HMI or a historian. `HMI_Reset_Cmd` is likely written externally. `Tank_High_Level` is probably a mapped physical input. Each hypothesis still needs confirmation from the I/O configuration and the HMI tag database.

### Phase 4: Dynamic Analysis

Dynamic analysis observes the system in operation to confirm or refute hypotheses from static analysis.

#### Read-only observation techniques

- **Online monitoring** of rungs and data tables during normal production, with no forcing and no edits.
- **Trending and data logging** of selected tags at fixed intervals, time-stamped against plant events (shift changes, product changeovers, alarms).
- **Snapshot differencing:** capture the data table in two distinct plant states (for example "idle" and "running"), then diff to identify which bits and words correspond to which behavior.
- **Event-triggered capture:** log a window of values around a transition (for example, from one step to another) to reconstruct sequence timing.
- **Network traffic capture:** passive monitoring of industrial protocols (for example with a mirrored switch port and a protocol analyzer) can reveal which devices write which registers, including HMI commands and inter-PLC messaging. Use only on authorized networks.
- **HMI as a map:** screens, alarm text, and faceplates describe the operator's view of each tag.

#### Sampling and timing considerations

Logged data can only resolve events that last longer than the sampling interval. To capture an event whose shortest meaningful duration is $T_{min}$, choose a sampling period:

$$T_s \le \frac{T_{min}}{2}$$

This is a minimum rule of thumb. Faster sampling is preferable, and polling through a communications link may add jitter. Also, a discrete input pulse can only be seen reliably by the controller if its width exceeds the scan time plus input filter time:

$$t_{pulse} > T_{scan} + t_{filter}$$

#### Stimulus experiments

Experiments that change inputs or outputs belong on a **bench, simulator, or replica**, not the live plant. If a physical replica is unavailable, use an emulator or simulation tool where the vendor provides one for the platform. Availability and fidelity vary by platform and version.

**Safe experiment protocol**

1. Write a test plan stating the hypothesis, the stimulus, the expected response, and the abort criteria.
2. Obtain approval and apply lockout where actuators could move.
3. Execute, record, and compare to expected behavior.
4. Update the confidence level of the associated hypothesis.

### Phase 5: Hardware, I/O, and Network Survey

Code cannot be fully understood without the physical context.

- **I/O list reconstruction:** walk the panels and trace each terminal to its field device. Record channel, wire number, device tag, device type, and contact polarity (normally open or normally closed), and signal type (24 V DC discrete, 4-20 mA, thermocouple).
- **Polarity audit:** compare each input's logic usage (`XIC` or `XIO`) with the device's wiring to determine fail-safe versus non-fail-safe behavior.
- **Analog scaling:** record transmitter ranges, then verify scaling constants in the code against them.
- **Network topology and settings:** node addresses, baud rate, parity, protocol, and master/slave roles. Legacy serial and proprietary networks often have settings that exist only on DIP switches or in the configuration of devices that have no other record.
- **Third-party devices:** drives, instruments, barcode readers, and scales that exchange registers with the PLC contain "hidden" logic (for example drive parameters that implement ramp and interlock behavior).
- **Remote I/O and rack configuration:** rack addresses, group numbers, and module slot assignments.
- **Hardware lifecycle assessment:** identify modules, batteries, and memory cards at risk of failure, and confirm availability of spares.

### Phase 6: Behavioral Modeling

Raw observations become useful only when organized into models that stakeholders can review.

#### State machines

Convert step registers, sequence charts, and latch combinations into explicit states, with transitions and guard conditions. Each state should list the outputs active within it.

#### Cause-and-effect matrix

For protection and interlock logic, a matrix compresses many rungs into a reviewable table.

| Cause (condition) | Fill valve | Discharge pump | Alarm | Run latch |
| --- | --- | --- | --- | --- |
| Stop pushbutton pressed | No direct action* | No direct action* | None | Drops |
| Fill timeout (60 s) | No direct action* | No direct action* | Fault latched | Drops |
| High level reached | Closes (state change) | Unchanged | None | Unchanged |

*Marked because the legacy logic lacks explicit shutdown (see the latent hazard in the example), which this matrix makes visible.

#### Timing diagrams

For sequences with timers and interlocks, draw expected waveforms with the actual preset values. Timing diagrams expose race conditions and the effect of scan order.

#### Assumptions and open-questions register

Maintain a living log:

| ID | Question or assumption | Evidence for | Evidence against | Owner | Status |
| --- | --- | --- | --- | --- | --- |
| Q-01 | How is fault latch B3:0/5 reset? | No `OTU` in logic | None | HMI analysis | Open |
| Q-02 | Is "must start empty" intended? | Rung 0001 structure | None | Process engineer | Open |

### Phase 7: Documentation Deliverables

| Deliverable | Contents |
| --- | --- |
| Hardware and I/O list | Rack layout, module list, channel-to-field-device mapping, polarity |
| Tag/symbol dictionary | Address, proposed name, description, units, evidence, confidence |
| Program structure map | Tasks, routines, call graph, execution order |
| Sequence of operation | Narrative plus state diagrams for each machine or process unit |
| Cause-and-effect matrix | Interlocks, permissives, trips |
| Network and communications map | Devices, protocols, addresses, data exchanged |
| Defect and risk register | Latent hazards, dead code, undocumented workarounds, decisions taken |
| Traceability matrix | Legacy rung or block, requirement, new implementation, test case |
| Open-questions register | Unresolved items and owners |

Name the confidence level of each item explicitly (confirmed by test, confirmed by documentation, inferred from logic only, unknown).

### Phase 8: Validation

Validate the recovered model before relying on it for migration.

1. **Operator and maintenance review.** Walk through the sequence of operation with the people who run the plant. Operators often immediately spot missing or incorrect behaviors.
2. **Record-and-replay.** Log a representative period of legacy inputs and outputs (including start-up, changeover, and fault events), feed the logged inputs into the model or the new logic on a simulator, and compare outputs. A replay equivalence metric:

$$E = \frac{N_{match}}{N_{samples}} \times 100\%$$

Timing comparisons require tolerance: events may be considered equivalent when $|t_{new} - t_{legacy}| \le \Delta t$, where $\Delta t$ should not be smaller than the larger of the two scan times.

3. **Coverage tracking.** Measure how much of the legacy logic has verified behavior:

$$C = \frac{N_{verified}}{N_{total}} \times 100\%$$

where $N_{total}$ counts rungs, networks, or documented behaviors, and $N_{verified}$ counts those confirmed by test or documentation. Rungs unverified after testing should be classified as dead code, rare-mode logic, or unknown.

4. **Shadow mode.** Where practical, connect a new controller to the same inputs with its outputs disabled, then compare its computed outputs against the legacy controller's actual outputs over weeks of operation.
5. **Factory acceptance and commissioning tests** derived from the traceability matrix, including safety-related functions and fault-recovery paths.
6. **Cutover and rollback plan.** Keep the legacy controller, program backups, and wiring intact until the new system has proven stable.

### Semantics That Do Not Survive Translation

Behavior preserved on paper can still differ after migration. Check these differences between the legacy and target platforms.

| Area | Hazard |
| --- | --- |
| Scan and I/O update model | Synchronous versus asynchronous I/O updates change when inputs are sampled and outputs applied |
| Data width and overflow | 16-bit integer wraparound in legacy math versus 32-bit target types |
| Math and rounding | Different truncation, rounding, and floating-point behavior |
| Timer resolution and accumulation | Time bases, update behavior while disabled, and reset semantics |
| Counter and one-shot behavior | Rung-transition counting versus edge-instruction semantics |
| First-scan and startup | Differences in startup blocks, first-scan flags, and retentive initialization |
| Retentive memory | What survives power loss or mode change |
| Bit/word aliasing | Bits addressed within words, file overlays, and indirect addressing across boundaries |
| Execution order | Block or rung ordering semantics, interrupt priority, and task scheduling |
| Communications | Message timing, byte order, and data-type packing |

Vendor conversion utilities exist for several legacy-to-current migrations. Confirm availability and limitations in current vendor documentation. Automated conversion yields code in the new syntax, but it does not provide understanding. The behavioral model and validation work are still required.

### Tooling and Automation

- **Vendor engineering software:** cross-reference, compare, trending, and online-monitor features.
- **Export formats:** XML and ASCII/text exports for version control, diffing, and scripting. Examples include Rockwell L5X, Siemens exchange formats, PLCopen XML where supported, and instruction-list text.
- **Version control:** commit every export and generated document so that analysis is traceable and reviewable.
- **Scripting:** Python or similar for cross-reference extraction, call-graph generation (Graphviz DOT), tag-name pattern analysis, and dead-code reports.
- **Protocol analyzers:** for passive traffic inspection and mapping.
- **Simulators and emulators:** for stimulus experiments and replay.
- **AI-assisted summarization:** language models can draft candidate explanations of rungs or blocks and suggest symbol names. Outputs must be treated as hypotheses to verify, and proprietary logic should only be shared with approved services. [Unverified] Accuracy on obscure legacy dialects varies and is not guaranteed.

### Common Mistakes

- **Modifying the live system while investigating it.** Even harmless-looking online edits can alter behavior or scan time.
- **Trusting old comments or drawings over the running logic.** Documents drift. The controller's behavior is the ground truth for what *is* happening, while process owners define what *should* happen.
- **Ignoring external writers.** Many "dead" bits are driven by an HMI, SCADA, or another PLC.
- **Assuming contact polarity.** Always confirm field wiring.
- **Silently "fixing" defects.** Undocumented corrections break traceability and may remove behavior the plant depends on.
- **Skipping rare modes.** Cleaning cycles, manual modes, and fault recovery paths may only be exercised monthly or annually.
- **Equating conversion with comprehension.** A converted program that nobody understands is a new legacy system.
- **Neglecting safety classification.** Safety-related behavior needs the highest verification rigor and independent review.

**Conclusion**

Reverse engineering undocumented PLC code is a structured investigation that blends static code analysis, live observation, hardware and field verification, and conversations with the people who run the process. Its value lies in the recovered, verified functional specification: a tag dictionary, I/O list, state models, cause-and-effect matrices, and a register of defects and open questions. Preserving the legacy system, working observe-only, documenting confidence levels, and validating by replay and shadow operation turn an opaque controller into a well-understood requirement set. That set can then support a safe migration, whether like-for-like or redesigned.

**Related Topics**

- Legacy PLC Platform Lifecycle and Obsolescence Assessment
- Backup, Archive, and Version Control for Controller Projects
- Cross-Reference and Dead-Code Analysis Techniques
- Recovering Documentation from HMI and SCADA Projects
- Passive Industrial Network Capture and Protocol Analysis
- Ladder Logic Idioms and Pattern Libraries
- Converting Legacy Ladder to IEC 61131-3 Languages
- Scan-Cycle Semantics and Timing Equivalence Across Platforms
- Simulation and Emulation for Legacy Logic Replay
- Shadow-Mode Commissioning and Cutover Planning
- Functional Safety Review of Legacy Interlocks
- Management of Change for Control System Migrations