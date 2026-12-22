## Cause and Effect Matrices

A **Cause and Effect (C&E) matrix** is a tabular engineering document that maps **initiating conditions (causes)** to the **resulting actions (effects)** a control or safety system must perform. Causes are listed along one axis (typically rows) and effects along the other (typically columns), and a marker at an intersection states that a given cause drives a given effect. The matrix gives a compact, reviewable representation of trip, shutdown, interlock, alarm, and permissive logic that would take many pages of prose to describe and that is difficult to check for completeness in narrative form.

### Purpose and Role in the Project Lifecycle

C&E matrices are used throughout the lifecycle:

| Phase | Use of the C&E matrix |
| --- | --- |
| **Hazard and risk analysis (HAZOP, LOPA)** | Identifies hazardous deviations (causes) and the protective actions (effects) required to reach a safe state |
| **Safety requirements specification** | Defines each safety instrumented function (SIF) as cause(s), logic, and effect(s) |
| **Functional design** | Summarizes shutdown and interlock logic in the Functional Design Specification |
| **Programming** | Serves as the logic source for the PLC or safety controller program |
| **Review and verification** | Allows completeness checks in both directions (every cause has an effect; every effect has a cause) |
| **FAT / SAT** | Provides the basis for test cases: each marked intersection becomes at least one test |
| **Operation and maintenance** | Gives operators and technicians a quick reference for "why did this shut down?" |
| **Management of change** | Provides a controlled baseline against which proposed logic changes are assessed |

```mermaid
flowchart LR
    HAZ["HAZOP / Risk Assessment"] --> CE["Cause and Effect Matrix"]
    PID["P&IDs and Instrument Index"] --> CE
    FDS["Functional Design Specification / Control Narratives"] --> CE
    CE --> SRS["Safety Requirements Specification (SIF definitions)"]
    CE --> PLC["PLC / Safety Controller Logic"]
    CE --> HMI["HMI Alarm and Trip Displays"]
    CE --> TEST["FAT / SAT Test Procedures"]
    TEST --> ASB["As-Built C&E Matrix"]
```

**Key Points**

- A C&E matrix describes **what** happens when a condition occurs, not **how** it is coded.
- It excels at **many-to-many** relationships, where several causes act on several effects.
- It is less suited to **time-ordered sequences** and **complex conditional logic** (these belong in narratives, state diagrams, or SFC).
- Its value comes from being **reviewable at a glance**, **testable line by line**, and **traceable** to hazards, I/O, and code.

### Terminology

| Term | Meaning |
| --- | --- |
| **Cause** | An initiating event or condition: a process variable crossing a limit, a switch changing state, a device fault, or an operator action |
| **Effect** | A resulting action: a valve closing, a motor stopping, an alarm being raised, a sequence being aborted |
| **Intersection (cell)** | The point where a cause row meets an effect column; its content defines the relationship |
| **Voting** | Logic combining several redundant causes (for example, 2oo3: two out of three sensors must agree) |
| **Trip / shutdown** | Protective action that moves equipment or the process to a safe state |
| **Safety Instrumented Function (SIF)** | A safety function implemented by a safety instrumented system with a specified integrity level (IEC 61511) |
| **Safe state** | The condition of the process or equipment that is considered safe for the identified hazard |
| **Latching** | The effect remains active after the cause clears until a deliberate reset |
| **Bypass / override** | Controlled, usually logged disabling of a cause or effect for maintenance or testing |
| **Spurious trip** | A trip with no real hazardous condition (for example, due to instrument failure) |
| **Demand** | An occurrence of the hazardous condition requiring the safety function to act |
| **Shutdown level** | Hierarchical severity grouping of shutdowns (for example, process shutdown versus plant emergency shutdown) |

### Standards and Reference Frameworks

Which apply depends on industry, jurisdiction, and contract.

- **IEC 61511 / ISA-84**: Functional safety for process industry SIS. C&E matrices are widely used to document SIF logic within the Safety Requirements Specification.
- **IEC 61508**: Generic functional safety framework.
- **ISO 13849-1 / IEC 62061**: Safety-related control functions for machinery.
- **ISA-5.1**: Tag identification used for causes and effects.
- **ISA-18.2 / IEC 62682**: Alarm management, relevant where effects include alarms.
- **ISA-88 / PackML**: State models, relevant where effects drive state transitions such as Hold or Abort.
- **API RP 14C**: Safety analysis for offshore production platforms, which popularized the Safety Analysis Function Evaluation (SAFE) chart, a close relative of the C&E matrix.
- **IEC 60848 (GRAFCET)** and **IEC 61131-3**: Related to expressing sequential logic that a C&E matrix cannot capture.

[Inference] Many organizations also maintain internal C&E templates and symbology standards, so project-specific conventions may differ from the generic notation shown here.

### Anatomy of a C&E Matrix

A matrix is organized into regions.

```text
|  EFFECTS (outputs / actions)                          |
|  Final elements, alarms, sequence actions             |
 ---------------------+-------------------------------------------------------+
 CAUSES               |  E1      E2      E3      E4      E5      E6           |
 (inputs / conditions)|                                                       |
 ---------------------+-------------------------------------------------------+
 C1  ...              |  X       X                       A                    |
 C2  ...              |          X       X                                    |
 C3  ...              |                          X       X       A            |
```

