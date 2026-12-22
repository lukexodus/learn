## Lean Manufacturing and Automation


Lean manufacturing is a production philosophy and toolset focused on delivering value to the customer while systematically eliminating waste. Automation, and PLCs in particular, is the enabling layer that makes many lean practices reliable, measurable, and repeatable: it enforces standard work, signals abnormalities immediately, controls flow (pull, takt, kanban), prevents defects at the source, and supplies the time-stamped data that drives continuous improvement. The central design question is not "how much can we automate?" but "which automation supports flow, quality, and flexibility without hiding problems or locking in waste?" In a PLC-centric architecture, the PLC executes the deterministic machine-level behaviors (poka-yoke, jidoka stops, andon signaling, takt pacing, changeover sequencing, counting), and the Manufacturing Execution System (MES) handles scheduling, kanban and order logic, standard-work data, and analytics.

**Key Points**

- Lean defines **value** from the customer's view and treats everything else as **waste** (muda). The classic categories are Transport, Inventory, Motion, Waiting, Overproduction, Over-processing, and Defects (often remembered as TIMWOOD), plus unused human talent as a commonly added eighth.
- **Automate a stable, standardized process.** Automating an unstable or wasteful process locks in the waste at higher speed and cost. Stabilize and simplify first, then automate.
- **Jidoka** (automation with a human touch) means a machine detects an abnormality and stops itself, so defects are not passed on. This is a direct PLC design pattern: detect, stop, signal, and wait for a human response.
- **Poka-yoke** (mistake-proofing) uses sensors, interlocks, and logic to make errors impossible or immediately detected.
- **Pull systems** (kanban, CONWIP) release work according to downstream consumption rather than a forecast. The PLC can implement the signals and limits, with the MES managing the cards and sequences.
- **Takt time** paces production to customer demand. A machine faster than takt should not overproduce, because overproduction is the most harmful waste.
- **SMED** (Single-Minute Exchange of Die) reduces changeover time. Automation supports it through recipe-driven setup, automated adjustments, and verification.
- Lean needs **measurement that people trust**: state data, counts, cycle times, and reason codes from the PLC, used by the people doing the work rather than only reported upward.
- Automation affects **people**. Lean's "respect for people" principle means designing automation to support operators (clear signals, ergonomic tasks, easy abnormality handling), not merely to replace them.

---

### Core Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| **Value-added (VA)** | Activity the customer would pay for, which transforms the product in a way that matters to them. |
| **Non-value-added (NVA)** | Activity that consumes resources but adds no customer value. Waste. |
| **Necessary NVA** | Activity that adds no direct value but is currently required (for example, regulatory inspection). Reduce it, do not simply remove it. |
| **Muda / Mura / Muri** | Waste / unevenness / overburden. All three reduce flow and stability. |
| **Takt time** | Available production time divided by customer demand. The pace of customer demand. |
| **Cycle time (CT)** | Time to complete one unit at a station. |
| **Lead time (LT)** | Total elapsed time from order (or start) to delivery of one unit, including waiting. |
| **Process (touch) time** | Time spent actually working on the product. |
| **WIP** | Work in process: units started but not finished. |
| **Kanban** | A signal (card, bin, electronic message) that authorizes production or movement. |
| **CONWIP** | Constant work in process: a limit on total WIP in a loop. |
| **Jidoka** | Built-in quality: stop on abnormality. |
| **Poka-yoke** | Error-proofing device or method. |
| **Andon** | A visual or audible system that signals status and calls for help. |
| **Heijunka** | Production leveling by volume and mix. |
| **SMED** | Reducing changeover time by converting internal setup to external setup and streamlining the rest. |
| **5S** | Sort, Set in order, Shine, Standardize, Sustain. |
| **Standard work** | The documented best-known method, sequence, and timing for a task. |
| **Kaizen** | Continuous, incremental improvement involving the people who do the work. |
| **Gemba** | The actual place where the work happens. |
| **Value stream map (VSM)** | A diagram of material and information flow from supplier to customer, with times and inventories. |

#### The Two Pillars

Lean is often described as two pillars, supported by stability and leveling:

| Pillar | Meaning | Typical Automation Role |
| --- | --- | --- |
| **Just-in-Time** | Make only what is needed, when needed, in the amount needed | Pull signals, takt pacing, sequencing, small-batch changeover |
| **Jidoka** | Build quality in, stop on abnormality | Detection, interlocks, automatic stop, andon, error-proofing |
| **Foundation** | Standardized work, stable processes, leveled production | Recipes, standard sequences, reliable equipment and data |

#### Lean Wastes and Their Automation Link

