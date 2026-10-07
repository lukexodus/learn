## Screen navigation and hierarchy design


### Overview

Screen navigation and hierarchy design is the discipline of organizing HMI screens into a structure that lets an operator find the right information quickly, move between it predictably, and always know where they are in the process. An HMI for a PLC-controlled process can contain dozens to thousands of screens, so poor structure slows fault response and raises the chance of operator error.

Two related concepts:

| Concept | Definition |
| --- | --- |
| Screen hierarchy | The logical organization of screens into levels, from plant-wide overview down to equipment detail and diagnostics |
| Navigation | The mechanisms (buttons, menus, breadcrumbs, gestures, hardware keys, scripts) that move the operator between screens |

**Key Points**

- Hierarchy reflects the process and the operator's tasks, not the PLC program structure or the order in which screens were built.
- Navigation must be consistent. The same control in the same place should always do the same thing.
- Critical functions, especially alarm access and a return-to-overview route, should remain reachable from every screen.
- Guidance from standards such as ISA-101 is advisory. Adapt it to the site's operating philosophy and applicable regulations.

### Display Hierarchy Model

A common layered model, consistent with ISA-101 display-hierarchy guidance, organizes screens into four levels. Naming and the exact number of levels vary by site and vendor.

| Level | Name | Scope | Typical content |
| --- | --- | --- | --- |
| 1 | Process overview | Whole plant or line | Key performance indicators, major equipment status, top-priority alarms |
| 2 | Unit / area control | One process unit or area | Primary controls, main process values, interlock status, unit trends |
| 3 | Equipment detail | One machine, loop, or device | Full control set, setpoints, tuning, detailed status, faceplates |
| 4 | Support and diagnostics | Supporting information | Sensor and drive diagnostics, calibration, help, maintenance data, communication status |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Screen hierarchy levels (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Screen Hierarchy Levels (svg_diagram)</text>
<rect x="280" y="45" width="200" height="50" rx="6" fill="#e8eef7" stroke="#333" />
<text x="380" y="68" text-anchor="middle" font-weight="bold">Level 1: Overview</text>
<text x="380" y="85" text-anchor="middle" font-size="11">Plant / line summary</text>
<rect x="80" y="140" width="200" height="50" rx="6" fill="#dff3e3" stroke="#333" />
<text x="180" y="163" text-anchor="middle" font-weight="bold">Level 2: Area A</text>
<text x="180" y="180" text-anchor="middle" font-size="11">Unit control</text>
<rect x="480" y="140" width="200" height="50" rx="6" fill="#dff3e3" stroke="#333" />
<text x="580" y="163" text-anchor="middle" font-weight="bold">Level 2: Area B</text>
<text x="580" y="180" text-anchor="middle" font-size="11">Unit control</text>
<rect x="20" y="245" width="150" height="50" rx="6" fill="#fdf1d8" stroke="#333" />
<text x="95" y="268" text-anchor="middle" font-weight="bold">Level 3: Pump 1</text>
<text x="95" y="285" text-anchor="middle" font-size="11">Equipment detail</text>
<rect x="190" y="245" width="150" height="50" rx="6" fill="#fdf1d8" stroke="#333" />
<text x="265" y="268" text-anchor="middle" font-weight="bold">Level 3: Mixer 1</text>
<text x="265" y="285" text-anchor="middle" font-size="11">Equipment detail</text>
<rect x="500" y="245" width="160" height="50" rx="6" fill="#fdf1d8" stroke="#333" />
<text x="580" y="268" text-anchor="middle" font-weight="bold">Level 3: Filler 1</text>
<text x="580" y="285" text-anchor="middle" font-size="11">Equipment detail</text>
<rect x="190" y="320" width="150" height="40" rx="6" fill="#f3dfe9" stroke="#333" />
<text x="265" y="345" text-anchor="middle" font-weight="bold">Level 4: Diagnostics</text>
<line x1="380" y1="95" x2="180" y2="140" stroke="#333" stroke-width="2" />
<line x1="380" y1="95" x2="580" y2="140" stroke="#333" stroke-width="2" />
<line x1="180" y1="190" x2="95" y2="245" stroke="#333" stroke-width="2" />
<line x1="180" y1="190" x2="265" y2="245" stroke="#333" stroke-width="2" />
<line x1="580" y1="190" x2="580" y2="245" stroke="#333" stroke-width="2" />
<line x1="265" y1="295" x2="265" y2="320" stroke="#333" stroke-width="2" />
<line x1="280" y1="165" x2="480" y2="165" stroke="#333" stroke-width="1" stroke-dasharray="6 4" />
<text x="380" y="158" text-anchor="middle" font-size="11">lateral (peer) link</text>
</svg>

### Designing the Hierarchy

#### Step 1: Analyze the Process and the Operator

Base the structure on how operators actually work.

| Input | What to extract |
| --- | --- |
| P&IDs and process flow diagrams | Natural process units and area boundaries |
| Control narrative / functional specification | Operating modes, sequences, interlocks |
| Operator interviews and shift observation | Frequent tasks, information needs, pain points |
| Alarm philosophy | Which alarms map to which screens |
| Roles | Operator, supervisor, maintenance, and engineer information needs |

#### Step 2: Group by Task, Not by Data Source

Screens organized around the operator's task (for example, "start the batch" or "investigate a high-temperature alarm") outperform screens organized by signal type (for example, "all analog inputs"). Group equipment that is operated or troubleshot together.

#### Step 3: Choose Depth and Breadth

Depth is the number of levels between the overview and the deepest detail. Breadth is the number of choices offered on one screen.

For a balanced tree with branching factor $b$ and depth $d$ (levels below the root), the total number of screens is:

$$N = \frac{b^{d+1} - 1}{b - 1}$$

For $b = 4$ and $d = 2$: $N = \frac{4^{3} - 1}{4 - 1} = 21$ screens.

**Key Points**

- Deep hierarchies increase the number of selections needed to reach a detail screen. Wide hierarchies crowd the screen with options.
- A commonly cited guideline is to keep critical information within about three selections of the overview. [Inference: this is a rule of thumb, and the right number depends on the process and operator training.]
- Where a process is large, prefer adding a level (an area screen) over overloading one screen with dozens of buttons.

#### Step 4: Define Screen Types

| Screen type | Purpose | Example |
| --- | --- | --- |
| Overview | Situational awareness at a glance | Plant summary with equipment states |
| Area / unit | Operate a process section | Mixing area with pumps, valves, key values |
| Detail | Full control of one asset | Motor with all commands and statuses |
| Faceplate (popup) | Compact control of one object without leaving the current screen | Valve open/close and status popup |
| Trend | Time-history analysis | Multi-pen trend for a unit |
| Alarm | Active and historical alarm list | Alarm summary and history |
| Diagnostic | Health of devices and communications | Network status, drive fault codes |
| Setup / configuration | Parameters, recipes, users | Recipe editor |
| Help | Procedures and explanations | Startup checklist |

### Navigation Models

| Model | Description | Best for | Weakness |
| --- | --- | --- | --- |
| Hierarchical (tree) | Move up and down levels only | Small, clearly layered systems | Slow lateral movement between related areas |
| Lateral (peer) | Direct links between screens at the same level | Adjacent process units | Can produce a tangled web if overused |
| Hybrid | Tree structure plus a persistent menu and selected lateral and shortcut links | Most industrial systems | Requires a documented navigation standard |
| Sequential (wizard) | Fixed step-by-step order | Startup procedures, calibration | Poor for free exploration |
| Search / direct-access | Jump by tag or equipment name | Large plants | Needs a good naming scheme and search feature |

Most production HMIs use the hybrid model.

### Navigation Elements

#### Persistent Navigation Frame

A fixed region present on every screen provides a stable frame. Typical regions:

```plaintext
+--------------------------------------------------------------+
| HEADER: plant/area name | date-time | user | alarm banner     |
+--------------------------------------------------------------+
| NAV BAR: Overview | Area A | Area B | Trends | Alarms | ...   |
+--------------------------------------------------------------+
|                                                              |
|                    WORKING AREA (screen content)             |
|                                                              |
+--------------------------------------------------------------+
| FOOTER: breadcrumb | Back | Home | comm status | help         |
+--------------------------------------------------------------+
```

The header, navigation bar, and footer are usually implemented once as a template and reused. Changing a template updates every screen that uses it, where the platform supports templates.

#### Common Controls

| Control | Function | Design guidance |
| --- | --- | --- |
| Home / Overview button | Return to the top level | Same position on every screen |
| Back button | Return to the previously viewed screen | Define whether it follows history or parent-level logic and apply that rule consistently |
| Up / Parent button | Go one level up the hierarchy | Distinct from Back |
| Level navigation bar | Direct access to areas | Highlight the current selection |
| Breadcrumb trail | Shows path such as `Overview > Mixing > Mixer 1` | Each element can be selectable |
| Equipment links | Jump from a symbol to its detail screen or faceplate | Use a consistent visual cue that the object is selectable |
| Alarm indicator | Shows count and highest priority of active alarms, opens the alarm screen | Visible on every screen |
| Function keys / hardware keys | Fixed shortcuts on key-operated panels | Map to the same screens across the project |
| Gestures (swipe, pinch) | Move or zoom on touch devices | Use sparingly and provide a visible alternative |

#### Faceplates and Popups

A faceplate is a reusable popup bound to a structured tag that presents the controls and status for one object, such as a valve or motor.

- Use faceplates for quick actions so the operator keeps the surrounding process context.
- Keep popups small and closable, and avoid stacking popups on top of each other.
- Decide whether a popup is modal (blocks other actions) or non-modal, and apply the choice consistently.
- Do not place a popup over the information needed to make the decision it supports.

### Navigation Patterns

```mermaid
flowchart TD
    OV[Overview] --> A[Area A]
    OV --> B[Area B]
    OV --> AL[Alarm Summary]
    OV --> TR[Trends]
    A --> A1[Equipment Detail: Pump 1]
    A --> A2[Equipment Detail: Mixer 1]
    B --> B1[Equipment Detail: Filler 1]
    A1 --> D1[Diagnostics: Pump 1]
    A <--> B
    AL --> A1
    AL --> B1
    A1 -->|Faceplate popup| F1[Pump 1 Faceplate]
    A1 --> A
    A --> OV
    B --> OV
```

Recurring patterns:

| Pattern | Description |
| --- | --- |
| Drill-down | Select an equipment symbol on an overview to reach its detail screen |
| Alarm-to-context | Selecting an alarm opens the screen or faceplate for the equipment that raised it |
| Shortcut to related screen | A detail screen links to its trend, its parameters, and its diagnostics |
| Contextual navigation | The selected equipment is passed to a shared detail screen, so one screen serves many instances |
| Return to origin | After a popup or detail visit, the operator returns to where they started |

### Screen Templates and Reusable Content

When many equipment instances share the same layout, use a single template screen and pass a parameter (the equipment identifier) so that one screen serves all instances.

**Benefits**

- Fewer screens to build, test, and maintain
- Consistent layout and behavior
- Changes made once apply everywhere

**Limitations**

- Equipment with genuinely different behavior may need its own screen.
- Parameterized (indirect) tag binding is platform-dependent, so verify support and test performance.

**Example** (generic pseudocode for opening a parameterized detail screen; syntax varies by platform):

```python
# Pseudocode: executed when an equipment symbol is clicked
def on_equipment_click(equipment_id):
    set_tag("Nav_SelectedEquipment", equipment_id)   # internal tag
    open_screen("EquipmentDetail")                   # shared template screen
```

### Navigation State and Internal Tags

Navigation logic often relies on internal (HMI-only) tags:

| Internal tag | Purpose |
| --- | --- |
| `Nav_CurrentScreen` | Name or ID of the screen being displayed |
| `Nav_PreviousScreen` | Used by a Back button |
| `Nav_SelectedEquipment` | Equipment passed to a shared detail screen |
| `Nav_Level` | Current hierarchy level for menu highlighting |
| `Nav_History[]` | Stack of visited screens for multi-step Back |

**Example** (a simple screen history stack; language-neutral logic shown in Python for clarity):

```python
history = []

def navigate_to(screen, current):
    if current is not None:
        history.append(current)
    return screen

def go_back(current):
    return history.pop() if history else current

current = navigate_to("Overview", None)
current = navigate_to("Area_Mixing", current)
current = navigate_to("Mixer01_Detail", current)
current = go_back(current)
print(current)
```

**Output**

```text
Area_Mixing
```

### Alarm Integration in Navigation

Alarm access is a navigation requirement, not just an alarm feature.

- Keep an alarm banner or indicator on every screen, showing at least the count and highest active priority.
- Selecting an alarm should lead to the relevant equipment screen in a single action where practical.
- Avoid navigation that hides critical alarms, such as full-screen popups that block the process view without a way to dismiss them.
- Mark overview symbols and navigation buttons with a summary alarm state so an alarm in a lower level is visible from above. This is sometimes called alarm roll-up or alarm propagation.

### Security and Role-Based Navigation

| Practice | Description |
| --- | --- |
| Hide or disable restricted navigation | Configuration and maintenance screens are visible or selectable only to authorized roles |
| Separate operate and configure functions | Setup screens live in their own branch with login required |
| Timeout and re-authentication | Return to a safe default screen and log out inactive users |
| Audit navigation to sensitive screens | Log access to recipe, parameter, and user-management screens where required |

Disabling a button on the screen is a usability measure. Enforce actual write protection at the tag level as well, so a permission cannot be bypassed by an alternate route.

### Ergonomics and Visual Consistency

#### Target Size and Reachability

Touch targets must be large enough for reliable selection, including with gloves where relevant. Recommended minimum sizes vary by standard, device, and use, so confirm with the applicable guidelines. [Inference: many industrial designs use targets in the range of roughly 9 to 15 mm, with larger targets for gloved operation.]

Fitts's law models pointing time $T$ to a target at distance $D$ with width $W$:

$$T = a + b \log_2\left(1 + \frac{D}{W}\right)$$

where $a$ and $b$ are empirically determined constants for the input device. The relationship explains why larger and closer targets are faster to select, which favors placing high-use navigation controls in fixed, generously sized, easily reached positions.

#### Consistency Rules

| Element | Rule |
| --- | --- |
| Position | Navigation controls stay in the same place on every screen |
| Labeling | Use the same names as the plant documentation and the operators' vocabulary |
| Color | Reserve alarm colors for alarm states and do not use them for navigation buttons |
| State indication | Show the current screen distinctly in the navigation bar |
| Feedback | Provide a visible response to every press |
| Screen titles | Every screen shows a title matching its navigation label |

### Panel-Mount vs. Industrial PC Considerations

| Factor | Panel-mount (embedded) | Industrial PC |
| --- | --- | --- |
| Screen loading | Limited memory and processing may slow complex screens | More headroom, but heavy graphics and many bindings still add load |
| Popups and windows | May be limited in number or stacking | Typically more flexible |
| Physical keys | Function keys common and can be mapped to screens | Depends on the hardware and keyboard use |
| Multiple monitors | Rare | Common, so plan screen placement per monitor |
| Resolution | Small or fixed resolutions | Larger, variable resolutions, so use scalable layouts |
| Web clients | Depends on model | Widely supported, so design for varying window sizes |

On multi-monitor stations, common practice is to dedicate a fixed monitor to overview and alarms while other monitors show detail and trends. Follow site operating practice.

### Performance and Screen Loading

- Screen call-up time affects operator confidence. A commonly cited target is that ordinary navigation feels immediate, and this is sensitive to hardware and content. [Unverified: specific millisecond thresholds vary by source and platform.]
- Reduce the number of objects, animations, and tag bindings per screen.
- Where the platform allows, cache or pre-load frequently used screens and templates.
- Limit tags polled by hidden or inactive screens if the runtime supports on-demand polling.
- Test call-up time on the actual target hardware, because engineering-PC simulation can hide delays.

### Documentation and Naming

Maintain a navigation map (a diagram or table of all screens and their links) as project documentation.

| Screen ID | Name | Level | Parent | Links to |
| --- | --- | --- | --- | --- |
| S100 | Plant Overview | 1 | none | S200, S300, S900, S910 |
| S200 | Mixing Area | 2 | S100 | S210, S220, S300, S900 |
| S210 | Mixer 1 Detail | 3 | S200 | S211, S200 |
| S211 | Mixer 1 Diagnostics | 4 | S210 | S210 |
| S900 | Alarm Summary | 2 | S100 | S100 |

Use a screen-ID scheme that encodes level or area (for example, the first digit for the level), so an ID reveals a screen's position in the hierarchy. Match screen names to the labels shown to the operator.

### Validating the Navigation Structure

A navigation map can be checked programmatically for unreachable screens, dead ends, and excessive depth.

**Example** (breadth-first search to compute the selection depth of each screen from the overview):

```python
from collections import deque

graph = {
    "Overview": ["Area_Mixing", "Area_Packaging", "Alarms", "Trends"],
    "Area_Mixing": ["Overview", "Mixer01_Detail", "Mixer02_Detail", "Alarms"],
    "Area_Packaging": ["Overview", "Filler_Detail", "Alarms"],
    "Mixer01_Detail": ["Area_Mixing", "Mixer01_Diag"],
    "Mixer02_Detail": ["Area_Mixing"],
    "Filler_Detail": ["Area_Packaging"],
    "Mixer01_Diag": ["Mixer01_Detail"],
    "Alarms": ["Overview"],
    "Trends": ["Overview"],
    "Orphan_Test": [],
}

def depths_from(root, g):
    depth = {root: 0}
    queue = deque([root])
    while queue:
        node = queue.popleft()
        for nxt in g.get(node, []):
            if nxt not in depth:
                depth[nxt] = depth[node] + 1
                queue.append(nxt)
    return depth

depth = depths_from("Overview", graph)

by_level = {}
for screen, d in depth.items():
    by_level.setdefault(d, []).append(screen)

for d in sorted(by_level):
    print(f"depth {d}: {', '.join(sorted(by_level[d]))}")

unreachable = sorted(set(graph) - set(depth))
dead_ends = sorted(s for s, links in graph.items() if not links)
print("Unreachable:", ", ".join(unreachable) or "none")
print("Dead ends:", ", ".join(dead_ends) or "none")
print("Max depth:", max(depth.values()))
```

**Output**

```text
depth 0: Overview
depth 1: Alarms, Area_Mixing, Area_Packaging, Trends
depth 2: Filler_Detail, Mixer01_Detail, Mixer02_Detail
depth 3: Mixer01_Diag
Unreachable: Orphan_Test
Dead ends: Orphan_Test
Max depth: 3
```

The check flags `Orphan_Test` as unreachable and as a dead end, and reports a maximum depth of 3. The same approach can verify that every screen has a route back to the overview and that each critical screen is within the chosen depth limit.

### Design Workflow

```mermaid
flowchart TD
    A[Collect P&IDs, control narrative, alarm philosophy] --> B[Interview operators and map tasks]
    B --> C[Define hierarchy levels and screen inventory]
    C --> D[Choose navigation model and persistent frame]
    D --> E[Create templates, faceplates, and navigation tags]
    E --> F[Build navigation map and screen ID scheme]
    F --> G[Implement screens and links]
    G --> H[Validate: reachability, depth, dead ends]
    H --> I[Usability test with operators on target hardware]
    I --> J{Issues found?}
    J -- Yes --> C
    J -- No --> K[Document, back up, and release]
```

### Testing and Review

| Test | Method |
| --- | --- |
| Reachability | Confirm every screen can be reached and left through a documented route |
| Depth | Measure selections to reach each critical screen from the overview |
| Task walkthrough | Have operators perform realistic tasks (startup, alarm response, changeover) and record errors and time |
| Alarm access | Verify the alarm indicator and its links from every screen |
| Consistency audit | Check position, labels, and behavior of navigation controls across all screens |
| Role testing | Log in as each role and confirm visible and permitted navigation |
| Failure behavior | Check what the screens show during communication loss and after restart |
| Hardware test | Verify call-up times, touch accuracy, and function-key mapping on the target device |

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Hierarchy mirrors PLC program structure | Operators cannot find process information | Design from the process and tasks |
| Inconsistent button positions | Slower operation and more errors | Use a fixed template |
| Too many levels | Slow access in emergencies | Flatten or add direct links for critical screens |
| Too many choices per screen | Cluttered, hard to scan | Add an intermediate level or group controls |
| Stacked or hidden popups | Operator loses context | Limit popups and provide clear close controls |
| No route back to overview | Operators become lost | Provide Home and breadcrumb on all screens |
| Alarm banner missing on some screens | Alarms overlooked | Include the banner in the common template |
| Navigation depends only on scripts hidden from documentation | Hard to maintain | Document the map and keep navigation logic centralized |
| Color used for both alarm and navigation | Ambiguous meaning | Reserve alarm colors for alarms |

**Conclusion**

Effective screen navigation and hierarchy design starts from the process and the operator's tasks. A layered hierarchy (overview, area, equipment detail, diagnostics) gives structure, and a hybrid navigation model with a persistent frame, consistent controls, and always-available alarm access makes that structure usable. Templates, faceplates, and internal navigation tags reduce build effort and keep behavior consistent. A documented navigation map, programmatic validation, and testing with operators on the target hardware keep the structure reliable as the project grows.

**Related Topics**

- HMI screen layout and ISA-101 display principles
- Alarm management and alarm banner design (ISA-18.2, IEC 62682)
- Faceplate and object library design
- Color, contrast, and symbol standards for HMIs
- High-performance HMI design concepts
- HMI user security and role-based access
- Tag database structure and structured tags for parameterized screens
- Usability testing and operator training for HMIs
- Responsive and web-based HMI layouts