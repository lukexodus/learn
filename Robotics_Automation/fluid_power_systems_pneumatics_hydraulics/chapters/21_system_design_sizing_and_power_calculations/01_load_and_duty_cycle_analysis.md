## Load and Duty Cycle Analysis


### Overview

Load and duty cycle analysis is the foundational sizing step that precedes selecting pumps, motors, valves, and reservoirs for a fluid power system. Rather than sizing components to a single peak-demand snapshot, thorough analysis characterizes how force, speed, and flow demands vary over a complete operating cycle and how frequently that cycle repeats — directly informing component power ratings, thermal management requirements, and duty ratings. Undersizing based on incomplete duty cycle understanding is a common root cause of premature component wear, overheating, and unexpected downtime.

### Why Duty Cycle Matters Beyond Peak Load

A system sized purely for peak instantaneous load, without regard to how long that peak persists or how often it recurs, risks either significant oversizing (unnecessary cost) or, if peak-only sizing underestimates thermal/fatigue effects of sustained or frequent operation, undersizing relative to actual cumulative demand. Two systems with identical peak force/pressure requirements can have vastly different appropriate component sizing if one operates at that peak continuously and the other only briefly and infrequently.

### Load Analysis Fundamentals

**Force and Torque Requirements**

For linear actuators (cylinders), the required force must be determined across the full range of motion and operating conditions, accounting for:

- Static load (weight, held force requirements)
- Dynamic load (acceleration/deceleration forces, per $F = ma$)
- Friction losses in the mechanical system being actuated
- Any variable external process force (e.g., a pressing or clamping operation where force builds through the stroke)

For rotary actuators (hydraulic motors), analogous torque requirements must be determined across the speed range and load conditions:

$$T = F \times r$$

where $T$ is torque, $F$ is the tangential force, and $r$ is the radius at which that force acts (for a rotating load).

**Speed/Velocity Requirements**

Required actuator speed (linear velocity for cylinders, RPM for motors) at each phase of the operating cycle determines required flow rate, since:

$$Q = A \times v$$

for a cylinder (flow equals piston area times velocity), or:

$$Q = D \times N$$

for a motor (flow equals displacement per revolution times speed, in consistent units).

**Combining Force and Speed into Power Requirements**

Hydraulic power requirement at any point in the cycle:

$$P_{hydraulic} = \text{Pressure} \times \text{Flow}$$

Since both pressure (driven by force/torque requirements) and flow (driven by speed requirements) can vary independently throughout a cycle, power demand is generally not constant across a duty cycle — a key input the duty cycle analysis must capture rather than assuming based on any single "typical" operating point.

### Constructing a Duty Cycle Profile

**Time-Based Load Profile**

A duty cycle analysis typically produces a plot or table of required pressure, flow, and power against time across one complete machine cycle (e.g., a full press stroke and return, a complete lift-and-lower sequence, one complete indexing motion). This profile should capture:

- **Rapid traverse phases**: typically lower pressure, higher flow/speed requirements (moving with minimal resistance)
- **Working/load phases**: typically higher pressure, lower flow/speed requirements (overcoming significant resistance at controlled speed)
- **Dwell phases**: near-zero flow but potentially sustained pressure (e.g., holding a clamp), which still contributes to thermal loading even without flow-related heat generation, due to any relief valve dumping or leakage-related heat at holding pressure
- **Return/retract phases**: often lower force requirement than the working stroke, though this depends on the specific mechanism

```mermaid
flowchart TD
    A[Define complete operating cycle steps] --> B[Determine force/torque requirement per step]
    B --> C[Determine speed/flow requirement per step]
    C --> D[Calculate pressure and power requirement per step]
    D --> E[Assemble time-based profile: pressure, flow, power vs. time]
    E --> F[Identify peak instantaneous requirements]
    E --> G[Calculate cycle time and duty cycle percentage]
    F --> H[Size components for peak capability with appropriate margin]
    G --> I[Calculate average/RMS power for thermal and duty rating sizing]
    H --> J[Cross-check: does peak-sized component also satisfy thermal/duty requirement?]
    I --> J
```

