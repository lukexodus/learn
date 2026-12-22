## HMI Design Principles and ISA 101


### Overview

A **Human-Machine Interface (HMI)** is the operator-facing layer of an automation system. It presents process state through graphics, trends, alarm lists, and faceplates, and it accepts operator commands such as setpoint changes, mode changes, and equipment start/stop. HMIs appear in Distributed Control Systems (DCS, plant-wide process control platforms with distributed controllers and shared operator stations), Supervisory Control and Data Acquisition (SCADA, centralized supervisory platforms for dispersed assets), and machine-level panels.

**ANSI/ISA-101.01-2015, "Human Machine Interfaces for Process Automation Systems,"** is the principal standard for HMIs in the process industries. It does not prescribe specific screens. It defines a **lifecycle**, a set of **work processes**, and **required documents** (HMI philosophy, style guide, display and object standards) that an organization uses to produce consistent, effective, and maintainable interfaces.

Why HMI design matters:

- **Situation awareness:** operators must perceive abnormal conditions early, comprehend their meaning, and anticipate what will happen next. These are the three levels of situation awareness in Endsley's model.
- **Abnormal situation management:** research by industry consortia (for example the Abnormal Situation Management Consortium) and widely cited industry studies associate poorly designed interfaces with delayed detection and response to abnormal events. Reported magnitudes of improvement from redesigned displays vary by study and site [specific figures are not asserted here].
- **Consistency and training cost:** a unified style guide reduces training time and operator error across units and sites.
- **Lifecycle cost:** template- and library-based displays are cheaper to build, modify, and migrate than one-off graphics.
- **Safety and human reliability:** HMI design influences response time, error rates, and the effectiveness of alarms as a protection layer.

### Human Factors Foundations

#### Perception and Cognition

- **Pre-attentive processing:** attributes such as color, position, size, and motion are detected rapidly before conscious attention. Reserving a strong attribute (for example saturated color) for abnormal conditions makes deviations pop out.
- **Limited working memory:** operators cannot hold large amounts of unrelated data; displays should externalize memory by showing context (limits, targets, trends) rather than raw numbers alone.
- **Gestalt principles:** proximity, similarity, continuity, closure, and common region guide grouping of related elements without excess borders.
- **Pattern recognition over reading:** analog representations (bars, pointers, trends) are read faster than numeric values when the question is "is this normal and where is it heading."
- **Color vision deficiency:** a substantial share of the male population (commonly cited as roughly 8 percent) has some form of color vision deficiency, so color must never be the only carrier of meaning.

#### Situation Awareness

| Level | Meaning | HMI Support |
| --- | --- | --- |
| 1. Perception | Notice relevant elements | Salient abnormal indicators, alarm presentation |
| 2. Comprehension | Understand what they mean | Context: operating ranges, targets, relationships, trends |
| 3. Projection | Anticipate near-future state | Trends, rate-of-change, predictive indicators, time-to-limit |

#### Quantitative Human Performance Laws

**Fitts's law** (pointing time to a target of width $W$ at distance $D$):

$$MT = a + b \log_2\!\left(1 + \frac{D}{W}\right)$$

where $a$ and $b$ are empirical constants for the device and user. Larger and closer targets are faster to acquire, which supports large navigation buttons and placement of frequently used controls near the point of work. This is especially important on touchscreens.

**Hick's law** (decision time grows with the number of equally likely choices $n$):

$$RT = a + b \log_2(n + 1)$$

Menus and navigation structures with fewer, well-organized choices shorten selection time; deep hierarchies add steps, so a balance is needed.

**Minimum character height** for a viewing distance $d$ and a visual angle $\theta$:

$$h = 2d\tan\!\left(\frac{\theta}{2}\right)$$

For $d = 700$ mm and $\theta = 20$ arcminutes ($0.333^\circ$), $h \approx 4.07$ mm. Commonly cited recommendations for control-room reading tasks are in the range of about 16 to 22 arcminutes for critical text; applicable values come from the site style guide and ergonomic standards (for example ISO 11064 and ISO 9241 families).

