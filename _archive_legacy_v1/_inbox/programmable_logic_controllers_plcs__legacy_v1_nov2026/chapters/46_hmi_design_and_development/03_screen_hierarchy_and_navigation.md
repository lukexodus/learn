## Screen Hierarchy and Navigation


### Overview

**Screen hierarchy** is the organized structure of an HMI application's screens: which screens exist, how they are grouped into levels, and how they relate to one another. **Navigation** is the set of mechanisms (buttons, menus, tabs, links, gestures, automatic transitions) that lets an operator move between those screens. Together they determine how quickly an operator can find the right information, how reliably they can reach a control during an abnormal situation, and how much training the interface requires.

For PLC engineers, screen hierarchy and navigation are engineering decisions as much as design ones. The structure must match the plant or machine structure, the data bound to each screen must be affordable for the communication link and the HMI runtime, and the navigation logic must remain predictable when alarms, user roles, communication faults, and recipe changes alter what an operator is allowed or required to see.

**Refresher: HMI.** A Human-Machine Interface (HMI) is the software and hardware through which an operator observes and interacts with a machine or process. It reads and writes PLC data over a communication link and presents it as screens containing graphics, values, controls, alarms, and trends.

**Refresher: ISA-101.** ISA-101 is the international standard family for HMI design in process automation. It addresses work processes, display hierarchy, navigation, and display design, and it is the usual reference when defining a display hierarchy for process plants. [Unverified] for the exact clause numbers and the latest edition, so confirm against the current standard.

**Key Points**

- A hierarchy should mirror how operators think about the process (overview, area, unit, equipment, detail), not how the PLC program or tag database is organized.
- Navigation must provide constant orientation: the operator should always know where they are, how they got there, and how to get back.
- Critical functions (alarm list, overview, stop or safe-state related displays) must be reachable in a minimal, constant number of actions from every screen.
- Navigation is not a safety function. Emergency stops and other safety functions remain hardwired and independent of screen navigation.
- Specific recommendations (such as screen counts, click depth, and target sizes) are guidelines that depend on the application, the operator, and the applicable standard. [Unverified] for any numeric threshold that is not tied to a cited standard.

### Why Hierarchy and Navigation Matter

| Problem in poorly structured HMIs | Consequence | Structural remedy |
| --- | --- | --- |
| Too many screens at one level | Operators search instead of act | Group by area and function, use levels |
| Deep nesting | Slow access, lost orientation | Limit depth, add direct shortcuts to key screens |
| Inconsistent button placement | Mis-clicks, slow response | Fixed navigation zone on every screen |
| No indication of current location | Operators lose context | Header with title, path, and highlighted active item |
| Screens organized by PLC program | Operators cannot map screens to the plant | Organize by process or machine structure |
| Alarm screen hard to reach | Delayed response | Permanent alarm banner and alarm button |
| Hidden or modal-only critical controls | Missed actions | Consistent location, avoid burying controls in popups |
| Screens that load too many tags | Slow response, driver overload | Distribute data across levels, load only visible tags |

### Hierarchy Models

#### Four-Level Process Display Hierarchy

A widely used structure for process plants, consistent with ISA-101 concepts, organizes displays into four levels. Names vary by source.

| Level | Name | Purpose | Typical content |
| --- | --- | --- | --- |
| **Level 1** | Process / plant overview | Situational awareness of the whole process | Key performance indicators, main process flow, summarized alarms, status of all areas |
| **Level 2** | Unit / area operation | Primary operating displays for a unit or area | Process graphics, controllers, key setpoints, equipment status, trends |
| **Level 3** | Equipment / detail | Detailed control and diagnosis of one piece of equipment or loop | Faceplates, interlocks, parameters, detailed status |
| **Level 4** | Support and diagnostic | Supporting information for troubleshooting and maintenance | Interlock logic displays, communication diagnostics, calibration data, help |

```mermaid
flowchart TD
    L1["Level 1: Plant Overview"] --> A1["Level 2: Area A"]
    L1 --> A2["Level 2: Area B"]
    L1 --> A3["Level 2: Utilities"]
    A1 --> U1["Level 3: Mixer 1 detail"]
    A1 --> U2["Level 3: Pump 1 faceplate"]
    A2 --> U3["Level 3: Reactor detail"]
    U1 --> D1["Level 4: Interlocks and diagnostics"]
    U3 --> D2["Level 4: Calibration and help"]
    L1 --> ALM["Alarm summary (global)"]
    L1 --> TRD["Trends (global)"]
    L1 --> SYS["System and diagnostics (global)"]
```