| Waste | Manufacturing Example | Automation Countermeasure |
| --- | --- | --- |
| **Transport** | Excess movement of material between areas | Layout and flow design, AGV/AMR routing driven by pull signals |
| **Inventory** | Buffers and queues growing between stations | WIP limits, buffer-level monitoring, kanban signals |
| **Motion** | Operator reaching, walking, searching | Ergonomic fixtures, point-of-use delivery, light guidance |
| **Waiting** | Machine starved, operator waiting for a machine, waiting for changeover | Balanced flow, starved/blocked detection, SMED, automatic material calls |
| **Overproduction** | Making more or earlier than needed | Takt pacing, pull release, order-count stop |
| **Over-processing** | Extra inspection or tighter tolerances than needed | Right-sized inspection, capability-based sampling |
| **Defects** | Scrap, rework | Poka-yoke, in-process inspection, jidoka stop |
| **Unused talent** | People used only as machine feeders | Operator involvement in improvement, data transparency |

---

### Lean and Automation: Principles of Fit

#### Automate After Stabilizing

A useful sequence for any improvement:

1. **Eliminate** the step if it adds no value.
2. **Simplify** what remains (fewer motions, fewer parts, fewer adjustments).
3. **Standardize** the method so results are repeatable.
4. **Mechanize or automate** the stable, standardized step, with as little complexity as the task requires.

Automating before the first three steps often produces an expensive machine that does the wrong thing quickly. The approach known as **low-cost automation** (sometimes called "karakuri" in its purely mechanical forms, or simple sensors and pneumatics in electromechanical forms) is often the best first step because it is cheap, understandable, and easy to change.

#### Automation Risks to Lean Flow

| Risk | Why It Hurts Lean | Mitigation |
| --- | --- | --- |
| **Large, fast, inflexible machines** | Encourage batching and overproduction to justify utilization | Right-size equipment, design for takt rather than maximum speed |
| **Complexity that only specialists understand** | Problems cannot be solved at the gemba | Clear diagnostics, simple modes, operator-level fault messages |
| **Hidden problems** | Buffers and auto-recovery mask defects and stops | Count and log automatic retries and recoveries as events |
| **Long changeovers** | Force big batches | SMED-friendly design, recipe-driven setup |
| **Chasing utilization** | Rewards overproduction | Measure against takt and customer demand, not machine utilization alone |
| **Hard-coded logic** | Slow to change when the process improves | Parameterized, recipe-driven, modular logic |

A machine that is highly utilized but producing more than the customer wants is not performing well in lean terms. Lean favors **flow and customer pull** over local efficiency.

---

### Jidoka: Built-In Quality

Jidoka separates machine work from human attention: the machine works alone when things are normal and stops itself when they are not, so one person can supervise several machines without defects being passed on.

#### Jidoka Sequence

```mermaid
flowchart TD
    A["Machine runs normal cycle"] --> B{"Abnormality detected?"}
    B -- "No" --> A
    B -- "Yes" --> C["Stop machine to safe state"]
    C --> D["Contain: hold or divert suspect product"]
    D --> E["Signal: andon light, message, call for help"]
    E --> F["Human responds, identifies cause"]
    F --> G["Correct condition, verify product"]
    G --> H["Record event and reason code"]
    H --> I["Restart per defined procedure"]
    I --> A
    H --> J["Review pattern: kaizen / root-cause analysis"]
```

The key design rules:

- **Stop on abnormality** rather than continue and hope. Where a stop is expensive, a "stop at the end of cycle" or "complete the part, then stop" behavior may fit better. This is a design decision based on risk.
- **Contain** the suspect product so it cannot flow downstream.
- **Make the abnormality visible** with a clear signal, cause, and location.
- **Record** the event with a reason code, so repeated problems become improvement topics.
- **Do not let the machine auto-clear and hide** recurring problems. Automatic retry is acceptable if the retry count is logged and the pattern is reviewed.

**Important safety note:** Jidoka stops are quality and productivity functions and are **not** safety functions. Personnel protection (emergency stops, guard interlocks, light curtains, safe torque off) must be implemented separately using safety-rated components and logic that follow the applicable machinery safety standards (for example, ISO 13849-1 and IEC 62061 for functional safety of machine controls, and IEC 60204-1 for electrical equipment of machines). Do not use standard (non-safety) PLC logic for personnel protection.

#### Abnormality Stop Logic Example

The following Structured Text (IEC 61131-3) is vendor-neutral. Enumeration syntax, timing functions, and retentive-memory declarations differ between platforms (CODESYS, TwinCAT, Siemens, Rockwell), so adapt and verify them for the target runtime.