| Region | Content |
| --- | --- |
| **Header block** | Project, unit, drawing/document number, revision, SIF or system reference |
| **Cause columns (left)** | Cause ID, tag, description, trip setpoint and units, voting, delay, bypass availability |
| **Effect columns (top)** | Effect ID, tag, description, final element, required action, safe state |
| **Matrix body** | Markers defining each cause-to-effect relationship |
| **Notes and legend** | Symbol definitions, voting rules, reset conditions, footnotes |
| **Revision block** | Change history and approvals |

### Cause Definitions

Each cause row should carry enough information to be implemented and tested without consulting another document.

| Field | Description | Example |
| --- | --- | --- |
| **Cause ID** | Unique reference | `C-03` |
| **Tag(s)** | Instrument tag(s) | `LSHH-201` |
| **Description** | Condition in plain language | `T-201 level high-high` |
| **Trip setpoint** | Value, direction, and units | `LT-201 >= 95 %` |
| **Voting / architecture** | Number of sensors and how they combine | `1oo1` or `2oo3` |
| **Delay** | On-delay or confirmation time | `2 s` |
| **Bad-quality action** | Response if the instrument signal is faulty | `Treat as tripped` |
| **Bypass** | Whether and how it can be bypassed | `Maintenance bypass, key-switch, logged` |
| **Safety classification** | SIF reference and required integrity level, if applicable | `SIF-03, per SRS` |

Integrity levels (SIL or PL) must come from the risk assessment or Safety Requirements Specification, not from the person writing the matrix.

### Effect Definitions

| Field | Description | Example |
| --- | --- | --- |
| **Effect ID** | Unique reference | `E-02` |
| **Tag(s)** | Final element or logic function tag | `XV-201` |
| **Description** | Action in plain language | `Inlet valve close` |
| **Safe / shutdown state** | Required position or state | `Closed (fail-closed, de-energize to close)` |
| **Response time** | Maximum time to reach the safe state | `<= 5 s` |
| **Reset type** | Manual, automatic, or conditional | `Manual after cause cleared` |
| **Hierarchy** | Shutdown level or priority | `Unit shutdown` |

### Matrix Symbols and Notation

Symbols vary between organizations, so the legend must always accompany the matrix. A commonly used set:

| Symbol | Meaning |
| --- | --- |
| **X** | Cause initiates the effect (trip or action) |
| **A** | Cause raises an alarm only (no process action) |
| **I** | Cause causes an interlock (blocks start / prevents operation) |
| **P** | Cause is a permissive required for the effect (start condition) |
| **S** | Cause starts or energizes the effect |
| **D** | Delayed action (delay time stated in a note or column) |
| **L** | Latching action requiring manual reset |
| **N** | Non-latching action; resets automatically when cause clears |
| **1, 2, 3...** | Footnote reference for special conditions |
| **(blank)** | No relationship |

**Combining symbols.** A cell may combine markers (for example, `XL` for "trip, latched"). Keep the symbol set small so the matrix remains readable.

**Voting notation** (in the cause columns):

| Notation | Meaning |
| --- | --- |
| **1oo1** | One out of one: the single sensor triggers the effect |
| **1oo2** | One out of two: either sensor triggers (higher safety, more spurious trips) |
| **2oo2** | Two out of two: both must agree (fewer spurious trips, lower safety availability) |
| **2oo3** | Two out of three: majority vote (balances safety and availability) |

### Worked Example: Mixing Tank T-201 Shutdown Matrix

The following is illustrative and not a complete or site-specific design. Setpoints are example values only.

**System:** Tank T-201 receives water (XV-201) and additive (P-202), mixes with agitator M-203, and transfers with P-204 through XV-205.

**Effects (columns):**

| ID | Tag | Effect |
| --- | --- | --- |
| E1 | XV-201 | Close inlet valve |
| E2 | P-202 | Stop additive pump |
| E3 | M-203 | Stop agitator |
| E4 | P-204 | Stop transfer pump |
| E5 | XV-205 | Close discharge valve |
| E6 | ALM | Annunciate alarm |
| E7 | SEQ | Abort running sequence |

**Matrix:**

| ID | Cause | Setpoint / Condition | Delay | E1 XV-201 | E2 P-202 | E3 M-203 | E4 P-204 | E5 XV-205 | E6 Alarm | E7 Abort |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| C1 | LSHH-201 tank level high-high | Switch opens (NC) | 2 s | X L | X L |  |  |  | A | X |
| C2 | LT-201 level high | >= 90 % | 5 s | X N |  |  |  |  | A |  |
| C3 | LT-201 level low | <= 20 % | 5 s |  |  | X N |  |  | A |  |
| C4 | LSLL-201 tank level low-low | Switch opens (NC) | 15 s |  |  | X N | X N |  | A |  |
| C5 | M-203 overload tripped | Contact opens (NC) | 0 s |  |  | X L |  |  | A | X |
| C6 | P-204 overload tripped | Contact opens (NC) | 0 s |  |  |  | X L |  | A | X |
| C7 | XV-205 fail to open | No open feedback in 10 s | 0 s |  |  |  | X L |  | A | X |
| C8 | LT-201 bad quality | Out of range or open wire | 0 s | X N | X N |  |  |  | A | X |
| C9 | Operator abort | HMI command | 0 s | X | X | X | X | X | Event | X |
| C10 | Emergency stop (hardwired) | E-stop circuit open | 0 s | X L | X L | X L | X L | X L | A | X |

