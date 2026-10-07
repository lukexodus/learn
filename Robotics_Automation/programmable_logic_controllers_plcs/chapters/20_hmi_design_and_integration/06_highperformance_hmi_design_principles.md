## High-performance HMI design principles


### Overview

High-performance HMI design is an approach to building operator displays that prioritizes situational awareness, fast abnormal-situation detection, and reduced operator error. It contrasts with traditional "P&ID-style" graphics, which tend to show every instrument as a saturated, colorful, numeric-heavy picture of the plant. The approach is associated with research by the Abnormal Situation Management (ASM) Consortium and with the practices later codified in ANSI/ISA-101.01 (Human-Machine Interfaces for Process Automation Systems). Details and terminology vary by author and site, so treat the principles below as a design framework to adapt to the process, operating philosophy, and applicable regulation.

| Aspect | Traditional HMI | High-performance HMI |
| --- | --- | --- |
| Color use | Many saturated colors for decoration and equipment state | Muted, neutral palette; color reserved for abnormal conditions |
| Background | Often black or dark with bright graphics | Light-to-mid gray, low-glare |
| Data presentation | Raw numbers scattered across a schematic | Values in context with ranges, targets, and trends |
| Alarm indication | Mixed with normal-state colors | Distinct, consistent, and visible against a calm background |
| Screen structure | Organized around the piping layout | Organized around operator tasks and a defined display hierarchy |
| Goal | Show everything | Show what the operator needs to decide and act |

**Key Points**

- The central idea is that a normal plant should look calm, so abnormal conditions stand out without needing to be searched for.
- Information beats data. A number is only useful when the operator can tell at a glance whether it is acceptable, trending toward a limit, or abnormal.
- Design decisions should trace to operator tasks, documented in a style guide and validated by testing.
- Empirical claims about performance gains come largely from published industry studies and vendor case reports. [Unverified: magnitudes of improvement differ between studies and sites, so validate against your own process.]

### Human Factors Foundation

High-performance design rests on how people perceive and process displays.

| Concept | Relevance to HMI design |
| --- | --- |
| Situational awareness | Perceiving elements in the environment, understanding their meaning, and projecting near-future state (the three levels commonly attributed to Endsley) |
| Pre-attentive processing | Features such as position, color contrast, size, and motion are detected before conscious attention, so abnormal states should use them deliberately |
| Working memory limits | People hold only a small number of items at once, so displays should not force operators to remember values from other screens |
| Change blindness | Operators can miss changes on a busy or cluttered display |
| Recognition over recall | Consistent layouts and symbols reduce mental effort |
| Cognitive load under stress | During upsets, operators need the simplest possible path to the relevant information |

Human perception of position and length is more accurate than perception of color saturation or area. This is one reason analog indicators such as bars are often preferred over numbers alone for showing where a value sits within its range.

### Core Principles

#### 1. Design for Operator Tasks

Start from what operators do, not from the equipment layout.

| Input | Use |
| --- | --- |
| Operator interviews and shift observation | Identify frequent tasks, decision points, and pain points |
| Control narrative and operating procedures | Identify startup, shutdown, and abnormal-response actions |
| Alarm rationalization results | Determine which information supports each alarm response |
| Incident and near-miss reports | Find information that was missing or hard to find |

Each display should support a defined purpose, such as monitoring a unit, responding to an alarm, or performing a changeover.

#### 2. Use a Muted Palette and Reserve Color for Meaning

| Guideline | Reason |
| --- | --- |
| Use a neutral (often light gray) background | Reduces glare and lets colored alarm indications stand out |
| Draw equipment and piping in low-contrast grays | Normal state should be visually quiet |
| Reserve saturated colors (red, yellow, orange, magenta) for alarm and abnormal states | Color then carries a reliable meaning |
| Do not use alarm colors for ordinary status, such as a running pump | Prevents ambiguity |
| Never rely on color alone | Roughly 8% of men have some color-vision deficiency, so pair color with shape, position, or text |
| Keep the number of colors small and consistent across screens | Learnability |

The background choice is a design decision. Light-gray backgrounds are common in published guidance, while some control rooms with low ambient light prefer dark backgrounds. Choose based on ambient lighting, display technology, and operator testing, and apply it consistently.

#### 3. Present Information, Not Just Data

Place values in context.

