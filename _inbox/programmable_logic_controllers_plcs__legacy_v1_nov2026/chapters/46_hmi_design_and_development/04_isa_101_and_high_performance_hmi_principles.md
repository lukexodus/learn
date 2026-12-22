## ISA 101 and High Performance HMI Principles


### Overview

**ISA-101** is the family of standards published by the International Society of Automation (ISA) for human-machine interfaces in process automation. Its principal document, **ANSI/ISA-101.01** ("Human Machine Interfaces for Process Automation Systems"), defines a **lifecycle and work process** for HMIs: how to establish a philosophy, create a style guide, design displays, implement, test, operate, and maintain them. It is a *process and framework standard*, not a catalog of prescriptive screen designs.

**High Performance HMI (HP-HMI)** is a design approach, popularized by the Abnormal Situation Management (ASM) Consortium research and by practitioner literature (notably Bill Hollifield and colleagues), that applies human-factors findings to process graphics. Its core idea is that the HMI should support **situational awareness**: the operator should perceive what is happening, understand what it means, and anticipate what will happen next, especially during abnormal conditions. HP-HMI is a design philosophy that is **consistent with and supported by** ISA-101, but the two are not identical. ISA-101 defines the work process, while HP-HMI offers concrete graphic design principles that an ISA-101 style guide often adopts.

For PLC engineers, these concepts affect how data is structured in the controller (summary tags, analog values with ranges, alarm priority), how HMI libraries are built, how screens are organized, and how projects are documented and maintained over decades.

**Refresher: HMI.** A Human-Machine Interface (HMI) is the software and hardware through which an operator observes and interacts with a machine or process, reading and writing PLC data over a communication link and presenting it as graphics, values, controls, alarms, and trends.

**Refresher: Alarm management.** ISA-18.2 (IEC 62682) defines a lifecycle for alarm systems, including philosophy, rationalization, priority classification, and performance monitoring. Alarm presentation on the HMI is governed jointly by the alarm philosophy and the HMI style guide.

**Key Points**

- ISA-101 is a **lifecycle and work-process standard**. It requires an HMI philosophy, style guide, and defined design, test, and maintenance practices, but it does not mandate one particular visual style.
- HP-HMI principles (grayscale base, color reserved for abnormal states, analog indication with context, layered displays) are widely used to **implement** ISA-101 philosophy, and are supported by published research and industry experience. [Inference] Reported benefits such as faster abnormal-situation detection come from specific studies and case reports, and results vary with the application.
- The HMI must support the operator across **normal, abnormal, and emergency** situations, not only steady-state operation.
- Safety functions remain in certified, independent safety systems. The HMI presents information and accepts operator requests.
- Clause numbers, exact terminology, and the latest edition of ISA-101 should be confirmed against the current standard. [Unverified] for any clause-specific statement below.

### The ISA-101 Standard Family

| Part / document | Focus | Notes |
| --- | --- | --- |
| **ANSI/ISA-101.01** | HMI lifecycle, philosophy, style guide, display hierarchy, navigation, design, implementation, operation, and maintenance | The primary standard. Scope is process automation HMIs |
| **ISA-TR101.02 (technical report series)** | Supporting guidance on HMI topics | [Unverified] for availability and current status, so check the ISA catalog |
| **Related standards** | ISA-18.2 / IEC 62682 (alarm management), ISA-84 / IEC 61511 (safety instrumented systems), IEC 62443 (security), ISO 11064 (control room ergonomics), ISO 9241 (ergonomics of human-system interaction) | Work alongside the HMI standard |

The standard is written to apply to process automation systems broadly (continuous, batch, and discrete operations that use process-type HMIs). Machine-level HMIs can adopt its lifecycle and principles in a scaled-down form.

### The ISA-101 HMI Lifecycle