```iecst
TYPE E_AbnormalityClass :
(
    None        := 0,
    Quality     := 1,   // product out of spec, missing component
    Equipment   := 2,   // jam, drive fault, sensor fault
    Material    := 3,   // missing or wrong material
    Process     := 4,   // parameter out of window
    Operator    := 5    // operator-called assistance
) UINT;
END_TYPE

FUNCTION_BLOCK FB_Jidoka
VAR_INPUT
    bQualityFault   : BOOL;
    bEquipmentFault : BOOL;
    bMaterialFault  : BOOL;
    bProcessFault   : BOOL;
    bOperatorCall   : BOOL;     // pull-cord or button
    bResetRequest   : BOOL;     // authorized, deliberate reset
    bCycleEndPulse  : BOOL;     // one-scan pulse at end of each cycle
    bStopAtCycleEnd : BOOL;     // policy: complete the current part first
END_VAR
VAR_OUTPUT
    bStopMachine    : BOOL;     // to machine sequence (not a safety function)
    bAndonRed       : BOOL;
    eClass          : E_AbnormalityClass;
    udiEventCount   : UDINT;    // total abnormalities since reset (retentive)
END_VAR
VAR
    bLatched        : BOOL;
    bPending        : BOOL;
    bAnyFault       : BOOL;
    eNew            : E_AbnormalityClass;
END_VAR

bAnyFault := bQualityFault OR bEquipmentFault OR bMaterialFault OR bProcessFault OR bOperatorCall;

// Classify by priority (equipment before quality before material, and so on)
IF      bEquipmentFault THEN eNew := E_AbnormalityClass.Equipment;
ELSIF   bQualityFault   THEN eNew := E_AbnormalityClass.Quality;
ELSIF   bProcessFault   THEN eNew := E_AbnormalityClass.Process;
ELSIF   bMaterialFault  THEN eNew := E_AbnormalityClass.Material;
ELSIF   bOperatorCall   THEN eNew := E_AbnormalityClass.Operator;
ELSE                         eNew := E_AbnormalityClass.None;
END_IF

// Latch the first abnormality (first-out) and request the stop
IF bAnyFault AND NOT bLatched AND NOT bPending THEN
    eClass        := eNew;
    udiEventCount := udiEventCount + 1;
    IF bStopAtCycleEnd THEN
        bPending := TRUE;           // wait for cycle end
    ELSE
        bLatched := TRUE;
    END_IF
END_IF

IF bPending AND bCycleEndPulse THEN
    bLatched := TRUE;
    bPending := FALSE;
END_IF

// Reset only when conditions are clear AND a deliberate reset is requested
IF bLatched AND bResetRequest AND NOT bAnyFault THEN
    bLatched := FALSE;
    eClass   := E_AbnormalityClass.None;
END_IF

bStopMachine := bLatched;
bAndonRed    := bLatched OR bPending;
```

Design points: the latch holds until the cause is cleared *and* a person acts, so the machine cannot silently restart; the first abnormality's class is preserved for the log; and the cycle-end option lets the machine finish a part when stopping mid-cycle would create scrap.

---

### Poka-Yoke: Error-Proofing

Poka-yoke aims to make the error impossible (**prevention**) or to detect it immediately at the source (**detection**), before a defect moves on. Control-type devices stop the process or block the next step, and warning-type devices alert the operator. Prevention and control types are generally stronger than warning types, because warnings rely on human attention.

| Technique | Mechanism | PLC / Sensor Example |
| --- | --- | --- |
| **Contact method** | Physical shape or dimension detection | Limit switch or proximity sensor confirms the part is present and the correct shape |
| **Fixed-value method** | Verify that a count of motions or components is complete | Count of fasteners tightened must equal the required number before release |
| **Motion-step method** | Verify that required steps occurred in sequence | Sequence interlock: step 3 cannot start until steps 1 and 2 are confirmed |
| **Presence / orientation check** | Detect missing, reversed, or wrong parts | Photoelectric or vision check before assembly |
| **Wrong-part prevention** | Only the right part can be selected or fitted | Barcode scan of component against the recipe's bill of materials, with a block on mismatch |
| **Parameter lock** | Restrict out-of-window settings | Recipe limits enforced in the PLC, with authorization for changes |
| **Tool and torque verification** | Confirm each fastener reaches its target | Tightening controller result and count must be OK before the part is released |

#### Sequence Interlock and Fixed-Value Example

```iecst
FUNCTION_BLOCK FB_FastenerCheck
VAR_INPUT
    bFastenerOk     : BOOL;    // one-scan pulse: one fastener tightened to spec
    bFastenerNok    : BOOL;    // one-scan pulse: fastener result not OK
    bPartPresent    : BOOL;
    uiRequiredCount : UINT;    // from recipe
    bReset          : BOOL;    // new part
END_VAR
VAR_OUTPUT
    bReleasePart    : BOOL;    // allow part to move to next station
    bBlockPart      : BOOL;    // hold: wrong count or NOK
    uiCount         : UINT;
END_VAR

IF bReset THEN
    uiCount := 0; bReleasePart := FALSE; bBlockPart := FALSE;
END_IF

IF bPartPresent THEN
    IF bFastenerOk THEN uiCount := uiCount + 1; END_IF
    IF bFastenerNok THEN bBlockPart := TRUE; END_IF

    // Release only when the exact required count is reached and nothing failed
    bReleasePart := (uiCount = uiRequiredCount) AND NOT bBlockPart;

    // An excess count (more than required) is also an abnormality
    IF uiCount > uiRequiredCount THEN bBlockPart := TRUE; END_IF
END_IF
```

The default state is **blocked**, and release requires positive proof. This is the same fail-safe principle used for any quality disposition: absence of evidence is not acceptance.

#### Bypass Control

Operators sometimes bypass a poka-yoke that interrupts production, which defeats its purpose. Mitigations include designing the device to avoid false rejects (the main reason for bypasses), requiring authorization to bypass, recording every bypass as an audited event with a time limit, and reviewing bypass frequency as an improvement signal. A frequently bypassed device is a design problem.