| Technique | Description |
| --- | --- |
| Analog indicator with range | A bar or gauge showing the value within its operating range, target, and alarm limits |
| Embedded trend (sparkline) | A small trend beside the value to show direction and history |
| Deviation display | Shows how far a value is from setpoint or target |
| Derived indicators | Presents a calculated figure, such as efficiency or margin to limit, instead of leaving the operator to compute it |
| Consistent units and formats | Reduces conversion mistakes |

A value shown as "78.4" tells little. The same value on a bar with a normal band, a target marker, alarm limits, and a short trend tells the operator whether action is needed.

#### 4. Structure Displays in a Hierarchy

A common four-level model, consistent with ISA-101 guidance, organizes displays from broad to detailed. Names and the exact number of levels vary.

| Level | Purpose | Typical content |
| --- | --- | --- |
| 1 | Process area overview | Key performance indicators, unit status, top alarms, operator's whole-area view |
| 2 | Process unit control | Primary controls and values for a unit, with trends and interlock status |
| 3 | Equipment or loop detail | Full detail for one device, faceplates, tuning, detailed status |
| 4 | Support and diagnostics | Diagnostics, calibration, help, maintenance and troubleshooting data |

Level 1 displays are generally not P&ID-style. They summarize the whole area using trends, bars, and status indicators so one operator can assess the overall situation without navigating.

#### 5. Make Abnormal Conditions Obvious

```mermaid
flowchart LR
    A[Normal state: muted grays, calm display] --> B{Abnormal condition?}
    B -- No --> A
    B -- Yes --> C[Alarm color and shape appear at the affected item]
    C --> D[Roll-up indication on overview and navigation]
    D --> E[Operator selects indicator and reaches relevant display]
    E --> F[Operator diagnoses using values, trends, and context]
    F --> G[Operator acts and confirms return to normal]
    G --> A
```

- Show alarm state at the equipment or value, not only in a separate list.
- Use alarm roll-up so an abnormal condition deep in the hierarchy is visible at the overview.
- Keep alarm indicators a consistent size, shape, and position, and include a priority cue that does not depend on color alone.
- Avoid animation and blinking except for unacknowledged alarms, where it may be justified. Excessive motion causes fatigue and desensitization.

#### 6. Minimize Clutter and Decoration

| Remove or reduce | Rationale |
| --- | --- |
| 3D effects, gradients, shadows | Add no information and can distort perception |
| Decorative graphics and photographs | Compete for attention |
| Redundant labels | Clutter and maintenance burden |
| Constantly changing non-essential values | Attract attention without need |
| Excessive numeric fields | Reduces scan speed |

Edward Tufte's data-ink ratio idea applies: maximize the share of display elements that carry information.

### Display Elements

#### Equipment Symbols

Use simple, consistent symbols, generally in gray with state shown by a small, standardized indicator. A running pump and a stopped pump can be distinguished by fill, orientation, or an adjacent status marker rather than by bright red and green, which conflict with alarm meaning and with color-vision limitations.

#### Piping and Flow

- Draw process lines in a neutral tone, with line weight indicating major versus minor flow.
- Show flow direction with subtle arrows only where it helps.
- Keep line crossings and routing simple. The layout need not copy the P&ID exactly.

#### Analog Indicators

A well-designed analog indicator includes:

| Element | Purpose |
| --- | --- |
| Value bar or pointer | Current position |
| Numeric readout with units | Exact value |
| Normal operating band | Acceptable range |
| Target or setpoint marker | Desired value |
| Alarm limit markers (L, LL, H, HH) | Distance to trouble |
| Short trend | Direction and rate |

Alarm limits shown on the indicator let the operator see margin to limit without opening another screen.

#### Faceplates and Popups

Faceplates present controls and status for one object. They should be small, consistent across similar objects, closable, and placed so they do not cover the information the operator needs.

#### Trends

Trends in high-performance displays are often embedded on Level 2 and 3 screens, use fixed scales matched to the instrument range, and display setpoints and limits together with the process value.

### Layout and Navigation

| Guideline | Reason |
| --- | --- |
| Keep a persistent frame (header, navigation, alarm indicator) on every screen | Predictable orientation |
| Place navigation controls in identical positions | Reduces search and errors |
| Limit the number of selections to reach critical information | Speed in emergencies |
| Use the same layout template for similar units | Transfers learning between areas |
| Support alarm-to-context navigation in one action | Faster response |
| Group related information and controls | Matches how operators think about tasks |