**Contrast ratio** (as defined in WCAG, used here as a practical accessibility reference), with relative luminances $L_1$ (lighter) and $L_2$ (darker):

$$CR = \frac{L_1 + 0.05}{L_2 + 0.05}$$

where for each sRGB channel $c \in [0,1]$ the linearized value is $c_{lin} = c/12.92$ if $c \le 0.03928$, otherwise $\left(\frac{c+0.055}{1.055}\right)^{2.4}$, and $L = 0.2126\,R_{lin} + 0.7152\,G_{lin} + 0.0722\,B_{lin}$. Commonly applied minimums are 4.5:1 for normal text and 3:1 for graphical objects and large text.

### The ISA-101 Lifecycle

ISA-101.01 organizes HMI work into lifecycle stages with associated work processes:

| Stage | Purpose | Key Outputs |
| --- | --- | --- |
| **Standards** | Establish how HMIs are designed and built across the organization | HMI philosophy, style guide, display and object templates (toolkit) |
| **Design** | Define the HMI for a specific system or project | Functional specification, task analysis, display hierarchy, detailed display designs, prototypes |
| **Implementation** | Build, test, and deploy | Configured displays, verification and validation records, operator training, commissioning |
| **Operation** | Use the HMI in production | Operator feedback, performance data |
| **Maintenance** | Keep the HMI current and consistent | Managed changes, backups, periodic reviews, continuous improvement |

The lifecycle is iterative: operation and maintenance feedback updates the standards, which update the design of subsequent projects. Management of change applies to all stages after commissioning.

```mermaid
flowchart LR
    A[Standards: Philosophy, Style Guide, Toolkit] --> B[Design: Task Analysis, Hierarchy, Displays]
    B --> C[Implementation: Build, Test, Train, Commission]
    C --> D[Operation: Use and Collect Feedback]
    D --> E[Maintenance: Change Control, Review]
    E -->|Lessons learned| A
    E -->|Modifications| B
    D -->|Operator feedback| E
```

### Required Documents and Work Products

#### HMI Philosophy

The philosophy states the purpose and governing principles of HMIs for the organization:

- Objectives (for example early detection of abnormal situations, consistent operation across units).
- Roles and responsibilities (operators, engineers, human factors specialists, management).
- Principles for information presentation, use of color, alarm integration, and navigation.
- Standards and references the organization follows (ISA-101, ISA-18.2, ISO 11064, internal standards).
- Requirements for user involvement, testing, and training.
- Performance requirements (display call-up time, update rate, availability).
- Security and access control principles.

#### Style Guide

The style guide turns the philosophy into concrete conventions:

- Display hierarchy and navigation rules.
- Color palette with defined meanings (backgrounds, equipment, alarm priorities, status).
- Fonts, sizes, and text conventions.
- Symbols, shapes, and object behaviors (valves, pumps, tanks, instruments, controllers).
- Layout grids, headers, footers, and navigation bar placement.
- Dynamic behavior (what animates, what blinks, update rates).
- Faceplate and popup standards.
- Trend standards (scales, pens, time spans).
- Alarm indication conventions consistent with the alarm system standard.
- Rules for text, abbreviations, and units.

#### Toolkit

The toolkit is the implementation library: display templates, standard objects (faceplates, indicators, equipment symbols), reusable popups, and scripts. Building displays from a controlled library supports consistency and efficient change propagation.

### Display Hierarchy

A structured hierarchy lets the operator move from overview to detail with predictable navigation. A common four-level model, widely used in high-performance HMI practice and consistent with ISA-101 guidance, is:

| Level | Name | Purpose | Typical Content |
| --- | --- | --- | --- |
| 1 | Process overview | Whole-plant or whole-area situation awareness at a glance | Key performance indicators, trends of critical variables, alarm summary by area, status of major units |
| 2 | Unit/area control | Primary operating display for a process unit | Key measurements with context, controller faceplate access, essential equipment, alarm indications |
| 3 | Detail | Detailed view of equipment or a control loop group | Sub-systems, interlock status, expanded data, sequence status |
| 4 | Support and diagnostic | Troubleshooting and engineering information | Raw I/O, communication diagnostics, instrument health, procedure and help displays |