---

### Takt Time and Flow

$$\text{Takt time} = \frac{T_{available}}{D_{customer}}$$

where $T_{available}$ is the available production time in the period (planned production time, excluding breaks and planned stops) and $D_{customer}$ is the customer demand in the same period.

**Example:** 450 available minutes per shift and a demand of 900 units per shift give a takt time of $450 \times 60 / 900 = 30$ seconds per unit.

Takt time is the target pace. **Cycle time** at each station should be at or below takt, and the line is limited by its slowest station (the bottleneck or constraint).

#### Line Balance

$$\text{Balance efficiency} = \frac{\sum_{i=1}^{k} CT_i}{k \cdot CT_{max}}$$

where $CT_i$ is the cycle time of station $i$, $k$ is the number of stations, and $CT_{max}$ is the longest station cycle time. A value near 1 means the work is evenly distributed.

$$\text{Minimum stations} = \left\lceil \frac{\sum CT_i}{\text{Takt}} \right\rceil$$

#### Little's Law

For a stable system, Little's Law relates work in process, throughput, and lead time:

$$WIP = TH \times LT \quad\Longleftrightarrow\quad LT = \frac{WIP}{TH}$$

with $TH$ the average throughput rate. It shows why reducing WIP reduces lead time at a given throughput, and it is the basis of CONWIP loops.

#### Takt Pacing in the PLC

A PLC can pace release to takt and warn when a station falls behind, rather than letting the machine run at its maximum speed:

```iecst
FUNCTION_BLOCK FB_TaktPacer
VAR_INPUT
    udiTaktMs        : UDINT;     // takt time in ms, from MES or recipe
    bUnitComplete    : BOOL;      // one-scan pulse when a unit is completed
    bProducing       : BOOL;      // machine in producing state
    udiCycleMs       : UDINT;     // elapsed time since last call (ms)
    bOrderComplete   : BOOL;      // ordered quantity reached
END_VAR
VAR_OUTPUT
    bReleaseNext     : BOOL;      // permission to start the next unit
    bBehindTakt      : BOOL;      // station slower than takt
    udiTaktElapsedMs : UDINT;
END_VAR
VAR
    udiSinceRelease  : UDINT;
END_VAR

IF bProducing AND NOT bOrderComplete THEN
    udiSinceRelease := udiSinceRelease + udiCycleMs;
END_IF

// Release a new unit once per takt interval (prevents running ahead of demand)
bReleaseNext := FALSE;
IF bProducing AND NOT bOrderComplete AND (udiSinceRelease >= udiTaktMs) THEN
    bReleaseNext    := TRUE;
    udiSinceRelease := udiSinceRelease - udiTaktMs;   // carry the remainder to avoid drift
END_IF

// Flag when a unit has not completed within one takt after release
bBehindTakt := (udiSinceRelease > udiTaktMs) AND NOT bUnitComplete;
udiTaktElapsedMs := udiSinceRelease;
```

Whether pacing to takt is appropriate depends on the process. For a bottleneck station, running at maximum speed is the goal, and pacing applies to non-bottleneck stations feeding it. Also pace only when downstream demand is real, otherwise the pacing merely produces inventory more evenly.

---

### Pull Systems and Kanban

In a **pull system**, a downstream consumption signal authorizes upstream production or movement, and nothing is produced without a signal. This limits WIP by construction.

#### Kanban Loop Sizing

A common starting formula for the number of kanban cards (or containers) in a loop:

$$N = \left\lceil \frac{D \cdot (L + S)}{C} \right\rceil$$

where $D$ is the demand rate (units per unit time), $L$ is the replenishment lead time, $S$ is a safety allowance (often expressed as a time or a factor of $D \cdot L$), and $C$ is the container (card) quantity. The safety factor is a policy choice and should be reduced over time as variation is removed. [Inference: practitioners often start conservatively and reduce the card count step by step, watching for starvation, since there is no universal safety value.]

**Example:** $D = 120$ units/h, $L = 0.5$ h, $S = 0.1$ h, $C = 20$ units per container gives $N = \lceil 120 \times 0.6 / 20 \rceil = \lceil 3.6 \rceil = 4$ containers.

#### Pull-Signal Logic

```iecst
FUNCTION_BLOCK FB_KanbanBuffer
VAR_INPUT
    bContainerConsumed : BOOL;   // one-scan pulse: downstream took a full container
    bContainerFilled   : BOOL;   // one-scan pulse: upstream delivered a full container
    uiMaxContainers    : UINT;   // loop limit N, from MES or recipe
END_VAR
VAR_OUTPUT
    uiFullContainers   : UINT;
    bProduceSignal     : BOOL;   // authorize upstream to produce one container
    bBufferFull        : BOOL;   // upstream must stop (do not overproduce)
    bBufferEmpty       : BOOL;   // downstream at risk of starvation
END_VAR

IF bContainerConsumed AND (uiFullContainers > 0) THEN
    uiFullContainers := uiFullContainers - 1;
END_IF
IF bContainerFilled AND (uiFullContainers < uiMaxContainers) THEN
    uiFullContainers := uiFullContainers + 1;
END_IF

bBufferFull    := (uiFullContainers >= uiMaxContainers);
bBufferEmpty   := (uiFullContainers = 0);
bProduceSignal := NOT bBufferFull;   // produce only while below the loop limit
```

