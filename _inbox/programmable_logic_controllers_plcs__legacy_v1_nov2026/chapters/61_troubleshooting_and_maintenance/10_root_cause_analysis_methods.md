## Root Cause Analysis Methods


### Overview

**Root Cause Analysis (RCA)** is a structured process for identifying the underlying reason a failure occurred, so that the correction prevents recurrence instead of only restoring operation. In PLC-controlled systems, a quick fix such as resetting a drive fault, replacing a sensor, or forcing an input can restore production while leaving the true cause untouched. The failure then returns, often at a worse time.

A useful distinction separates three levels of cause:

| Level | Definition | Example |
| --- | --- | --- |
| **Symptom** | What was observed | Conveyor stopped with a "jam" alarm |
| **Direct (proximate) cause** | The immediate mechanism that produced the symptom | Photoeye output dropped out momentarily |
| **Root cause** | The underlying condition or decision that, if corrected, prevents recurrence | Sensor selected without margin for transparent packaging; no change review when the product changed |

Root causes in industrial systems usually fall into three groups:

1. **Physical causes:** failed or degraded components, loose connections, contamination, wear.
2. **Human causes:** errors in installation, maintenance, operation, or programming.
3. **Latent (systemic) causes:** weaknesses in design standards, procedures, training, spare parts, change management, or monitoring that allowed the physical or human cause to occur.

**Key Points**

- RCA is a **method of reasoning from evidence**, not a form to fill out. A method is only as good as the data it is given.
- Stopping at the first plausible cause is the most common RCA failure. Asking "why" until the answer points to something the organization can actually change is the goal.
- Real failures often have **multiple contributing causes**. A single "root cause" is sometimes an oversimplification.
- RCA should be proportionate. A minor nuisance trip warrants a lightweight method; a safety incident, major outage, or repeated failure warrants a formal investigation.
- Terminology, templates, and required formats vary by organization, industry, and applicable standards. Follow site procedures.
- RCA findings assign **causes, not blame**. A blame-focused investigation discourages honest reporting and hides the real causes.

### When to Perform RCA

| Trigger | Typical Response Level |
| --- | --- |
| Minor, one-time, easily explained event | Quick check, brief note |
| Repeated or recurring failure of the same type | Structured RCA (5 Whys, fishbone) |
| Failure with significant downtime or cost | Formal RCA with a team |
| Safety, environmental, or quality incident | Formal investigation per site and regulatory requirements |
| Failure of a critical asset or safety function | Formal RCA, with safety review |
| Intermittent fault that resisted normal troubleshooting | Evidence-driven RCA (data capture, correlation) |
| Failure shortly after a change | Change-focused analysis |
| Near miss | Lightweight RCA to learn without a loss |

A common practical rule is to set **thresholds** (for example, downtime exceeding a set duration, a third occurrence in a period, or any safety-related event) that automatically trigger a defined level of analysis. The values should come from the organization's own risk and cost criteria.

### The RCA Process

```mermaid
flowchart TD
    A["1. Define the problem"] --> B["2. Contain and make safe"]
    B --> C["3. Preserve and collect evidence"]
    C --> D["4. Build the timeline and describe the failure"]
    D --> E["5. Identify possible causes"]
    E --> F["6. Select and apply RCA method(s)"]
    F --> G["7. Test hypotheses against evidence"]
    G --> H{"Cause confirmed by evidence?"}
    H -- "No" --> E
    H -- "Yes" --> I["8. Identify root and contributing causes"]
    I --> J["9. Develop corrective and preventive actions"]
    J --> K["10. Implement and verify effectiveness"]
    K --> L["11. Document and share lessons learned"]
```

#### Step 1: Define the Problem

A good problem statement is specific, factual, and free of assumed causes.

| Poor | Better |
| --- | --- |
| "The PLC is unreliable" | "Line 2 PLC reset 6 times between 06:00 and 14:00 on 12 March; each reset occurred during conveyor drive acceleration" |
| "Sensor keeps failing" | "Photoeye PE-204 was replaced twice in 3 weeks; each time, false jam alarms returned within one shift" |
| "Network is bad" | "Remote I/O rack 3 lost connection 4 times in 24 hours, each for 1-3 seconds" |

A problem statement should include **what, where, when, how often, and how big** (extent, duration, cost).

#### Step 2: Contain and Make Safe

Before analysis, make the situation safe and stabilize production as needed (apply LOTO, isolate the hazard, implement temporary controls). Containment is **not** the fix. Record every temporary measure (jumpers, forces, bypasses, manual workarounds) so they are removed or formally approved later.

#### Step 3: Preserve and Collect Evidence

Evidence can be lost quickly through resets, restarts, and routine cleanup. Collect before changing anything.

| Evidence Type | Examples |
| --- | --- |
| **Physical** | Failed components (retain them, tagged and unaltered), photographs of wiring and damage, terminal condition |
| **Electronic** | PLC diagnostic buffer, fault logs, program backup, drive fault history, switch logs, HMI alarm history, historian trends, captured traces |
| **Positional / environmental** | Machine state, settings, temperatures, product or material, tools in use |
| **Documentary** | Drawings, work orders, change records, maintenance logs, procedures, previous RCAs |
| **People** | Interviews with operators, maintainers, and engineers |

**Interview guidance:**

- Interview people **separately** and as soon as practical.
- Ask open questions ("What did you see?" rather than "Did you see the sensor flicker?").
- Distinguish **what a person observed** from **what they inferred**.
- Keep the tone non-accusatory.

A **program backup and compare** against the last known-good version can reveal unrecorded changes. Capture evidence in a way that preserves its integrity (timestamps, file hashes where policy requires, chain of custody for significant incidents).