**Legend:** X = initiates action; A = alarm; L = latching, manual reset required; N = non-latching, resets automatically when the cause clears (with deadband).

**Notes:**

1. C1 and C2 act on the inlet valve; C1 is latched and requires operator reset after the level drops below the high level.
2. C3 and C4 are dry-run protections for M-203 and P-204. Reset deadband: level must recover 5 % above setpoint.
3. C8 forces a safe action on loss of level measurement, since the high and low level logic cannot be trusted.
4. C10 is implemented in hardwired safety circuitry; the PLC only monitors and reports it (see the safety function notes).
5. Delays prevent nuisance trips from sloshing or noise.

### Reading and Using the Matrix

A reviewer reads the matrix in two directions.

**Row-wise (cause to effects):** "When this happens, what does the system do?" Example: C1 closes XV-201, stops P-202, raises an alarm, and aborts the sequence, all latched.

**Column-wise (effect from causes):** "What can make this device stop or close?" Example: P-204 stops for C4, C6, C7, C9, and C10. This direction is critical for troubleshooting and for confirming that no effect is missing a protective cause.

```mermaid
flowchart LR
    C1["C1: LSHH-201 high-high"] --> E1["E1: Close XV-201"]
    C1 --> E2["E2: Stop P-202"]
    C1 --> E6["E6: Alarm"]
    C1 --> E7["E7: Abort sequence"]
    C4["C4: LSLL-201 low-low"] --> E3["E3: Stop M-203"]
    C4 --> E4["E4: Stop P-204"]
    C6["C6: P-204 overload"] --> E4
    C7["C7: XV-205 fail to open"] --> E4
    C10["C10: Emergency stop"] --> E1
    C10 --> E4
    C10 --> E5["E5: Close XV-205"]
```

