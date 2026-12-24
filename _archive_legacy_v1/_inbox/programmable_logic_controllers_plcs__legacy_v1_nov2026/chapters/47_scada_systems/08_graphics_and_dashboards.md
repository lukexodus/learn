## Graphics and Dashboards


### Overview

In a SCADA (Supervisory Control and Data Acquisition) system, **graphics** are the operator displays that show the state of the process and accept supervisory commands. **Dashboards** are summary views that aggregate live and historical data into indicators, charts, and KPIs (Key Performance Indicators) for monitoring and decision support. Both are built on **data binding**, the association between a tag (a named data point sourced from a PLC, RTU, or calculation) and a property of a graphical object such as a fill color, a numeric text, a bar length, or visibility.

The two serve different people and purposes:

| Aspect | Operator graphics (HMI displays) | Dashboards |
| --- | --- | --- |
| Primary users | Control room operators, field technicians | Supervisors, engineers, maintenance, management |
| Primary goal | Detect abnormal situations quickly, act correctly | Understand performance, trends, and status |
| Time focus | Real time and the last minutes to hours | Shift, day, week, or longer; real time for some |
| Interaction | Commands, setpoints, acknowledgments | Filtering, drill-down, comparison |
| Data volume per view | Dozens to a few hundred live tags | Aggregated values from many tags and sources |
| Design standards | ISA-101, human factors guidance, site style guide | Data visualization practice, brand and reporting standards |
| Failure consequence | Delayed or wrong operator response | Misleading decisions |

**Key Points**