The loop limit is the lean element: when the buffer is full the upstream station stops, which makes overproduction impossible and exposes the imbalance instead of hiding it in inventory. A buffer that is empty often is a signal to investigate the upstream process, not to add cards without analysis.

#### Electronic Kanban and Automatic Material Calls

Sensors (bin-level, weight, photoelectric) or scanned codes generate the pull signal, and the PLC publishes it to the MES or to a material-handling system (AGV/AMR, milk-run planner). The signal should carry the part number, quantity, destination, and timestamp, and use an acknowledgment so a call is neither lost nor duplicated.

---

### Heijunka and Mixed-Model Sequencing

Heijunka levels production by volume and mix so that the line produces a repeating, balanced pattern instead of large batches of one variant.

**Example:** demand of 40 units of A, 40 of B, and 20 of C over a shift could be sequenced in repeating groups of A-B-A-B-C instead of 40 consecutive A units. This reduces inventory of each variant and smooths demand on upstream processes.

For the PLC, this requires:

- **Fast changeover** between variants, because leveled production changes the variant often.
- **Recipe-driven setup** so each unit's variant triggers the correct parameters without manual adjustment.
- **Sequence data** (the order of variants) delivered by the MES and tracked per unit through the line, often in a part-tracking shift register.
- **Verification** that the part entering each station matches the sequence (a barcode or RFID check), to prevent a wrong-variant error.

---

### SMED and Changeover

SMED separates changeover activities into:

- **Internal setup:** must be done while the machine is stopped.
- **External setup:** can be done while the machine is running (staging tools, preparing materials, pre-heating).

The improvement steps are: observe and measure the current changeover, separate internal from external activities, convert internal to external wherever possible, streamline the remaining internal activities (quick-release clamps, standard positions, fewer adjustments), and standardize the new method.

Changeover time is measured from the **last good unit of the old product to the first good unit of the new product at full rate**, so the ramp-up and adjustment period counts. [Inference: some plants end the changeover at the first unit produced instead, which understates the true loss. Define the endpoint explicitly.]

#### Automation Supports for Changeover

| Support | How It Reduces Changeover |
| --- | --- |
| **Recipe download** | Parameters, speeds, and setpoints loaded automatically instead of keyed by hand |
| **Automated adjustment** | Servo-driven guides, positioners, and format parts with stored positions |
| **Tool and format identification** | RFID or barcode on format parts confirms that the correct tooling is fitted |
| **Setup verification** | Sensors confirm position and presence before release, preventing first-piece scrap |
| **Guided changeover** | HMI displays the standard steps and logs the time for each |
| **Changeover state tracking** | The PLC records a Changeover state and step times for analysis |

#### Changeover Step Timer

```iecst
FUNCTION_BLOCK FB_ChangeoverTimer
VAR_INPUT
    bChangeoverActive : BOOL;
    uiStep            : UINT;     // current step number, 1..20, set by sequence or operator
    udiCycleMs        : UDINT;    // elapsed time since last call (ms)
    bReset            : BOOL;
END_VAR
VAR_OUTPUT
    audiStepMs        : ARRAY[1..20] OF UDINT;   // time spent per step
    udiTotalMs        : UDINT;
END_VAR
VAR
    i : UINT;
END_VAR

IF bReset THEN
    FOR i := 1 TO 20 DO audiStepMs[i] := 0; END_FOR
    udiTotalMs := 0;
END_IF

IF bChangeoverActive AND (uiStep >= 1) AND (uiStep <= 20) THEN
    audiStepMs[uiStep] := audiStepMs[uiStep] + udiCycleMs;
    udiTotalMs         := udiTotalMs + udiCycleMs;
END_IF
```

The recorded step times show which steps dominate, which is where kaizen effort belongs.

---

### Andon and Visual Management

Andon makes the state of the process visible so abnormalities trigger a fast response and escalation.

| Element | Description |
| --- | --- |
| **Status light stack** | Color-coded tower light at each machine or station (see site standard) |
| **Andon board** | Display showing line and station status, counts versus plan, and active calls |
| **Call and escalate** | A pull-cord or button raises a call. If unanswered within a set time, it escalates to the next level |
| **Response tracking** | The system records call time, response time, and resolution time |
| **Visual indicators** | Count versus takt, buffer levels, next-required action |

#### Escalation Logic