```mermaid
flowchart TD
    S1["1. Standards: HMI philosophy"] --> S2["2. Standards: Style guide"]
    S2 --> S3["3. Standards: Toolkit (templates, library objects)"]
    S3 --> S4["4. Design: Work practice analysis, display hierarchy and navigation"]
    S4 --> S5["5. Design: Detailed display design"]
    S5 --> S6["6. Implementation: Build, integrate, and configure"]
    S6 --> S7["7. Test: Factory and site acceptance, user evaluation"]
    S7 --> S8["8. Training and commissioning"]
    S8 --> S9["9. Operation: Use and monitoring"]
    S9 --> S10["10. Maintenance: Change management, audits, performance review"]
    S10 --> S4
    S10 -.->|"Philosophy and style guide updates"| S1
```

| Stage | Purpose | Typical deliverables |
| --- | --- | --- |
| **Philosophy** | Define the principles that govern all HMI work for a site or company | HMI philosophy document |
| **Style guide** | Translate philosophy into concrete rules (colors, fonts, symbols, layout, navigation) | Style guide |
| **Toolkit** | Provide reusable building blocks | Display templates, symbol and faceplate libraries, color palette, standard objects |
| **Design** | Define user needs, task requirements, hierarchy, and navigation, then detailed displays | Task analysis, display list, navigation map, mock-ups |
| **Implementation** | Build and configure displays and integrate with the control system | Configured HMI project, tag mapping |
| **Test** | Verify functions and evaluate usability with operators | Test records, user feedback |
| **Training and commissioning** | Prepare operators and release | Training material, release records |
| **Operation** | Use the HMI in production and monitor effectiveness | Feedback logs, performance observations |
| **Maintenance** | Manage changes and keep consistency | Change records, periodic audits, style guide updates |

The lifecycle is iterative. Lessons from operation feed back into the philosophy, style guide, and toolkit.

### The HMI Philosophy and Style Guide

#### HMI Philosophy

The **philosophy** is a high-level, durable document that states the principles and expectations for HMI design at a site or organization.

| Philosophy topic | Example content |
| --- | --- |
| **Purpose and scope** | Which systems and operators the philosophy covers |
| **Operator roles and tasks** | Normal operation, abnormal situation response, startup, shutdown, emergency handling |
| **Situational awareness goals** | What operators must perceive and understand at each level |
| **Display hierarchy** | Levels and their purposes |
| **Color and coding principles** | When color, shape, and text carry meaning |
| **Alarm presentation principles** | Priority coding, banner behavior, link to the alarm philosophy |
| **Navigation principles** | Constant navigation zones, reach rules |
| **Interaction principles** | Confirmation of critical actions, permissions, setpoint entry |
| **Performance requirements** | Screen response, update rates |
| **Security and access** | Roles and rights |
| **Lifecycle and change management** | Approval, versioning, and audit |

#### Style Guide

The **style guide** is the detailed, enforceable counterpart.

| Style guide topic | Examples |
| --- | --- |
| **Color palette** | Background shade, text colors, alarm colors with exact values and usage rules |
| **Typography** | Font family, minimum sizes per viewing distance, numeric formats |
| **Layout grid** | Header, alarm banner, content area, navigation positions |
| **Symbols and library** | Equipment symbols, line styles, status indications |
| **Dynamic behavior** | What animates, what does not, update behaviors |
| **Data presentation** | Units, decimal places, ranges, quality indication |
| **Controls** | Faceplates, buttons, setpoint entry dialogs |
| **Navigation** | Button set, breadcrumb, back/up/home semantics |
| **Naming** | Tags, screens, objects |
| **Templates and examples** | Reference screens and annotated examples |

**Example**

```yaml
style_guide_excerpt:
  background:
    normal_display: "light-gray (for example #D9D9D9)"      # illustrative value
  text:
    normal: "dark-gray or black"
    min_height_mm_at_700mm_view: 4
  equipment_symbols:
    normal_state_color: "gray shades only"
    abnormal_state: "color and shape cue, see alarm coding"
  alarm_coding:
    priority_1: { color: "red",     shape: "square",   text: "1" }
    priority_2: { color: "yellow",  shape: "triangle", text: "2" }
    priority_3: { color: "orange",  shape: "circle",   text: "3" }
    rule: "Color is never the only cue. Always add shape and text."
  navigation:
    zone: "fixed, bottom"
    always_present: [Overview, Alarms, Trends, Back, Home]
  analog_values:
    show: [value, unit, range_bar, limits, setpoint]
```