#### Machine-Level Hierarchy

Machine builders typically use a flatter structure.

| Level | Typical content |
| --- | --- |
| **Home / main screen** | Machine status, mode, production counters, active alarm banner |
| **Operation screens** | Manual controls, jog, start-up and shutdown sequences |
| **Production screens** | Recipe selection, batch data, counters |
| **Parameter / setup screens** | Setpoints, calibration, tooling data |
| **Diagnostic screens** | I/O status, drive status, communication state |
| **Alarm and event screens** | Active alarm list, history |
| **System and service screens** | User login, language, network, versions, backup |

#### Alternative Organizing Principles

| Principle | Description | Best suited for |
| --- | --- | --- |
| **Process / P&ID-based** | Screens follow the process flow and equipment | Continuous and batch process plants |
| **Physical / geographic** | Screens follow plant layout or site map | Distributed sites, utilities, water and wastewater |
| **Functional** | Screens follow tasks (start-up, production, maintenance) | Machines with distinct operating phases |
| **Role-based** | Screens or views differ per user role | Plants with operators, supervisors, maintenance, and engineers |
| **Hybrid** | Combines the above, for example geographic top level and process detail levels | Large, multi-area facilities |

**Selection guidance:** choose the principle that matches the operator's mental model. Operators who think "I am responsible for the mixing area" benefit from an area-based structure, while machine operators who follow a start-up sequence benefit from a functional structure.

### Screen Types

| Screen type | Purpose | Key design points |
| --- | --- | --- |
| **Overview / home** | Whole-system status at a glance | Few elements, clear status coding, links to areas |
| **Operational / process** | Day-to-day operation | Process graphic, key values, direct controls |
| **Detail / equipment** | Control and diagnosis of one item | Complete parameters, interlock status |
| **Faceplate (popup)** | Compact control of a single object | Consistent layout across all equipment of one type |
| **Alarm summary** | Active alarms and history | Sortable, filterable, acknowledgement actions |
| **Trend** | Historical and real-time values | Selectable pens, time span, scaling |
| **Parameter / setup** | Setpoints and configuration | Validation, confirmation, role restriction |
| **Recipe** | Recipe selection and editing | Version indication, comparison, confirmation of download |
| **Diagnostic** | I/O, drives, communication | Clear fault location and guidance |
| **Login / user** | Authentication | Clear status of current user and role |
| **Help / information** | Operating guidance | Context-sensitive where possible |
| **Popup / dialog** | Confirmation, input, messages | Minimal, clearly modal, consistent button order |

### Screen Layout Template