#### Step 4: Build a Timeline

A sequence of events, ordered by time, often reveals relationships that are invisible in a single snapshot.

**Example**

| Time | Source | Event |
| --- | --- | --- |
| 08:40 | Maintenance log | New packaging film (clear) loaded |
| 09:12 | HMI alarm history | "Conveyor 3 jam" alarm |
| 09:12 | Scope capture | Photoeye output dropped for ~80 ms |
| 09:13 | Operator note | No physical jam found; alarm cleared |
| 11:40 | HMI alarm history | "Conveyor 3 jam" alarm (clear film still running) |

Align timestamps from different devices carefully. Clocks on PLCs, HMIs, switches, and drives may be unsynchronized, so note offsets. Where time synchronization (for example, NTP or PLC clock sync) is available, verify it before trusting cross-device sequences.

#### Step 5: Identify Possible Causes

Generate a broad list before narrowing. Useful prompts:

| Category (the "6 Ms" / extended) | PLC-Related Prompts |
| --- | --- |
| **Machine / equipment** | Sensor margin, actuator wear, drive, relay, cable, connector |
| **Method / process** | Sequence logic, timing, procedures, setpoints, recipes |
| **Material** | Product variation, packaging, contamination |
| **Manpower / people** | Training, shift practices, maintenance technique |
| **Measurement** | Calibration, scaling, instrument accuracy, filtering |
| **Environment** | Temperature, moisture, vibration, EMI, power quality |
| **Management / systems** | Change control, spares policy, standards, monitoring |
| **Software** | Logic errors, scan order, multiple writers, firmware, configuration |
| **Network** | Addressing, timeouts, switch settings, cabling |
| **Power / grounding** | Supply dips, loose terminals, ground loops |

#### Step 6 and 7: Apply Methods and Test Hypotheses

Each hypothesis must be **tested against evidence**. A hypothesis that cannot be tested stays a hypothesis. The strongest causal claims meet several criteria:

| Criterion | Question |
| --- | --- |
| **Consistent** | Does the cause explain all observed symptoms and the pattern of occurrence? |
| **Sufficient** | Could this cause alone produce the failure, or are other conditions required? |
| **Necessary** | Would the failure have been prevented if this cause were absent? |
| **Testable** | Can the cause be demonstrated or removed in a controlled way? |
| **Reproducible** | Can the failure be reproduced by introducing the cause (where safe), or avoided by removing it? |

Compare the "is" versus "is not" for each hypothesis; a hypothesis that fails to explain why the problem occurs here and not there is incomplete.

#### Step 8: Identify Root and Contributing Causes

Look for the cause that, when corrected, prevents recurrence. Then document other **contributing factors** that increased likelihood or severity. A useful check is whether the cause points to something under the organization's control (a standard, procedure, design, training, or check) rather than ending with "bad luck" or "operator error."

#### Step 9 to 11: Act, Verify, Share

Corrective actions are discussed later in this reference. The key point here is that **an RCA is not complete until the effectiveness of the action has been verified** and the lessons have been captured where others can find them.

### RCA Methods

No single method fits every problem. The methods below are commonly used in industrial maintenance and reliability work. Selection guidance follows the method descriptions.

#### Method 1: 5 Whys

**Concept:** Ask "Why?" repeatedly (often around five times, but the count is a guide, not a rule) until a cause is reached that can be acted on.

**Strengths:** Simple, fast, needs no special tools, good for straightforward failures.

**Weaknesses:** Can follow a single causal path and miss branches; results depend on the knowledge and bias of the people answering; easily stops at a convenient answer; should be backed by evidence at every step.

**Rules for good use:**

1. Base each answer on **evidence**, not assumption.
2. Each answer must be the **cause of the previous statement**, and you should be able to read the chain backward with "therefore."
3. Branch when there is more than one answer to a "why."
4. Continue until you reach a cause that is **actionable and systemic**.

**Example**

Problem: The PLC resets about once per shift when a large conveyor drive accelerates.

| Level | Question | Answer | Evidence |
| --- | --- | --- | --- |
| Why 1 | Why did the PLC reset? | Its 24 VDC input fell below the minimum operating voltage | Min/Max meter showed a 19.4 V minimum at controller terminals |
| Why 2 | Why did the voltage fall at the controller but not at the supply? | A high-resistance connection in the distribution path dropped voltage when load current rose | Supply output steady; hot terminal on thermal image |
| Why 3 | Why was the connection high resistance? | A screw terminal on a shared distribution block was loose | Terminal found loose and discolored |
| Why 4 | Why was the terminal loose? | Stranded conductors were terminated without ferrules, and no re-torque was performed after commissioning | Inspection of other terminals; commissioning checklist has no torque step |
| Why 5 | Why was there no re-torque or ferrule requirement? | The panel build standard does not specify ferrules or a post-commissioning torque check | Review of the build standard |

**Root cause:** The panel build and commissioning standard lacks termination requirements (ferrules, torque verification, re-torque).

**Corrective actions:** Replace the damaged block and re-terminate (immediate); add ferrule and torque-check requirements to the panel standard; audit similar panels; add thermal imaging to preventive maintenance (systemic).

Notice how the chain moved from a symptom to a systemic cause. Stopping at "Why 3" ("tighten the terminal") would have fixed this panel but not the others.

#### Method 2: Fishbone (Ishikawa / Cause-and-Effect) Diagram

**Concept:** Organizes possible causes into categories branching off a central "spine" that points to the problem (the "effect"). It is a **brainstorming and organizing** tool, not a proof of cause.

**Strengths:** Encourages broad thinking, works well in team sessions, shows the range of possibilities.