The values above are illustrative. A real style guide uses site-specific, tested values and is validated with operators and under actual lighting conditions.

### Foundations: Situational Awareness and Human Factors

#### Endsley's Three Levels of Situational Awareness

| Level | Meaning | HMI support |
| --- | --- | --- |
| **Level 1: Perception** | Noticing relevant elements and their states | Clear status, visible abnormal conditions, alarm banner |
| **Level 2: Comprehension** | Understanding what the elements mean together | Context (range, trend, relationship), grouped information, calculated indicators |
| **Level 3: Projection** | Anticipating future states | Trends, predictions, time-to-limit indicators, deviation from target |

HP-HMI aims to make all three levels achievable at a glance.

#### Relevant Human-Factors Concepts

| Concept | Implication for HMI design |
| --- | --- |
| **Pre-attentive processing** | Features such as color, size, position, and motion are detected before conscious attention. Reserve strong pre-attentive cues (saturated color, flashing) for abnormal conditions |
| **Cognitive load** | Operators have limited working memory. Reduce clutter and show context directly |
| **Visual search** | Time to find an item grows with the number of competing items. Consistent layout and limited objects speed search |
| **Change blindness** | Operators may miss changes in cluttered displays. Make important changes salient |
| **Color vision deficiency** | A substantial minority of people (mostly men) have some form of color vision deficiency. Do not rely on color alone |
| **Contrast and luminance** | Legibility depends on luminance contrast, not only hue |
| **Habituation** | Constant stimulation (many colors, flashing) reduces response to real events |

### Contrasting Traditional and High Performance Graphics

| Aspect | Traditional ("photorealistic" or "colorful") HMI | High Performance HMI |
| --- | --- | --- |
| **Background** | Often black or saturated | Neutral, low-saturation gray tone |
| **Color use** | Many colors for equipment, pipes, and states | Color reserved for abnormal status and a few highlights |
| **Equipment images** | 3D, shaded, decorative | Simple, flat, minimal shapes |
| **Process values** | Numbers scattered without context | Numbers shown with range, limits, units, setpoint, and trend context |
| **Alarm indication** | Mostly color change, flashing | Priority shown with shape, color, and text, with acknowledgment state, and limited flashing |
| **Animation** | Rotating fans, flowing pipes, decorative effects | Minimal, only where it conveys needed information |
| **Navigation** | Inconsistent, ad hoc | Consistent hierarchy and fixed navigation |
| **Displays** | Mostly detailed process pages | Layered hierarchy including overview with KPIs and trends |
| **Information density** | Raw data | Information (processed, contextual) |
| **Consistency** | Varies by engineer | Governed by style guide and library |

The central point is that in a calm gray display, abnormal conditions stand out strongly, whereas in a colorful display they compete with decoration.

### Core HP-HMI Design Principles

#### 1. Use a Neutral Background and Restrained Color

- Use a **neutral, low-saturation background** (often a mid-light or light gray, though dark-gray variants exist and some sites prefer them for control rooms with low lighting).
- Use **color sparingly and only for meaning**: alarm priority, abnormal state, and a small number of status cues.
- Use **grayscale** and low-saturation tones for normal equipment and process lines so abnormal items stand out.

**Rationale:** when color is rare, the eye is drawn to colored items automatically. When color is everywhere, nothing stands out.

Whether a light or dark background is preferable depends on the room lighting, the screen technology, and operator preference. [Unverified] as a universal rule. Test with the actual operators.

#### 2. Code Alarms with Redundant Cues

Use **priority-based alarm indicators** that combine:

| Cue | Purpose |
| --- | --- |
| **Color** | Quick priority recognition |
| **Shape** | Redundancy for color vision deficiency and monochrome printouts |
| **Text or number** | Explicit priority |
| **Flash or animation (limited)** | Draw attention to unacknowledged state, then stop on acknowledgment |
| **Position** | Fixed alarm banner and consistent indicator location |

Keep the color palette for alarms **reserved**: do not reuse alarm colors (such as red and yellow) for normal equipment states, such as red for "running" or green for "stopped," which conflicts with alarm meaning and with differing local conventions. The color conventions used for running and stopped states vary by industry and region, so the style guide must make a choice and apply it consistently.

