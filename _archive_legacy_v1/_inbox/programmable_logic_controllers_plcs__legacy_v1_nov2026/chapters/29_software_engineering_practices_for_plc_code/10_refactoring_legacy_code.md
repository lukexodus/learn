## Refactoring Legacy Code


### Overview

**Refactoring** is the disciplined practice of restructuring existing code to improve its internal quality (readability, modularity, testability, maintainability) **without changing its externally observable behavior**. **Legacy PLC code** is control software that is in service, critical to production, and difficult to change safely. It is usually characterized by missing documentation, cryptic names, address-based tags, duplicated logic, undocumented online edits, obsolete hardware or software platforms, and original authors who are no longer available. The term describes the condition of the code, not its age: a program written two years ago with no tests, no comments, and no structure is already legacy.

Refactoring PLC code differs from refactoring conventional software in several important ways:

- The program drives **physical equipment**. A behavioral change introduced "by accident" can injure people, damage machinery, or spoil product.
- **Automated test suites rarely exist**, and the safety net that normally makes refactoring cheap has to be built first.
- The code runs **continuously** in a plant that may tolerate only brief, scheduled downtime. Changes require a controller download, and some platforms require a mode change or restart.
- Many programs contain **latent behavior that the process depends on**, including timing quirks, scan-order dependencies, and workarounds for field problems. Removing "ugly" logic can remove a behavior someone relies on.
- Engineering tools often use **proprietary or binary project formats**, which limit diffing, automated transformation, and merging.
- The **running controller may differ from any file on record** because of undocumented online edits.
- Logic is interlinked with **HMI/SCADA screens, historians, alarm databases, recipes, and other controllers** that reference tag names and data layouts.
- Safety-related and validated systems require **formal change control, validation, and traceability** for every modification, including a refactoring.

**Key Points**

- Refactoring changes structure, not behavior. If behavior must change, that is a separate, separately approved change. Never mix the two in one release.
- First establish the **truth** (what is actually running), then build a **safety net** (characterization tests, simulation, baselines), and only then change code.
- Work in **small, reversible steps**, verify after each one, and keep a tested rollback path.
- Do not refactor everything. Prioritize by **risk, change frequency, and value**, and leave stable, untouched, working code alone unless there is a reason to change it.
- Prefer to refactor **opportunistically** (code you must touch anyway) over large rewrite projects on running plants.
- A rewrite is a last resort. It discards embedded process knowledge and usually costs more than planned.
- Refactoring that touches safety functions or validated systems follows the project's safety plan and change-control procedures. It is never an informal activity.
- Tool capabilities, compare features, export formats, migration utilities, and online-edit behavior vary by vendor, platform, and software version. Verify against your documentation and test on a non-production copy.

### Terminology

| Term | Definition |
| --- | --- |
| Refactoring | Behavior-preserving restructuring of code |
| Legacy code | Code in service that is hard to understand, test, or change safely |
| Behavior preservation | The property that observable outputs and timing are unchanged for the same inputs and states |
| Characterization test | A test that records what the code *actually does* today, whether or not that behavior is "correct" |
| Golden master / baseline recording | Recorded input and output data from the real or simulated system used as a reference for comparison |
| Seam | A place where behavior can be changed or observed without editing the code around it |
| Code smell | A surface symptom that suggests a deeper design problem |
| Technical debt | The accumulated cost of shortcuts and unresolved quality problems |
| Strangler pattern | Gradually replacing parts of a system with new implementations while the old one continues to run |
| Wrapper / adapter | A thin layer presenting a stable interface over old or new internals |
| Migration | Moving code to a new platform, language, or structure |
| Rewrite | Replacing a system with newly written code |
| Reverse engineering | Recovering design intent from existing code and behavior |
| As-running baseline | A verified capture of the program actually executing in the controller |
| Parallel run / shadow mode | Running new logic alongside old logic and comparing outputs without the new logic controlling anything |
| Cut-over | The moment control is transferred from old to new logic |
| Regression | An unintended change in previously working behavior |

### Why and When to Refactor

| Driver | Example |
| --- | --- |
| Unmaintainable code | Nobody dares touch a 10,000-rung routine |
| Frequent changes in one area | The same sequence is modified every quarter |
| Recurring defects | The same fault class keeps returning |
| Platform end of life | The controller family or engineering software is no longer supported |
| Standardization | A corporate naming, library, or structure standard is being adopted |
| Duplicated logic | Fifty copies of slightly different motor control |
| Onboarding cost | New engineers cannot learn the system |
| Audit or compliance findings | Missing documentation, traceability, or uncontrolled changes |
| Integration | New HMI, historian, or MES interface requires consistent tag structures |
| Performance | Scan time is approaching the watchdog limit |

**When not to refactor**

| Situation | Reason |
| --- | --- |
| Stable, untouched, working code with no planned changes | Risk without benefit |
| No way to verify behavior and no way to build one | Cannot prove preservation |
| No approved downtime window and no online-change capability | Cannot deploy safely |
| Safety function with no available validation resources | Validation cost must be funded first |
| Imminent platform replacement of the same code | Effort is better spent on the migration |
| Production-critical period (campaign, peak season, startup) | Risk window is too high |
| Understanding is too low | Reverse engineer first |

[Inference] A useful rule of thumb is to refactor where **change frequency is high and risk is manageable**, and to leave alone code that is both stable and untouched.

### Legacy PLC Code Smells