A fixed template places permanent navigation and status elements in the same position on every screen. This supports muscle memory and fast orientation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="100%" role="img" aria-label="Standard Screen Layout Template (svg_diagram)">
<title>Standard Screen Layout Template (svg_diagram)</title>
<rect width="900" height="520" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Standard Screen Layout Template (svg_diagram)</text>
<rect x="40" y="45" width="820" height="440" rx="8" fill="#f5f5f5" stroke="#455a64" stroke-width="2" />
<rect x="50" y="55" width="800" height="50" rx="4" fill="#e3f2fd" stroke="#1565c0" />
<text x="70" y="85" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0d47a1">Header: logo | screen title | breadcrumb path</text>
<text x="640" y="85" font-family="Arial, sans-serif" font-size="12" fill="#333333">user | date and time | mode</text>
<rect x="50" y="112" width="800" height="36" rx="4" fill="#ffebee" stroke="#c62828" />
<text x="70" y="135" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#b71c1c">Alarm banner: highest-priority unacknowledged alarms, count by priority</text>
<rect x="50" y="155" width="800" height="255" rx="4" fill="#ffffff" stroke="#9e9e9e" />
<text x="450" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#424242">Content Area</text>
<text x="450" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Process graphic, values, controls, trends (screen-specific)</text>
<rect x="50" y="417" width="800" height="60" rx="4" fill="#e8f5e9" stroke="#2e7d32" />
<text x="70" y="440" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1b5e20">Navigation bar (fixed position on every screen)</text>
<rect x="70" y="448" width="90" height="24" rx="3" fill="#ffffff" stroke="#2e7d32" />
<text x="115" y="465" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Overview</text>
<rect x="170" y="448" width="90" height="24" rx="3" fill="#ffffff" stroke="#2e7d32" />
<text x="215" y="465" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Areas</text>
<rect x="270" y="448" width="90" height="24" rx="3" fill="#ffffff" stroke="#2e7d32" />
<text x="315" y="465" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Alarms</text>
<rect x="370" y="448" width="90" height="24" rx="3" fill="#ffffff" stroke="#2e7d32" />
<text x="415" y="465" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Trends</text>
<rect x="470" y="448" width="90" height="24" rx="3" fill="#ffffff" stroke="#2e7d32" />
<text x="515" y="465" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Recipes</text>
<rect x="570" y="448" width="90" height="24" rx="3" fill="#ffffff" stroke="#2e7d32" />
<text x="615" y="465" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">System</text>
<rect x="690" y="448" width="70" height="24" rx="3" fill="#ffffff" stroke="#2e7d32" />
<text x="725" y="465" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Back</text>
<rect x="770" y="448" width="70" height="24" rx="3" fill="#ffffff" stroke="#2e7d32" />
<text x="805" y="465" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Login</text>
</svg>

| Zone | Content | Rule |
| --- | --- | --- |
| **Header** | Screen title, breadcrumb, user, time, operating mode | Same position and style on all screens |
| **Alarm banner** | Active, highest-priority alarms with acknowledgement | Never hidden by popups or full-screen content, subject to platform capability |
| **Content area** | Screen-specific graphics and controls | Reserve the edges for secondary information |
| **Navigation bar** | Primary navigation buttons | Fixed order and location, active item highlighted |
| **Secondary navigation** | Tabs or side menu within an area | Used for sub-screens at the same level |

Where the navigation bar is placed (bottom, top, or side) is a design decision. The key principle is **constant location** across the entire application. Many designers place it along the bottom edge for panel installations and along the top or left for desktop and web clients, depending on the operator posture and the display orientation.

### Navigation Patterns

| Pattern | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Persistent navigation bar** | Fixed buttons to main sections on every screen | Predictable, fast | Consumes screen space |
| **Hierarchical drill-down** | Click an object to open its detail screen | Intuitive for process graphics | Needs a way back and a path indicator |
| **Tabs** | Switch between sibling views | Compact, shows siblings | Limited to a few tabs per row |
| **Tree / menu** | Expandable list of screens | Handles large structures | Slower for frequent tasks |
| **Breadcrumb trail** | Shows the path (Plant > Area A > Mixer 1) and allows jumping up | Strong orientation | Needs consistent naming |
| **Back / Home buttons** | Return to previous or top screen | Simple recovery | Back semantics must be defined (previous screen versus parent screen) |
| **Direct links on process graphics** | Equipment symbols act as buttons | Short path to detail | Clickable zones must be visually indicated |
| **Popups / faceplates** | Overlay for control without leaving the screen | Context preserved | Popup stacking can confuse |
| **Hotkeys / function keys** | Hardware or soft keys mapped to key screens | Fast, glove-friendly | Requires consistent mapping and legends |
| **Swipe / gesture navigation** | Touch gestures to move among screens | Convenient on tablets | Unreliable with gloves or vibration, avoid for critical paths |
| **Automatic navigation** | Screen change triggered by event (alarm, state change) | Brings the operator to relevant information | Can disorient and interrupt tasks, use sparingly |
| **Search / quick access** | Look up equipment by name or tag | Efficient in large systems | Needs good naming and metadata |

#### Back vs Up vs Home

| Action | Meaning | Recommendation |
| --- | --- | --- |
| **Back** | Return to the previously viewed screen | Maintain a history stack for chronological return |
| **Up** | Go to the parent screen in the hierarchy | Useful for structured drill-down and available through the breadcrumb |
| **Home** | Go to the top-level overview | Always available from the same location |

Define which of these the application provides and apply it consistently. Mixing the meanings of "back" confuses operators.