Normal operation should rarely require leaving Levels 1 and 2. Navigation conventions (such as a persistent navigation bar and consistent "back" and "home" behavior) ensure that any display can be reached in a small, predictable number of actions. Guidance in high-performance HMI literature commonly cites a target of reaching any display within about three actions; the actual number is set by the site style guide.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>HMI Display Hierarchy (svg_diagram)</title>
<text x="410" y="24" text-anchor="middle" font-size="16" font-weight="bold">HMI Display Hierarchy (svg_diagram)</text>
<polygon points="410,50 540,120 280,120" fill="#e8eef9" stroke="#34495e" stroke-width="2" />
<text x="410" y="96" text-anchor="middle" font-weight="bold">Level 1</text>
<text x="410" y="112" text-anchor="middle" font-size="11">Process Overview</text>
<polygon points="280,120 540,120 600,190 220,190" fill="#eaf7ee" stroke="#27ae60" stroke-width="2" />
<text x="410" y="150" text-anchor="middle" font-weight="bold">Level 2: Unit / Area Control</text>
<text x="410" y="170" text-anchor="middle" font-size="11">Primary operating displays</text>
<polygon points="220,190 600,190 660,260 160,260" fill="#fff7e0" stroke="#e67e22" stroke-width="2" />
<text x="410" y="220" text-anchor="middle" font-weight="bold">Level 3: Detail</text>
<text x="410" y="240" text-anchor="middle" font-size="11">Equipment, loop groups, sequences, interlocks</text>
<polygon points="160,260 660,260 720,330 100,330" fill="#f3e8fa" stroke="#8e44ad" stroke-width="2" />
<text x="410" y="290" text-anchor="middle" font-weight="bold">Level 4: Support and Diagnostics</text>
<text x="410" y="310" text-anchor="middle" font-size="11">Raw I/O, communications, instrument health, help</text>
<rect x="740" y="60" width="70" height="270" fill="#eeeeee" stroke="#555" />
<text x="775" y="190" text-anchor="middle" font-size="11" transform="rotate(-90 775 190)">Increasing detail</text>
<line x1="775" y1="300" x2="775" y2="90" stroke="#333" stroke-width="2" />
<polygon points="775,84 769,96 781,96" fill="#333" />
<rect x="100" y="350" width="620" height="90" fill="#fdecea" stroke="#c0392b" />
<text x="410" y="374" text-anchor="middle" font-weight="bold">Cross-cutting Elements</text>
<text x="410" y="396" text-anchor="middle" font-size="12">Persistent navigation bar | Alarm banner and summary | Faceplates and popups</text>
<text x="410" y="416" text-anchor="middle" font-size="12">Trend displays | Role-based access | Consistent object library</text>
</svg>

### High-Performance HMI Principles

The high-performance HMI approach, associated with the ASM Consortium and popularized in industry handbooks, is consistent with the intent of ISA-101 and is a widely used basis for modern designs. Its central ideas:

#### 1. Situation Awareness Over Data Display

Displays emphasize the answer to "is the process behaving normally, and where is it heading," not simply a screen of numbers. Each key value is shown with context: normal range, alarm limits, target or setpoint, and a short trend.

#### 2. Muted Palette With Color Reserved for Abnormal Conditions

- **Background:** a neutral light gray (commonly mid-light gray) or dark neutral background that reduces glare and fatigue in a continuously staffed room. Both light and dark themes are used; the choice follows lighting conditions and the site style guide.
- **Normal equipment and process:** shades of gray, with minimal saturated color.
- **Abnormal and alarm:** saturated colors (for example red, orange, yellow) appear only for alarmed or abnormal elements, so deviations stand out immediately.
- **Color is paired with a redundant cue** such as shape, text, or position, so the information survives color vision deficiency and monochrome printing.

#### 3. Analog Indicators With Embedded Context

Measurements that operators judge against a range are shown as bar or pointer indicators with the normal operating range, alarm limits, and setpoint marked. The pointer's normalized position is:

$$p = \frac{PV - L_{min}}{L_{max} - L_{min}}$$