| Smell | Symptom | Typical consequence |
| --- | --- | --- |
| Address-based tags | `N7:12`, `B3:0/4`, `I0.5`, `M100.3` | Meaning is invisible; brittle to hardware changes |
| Cryptic names | `Flag1`, `Tmp2`, `X47` | Logic must be read to be understood |
| Magic numbers | Literals scattered through logic | Intent and units unknown |
| Giant routines | Thousands of rungs or lines in one routine | Cannot be reviewed or tested |
| Copy-paste duplication | Same logic repeated per device with small edits | Fixes must be repeated; copies diverge |
| Multiple writers | The same output or coil driven from several places | Last-write-wins; unpredictable |
| Spaghetti control flow | Jumps and labels, or heavily interdependent rungs | Impossible to trace |
| Dead logic | Unreferenced tags, disabled rungs, unreachable code | Noise; false assumptions |
| Commented-out code | Old logic left in place | Confusion about intent |
| Hidden coupling through global data | Many routines read and write shared bits | Changes have unpredictable effects |
| Scan-order dependence | Logic works only because of rung or task order | Silent breakage when reordered |
| Retentive overuse | Run commands and sequence bits retained across power cycles | Unexpected restart behavior |
| Force dependence | Production runs with forces applied | Logic is not what the program shows |
| Missing fault handling | No feedback timeouts, no safe state | Failures go undetected |
| Mixed concerns | I/O mapping, interlocks, sequences, and alarms interleaved | No clear structure |
| No documentation | No comments, drawings out of date | Knowledge exists only in people's heads |
| Inconsistent style | Different authors, different conventions | Unpredictable structure |
| Obsolete constructs | Instructions or features deprecated by the vendor | Migration risk |

### The Refactoring Workflow

```mermaid
flowchart TD
    A["1. Define goal, scope, and risk"] --> B["2. Establish truth: capture as-running program and configuration"]
    B --> C["3. Understand: reverse engineer behavior and intent"]
    C --> D["4. Build safety net: baselines, characterization tests, simulation"]
    D --> E["5. Plan small steps, rollback, and deployment windows"]
    E --> F["6. Refactor one step"]
    F --> G["7. Verify behavior preserved (compare, test, review)"]
    G --> H{"Equivalent?"}
    H -- No --> I["Revert step; investigate"]
    I --> F
    H -- Yes --> J["8. Commit, record, repeat"]
    J --> K{"More steps?"}
    K -- Yes --> F
    K -- No --> L["9. Validate, approve, deploy, and verify against controller"]
    L --> M["10. Monitor in service; update documentation"]
```

### Step 1: Define Goals, Scope, and Risk

Refactoring without a goal drifts into rewriting.

| Question | Why it matters |
| --- | --- |
| What problem are we solving? | Keeps scope limited |
| Which code is in scope, and which is explicitly out of scope? | Prevents creep |
| What must not change? | Defines the behavior-preservation contract |
| What is the consequence of failure? | Sets the rigor of verification |
| Is any code safety-related? | Triggers the safety change process |
| What downtime or online-change capability is available? | Determines deployment strategy |
| Who approves and who reviews? | Establishes accountability |
| What is the rollback plan? | Required before starting |
| How will we know we succeeded? | Measurable acceptance criteria |

**Risk-based prioritization.** Rank candidate areas by combining consequence, change frequency, and understandability.

$$\text{priority} = \frac{\text{change frequency} \times \text{maintenance pain}}{\text{risk of change}}$$

This is a heuristic for ordering discussions, not a calculated truth. [Inference] High-pain, frequently modified, low-risk areas (for example non-critical utility sequences) are the best starting points and build confidence before work reaches critical logic.

### Step 2: Establish Truth About What Is Running

Before any change, determine what the controller is actually executing.

| Action | Purpose |
| --- | --- |
| Upload the program from the controller | Capture the as-running logic, which may differ from archived files |
| Compare the upload with archived project files | Detect unrecorded online edits |
| Capture controller configuration | Module list, firmware, network settings, task configuration, scan times |
| Record I/O forces and bypasses | Forces change effective behavior |
| Capture retained data and parameters | Recipes, setpoints, tuning values, counters |
| Back up HMI, historian, and alarm configurations | They depend on tag names |
| Store everything in version control | Establishes an immutable baseline |
| Record the engineering software version | Needed to reopen the project |
| Photograph or document the I/O wiring and panel state | Wiring truth |

```bash
# Place the as-running capture under version control before touching anything
git init legacy-line1
cd legacy-line1
git add as-running/
git commit -m "Baseline: as-running capture from PLC_Line1 (uploaded 2025-03-14)"
git tag -a baseline-as-running -m "Verified as-running baseline, do not modify"
```

If the uploaded program differs from the archived project, **the upload is the truth**. Investigate the differences with the operations and maintenance staff, because each undocumented change may represent a field fix that the process now depends on.

Upload behavior varies by platform. Some platforms upload logic without comments, symbolic names, or documentation, because those are stored only in the project file. [Inference] Where the original project file is lost, expect to reconstruct names and comments manually.

### Step 3: Understand the Code (Reverse Engineering)

You cannot preserve behavior you do not understand.

| Technique | Description |
| --- | --- |
| Read with the process engineer | Map logic to how the machine is actually operated |
| Cross-reference analysis | List every reader and writer of each tag; find multiple writers, orphans, and fan-out |
| Trace outputs backward | Start at each physical output and follow the conditions that drive it |
| Trace sequences forward | Follow a normal start-up, run, and shutdown through the logic |
| Build a tag dictionary | Record meaning, units, source, and consumers for each tag |
| Map I/O to the electrical drawings | Confirm what each channel really is |
| Draw state diagrams | Reconstruct the implicit state machines |
| Identify the structure | Find the I/O mapping, interlocks, sequences, alarms, and utilities |
| Identify latent behavior | Note timing tricks, scan-order dependencies, retentive dependencies, and workarounds |
| Observe the live system | Monitor online (read-only) during normal and abnormal operation |
| Interview operators and maintenance staff | They know the quirks and field fixes |
| Record findings | Write them down as documentation immediately |

