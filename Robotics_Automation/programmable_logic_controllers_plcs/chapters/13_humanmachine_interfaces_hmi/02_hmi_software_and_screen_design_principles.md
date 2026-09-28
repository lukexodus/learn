## HMI Software and Screen Design Principles


### Overview

HMI screen design directly affects operator situational awareness, response time to abnormal conditions, and overall system usability. Well-established design principles — many originating from research into industrial alarm management and human factors engineering — guide the creation of HMI screens that support rather than hinder operator decision-making, particularly during upset or emergency conditions when clear, rapid comprehension matters most.

### High-Performance HMI Philosophy

A significant shift in industrial HMI design practice, often associated with published guidance such as ISA-101 and the influential work summarized in various high-performance HMI handbooks, moves away from the traditionally common "bright, colorful, 3D-styled" HMI aesthetic toward a deliberately **minimalist, low-contrast, grayscale-based** design philosophy.

**Core principle:** Under this approach, color and visual emphasis are reserved almost exclusively for communicating abnormal conditions (alarms, out-of-range values) — the normal operating state of a process is represented in muted grayscale tones so that an abnormal condition, when it occurs, visually stands out immediately against a calm baseline, rather than competing for attention against an already colorful, visually "noisy" screen.

```mermaid
flowchart TD
    A[Traditional HMI Style] --> B[Bright colors used for normal equipment status]
    A --> C[3D shading and skeuomorphic graphics]
    A --> D[Abnormal conditions harder to visually distinguish]
    E[High-Performance HMI Style] --> F[Grayscale/muted colors for normal status]
    E --> G[Flat, simple 2D graphics]
    E --> H[Color reserved for alarms/abnormal conditions - stands out immediately]
```

[Inference] While high-performance HMI principles are widely referenced in current industry guidance and training material, the degree of adoption in any specific existing facility varies considerably, since many operating HMI systems were designed under earlier stylistic conventions and have not been redesigned; the principles described here represent current recommended practice rather than a universal description of deployed systems.

### Screen Hierarchy

Effective HMI navigation is typically organized into a hierarchical structure allowing an operator to move from broad overview to specific detail:

```mermaid
flowchart TD
    A[Level 1: Plant/Area Overview] --> B[Level 2: Unit/Process Overview]
    B --> C[Level 3: Equipment Detail/Control Screen]
    C --> D[Level 4: Diagnostic/Engineering Detail]
```

- **Level 1 (Overview):** Highest-level summary of overall plant or area status, typically showing key performance indicators and overall health at a glance, allowing an operator to quickly identify which area requires attention.
- **Level 2 (Unit/Process):** Process-level detail for a specific unit or production line, showing major equipment states and key process values relevant to operating that unit.
- **Level 3 (Equipment/Control):** Detailed control screens for specific equipment, showing all relevant setpoints, actual values, and control interaction points for operating that specific device or subsystem.
- **Level 4 (Diagnostic):** Engineering/maintenance-level detail, often including diagnostic data, configuration parameters, or troubleshooting information not needed for routine operation but valuable for maintenance and troubleshooting activities.

A well-designed navigation scheme allows an operator to reach any relevant screen within a small, consistent number of navigation actions (often cited as a target of 2-3 clicks/touches maximum to reach any screen from the overview level), avoiding deeply nested menu structures that slow response during time-critical situations.

### Color Usage Principles

- **Reserve saturated colors for abnormal conditions:** Bright red, yellow, or flashing indicators should be reserved for genuine alarm or out-of-tolerance conditions, not used decoratively or for routine status indication, preserving their attention-getting power for when it actually matters.
- **Consistent color coding across the entire application:** The same color should mean the same thing on every screen (e.g., if a specific shade of amber indicates a warning-level condition, it should not also be used elsewhere to represent something benign), avoiding operator confusion from inconsistent conventions between screens.
- **Consider color vision deficiency:** A meaningful percentage of the general population has some form of color vision deficiency (most commonly red-green); critical status information should not rely on color alone to convey meaning — supplementing color with shape, position, text, or iconography ensures the information remains accessible to operators with color vision deficiency.
- **Avoid pure red/green for non-alarm status where possible in some design philosophies:** Some high-performance HMI guidance recommends avoiding overuse of the specific red/green pairing for routine on/off status (reserving true red specifically for alarm conditions), instead using other visual conventions (e.g., grayscale fill states) for routine equipment status.

### Object and Symbol Design

- **Standardized symbol libraries:** Using a consistent, standardized set of symbols for common equipment types (pumps, valves, tanks, conveyors) across an entire HMI application — and ideally across an entire facility or company — reduces operator learning curve when moving between different screens or systems, and various industry standards (such as ISA-5.1 for process instrumentation symbology) provide reference conventions.
- **Avoid excessive skeuomorphic/3D styling:** Overly detailed, photorealistic, or heavily 3D-shaded equipment graphics can visually compete with the actual status information the graphic is meant to convey, and are generally discouraged under high-performance HMI philosophy in favor of simpler, flatter representations that draw attention to status rather than decorative visual detail.
- **Dynamic elements should clearly indicate state changes:** Animation, fill-level changes, or color changes representing real equipment state changes should be immediately and unambiguously distinguishable from static background graphic elements.