### Navigation Depth and Reach

A common design goal is that any important screen is reachable within a small, constant number of actions. A frequently used guideline is to reach any screen in **three or fewer actions** from the overview. [Unverified] as a universal rule, since appropriate depth depends on the application.

Define the maximum number of actions for each function class.

| Function class | Target |
| --- | --- |
| Alarm summary | One action from any screen |
| Plant or machine overview | One action from any screen |
| Frequently used operating screens | One or two actions |
| Equipment detail screens | Two or three actions from the overview |
| Rarely used setup and configuration screens | May require more steps and a higher privilege level |

For a hierarchy with $b$ child screens per parent and depth $d$, the total number of screens at the deepest level is $b^d$. For example, $b = 5$ and $d = 3$ gives 125 screens at the lowest level, which can describe a sizeable plant while keeping each menu small. The relationship illustrates why a moderate branching factor with limited depth is preferable to a wide, flat list or a narrow, deep chain.

The **Hick-Hyman law** from human factors states that decision time grows with the logarithm of the number of choices:

$$T = a + b \log_2(n + 1)$$

where $n$ is the number of equally likely choices and $a$, $b$ are empirical constants. The practical implication is that doubling the number of items in a menu adds a modest, not doubled, time to the decision, which supports using a **moderate number of well-labeled choices per level** rather than very deep structures. [Inference] The law describes simple choice tasks and should not be read as an exact prediction of HMI performance.

### Navigation Orientation Cues

| Cue | Implementation |
| --- | --- |
| **Screen title** | Unique, descriptive, in the same position |
| **Breadcrumb path** | Shows the location in the hierarchy and supports jumping up |
| **Highlighted active item** | The current section is visually distinct in the navigation bar |
| **Consistent color coding** | Use color for status, not as the only identifier of the section |
| **Status roll-up on navigation buttons** | Navigation buttons for areas show the worst alarm state inside, so operators see where to go |
| **Screen ID** | Short code (for example `A2.03`) used for support and training |
| **Context information** | Plant area, equipment tag, and recipe visible on detail screens |

**Alarm roll-up on navigation** is especially valuable. A navigation button for "Area B" that changes appearance when any alarm exists beneath it leads the operator directly to the problem without scanning all areas.

### Alarm Integration in Navigation

Alarms interact strongly with navigation.

| Requirement | Design approach |
| --- | --- |
| Alarm visibility from every screen | Permanent alarm banner with count and the highest-priority alarm |
| One-action access to the alarm list | Dedicated button in the fixed navigation zone |
| Jump from alarm to context | Alarm line with a link to the relevant equipment or process screen |
| Acknowledge without losing place | Acknowledge from the banner or the alarm list, avoid forcing a screen change |
| Alarm sounds | Distinct, priority-dependent, with a clear silence or acknowledge action |
| Alarm area filtering | Filter by area, priority, or state so that operators see their own responsibilities |

Alarm presentation follows alarm management practice such as ISA-18.2 and IEC 62682. Automatic screen jumps on alarm are generally discouraged for operator-driven processes, because they can interrupt the operator's current task. [Inference] A banner plus a link is typically safer than a forced screen change.

### Role-Based and Permission-Based Navigation

| Role | Typical navigation access |
| --- | --- |
| **Operator** | Overview, operating screens, alarms, trends, recipe selection |
| **Supervisor** | Operator access plus reports, production data, parameter changes within limits |
| **Maintenance** | Diagnostic screens, I/O status, calibration, manual modes |
| **Engineer / administrator** | Configuration, user management, system settings, backups |

Design options:

- **Hide** screens the role cannot use. This reduces clutter, but may confuse users who expect a consistent layout.
- **Show but disable (grey out)** screens that need a higher privilege. This keeps the layout stable and teaches the structure, but invites repeated failed attempts.
- **Prompt for login** when a restricted screen is requested, then return to the requested screen.

Use a single consistent strategy. Also apply **automatic logout** or return to a safe default screen after inactivity, with timing appropriate for the process. Permissions must also be enforced on **write actions**, not only on navigation, because a user might reach a control through a shortcut or popup.

### Screen Change Logic and Interlocks

Some navigation is conditional.