#### 3. Present Analog Values with Context

A bare number is hard to interpret. Show analog values with the information the operator needs to judge them.

| Element | Purpose |
| --- | --- |
| **Value and unit** | Primary information |
| **Range or bar indicator** | Where the value sits within its operating range |
| **Alarm limits and target (setpoint)** | Distance to limits and to the desired value |
| **Trend sparkline** | Recent behavior and direction of change |
| **Quality indicator** | Whether the value is valid (good, uncertain, bad, stale) |
| **Controller mode and output** | Auto, manual, or cascade, and the output percentage |

A common HP-HMI object is an **analog indicator with a range bar** that marks the normal band, alarm limits, setpoint, and the current pointer. The operator reads state from position instead of reading and mentally comparing numbers.

A simple normalized position for the indicator pointer is:

$$p = \frac{x - x_{min}}{x_{max} - x_{min}}$$

where $x$ is the process value and $x_{min}$, $x_{max}$ are the display range limits. For example, with a range 0 to 200 and a value of 150, $p = 0.75$, so the pointer sits at 75% of the bar length.

#### 4. Minimize Decorative Detail and Animation

- Use **simple, flat shapes** for equipment.
- Avoid 3D shading, textures, and decorative graphics.
- Animate only where **motion conveys information** (for example a changing state or flow direction) and avoid continuous decorative animation.
- Use **consistent line styles** (for example distinguishing process, utility, and signal lines by style, not by many colors).

#### 5. Show Information, Not Only Data

An **information** presentation combines raw data into meaning.

| Instead of | Show |
| --- | --- |
| Ten separate temperatures | Average, maximum, and spread with the offending point highlighted |
| Pump running and valve open flags | An equipment line-up status ("Flow path established" or "Not ready: valve V12 closed") |
| A tank level number | Level with high and low limits and time-to-full or time-to-empty estimate where valid |
| Many interlock bits | A concise "permissives" summary with a link to detail |

These derived indicators are often **calculated in the PLC** or the control system so they are consistent, historized, and independent of HMI scripting.

#### 6. Layer the Displays (Display Hierarchy)

HP-HMI organizes displays into levels that move from overview to detail.

| Level | Typical name | Purpose |
| --- | --- | --- |
| **Level 1** | Process overview | Whole-process situational awareness, KPIs, alarm summary, key trends |
| **Level 2** | Unit or area control display | Primary operating display for an area, including controls and key values |
| **Level 3** | Detail display | Equipment-specific details, faceplates, interlocks |
| **Level 4** | Support and diagnostic display | Troubleshooting, help, maintenance information |

Level 1 and Level 2 displays should allow the operator to **detect and begin responding to an abnormal situation without navigation**, and Levels 3 and 4 provide depth on demand. See the screen hierarchy and navigation practice for how these levels connect.

```mermaid
flowchart TD
    L1["Level 1: Overview (KPIs, alarm summary, key trends)"] --> L2A["Level 2: Unit A control display"]
    L1 --> L2B["Level 2: Unit B control display"]
    L2A --> L3A["Level 3: Equipment detail and faceplates"]
    L2B --> L3B["Level 3: Equipment detail and faceplates"]
    L3A --> L4A["Level 4: Diagnostics, interlocks, help"]
    L3B --> L4B["Level 4: Diagnostics, interlocks, help"]
```

#### 7. Consistent Layout and Navigation

- Place the **header, alarm banner, and navigation** in the same location on every display.
- Make navigation **predictable and shallow**, with the overview and alarm list available from anywhere.
- Use **consistent faceplates** per equipment type.

#### 8. Direct Attention to Abnormal Conditions First

- Make the **abnormal state visible at the level where the operator is working** (alarm banner, roll-up indicators on navigation buttons).
- Use **alarm roll-up** so the navigation tells the operator where the problem is.
- Provide **links from alarms to the relevant display** and the relevant faceplate.

#### 9. Support Both Normal and Abnormal Operation