where $L_{min}$ and $L_{max}$ are the scale limits. The numeric value is displayed beside the indicator for precision. Human perception of position within a range is faster than reading digits, and shifts toward a limit are visible without conscious reading.

#### 4. Appropriate Use of Trends

Trends show history and direction. Good practice includes embedded sparklines on overview displays, consistent time scales, clearly labeled units, limit and setpoint lines, and a small number of pens (commonly no more than a handful) per chart for legibility.

#### 5. Simple, Non-Distracting Graphics

- No three-dimensional or photorealistic equipment, gradients, or drop shadows that add visual noise without information.
- Minimal animation. Motion draws attention, so it is reserved for conditions that need attention (for example an unacknowledged alarm indication).
- Thin, neutral process lines. Flow direction shown only where it conveys meaning.
- No decorative elements. Every visible object has an operational purpose.

#### 6. Consistency and Predictability

The same object always looks and behaves the same way: equipment symbols, state colors, interlock indications, and faceplate layouts. Consistency reduces cognitive load and error.

#### 7. Navigation Matched to Tasks

The structure follows operator tasks identified by task analysis rather than the plant's physical layout. Frequent tasks are one or two actions away.

#### 8. Alarm Integration

Alarm indication is integrated into graphics (borders, alarm indicator symbols, banner) and linked to alarm help and relevant faceplates, consistent with the alarm system standard ISA-18.2 and IEC 62682. Alarm priority indication uses unique shape plus color, with consistent placement.

### Traditional Versus High-Performance Displays