Screen layout follows natural reading order (commonly left to right and top to bottom in left-to-right languages), with the most critical information in the most prominent positions.

### Text, Symbols, and Typography

| Item | Guidance |
| --- | --- |
| Font | Clear sans-serif, legible at operating distance |
| Size | Large enough for the farthest operator position, verified on the actual display |
| Case | Mixed case is generally more readable than all capitals for longer text |
| Labels | Use plant terminology familiar to operators, consistent with documentation |
| Units | Always displayed with values |
| Abbreviations | Use a controlled list and avoid obscure ones |

Character legibility can be estimated from the visual angle $\theta$ subtended by a character of height $h$ viewed from distance $d$:

$$\theta = 2\arctan\left(\frac{h}{2d}\right)$$

Recommended minimum angles vary by standard and application. [Inference: values in the region of 0.3° to 0.5° are commonly cited for readable critical text, but confirm against the applicable ergonomic standard.]

### Control Interaction Design

| Principle | Description |
| --- | --- |
| Clear feedback | Every command shows a visible response, and the operator can distinguish "command issued" from "action completed" |
| Confirmation for consequential actions | Require confirmation or a two-step action for high-impact commands, but avoid confirming trivial ones because that trains operators to click through |
| Limit checking | Setpoint entries are validated against allowed ranges |
| Mode awareness | Manual, automatic, cascade, and similar modes are visible where the control is operated |
| Consistent control behavior | The same control type behaves the same way everywhere |
| Role-based access | Only authorized roles can write to sensitive tags |
| Undo or safe recovery where appropriate | Reduces the cost of a mistaken entry |

Protective logic and interlocks stay in the PLC or safety system. The HMI is not a safety layer and should not be the only protection against a hazardous action.

### Alarm Integration

High-performance design relies on a rationalized alarm system, because a calm display is impossible if the alarm list is flooded.

- Alarm priority is presented with a consistent color and shape scheme.
- The alarm banner or indicator is on every screen.
- Selecting an alarm leads to the relevant display or faceplate.
- Suppressed, shelved, and out-of-service states are visible so operators know what is hidden.
- Alarm philosophy, priorities, and rationalization follow a recognized standard such as ISA-18.2 or IEC 62682 where the site requires it.

### Style Guide and Object Library

Consistency is enforced through documentation and reusable objects.

| Element | Content |
| --- | --- |
| Style guide | Palette with meanings, fonts, sizes, symbol set, layout grid, navigation rules, alarm presentation, naming |
| Object library | Reusable symbols, analog indicators, faceplates, and templates built once and instantiated many times |
| Display templates | Standard header, navigation, and footer plus hierarchy-level layouts |
| Naming and tag conventions | Consistent mapping between screen objects and tag database structures |
| Change control | Procedure for adding or modifying objects and screens |

Using structured tags (UDTs) bound to library objects means one design serves many equipment instances and a change to the library propagates to all of them, where the platform supports it.

### Design Process

```mermaid
flowchart TD
    A[Define operator roles, tasks, and philosophy] --> B[Create HMI style guide and object library]
    B --> C[Define display hierarchy and navigation map]
    C --> D[Prototype key displays with operators]
    D --> E[Build displays from templates and library]
    E --> F[Test: task walkthroughs, alarm scenarios, hardware]
    F --> G{Operators can detect and respond correctly?}
    G -- No --> D
    G -- Yes --> H[Train operators and release with documentation]
    H --> I[Monitor performance and gather feedback]
    I --> J[Managed changes and periodic review]
    J --> B
```

Prototyping with operators before full build is inexpensive relative to reworking a finished system. Involve operators, supervisors, process engineers, and maintenance staff in review.

### Measuring Effectiveness

| Method | What it shows |
| --- | --- |
| Task walkthroughs | Time and errors on realistic tasks (startup, changeover, alarm response) |
| Simulator-based scenarios | Abnormal-situation detection and response with realistic upsets |
| Operator feedback | Usability, missing information, confusion |
| Alarm and event analysis | Response times, acknowledgment delays, repeated operator actions |
| Incident review | Whether display design contributed to detection or response problems |
| Eye-tracking or observation | Where operators look, where they search |

