## HMI Development Practices for Industrial Operators


### Overview

Human-Machine Interface (HMI) development for industrial operators translates process data and control capability into displays that support rapid situational awareness, safe decision-making, and efficient day-to-day operation. Unlike consumer UI design, industrial HMI development prioritizes error prevention during high-stress abnormal situations over aesthetic novelty, and is informed by human-factors research and industry guidance such as ISA-101 (HMI design lifecycle) and the ASM Consortium's high-performance HMI practices. This topic covers the HMI development lifecycle, screen hierarchy, visual design standards, alarm presentation, navigation, and operator interaction patterns.

### The HMI Development Lifecycle

- **Key Points**
  - **Philosophy and style guide**: establishes color, symbol, layout, and interaction standards before any screens are built — analogous to a design system in general software UI development, but with safety and consistency stakes specific to process operation.
  - **Requirements and task analysis**: identifies what decisions operators must make at each screen and what data they need to make them, rather than starting from "what data is available" and displaying all of it.
  - **Screen hierarchy design**: defines the navigation structure (overview → area → unit → equipment detail) before detailed screen content is built.
  - **Prototype and operator review**: draft screens are reviewed with actual operators, not only engineers, since operators are the primary users and often identify usability issues engineers do not anticipate.
  - **Build, test, and validate**: screens are implemented in the HMI/SCADA platform and validated against both functional requirements (correct data, correct control actions) and usability criteria.
  - **Ongoing management of change (MOC)**: HMI changes on operating plants are typically subject to a formal management-of-change process, since an unreviewed display change can obscure a genuine hazard condition from operators.

### Display Hierarchy

```mermaid
flowchart TD
    L1["Level 1: Plant/Area Overview"] --> L2["Level 2: Process Unit Overview"]
    L2 --> L3["Level 3: Equipment / Loop Detail"]
    L3 --> L4["Level 4: Diagnostic / Support Detail"]
```

- **Level 1 (Overview)**: high-level status of an entire plant or major area, designed to answer "is everything normal?" within a few seconds of glance — typically limited to key performance indicators and aggregated status, not raw instrument values.
- **Level 2 (Unit)**: process unit-level view showing major equipment and flow, enabling an operator to identify *where* an abnormal condition exists.
- **Level 3 (Detail)**: individual equipment or control loop detail, showing setpoints, actual values, and manual control interfaces needed to diagnose and respond.
- **Level 4 (Diagnostic)**: deep diagnostic data (device parameters, maintenance information) generally used by engineering/maintenance staff rather than routine operators.

This hierarchy is a widely adopted practice associated with ISA-101 and ASM Consortium guidance, intended to prevent operators from having to mentally reconstruct plant status from a flat list of undifferentiated data points.

### Visual Design Standards

#### Color Usage

- **Key Points**
  - High-performance HMI practice favors a muted, low-saturation base palette (grays, blues) for normal-state graphics, reserving bright, saturated colors (red, yellow, magenta) strictly for abnormal conditions and alarms — this is a deliberate departure from older "Christmas tree" HMI styles that colored every element regardless of state.
  - Color should never be the sole indicator of critical state; shape, text, or pattern should reinforce color-coded information to support colorblind operators and to remain interpretable on degraded or monochrome displays.
  - Color conventions should be applied consistently plant-wide — the same color must mean the same thing on every screen, or operators' learned associations become unreliable during high-stress situations.

#### Layout and Information Density

- **Key Points**
  - Screens should reflect the physical or logical process flow (left-to-right or top-to-bottom matching actual material/process flow) rather than an arbitrary grid, so operators can map the screen to their mental model of the plant.
  - Trend data relevant to a decision should be visible on the same screen as the associated control elements, minimizing navigation during time-critical response.
  - Avoid excessive information density on a single screen; the goal is rapid comprehension, not maximum data display — additional detail belongs on a drill-down screen (Level 3/4), not crammed into an overview.

#### Typography and Symbol Standards

- **Key Points**
  - Consistent, sufficiently large font sizes for control-room viewing distances, avoiding fonts and sizes chosen only for desktop-development-screen convenience.
  - Standardized equipment symbols (following conventions similar to ISA-5.1 instrumentation symbology) reduce operator training time and ambiguity in interpreting equipment icons across the facility.

### Alarm Presentation on HMI Screens

Alarm handling architecture (states, priority, rationalization) is addressed under SCADA system design; from the HMI presentation perspective specifically:

- **Alarm banners/summary lists** should be persistently visible or easily accessible from any screen, typically showing priority, tag, description, and time.
- **Priority-based visual distinction** (color, position, sound) ensures the highest-priority active alarms are immediately identifiable among a longer list.
- **Navigation-to-source**: operators should be able to navigate directly from an alarm entry to the relevant equipment/process screen with a single interaction, reducing time-to-diagnosis during an alarm event.

```mermaid
flowchart LR
    A["Alarm Occurs"] --> B["Alarm Banner Updates (priority-coded)"]
    B --> C{"Operator clicks alarm"}
    C -->|"navigate"| D["Relevant Equipment Detail Screen"]
    D --> E["Operator Acknowledges / Responds"]
```

### Navigation Design

- **Key Points**
  - Navigation paths should generally allow an operator to reach any Level 3 detail screen within a small, bounded number of interactions (commonly cited targets are around 2–3 clicks/touches) from the overview — exact numeric targets vary by facility and guidance source, so this should be treated as a design goal rather than a fixed requirement.
  - Persistent navigation elements (area selectors, alarm summary access, faceplate/trend access) should remain consistently positioned across all screens rather than shifting location screen-to-screen.
  - Breadcrumb or "you are here" indicators help operators maintain orientation within the plant hierarchy, particularly important in large facilities with many similar-looking unit screens.

### Faceplates and Equipment Detail Popups

A **faceplate** is a standardized, reusable control/detail popup for a class of equipment (e.g., all PID loops, all motor starters), typically invoked from any screen showing that equipment's icon.

```mermaid
flowchart TD
    subgraph Faceplate["Motor Faceplate (svg_diagram omitted - text label)"]
        A["Status: Running/Stopped/Faulted"]
        B["Mode: Auto/Manual"]
        C["Start/Stop Controls"]
        D["Speed Setpoint / Feedback"]
        E["Fault Reset"]
        F["Trend Access"]
    end
```

- **Key Points**
  - Faceplates should be templated/parameterized (analogous to function block instancing in PLC logic) so all instances of a given equipment class present a consistent interface, reducing operator relearning across similar equipment.
  - Faceplates typically expose only the controls and data an operator needs for routine operation; deeper diagnostic parameters belong on a separate detail screen accessible from the faceplate, not embedded within it.

### Operator Interaction Safety Patterns

- **Key Points**
  - **Confirmation prompts for high-consequence actions** (e.g., stopping a critical process, overriding a safety interlock) should require deliberate confirmation, but excessive confirmation prompting for routine, low-risk actions leads to alarm/prompt fatigue and operators reflexively dismissing dialogs without reading them — over-guarding is a documented usability failure mode, not just under-guarding.
  - **Mode indication** (Auto/Manual/Maintenance) must be unambiguous and persistently visible wherever it affects how an operator's input will be interpreted by the control system.
  - **Undo/reversion clarity**: where a control action is not immediately reversible (e.g., an irreversible batch step), the HMI should make this clear before the action is committed, rather than relying on the operator's memory of process behavior.

### Testing and Validation

- **Key Points**
  - **Functional testing**: verifying that each HMI control correctly reads/writes the intended tag and each display correctly reflects tag state, including boundary and fault conditions (loss of communication, out-of-range values).
  - **Usability/operator validation**: conducted with actual operators, often using representative scenarios including abnormal/upset conditions, not just steady-state operation — since HMI usability failures disproportionately manifest during high-stress, high-consequence events.
  - **Failure-mode display testing**: verifying that loss of communication to a field device or data source is visually distinguished from a legitimate zero/normal value (e.g., using a distinct "stale data" or "bad quality" indicator), a common and safety-relevant HMI design requirement.

### Example: Tag Quality/Communication Failure Indication Pattern

```pascal
// Pseudocode pattern for HMI tag quality indication
IF Tag.CommStatus = BAD OR Tag.Quality = UNCERTAIN THEN
    DisplayValue := "---";
    DisplayColor := ColorStaleData; // distinct from normal or alarm color
ELSE
    DisplayValue := FormatValue(Tag.Value);
    DisplayColor := EvaluateAlarmColor(Tag.Value, Tag.AlarmLimits);
END_IF;
```

This pattern ensures operators can distinguish "the process value is genuinely zero/normal" from "the system does not currently know the process value" — conflating these is a well-documented cause of operator misdiagnosis during communication failures.

### Related Topics

- SCADA System Software Design
- High-Performance HMI Design per ISA-101
- Alarm Rationalization per ISA-18.2
- PLC Program Architecture and Modularization
- Operator Training Simulator Development
- Instrumentation Symbology per ISA-5.1
- Management of Change Processes for Industrial Control Systems