| Aspect | Traditional "P&ID mimic" display | High-performance display |
| --- | --- | --- |
| Color use | Many saturated colors throughout | Muted gray palette, color only for abnormal |
| Value presentation | Raw numbers floating near equipment | Numbers plus analog indicator with context |
| Equipment graphics | Detailed, three-dimensional, decorative | Simple, flat, symbolic |
| Information density | All instruments of a P&ID on one screen | Selected key information at the right level |
| Trends | Separate, hard to access | Embedded sparklines and linked trend popups |
| Navigation | Plant-layout-based, ad hoc | Hierarchical, task-based, consistent |
| Abnormal detection | Operator must read values to notice problems | Abnormal states visually salient |
| Maintainability | One-off graphics | Object library and templates |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Analog Indicator With Context, Illustrative Concept (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-size="16" font-weight="bold">Analog Indicator With Context, Illustrative Concept (svg_diagram)</text>
<rect x="20" y="40" width="360" height="270" fill="#d0d0d0" stroke="#555" />
<text x="200" y="64" text-anchor="middle" font-weight="bold">Traditional: Number Only</text>
<text x="60" y="110" fill="#000">FIC-101</text>
<rect x="140" y="92" width="100" height="26" fill="#ffffff" stroke="#000" />
<text x="190" y="111" text-anchor="middle" font-family="monospace">41.2 m3/h</text>
<text x="60" y="160">LIC-301</text>
<rect x="140" y="142" width="100" height="26" fill="#ffffff" stroke="#000" />
<text x="190" y="161" text-anchor="middle" font-family="monospace">52.1 %</text>
<text x="60" y="210">PIC-401</text>
<rect x="140" y="192" width="100" height="26" fill="#ffffff" stroke="#000" />
<text x="190" y="211" text-anchor="middle" font-family="monospace">4.4 bar</text>
<text x="200" y="270" text-anchor="middle" font-size="11">Is 4.4 bar normal? Rising? Near a limit?</text>
<text x="200" y="288" text-anchor="middle" font-size="11">The operator must remember limits and history.</text>
<rect x="420" y="40" width="360" height="270" fill="#d0d0d0" stroke="#555" />
<text x="600" y="64" text-anchor="middle" font-weight="bold">High-Performance: Context Included</text>
<text x="440" y="110">PIC-401 (bar)</text>
<rect x="440" y="120" width="220" height="14" fill="#ffffff" stroke="#000" />
<rect x="520" y="120" width="80" height="14" fill="#9a9a9a" />
<rect x="440" y="120" width="30" height="14" fill="#c8c8c8" />
<rect x="630" y="120" width="30" height="14" fill="#c8c8c8" />
<polygon points="600,118 594,108 606,108" fill="#000" />
<text x="560" y="150" font-size="10" text-anchor="middle">Normal range</text>
<text x="440" y="165" font-size="10">0</text>
<text x="652" y="165" font-size="10">6</text>
<rect x="680" y="114" width="80" height="26" fill="#ffffff" stroke="#000" />
<text x="720" y="132" text-anchor="middle" font-family="monospace">4.4</text>
<polyline points="440,215 470,212 500,214 530,208 560,200 590,190 620,184 650,176" fill="none" stroke="#000" stroke-width="2" />
<line x1="440" y1="170" x2="660" y2="170" stroke="#d00000" stroke-dasharray="4,3" />
<text x="664" y="174" font-size="10" fill="#a00000">High limit</text>
<text x="440" y="236" font-size="10">Trend (last 30 min)</text>
<text x="600" y="270" text-anchor="middle" font-size="11">Position, range, limit, and direction are visible at a glance.</text>
<text x="600" y="288" text-anchor="middle" font-size="11">Color appears only when the value becomes abnormal.</text>
</svg>

### Color Strategy

A typical color specification assigns meaning, avoids ambiguity, and reserves strong colors for alarms:

| Purpose | Typical Treatment |
| --- | --- |
| Display background | Neutral gray (light or dark theme per site standard) |
| Static equipment outlines and pipes | Mid to dark gray, thin lines |
| Normal process values | Black or dark gray text |
| Equipment status (running, stopped, open, closed) | Distinguished by shape/fill pattern and label, with restrained color |
| Alarm priority: critical / high | Strong red with a unique shape indicator |
| Alarm priority: medium | Orange or amber with a unique shape indicator |
| Alarm priority: low | Yellow or similar with a unique shape indicator |
| Communication failure / bad quality | Distinct (for example magenta or hatched) indication, different from alarm colors |
| Selected / focus | Highlighted outline consistent across the system |

Colors and shapes must stay consistent across all displays, faceplates, trends, alarm lists, and annunciators. Avoid using red and green alone as the discriminator. Many sites avoid green for "running" because it can imply "safe" or "normal" and is also confusing for operators who see it on both running and stopped equipment, depending on the equipment convention. The style guide fixes the convention.

**Illustrative Python: palette contrast check**

```python
def lin(c8):
    c = c8 / 255.0
    return c / 12.92 if c <= 0.03928 else ((c + 0.055) / 1.055) ** 2.4

def luminance(hex_color):
    h = hex_color.lstrip("#")
    r, g, b = (int(h[i:i + 2], 16) for i in (0, 2, 4))
    return 0.2126 * lin(r) + 0.7152 * lin(g) + 0.0722 * lin(b)

def contrast(fg, bg):
    l1, l2 = sorted((luminance(fg), luminance(bg)), reverse=True)
    return (l1 + 0.05) / (l2 + 0.05)

background = "#D0D0D0"
checks = [
    ("Primary text",       "#000000", 4.5),
    ("Secondary text",     "#606060", 4.5),
    ("Alarm graphic red",  "#D00000", 3.0),
    ("Alarm text red",     "#A00000", 4.5),
]

for name, color, minimum in checks:
    cr = contrast(color, background)
    verdict = "PASS" if cr >= minimum else "FAIL"
    print(f"{name:<18} {color}  CR={cr:5.2f}  (min {minimum})  {verdict}")
```

**Output (illustrative):**



```
Primary text       #000000  CR=13.62  (min 4.5)  PASS
Secondary text     #606060  CR= 4.08  (min 4.5)  FAIL
Alarm graphic red  #D00000  CR= 3.70  (min 3.0)  PASS
Alarm text red     #A00000  CR= 5.46  (min 4.5)  PASS
```

The check shows that a dark gray acceptable for graphic elements can still fail as small text on a mid-light gray background, and that a darker red is needed for alarm text than for alarm symbols. Contrast ratio is a screening aid; final selections should also be verified under actual control-room lighting and with operators.

### Typography and Layout

- **Typeface:** a clear sans-serif face with distinguishable characters (for example avoiding confusion between 1, l, and I; 0 and O). Numerics are often shown in a monospaced or tabular-figure font so digits align.
- **Case and size:** mixed case is generally more readable than all capitals for sentences; critical labels and values use larger sizes with defined minimum heights derived from viewing distance (see the minimum character height relation above).
- **Units:** always displayed with the value; the same unit conventions across displays.
- **Layout grid:** consistent regions for header, navigation, alarm banner, main process area, and status/footer. Key information sits at positions with high visibility, and related items are grouped by proximity.
- **Whitespace:** adequate spacing improves grouping and reduces the need for boxes and lines.
- **Abbreviations:** controlled and consistent, defined in the style guide.
- **Screen real estate:** multi-monitor consoles are organized by function (for example overview on a dedicated screen, alarms on another, operating displays and trends on others).

### Objects and Faceplates

An **object** is a reusable graphic and behavior pair bound to a control entity (valve, motor, PID controller, analog input, interlock group). A **faceplate** is the popup or docked panel for interacting with it.

Standard faceplate design practices:

- Consistent layout: identification and mode at the top, process variable and setpoint with analog indicators in the middle, output and command controls below, status and interlock indications visible, and a link to a trend and to alarm help.
- Clear mode indication (manual, automatic, cascade, remote) with unmistakable visual state.
- **Safe operation:** setpoint and output limits enforced by the controller, entry confirmation for critical changes, and clear feedback of the pending versus applied value.
- Role-based enabling of controls. Read-only users see data but no command buttons.
- Interlock and permissive display explaining *why* a command is blocked.
- Alarm status and quality flags visible. Bad quality is indicated unambiguously and never shown as a normal-looking number.

#### Operator Command Safety

- **Two-step commands** (select then execute) for high-consequence actions, comparable to select-before-operate in control protocols.
- **Confirmation dialogs** reserved for consequential actions to avoid habituation (excessive confirmation causes reflexive clicking).
- **Range checking and rate limiting** on setpoint entries.
- **Audit logging** of every operator action with user, time, previous and new values.
- **Lockout and authority levels** for critical equipment and for engineering functions.

### Alarm Presentation on the HMI

The HMI is the point at which alarm system design reaches the operator. Key integration rules:

- Alarm **banner** shows the most critical active alarms; the **alarm summary** lists all active alarms with sorting, filtering, and acknowledgement.
- Alarm indicators on graphics use a standard symbol family: priority-specific shape and color, plus text such as the priority code, placed adjacent to the alarmed value.
- Unacknowledged alarms use a distinguishing attribute (for example flashing of the indicator, which is limited and consistent) while acknowledged alarms are steady.
- A returned-to-normal-but-unacknowledged state has its own indication.
- Shelved, suppressed, and out-of-service alarms are accessible through dedicated lists so that operators know which protections are disabled.
- Alarm help provides cause, consequence, expected operator action, and links to the relevant displays.

### Task Analysis and Display Design Process

1. **Identify users and roles:** console operator, field operator, shift supervisor, engineer, maintenance, and management viewers.
2. **Task analysis:** list operator tasks for normal operation, startup, shutdown, abnormal events, and emergencies. Note the information each task needs and the actions performed.
3. **Define information requirements:** measurements, calculated values, equipment states, alarms, and procedures needed per task.
4. **Design the hierarchy:** assign information to levels and define navigation.
5. **Prototype:** low-fidelity layouts reviewed by operators, then functional prototypes tested against scenarios.
6. **Build from the toolkit:** use standard objects and templates.
7. **Verify and validate:** verification checks conformance to the style guide and functional specification; validation tests that operators can perform tasks effectively with the HMI, ideally in a simulator or on a test system.
8. **Train and commission:** operator training with the new displays, including abnormal-situation drills.
9. **Monitor and improve:** collect feedback and performance data, review periodically.

### Usability Evaluation

Methods and metrics used in HMI evaluation:

- **Task completion time and error rate** for defined scenarios (for example responding to a simulated upset).
- **Time to detect abnormal condition** in scenarios where an unannounced disturbance is introduced.
- **Subjective workload** measures such as the NASA Task Load Index (NASA-TLX).
- **Subjective usability** measures such as the System Usability Scale (SUS).
- **Operator walkthroughs and think-aloud sessions.**
- **Eye-tracking studies** in research or detailed evaluation settings.
- **Post-deployment data:** navigation frequency (displays rarely used or constantly visited), alarm response times, operator-initiated changes, and incident reviews.

Quantitative targets are set locally. Studies of redesigned interfaces report improvements in detection and response, but the magnitude depends on the baseline, process, and implementation quality [Inference; avoid assuming a specific figure for a given site].

### Technology and Platform Considerations

- **Client types:** thick client, thin client or terminal services, and HTML5 web clients. Web HMIs support multi-device access and simplified deployment, with attention to rendering performance and security.
- **Responsive design:** large control-room displays versus tablets for field operators. Touch interfaces need larger targets (see Fitts's law) and protection against accidental touch.
- **Performance:** display call-up time and data refresh should meet the philosophy's requirements (call-up times on the order of one to a few seconds and update rates of about one second for typical process data are common targets; faster updates are used for fast dynamics, and the values are site-defined).
- **Data connectivity:** HMI tags bound to controller data via the system's native protocol or OPC UA, with quality and timestamp preserved.
- **Redundancy:** redundant servers and clients, with defined behavior on loss of communication (stale data clearly marked).
- **Cybersecurity:** role-based access control, individual accounts, session timeouts, secure remote access, hardened operating systems, whitelisting, and segmentation per IEC 62443.
- **Version control and backup:** displays and libraries under configuration management with documented change history.
- **Mobile and wearable devices and augmented reality:** emerging Industry 4.0 uses such as field operator tablets and AR overlays of live data on equipment; maturity and standardization vary by vendor [Speculation on long-term adoption].

### Example: Distillation Column Unit Display (Level 2)

**Scenario:** A distillation column currently has a P&ID-style display with 60 numeric fields in assorted colors. The redesign produces a Level 2 unit display built from standard objects.

**Design decisions (illustrative):**

- **Header and navigation bar:** unit name, mode summary, alarm count by priority, and links to Level 1, sibling units, and Level 3 details.
- **Center:** simplified column symbol with four key analog indicators placed at their process positions: top temperature (TIC-201), column pressure (PIC-401), reflux drum level (LIC-301), bottoms level (LIC-302). Each shows PV, SP, normal range, alarm limits, and a 30-minute sparkline.
- **Controller faceplate access:** clicking a loop opens a standard PID faceplate.
- **Equipment:** reflux pump and reboiler shown with running/standby state and interlock indicators.
- **Alarm area:** banner and unit-filtered alarm summary.
- **Calculated indicator:** reflux ratio and a derived "time to high pressure limit" estimate shown as a context-aware KPI [feasibility depends on the process model available].
- **Color:** gray base. An alarmed pressure indication changes to the high-priority symbol with shape plus color.

**Illustrative style guide excerpt (generic pseudo-configuration, not tied to a vendor):**

```yaml
hmi_style_guide:
  version: "1.4"
  display_levels:
    1: process_overview
    2: unit_control
    3: detail
    4: support_diagnostics
  navigation:
    persistent_bar: true
    max_actions_to_any_display: 3
  palette:
    background: "#D0D0D0"
    process_line: "#606060"
    text_primary: "#000000"
    alarm_high: {color: "#D00000", shape: triangle_filled, code: "H"}
    alarm_medium: {color: "#E07000", shape: triangle_outline, code: "M"}
    alarm_low: {color: "#C8A800", shape: circle, code: "L"}
    bad_quality: {color: "#A000A0", pattern: hatched}
  typography:
    family: "Segoe UI"
    numeric_family: "Consolas"
    min_char_height_arcmin: 20
    viewing_distance_mm: 700
  animation:
    allowed: [unacknowledged_alarm_indicator]
    blink_rate_hz: 1.0
  objects:
    analog_indicator:
      show: [pv_value, bar, normal_range, alarm_limits, setpoint, sparkline_30min]
    pid_faceplate:
      sections: [identification, mode, pv_sp_indicator, output, interlocks, alarms, links]
      command_safety:
        setpoint_limits: from_controller
        confirm_critical_changes: true
        audit_log: true
  performance:
    display_callup_s_max: 2.0
    refresh_s: 1.0
```

The structure is illustrative. Actual style guides are authored as documents and implemented in the vendor's HMI development tools.

**Illustrative display object definition (generic pseudo-configuration):**

```yaml
object:
  type: analog_indicator
  binding: {tag: PIC-401, pv: PIC-401.PV, sp: PIC-401.SP, quality: PIC-401.PV.Q}
  scale: {min: 0.0, max: 6.0, unit: "bar"}
  ranges:
    normal: [2.8, 3.6]
    alarm_limits: {LL: 0.5, L: 1.0, H: 4.5, HH: 5.2}
  appearance:
    bar_color_normal: gray
    on_alarm: use_alarm_symbol_and_priority_color
    on_bad_quality: show_hatched_and_hide_value_color
  sparkline: {window_min: 30, samples: 120}
```

### Common Design Pitfalls

- Copying the P&ID onto the screen and calling it an HMI.
- Using many saturated colors, so that alarm colors lose their signal value.
- Showing raw numbers without limits, ranges, or trends.
- Three-dimensional and animated graphics that add visual noise and slow rendering.
- Inconsistent objects and conventions across units and projects.
- Navigation that follows plant geography rather than tasks, causing excessive display switching.
- Alarm indications that differ from the alarm system's priority conventions.
- Hiding bad-quality or stale data behind normal-looking numbers.
- Excessive confirmation prompts, leading operators to click through reflexively.
- Excluding operators from design and testing.
- No style guide or toolkit, so every display is a custom effort.
- No management of change for displays, causing drift and undocumented modifications.

### Standards and References

- ANSI/ISA-101.01-2015: Human Machine Interfaces for Process Automation Systems.
- ANSI/ISA-18.2 and IEC 62682: alarm system management (alarm presentation and integration).
- ISA-5.5: graphic symbols for process displays.
- EEMUA 201: process plant control desks utilizing human-computer interfaces.
- ISO 11064: ergonomic design of control centers.
- ISO 9241 series (including ISO 9241-210): ergonomics of human-system interaction and human-centered design.
- ISA-95 / IEC 62264 and ISA-88 / IEC 61512: models used to structure plant, unit, and equipment hierarchies in displays.
- IEC 62443: industrial cybersecurity, applicable to HMI hosts and access control.
- WCAG: contrast and accessibility guidance used as a practical reference for color decisions.
- ASM Consortium guidelines and published high-performance HMI literature.

### Conclusion

HMI design determines how well operators perceive, understand, and respond to the state of a process. ISA-101 provides the lifecycle and document framework (philosophy, style guide, toolkit, design, implementation, operation, and maintenance), while high-performance HMI principles supply the practical design approach: situation awareness first, a muted palette with color reserved for abnormal conditions, analog indicators with embedded context, simple and consistent graphics, a task-based display hierarchy, and tight integration with alarm management. Human-factors laws and contrast calculations guide size, placement, and color choices, while task analysis, operator participation, and usability testing keep designs grounded in real work. Numeric guidance cited in this reference (character angles, contrast thresholds, navigation depth, response times) represents commonly used starting values that should be adapted and approved in each organization's HMI philosophy and style guide, and platform capabilities vary by vendor and version.

**Related Topics**

- Task analysis and operator workload assessment methods
- Situation awareness models and abnormal situation management
- Alarm management lifecycle and ISA-18.2 alarm presentation
- Faceplate and object library engineering
- Trend and historian display design
- Control room ergonomics and console layout (ISO 11064)
- HTML5 web HMI architectures and responsive design
- Mobile, wearable, and augmented reality interfaces for field operators
- HMI security, role-based access, and operator authority levels
- HMI migration and modernization from legacy graphics
- Usability testing, simulator-based validation, and operator training