| Condition | Navigation behavior |
| --- | --- |
| Unsaved parameter edits | Warn before leaving, offer apply or discard |
| Recipe download in progress | Prevent leaving or show progress, and block conflicting actions |
| Communication lost | Show a clear connection-lost state and keep navigation functional for diagnostic screens |
| Machine in a mode that disallows an operation | Disable or hide the control and explain why |
| Commissioning or maintenance mode | Unlock additional screens, with a clear mode indicator |

**Key Points**

- Navigation must keep working during communication failures so that the operator can reach diagnostic and alarm screens.
- Never rely on screen navigation or a hidden control to prevent a hazardous action. Interlocks belong in the PLC and, for safety, in certified safety systems.

### Popups, Faceplates, and Modal Dialogs

| Element | Use | Guidelines |
| --- | --- | --- |
| **Faceplate** | Control of a single equipment instance | Same layout for all instances of a type, opened from the process graphic, closed by an explicit close action |
| **Confirmation dialog** | Confirm irreversible or high-impact actions | Clear action label (for example "Start batch"), not generic "OK" |
| **Input dialog / keypad** | Numeric or text entry | Show limits, units, and current value |
| **Message popup** | Informational or warning message | Use sparingly, avoid trains of popups |
| **Login dialog** | Authentication | Clear indication of resulting role |

Guidelines:

- Limit **popup stacking** to one level where possible, so operators do not lose track of what is open.
- Ensure popups **do not cover the alarm banner or primary navigation** when operators must stay aware of alarms.
- Keep **button order and placement** identical across dialogs (for example confirm on one side, cancel on the other).
- Provide an obvious way to **close or cancel** without side effects.
- Avoid **modal-only critical controls**. An operator who needs to stop a process should not have to find a popup first.

### Touch Targets and Interaction

| Topic | Guidance |
| --- | --- |
| **Target size** | Make navigation buttons large enough for reliable touch with the expected input method (bare finger, gloves). A commonly cited minimum for finger targets is roughly 9 to 10 mm, with larger sizes for gloved or vibrating environments. [Unverified] for a specific standard requirement |
| **Spacing** | Keep adequate spacing between adjacent targets to avoid mis-touches |
| **Feedback** | Visible pressed state and, where useful, a short tone or haptic cue |
| **Double-action for risky operations** | Select, then confirm, instead of single-touch execution |
| **Gestures** | Provide a visible button alternative for any gesture |
| **Hardware keys** | Use for frequently used or critical navigation where tactile operation matters |
| **Touch lock / clean mode** | Allow cleaning without triggering navigation |

A target size in pixels can be derived from the physical size and pixel density:

$$p = s_{mm} \cdot \frac{\text{PPI}}{25.4}$$

where $s_{mm}$ is the target size in millimeters and PPI is the display pixel density. For example, a 10 mm target on a display of 149 PPI is about $10 \cdot 149 / 25.4 \approx 59$ pixels.

### Process Graphic Navigation

On process-based screens, equipment symbols often act as navigation elements.

| Practice | Rationale |
| --- | --- |
| Indicate **clickable objects** visually (consistent style, subtle border or cue) | Operators know what can be opened |
| Open the **faceplate** from the symbol and the **detail screen** from the faceplate | Progressive disclosure |
| Provide **links to adjacent areas** where process flow continues | Natural traversal of the process |
| Show **tag or equipment name** near the symbol | Orientation and communication with colleagues |
| Reflect **status** on the symbol (running, stopped, fault) in addition to color, such as shape or text | Accessibility and clarity |
| Avoid **overloading** a screen with navigation hotspots | Visual clutter |

### Example: Navigation Structure Definition

A navigation map written before building the screens helps review the structure with operators and keeps the engineering consistent.

**Example**