```mermaid
flowchart LR
    A["Physical outputs"] --> B["Trace conditions backward"]
    B --> C["Interlocks and permissives"]
    B --> D["Sequence steps and modes"]
    C --> E["Inputs: field devices, HMI, other controllers"]
    D --> E
    E --> F["Document: tag dictionary, state diagrams, structure map"]
```

**Example: reconstructing intent from a cryptic rung**

Legacy ladder logic (shown as equivalent Structured Text):

```iecst
// Original (address-based, no comments)
B3_0_1 := (I0_3 AND NOT I0_4 AND B3_0_5) OR (B3_0_1 AND NOT I0_6);
O0_2   := B3_0_1 AND NOT B3_1_0 AND T4_2_DN;
```

After tracing the addresses against the I/O list and talking to the operators, the reconstructed meaning is:

| Address | Reconstructed meaning |
| --- | --- |
| `I0_3` | Conveyor start pushbutton (momentary) |
| `I0_4` | Conveyor stop pushbutton (wired normally closed, so TRUE = healthy) |
| `B3_0_5` | Conveyor permissives OK |
| `I0_6` | Conveyor overload relay (wired normally closed, TRUE = healthy) |
| `B3_0_1` | Conveyor run request (latched) |
| `B3_1_0` | Conveyor jam latch |
| `T4_2_DN` | Startup horn delay finished |
| `O0_2` | Conveyor motor contactor |

Note that the polarity of `I0_4` and `I0_6` is only knowable from the drawings and wiring, not from the logic. A misreading here during refactoring would invert a stop function, which illustrates why truth must be established before any change.

### Step 4: Build the Safety Net

Legacy code usually has no tests. Refactoring safely requires creating a way to detect unintended change.

#### Levels of Verification

| Level | Technique | Strength |
| --- | --- | --- |
| Static comparison | Compare old and new code, cross-references, and tag usage | Catches structural differences; weak on behavior |
| Characterization tests | Record outputs for known inputs in simulation | Strong for logic equivalence |
| Golden master (recorded data) | Replay recorded plant inputs through old and new logic and compare outputs | Strong where realistic data exist |
| Parallel run / shadow mode | New logic runs live beside the old, outputs compared but not applied | Strongest pre-cut-over evidence |
| Simulation or emulation | Run the controller program against a process model | Enables fault injection |
| Factory acceptance test (FAT) | Test on a bench controller with I/O simulation | Final pre-deployment check |
| Site acceptance test (SAT) | Test on the real machine | Final confirmation |
| Peer review | Independent inspection by an engineer who knows the process | Catches intent errors |

#### Characterization Tests

A **characterization test** asserts what the code does now. Its purpose is not to confirm correctness, but to **pin down existing behavior** so that any change is detected.

```mermaid
flowchart TD
    A["Select a unit of legacy logic"] --> B["Identify its inputs and outputs"]
    B --> C["Drive inputs in simulation: normal, boundary, fault, restart cases"]
    C --> D["Record outputs and timing from the OLD logic"]
    D --> E["Store recording as the expected result"]
    E --> F["Refactor"]
    F --> G["Replay identical inputs through the NEW logic"]
    G --> H{"Outputs and timing match?"}
    H -- Yes --> I["Behavior preserved for these cases"]
    H -- No --> J["Investigate: regression or accepted difference"]
```

**Example: test case record**

| ID | Scenario | Inputs | Old behavior (recorded) | Pass after refactor |
| --- | --- | --- | --- | --- |
| C-01 | Normal start | Permissives OK, press Start | Horn 3 s, then motor on | ☐ |
| C-02 | Stop during run | Press Stop | Motor off immediately | ☐ |
| C-03 | Overload trip | Overload input drops | Motor off, latched, no auto restart | ☐ |
| C-04 | Jam detected | Discharge sensor not seen within 4 s | Jam latch set, motor off | ☐ |
| C-05 | Restart with Start held | Power-cycle with Start held | Motor stays off (no edge) | ☐ |
| C-06 | Simultaneous Start and Stop | Both pressed | Stop wins | ☐ |
| C-07 | Permissive lost while running | Guard opens | Motor off; restart needs new Start | ☐ |

Record **timing** as well as logic. Many PLC behaviors depend on durations (debounce, delays, timer values) and on scan order, which a purely logical comparison misses.

**Example: equivalence checking script (recorded traces)**

If simulation can export input and output traces as CSV, a script can compare old and new logic outputs for identical inputs. The script below is a heuristic starting point.

```python
import csv
import sys

TOLERANCE_ANALOG = 0.01   # engineering units
TOLERANCE_TIME_S = 0.050  # allowable timing difference (adjust to scan time)


def load(path):
    with open(path, newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def compare(old_rows, new_rows, outputs):
    diffs = []
    if len(old_rows) != len(new_rows):
        diffs.append(f"row count differs: {len(old_rows)} vs {len(new_rows)}")
    for i, (o, n) in enumerate(zip(old_rows, new_rows)):
        t = float(o["time_s"])
        if abs(t - float(n["time_s"])) > TOLERANCE_TIME_S:
            diffs.append(f"row {i}: timestamp mismatch")
        for name in outputs:
            ov, nv = o[name], n[name]
            if ov in ("0", "1", "TRUE", "FALSE"):
                if ov != nv:
                    diffs.append(f"t={t:.3f}s {name}: old={ov} new={nv}")
            else:
                if abs(float(ov) - float(nv)) > TOLERANCE_ANALOG:
                    diffs.append(f"t={t:.3f}s {name}: old={ov} new={nv}")
    return diffs


def main(old_csv, new_csv, *outputs):
    diffs = compare(load(old_csv), load(new_csv), outputs)
    for d in diffs[:50]:
        print("DIFF:", d)
    print(f"{len(diffs)} difference(s)")
    sys.exit(1 if diffs else 0)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2], *sys.argv[3:])
```