### Alarm Presentation on HMI Screens

- **Alarm banner/summary consistency:** A persistent, consistently-positioned alarm summary or banner (often at the top or bottom of every screen) ensures an operator can see current active alarms regardless of which specific screen they are currently viewing, rather than needing to navigate to a dedicated alarm screen to become aware of a new alarm condition.
- **Alarm prioritization display:** Visually distinguishing alarm priority levels (e.g., critical/emergency vs. warning vs. informational) through consistent color, sizing, or positioning conventions helps an operator triage attention appropriately during a multi-alarm situation.
- **Avoiding alarm flooding through screen design:** While alarm rationalization (determining which conditions genuinely warrant an alarm) is primarily an engineering/configuration activity, screen design can support or undermine effective alarm management — for example, ensuring the alarm summary display itself remains usable and readable even during a significant alarm flood, rather than becoming an unreadable wall of text.

### Trend and Historical Data Presentation

- **Appropriate time-scale selection:** Trend displays should default to a time scale relevant to the process dynamics being monitored — a fast-changing pressure transient benefits from a short time window with high resolution, while a slow thermal process trend may be more useful over a much longer window.
- **Clear axis labeling and units:** Trend charts should unambiguously label engineering units and scale, avoiding operator misinterpretation of displayed values.
- **Overlay and comparison capability:** Allowing multiple related trend values to be overlaid on a single chart (e.g., setpoint vs. actual value) supports operator assessment of control loop performance at a glance.

### Navigation and Interaction Design

- **Consistent screen layout conventions:** Placing common elements (navigation menu, alarm banner, area/screen title, current user/mode indicator) in the same location across every screen reduces operator cognitive load when moving between screens.
- **Confirmation for critical/irreversible actions:** Commands with significant consequences (starting large equipment, opening a critical valve, changing operating mode) typically warrant a confirmation step or dialog to reduce the risk of an accidental touch/click causing an unintended action, balanced against not over-using confirmation dialogs for routine actions to the point operators habitually dismiss them without reading.
- **Appropriate use of pop-up windows/dialogs:** Overuse of modal pop-up windows can obscure important background screen information or interrupt operator workflow; reserving pop-ups for genuinely important, time-sensitive interactions (such as a critical alarm acknowledgment) rather than routine navigation is generally recommended.

### HMI Software Architecture Concepts

**Tag/variable database:** The central data structure within HMI software linking each displayed value or control point to its corresponding PLC data address, typically configured once and referenced by name throughout the HMI project's screens, scripts, and logic rather than requiring the underlying PLC address to be re-entered on every screen that uses that value.

**Templates and symbol libraries:** Reusable screen templates and graphic symbol objects allow consistent design elements (equipment symbols, navigation bars, alarm banners) to be created once and reused across many screens, both accelerating development and helping ensure the consistency principles described above are maintained throughout a large project.

**Scripting and logic:** Most HMI software platforms support some form of embedded scripting (often VBScript, JavaScript, or a vendor-specific scripting language) for implementing screen logic beyond simple tag display/control — such as conditional visibility, calculated display values, or custom user interaction behavior — used judiciously, since excessive scripting complexity within the HMI layer can make an application harder to maintain and troubleshoot compared to keeping complex logic within the PLC program itself.

```mermaid
flowchart TD
    A[HMI Software Project] --> B[Tag Database - Links to PLC Addresses]
    A --> C[Screen Templates and Symbol Library]
    A --> D[Alarm Configuration]
    A --> E[Trend/Historical Data Configuration]
    A --> F[Security/User Access Configuration]
    A --> G[Scripting/Logic - used judiciously]
```

### User Access and Security Levels

Most HMI software supports configurable user access levels, restricting certain screens, controls, or parameter changes to appropriately authorized personnel (e.g., operators able to start/stop equipment and acknowledge alarms, while only supervisors or engineers can modify certain setpoints or configuration parameters), typically implemented through a combination of user login and role-based permission configuration within the HMI project.

### Common HMI Design Pitfalls

- **Overloading a single screen with excessive information:** Cramming too much data or too many controls onto one screen increases cognitive load and can obscure the most operationally important information among less critical detail.
- **Inconsistent design conventions across screens:** Different colors, symbols, or layouts meaning different things on different screens within the same application, developed by different individuals over time without a maintained style guide.
- **Overuse of bright colors and flashing for non-critical status:** Undermines the effectiveness of color and flashing as genuine attention-getting mechanisms for true abnormal conditions.
- **Deeply nested navigation:** Requiring many navigation steps to reach commonly-needed screens, slowing operator response during time-critical situations.
- **Neglecting to design for abnormal/emergency conditions specifically:** Focusing screen design primarily on normal operation without adequately considering how the screen will function and communicate during an alarm flood or major upset condition, which is often when good HMI design matters most.

**Related Topics:**

- HMI Hardware Types and Selection
- Alarm Management and Rationalization (ISA-18.2)
- ISA-101 High-Performance HMI Guidance
- SCADA System Architecture
- Human Factors Engineering in Industrial Control
- User Access Control and Security Levels in Control Systems