```yaml
navigation:
  global_bar:            # present on every screen, fixed position
    - id: overview
      target: S100_PlantOverview
    - id: areas
      target: S200_AreaMenu
    - id: alarms
      target: S900_AlarmSummary
      indicator: alarm_count_active
    - id: trends
      target: S800_Trends
    - id: recipes
      target: S700_Recipes
      min_role: Supervisor
    - id: system
      target: S950_System
      min_role: Maintenance
    - id: back
      action: history_back
    - id: login
      action: open_login_dialog

screens:
  S100_PlantOverview:
    level: 1
    children: [S210_AreaA, S220_AreaB, S230_Utilities]
    status_rollup: [S210_AreaA, S220_AreaB, S230_Utilities]
  S210_AreaA:
    level: 2
    parent: S100_PlantOverview
    children: [S211_Mixer1, S212_Pump1_Faceplate]
  S211_Mixer1:
    level: 3
    parent: S210_AreaA
    children: [S211_D1_Interlocks]
  S211_D1_Interlocks:
    level: 4
    parent: S211_Mixer1
    min_role: Maintenance

rules:
  max_actions_to_any_screen_from_overview: 3
  inactivity_return_screen: S100_PlantOverview
  inactivity_timeout_s: 600
  unsaved_changes_prompt: true
```

The values shown are illustrative and must be defined with the operators and the process requirements.

### Example: Navigation Script with Guard Logic

The following is conceptual pseudocode. API names vary by HMI platform.

**Example**

```javascript
// Illustrative pseudocode. API names differ by platform.
const history = [];
const MAX_HISTORY = 20;

function navigateTo(screenId, opts = {}) {
  const target = screens.get(screenId);
  if (!target) { ui.notify("Unknown screen: " + screenId); return; }

  // Role check
  if (target.minRole && !user.hasRole(target.minRole)) {
    ui.notify("Insufficient permission.");
    return;
  }

  // Unsaved edits guard
  if (currentScreen.hasUnsavedChanges() && !opts.force) {
    ui.confirm("Discard unsaved changes?", {
      ok: () => navigateTo(screenId, { force: true }),
      cancel: () => {}
    });
    return;
  }

  // Maintain a bounded history stack
  history.push(currentScreen.id);
  if (history.length > MAX_HISTORY) history.shift();

  currentScreen.close();
  target.open();
  breadcrumb.update(target.path);
}

function navigateBack() {
  const previous = history.pop();
  if (previous) navigateTo(previous, { force: false });
}
```

The PLC must still enforce interlocks and limits. HMI navigation guards improve usability but are not a protection layer.

### Mapping Screens to PLC Data

Hierarchy decisions affect PLC and communication design.

| Concern | Recommendation |
| --- | --- |
| **Tag organization** | Mirror the screen hierarchy in structured tag names (for example `Plant.AreaA.Mixer1.Motor.Speed`) so each screen binds to a coherent subtree |
| **Faceplate binding** | Bind faceplates to PLC data types (UDTs) so one template serves all instances |
| **Data load per screen** | Bind only the tags needed by the visible screen. Most runtimes read only visible objects, but verify for the platform |
| **Overview screens** | Use summary tags (roll-up status words produced in the PLC) instead of binding thousands of raw tags |
| **Alarm roll-up** | Compute area-level alarm summaries in the PLC or in the HMI alarm engine rather than scripting loops over many tags |
| **Navigation request from PLC** | Where the PLC must request a screen (for example "show recipe screen when a changeover is needed"), use a defined mechanism such as a screen-number tag, and treat it as a request that the HMI may ignore based on context |
| **Screen number feedback to PLC** | Some platforms expose the current screen number to the PLC for logging or conditional logic. Use sparingly to avoid coupling control logic to HMI layout |

**Example**

The following IEC 61131-3 Structured Text sketch builds a roll-up status word per area so the overview screen binds to one tag per area. Names are illustrative.

```iecst
VAR_GLOBAL
    AreaA_AlarmActive   : BOOL;   // any alarm in area A
    AreaA_AlarmUnack    : BOOL;   // unacknowledged alarm in area A
    AreaA_Worst         : USINT;  // 0 = normal, 1 = low, 2 = medium, 3 = high
END_VAR

VAR
    i : INT;
END_VAR

AreaA_Worst := 0;
FOR i := 1 TO 20 DO
    IF AlarmTable_A[i].Active AND AlarmTable_A[i].Priority > AreaA_Worst THEN
        AreaA_Worst := AlarmTable_A[i].Priority;
    END_IF
END_FOR
AreaA_AlarmActive := (AreaA_Worst > 0);
```

An overview button for Area A binds its color and shape cue to `AreaA_Worst`, so operators see which area needs attention without opening each area screen.