**Output**



```
DIFF: t=12.350s Conv01_Motor_Cmd: old=1 new=0
DIFF: t=12.400s Conv01_Motor_Cmd: old=1 new=0
2 difference(s)
```

A difference does not always indicate a defect in the new logic. It may reveal an undocumented behavior of the old logic that the process relies on, or a legitimate difference that must be approved explicitly and handled as a **separate behavior change**.

#### Preserve or Fix Known Defects?

Characterization tests will record defects along with correct behavior. Decide explicitly for each:

| Decision | Approach |
| --- | --- |
| Preserve the quirk | Refactor to the same behavior; document it |
| Fix the defect | Separate change request, separate approval, separate commit and release |
| Unsure whether the process relies on it | Preserve until the process owner decides |

Do not fix behavior "while you are in there." Mixed changes make it impossible to know whether a failure came from the restructuring or the fix.

### Step 5: Plan Small Steps, Rollback, and Deployment

| Planning element | Practice |
| --- | --- |
| Step size | Each step small enough that failure is obvious and reversible |
| Order | Mechanical, low-risk steps first (names, comments), structural steps later |
| Verification per step | Define how behavior preservation will be shown for each step |
| Rollback | Archived, tested, tagged previous version that can be re-downloaded |
| Deployment window | Align with planned downtime; define the download sequence |
| Communication | Operations, maintenance, quality, and safety are informed in advance |
| Contingency | Criteria for abandoning the change and restoring the baseline |
| Change control | Change request, risk assessment, approvals, and records |

```mermaid
flowchart TD
    A["Planned refactoring release"] --> B["Rollback package ready and tested (baseline tag)"]
    B --> C["Backup current controller state"]
    C --> D["Download new version in approved window"]
    D --> E["Verify: compare controller against approved release"]
    E --> F["Run acceptance checks on equipment"]
    F --> G{"All acceptance criteria met?"}
    G -- Yes --> H["Release record, update documentation, monitor"]
    G -- No --> I["Execute rollback to baseline and verify"]
    I --> J["Investigate before retrying"]
```

### Refactoring Catalog for PLC Code

Apply techniques in order of increasing risk. Each technique below is described as a behavior-preserving transformation.

#### Level 1: Non-Functional (Documentation and Names)

These changes do not alter logic but still require a controlled release, because a rename can break HMI and historian bindings.

| Technique | Description | Caution |
| --- | --- | --- |
| Add comments and descriptions | Document rungs, tags, and routines from the reverse-engineering results | Verify accuracy with process staff |
| Add symbolic names to addressed tags | Alias or rename addresses to meaningful names | Check all external references |
| Rename to the naming convention | Apply the project standard consistently | Renames ripple to HMI, historian, alarms, OPC UA; use a rename register |
| Remove commented-out code | Delete old logic, rely on version control | Keep the baseline tag |
| Reorganize into sections or folders | Group routines by function | No logic change |
| Document the safe state of each output | Record for review | Documentation only |

**Rename register**

| Old name | New name | Where referenced | Updated | Verified |
| --- | --- | --- | --- | --- |
| `B3:0/1` | `Conv01_Run_Req` | PLC, HMI screen 4, historian | ☐ | ☐ |
| `N7:12` | `Mix_Tank01_Level_SP_Pct` | PLC, HMI screen 2, recipe file | ☐ | ☐ |
| `T4:2` | `Conv01_HornDelay_Tmr` | PLC | ☐ | ☐ |

A **rename register** is a table of old-to-new names with every location that references them, so no external consumer is missed. Use alias tags or a translation layer, where the platform supports them, so old names continue to work for external consumers during the transition.

#### Level 2: Local Structural Changes

| Technique | Before | After | Verification focus |
| --- | --- | --- | --- |
| Replace magic numbers with named constants | Literal `87.5` in logic | `c_Level_InletClose_Pct` with unit and rationale | Same numeric value |
| Introduce intermediate named conditions | One long compound condition | Named sub-conditions combined | Truth table equality |
| Consolidate multiple writers | Output driven in several places | One owner routine; others request through a named request bit | Output equivalence across all cases, plus review of each former writer's intent |
| Remove dead logic | Unreferenced tags and unreachable rungs | Deleted | Cross-reference shows no readers; compile clean |
| Replace coded integers with enumerations | `State = 3` | `State = E_Step.Filling` | Same numeric values retained |
| Isolate I/O mapping | Raw addresses scattered through logic | One mapping routine with logical tags | All raw references replaced |
| Normalize polarity | Mixed NC and NO meanings in logic | Mapping layer converts to logical TRUE-is-active | Compare against wiring truth |
| Split a giant routine | One routine of thousands of rungs | Several routines by function | Same scan order of effects |

**Example: consolidating multiple writers**

Before (legacy):

```iecst
// Routine A
IF Auto_Mode AND Seq_Fill_Step THEN
    Fill_Vlv_Cmd := TRUE;
END_IF;

// Routine B (elsewhere)
IF Manual_Mode AND HMI_Fill_Open THEN
    Fill_Vlv_Cmd := TRUE;
END_IF;

// Routine C (elsewhere)
IF Alarm_Overfill THEN
    Fill_Vlv_Cmd := FALSE;
END_IF;
```

The final value depends on routine execution order, because the last write in the scan wins. If routine C runs after the others, overfill dominates. If it runs before, it can be overridden. This is a **scan-order dependence** and must be understood before consolidation.