An HMI that looks clean at steady state but fails during upsets does not meet the goal. Evaluate displays in **abnormal scenarios**: a failed instrument, a tripped pump, a communication loss, an alarm flood, and loss of a utility.

### Display Design Elements and Library Objects

#### Standard Library Objects

| Object | Content |
| --- | --- |
| **Analog indicator** | Value, unit, range bar, limits, setpoint, quality |
| **PID or controller faceplate** | Process value, setpoint, output, mode, trend, limits, tuning access (role-protected) |
| **Motor / pump** | Status (stopped, running, fault, not available), mode (auto/manual), start/stop commands, interlock summary |
| **Valve** | Position, commanded state, mode, fault, interlock summary |
| **Discrete status** | State text and shape, not only color |
| **Alarm indicator** | Priority symbol, acknowledgment state, text |
| **Trend object** | Selected pens with scale, time base, limit lines |
| **Navigation button** | Label, highlight for active, roll-up indicator |
| **Messages and prompts** | Standard dialogs for confirmation and input |

Library objects are built **once** against PLC data types (UDTs or structured tags) and instantiated everywhere, so that a style guide change updates all instances.

#### Status Indication Without Color Dependence

| State | Possible cue combination |
| --- | --- |
| Normal and running | Gray symbol, state text "RUN", no alarm marker |
| Normal and stopped | Gray symbol, outline shape, state text "STOP" |
| Abnormal (alarm active, unacknowledged) | Alarm color, priority shape, priority number, flashing marker |
| Abnormal (alarm active, acknowledged) | Alarm color, priority shape, steady marker |
| Bad quality / communication loss | Distinct marker (for example hatched or "?" overlay), no value shown as valid |
| Out of service / bypassed | Distinct icon and text, to avoid silent hidden states |

The alarm, bypass, and out-of-service indications should be **always visible** at the point of use, so operators are not misled by a clean appearance.

### Alarm Presentation Principles

HP-HMI and ISA-101 are tied to alarm management (ISA-18.2 / IEC 62682).

| Principle | Application |
| --- | --- |
| **Rationalized alarms** | Each alarm has a consequence, response, and priority, so presentation reflects true importance |
| **Priority-based presentation** | Limited number of priority levels (commonly three), consistently coded |
| **Alarm banner** | Fixed, always visible, with counts by priority and the most important active alarm |
| **Alarm summary** | Sortable and filterable, with acknowledgment, shelving (with audit), and links to displays |
| **Acknowledge without navigation** | Allow acknowledgment from banner or summary |
| **Stop flashing on acknowledgment** | Flashing indicates unacknowledged status only |
| **Do not use color alone** | Shape, text, and position add redundancy |
| **Avoid auto-jump on alarm** | Interrupting operators can disrupt ongoing tasks, so use banner and link instead [Inference] |
| **Alarm flood handling** | Provide filtering, area views, and suppression based on documented design (state-based suppression), not ad hoc hiding |

Alarm counts and rates should be monitored. ISA-18.2 and related guidance (and the EEMUA 191 guide) discuss metrics such as average alarm rates per operator and the proportion of time in alarm flood. The specific target values are recommendations rather than universal requirements. [Unverified] for any numeric target without a cited source.

### Controls, Interaction, and Safety of Operation

| Topic | Practice |
| --- | --- |
| **Setpoint entry** | Show current value, units, limits, and validate input. Reject out-of-range values with a clear message |
| **Critical actions** | Require confirmation with a descriptive action label, and use role permission and, when required, a second person or electronic signature |
| **Mode changes** | Make the mode clearly visible, and ensure the mode is **read back from the controller**, not assumed from the command |
| **Command feedback** | Show commanded state and actual state separately so a failed command is visible |
| **Consistent control location** | Controls in the same place for the same equipment type |
| **Access control** | Role-based rights, audit of changes, automatic logout policy |
| **No safety function in the HMI** | Emergency stops and safety interlocks stay hardwired or in certified safety systems |

**Example**

The following IEC 61131-3 Structured Text sketch shows the PLC-side pattern that supports an HP-HMI faceplate: **separating command, feedback, and a derived "attention" state**, so the HMI can display the actual state and highlight deviations. Names are illustrative.