### Design Process

```mermaid
flowchart TD
    A["1. Analyze operator tasks, roles, and responsibilities"] --> B["2. List information and control needs per task"]
    B --> C["3. Choose organizing principle (process, geographic, functional, role-based, hybrid)"]
    C --> D["4. Define hierarchy levels and naming"]
    D --> E["5. Define layout template and fixed navigation zone"]
    E --> F["6. Define navigation rules (reach, back/up/home, roles, alarms)"]
    F --> G["7. Create navigation map and screen list"]
    G --> H["8. Prototype with paper or mock-up and review with operators"]
    H --> I["9. Build library objects, templates, and screens"]
    I --> J["10. Test navigation under normal and abnormal conditions"]
    J --> K{"Operators reach tasks quickly and correctly?"}
    K -->|"No"| D
    K -->|"Yes"| L["11. Document, train, and baseline"]
```

**Steps in practice**

1. **Task analysis**: interview operators and observe actual work. List frequent, critical, and rare tasks.
2. **Screen inventory**: list every needed screen and assign a level and a unique ID.
3. **Navigation map**: draw the structure as a diagram and review it before building any graphics.
4. **Template first**: build the header, alarm banner, and navigation bar as a template used by all screens.
5. **Prototype**: test with paper, slides, or a clickable mock-up, and run scenario walkthroughs with operators.
6. **Walkthrough scenarios**: for each critical scenario (start-up, alarm flood, equipment failure, changeover), count the actions needed to reach the necessary information.
7. **Abnormal-condition testing**: test navigation during communication loss, with an alarm burst, after logout, and with limited permissions.

### Testing Navigation

| Test | Purpose |
| --- | --- |
| **Reachability test** | Every screen reachable from the overview, with no orphans or dead ends |
| **Depth test** | Counts actions to each key screen and compares to the target |
| **Consistency review** | Same button in the same place with the same label on every screen |
| **Round-trip test** | Navigating into a screen and back returns to the expected place |
| **Role test** | Each role sees and reaches exactly what is intended |
| **Alarm scenario test** | Operators locate and respond to a simulated alarm event from different starting screens |
| **Failure test** | Navigation keeps working with communication lost, with the alarm banner and diagnostic access intact |
| **Performance test** | Screen change time with the full tag load meets the requirement |
| **Usability test** | Time and error counts for representative tasks with real operators |
| **Regression test** | Re-test navigation after changes to screens, roles, or the platform version |

### Performance Considerations

Navigation speed influences perceived quality and operator confidence.

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Tags per screen | More tags mean longer first update | Group tags, use block reads or subscriptions, limit per-screen tags |
| Graphics complexity | Slow rendering on embedded panels | Use vector graphics, limit gradients and animations, reduce object count |
| Scripts on screen open | Delay before display | Keep open-event scripts short and non-blocking |
| Popups with many objects | Slow opening | Keep faceplates compact |
| Cached screens | Faster return | Where the platform supports preloading, preload the most-used screens within memory limits |
| Network latency | Delayed values | Use local runtime copies or caching for slow links |

A rough estimate of the time until all values on a newly opened screen are valid is:

$$t_{screen} \approx t_{render} + \frac{N_{tags}}{R_{read}}$$

where $t_{render}$ is the render time, $N_{tags}$ is the number of newly requested tags, and $R_{read}$ is the effective read rate (tags per second) of the communication path. [Inference] This is a first-order estimate. Actual behavior depends on caching, block grouping, and the driver, so measure on the target hardware.

### Accessibility and Localization