After (single owner, same effective priority as the verified existing order):

```iecst
// Single owner of Fill_Vlv_Cmd
Fill_Vlv_Req_Auto   := Auto_Mode   AND Seq_Fill_Step;
Fill_Vlv_Req_Manual := Manual_Mode AND HMI_Fill_Open;

Fill_Vlv_Cmd := (Fill_Vlv_Req_Auto OR Fill_Vlv_Req_Manual)
                AND NOT Alarm_Overfill;
```

This consolidation assumes that the verified existing execution order gives `Alarm_Overfill` final authority. Confirm it with characterization tests that cover the overlap cases (auto and overfill, manual and overfill, auto and manual together). If the old order gave a different priority, the new expression must reproduce that old priority to preserve behavior, and a deliberate change to priority belongs in a separate change request.

#### Level 3: Structural Extraction

| Technique | Description | Verification focus |
| --- | --- | --- |
| Extract a function block or AOI | Move repeated logic into a reusable block called once per device | Per-instance equivalence; scan order of effects |
| Replace copy-paste with block instances | Fifty copies become fifty instances of one block | Each instance matches its old copy; differences expressed as parameters |
| Introduce user-defined types | Group related tags into structures | Data layout and retention behavior; external tag references |
| Introduce a state machine | Replace implicit step bits with an enumerated state variable | Same transition conditions; same outputs per state |
| Separate concerns into layers | I/O mapping, equipment control, sequencing, alarms | Interfaces between layers match old signal behavior |
| Replace latch and unlatch patterns with a clear state or fault model | Make latching intentional | Reset and restart behavior unchanged |

**Extracting a block from duplicated logic**

1. Find the duplicated logic (clone detection or manual review).
2. Compare the copies line by line and list every difference.
3. Classify each difference: **parameter** (a value), **interface** (a different tag), or **behavioral** (genuinely different logic).
4. Design the block interface for the parameters and interfaces.
5. For behavioral differences, decide whether they are intentional or accidental drift, with the process owner. Do not silently "normalize" them.
6. Replace **one** copy first and verify equivalence with characterization tests.
7. Replace the remaining copies one at a time, with verification each time.

**Example: difference analysis of duplicated motor logic**

| Copy | Start timeout | Jam detection | Overload reset | Classification |
| --- | --- | --- | --- | --- |
| Conveyor 1 | 3 s | Yes | Manual | Baseline |
| Conveyor 2 | 3 s | Yes | Manual | Same as baseline |
| Conveyor 3 | 5 s | Yes | Manual | Parameter difference |
| Conveyor 4 | 3 s | No | Manual | Config option (jam detection disabled), confirm intent |
| Conveyor 5 | 3 s | Yes | **Automatic** | Behavioral difference: confirm with process owner (possibly accidental, possibly a field fix) |

An automatic overload reset on one conveyor may be an unrecorded safety-relevant decision. Treat such differences as **questions**, not cleanup items.

**Example: extracted block with parameters**

```iecst
FUNCTION_BLOCK FB_ConveyorMotor
VAR_INPUT
    i_Cmd_Run        : BOOL;
    i_Ok_Permissive  : BOOL;
    i_Fb_Running     : BOOL;
    i_Cmd_Reset      : BOOL;
END_VAR
VAR_INPUT CONSTANT
    i_Cfg_StartTimeout    : TIME := T#3S;   // Parameter difference between copies
    i_Cfg_JamDetectEnable : BOOL := TRUE;   // Configuration option
    i_Cfg_AutoResetOvl    : BOOL := FALSE;  // Preserves legacy behavior of Conveyor 5 when TRUE
END_VAR
VAR_OUTPUT
    o_Do_Run         : BOOL;
    o_Sts_Running    : BOOL;
    o_Sts_Faulted    : BOOL;
END_VAR

// ... implementation preserving the verified behavior of the legacy copies ...
END_FUNCTION_BLOCK
```

The configuration inputs reproduce the verified legacy variations as **data**, which preserves behavior while ending the code duplication.

#### Level 4: Architectural Change

| Technique | Description | Risk |
| --- | --- | --- |
| Re-layering of the program | Introduce I/O, equipment, and application layers | High; touches everything |
| Task and scan restructuring | Change task assignment or priorities | High; timing and data consistency |
| Data model redesign | Replace flat tags with structured types across HMI and historian | High; external consumers |
| Platform migration | Move to a new controller family or engineering software | High; see below |
| Language migration | Convert ladder to structured text or vice versa | High; semantic differences |

Architectural changes are better delivered through the **strangler approach** than as a single cut-over.

### Strangler Approach for Incremental Replacement

The **strangler pattern** replaces a system piece by piece. New code takes over one function at a time while the old code continues to run everything else.

```mermaid
flowchart LR
    A["Legacy program (all functions)"] --> B["Select one function (for example Conveyor 1)"]
    B --> C["Build new block; run in shadow beside old logic"]
    C --> D{"Outputs match under all tested conditions?"}
    D -- No --> C
    D -- Yes --> E["Cut over this function to new logic"]
    E --> F["Disable old logic for this function; keep as rollback"]
    F --> G["Repeat for next function"]
    G --> H["Retire legacy program when all functions replaced"]
```

| Benefit | Explanation |
| --- | --- |
| Small, reversible steps | Each cut-over can be rolled back |
| Continuous operation | The plant keeps running on the legacy logic between steps |
| Early feedback | Problems appear in one function, not everywhere |
| Preserved knowledge | Old logic is available for comparison until retired |

#### Shadow Mode (Parallel Run)

In shadow mode, the new logic runs **alongside** the old logic, receives the same inputs, and its computed outputs are compared with the old outputs but **not connected to real outputs**.