**Weaknesses:** Lists possibilities but does not identify which is true; needs evidence-based follow-up; can become cluttered.

Below is a fishbone diagram in plain-text form (Mermaid) for intermittent communication loss on a remote I/O rack.

```mermaid
flowchart LR
    E["Effect: Remote I/O rack loses connection intermittently"]
    M1["Machine"] --> E
    M2["Method"] --> E
    M3["Material"] --> E
    M4["Environment"] --> E
    M5["Measurement"] --> E
    M6["Management"] --> E
    M1 --> M1a["Failing switch port"]
    M1 --> M1b["Damaged connector"]
    M2 --> M2a["Timeout shorter than ring recovery"]
    M2 --> M2b["No port error monitoring"]
    M3 --> M3a["Non-flex cable in moving section"]
    M4 --> M4a["EMI from drive"]
    M4 --> M4b["Vibration"]
    M5 --> M5a["Switch counters not recorded"]
    M6 --> M6a["No cable standard for moving axes"]
    M6 --> M6b["No change review after drive installation"]
```

Common category sets include the **6 Ms** (Machine, Method, Material, Manpower, Measurement, Mother Nature or Environment) and variants adapted to the domain (for example, adding Software or Network). Choose categories that fit the problem.

**Using a fishbone effectively:**

1. State the effect precisely at the head.
2. Brainstorm causes by category; ask "Why does this happen?" for each branch to add sub-causes.
3. **Mark causes that are supported by evidence** and those that are not yet verified.
4. Prioritize the most likely or highest-impact causes for testing.
5. Verify each prioritized cause; remove those disproved.

#### Method 3: Fault Tree Analysis (FTA)

**Concept:** A **top-down, deductive** method. Start with an undesired top event (for example, "Motor starts unexpectedly") and work downward through logic gates (AND, OR) to identify the combinations of lower-level events that could cause it.

**Strengths:** Rigorous, handles multiple simultaneous contributing conditions, supports probability estimation, widely used for safety-related analysis.

**Weaknesses:** Time-consuming for complex systems; requires good system knowledge; quantification needs reliable failure data.

| Gate | Meaning |
| --- | --- |
| **OR** | Output occurs if **any** input event occurs |
| **AND** | Output occurs only if **all** input events occur |

```mermaid
flowchart TD
    T["Top event: Motor runs without a start command"]
    T --> G1["OR gate"]
    G1 --> A["PLC output energized unintentionally"]
    G1 --> B["Contactor welded closed"]
    G1 --> C["Field wiring short to supply"]
    A --> G2["OR gate"]
    G2 --> A1["Logic error or multiple writers"]
    G2 --> A2["Output forced and force left active"]
    G2 --> A3["Output module leakage or failed driver"]
    B --> G3["AND gate"]
    G3 --> B1["Contacts overloaded or worn"]
    G3 --> B2["No contact monitoring (auxiliary feedback)"]
```

For independent basic events, probability combines as follows.

For an **OR** gate with independent inputs:

$$P_{OR} = 1 - \prod_{i=1}^{n}(1 - P_i)$$

For an **AND** gate with independent inputs:

$$P_{AND} = \prod_{i=1}^{n} P_i$$

**Example**

Suppose two independent causes can each produce the top event, with probabilities of $0.02$ and $0.05$ over a given period:

$$P_{OR} = 1 - (1 - 0.02)(1 - 0.05) = 1 - 0.98 \times 0.95 = 1 - 0.931 = 0.069$$

If both conditions had to occur together (AND), the combined probability would be:

$$P_{AND} = 0.02 \times 0.05 = 0.001$$

The independence assumption does not always hold (for example, a shared power supply causes common-cause failures), and probability inputs must come from credible data. Treat computed values as estimates, not guarantees. For safety functions, follow the applicable functional safety standards and methodology.

#### Method 4: Failure Mode and Effects Analysis (FMEA)

**Concept:** A **proactive, bottom-up** method that examines each component or step, lists how it could fail (failure modes), the effects, and the causes, and ranks them by risk. It is used for design and prevention, and also to organize knowledge after a failure (to see what else could fail the same way).

**Typical worksheet columns:**

| Item | Failure Mode | Effect | Cause | Current Controls | Severity (S) | Occurrence (O) | Detection (D) | RPN | Action |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

**Risk Priority Number (RPN)**, in the traditional approach:

$$RPN = S \times O \times D$$

with each factor commonly rated on a 1 to 10 scale (10 being worst for severity and occurrence; for detection, 10 means hardest to detect).

**Example**

| Item | Failure Mode | Effect | Cause | S | O | D | RPN |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 24 VDC distribution terminal | Loose connection | Intermittent controller reset | No ferrules, no torque verification | 7 | 5 | 8 | 280 |
| Photoeye PE-204 | Output dropout on clear film | False jam stop | Insufficient sensing margin | 4 | 6 | 5 | 120 |
| Remote I/O cable (moving section) | Broken conductor | Communication loss | Non-flex-rated cable | 7 | 4 | 7 | 196 |

The highest RPN (280) points to the loose connection as the first priority.

**Cautions:** RPN has known limitations: different combinations of S, O, and D can yield the same number with very different risk, and a high severity with low RPN can be overlooked. Many organizations therefore prioritize by **severity first** and use action-priority tables (as in newer FMEA guidance) rather than RPN alone. Follow your organization's FMEA standard. Scores are subjective and should be calibrated by a team using defined rating scales.

#### Method 5: Is / Is Not Analysis (Kepner-Tregoe Style Problem Specification)

**Concept:** Defines the boundaries of the problem by contrasting where, when, what, and how much the problem **is** with comparable situations where it **is not**. The differences ("distinctions") and changes point to the cause.