(svg_diagram) The structure of the matrix, with the row and column reading directions, can also be shown graphically.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Cause and Effect Matrix Structure (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Cause and Effect Matrix Structure (svg_diagram)</text>


<text x="470" y="56" text-anchor="middle" font-weight="bold" fill="`#111111`">EFFECTS (final elements, alarms, actions)</text>

<rect x="240" y="66" width="80" height="40" fill="`#e8f0fe`" stroke="`#1a3d7c`" />

<rect x="320" y="66" width="80" height="40" fill="`#e8f0fe`" stroke="`#1a3d7c`" />

<rect x="400" y="66" width="80" height="40" fill="`#e8f0fe`" stroke="`#1a3d7c`" />

<rect x="480" y="66" width="80" height="40" fill="`#e8f0fe`" stroke="`#1a3d7c`" />

<rect x="560" y="66" width="80" height="40" fill="`#e8f0fe`" stroke="`#1a3d7c`" />

<text x="280" y="91" text-anchor="middle" fill="`#111111`">E1</text>

<text x="360" y="91" text-anchor="middle" fill="`#111111`">E2</text>

<text x="440" y="91" text-anchor="middle" fill="`#111111`">E3</text>

<text x="520" y="91" text-anchor="middle" fill="`#111111`">E4</text>

<text x="600" y="91" text-anchor="middle" fill="`#111111`">Alarm</text>



<text x="120" y="130" text-anchor="middle" font-weight="bold" fill="`#111111`">CAUSES</text>


<rect x="20" y="140" width="220" height="44" fill="#fff8e1" stroke="#8a6d00" />
<rect x="20" y="184" width="220" height="44" fill="#fff8e1" stroke="#8a6d00" />
<rect x="20" y="228" width="220" height="44" fill="#fff8e1" stroke="#8a6d00" />
<rect x="20" y="272" width="220" height="44" fill="#fff8e1" stroke="#8a6d00" />
<text x="130" y="167" text-anchor="middle" fill="#111111">C1 High-high level</text>
<text x="130" y="211" text-anchor="middle" fill="#111111">C2 Low-low level</text>
<text x="130" y="255" text-anchor="middle" fill="#111111">C3 Overload trip</text>
<text x="130" y="299" text-anchor="middle" fill="#111111">C4 Emergency stop</text>

<rect x="240" y="140" width="400" height="176" fill="#ffffff" stroke="#333333" />
<line x1="320" y1="140" x2="320" y2="316" stroke="#999999" />
<line x1="400" y1="140" x2="400" y2="316" stroke="#999999" />
<line x1="480" y1="140" x2="480" y2="316" stroke="#999999" />
<line x1="560" y1="140" x2="560" y2="316" stroke="#999999" />
<line x1="240" y1="184" x2="640" y2="184" stroke="#999999" />
<line x1="240" y1="228" x2="640" y2="228" stroke="#999999" />
<line x1="240" y1="272" x2="640" y2="272" stroke="#999999" />


<text x="280" y="168" text-anchor="middle" font-weight="bold" fill="`#b00020`">X</text>

<text x="360" y="168" text-anchor="middle" font-weight="bold" fill="`#b00020`">X</text>

<text x="600" y="168" text-anchor="middle" font-weight="bold" fill="`#1a3d7c`">A</text>

<text x="440" y="212" text-anchor="middle" font-weight="bold" fill="`#b00020`">X</text>

<text x="520" y="212" text-anchor="middle" font-weight="bold" fill="`#b00020`">X</text>

<text x="600" y="212" text-anchor="middle" font-weight="bold" fill="`#1a3d7c`">A</text>

<text x="440" y="256" text-anchor="middle" font-weight="bold" fill="`#b00020`">X</text>

<text x="600" y="256" text-anchor="middle" font-weight="bold" fill="`#1a3d7c`">A</text>

<text x="280" y="300" text-anchor="middle" font-weight="bold" fill="`#b00020`">X</text>

<text x="360" y="300" text-anchor="middle" font-weight="bold" fill="`#b00020`">X</text>

<text x="440" y="300" text-anchor="middle" font-weight="bold" fill="`#b00020`">X</text>

<text x="520" y="300" text-anchor="middle" font-weight="bold" fill="`#b00020`">X</text>


<line x1="244" y1="162" x2="634" y2="162" stroke="#1a3d7c" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#ceArr)" />

<line x1="520" y1="144" x2="520" y2="312" stroke="#1a3d7c" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#ceArr)" />

<text x="360" y="342" text-anchor="middle" fill="`#111111`">Dashed horizontal arrow: row reading (this cause drives which effects?)</text>

<text x="360" y="362" text-anchor="middle" fill="`#111111`">Dashed vertical arrow: column reading (which causes drive this effect?)</text>

<text x="360" y="388" text-anchor="middle" font-size="12" fill="`#444444`">X = action, A = alarm. Symbols are illustrative; always include a legend.</text>

</svg>

### Voting Logic and Redundancy in Matrices

Where redundant sensors are used, the cause side must state the voting arrangement. Voting can be shown in a sub-block of the cause column or documented in a separate voting table.

| Cause group | Sensors | Voting | Trip condition | Notes |
| --- | --- | --- | --- | --- |
| Reactor pressure high-high | PT-301A, PT-301B, PT-301C | 2oo3 | Any two sensors at or above 18 bar | Single sensor failure does not cause a trip; a single faulty sensor is alarmed as a discrepancy |
| Tank level high-high | LSHH-201 | 1oo1 | Switch open | Single device; NC wiring |
| Gas detection | GD-401A, GD-401B | 1oo2 | Either detector at or above 20 % LEL | Favors safety over availability |

**Impact of voting on probability.** Voting architectures affect both safety integrity and spurious trip rate. A simplified comparison for independent, identical channels where $p$ is the probability that a single channel indicates a trip:

$$P_{1oo2} = 1 - (1 - p)^2$$



$$P_{2oo2} = p^2$$



$$P_{2oo3} = 3p^2(1 - p) + p^3$$

[Inference] These expressions assume independent channels and ignore common-cause failures, diagnostics, and proof-test intervals. Formal SIL verification uses PFDavg and related calculations per IEC 61511 and IEC 61508, which are separate engineering deliverables.

**Discrepancy and degradation handling.** The matrix or its notes should define what happens when one channel in a voted group is faulty. For example, a 2oo3 group can degrade to 1oo2 on a detected sensor failure (a common practice), and the matrix should state the degradation rule explicitly.

### Latching, Reset, and Bypass

Effects often have hidden state behavior that needs documentation.

| Topic | What the matrix should define |
| --- | --- |
| **Latching** | Which effects remain active after the cause clears |
| **Reset** | Where a reset is accepted (HMI, local push button), prerequisites (cause cleared, no other trips), and whether reset is one action per trip group or per effect |
| **First-out indication** | Which cause tripped first, to aid diagnosis |
| **Bypass / override** | Who can bypass, how (key switch, software with access control), limits (time-limited, logged), and annunciation (bypass in effect alarm) |
| **Maintenance override** | Procedure and compensating measures when a cause is out of service |
| **Restart** | Conditions allowing restart after a trip; automatic restart prohibited unless explicitly specified |

**Bypass rules (typical practice):**

1. A bypass should be **visible** to operators with a persistent indication.
2. A bypass should be **authorized and logged** (time, user, reason).
3. A bypass should be **time-limited** or require periodic confirmation.
4. Bypassing should not defeat unrelated causes (a bypass is per cause, not global).
5. Bypass use on safety-related functions follows the owner's procedures and the Safety Requirements Specification.

### Hierarchy of Shutdowns

Large systems use levels of shutdown so that the response matches the severity.

| Level | Scope | Example trigger | Typical effects |
| --- | --- | --- | --- |
| **Equipment shutdown** | Single machine or device | Motor overload | Stop that motor, alarm |
| **Unit / process shutdown** | One process unit | High-high level, high pressure | Close feed, stop associated equipment, hold or abort sequence |
| **Area / plant shutdown** | Multiple units | Gas detection in an area | Stop all affected units, isolate inventories |
| **Emergency shutdown (ESD)** | Whole facility | Operator ESD button, fire | Isolate hazardous inventories, de-energize equipment per defined strategy |

A higher level typically **includes** the actions of lower levels. A hierarchy table or a "cascade" mapping avoids duplication and keeps the matrix consistent.

```mermaid
flowchart TD
    ESD["Level 3: Plant Emergency Shutdown"] --> PSD["Level 2: Unit / Process Shutdown"]
    PSD --> USD["Level 1: Equipment Shutdown"]
    USD --> DEV["Individual devices to safe state"]
    ESD -. "includes all lower-level actions" .-> PSD
    PSD -. "includes all lower-level actions" .-> USD
```

### Types of C&E Matrices

| Type | Description | Typical use |
| --- | --- | --- |
| **Safety C&E (SIF matrix)** | Causes are safety sensors; effects are final elements; each line maps to a SIF with its integrity level | Safety instrumented systems, ESD, fire and gas |
| **Process shutdown matrix** | Non-safety trips protecting equipment and product | Process units, utilities |
| **Interlock matrix** | Conditions blocking start or operation of each device | Motors, valves, packaged machinery |
| **Permissive matrix** | Conditions that must be satisfied before an action begins | Startup logic, sequence step entry |
| **Alarm cause-and-effect** | Alarm conditions and their annunciation or response targets | Alarm rationalization documentation |
| **Fire and Gas (F&G) matrix** | Detector or manual call point inputs mapped to alarms, ventilation, isolation, and suppression actions | Hazardous facilities |
| **Sequence interaction matrix** | How events in one unit affect another | Multi-unit plants |
| **Operating mode matrix** | Which devices and interlocks are active in each mode | Equipment with Local, Auto, Manual, Maintenance modes |

#### Interlock Matrix Example (Device by Condition)

For interlocks, the device is often the row and the condition is the column. Both orientations are common, so the legend must state which applies.

| Device | Overload OK | Level > 20 % | XV-205 open | Remote mode | No trip latched | Result |
| --- | --- | --- | --- | --- | --- | --- |
| M-203 agitator start | P | P |  | P | P | All P required to start |
| P-204 transfer pump start | P | P | P | P | P | All P required to start |
| XV-205 open |  |  |  | P | P | Both P required to open |

A "P" in a column means the condition is a permissive for that device. A device is allowed to start only when all of its marked conditions are true.

### Developing a C&E Matrix: Process

```mermaid
flowchart TD
    A["1. Gather inputs: HAZOP/LOPA, P&IDs, FDS, instrument index, equipment list"] --> B["2. Define scope, shutdown hierarchy, and symbology"]
    B --> C["3. List all causes with tags, setpoints, voting, and delays"]
    C --> D["4. List all effects with final elements and safe states"]
    D --> E["5. Populate intersections with symbols"]
    E --> F["6. Define latching, reset, bypass, and fail-safe rules"]
    F --> G["7. Completeness and consistency review"]
    G --> H{"Issues found?"}
    H -- "Yes" --> C
    H -- "No" --> I["8. Multi-discipline review and approval"]
    I --> J["9. Baseline and issue for programming and test planning"]
    J --> K["10. Derive FAT/SAT test cases"]
    K --> L["11. Change control and as-built update"]
```

#### Step 1: Gather Inputs

- Risk assessment outputs (HAZOP actions, LOPA results, SIF lists).
- P&IDs showing instrumentation and final elements.
- Control narratives or FDS describing intended shutdown behavior.
- Instrument index and I/O list for tag, range, and signal information.
- Equipment datasheets giving fail positions and trip characteristics.
- Owner standards on shutdown philosophy and symbology.

#### Step 2: Define Scope and Conventions

Decide what is in this matrix and what is separate (safety versus non-safety, per unit versus plant-wide). Fix the symbol legend, naming conventions, voting notation, and column order up front.

#### Step 3 and 4: List Causes and Effects

Draw causes from hazard analysis, P&IDs, and narratives. Draw effects from the final elements on the P&IDs and from logic actions (alarms, sequence aborts, hierarchy escalation). Order causes logically (for example, by process unit, then by severity), and order effects by flow direction or equipment grouping, so patterns in the matrix are readable.

#### Step 5: Populate Intersections

For each cause, ask: "What must happen to reach and maintain a safe state?" Mark every required effect. Then, for each effect, ask the reverse: "What causes should drive this device to the safe state?"

#### Step 6: Define Supporting Rules

Specify latching, reset, bypass, fail-safe behavior, and bad-quality handling for every cause and effect. These rules are often the source of the most serious late-stage defects.

#### Step 7: Review for Completeness and Consistency

Apply a systematic review using the checks below.

| Check | Question |
| --- | --- |
| **Every cause has at least one effect** | An unconnected cause is either unnecessary or an error |
| **Every effect has at least one cause** | An unconnected effect cannot activate |
| **Hazards covered** | Does every identified hazard scenario have a protective cause and effect? |
| **Safe state consistent** | Is each effect's safe state consistent with the P&ID and the device's fail position? |
| **No contradictions** | Do any causes drive the same device to opposite states without a defined priority? |
| **Fail-safe wiring** | Are loss of signal, power, and air handled as defined? |
| **Instrument faults** | Is bad-quality behavior defined for every analog cause? |
| **Voting defined** | Is the voting arrangement stated for every redundant group? |
| **Reset clearly defined** | Is it clear which effects require manual reset and by whom? |
| **Bypass defined** | Is each bypass rule stated, and is it annunciated? |
| **Response time** | Is the required response time for each trip achievable? |

#### Step 8 and 9: Review, Approve, and Baseline

Include process, instrumentation, electrical, safety, operations, maintenance, and programming reviewers. Baseline the approved revision and place it under change control.

#### Step 10: Derive Test Cases

Each marked intersection implies a test. Also test the **absence** of an effect where none is intended (blank cells) in representative cases.

#### Step 11: As-Built Update

Record any changes made during commissioning so the matrix reflects the delivered system.

### Implementation in the PLC

A matrix maps naturally to logic, with each effect driven by the combination of its marked causes.

**General principle.** For an effect $E_j$ driven by a set of causes $\{C_i\}$ (with all non-voted causes treated as logical OR):

$$E_j = \bigvee_{i \in S_j} T_i$$

where $T_i$ is the trip signal of cause $i$ (after voting, delay, and bad-quality handling) and $S_j$ is the set of causes marked for effect $j$.

**Latching:**

$$L_j(t) = \left(L_j(t-1) \lor E_j\right) \land \lnot R_j$$

where $R_j$ is the reset command that is accepted only when all contributing causes have cleared. Programmers should verify scan-order and reset-priority effects on the target platform.

**Implementation approaches:**

| Approach | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| **Direct logic per effect** | An OR of the relevant trips for each effect | Simple, easy to trace to the matrix | Becomes lengthy with many causes |
| **Reusable trip function block** | A function block handles voting, delay, bad quality, latching, reset, and bypass for one cause | Consistent, testable, and reusable | Requires design of a standard interface |
| **Array / table-driven** | The matrix is stored as a data table and evaluated by loops | Compact, matrix changes edit data rather than logic | Harder to trace and debug, and not accepted for some safety applications |
| **Safety controller function blocks** | Certified function blocks provide voting, bypass, and diagnostic features | Certified blocks support safety validation | Platform and certification dependent |

[Inference] Table-driven matrix evaluation is attractive for maintainability, but many safety programming guidelines prefer explicit, readable logic for safety functions so that review and proof testing are straightforward. The choice depends on owner standards and the certification requirements of the controller.

**Vendor-neutral Structured Text sketch** for part of the T-201 matrix. Timer and retentive memory behavior vary by platform and configuration, so verify against the target controller's documentation.

```iecst
(* ---- Cause conditioning: C1 LSHH-201 high-high, 2 s on-delay, NC wiring ---- *)
(* NC switch: input FALSE = tripped or wire broken (fail-safe) *)
C1_Timer(IN := NOT xLSHH201_OK, PT := T#2s);
C1_Trip  := C1_Timer.Q;

(* ---- Cause conditioning: C8 LT-201 bad quality ---- *)
C8_Trip  := NOT xLT201_QualityGood;

(* ---- Cause conditioning: C10 E-stop monitored from safety circuit ---- *)
C10_Trip := NOT xEStopHealthy;

(* ---- Effect E1: close XV-201 (C1 latched, C2 and C8 non-latching, C9 operator, C10 latched) ---- *)
(* Latch with manual reset, reset allowed only when the cause has cleared *)
E1_Latch := (E1_Latch OR C1_Trip OR C10_Trip) AND NOT (xResetCmd AND NOT C1_Trip AND NOT C10_Trip);

E1_Trip  := E1_Latch OR C2_Trip OR C8_Trip OR C9_AbortCmd;

(* Output: valve command is energized to open; de-energize to close (fail-closed) *)
xXV201_OpenCmd := xSeqRequestOpen AND NOT E1_Trip;

(* ---- Effect E7: abort sequence ---- *)
E7_Trip := C1_Trip OR C5_Trip OR C6_Trip OR C7_Trip OR C8_Trip OR C9_AbortCmd OR C10_Trip;
IF E7_Trip THEN
    iStep := STEP_FAULT;
END_IF;
```

Each rung or statement should carry the matrix cause and effect IDs as comments to preserve traceability.

### Alarm and HMI Integration

The C&E matrix should link to the alarm list and HMI design:

- Every cause that raises an alarm has an alarm entry with priority, delay, and operator response (ISA-18.2 principles).
- **First-out** indication identifies which cause initiated a multi-cause trip.
- A **trip status screen** shows the state of each cause and effect, latch status, and bypass status, mirroring the matrix layout. A matrix-style HMI screen is very effective for operators and during commissioning.
- **Bypass indication** is persistent and distinct.
- **Reset** commands are available at the correct access level and are only enabled when reset conditions are satisfied. Displaying the blocking cause helps operators clear the trip.

### Testing and Verification

#### Test Case Derivation

Each marked intersection becomes at least one test case. A representative test table follows.

| Test ID | Cause | Condition | Expected effects | Expected latching | Pass criteria |
| --- | --- | --- | --- | --- | --- |
| CE-001 | C1 | Open LSHH-201 circuit for more than 2 s | XV-201 closed, P-202 stopped, alarm raised, sequence aborted | Latched | All effects within response time |
| CE-002 | C1 | Open LSHH-201 for 1 s then restore | No trip | N/A | Delay filters short disturbance |
| CE-003 | C3 | Simulate LT-201 at 19 % for more than 5 s | M-203 stopped, low-level alarm | Non-latching | M-203 allowed to restart when level above 25 % |
| CE-004 | C5 | Open M-203 overload contact | M-203 stopped, sequence aborted | Latched | Remains stopped after contact restored until reset |
| CE-005 | C8 | Disconnect LT-201 loop wire | XV-201 closed, P-202 stopped, bad-quality alarm | Non-latching | Quality-bad detected within module diagnostic time |
| CE-006 | C10 | Open E-stop circuit | All effects commanded to safe state | Latched | Hardwired response within required time |
| CE-007 | C1 | Trip active, then attempt reset | Reset rejected while the cause is active | N/A | Latch holds until the cause clears |

#### Test Categories

- **Positive tests**: each marked intersection produces the intended effect.
- **Negative tests**: unmarked intersections produce no effect (at least a representative sample, or all for safety functions).
- **Delay and debounce tests**: short disturbances do not trip; sustained ones do.
- **Voting tests**: each combination of sensor states produces the correct result, including single-sensor failure and degradation behavior.
- **Latching and reset tests**: reset is rejected while the cause persists and accepted after it clears.
- **Bypass tests**: bypass suppresses only the intended cause, is annunciated, and expires or is logged as specified.
- **Fail-safe tests**: loss of signal, power, communications, and air leads to the defined safe state.
- **Response time tests**: measured time from cause to effect meets the specified limit.
- **Combination tests**: multiple simultaneous causes and priority conflicts behave as defined.

[Inference] For safety instrumented functions, the full proof-test interval, test coverage, and documentation requirements are set by the Safety Requirements Specification and applicable standards. The tests above are general validation practice and do not replace those requirements.

**Response-time budget.** The total response time for a trip is the sum of its contributors:

$$t_{\text{response}} = t_{\text{sensor}} + t_{\text{input}} + t_{\text{scan}} + t_{\text{delay}} + t_{\text{output}} + t_{\text{final element}}$$

The total must not exceed the process safety time, which is the time the process can tolerate between the demand and the achievement of the safe state. [Inference] Actual contributions depend on the instruments, I/O modules, scan configuration, and final elements and should be verified by measurement during FAT/SAT.

### Representation Alternatives and Complements

| Technique | Best for | Relationship to C&E |
| --- | --- | --- |
| **C&E matrix** | Many-to-many cause-effect relationships | Core summary of trip and interlock logic |
| **Logic diagrams (AND/OR/NOT, IEC 61131-3 FBD)** | Complex combinational logic and voting | Detailed logic behind a matrix cell |
| **Narratives and sequences** | Time-ordered behavior | Describes sequences that a matrix cannot capture |
| **State diagrams** | Modes and state transitions | Describes the state context in which a matrix applies |
| **SAFE chart (API RP 14C)** | Offshore and process equipment protection | Equipment-based variant of the C&E approach |
| **Bow-tie diagrams** | Hazard and barrier visualization | Upstream of the C&E, linking threats, barriers, and consequences |
| **Alarm lists** | Alarm attributes | Companion for alarm effects |

A matrix cell can only say that a relationship exists. Complex conditions such as "close XV-201 only if the transfer is not active and the mode is Auto" belong in a **footnote, a logic diagram, or the narrative**, and the cell should point to that reference.

### Tools and Formats

| Tool | Typical use |
| --- | --- |
| **Spreadsheet** | Most common authoring tool; supports validation formulas and filtering |
| **Document management systems** | Controlled revisions, approvals, and distribution |
| **Safety lifecycle tools** | Integrated SIF databases that link C&E, SRS, SIL verification, and proof test records |
| **Engineering databases** | Link causes and effects to the instrument index, I/O list, and drawings |
| **PLC / safety engineering software** | Import or generate logic from tables, depending on the platform |
| **Requirements management tools** | Traceability from hazards to matrix lines to tests |

**Spreadsheet best practices:**

1. Use consistent, validated symbol entries (drop-down lists).
2. Use formulas to flag **empty rows** (causes with no effects) and **empty columns** (effects with no causes).
3. Use conditional formatting to color symbol types.
4. Freeze header rows and key columns for readability.
5. Use a **legend sheet** and a **revision sheet**.
6. Avoid merged cells in the matrix body because they interfere with sorting and import.
7. Keep cause and effect IDs stable across revisions.

**Example validation formulas (concept):**

```text
Cause with no effect   : COUNTA(MatrixRow) = 0                -> flag
Effect with no cause   : COUNTA(MatrixColumn) = 0             -> flag
Duplicate cause tag    : COUNTIF(CauseTagColumn, [@Tag]) > 1  -> flag
Analog cause w/o setpoint : AND(Type = "AI", Setpoint = "")   -> flag
Cause w/o bad-quality action : BadQualityAction = ""          -> flag
Latched effect w/o reset rule: AND(Symbol = "L", ResetRule = "") -> flag
```

### Practical Layout Guidance

- **Order causes** by unit and severity so related lines cluster.
- **Order effects** by process flow or equipment group; place alarms and sequence actions in separate, clearly labeled blocks.
- **Limit matrix size.** Very large matrices (hundreds of rows) become unreadable; split by unit or function and add a hierarchy or summary matrix.
- **Use color sparingly** and never as the only carrier of meaning (matrices are often printed in black and white).
- **Keep notes close** to the matrix, and number them consistently.
- **Include tag cross-references** to the P&ID and I/O list so each row can be located quickly.
- **Print legibility**: choose page orientation and column widths so printed matrices remain readable at FAT/SAT.

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Missing legend or undefined symbols | Misinterpretation by reviewers and programmers | Always include and review the legend |
| Causes without effects, or effects without causes | Dead logic or unprotected equipment | Run completeness checks in both directions |
| No bad-quality / fail-safe behavior defined | Unpredictable response to instrument failure | Add mandatory columns and validation |
| Voting not stated | Wrong implementation, wrong spurious-trip or safety performance | Require voting notation for every cause |
| Latching and reset behavior omitted | Inconsistent restart behavior, unsafe resets | Add latch and reset columns with rules |
| Bypass undefined or uncontrolled | Disabled protections without visibility | Define bypass authority, annunciation, and logging |
| Using the matrix for sequences or complex conditions | Ambiguity and hidden logic | Use footnotes, logic diagrams, or narratives for complex conditions |
| Overly large single matrix | Hard to review and maintain | Split by unit and create a hierarchy summary |
| Matrix not updated after changes | Divergence between documentation, code, and plant | Enforce change control and as-built updates |
| Safety integrity assigned without risk assessment | Under- or over-engineered protection | Take integrity levels only from the risk assessment or SRS |
| Different tags in matrix, P&ID, I/O list, and code | Wiring and programming errors | Generate or cross-check tags against the master I/O list |
| Response times unspecified | Trips too slow to prevent the hazard | State required response times and verify during FAT/SAT |
| Conflicting effects on one device | Unpredictable behavior | Define priority rules (for example, trip overrides start) |
| Not testing blank cells | Unintended actions go undetected | Test representative negative cases (all cases for safety functions) |

### C&E Matrix Quality Checklist

- [ ] Header, revision, scope, and references are recorded.
- [ ] A legend defines every symbol and notation used.
- [ ] Every cause has a unique ID, tag, description, setpoint with units, delay, and voting arrangement.
- [ ] Every cause defines bad-quality or loss-of-signal behavior.
- [ ] Every effect has a unique ID, tag, final element, safe state, and response time.
- [ ] Every cause drives at least one effect, and every effect has at least one cause.
- [ ] Each hazard from the risk assessment has a corresponding protective cause and effect.
- [ ] Latching, reset conditions, and reset authority are defined.
- [ ] Bypass and override rules are defined, annunciated, and controlled.
- [ ] Shutdown hierarchy is defined where multiple levels exist.
- [ ] No conflicting commands to the same device without a priority rule.
- [ ] Safety-related lines reference the SIF and the integrity level from the SRS.
- [ ] Tags are consistent with the P&IDs, I/O list, PLC code, and HMI.
- [ ] Complex conditions are documented in footnotes or referenced logic diagrams.
- [ ] Test cases exist for every marked intersection and for representative blank cells.
- [ ] The matrix has been reviewed by process, instrumentation, electrical, safety, operations, and programming personnel.
- [ ] Revision history and approvals are recorded.
- [ ] As-built update is included in the handover package.

**Conclusion**

Cause and Effect matrices condense trip, shutdown, interlock, and alarm logic into a compact, reviewable table that links hazards and process conditions to the actions the control system must take. Their strength is in many-to-many relationships, bidirectional completeness checking, and direct derivation of test cases. A strong matrix includes unambiguous cause and effect definitions, a legend, voting rules, delays, bad-quality handling, latching and reset behavior, bypass controls, response times, and traceability to hazard analysis, the I/O list, the PLC code, and the HMI. Used together with control narratives, logic diagrams, and state models for the behavior a matrix cannot express, and maintained under change control through to the as-built revision, a C&E matrix provides a reliable single reference for designers, programmers, testers, operators, and maintenance personnel.

**Related Topics**

- Safety Requirements Specification and Safety Instrumented Function definition
- HAZOP, LOPA, and risk assessment outputs feeding C&E development
- Voting architectures and SIL verification (PFDavg, proof testing)
- Interlock and permissive matrix design
- Control narratives and sequences of operation
- Functional Design Specification structure and traceability
- Fire and Gas (F&G) mapping and emergency shutdown philosophy
- Alarm philosophy, rationalization, and first-out annunciation (ISA-18.2)
- Bypass management and override procedures
- Structured Text and Function Block patterns for trip logic
- I/O list development and fail-safe wiring principles
- FAT/SAT procedure development and proof-test planning
- Management of change and as-built documentation