A simple response-time comparison between two display designs can use a mean difference:

$$\Delta \bar{t} = \bar{t}_{old} - \bar{t}_{new}$$

**Example** (comparing abnormal-detection times from a trial):

```python
from statistics import mean, stdev

old_design = [42.0, 55.5, 38.0, 61.0, 47.5, 52.0]   # seconds to detect abnormal
new_design = [21.5, 30.0, 25.0, 34.5, 28.0, 26.5]

print("Old mean: {:.1f} s (sd {:.1f})".format(mean(old_design), stdev(old_design)))
print("New mean: {:.1f} s (sd {:.1f})".format(mean(new_design), stdev(new_design)))
print("Mean improvement: {:.1f} s".format(mean(old_design) - mean(new_design)))
```

**Output**

```text
Old mean: 49.3 s (sd 8.9)
New mean: 27.6 s (sd 4.4)
Mean improvement: 21.7 s
```

The figures above are illustrative sample data, not published results. A real evaluation needs enough participants, realistic scenarios, and appropriate statistical testing before drawing conclusions.

### Platform Considerations

| Factor | Panel-mount (embedded) | Industrial PC / SCADA |
| --- | --- | --- |
| Graphic complexity | May be limited by memory and rendering | More headroom |
| Object library support | Varies by vendor and model | Usually richer, including scripting and reusable classes |
| Display size and resolution | Small or fixed | Larger, multi-monitor common |
| Color fidelity | Depends on the panel's display | Depends on the monitor and calibration |
| Web / mobile clients | Model dependent | Widely supported, so design for varying window sizes |

Design for the actual display, and verify contrast, legibility, and color rendering on the target hardware and under the real lighting, because engineering-PC screens can look different from the installed device.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Copying the P&ID as the main operating screen | Cluttered display, poor overview | Design from tasks and use a hierarchy |
| Bright colors for normal equipment state | Alarm colors lose meaning | Reserve color for abnormal conditions |
| Numbers without context | Operators cannot judge acceptability quickly | Add ranges, limits, targets, and trends |
| Inconsistent objects between screens | Slower recognition, more errors | Use an object library and style guide |
| Decorative graphics and 3D effects | Distraction and visual noise | Remove non-informative elements |
| Overuse of blinking and sound | Fatigue and habituation | Restrict to unacknowledged alarms |
| Color-only status coding | Inaccessible to some operators | Add shape, text, or position cues |
| Skipping operator involvement | Displays that do not fit real work | Prototype and test with operators |
| Confirmation dialogs on every action | Habitual click-through | Confirm only consequential actions |
| No change control for the library | Style drift over time | Maintain versioned, controlled standards |

### Best Practices Summary

1. Base displays on documented operator tasks and a defined display hierarchy.
2. Keep normal states visually quiet and reserve saturated color for abnormal conditions.
3. Show values in context with ranges, targets, limits, and short trends.
4. Do not depend on color alone, and verify legibility on the target hardware.
5. Provide alarm roll-up and one-step navigation from alarms to relevant displays.
6. Build from a style guide and reusable object library tied to structured tags.
7. Keep protective logic in the PLC or safety system, independent of the HMI.
8. Prototype with operators, test with realistic scenarios, and measure results.
9. Apply change control to displays and libraries, and review them periodically.
10. Treat guidance from ISA-101 and related documents as a framework to tailor to the site.

**Conclusion**

High-performance HMI design shifts the goal of a display from showing all available data to helping operators recognize abnormal situations early and respond correctly. It combines human-factors knowledge with disciplined practice: task-based hierarchies, a calm muted palette that reserves color for meaning, information presented in context, consistent objects and navigation, and a rationalized alarm system. Governance through a style guide, object library, operator-involved prototyping, and measured testing keeps the design effective and consistent as the plant evolves.

**Related Topics**

- ANSI/ISA-101.01 HMI lifecycle and work processes
- Screen navigation and display hierarchy design
- Alarm management and rationalization (ISA-18.2, IEC 62682)
- Faceplate and object library design
- Situational awareness and human factors in control rooms
- Color, contrast, and accessibility standards for HMIs
- Operator training and simulator-based validation
- Trending and historical data display
- Control room ergonomics (ISO 11064)
- HMI style guide development and change management