| Dimension | IS | IS NOT | Distinction / Change |
| --- | --- | --- | --- |
| **What (object)** | Conveyor 3 photoeye alarm | Conveyors 1, 2, 4 photoeyes | Unique to Conveyor 3 sensor position or product path |
| **What (defect)** | Brief output dropout | Sustained loss | Marginal detection rather than a hard failure |
| **Where** | Station 3 | Stations 1, 2, 4 | Clear film passes through station 3's sensing zone |
| **When (first seen)** | Three weeks ago | Before that | New clear packaging film introduced |
| **When (pattern)** | Only with clear film | With opaque film | Material-related |
| **How much** | 2-3 times per shift | Not continuous | Proportional to clear film segments |

**Strengths:** Disciplined, ties well to evidence, excellent for intermittent faults and "it started after something changed."

**Weaknesses:** Requires good data on the "is not" cases; does not by itself prove cause (test the hypotheses it suggests).

A cause is plausible only if it **explains both the IS and the IS NOT** data.

#### Method 6: Change Analysis

**Concept:** Compare the situation when the system worked with the situation when it failed, and list every difference. The cause is likely among the differences.

| Factor | Working State | Failing State | Change |
| --- | --- | --- | --- |
| Program version | v2.3 | v2.4 | Logic edit near Network 14 |
| Firmware (drive) | 1.8 | 1.8 | None |
| Product | Opaque film | Clear film | Yes |
| Components | Original drive | Replacement drive | Replacement drive installed |
| Environment | Winter | Summer | Higher panel temperature |
| Network | Switch A | Switch B | Replacement switch, default config |

Rank changes by likelihood and by ease of testing. Reverting a change (where safe and permitted) is a strong test. Program compare tools, version control, and maintenance records make this method far more effective.

#### Method 7: Barrier Analysis

**Concept:** Examines the **barriers** (controls, safeguards, protections) that should have prevented the event, and asks why each failed, was missing, or was bypassed.

| Barrier Type | Example |
| --- | --- |
| **Physical** | Guards, interlocks, suppression devices, fuses |
| **Administrative** | Procedures, permits, checklists, training |
| **Detective** | Alarms, monitoring, trending, inspections |
| **Design** | Standards, margin, redundancy, fail-safe states |

**Example**

Event: A motor restarted unexpectedly after a power dip.

| Barrier | Expected Function | Status | Why It Failed or Was Absent |
| --- | --- | --- | --- |
| Automatic restart disabled in the drive | Prevent restart after power return | Disabled in the drive parameters | Parameter changed during a prior replacement; no backup compare |
| Start command latching in the PLC | Require a new operator start | Logic used a maintained signal | Design did not consider power-return behavior |
| Warning sign and guard | Prevent entry into the hazard zone | Guard interlock functional | Worked as intended |

Barrier analysis is particularly effective for safety, quality, and loss-of-control events, because it addresses why defenses did not hold.

#### Method 8: Event and Causal Factor Charting (Timeline-Based Causal Analysis)

**Concept:** Builds a chronological chart of events (the primary sequence) with branches showing conditions and contributing factors. It is useful for complex incidents involving several systems and people.

```mermaid
flowchart LR
    A["Drive replaced"] --> B["Parameters entered manually"]
    B --> C["Auto-restart left enabled (condition)"]
    C --> D["Power dip occurs"]
    D --> E["Drive restarts motor on power return"]
    E --> F["Conveyor moves while operator clears jam"]
    G["No parameter backup (condition)"] --> B
    H["Local lockout not applied (condition)"] --> F
```

Events (actions) are separated from **conditions** (states). Each event is asked "What caused this?" and each answer is added, so the chart grows until causes reach systemic factors. It is more labor-intensive but handles multi-path failures well.

#### Method 9: Pareto Analysis

**Concept:** Ranks causes or categories by frequency or cost to focus effort on the "vital few." It is a **prioritization** method, not a cause-finding method on its own.

**Example**

Downtime events on a line over three months:

| Cause Category | Events | Cumulative % |
| --- | --- | --- |
| Sensor and wiring faults | 42 | 42% |
| Network communication loss | 23 | 65% |
| Drive faults | 15 | 80% |
| Mechanical | 12 | 92% |
| Operator error | 5 | 97% |
| Other | 3 | 100% |

The cumulative percentage for category $k$ is:

$$C_k = \frac{\sum_{i=1}^{k} n_i}{\sum_{i=1}^{N} n_i} \times 100\%$$

Here the top three categories account for 80% of events, so RCA efforts and preventive actions should begin there. Pareto charts work best when the categories are meaningful and the data is accurate; categorization quality depends on how well events are recorded.

#### Method 10: Fault Isolation by Data (PLC-Specific Evidence Analysis)

In PLC systems, the controller and connected devices can capture the evidence needed to analyze a failure. A data-driven RCA uses:

| Data Source | Contribution to RCA |
| --- | --- |
| Latched fault bits and first-out indication | Identifies which fault occurred first |
| Event logs with snapshots | Shows conditions at the time of failure |
| Controller-resident trace with pre-trigger | Reveals what led up to a fast event |
| Drive and device fault histories | Provide operating conditions at trip |
| Network switch counters and logs | Show link flaps and errors |
| Historian trends | Reveal slow drift before failure |
| Program compare | Identifies logic changes |
| Cross reference | Finds multiple writers and unexpected logic dependencies |

**Example**