**Example**

```iecst
// New logic computes its own command in shadow
New_Conv01(i_Cmd_Run := Conv01_Run_Req,
           i_Ok_Permissive := Conv01_Permissive,
           i_Fb_Running := Conv01_Contactor_Fb,
           i_Cmd_Reset := Conv01_Reset_Req);

// Old logic still drives the real output (not shown)

// Compare, with a short debounce to ignore one-scan skew
Shadow_Mismatch := New_Conv01.o_Do_Run <> Conv01_Motor_Cmd_Legacy;
Shadow_Tmr(IN := Shadow_Mismatch, PT := T#200MS);
IF Shadow_Tmr.Q THEN
    Shadow_Mismatch_Count := Shadow_Mismatch_Count + 1;
    Shadow_Last_Mismatch_Time := Current_Time;
END_IF;
```

Shadow logic consumes **scan time and memory**, so measure the effect before deploying it to a controller with little headroom. A mismatch is a finding to investigate, not automatically a defect in the new code. Run shadow mode long enough to cover start-up, shutdown, product changes, fault situations, and maintenance activities. [Inference] The longer and more varied the observation period, the stronger the evidence, but rare events may still not occur, so shadow mode complements and does not replace fault-injection testing.

**Cut-over discipline**

| Practice | Rationale |
| --- | --- |
| Define objective match criteria in advance | Avoids subjective approval |
| Keep the old logic available (disabled, not deleted) until the new logic has run in service for an agreed period | Instant rollback |
| Cut over one function at a time | Limits the blast radius |
| Use a switch that can be reverted without a download where the platform allows | Speeds rollback; remove the switch afterward to avoid permanent dormant code |
| Record every cut-over with date, version, approver | Traceability |

### Handling Specific Legacy Challenges

#### Address-Based and Symbol-Free Programs

| Step | Practice |
| --- | --- |
| 1 | Obtain or reconstruct the I/O list from drawings |
| 2 | Create symbolic aliases for every addressed tag actually used |
| 3 | Verify each alias against the field device (point-to-point checks where needed) |
| 4 | Introduce an I/O mapping layer so logic uses logical names |
| 5 | Gradually migrate logic to logical tags |

Point-to-point verification of reconstructed I/O is a field activity and must follow site safety procedures (lockout/tagout, permits, authorized personnel).

#### Scan-Order and Hidden-Timing Dependencies

Legacy programs often work because of execution order, not by design.

| Hazard | Detection | Mitigation |
| --- | --- | --- |
| Value consumed before it is updated in the same scan | Review rung or statement order against data flow | Preserve order; or make the dependency explicit with named intermediate values |
| One-shot bit shared by several instructions | Cross-reference | Give each its own storage bit |
| Reliance on previous-scan values | Search for self-referencing logic and unsynchronized reads | Make previous-scan storage explicit |
| Logic split across tasks with different periods | Inventory tasks and shared tags | Preserve task assignment during refactoring; address concurrency separately |
| Reliance on scan time for implicit delays | Compare scan time before and after | Replace with explicit timers only as a separate, tested change |

**Rule:** moving a rung, statement, routine, or instance **can change behavior**. Treat reordering as a behavioral risk and test it.

#### Retentive Data and Power-Up Behavior

Refactoring can change retention if variables are moved, renamed, or recreated.

| Concern | Practice |
| --- | --- |
| Moving a tag into a structure | New memory location may lose retained values; plan data migration |
| Changing retention attributes | Verify behavior across power cycles |
| Initial values | Declare them explicitly instead of relying on prior contents |
| Download behavior | Retained data may or may not survive a download, depending on platform and settings |

Capture retained values before the download, and restore or re-enter them as part of the deployment procedure.

#### Forces and Bypasses

If production has been running with forced I/O, the program shown is not the program effectively running. Identify every force, understand why it exists, and either remove it by fixing the underlying cause or encode it as an explicit, documented, access-controlled bypass in logic. Never refactor around forces without understanding them.

#### Embedded Safety Functions

Legacy standard-PLC code sometimes contains logic that people regard as protective, such as interlocks that guard against injury. Treat any such logic with the following precautions:

- Identify it explicitly during reverse engineering, and consult the safety engineer.
- Preserve its behavior exactly unless the change goes through the safety process.
- Do not assume standard PLC logic satisfies a functional safety requirement. Evaluate it against the risk assessment and applicable standards (for example IEC 61508, IEC 61511, IEC 62061, ISO 13849).
- Refactoring that affects a safety function requires verification and validation, independent review, and documented approval as defined by the safety plan.

#### Obsolete Platforms and Migration

| Strategy | Description | Considerations |
| --- | --- | --- |
| Vendor migration tool | Automated conversion to the new platform | Conversion is rarely perfect; review the output; unsupported instructions may be flagged or approximated; capabilities vary |
| Manual re-implementation | Rewrite on the new platform from the reconstructed specification | Highest effort; best chance of clean structure; highest knowledge risk |
| Hybrid | Tool conversion followed by refactoring | Common; convert first to reach feature parity, refactor after |
| Emulation or compatibility layer | Run old code on a compatibility runtime | Limited availability; defers the problem |
| Keep and support | Maintain the old platform with spares | Cost and risk grow with time |

**Migration practices**

1. Do **conversion and refactoring separately**. First reach working behavioral equivalence on the new platform, verify it, then improve structure.
2. Check differences in instruction semantics, data types, scan behavior, retention, timers (resolution and accumulated behavior), math (rounding, overflow), and communication handling between the platforms.
3. Test timers and arithmetic carefully because the same instruction name may behave slightly differently.
4. Plan I/O, network, and HMI migration with the logic, since they are interdependent.
5. Run FAT on the new platform with the recorded characterization data.
6. Keep the old controller and program available for rollback until the new system has proven itself in service.