```iecst
TYPE E_MotorState : (Stopped := 0, Starting := 1, Running := 2, Stopping := 3, Fault := 4, OutOfService := 5) INT; END_TYPE

TYPE ST_Motor :
STRUCT
    // Commands (written by HMI request or sequence logic)
    CmdStart        : BOOL;
    CmdStop         : BOOL;
    // Feedback (from field)
    FbRunning       : BOOL;
    FbFault         : BOOL;
    // Mode and availability
    AutoMode        : BOOL;
    OutOfService    : BOOL;
    // Derived values for the HMI
    State           : E_MotorState;
    CmdFbMismatch   : BOOL;     // commanded but no feedback within time
    AlarmPriority   : USINT;    // 0 = none, 1..3
    AlarmUnacked    : BOOL;
END_STRUCT
END_TYPE

VAR
    Motor1         : ST_Motor;
    tMismatch      : TON;
END_VAR

// Derive state from feedback, not from the command
IF Motor1.OutOfService THEN
    Motor1.State := E_MotorState.OutOfService;
ELSIF Motor1.FbFault THEN
    Motor1.State := E_MotorState.Fault;
ELSIF Motor1.FbRunning THEN
    Motor1.State := E_MotorState.Running;
ELSE
    Motor1.State := E_MotorState.Stopped;
END_IF

// Detect command and feedback disagreement
tMismatch(IN := Motor1.CmdStart AND NOT Motor1.FbRunning AND NOT Motor1.FbFault,
          PT := T#5S);
Motor1.CmdFbMismatch := tMismatch.Q;
```

A matching HP-HMI motor symbol shows state from `State`, flags `CmdFbMismatch` with a distinct marker, and displays `AlarmPriority` through the standard alarm cue. The mismatch time of 5 s is illustrative and depends on the equipment.

### Trends and Visualization

| Principle | Application |
| --- | --- |
| **Embedded trends** | Place small trends directly on operating displays for key variables |
| **Consistent scaling** | Use the same scales and colors for the same variable across displays |
| **Limit and target lines** | Show alarm limits and setpoints on the trend |
| **Time base** | Provide a selectable and clearly labeled time span |
| **Pre-built trend groups** | Provide ready-made groups for common tasks so operators do not build trends during an upset |
| **Quality gaps** | Show bad-quality periods as gaps or markers, not as interpolated values |
| **Deviation display** | Show the difference between process value and setpoint where helpful |

### Quantitative Checks for Legibility

Text size should match the viewing distance. For a character height $h$ viewed at distance $D$, the visual angle is:

$$\theta = 2\arctan\left(\frac{h}{2D}\right)$$

Ergonomic guidance commonly recommends that critical text subtend roughly 16 to 22 arc-minutes or more, with the exact requirement set by the applicable standard and application (for example the ISO 9241 series and ISO 11064 for control rooms). [Unverified] for the exact thresholds in a given standard.

For a luminance contrast check, one commonly used definition is the Weber contrast:

$$C_W = \frac{L_{text} - L_{bg}}{L_{bg}}$$

where $L_{text}$ and $L_{bg}$ are the luminances of the foreground and background. For accessibility on general displays, the WCAG contrast ratio is also widely used:

$$CR = \frac{L_1 + 0.05}{L_2 + 0.05}$$

where $L_1$ and $L_2$ are the relative luminances of the lighter and darker colors. Such ratios give a repeatable way to check that normal text, status text, and alarm indicators remain legible on the chosen background. The target values should be defined in the style guide and verified on the actual display under the actual room lighting.

### Applying HP-HMI to Machine and Compact HMIs

HP-HMI was developed for process plants, but its principles scale to machine HMIs.

| Principle | Machine-level adaptation |
| --- | --- |
| **Neutral background, restrained color** | Use a calm theme and reserve color for faults and states that need action |
| **Alarm coding** | Standard priority colors, shapes, and a persistent banner |
| **Analog with context** | Small range bars for temperatures, pressures, and speeds with limits |
| **Layered displays** | Home, operation, setup, diagnostics, alarms |
| **Consistent navigation** | Fixed navigation zone on each screen |
| **Information over data** | Machine state, cycle step, "waiting for" messages, and next required action |
| **Library objects** | Reusable faceplates for drives, axes, valves |