```pascal
// Structured Text: capture an RCA snapshot on first-out fault (illustrative)
// Assumes: Fault_Trig (R_TRIG on any new fault), First_Out_Code (INT),
//          Snapshot is an ARRAY[1..50] OF FaultSnap, Snap_Idx : INT

IF Fault_Trig.Q THEN
    Snapshot[Snap_Idx].Timestamp   := Current_DT;
    Snapshot[Snap_Idx].FaultCode   := First_Out_Code;
    Snapshot[Snap_Idx].SeqStep     := Sequence_Step;
    Snapshot[Snap_Idx].ProductID   := Current_Product;
    Snapshot[Snap_Idx].Supply_24V  := Supply_Voltage_Analog;
    Snapshot[Snap_Idx].DriveCurrent:= Motor_Current;
    Snapshot[Snap_Idx].NetworkOK   := Rack3_Connected;
    Snap_Idx := (Snap_Idx MOD 50) + 1;     // circular buffer
END_IF;
```

Structure, retentive memory, and timestamp handling vary by platform. Built-in event-recording and data-logging features may be preferable where available.

#### Method 11: Barrier-and-Human-Factors Methods (Brief Overview)

When human performance is involved, structured human factors approaches look at **why** an action made sense to the person at the time, considering:

| Factor | Examples |
| --- | --- |
| Procedures | Unclear, outdated, or impractical |
| Training and competence | Insufficient knowledge of the specific system |
| Workload and time pressure | Production pressure, shift handover |
| Interface design | Confusing HMI, unlabeled devices, similar-looking controls |
| Communication | Poor handover, undocumented changes |
| Environment | Lighting, noise, access constraints |
| Supervision and culture | Norms that encourage shortcuts |

Treating "human error" as the **starting point** for questions (not the conclusion) leads to systemic improvements, such as clearer labeling, better interlocks, checklists, and backup procedures.

### Selecting a Method

| Situation | Suggested Method(s) | Reason |
| --- | --- | --- |
| Simple, single-path failure | 5 Whys | Fast, enough detail |
| Many possible causes, team brainstorming | Fishbone, then evidence testing | Broad coverage |
| Problem started after a change | Change Analysis, Is/Is Not | Differences point to cause |
| Intermittent fault, unclear pattern | Is/Is Not, data-driven analysis, timeline | Isolates conditions |
| Safety or loss-of-control event | Barrier Analysis, Fault Tree, Event and Causal Factor Charting | Examines defenses and combinations |
| Complex multi-system incident | Event and Causal Factor Charting, Fault Tree | Handles multiple paths |
| Proactive risk reduction on critical equipment | FMEA | Anticipates failure modes |
| Many recurring failures, need priorities | Pareto Analysis, then targeted RCA | Focuses effort |
| Human involvement | Human factors review with Barrier Analysis | Finds system-level contributors |

Combining methods is normal. For example, Pareto analysis chooses the problem, Is/Is Not narrows the conditions, a fishbone organizes hypotheses, evidence tests them, 5 Whys drills to the systemic cause, and FMEA updates the risk assessment for similar equipment.

### Evidence and Reasoning Quality

#### Facts, Inferences, and Assumptions

| Statement Type | Example | Handling |
| --- | --- | --- |
| **Fact** | "The supply log shows 19.4 V at the controller at 09:12" | Cite the source |
| **Inference** | "The dip was caused by the loose terminal" | State the supporting evidence and confirm with a test |
| **Assumption** | "The operator did not change the setting" | Verify; do not treat as fact |
| **Opinion** | "That sensor brand is bad" | Avoid unless supported by data |

Mark unconfirmed items as hypotheses in the report. Do not present a probable cause as confirmed.

#### Common Reasoning Traps

| Trap | Description | Countermeasure |
| --- | --- | --- |
| **Confirmation bias** | Seeking evidence that supports a favored theory | Actively look for disconfirming evidence |
| **Anchoring** | Fixating on the first explanation | Generate several hypotheses first |
| **Correlation as causation** | Two events coincide, so one is assumed to cause the other | Test by removing or reproducing the cause |
| **Hindsight bias** | Believing the failure was "obvious" after the fact | Reconstruct what people knew at the time |
| **Stopping too early** | Accepting a convenient cause | Check whether the cause is systemic and actionable |
| **Blame fixation** | Ending at an individual's action | Ask why the system allowed the action |
| **Single-cause thinking** | Ignoring contributing factors | Look for combinations of conditions |
| **Survivorship bias** | Analyzing only the failures that were noticed | Consider near misses and unrecorded events |
| **Parts-swapping as proof** | Failure stops after replacement and the part is declared the cause | Confirm by testing the removed part or finding a failure mechanism; replacement can also mask a loose connection or reset a transient condition |

#### Verifying a Root Cause

Strong verification options include:

| Verification | Description |
| --- | --- |
| **Reproduce** | Re-create the failure by introducing the suspected cause under safe, controlled conditions |
| **Remove** | Eliminate the suspected cause and show the failure stops |
| **Reintroduce** | Where safe, re-introduce the cause and show the failure returns ("on/off" test) |
| **Failed-part analysis** | Examine the removed component (inspection, bench test, laboratory analysis) to confirm a failure mechanism |
| **Predict and confirm** | Use the hypothesis to predict a measurement that has not yet been taken, then take it |
| **Data comparison** | Show that failure events share a condition absent in normal operation |

Never reproduce a hazardous failure on live equipment without a controlled, approved procedure.

### Common PLC and Automation Root Cause Patterns

Many investigations end at recurring patterns. Recognizing them speeds the analysis and helps design systemic fixes.