- Graphics exist to support **situation awareness**: perceiving what is happening, understanding what it means, and anticipating what comes next. Decoration that does not serve this goal is a cost.
- ISA-101, "Human Machine Interfaces for Process Automation Systems," was published in 2015. It takes a lifecycle approach to managing HMIs rather than a one-time design exercise. [parameter1](https://cdn.base.parameter1.com/mindful/im/workspaces/default/uploads/2026/05/high-performance-hmis-key-to-next-level-of-user-experience-and-operational-efficiency.GAbV8ypC1M.pdf)[yokogawa](https://www.yokogawa.com/mx/library/resources/media-publications/isa-101-toward-a-more-effective-hmi-strategy/)
- High-performance design uses restrained color, consistent shapes, and analog indicators with context, so that abnormal conditions stand out. Typical guidance calls for neutral low-contrast gray backgrounds, flat two-dimensional elements, and saturated colors reserved for abnormal conditions and prioritized alarms. [open-exam-prep](https://open-exam-prep.com/study-guides/isa-cap/system-design-hmi-alarms-enterprise/hmi-design-isa101)
- Dashboards need the same discipline: define the audience and decision first, then choose metrics and visuals.
- Graphics must degrade honestly. Bad communication, stale data, and forced values must be visible, never hidden behind a normal-looking number.
- Vendor products and standards evolve. Treat vendor features and standards references here as a snapshot and verify against current documentation.

---

### Human Factors Foundations

#### Situation Awareness Levels

| Level | Meaning | Display support |
| --- | --- | --- |
| 1. Perception | Notice the relevant elements | Clear alarm indication, analog indicators with limits, status coding |
| 2. Comprehension | Understand the meaning of those elements | Context: setpoints, deviation, ranges, equipment relationships |
| 3. Projection | Anticipate what happens next | Trends, rate of change, predicted limits, procedure links |

#### Cognitive Principles Applied to Displays

| Principle | Application |
| --- | --- |
| Pre-attentive attributes (color, position, size, motion) are processed before conscious attention | Reserve the strongest cues for abnormal conditions |
| Limited working memory | Show related values together; avoid forcing operators to remember values across screens |
| Pattern recognition | Use consistent layouts and symbols so deviations look different from normal |
| Recognition is easier than recall | Show names, units, and limits on the screen rather than relying on memory |
| Cognitive load rises under stress | Keep critical displays simple and uncluttered |
| Change blindness | Avoid constant animation, since it masks meaningful change |

#### Color Vision and Accessibility

Roughly 1 in 12 men and 1 in 200 women have some form of color vision deficiency (commonly cited figures, which vary by population). Therefore:

- Never rely on color alone. Pair color with shape, position, text, or an icon.
- Avoid red and green as the only distinguishing pair.
- Check contrast ratios, and test displays with a color vision deficiency simulator.

The WCAG contrast ratio between two colors is:

$$CR = \frac{L_1 + 0.05}{L_2 + 0.05}$$

where $L_1$ is the relative luminance of the lighter color and $L_2$ of the darker color. Relative luminance is computed from linearized sRGB channels $R$, $G$, $B$:

$$L = 0.2126\,R + 0.7152\,G + 0.0722\,B$$

Common minimums are 4.5:1 for normal text and 3:1 for large text and graphical objects.

**Example**

Gray background `#D0D0D0` ($L \approx 0.631$) with dark gray text `#333333` ($L \approx 0.033$):

$$CR = \frac{0.631 + 0.05}{0.033 + 0.05} \approx 8.2$$

A saturated red `#CC0000` ($L \approx 0.128$) on the same background:

$$CR = \frac{0.631 + 0.05}{0.128 + 0.05} \approx 3.8$$

**Output**

```text
#333333 on #D0D0D0 : 8.2:1  (passes 4.5:1 for text)
#CC0000 on #D0D0D0 : 3.8:1  (passes 3:1 for graphical objects, fails 4.5:1 for small text)
```

Red alarm text on a gray background therefore needs either a larger or bolder size, or a filled red box with white text (about 5.9:1 against pure white).

#### Touch Target Size and Fitts's Law

For touch and mouse operation, the movement time to a target depends on distance $D$ and target width $W$:

$$T = a + b\,\log_2\!\left(1 + \frac{D}{W}\right)$$

where $a$ and $b$ are empirical constants for the device and user.

**Example**

Illustrative constants $a = 0.10\ \text{s}$ and $b = 0.15\ \text{s/bit}$, with $D = 150\ \text{mm}$:

| Button width $W$ | Index of difficulty | Movement time $T$ |
| --- | --- | --- |
| 20 mm | $\log_2(1 + 7.5) = 3.09$ bits | $0.10 + 0.15 \times 3.09 \approx 0.56$ s |
| 10 mm | $\log_2(1 + 15) = 4.00$ bits | $0.10 + 0.15 \times 4.00 = 0.70$ s |

Larger targets are faster and reduce mis-touches, which matters for operators wearing gloves or working in vibration. Commonly used minimum touch target sizes are on the order of 9 to 10 mm, with larger sizes for gloves. [Inference] Confirm sizes with real operators on the actual hardware.

---

### Standards and Design Philosophy

| Reference | Relevance |
| --- | --- |
| ISA-101 | Process automation HMI standard covering the HMI lifecycle, philosophy, style guide, display hierarchy, and navigation |
| ISA-18.2 / IEC 62682 | Alarm management lifecycle; graphics must show alarm priority and state consistently with the alarm system |
| ISO 11064 | Ergonomic design of control centers (layout, displays, environment) |
| EEMUA 191 | Alarm system design and operator workload guidance |
| ISA-5.1 | Instrumentation symbols and identification, the basis for tag and instrument labeling on P&IDs |
| IEC 61131-3 and related | PLC programming; the PLC data structure that graphics bind to |
| WCAG | Contrast and accessibility guidance for web-delivered displays |

ISA-101 is a guidance framework rather than a rigid rulebook. It expects each site to write its own HMI philosophy and style guide and to apply them consistently.

#### ISA-101 Lifecycle in Practice

```mermaid
flowchart LR
    A["HMI philosophy: goals, users, principles"] --> B["Style guide: colors, symbols, layouts, navigation"]
    B --> C["Design: display hierarchy and templates"]
    C --> D["Prototype and operator review"]
    D --> E["Build and integrate with tags and alarms"]
    E --> F["Test: functional, usability, performance"]
    F --> G["Commission and train"]
    G --> H["Operate and monitor use"]
    H --> I["Manage change and improve"]
    I --> C
```

---

### Display Hierarchy and Navigation

ISA-101 describes a four-tiered display hierarchy. A common interpretation: [orise](https://orise.com/?p=21844)

| Level | Name | Purpose | Typical content |
| --- | --- | --- | --- |
| 1 | Process or area overview | Whole-process awareness at a glance | Key performance indicators, alarm summary, trends of the most important variables, unit status |
| 2 | Unit or process control | Day-to-day operation of one unit | Main equipment, key analog indicators, control access, sparklines |
| 3 | Equipment detail or diagnostics | Detailed operation of one item | Faceplates, interlock status, detailed trends, tuning parameters |
| 4 | Support and help | Reference and troubleshooting | Procedures, P&IDs, help text, maintenance data, configuration |

```mermaid
flowchart TD
    BAN["Persistent banner: alarm summary, navigation bar, user, time, comm status"] -.-> L1
    L1["Level 1: Area overview"] --> L2A["Level 2: Unit A control"]
    L1 --> L2B["Level 2: Unit B control"]
    L2A --> L3A["Level 3: Pump P-101 faceplate and diagnostics"]
    L2A --> L3B["Level 3: Tank T-101 detail"]
    L3A --> L4["Level 4: Procedures, P&ID, help, maintenance"]
    L3B --> L4
    L2B --> L3C["Level 3: Reactor R-201 detail"]
    L3C --> L4
```

#### Navigation Design Rules

| Rule | Reason |
| --- | --- |
| Keep a persistent banner with alarm summary, time, user, and navigation | The operator always knows the system state and how to reach any area |
| Reach any frequently used display in few steps | Reduces time under pressure |
| Use consistent placement for navigation, alarms, and common controls | Builds muscle memory |
| Provide breadcrumb or "where am I" indication | Prevents disorientation |
| Link alarms directly to the relevant display | Faster diagnosis |
| Avoid deep nesting and hidden menus for critical functions | Critical functions must be reachable quickly |
| Limit popups and keep them non-blocking | Popups can cover alarms or process information |
| Support multi-monitor layouts with defined roles per monitor | Common practice in control rooms |

---

### Visual Design Language

#### Illustrative High-Performance Display

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 450" width="860" height="450" role="img" aria-label="Example high-performance unit overview display with gray normal state and one red abnormal indicator">
<rect x="0" y="0" width="860" height="450" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">High-Performance Unit Overview Example (svg_diagram)</text>
<rect x="20" y="40" width="820" height="385" fill="#D0D0D0" stroke="#555555" stroke-width="2" />
<rect x="20" y="40" width="820" height="34" fill="#B8B8B8" stroke="#555555" stroke-width="1" />
<text x="34" y="63" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Mixing Unit 1 Overview (Level 2)</text>
<rect x="560" y="46" width="90" height="22" fill="#F2F2F2" stroke="#555555" />
<text x="605" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Comm: OK</text>
<rect x="660" y="46" width="170" height="22" fill="#CC0000" stroke="#7f0000" />
<text x="745" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">1 HIGH PT-103</text>
<text x="120" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">T-101</text>
<rect x="60" y="110" width="120" height="200" rx="4" fill="#F2F2F2" stroke="#555555" stroke-width="2" />
<rect x="62" y="182" width="116" height="126" fill="#9AA5AE" />
<text x="120" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">3.2 m</text>
<text x="120" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">64 percent</text>
<line x1="120" y1="310" x2="120" y2="390" stroke="#444444" stroke-width="4" />
<line x1="120" y1="390" x2="360" y2="390" stroke="#444444" stroke-width="4" />
<line x1="260" y1="390" x2="260" y2="372" stroke="#444444" stroke-width="4" />
<line x1="360" y1="390" x2="360" y2="372" stroke="#444444" stroke-width="4" />
<circle cx="260" cy="350" r="22" fill="#5A5A5A" stroke="#333333" stroke-width="2" />
<text x="260" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">RUN</text>
<circle cx="360" cy="350" r="22" fill="#F2F2F2" stroke="#555555" stroke-width="2" />
<text x="360" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">OFF</text>
<text x="260" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">P-101</text>
<text x="360" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">P-102</text>
<line x1="260" y1="328" x2="260" y2="300" stroke="#444444" stroke-width="4" />
<line x1="360" y1="328" x2="360" y2="300" stroke="#444444" stroke-width="4" />
<line x1="260" y1="300" x2="520" y2="300" stroke="#444444" stroke-width="4" />
<text x="430" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">To Reactor R-201</text>
<text x="560" y="112" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">TT-101 Temperature</text>
<text x="800" y="112" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">128 °C</text>
<rect x="560" y="122" width="240" height="12" fill="#F2F2F2" stroke="#555555" />
<line x1="584" y1="119" x2="584" y2="137" stroke="#555555" stroke-width="1.5" />
<line x1="608" y1="119" x2="608" y2="137" stroke="#555555" stroke-width="1.5" />
<line x1="740" y1="119" x2="740" y2="137" stroke="#555555" stroke-width="1.5" />
<line x1="776" y1="119" x2="776" y2="137" stroke="#555555" stroke-width="1.5" />
<polygon points="713.6,138 707.6,148 719.6,148" fill="#333333" />
<text x="560" y="164" font-family="Arial, sans-serif" font-size="10" fill="#111111">0</text>
<text x="800" y="164" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#111111">200</text>
<text x="560" y="182" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">FT-102 Flow</text>
<text x="800" y="182" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">42 m3/h</text>
<rect x="560" y="192" width="240" height="12" fill="#F2F2F2" stroke="#555555" />
<line x1="608" y1="189" x2="608" y2="207" stroke="#555555" stroke-width="1.5" />
<line x1="752" y1="189" x2="752" y2="207" stroke="#555555" stroke-width="1.5" />
<polygon points="660.8,208 654.8,218 666.8,218" fill="#333333" />
<text x="560" y="234" font-family="Arial, sans-serif" font-size="10" fill="#111111">0</text>
<text x="800" y="234" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#111111">100</text>
<text x="560" y="252" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PT-103 Pressure</text>
<rect x="716" y="239" width="84" height="18" fill="#CC0000" stroke="#7f0000" />
<text x="758" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">H 7.8 bar</text>
<rect x="560" y="262" width="240" height="12" fill="#F2F2F2" stroke="#555555" />
<line x1="770" y1="259" x2="770" y2="277" stroke="#555555" stroke-width="1.5" />
<line x1="788" y1="259" x2="788" y2="277" stroke="#555555" stroke-width="1.5" />
<polygon points="794,278 788,288 800,288" fill="#CC0000" />
<text x="560" y="300" font-family="Arial, sans-serif" font-size="10" fill="#111111">0</text>
<text x="800" y="300" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#111111">8</text>
<text x="560" y="318" font-family="Arial, sans-serif" font-size="11" fill="#111111">PT-103 last 30 min (dashed line: H limit)</text>
<rect x="560" y="322" width="240" height="60" fill="#F2F2F2" stroke="#555555" />
<line x1="560" y1="329.5" x2="800" y2="329.5" stroke="#555555" stroke-width="1" stroke-dasharray="5,3" />
<polyline points="565,335.5 590,334.75 615,334 640,332.5 665,330.25 690,328.75 715,327.25 740,325.75 765,324.25 790,323.5" fill="none" stroke="#333333" stroke-width="2" />
<text x="430" y="412" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Gray means normal. Saturated color appears only for abnormal conditions. Values carry range, limits, and trend context.</text>
</svg>

#### Color Strategy

| Use | Guidance |
| --- | --- |
| Background | Neutral light or mid gray, or a dark neutral for dim control rooms; consistent across all displays |
| Normal equipment and values | Muted, low-saturation tones |
| Process lines | Thin or medium dark gray lines; use line style, not only color, to distinguish services |
| Alarm priority colors | Reserved for alarms and consistent with the site alarm philosophy (ISA-18.2 priority-to-color mapping) |
| Equipment state | Use shape, fill pattern, or text (for example RUN and OFF) rather than red and green alone |
| Interactive elements | Distinct, consistent style for buttons and input fields |
| Selection and focus | A single highlight color not used for alarms |

A typical priority scheme uses a small number of levels (three or four), each with a distinct color, shape marker, and priority number, so that priority is readable even without color.

#### Shape and Symbol Standards

| Element | Guidance |
| --- | --- |
| Equipment symbols | Simple, consistent, flat shapes; avoid skeuomorphic 3D realism |
| Instrument tags | Follow ISA-5.1 identification conventions |
| Flow direction | Arrowheads or consistent left-to-right and top-to-bottom flow |
| State indication | Same shape and position for each state across all equipment types |
| Alarm indicators | A standard marker next to the affected item showing priority and state (active, acknowledged, returned) |
| Out-of-service, bypassed, or forced states | A distinct and unmistakable marker, since these conditions change the meaning of displayed values |

#### Typography

| Rule | Reason |
| --- | --- |
| One sans-serif family throughout | Consistency, legibility |
| Minimum sizes set by viewing distance | Operators view from 0.5 to several meters |
| Consistent decimal places and units | Prevents misreading |
| Align numbers on the decimal point where lists are shown | Easier comparison |
| Avoid all-caps paragraphs and abbreviations that are not in the glossary | Legibility |
| Show engineering units next to every analog value | Prevents misinterpretation |

---

### Information Presentation Techniques

#### Analog Indicators with Context

A bare number conveys little. An analog indicator shows where the value sits within its range, relative to limits, and how it is moving. For a value $x$ in range $[x_{min}, x_{max}]$, the normalized position is:

$$p = \frac{x - x_{min}}{x_{max} - x_{min}}$$

clamped to the range $[0, 1]$.

**Example**

Temperature $x = 128\ \text{°C}$ in the range 0 to 200 °C, with alarm limits LL = 20, L = 40, H = 150, HH = 180:

$$p = \frac{128 - 0}{200 - 0} = 0.64$$

The marker sits 64 percent along the bar. The H limit is at 75 percent and HH at 90 percent, so the operator sees the margin to the alarm at a glance.

**Output**

```text
Marker position : 64.0 percent
Distance to H   : 11.0 percentage points (22 °C)
Distance to HH  : 26.0 percentage points (52 °C)
```

#### Presentation Choices by Data Type

| Data | Recommended presentation | Avoid |
| --- | --- | --- |
| Continuous process value | Analog bar or gauge with limits, numeric value, units | Numeric-only display with no range |
| Setpoint and process value | Combined indicator showing both, with deviation | Separate, unrelated fields |
| Controller state | Text label plus shape (AUTO, MAN, CAS) | Color-only coding |
| Discrete equipment state | Shape and text in a consistent location | Different symbol styles per equipment type |
| Trends | Sparkline on the overview, full trend on detail displays | Full-size trend charts on overview displays |
| Totals and counts | Numeric with units and a reset time | Unlabeled counters |
| Quality and communication | Standard overlay or hatched pattern | Showing the last value as if it were current |
| Interlocks and permissives | Checklist-style display showing which conditions are met | Single "interlock active" lamp |

#### Showing Data Quality

Every bound value has a **quality** (good, uncertain, bad), a **timestamp**, and sometimes flags such as forced, simulated, or out of scan. The display should make the non-normal cases obvious:

| Condition | Display convention |
| --- | --- |
| Bad quality or communication failure | Dashes or a standard hatched overlay in place of the number |
| Uncertain quality | Distinct marker, such as a question symbol |
| Stale data | Dimmed value with a "last update" time |
| Forced or simulated | Prominent flag on the item |
| Out of service or bypassed | Standard marker and a gray treatment |

---

### PLC Interface for Graphics

Graphics are only as good as the data interface they bind to. A well-designed PLC-to-HMI structure carries pre-computed state, quality, and alarm information so that screens remain simple and consistent.

| Member type | Purpose | Example |
| --- | --- | --- |
| Command (HMI to PLC) | Operator requests | `Cmd_Start`, `Cmd_Stop`, `SP_Speed` |
| Status (PLC to HMI) | Actual condition | `Sts_Running`, `Sts_Fault` |
| Process value | Scaled engineering value | `PV_Speed` |
| Enumerated state | A single integer representing the display state | `Sts_State` |
| Mode and permissive | Auto, manual, interlock state | `Sts_Mode`, `Sts_Permissive` |
| Alarm bits | One per alarm | `Alm_HighTemp` |
| Quality or diagnostics | Health of the signal | `Sts_SignalBad` |

#### State Encoding in IEC 61131-3 Structured Text

Computing one prioritized state in the PLC lets every screen, faceplate, and report agree on what the equipment is doing, and it lets the HMI map one integer to a shape, color, and text.

```iecst
// Pump display state: 0 OutOfService, 1 Stopped, 2 Starting, 3 Running, 4 Stopping, 5 Fault
FUNCTION_BLOCK FB_PumpState
VAR_INPUT
    OutOfService : BOOL;
    Fault        : BOOL;
    CmdRun       : BOOL;
    FbRunning    : BOOL;   // run feedback from the motor starter
END_VAR
VAR_OUTPUT
    State        : INT;
END_VAR

// Highest priority first
IF OutOfService THEN
    State := 0;
ELSIF Fault THEN
    State := 5;
ELSIF CmdRun AND NOT FbRunning THEN
    State := 2;    // commanded, feedback not yet received
ELSIF FbRunning AND CmdRun THEN
    State := 3;
ELSIF FbRunning AND NOT CmdRun THEN
    State := 4;    // feedback present but command removed
ELSE
    State := 1;
END_IF;
END_FUNCTION_BLOCK
```

| `State` | Text | Shape or fill (illustrative) | Notes |
| --- | --- | --- | --- |
| 0 | Out of service | Light gray with a diagonal bar | No alarms generated while out of service |
| 1 | Stopped | Outlined, unfilled | Normal |
| 2 | Starting | Half-filled with a transition marker | Time-limited; fails to Fault if feedback does not arrive |
| 3 | Running | Solid dark gray | Normal |
| 4 | Stopping | Half-filled | Transitional |
| 5 | Fault | Solid with a priority-colored border and alarm marker | Abnormal |

Run feedback is used instead of the command to determine "Running." A screen that displays the command as the state can show equipment as running when it is not.

---

### Data Binding and Animation

#### Binding Types

| Binding | Direction | Example |
| --- | --- | --- |
| Value | Tag to object | Numeric field shows `PV_Level` |
| Appearance | Tag to object | Fill pattern chosen by `Sts_State` |
| Visibility | Tag to object | Alarm marker visible when `Alm_Active` is true |
| Position or size | Tag to object | Bar length follows normalized value |
| Text lookup | Tag to object | Integer state mapped to text |
| Input | Object to tag | Setpoint entry writes `SP_Level` |
| Command | Object to tag | Button writes a PLC-consumed command bit |
| Expression | Several tags to object | Derived percent or status roll-up |
| Indirect or parameterized | Parameter to tag path to object | One faceplate bound to any pump instance |

#### Animation Guidance

| Do | Do not |
| --- | --- |
| Animate only to convey meaning, such as a state change or alarm | Animate pipes, fans, or liquids decoratively |
| Use slow or restrained blinking for unacknowledged alarms | Blink many items at once; use a consistent blink rate |
| Keep motion consistent with real behavior (for example a level bar rising) | Use movement that implies activity that is not happening |
| Respect accessibility preferences where the platform allows | Rely on motion as the only cue |

#### Client-Side Binding Pattern

Web-based displays often receive pushed tag updates and update SVG elements. The following generic JavaScript shows normalization, clamping, quality handling, and batched rendering. Function names, data feed, and element identifiers are illustrative.

```javascript
// Normalize a value to 0..100 percent, clamped
function toPercent(x, min, max) {
  if (!(max > min)) return 0;
  const p = ((x - min) / (max - min)) * 100;
  return Math.min(100, Math.max(0, p));
}

const pending = new Map();   // latest update per element id
let scheduled = false;

// Called by the data feed (for example a WebSocket message handler)
function onTagUpdate(id, value, quality) {
  pending.set(id, { value, quality });
  if (!scheduled) {
    scheduled = true;
    requestAnimationFrame(render);   // batch DOM updates into one paint
  }
}

function render() {
  scheduled = false;
  for (const [id, upd] of pending) {
    const bar = document.getElementById(id + "-bar");
    const txt = document.getElementById(id + "-text");
    if (!bar || !txt) continue;
    if (upd.quality !== "Good") {
      txt.textContent = "---";
      bar.classList.add("bad-quality");     // style defined as hatched pattern
    } else {
      bar.classList.remove("bad-quality");
      const pct = toPercent(upd.value, 0, 100);
      bar.setAttribute("width", (pct * 2.4).toFixed(1));   // 240-unit-wide bar
      txt.textContent = upd.value.toFixed(1);
    }
  }
  pending.clear();
}
```

Coalescing updates so that only the latest value per element is drawn on each frame prevents the browser from falling behind when many tags change quickly.

---

### Faceplates, Templates, and Reusable Objects

A **faceplate** is a popup or embedded display that provides the standard view and control of one equipment type, such as a motor, valve, or PID loop. Faceplates are driven by a **template** or **UDT** (User-Defined Type, a structured tag group) and bound through parameters.

| Element | Content |
| --- | --- |
| Header | Equipment name, state, mode |
| Command area | Start, stop, open, close, mode change, with confirmation where appropriate |
| Status area | Feedback, permissives, interlocks, and fault description |
| Setpoint and process value | Values, limits, units |
| Trend | Short trend for diagnosis |
| Alarm area | Active alarms for this item |
| Maintenance | Runtime hours, start counts, last maintenance |
| Navigation | Link to related displays |

| Benefit | Explanation |
| --- | --- |
| Consistency | All motors look and behave the same |
| Low maintenance | One template change updates every instance |
| Faster engineering | Adding equipment means adding an instance |
| Fewer errors | Less manual addressing and layout |
| Training | Operators learn each pattern once |

Maintain a **display object library** under version control, with a documented change process, so updates propagate deliberately and can be rolled back.

---

### Alarm Integration in Graphics

| Element | Guidance |
| --- | --- |
| Alarm banner or summary | Persistent, showing the highest-priority unacknowledged alarms and counts by priority |
| Alarm markers on equipment | Standard marker with priority number or shape, state (active, acknowledged), and blink only for unacknowledged alarms |
| Alarm list or table | Sortable and filterable, with direct navigation to the relevant display |
| Alarm indication on overview displays | Roll-up from lower levels so no area alarm is hidden |
| Suppressed, shelved, and out-of-service indication | Visible, so operators know what is not being annunciated |
| Alarm limits on analog indicators | Show H and L limits on the indicator scale |
| First-out indication | Marks the first alarm in a cascade |

Alarm color assignment, priority labels, and acknowledgment behavior must be defined once in the alarm philosophy and applied identically across graphics, lists, and reports.

---

### Dashboards

#### Dashboard Types

| Type | Audience | Time scale | Typical content |
| --- | --- | --- | --- |
| Operational | Operators, shift leads | Real time to hours | Live status, alarms, key trends |
| Tactical | Supervisors, engineers, maintenance | Shift to weeks | Production vs plan, downtime reasons, quality, energy per unit |
| Strategic | Plant and enterprise management | Weeks to years | OEE, cost, compliance, benchmarking across sites |
| Asset and condition | Maintenance and reliability | Continuous to months | Vibration, temperature drift, runtime, remaining life |
| Energy and utilities | Energy managers | Hours to months | Consumption, demand peaks, cost per unit of output |

#### Design Process

```mermaid
flowchart TD
    A["Identify audience and decisions the dashboard supports"] --> B["Define metrics with exact formulas and data sources"]
    B --> C["Choose time ranges, aggregation windows, and refresh rates"]
    C --> D["Sketch layout: most important information first"]
    D --> E["Select chart types suited to each metric"]
    E --> F["Add context: targets, limits, previous period"]
    F --> G["Add drill-down and filtering"]
    G --> H["Add data freshness, quality, and time-zone indication"]
    H --> I["Test with real users and real data"]
    I --> J{"Users can answer their key questions quickly?"}
    J -- No --> D
    J -- Yes --> K["Publish, monitor use, and revise"]
```

#### Layout Guidance

| Guidance | Reason |
| --- | --- |
| Put the most important metric at the top left and make it the largest | Readers start there |
| Limit each view to a small number of key indicators | Prevents overload |
| Group related metrics and label groups | Supports scanning |
| Show targets and thresholds next to values | Value without context is hard to judge |
| Use the same colors and scales for the same measures across dashboards | Consistency |
| Provide drill-down from summary to detail to the underlying display | Supports diagnosis |
| Show "as of" time and data freshness | Prevents decisions based on stale data |
| Avoid scrolling for critical indicators | Hidden information is missed |

#### Chart Selection

| Question | Suitable visual | Avoid |
| --- | --- | --- |
| How does a value change over time? | Line chart or sparkline | Pie charts, 3D charts |
| How do categories compare? | Bar chart, sorted | Pie charts with many slices |
| How close is a value to target? | Bullet graph or bar with target marker | Decorative gauges with poor resolution |
| What is the distribution? | Histogram, box plot | Averages alone |
| What are the main contributors? | Pareto chart | Unsorted stacked bars |
| How do two variables relate? | Scatter plot | Dual-axis charts that suggest false correlation |
| Where and when do patterns occur? | Heat map by hour and day | Dense tables |
| What is the status of many items? | Status grid with shape and text coding | Many separate traffic lights with color only |
| Which downtime reasons dominate? | Pareto of downtime minutes by reason | Unlabeled color stacks |

Bar charts should start at zero. Truncated axes on bars exaggerate differences. Where a dual axis is unavoidable, label both axes with units and use clearly different line styles.

#### OEE Example

**OEE** (Overall Equipment Effectiveness) is a widely used manufacturing KPI:

$$OEE = A \times P \times Q$$

where $A$ is availability (run time divided by planned production time), $P$ is performance (ideal time for the units produced divided by run time), and $Q$ is quality (good units divided by total units).

**Example**

A line has 480 min of planned production time, 48 min of downtime, a 1.2 s ideal cycle time, 20,000 units produced, and 19,400 good units.

$$A = \frac{480 - 48}{480} = 0.900$$



$$P = \frac{20{,}000 \times 1.2\ \text{s} / 60}{432\ \text{min}} = \frac{400}{432} = 0.926$$



$$Q = \frac{19{,}400}{20{,}000} = 0.970$$



$$OEE = 0.900 \times 0.926 \times 0.970 \approx 0.808$$

**Output**

```text
Availability : 90.0 percent
Performance  : 92.6 percent
Quality      : 97.0 percent
OEE          : 80.8 percent
```

Definitions of downtime categories, ideal cycle time, and "planned production time" differ between organizations. Document them next to the KPI so results are comparable.

#### Trend Rendering and Data Decimation

A chart can show only about as many distinct points as it has pixels. Sending every sample wastes bandwidth and slows the display. A min-max decimation keeps the minimum and maximum of each pixel column, which preserves spikes that simple averaging would hide.

**Example**

Seven days of 1 s data for one tag with a chart 1,200 pixels wide:

$$N_{raw} = 7 \times 86{,}400 = 604{,}800\ \text{points}$$



$$N_{plot} = 2 \times 1{,}200 = 2{,}400\ \text{points}$$

**Output**

```text
Raw points   : 604,800
Plotted      : 2,400  (0.40 percent of raw, a 99.6 percent reduction)
```

Perform the decimation in the historian or server query where possible, so only the reduced set crosses the network.

#### Historian Aggregation for Dashboards

Dashboards usually read aggregated history rather than raw samples. This generic SQL (PostgreSQL-style syntax, with an assumed table and columns) computes hourly statistics for the last 24 hours.

```sql
SELECT date_trunc('hour', t_stamp) AS hour_start,
       AVG(value)                  AS avg_value,
       MIN(value)                  AS min_value,
       MAX(value)                  AS max_value,
       COUNT(*)                    AS sample_count
FROM   tag_history
WHERE  tag_id = 101
  AND  t_stamp >= now() - interval '24 hours'
GROUP  BY 1
ORDER  BY 1;
```

Syntax and function names vary by database and historian product. Include the sample count so the dashboard can flag hours with missing data, and state the time zone used for bucketing.

#### Data Sources and Refresh

| Source | Use | Considerations |
| --- | --- | --- |
| Live tag subscription | Real-time values and status | Load grows with subscribed tags; subscribe only to visible items |
| Historian query | Trends, aggregates, comparisons | Query cost; cache results for shared dashboards |
| Relational database | Production orders, downtime reasons, quality results | Latency, consistency, security of queries |
| Calculated or derived tags | KPIs computed once on the server | Define the calculation in one place |
| External system (MES, ERP, maintenance) | Context and plans | Integration reliability and authentication |
| Message broker (for example MQTT) | Event-driven updates | Retained message behavior and time stamps |

Choose refresh rates by how fast the decision changes. A shift-level KPI refreshed every second consumes resources without benefit, while a pump status on an operational screen needs near-real-time updates.

---

### Platform Capabilities and Technology

Modern SCADA clients increasingly use web technologies (HTML5, SVG, Canvas, and sometimes WebGL), which allows one design to run on desktops, tablets, and phones. Several vendors have recently extended their graphics tooling:

- Ignition 8.3 improved its Perspective module with a Drawing Editor that provides native vector tools for creating and editing SVG graphics inside the designer, with the ability to bind them dynamically. [automationworld](https://www.automationworld.com/control/news/55308307/inductive-automation-ignition-83-unveiled-advanced-visualization-historian-modules-and-secure-data-integration)
- Siemens TIA Portal V21 includes a next-generation WinCC Unified screen editor. [tiinside](https://tiinside.com.br/en/26/01/2026/siemens-lanca-o-tia-portal-v21-para-automacao-industrial/)
- AVEVA's 2026 release advances a common web architecture across its HMI and SCADA products. [aveva](https://www.aveva.com/en/perspectives/blog/aveva-operations-control-2026-a-modern-foundation-for-open-connected-and-ai-ready-hmi-scada/)
- Rockwell Automation announced that FactoryTalk Optix added a generative AI design-time assistant in November 2026. [Inference] Generated screens should be reviewed against the site style guide and tested like manually built screens. [targetednews](https://targetednews.com/pr_disp.php?pr_id=9835127)

| Technology | Strengths | Considerations |
| --- | --- | --- |
| Vector graphics (SVG) | Scales to any resolution, styled by CSS, easy to bind | Very complex SVGs with thousands of elements can slow rendering |
| Canvas and WebGL | Efficient for many moving points, large trends, and 3D | Harder to make accessible; custom hit testing |
| Native (thick) clients | Mature, rich features, tight OS integration | Installation and update logistics |
| Web clients | Zero installation, multi-device access | Browser compatibility, network dependence, security configuration |
| Mobile and tablet | Field and on-call access | Smaller screens need simplified layouts; strict write control |
| Large video wall displays | Shared awareness in control rooms | Legibility at distance, content rules |

#### Responsive and Multi-Device Design

| Practice | Description |
| --- | --- |
| Define display classes | Control room (large, multi-monitor), engineering workstation, tablet, phone |
| Use relative units and flexible layouts | Adapt to resolution and orientation |
| Create reduced mobile views | Show status, alarms, and key values; restrict writes |
| Use consistent iconography | Operators recognize symbols across devices |
| Test on actual devices | Rendering, touch behavior, and network conditions differ from the engineering PC |

---

### Performance and Scalability

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Subscribed tags per display | Load on server and network | Subscribe only to visible tags; release subscriptions when leaving a display |
| Number of graphic objects and bindings | Rendering time and memory | Reuse objects; avoid thousands of tiny animated shapes |
| Expression complexity | CPU load at refresh | Pre-calculate in the PLC or server |
| Update rate | Bandwidth and redraw load | Use deadband, throttle updates, and batch rendering |
| Trend point counts | Query and render time | Decimate; limit the number of pens per chart |
| Concurrent clients | Server load | Cache shared queries; size the server for peak use |
| Large embedded images | Load time | Compress; use vectors where possible |
| Popups and nested faceplates | Memory growth | Close and release unused windows |

Target screen call-up times are commonly set around one to two seconds for typical displays and are specified in the site HMI philosophy. [Inference] The right target depends on the process and operator tasks, so verify against real use.

---

### Security and Safe Operation

| Control | Purpose |
| --- | --- |
| Role-based permissions per display, object, and tag | Operators write only what their role permits |
| Confirmation for critical commands | Reduces accidental actions |
| Read-only dashboards and mobile views by default | Limits risk from shared and remote access |
| Session timeouts and secure authentication | Protect unattended stations |
| Audit logging of writes and navigation to critical displays | Traceability |
| Encrypted transport (TLS) and validated certificates | Protect web clients |
| Content restrictions for embedded external content | Avoid injection and data leakage |
| Input validation on the server and in the PLC | HMI limits are not a safety function |
| Separation of engineering and operator environments | Prevent accidental edits in production |

Graphics must not be relied on for safety functions. Safety instrumented functions use dedicated safety-rated hardware and logic, and the HMI is a request and indication interface.

---

### Governance, Standards, and Lifecycle

| Artifact | Contents |
| --- | --- |
| HMI philosophy | Purpose, users, principles, display hierarchy, alarm integration, performance targets |
| Style guide | Colors with exact values, fonts, symbols, object library, layout grid, naming, banner design |
| Display specification | Per-display purpose, content, data sources, user roles |
| Object library | Versioned templates and faceplates with change log |
| Test plan | Functional, usability, performance, failover |
| Training material | Display navigation and operating procedures |
| Change process | Request, review, test, approve, deploy, record |

Treat a display change like a code change: review it, test it on a non-production system, deploy it deliberately, and keep the previous version available for rollback.

---

### Testing and Validation

| Test | Method |
| --- | --- |
| Binding verification | Confirm every object shows the correct tag, units, scaling, and limits |
| Alarm and state test | Force each condition and confirm indication, color, text, and acknowledgment behavior |
| Communication loss | Disconnect a device and verify the quality overlay and alarms |
| Usability test | Operators perform realistic tasks (for example find the cause of a given alarm) while time and errors are recorded |
| Contrast and color vision check | Measure contrast, simulate color deficiency |
| Performance test | Measure call-up time and update latency under full load |
| Multi-device check | Test on each target client and resolution |
| Security test | Verify permissions and audit entries |
| Regression test after changes | Re-verify displays affected by template or library changes |

A useful usability metric is task completion time for scenario-based tasks, such as "identify the abnormal item on this overview and navigate to its faceplate." Compare the results before and after a redesign.

---

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Value shows on screen but differs from the PLC | Double scaling, wrong data type, stale cache | Check scaling location, tag data type, and the quality flag |
| Object shows the wrong color or state | Mapping error, state priority logic, or a stale expression | Verify the state-to-appearance table and the PLC state logic |
| Display opens slowly | Too many tags or objects, heavy expressions, slow historian queries | Count subscriptions; profile expressions and queries |
| Trend is empty or has gaps | Tag not logged, historian down, wrong time range or time zone | Check logging configuration, historian status, and time zone |
| Dashboard numbers disagree with operator displays | Different calculation definitions, time windows, or data sources | Document KPI formulas; compare aggregation windows |
| Faceplate binds to the wrong instance | Parameter passing error, tag path typo | Inspect parameter values and resolved tag paths |
| Buttons do nothing | Permissions, tag not writable, interlock disables the object | Check roles, tag access mode, and enable bindings |
| Display looks different on another device | Resolution, scaling, or browser differences | Test on the target; use relative sizing |
| Blinking is distracting or inconsistent | Many independent blink sources | Use one global blink source and limit blinking to unacknowledged alarms |
| Frozen display without any alarm | No stale-data detection | Add quality overlay and a PLC heartbeat check |

---

### Best Practices

- Write an HMI philosophy and style guide before building displays, and use them to settle design arguments.
- Structure displays in a clear hierarchy, with overview displays that show the whole process and detail displays that support diagnosis.
- Keep backgrounds and normal states neutral, and reserve strong color for abnormal conditions and alarms.
- Present values with range, limits, setpoints, units, and short trends rather than bare numbers.
- Never encode information in color alone.
- Build from templates, UDTs, and faceplates, and manage the object library under version control.
- Compute equipment state, quality, and alarm status in the PLC, and keep screen logic simple.
- Show data quality and communication status prominently, and design the failed-data presentation explicitly.
- Design dashboards around the audience's decisions, define every KPI formula, and label time ranges, time zones, and data freshness.
- Reduce data on the server, since subscriptions, queries, and decimation should serve what is visible.
- Validate with operators using realistic scenarios, and measure the results.
- Keep safety functions outside the HMI, and enforce write permissions and validation in the PLC.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Photorealistic or 3D graphics with bright colors everywhere | Alarms blend into the visual noise |
| Numeric-only displays | Operators cannot judge whether a value is normal |
| Color as the only status cue | Missed by color-deficient users and fails in poor lighting |
| Inconsistent symbols and layouts between displays | Slower recognition and more errors |
| Showing the command instead of the feedback | Display claims the equipment is running when it is not |
| Hiding bad quality | Operators act on stale or invalid values |
| Excessive animation | Masks meaningful change |
| Crowded dashboards with many unrelated widgets | Nothing stands out |
| Truncated axes and decorative gauges | Misleading comparisons |
| KPIs with no documented definition | Disputes over numbers |
| Heavy expressions and unbounded subscriptions | Slow displays and loaded servers |
| No change control on shared templates | A small edit breaks many screens |
| Design by engineers without operator input | Displays that do not fit the real tasks |

---

### Commissioning Checklist

| Item | Verified |
| --- | --- |
| HMI philosophy and style guide approved and applied | ☐ |
| Display hierarchy and navigation tested, including the persistent banner | ☐ |
| All bindings verified against the PLC (value, units, scaling, limits) | ☐ |
| Equipment state mapping verified for every state, including fault and out of service | ☐ |
| Alarm indication verified for each priority and state | ☐ |
| Communication loss and bad-quality display tested | ☐ |
| Contrast, text size, and color-independence checked | ☐ |
| Faceplates tested for every equipment type and instance | ☐ |
| Command confirmations and permissions tested | ☐ |
| Dashboard KPI formulas, time windows, and time zones documented and checked | ☐ |
| Trend and historian queries verified, including decimation | ☐ |
| Call-up time and update performance measured under load | ☐ |
| Display behavior verified on all target clients and devices | ☐ |
| Operator usability trial completed and feedback applied | ☐ |
| Backups and version-controlled copies of displays and libraries stored | ☐ |
| Training delivered and documentation handed over | ☐ |

**Conclusion**

SCADA graphics and dashboards turn raw PLC and historian data into information that people can act on. Effective operator graphics follow a written philosophy and style guide, use a clear display hierarchy, keep normal conditions visually quiet, and make abnormal conditions unmistakable through restrained color, shape, and context-rich analog indicators. Dashboards serve a defined audience and decision, with documented KPI definitions, suitable chart choices, and honest indication of data freshness and quality. Both depend on a clean PLC interface that supplies prioritized state, quality, and alarm information, and on performance-conscious binding and subscription design. Treating displays as managed, tested, and version-controlled assets across their lifecycle keeps them accurate and usable as the process and the platforms evolve.

**Related Topics**

- ISA-101 HMI lifecycle, philosophy, and style guide development
- ISA-18.2 alarm management and alarm priority design
- Tag connections and data binding
- Faceplate and UDT design for equipment libraries
- Trending, historian queries, and data compression
- KPI design: OEE, downtime analysis, and energy metrics
- Web-based HMI technologies (SVG, HTML5, WebSocket)
- Mobile and remote access design for SCADA
- Control room ergonomics and ISO 11064
- Color vision accessibility and contrast testing
- HMI usability testing and operator-in-the-loop evaluation
- SCADA cybersecurity for web clients and remote dashboards