### Should You Rewrite Instead?

| Factor | Favors refactoring | Favors rewriting |
| --- | --- | --- |
| Process knowledge embedded in code | High and poorly documented | Well documented and understood |
| Code quality | Salvageable structure | Fundamentally unsound or unmanageable |
| Platform | Supported | Obsolete with no migration path |
| Risk tolerance | Low | Higher, with FAT and parallel run available |
| Downtime | Little available | Extended outage planned (for example a retrofit) |
| Requirements | Largely unchanged | Substantially changed |
| Test capability | Can build characterization tests | Can validate against a specification and simulation |
| Budget and schedule | Limited, incremental | Dedicated project funding |

```mermaid
flowchart TD
    A["Legacy code needs improvement"] --> B{"Is the platform end-of-life with no migration path?"}
    B -- Yes --> C["Migration project: convert, verify, then refactor"]
    B -- No --> D{"Is behavior well specified or testable?"}
    D -- No --> E["Reverse engineer and build characterization tests first"]
    E --> F["Incremental refactoring and strangler replacement"]
    D -- Yes --> G{"Is structure salvageable?"}
    G -- Yes --> F
    G -- No --> H{"Is there a planned outage and a full test environment?"}
    H -- Yes --> I["Consider structured rewrite with parallel run"]
    H -- No --> F
```

Large rewrites commonly cost more and take longer than estimated, and they risk losing undocumented behavior that the plant depends on. [Inference] For running plants, incremental refactoring with the strangler approach is usually the lower-risk option.

### Refactoring Online (Online Edits)

Some platforms support editing logic while the controller runs. This can reduce downtime but increases risk.

| Consideration | Guidance |
| --- | --- |
| Suitability | Limited to small, well-understood changes in non-critical logic |
| Risk | A partially applied or mistaken edit executes immediately on live equipment |
| Rollback | Harder than an offline download |
| Divergence | The online change must be captured and committed to the repository the same day |
| Test first | Rehearse on a bench or simulated controller |
| Platform limits | Some structural changes (for example type changes, instance changes, or structure layout changes) may be disallowed or force a full download; behavior varies by platform |
| Safety functions | Avoid online edits to safety-related logic |

Make the repository the source of the change, test, and download the verified project where practical, and reserve online edits for approved cases.

### Version Control and Change Management for Refactoring

| Practice | Rationale |
| --- | --- |
| Tag the as-running baseline before starting | Permanent rollback point |
| One refactoring step per commit | Reviewable and revertible |
| Separate renames, reformatting, and structural changes from behavioral changes | Keeps the meaningful diff visible |
| Never combine refactoring and bug fixing in one commit or release | Preserves attributability |
| Commit messages state "no functional change intended" and reference the verification evidence | Reviewers know what to verify |
| Short-lived branches | Avoid unmergeable divergence in binary projects |
| Lock or assign ownership for unmergeable project files | Prevent lost work |
| Tag every release and record the verification | Traceability |
| Capture field changes made during the program in a dedicated branch | Prevent loss of in-service fixes |

**Example: commit message**

```plaintext
Extract FB_ConveyorMotor from Conveyor 1-5 copies (no functional change intended)

Replace five copy-pasted motor routines with instances of FB_ConveyorMotor.
Differences between copies are expressed as parameters:
  - Conveyor 3: i_Cfg_StartTimeout = T#5S
  - Conveyor 4: i_Cfg_JamDetectEnable = FALSE
  - Conveyor 5: i_Cfg_AutoResetOvl = TRUE (legacy behavior preserved, see Q-014)

Verification: characterization tests C-01..C-07 per conveyor, all matching
recorded legacy behavior (results in tests/results/refactor-0007/).
Shadow run: 14 days, 0 mismatches.

Change request: CR-0518
Open question: Q-014 (is Conveyor 5 automatic overload reset intentional?)
```

### Code Review for Refactoring Changes

| Review question | Purpose |
| --- | --- |
| Is this a pure refactoring, or does it change behavior? | Prevents mixed changes |
| What evidence shows behavior is preserved? | Requires tests, comparisons, shadow results |
| Are all execution order effects considered? | Detects scan-order risk |
| Are external consumers (HMI, historian, alarms, other controllers) updated? | Prevents downstream breakage |
| Was retained data handled? | Prevents state loss |
| Are safety-related paths unchanged or properly approved? | Safety assurance |
| Is the rollback plan practical and tested? | Recovery |
| Are names, comments, and documentation updated and accurate? | Maintainability |
| Does the change reduce rather than relocate complexity? | Confirms value |

### Measuring Progress

| Metric | Meaning | Use |
| --- | --- | --- |
| Address-based tags remaining | Count of unnamed tags | Track symbolization |
| Duplicate code ratio | Share of repeated logic | Track consolidation |
| Multiple-writer count | Outputs with more than one writer | Track structural cleanup |
| Dead tag and unreferenced routine count | Unused items | Track cleanup |
| Lint findings by severity | Standards compliance | Track quality |
| Cyclomatic complexity of largest routines | Structural complexity | Track decomposition |
| Test coverage (cases per unit) | Safety net strength | Track verifiability |
| Share of equipment on library blocks | Standardization | Track reuse |
| Change lead time and defect rate in refactored areas | Maintainability impact | Show value |
| Documentation coverage | Tags and routines described | Track knowledge capture |

$$\text{reduction} = \frac{\text{baseline count} - \text{current count}}{\text{baseline count}}$$

Use metrics to guide the work and show value, not to rank individuals.

### Common Anti-Patterns