| Symptom | Frequent Direct Cause | Frequent Systemic Root Cause |
| --- | --- | --- |
| Random controller resets | Voltage dip from a loose connection or overloaded supply | No termination standard or torque check; supply not sized with margin; no supply monitoring |
| Repeated sensor replacement, same fault | Sensor installed at the edge of its margin; dirty or misaligned | No sensor selection guideline; no commissioning margin check |
| Output behaves erratically | Multiple writers to one tag | No code review; no cross-reference check at release |
| Communication loss after switch replacement | Replacement switch with default configuration | No configuration backup; no change procedure |
| Drive overvoltage trips | Deceleration too fast, braking resistor missing or failed | Parameters not set from application analysis; no parameter backup |
| Machine restarts unexpectedly after power return | Automatic restart enabled | No defined power-return behavior in the design standard |
| Repeated module failures | Surges or ground potential differences | No surge protection or grounding review for inter-building cabling |
| Fault returns after a program download | Online edit never saved offline | No procedure requiring upload and archive after online changes |
| Wrong data after device replacement | Parameters not restored | No parameter backup; no replacement checklist |
| Nuisance trips after a "fix" | Filtering or delay masked the real issue | Changes made without root cause; no suppressed-event counters |
| Same failure on identical machines | Common design or installation weakness | No lessons-learned feedback to design standards |

These are **common patterns, not conclusions**; each investigation must be supported by its own evidence.

### Corrective and Preventive Actions

A root cause is only valuable if it drives action.

#### Action Hierarchy

Actions that remove or engineer out the hazard are generally more reliable than those relying on human memory.

| Rank | Action Type | Example |
| --- | --- | --- |
| 1 | **Eliminate** the cause | Remove the multiple-writer logic; reroute the cable out of the flexing zone |
| 2 | **Engineer** it out | Add a supply-monitoring input; install a dedicated supply for logic; use flex-rated cable; add proof-of-action timers |
| 3 | **Detect early** | Add alarms, counters, trending, and diagnostics for the failure mode |
| 4 | **Administrative controls** | Update procedures, checklists, and standards; add re-torque steps to preventive maintenance |
| 5 | **Training and awareness** | Educate staff on the failure mode and detection methods |

Relying only on training or reminders is the weakest option and usually leads to recurrence.

#### Action Plan Elements

| Element | Description |
| --- | --- |
| **Action description** | Specific and measurable |
| **Owner** | One accountable person |
| **Due date** | Realistic and tracked |
| **Priority and risk** | Based on severity and likelihood of recurrence |
| **Interim controls** | Temporary measures until the permanent fix |
| **Verification method** | How effectiveness will be demonstrated |
| **Scope** | Similar equipment and sites that need the same action ("extent of condition") |

Apply the fix beyond the failed asset. Asking "Where else could this happen?" turns one repair into a fleet-wide improvement.

#### Verifying Effectiveness

| Method | Description |
| --- | --- |
| **Monitoring period** | Observe long enough to be meaningful relative to the failure frequency |
| **Metrics** | Track occurrence counts, downtime, and mean time between failures |
| **Re-inspection** | Check the corrective action after a defined time |
| **Audit** | Confirm that procedure and standard changes are actually followed |

For a failure that occurs on average once every $\bar{T}$ hours, the probability that a fix has truly worked after a fault-free observation period $t$ depends on that period relative to $\bar{T}$. A planning estimate of the chance of seeing no events during $t$ if the problem were **still present** (assuming a random, independent event model, which may not hold) is:

$$P(\text{no event} \mid \text{problem present}) = e^{-t/\bar{T}}$$

**Example**

For $\bar{T} = 8$ hours and an observation period of $t = 24$ hours:

$$P = e^{-24/8} = e^{-3} \approx 0.05$$

A fault-free day would occur by chance only about 5% of the time if the fault were still present, so a 24-hour clean run gives reasonable (not absolute) confidence. A 2-hour clean run would have $e^{-0.25} \approx 78\%$ chance of occurring by luck, which proves little. Real faults may cluster or follow patterns, so treat this as a planning aid, and extend verification for critical systems.

### Metrics and Reliability Indicators

RCA programs are supported by consistent failure data.

| Metric | Definition | Use |
| --- | --- | --- |
| **MTBF (mean time between failures)** | Operating time divided by number of failures | Reliability trend |
| **MTTR (mean time to repair)** | Total repair time divided by number of repairs | Maintainability trend |
| **Availability** | Fraction of time the equipment is capable of operating | Overall performance |
| **Repeat failure rate** | Failures of the same type recurring within a set period | RCA effectiveness |
| **Action closure rate and on-time completion** | Proportion of corrective actions closed on time | Program discipline |

$$MTBF = \frac{T_{operating}}{N_{failures}}$$



$$MTTR = \frac{T_{repair,total}}{N_{repairs}}$$



$$A = \frac{MTBF}{MTBF + MTTR}$$

**Example**

A line operates $720$ hours in a month with $6$ failures and $9$ total repair hours:

$$MTBF = \frac{720}{6} = 120\ \text{h}, \quad MTTR = \frac{9}{6} = 1.5\ \text{h}$$



$$A = \frac{120}{120 + 1.5} \approx 0.988 = 98.8\%$$