```iecst
FUNCTION_BLOCK FB_AndonEscalation
VAR_INPUT
    bCallActive      : BOOL;
    bAcknowledged    : BOOL;
    udiCycleMs       : UDINT;
    udiLevel1Ms      : UDINT := 120000;   // team leader (2 min)
    udiLevel2Ms      : UDINT := 600000;   // supervisor (10 min)
    udiLevel3Ms      : UDINT := 1800000;  // manager (30 min)
END_VAR
VAR_OUTPUT
    uiLevel          : UINT;     // 0 = none, 1..3 = escalation level
    udiElapsedMs     : UDINT;
END_VAR

IF NOT bCallActive THEN
    udiElapsedMs := 0;
    uiLevel      := 0;
ELSIF NOT bAcknowledged THEN
    udiElapsedMs := udiElapsedMs + udiCycleMs;
    IF      udiElapsedMs >= udiLevel3Ms THEN uiLevel := 3;
    ELSIF   udiElapsedMs >= udiLevel2Ms THEN uiLevel := 2;
    ELSIF   udiElapsedMs >= udiLevel1Ms THEN uiLevel := 1;
    END_IF
END_IF
```

The time thresholds shown are placeholders. Site policy decides them. Following ISA-18.2 alarm management practice, each call should be actionable, and the number of calls should be monitored so that frequent, low-value calls are redesigned rather than accepted.

Typical **5S** elements also have automation hooks: shadow boards and tool-presence sensors (Set in order), standard-position markers verified by sensors (Standardize), and cleaning or inspection schedules driven by runtime counters (Sustain).

---

### Standard Work and Data

Standard work defines the sequence, timing, and in-process stock for a task. Automation supports it through:

- **Guided work instructions** on the HMI, with step confirmation by sensor, scan, or operator input.
- **Standard cycle time** stored in the recipe (the ideal cycle time used for OEE performance calculations).
- **Deviation capture:** actual step times versus standard, recorded for analysis.
- **Version control:** the instruction version and recipe version are recorded with each unit's data, so improvements can be traced.

Standard work is a **baseline for improvement**, not a ceiling. When the team improves the method, the standard is updated and the data version changes.

---

### Lean Metrics and Measurement

| Metric | Formula / Definition | Lean Meaning |
| --- | --- | --- |
| **OEE** | $A \times P \times Q$ | Equipment loss visibility. Use with care, since high OEE can coexist with overproduction. |
| **Takt adherence** | Units produced versus takt-expected units | Pace versus customer demand |
| **Lead time** | Order to delivery, or start to finish | Responsiveness |
| **Process cycle efficiency** | $PCE = \dfrac{T_{value-added}}{T_{lead}}$ | Share of lead time that adds value |
| **WIP** | Units in process | Flow and inventory waste |
| **First-pass yield** | $FPY = \dfrac{N_{pass\ first\ time}}{N_{started}}$ | Built-in quality |
| **Changeover time** | Last good unit to first good full-rate unit | Flexibility |
| **On-time delivery** | $\dfrac{N_{on\ time}}{N_{shipped}}$ | Customer service |
| **Schedule attainment** | $\dfrac{N_{produced}}{N_{scheduled}}$ | Plan adherence |
| **Andon response time** | Call to arrival | Support effectiveness |
| **Inventory turns** | $\dfrac{\text{Cost of goods sold}}{\text{Average inventory}}$ | Inventory efficiency |

**Process cycle efficiency example:** a unit spends 12 minutes of value-added processing within a total lead time of 8 hours (480 minutes), so $PCE = 12/480 = 0.025$, or 2.5%. It is common for PCE to be a small number before improvement. A low value points to waiting and queuing as the main opportunity, rather than to machine speed.

#### OEE and Lean Together

OEE measures the loss of **scheduled** time. It does not tell whether the scheduled time was needed. A line scheduled to run beyond demand can post a high OEE while building unwanted inventory. Pair OEE with **takt adherence, WIP, and lead time** so that improving a local number does not worsen flow. In lean terms, **the constraint's OEE** matters most, and non-constraint utilization matters less.

---

### Value Stream Mapping and Data

A value stream map documents material and information flow with times and inventories. Automation data improves the map:

| VSM Data | PLC / MES Source |
| --- | --- |
| **Cycle time per process** | Cycle-complete events |
| **Changeover time** | Changeover state intervals |
| **Uptime / availability** | State time accumulators |
| **Inventory between processes** | Buffer counters, kanban containers |
| **Scrap / rework** | Reject counters, quality records |
| **Wait time** | Starved and blocked states, queue timestamps |

Timelines of **value-added time versus waiting time** often show that most of the lead time is queuing, which guides improvement toward flow and WIP limits more than machine speed.

#### Worked Example

**Scenario:** A three-station assembly line serves a demand of 960 units in a 480-minute shift with 30 minutes of breaks (available time 450 minutes = 27,000 s). Station cycle times: Station 1 = 24 s, Station 2 = 28 s, Station 3 = 22 s. A buffer exists between stations, and the plant asks whether the line meets demand.