A **"waiting for" message** is particularly effective on machines: the HMI states what the machine is waiting for (for example "Waiting for infeed sensor" or "Guard door open"), derived from the PLC sequence logic. This turns raw interlock bits into operator-usable information.

### Migration from a Legacy HMI to ISA-101 / HP-HMI

```mermaid
flowchart TD
    M1["1. Assess existing HMI (displays, alarms, issues, operator feedback)"] --> M2["2. Define philosophy and style guide"]
    M2 --> M3["3. Perform task analysis and alarm rationalization"]
    M3 --> M4["4. Design hierarchy and navigation"]
    M4 --> M5["5. Build toolkit (templates, library objects)"]
    M5 --> M6["6. Prototype key displays and review with operators"]
    M6 --> M7["7. Pilot on one unit or area"]
    M7 --> M8{"Operators and metrics confirm improvement?"}
    M8 -->|"No"| M5
    M8 -->|"Yes"| M9["8. Roll out in phases with training and change management"]
    M9 --> M10["9. Audit, measure, and maintain"]
```

| Migration topic | Guidance |
| --- | --- |
| **Do not restyle only** | Changing colors without task analysis and alarm rationalization yields limited benefit |
| **Involve operators** | Co-design and review prototypes. Operator acceptance is essential |
| **Pilot first** | Convert one unit or area, gather feedback, refine the toolkit |
| **Parallel operation** | Where feasible, keep the legacy displays available during the transition [Inference] depending on platform capability and site policy |
| **Training** | Operators need to learn the new conventions, especially the meaning of the reduced color palette |
| **Management of change** | Use formal change procedures and document the decisions |
| **Data readiness** | Summary tags, quality, and limits needed by new objects may need PLC changes |

### Design and Evaluation Methods

| Method | Use |
| --- | --- |
| **Task analysis** | Identify what operators do and need to know in each scenario |
| **Cognitive walkthrough** | Step through tasks as an operator would, finding gaps |
| **Scenario-based testing** | Run realistic normal and abnormal scenarios (alarm flood, equipment trip) on a simulator or test system |
| **Time and error measurement** | Compare time to detect and respond, and error counts, between old and new displays |
| **Operator feedback sessions** | Structured interviews and surveys |
| **Eye-tracking or observation** | Observe where attention goes, where available |
| **Heuristic review** | Check against style guide and human-factors heuristics |
| **Periodic audit** | Compare deployed displays against the style guide and philosophy |

Reported studies, including work associated with the ASM Consortium, describe improved abnormal-situation detection with HP-HMI-style displays compared with conventional ones. [Unverified] for specific figures, since results depend on the study design and the application. Run site-specific evaluations where the decision is significant.

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Treating ISA-101 as a visual template | Missing lifecycle, philosophy, and governance | Follow the work process, not just the look |
| Restyling without task analysis | Cosmetic change, little benefit | Start from operator tasks and scenarios |
| Too many colors remaining | Loss of pre-attentive impact | Enforce the palette in the style guide |
| Color as the only alarm cue | Missed alarms for some users, poor printouts | Add shape, text, and position |
| Gray and low-contrast text that is hard to read | Fatigue, errors | Check contrast under actual lighting |
| Overloaded Level 1 overview | No quick awareness | Limit to key status, KPIs, and links |
| Raw numbers without context | Slow interpretation | Add range, limits, setpoint, trends |
| Decorative animation retained | Distraction and habituation | Animate only meaningful change |
| Inconsistent library use | Drift from the style guide | Central library, change control, audits |
| Alarm system not rationalized | Presentation cannot fix a flood | Perform rationalization per ISA-18.2 |
| Derived indicators scripted in the HMI | Inconsistent, hard to maintain | Compute in the PLC and bind as tags |
| No change management | Style erosion over years | Governance, versioning, periodic audit |
| Ignoring operator input | Rejection of the new HMI | Co-design and pilot |

### Documentation and Governance