(This simple form treats MTBF and MTTR as the averages over the period and counts only repair time as downtime; real availability calculations may include other downtime categories per the site's definitions.)

### Documentation: The RCA Report

A clear report preserves the reasoning and enables learning.

| Section | Content |
| --- | --- |
| **Title and identifiers** | Event, asset, date, report number |
| **Problem statement** | What, where, when, how often, how big |
| **Impact** | Downtime, cost, safety or quality effects |
| **Containment actions** | Immediate measures taken |
| **Evidence summary** | What was collected, from where |
| **Timeline** | Sequence of events |
| **Analysis** | Methods used and results (diagrams, tables) |
| **Root cause(s)** | Stated clearly, with supporting evidence |
| **Contributing factors** | Other conditions that mattered |
| **Corrective and preventive actions** | Owners, dates, verification |
| **Extent of condition** | Similar equipment and sites checked |
| **Verification results** | Whether the actions worked |
| **Lessons learned** | Notes for standards, training, and design |
| **Attachments** | Logs, photographs, drawings, program compares |

**Writing guidelines:**

- Be factual and concise; separate facts from inferences.
- Use neutral language that describes conditions and actions without blaming individuals.
- Cite evidence for every conclusion.
- Record what was **ruled out**, and why, so the work is not repeated.
- Store the report where maintenance, engineering, and operations can find it, and link it to the asset record and to the PLC program archive.

### Integrating RCA with Maintenance and Programming Practice

| Practice | How It Supports RCA |
| --- | --- |
| **Program version control and change logs** | Enable change analysis and rollback |
| **Parameter and configuration backups** (PLC, drives, switches, devices) | Allow comparison and rapid, accurate recovery |
| **Standard diagnostic templates in the PLC** | First-out, event counters, snapshots, and heartbeat built into every project |
| **Alarm management** | Prioritized, timestamped alarms that distinguish root events from consequences |
| **CMMS records** | Failure codes, repair details, and parts history for trend analysis |
| **Failure code discipline** | Consistent categories make Pareto analysis meaningful |
| **Spare parts and failed-part retention** | Allows failed-part analysis |
| **Management of change (MOC)** | Prevents untracked modifications that become mystery causes |
| **Condition monitoring** | Detects degradation before failure and provides evidence |
| **Lessons-learned database** | Prevents repeat investigations of known failure modes |

### Worked Example: Combining Methods

**Scenario:** Remote I/O Rack 3 loses its connection to the PLC about four times per day for 1 to 3 seconds. The drive on the same line faults with "communication loss" each time.

**1. Define.** Rack 3 and the Line 2 drive lose their connection simultaneously, 4 times per day, for 1-3 s. Other racks on the network are unaffected.

**2. Evidence.** PLC diagnostic buffer timestamps, switch port counters, a program and switch configuration backup, and maintenance records.

**3. Is / Is Not.**

| Dimension | IS | IS NOT |
| --- | --- | --- |
| Devices affected | Rack 3 and Line 2 drive | Racks 1, 2, 4 |
| Switch | Switch S3 (both devices connected) | Switches S1, S2 |
| Pattern | Simultaneous drops | Single-device drops |
| Start | After a switch replacement 2 weeks ago | Before |

**4. Change analysis.** S3 was replaced with a spare unit 2 weeks ago. The configuration was not restored from a backup.

**5. Hypotheses (fishbone, evidence-tested).**

| Hypothesis | Test | Result |
| --- | --- | --- |
| Failing switch hardware | Move devices to a known-good switch | Fault persists on the other switch? (Not tested yet; low priority since both devices drop simultaneously) |
| Replacement switch configured with a different redundancy or multicast setting | Compare the configuration with the backup | Ring protocol settings differ; recovery time measured at about 1.8 s |
| Device timeouts shorter than the recovery time | Check the device timeout settings | Drive timeout is about 100 ms; rack timeout about 160 ms |
| Cable damage | Check port counters | CRC counters flat |

**6. Cause chain (5 Whys).**

| Level | Answer |
| --- | --- |
| Why did the devices lose connection? | Their connection timeouts expired during a network reconfiguration |
| Why was there a reconfiguration several times a day? | The ring manager changed state repeatedly because the replacement switch had a different protocol timing and a port with a marginal link causing periodic flaps |
| Why was the configuration different? | The replacement was installed with default settings; no configuration backup was restored |
| Why was there no backup restore step? | The switch replacement procedure does not exist; switch configurations are not backed up |

**Root causes:** (1) No managed configuration backup and replacement procedure for network switches; (2) the device timeouts are not aligned with the worst-case network recovery time.

**7. Actions.**

| Action | Type |
| --- | --- |
| Restore the correct configuration from the reference; replace or re-terminate the marginal link | Corrective |
| Add switch configuration backup to the maintenance routine and write a replacement procedure | Systemic |
| Review all device timeouts against the measured ring recovery time | Systemic |
| Add switch port monitoring (link flaps, CRC) to the PLC or network management system | Detection |
| Audit other switches for configuration drift | Extent of condition |

**8. Verification.** Monitor for at least several days. The connection-loss count and the link-flap counters should remain at zero, and the measured recovery time should remain below the device timeouts.

The device timeouts and recovery times above are illustrative values. Actual values depend on the protocol, devices, and network design.

### Safety and Ethical Considerations

**Key Points**

- **Safety first during investigation.** Apply lockout/tagout, follow permits, and use appropriate PPE when examining failed equipment. A failed machine can still hold electrical, mechanical, pneumatic, or stored energy.
- **Do not reproduce failures unsafely.** Provoking a hazardous failure for analysis requires an approved, controlled procedure.
- **Do not bypass safety functions** to restore production or to test hypotheses.
- **Preserve evidence appropriately.** For incidents involving injury, environmental release, or regulatory reporting, follow the organization's incident procedures and any legal requirements before altering the scene or the controller state. Consult safety and legal personnel as needed.
- **Maintain a just culture.** Investigations should look for system causes and avoid assigning blame to individuals unless there is evidence of willful misconduct.
- **Protect sensitive information.** Packet captures, configuration files, and logs may contain confidential or security-sensitive data; handle them per policy.
- Regulatory, industry, and company requirements for incident investigation vary by jurisdiction and sector. Verify the applicable requirements.
- This reference is general technical guidance and does not replace site procedures, manufacturer instructions, or applicable regulations.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Stopping at the first plausible cause | Recurrence | Continue until the cause is systemic and actionable |
| Replacing parts and calling it root cause | Hidden cause remains | Confirm the failure mechanism or verify by test |
| Skipping evidence preservation | Lost data, speculation | Collect logs, photos, and parts before changes |
| Treating "operator error" as the root cause | No improvement | Ask why the system allowed or encouraged the error |
| Using 5 Whys without evidence | Plausible fiction | Require evidence at every step |
| Fishbone as a conclusion | Unverified possibilities treated as causes | Test and mark verified causes |
| Overreliance on RPN | Misprioritization | Consider severity separately; follow the FMEA standard |
| Ignoring contributing factors | Partial fixes | Document and address multiple causes |
| No extent-of-condition check | Same failure elsewhere | Check similar equipment and sites |
| No verification of effectiveness | Unproven fixes | Define metrics and a monitoring period |
| Overly long action lists with no owners | Actions never completed | Assign owners and dates; prioritize |
| Weak actions (training only) | Recurrence | Prefer elimination and engineered controls |
| Unsynchronized timestamps | Wrong sequence of events | Verify clock offsets before correlating |
| Blame-oriented culture | Hidden information | Focus on causes and systems |
| No documentation or sharing | Repeated investigations | Record in a searchable system and share lessons |
| Applying heavy methods to trivial problems | Wasted effort | Match method to risk and recurrence |

### Quick Reference: Method Summary

| Method | Direction | Primary Strength | Main Limitation | Best For |
| --- | --- | --- | --- | --- |
| **5 Whys** | Effect to cause | Speed and simplicity | Single path; opinion-prone | Simple, linear failures |
| **Fishbone** | Brainstorm by category | Broad coverage | Does not prove cause | Team ideation |
| **Fault Tree** | Top-down, logic gates | Handles combinations; quantifiable | Time-consuming | Safety and complex failures |
| **FMEA** | Bottom-up, proactive | Prevention and prioritization | Subjective scoring | Design and risk reduction |
| **Is / Is Not** | Boundary comparison | Narrows the search; handles intermittent faults | Needs good comparison data | Problems with a pattern |
| **Change Analysis** | Before vs. after | Finds change-induced faults | Needs a known-good baseline | "It started after..." |
| **Barrier Analysis** | Defenses review | Explains why safeguards failed | Less suited to purely technical diagnosis | Safety and loss-of-control events |
| **Event and Causal Factor Charting** | Chronological | Complex multi-path incidents | Labor-intensive | Major incidents |
| **Pareto** | Ranking | Focuses effort | Does not find causes | Choosing what to analyze |
| **Data-driven PLC analysis** | Evidence capture | Objective, reproducible | Requires instrumentation | Intermittent and electrical faults |

### Best Practices

1. **Define the problem precisely** before choosing a method.
2. **Contain safely, then preserve evidence** before resetting or repairing.
3. **Build a timeline** and verify clock synchronization.
4. **Generate multiple hypotheses** and test them against evidence.
5. **Match the method to the problem:** simple tools for simple faults, rigorous tools for high-risk events.
6. **Combine methods:** prioritize with Pareto, narrow with Is/Is Not, organize with fishbone, drill down with 5 Whys, and structure complex cases with fault trees or causal charts.
7. **Distinguish facts, inferences, and assumptions** in the written analysis.
8. **Drill to a systemic, actionable cause,** and also record contributing factors.
9. **Prefer strong corrective actions** (eliminate or engineer out) over reminders and training.
10. **Apply fixes across similar equipment** through an extent-of-condition review.
11. **Verify effectiveness** with metrics and a sufficient observation period.
12. **Build diagnostics into PLC programs** (first-out, counters, snapshots, trace) so that the next failure produces evidence.
13. **Keep backups and version control** of programs, parameters, and configurations to enable change analysis and fast recovery.
14. **Document and share lessons learned,** and feed them into standards, training, and spares.
15. **Maintain a blame-free, safety-first investigation culture.**

### Next Steps and Practice

1. Take a past failure from your own plant or a training scenario, and write a clear problem statement with what, where, when, how often, and how big.
2. Perform a 5 Whys analysis with an evidence column, and check that each answer can be read backward with "therefore."
3. Build a fishbone diagram for an intermittent communication loss, then mark which branches are supported by evidence.
4. Draw a small fault tree for "motor starts unexpectedly" and compute the combined probability with assumed values, then discuss the independence assumption.
5. Complete an FMEA worksheet for a 24 VDC power distribution panel and compare RPN ranking with a severity-first ranking.
6. Create an Is / Is Not table for a fault that appears on one machine but not on identical machines.
7. Run a change analysis using a program compare between two versions of a PLC project.
8. Construct a Pareto chart from a month of downtime log entries and select the top category for deeper RCA.
9. Draft a one-page RCA report template for your site, including evidence, timeline, root cause, actions, and verification fields.
10. Add a first-out and snapshot routine to a training PLC program, trigger a simulated fault, and use the captured data to support an RCA.

**Related Topics**

- Intermittent Fault Diagnosis
- Power and Grounding Problems
- Diagnosing Network Problems
- Diagnosing Motors and Drives
- Diagnosing Sensors and Actuators
- Online Monitoring and Cross Reference Tools
- Program Compare and Version Control for PLC Projects
- Alarm Management and First-Out Design
- Failure Mode and Effects Analysis (FMEA) in Depth
- Fault Tree Analysis and Functional Safety
- Management of Change (MOC) in Automation Systems
- Predictive Maintenance with PLC Data
- Reliability Metrics: MTBF, MTTR, and Availability
- Computerized Maintenance Management Systems (CMMS) and Failure Coding
- Lockout/Tagout and Electrical Safety