1. Takt time: $27000 / 960 = 28.125$ s per unit.
2. Bottleneck: Station 2 with $CT_{max} = 28$ s. Since $28 < 28.125$, the line can just meet takt, with 0.125 s of margin per unit (about 0.4%), which is too small to absorb any stop.
3. Sum of cycle times: $24 + 28 + 22 = 74$ s.
4. Minimum stations: $\lceil 74 / 28.125 \rceil = \lceil 2.63 \rceil = 3$.
5. Balance efficiency: $\dfrac{74}{3 \times 28} = \dfrac{74}{84} \approx 0.881$.
6. Capacity at the bottleneck with no stops: $27000 / 28 \approx 964$ units, versus demand of 960 units. Any downtime at Station 2 (which has no spare capacity) loses demand-meeting output directly.
7. Station 3 idle fraction per cycle: $(28 - 22)/28 \approx 21.4\%$, and Station 1: $(28 - 24)/28 \approx 14.3\%$. This waiting is structural, since both stations are paced by the bottleneck.

**Conclusion of the example:** the line is balanced adequately on paper, but the bottleneck has almost no margin. Improvement should target Station 2 first (shorten its cycle, protect it from starvation with a small buffer, eliminate its stops), not speed up Stations 1 and 3, which would only add inventory.

**Process cycle efficiency view:** if one unit's total lead time through the line, including buffer waiting, is 600 s and value-added time is 74 s, then $PCE = 74/600 \approx 12.3\%$.

**Output** (summary)

| Quantity | Value |
| --- | --- |
| Takt time | 28.125 s |
| Bottleneck | Station 2, 28 s |
| Bottleneck capacity | about 964 units/shift |
| Balance efficiency | 88.1% |
| Process cycle efficiency | about 12.3% |

---

### Lean Automation Architecture

```mermaid
flowchart TD
    A["Customer demand"] --> B["MES / planning: takt, leveled sequence, pull rules"]
    B --> C["Line / cell controller"]
    C --> D["Station PLCs: recipes, takt pacing, kanban signals"]
    D --> E["Poka-yoke sensors and jidoka stops"]
    D --> F["Andon lights and boards"]
    D --> G["State, count, cycle-time events"]
    G --> H["Edge / historian"]
    H --> I["KPI engine: OEE, takt adherence, WIP, lead time"]
    I --> J["Team boards and gemba dashboards"]
    J --> K["Kaizen: problem solving and standard-work updates"]
    K --> B
    K --> D
```

The architecture is a **closed loop**: the data collected by PLCs feeds team-level dashboards, the teams run kaizen, and the resulting changes return as updated standards, recipes, and logic.

---

### Digital Lean and Emerging Practices

- **Digital andon and mobile alerts:** event routing to the right person by skill, location, and availability, with response tracking.
- **Electronic work instructions and digital standard work:** steps sensed or confirmed, with automatic data capture.
- **Real-time VSM and process mining:** event data from PLCs and the MES used to reconstruct the actual flow and waiting time automatically. [Inference: benefits depend on data completeness and timestamp accuracy.]
- **AGV/AMR milk-run and kanban-driven delivery:** pull signals call mobile robots for replenishment.
- **Collaborative robots:** flexible, small-footprint automation suited to low-volume, high-mix work, with a safety assessment of the complete application required (see ISO 10218 and ISO/TS 15066 for robot and collaborative robot safety).
- **Predictive maintenance:** supports Total Productive Maintenance (TPM) by moving from reactive to condition-based maintenance. Condition data helps but does not replace operator-led routine care, which is the core of autonomous maintenance.
- **Simulation and digital twins:** test line balance, buffer sizes, and kanban loops before changing the physical line. Model accuracy depends on the quality of the input data.

Technology should serve the lean principles, and each digital tool should be judged by whether it reduces a defined waste or improves a flow metric.

---

### Human Factors

- **Respect for people:** automation should remove dull, dirty, or dangerous tasks and support operators, and operators should be involved in specifying and improving it.
- **Make problems visible and easy to report:** a clear call mechanism and a culture that rewards raising problems rather than hiding them.
- **Operator-level diagnostics:** fault messages written in plain language with the likely cause and next step, not just a code.
- **Training and ownership:** operators should understand the machine well enough to run, clean, inspect, and perform routine adjustments (autonomous maintenance).
- **Avoid deskilling:** over-automation can remove the process knowledge needed for improvement and troubleshooting.
- **Ergonomics:** load, reach, posture, and repetition for the tasks left to people, since motion waste and ergonomic risk often coincide.

---

### Design Best Practices