| Artifact | Contents |
| --- | --- |
| **HMI philosophy** | Principles and scope |
| **Style guide** | Detailed rules and examples |
| **Display list and navigation map** | Every display with ID, level, purpose, and links |
| **Library and toolkit documentation** | Object descriptions, data type bindings, usage rules |
| **Task analysis records** | Basis for design decisions |
| **Test records** | FAT, SAT, and usability results |
| **Change log and approvals** | Who changed what, and why |
| **Audit reports** | Conformance to the style guide |
| **Operator training material** | Conventions and scenarios |

Assign **ownership** of the philosophy, style guide, and library, and a process for requesting and approving changes.

### Best Practices

- Treat ISA-101 as a **lifecycle**: define the philosophy and style guide before building displays, and maintain them afterwards.
- Base design on **operator task analysis and abnormal-situation scenarios**, not on the P&ID alone.
- Use a **neutral background and restrained, meaningful color**, and keep alarm colors reserved.
- **Code alarms redundantly** with color, shape, text, and position, and stop flashing on acknowledgment.
- Present **analog values with context**: range, limits, setpoint, trend, and quality.
- **Layer the displays** (overview, area, equipment, diagnostic) and keep the overview focused on awareness.
- Build and enforce a **reusable library** against structured PLC data types.
- Calculate **derived indicators and roll-ups in the PLC** and keep the HMI a presentation layer.
- Show **commanded and actual states separately**, and read modes back from the controller.
- Keep **navigation consistent** and always provide quick access to overview and alarms.
- **Rationalize alarms** (ISA-18.2 / IEC 62682) so the HMI presents only meaningful alarms.
- **Prototype, pilot, and test with operators** under normal and abnormal scenarios.
- **Keep safety functions out of the HMI** and secure access with roles and audit.
- Establish **governance**: ownership, change control, and periodic audits of conformance.
- Confirm the **current edition of ISA-101** and related standards before citing clauses or making compliance claims.

**Key Points**

- ISA-101 provides a lifecycle and work process (philosophy, style guide, toolkit, design, implementation, test, operation, maintenance) for process-automation HMIs, while HP-HMI offers concrete graphic principles that commonly implement it.
- HP-HMI aims for situational awareness (perception, comprehension, projection) using neutral backgrounds, restrained color, redundant alarm coding, analog values with context, minimal decoration, and layered displays.
- Information, not raw data, should be presented, and derived indicators are best computed in the PLC.
- Alarm presentation depends on rationalized alarms (ISA-18.2 / IEC 62682), and the HMI cannot compensate for a poorly designed alarm system.
- Success depends on operator involvement, scenario-based testing, a maintained style guide and library, and change governance.
- Safety functions stay outside the HMI, and numeric thresholds should be validated against the applicable standards and the application.

**Conclusion**

ISA-101 and High Performance HMI principles move HMI design from decorative process pictures to a disciplined, human-factors-based practice that supports operators through normal and abnormal conditions. The standard supplies the work process (philosophy, style guide, toolkit, lifecycle, and maintenance), and HP-HMI supplies proven design techniques (restrained color, redundant alarm coding, contextual analog indication, layered display hierarchy, and consistent navigation). PLC engineers contribute by structuring data for the HMI (derived states, summary tags, quality, modes, and alarm priorities), building reusable library objects, and keeping control and safety logic out of the presentation layer. Success comes from combining task analysis, alarm rationalization, operator-centered prototyping and testing, and ongoing governance, so that the HMI remains consistent and effective over the life of the plant or machine.

**Related Topics**

- ISA-18.2 / IEC 62682 alarm management lifecycle and rationalization
- EEMUA 191 alarm system guidance
- Screen hierarchy and navigation design
- HMI color, symbol, and typography standards
- Faceplate and library object design against PLC data types
- Situational awareness models and human factors in control rooms
- ISO 11064 control room ergonomics and ISO 9241 series
- Operator task analysis and usability testing
- Alarm flood handling and state-based alarm suppression
- Trend and historian display design
- HMI migration and modernization projects
- Machine-level HMI design using HP-HMI principles
- Operator training simulators and scenario testing
- Style guide governance and change management
- Industrial cybersecurity (IEC 62443) and HMI access control