| Topic | Guidance |
| --- | --- |
| **Color independence** | Do not rely on color alone for navigation state or alarm priority. Add shape, text, or position cues |
| **Language** | Provide text lists for multi-language labels, and size buttons for text expansion (some languages are considerably longer than English) |
| **Reading direction** | Plan mirrored layouts where right-to-left languages are required |
| **Icons** | Combine icons with text labels, since icon meaning varies across cultures and training |
| **Contrast** | Maintain adequate contrast between text and background for all navigation states |
| **Lighting** | Provide a dimmed or dark theme where operators work in low light |

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Navigation reflecting PLC program structure | Operators cannot find equipment | Organize by process or machine structure |
| Navigation bar that changes between screens | Lost orientation, mis-clicks | Fixed template |
| Deep, narrow menus | Slow access | Flatten, add direct links, shortcuts |
| Wide, flat menus with dozens of items | Visual search burden | Group into levels or categories |
| Hidden gestures required for key navigation | Missed functions | Visible buttons for all essential navigation |
| Automatic screen jumps on every alarm | Interrupts operator tasks | Banner plus link, auto-jump only for rare, justified cases |
| Popups covering the alarm banner | Missed alarms | Keep the banner above the popup layer |
| Inconsistent labels for the same screen | Confusion in communication | Single naming standard |
| Navigation that fails when communication is lost | No access to diagnostics | Keep static navigation functional independent of data |
| Overloaded overview screen | No situational awareness | Show only key status and links |
| Screen IDs and titles missing | Hard to support and train | Add IDs and consistent titles |
| Back button with ambiguous meaning | Unexpected destinations | Define and document back, up, and home behavior |

### Best Practices

- **Start from operator tasks and the plant or machine structure**, then derive the hierarchy.
- Use a **limited number of levels** with a **moderate number of items per level**, and give every key screen a **short, constant path**.
- Place **navigation, alarm banner, and header in fixed positions** through a shared template.
- Provide **orientation cues**: unique titles, breadcrumbs, highlighted active item, and status roll-ups on navigation buttons.
- Make the **alarm summary and the overview reachable in one action** from every screen.
- Keep **safety functions hardwired** and independent of screen navigation.
- Use **progressive disclosure**: overview first, then area, equipment, and detail on demand.
- Standardize **faceplates and popups** per equipment type, and limit popup stacking.
- Apply **role-based access consistently**, enforce permissions on writes as well as navigation, and use inactivity logout with a defined return screen.
- Keep navigation **functional under abnormal conditions** such as communication loss and alarm floods.
- Design for **touch reality**: large targets, spacing, glove use, and no gesture-only navigation for critical functions.
- Bind **overview screens to PLC-calculated summary tags** to keep communication load low.
- **Prototype and test with operators** before building, and record screen IDs, structure, and rules in the project documentation.
- Maintain a **navigation map** as a controlled document alongside the HMI project.

**Key Points**

- Screen hierarchy organizes an HMI into levels (overview, area, equipment, detail, support) that mirror the process or machine and the operator's mental model. Navigation provides the means to move through that structure.
- A fixed layout template (header, alarm banner, content, navigation bar) provides constant orientation, and cues such as breadcrumbs, highlighted active items, and alarm roll-ups reduce search effort.
- Critical access paths (overview, alarms) must be one action away from anywhere, and navigation must keep working under communication loss and alarm floods.
- Role-based navigation, unsaved-change guards, and popup discipline protect usability, but interlocks and safety functions belong in the PLC and certified safety systems.
- Hierarchy and tag organization should mirror each other, with PLC-calculated roll-up tags supporting efficient overview screens.
- Numeric guidelines (navigation depth, target sizes, timeouts) are application-dependent and should be validated with operators and applicable standards such as ISA-101.

**Conclusion**

Screen hierarchy and navigation turn a collection of screens into a usable operating tool. A structure that follows the process, a fixed layout template, consistent navigation patterns, strong orientation cues, and dependable alarm access allow operators to find information quickly and act correctly under both normal and abnormal conditions. Aligning the hierarchy with structured PLC data, enforcing roles and guards consistently, testing with real operators and failure scenarios, and documenting the navigation map as a controlled artifact give a maintainable HMI that remains clear as the machine or plant evolves.

**Related Topics**

- ISA-101 display hierarchy and HMI lifecycle work processes
- High-performance HMI design and situational awareness
- Alarm management (ISA-18.2 / IEC 62682) and alarm presentation
- Faceplate and library object design
- HMI color, symbol, and typography standards
- Role-based access control and audit trails in HMI platforms
- Trend and historian screen design
- Recipe management screens and confirmation workflows
- Touch interaction design for industrial environments
- Multi-language HMI design and localization
- Web-based and responsive HMI navigation
- Operator task analysis and usability testing
- HMI performance optimization and tag load management
- Remote access and multi-client navigation consistency