| Anti-pattern | Problem | Better practice |
| --- | --- | --- |
| Refactoring without establishing the as-running truth | Work is based on the wrong code | Upload, compare, and baseline first |
| No safety net | Regressions are discovered on the plant | Characterization tests, simulation, shadow mode |
| Mixing refactoring and behavior changes | Failures cannot be attributed | Separate changes and releases |
| "Fixing" ugly logic that the process depends on | Removes a needed behavior | Preserve until the owner decides |
| Big-bang rewrite | High cost, lost knowledge, large cut-over risk | Incremental strangler approach |
| Reordering rungs or routines casually | Scan-order behavior changes | Treat as a behavioral change and test |
| Renaming without a rename register | Broken HMI, historian, and alarm bindings | Track every reference |
| Consolidating copies without comparing differences | Accidental loss of intended variations | Difference analysis with the process owner |
| Normalizing a copy that was a field fix | Reintroduces an old problem | Question every behavioral difference |
| Ignoring forces and bypasses | Logic differs from reality | Inventory and resolve them |
| Treating standard logic as a safety function (or vice versa) without assessment | Hidden safety impact | Safety engineer involvement and the safety process |
| Refactoring critical logic during a production-critical period | Excess risk | Schedule appropriately |
| Online refactoring of large areas | Unverified live change | Offline development, tested download |
| Changing retentive data layout without migration | Lost or corrupted state | Plan data migration |
| Deleting the old logic immediately at cut-over | No rollback | Keep it disabled until proven |
| No documentation of discoveries | Knowledge lost again | Document during reverse engineering |
| Aiming for perfection everywhere | Effort wasted on stable code | Prioritize by risk and change frequency |
| Leaving shadow or switch logic in permanently | Dormant, untested code | Remove after successful cut-over |

### Roadmap for a Legacy Refactoring Program

```mermaid
flowchart TD
    A["1. Inventory systems; capture as-running baselines in version control"] --> B["2. Assess: smells, risk, change frequency, platform status"]
    B --> C["3. Prioritize candidates; select a low-risk pilot"]
    C --> D["4. Reverse engineer pilot; document tag dictionary and state diagrams"]
    D --> E["5. Build characterization tests and simulation environment"]
    E --> F["6. Apply Level 1 and 2 refactorings; verify; deploy"]
    F --> G["7. Extract blocks and introduce library elements (Level 3); verify"]
    G --> H["8. Run shadow mode and cut over function by function"]
    H --> I["9. Review results, update standards, and expand to next system"]
    I --> J["10. Maintain: lint, review, and library governance prevent re-decay"]
```

| Phase | Outcome |
| --- | --- |
| Baseline | Trusted, version-controlled as-running capture |
| Assess | Prioritized, risk-ranked list |
| Pilot | Proven method and tooling on a low-risk system |
| Expand | Repeatable process applied across the fleet |
| Sustain | Standards, review, linting, and library management keep the code from decaying again |

### Review Checklist

- [ ] Are the goal, scope, behavior-preservation contract, and acceptance criteria defined?
- [ ] Is the as-running program uploaded, compared with archived files, and baselined in version control?
- [ ] Are forces, bypasses, retained data, and configuration captured?
- [ ] Is the code understood, with a tag dictionary, I/O mapping, and state diagrams documented?
- [ ] Are known quirks and defects identified, with an explicit preserve-or-fix decision for each?
- [ ] Is there a safety net: characterization tests, simulation, and a recorded baseline?
- [ ] Are scan order, task assignment, and timing effects considered and tested?
- [ ] Are safety-related functions identified and handled under the safety process?
- [ ] Are steps small, individually verified, and individually committed?
- [ ] Are refactoring and behavior changes kept in separate commits and releases?
- [ ] Is there a rename register covering HMI, historian, alarms, recipes, and other controllers?
- [ ] Is retained data handled and migrated where tag locations or structures change?
- [ ] Are differences between duplicated copies analyzed and resolved with the process owner?
- [ ] Is there a tested rollback package and a deployment plan within an approved window?
- [ ] Was the new version verified against the controller after download?
- [ ] Was shadow mode or an equivalent parallel verification used for critical logic before cut-over?
- [ ] Is old logic retained (disabled) until the new logic has proven itself?
- [ ] Are documentation, change records, and test evidence updated and archived?
- [ ] Are temporary switches and shadow logic removed after cut-over?

**Conclusion**

Refactoring legacy PLC code is a risk-managed engineering activity whose defining rule is that behavior must not change unless a change is separately decided and approved. The practical sequence is consistent: establish what is truly running; reverse engineer intent with the people who operate the process; build a safety net of characterization tests, simulation, and recorded baselines; and then apply small, verified, reversible transformations ranging from names and comments, through consolidation of multiple writers and extraction of reusable blocks, to staged architectural change using the strangler approach and shadow-mode comparison. Particular care is needed for scan-order dependencies, retained data, forces and bypasses, duplicated copies that conceal field fixes, embedded safety functions, and platform differences during migration. Version control, rename registers, code review, change management, and tested rollback keep each step controlled and attributable. Since engineering tools, upload and compare features, online-edit limits, retention behavior, and migration utilities differ across vendors and versions, confirm the specifics in your platform documentation and prove each step on a non-production system before applying it to live equipment.

**Related Topics**

- Reverse Engineering and Documenting Existing PLC Programs
- Characterization Testing and Simulation for Legacy Logic
- Version Control for Control Projects
- Branching and Merging Strategies
- Library Management and Versioning
- Defensive Programming
- Static Analysis and Linting for PLC Code
- Code Review Practices
- Tag Naming Conventions
- Commenting and Self Documenting Code
- PLC Platform Migration and Conversion Strategies
- Management of Change (MOC) and Functional Safety Change Control