### Duty Cycle Percentage and Classification

**Duty Cycle Definition**

Duty cycle is commonly expressed as the percentage of a repeating time period during which a system or component is actively operating (or operating at a specified load level) versus idle or unloaded:

\text{Duty Cycle} = \frac{t_{on}}{t_{on} + t_{off}} \times 100\%$}

**Common Duty Classifications**

| Classification | General Description |
| --- | --- |
| Continuous duty | Operating essentially without rest at rated load; thermal steady-state is reached and sustained |
| Intermittent duty | Defined on-periods followed by defined rest/cooling periods, with rest sufficient to prevent thermal accumulation across cycles |
| Short-time duty | Operates for a limited period from a cold/ambient start, then rests long enough to fully cool before the next operating period, without reaching thermal steady-state during the "on" period |
| Periodic/variable duty | A repeating pattern of varying load levels, requiring the more detailed time-weighted analysis described below rather than a single duty percentage figure |

[Inference — these duty classification categories reflect widely used general terminology in motor/pump/actuator rating literature (echoing classifications used broadly in electrical motor rating standards); the exact formal definitions and any associated numeric thresholds can vary by the specific standard or manufacturer rating system referenced, so a specific component's duty rating should be interpreted per its own manufacturer's documentation.]

### RMS (Root Mean Square) Load Calculation

For a duty cycle with multiple distinct load levels over different time durations (rather than a simple on/off duty cycle), an RMS-equivalent load calculation is commonly used to determine an effective continuous-equivalent load for thermal sizing purposes, since thermal heating in many components relates more closely to a squared-load relationship than a simple average:

$$L_{RMS} = \sqrt{\frac{L_1^2 t_1 + L_2^2 t_2 + \ldots + L_n^2 t_n}{t_1 + t_2 + \ldots + t_n}}$$

where $L_1, L_2, \ldots, L_n$ are the load levels (force, torque, or power) during each segment of the cycle, and $t_1, t_2, \ldots, t_n$ are the corresponding durations. This RMS-equivalent load, rather than a simple time-weighted average, is often the more appropriate figure to compare against a component's continuous rating for thermal sizing purposes. [Inference — RMS-equivalent loading is a widely used general method for duty cycle sizing across motor and actuator selection practice broadly, drawing on the general principle that resistive/frictional heating scales with the square of load in many systems; the specific applicability and any correction factors for a given hydraulic component type should be confirmed against the relevant manufacturer's sizing methodology rather than assumed universally identical to electrical motor RMS sizing conventions.]

### Example: Simplified Two-Phase Cycle RMS Calculation

Consider a hydraulic power unit's pump supplying a cycle with two phases: a high-power phase of $P_1 = 15\text{ kW}$ lasting $t_1 = 8\text{ s}$, and a low-power (return) phase of $P_2 = 4\text{ kW}$ lasting $t_2 = 12\text{ s}$, repeating continuously with no additional idle time:

$$P_{RMS} = \sqrt{\frac{(15)^2(8) + (4)^2(12)}{8+12}} = \sqrt{\frac{1800 + 192}{20}} = \sqrt{99.6} \approx 9.98\text{ kW}$$

This RMS-equivalent continuous power figure (roughly 10 kW) would then be compared against the thermal/continuous rating of the prime mover and pump, rather than sizing based solely on either the 15 kW peak or a simple linear time-weighted average of $(15 \times 8 + 4 \times 12)/20 = 8.4\text{ kW}$, since the higher RMS figure better reflects the disproportionate thermal contribution of the higher-power phase.

### Peak vs. RMS Sizing Cross-Check

Both peak and RMS/thermal-equivalent figures must be checked against different aspects of component capability:

- **Peak requirement** must not exceed the component's instantaneous/momentary rated capability (e.g., a motor's momentary torque rating, a pump's maximum pressure rating)
- **RMS/thermal-equivalent requirement** must not exceed the component's continuous rated capability, since even if peak load is within instantaneous limits, sustained cyclical operation at a high RMS-equivalent load can still cause thermal overload if the continuous rating is exceeded

A component can pass a peak-load check while failing a thermal/RMS check if the duty cycle involves frequent or prolonged high-load phases relative to rest/low-load phases — this is a common oversight in incomplete sizing analysis. [Inference — this dual-check principle (peak instantaneous capability vs. continuous thermal capability) is a standard and widely emphasized concept in power transmission component sizing broadly, including electric motors, hydraulic pumps, and motors.]

### Duty Cycle Profile Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 300">
<text x="330" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Power Demand Profile Across a Machine Cycle (svg_diagram)</text>

<line x1="70" y1="250" x2="600" y2="250" stroke="#333" stroke-width="2" />
<line x1="70" y1="250" x2="70" y2="60" stroke="#333" stroke-width="2" />
<text x="335" y="275" text-anchor="middle" font-size="11" fill="#333">Time within cycle</text>
<text x="35" y="155" text-anchor="middle" font-size="11" fill="#333" transform="rotate(-90 35 155)">Power</text>

<path d="M 70 220 L 130 220 L 160 90 L 300 90 L 330 200 L 330 200 L 450 200 L 480 230 L 560 230" stroke="#c0392b" stroke-width="3" fill="none" />


<text x="100" y="235" text-anchor="middle" font-size="9" fill="#333">Traverse</text>

<text x="230" y="80" text-anchor="middle" font-size="9" fill="#333">Work phase (peak)</text>

<text x="390" y="190" text-anchor="middle" font-size="9" fill="#333">Dwell/hold</text>

<text x="520" y="245" text-anchor="middle" font-size="9" fill="#333">Return</text>


<line x1="70" y1="165" x2="600" y2="165" stroke="#2e6ea6" stroke-width="2" stroke-dasharray="6,4" />
<text x="580" y="158" text-anchor="middle" font-size="10" fill="#2e6ea6">RMS-equivalent</text>
</svg>

### Practical Data Collection for Duty Cycle Analysis

- **Existing machine data logging**: for retrofit or upgrade projects, logging actual pressure/flow/cycle timing data from the existing (or a comparable) machine provides the most reliable real-world duty cycle input, generally preferable to purely theoretical calculation alone
- **Process/mechanical engineering input**: for new machine designs, required force/speed profiles typically come from the mechanical/process engineering definition of the machine's function (e.g., a press's required tonnage curve through the stroke, provided by the tooling/process engineer)
- **Worst-case and typical-case scenarios**: duty cycle analysis should consider both a realistic "typical" operating scenario and a worst-case scenario (maximum expected load, minimum expected cycle time/rest period) to ensure component sizing has appropriate margin across the range of conditions the machine may actually experience in service

### Key Points

- Duty cycle analysis characterizes how force, speed, flow, and power demand vary across a complete operating cycle, rather than relying on a single peak-demand snapshot for sizing.
- Both peak instantaneous capability and continuous/RMS-equivalent thermal capability must be checked against component ratings — passing one check does not guarantee passing the other.
- RMS-equivalent loading, rather than simple time-weighted averaging, better reflects the disproportionate thermal contribution of higher-load phases in a cycle.
- Real-world data logging (for retrofits) or detailed process engineering input (for new designs) provides more reliable duty cycle data than theoretical estimation alone.
- Worst-case and typical-case scenarios should both be considered to ensure adequate sizing margin across realistic operating variability.

**Related Topics**

- Pump and motor sizing and selection based on duty cycle results
- Heat exchangers and thermal management (duty cycle heat load feeds directly into cooler sizing)
- Reservoir design and sizing (heat balance calculations depend on duty cycle-derived heat generation)
- Prime mover (electric motor or engine) sizing and thermal/duty rating classifications
- System pressure and flow requirement determination for component selection