- Define the **value stream and takt** first, and size automation to takt and flexibility needs rather than to maximum speed.
- **Stabilize, standardize, then automate.** Use low-cost solutions first where they meet the need.
- Design **jidoka and poka-yoke** into the machine at specification time: detect, stop, contain, signal, and record.
- Keep **safety functions separate** from lean quality stops, using safety-rated components and logic.
- Make **recipes and parameters data**, so changeovers and improvements do not need program changes.
- Use **WIP limits and pull signals** implemented as data (loop sizes, container counts) that the MES can adjust.
- **Count and log** automatic retries, recoveries, and bypasses, so automation does not hide problems.
- Provide **clear, local, real-time visual management**, and tie the displays to a response process with owners and escalation.
- Measure **flow and customer service** (takt adherence, lead time, WIP, on-time delivery) alongside equipment metrics.
- Version standards, recipes, targets, and reason codes so improvements and their effects are traceable.
- Involve operators in design reviews, and test displays and signals at the gemba.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Automating an unstable or wasteful process | Waste locked in at higher cost | Eliminate, simplify, standardize first |
| Maximizing machine utilization | Overproduction and inventory | Pace to takt and pull, measure flow metrics |
| Hidden auto-recovery | Recurring problems never surface | Log retries and recoveries as events |
| Poka-yoke that causes false rejects | Operators bypass it | Design for reliability, authorize and audit bypasses |
| Treating jidoka stops as safety functions | Inadequate personnel protection | Separate safety-rated functions per applicable standards |
| Kanban loops sized once and never reviewed | Excess WIP or starvation | Periodic review, adjust with data |
| Pacing the bottleneck to takt | Lost throughput | Run the constraint at maximum, pace feeders |
| Long, manual changeovers hard-coded in logic | Forces large batches | SMED analysis, recipe-driven setup, step timing |
| Dashboards that report but trigger no action | Data without improvement | Link each display to an owner and response process |
| Optimizing one station in isolation | No system gain, more WIP | Improve the constraint and look at end-to-end flow |
| Reason codes missing or free-text | Un-analyzable losses | Controlled reason list tied to the state model |
| OEE used as the only target | Gaming, overproduction | Balanced metrics with takt, WIP, lead time |
| Excess operator alerts | Alarm fatigue | Actionable calls, deadbands, regular review |
| Removing people from problem solving | Loss of process knowledge | Operator involvement and autonomous maintenance |

### Testing and Validation

1. **Jidoka test:** inject each abnormality class and confirm the stop, containment, signal, latch, and the requirement for a deliberate reset.
2. **Poka-yoke challenge:** present known-bad conditions (missing part, wrong part, wrong count, wrong sequence) and confirm that each is blocked. Use master "bad" samples where applicable.
3. **Default-state test:** confirm that loss of a sensor signal or communication leads to a blocked or non-accept outcome, not an automatic pass.
4. **Bypass test:** confirm that bypass requires authorization, is time-limited, and is logged.
5. **Takt pacing test:** run at several takt values and confirm release timing, remainder carry, and the behind-takt flag.
6. **Kanban test:** consume and fill containers beyond the limits and confirm that the buffer full and empty signals and counts stay valid, including after a restart (retentive counters).
7. **Changeover test:** time a full changeover, confirm step timing and recipe download, and verify first-piece conformity.
8. **Sequence test:** run a mixed-model sequence and confirm that each unit receives the correct recipe and that a mismatch is caught.
9. **Andon test:** raise calls, confirm display, acknowledgment, escalation timing, and response-time logging.
10. **Data reconciliation:** confirm that state times sum to elapsed time and that good plus reject counts equal the total.
11. **Gemba usability test:** have operators identify status and next action within seconds under real shop-floor conditions.
12. **Safety verification:** verify the safety functions separately according to the applicable standards and the risk assessment, independent of lean quality logic.

A useful flow check is Little's Law:

$$WIP = TH \times LT$$

Measured WIP, throughput, and lead time should be consistent with it over a stable period. A large mismatch suggests missing data, counting errors, or a system not in steady state.

### Behavior Variability

Behavior varies by platform and vendor, including timer and clock functions, retentive-memory capacity and endurance, scan-cycle jitter, HMI and andon product features, and OPC UA or MQTT stack capabilities. Lean practices and terminology also vary by organization and industry, and recommended parameters (kanban safety factors, escalation times, thresholds) depend on the process and plant policy. Safety requirements depend on the machine, region, and risk assessment. Validate each pattern on the target hardware, software, and plant procedures before production use.

**Conclusion**

Lean manufacturing and automation work best together when automation serves lean principles: **stabilize and standardize first**, then use PLC-level mechanisms (jidoka stops, poka-yoke, takt pacing, kanban limits, andon signaling, recipe-driven changeover) to make good flow and built-in quality the default. Keep safety functions separate and properly rated, measure flow and customer service alongside equipment performance, and make problems visible with trusted, time-stamped data. Use that data in a closed improvement loop run by the people who do the work, so each improvement updates the standard and the automation rather than only the dashboard.

**Related Topics**

- Value stream mapping with PLC and MES data
- SMED methodology and recipe management
- Total Productive Maintenance (TPM) and autonomous maintenance
- Kanban, CONWIP, and pull system design
- Heijunka and mixed-model sequencing
- OEE, the Six Big Losses, and balanced lean metrics
- Downtime and event classification and reason-code design
- Andon systems and escalation workflows
- Poka-yoke design patterns and mistake-proofing catalogs
- Line balancing and constraint (bottleneck) analysis, Theory of Constraints
- Functional safety for machinery (ISO 13849-1, IEC 62061) and collaborative robot safety (ISO 10218, ISO/TS 15066)
- AGV/AMR integration for kanban-driven material delivery
- Digital twins and discrete-event simulation for line design
- Process mining on manufacturing event data
- Six Sigma and DMAIC combined with lean (Lean Six Sigma)