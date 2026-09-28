## Industrial Dashboards and Visualization


### Overview

Industrial dashboards translate contextualized process and business data into visual formats suited to rapid human interpretation, spanning three distinct usage tiers: real-time operational monitoring on the plant floor, tactical/supervisory dashboards for shift and plant management, and strategic/executive dashboards for cross-site performance reporting. Each tier has different latency requirements, visual density tolerances, and design conventions.

### Dashboard Tiers

| Tier | Audience | Refresh Rate | Typical Content |
| --- | --- | --- | --- |
| Operational | Operators, control room | Sub-second to seconds | Live tag values, alarms, trend lines, HMI mimics |
| Tactical/Supervisory | Shift supervisors, plant managers | Minutes | OEE, downtime Pareto, shift comparisons |
| Strategic/Executive | Plant/enterprise management | Hours to daily | Cross-site KPIs, cost trends, sustainability metrics |

```mermaid
flowchart TD
    A[Time-Series DB / Historian] --> B[Operational Dashboard
Sub-second refresh]
    A --> C[Data Warehouse/Gold Layer]
    C --> D[Tactical Dashboard
Minute-level refresh]
    C --> E[Executive Dashboard
Daily/Hourly refresh]
```

### HMI and SCADA-Level Visualization

**Key Points**

- Human-Machine Interfaces (HMIs) render process mimics: schematic diagrams of physical equipment (tanks, pumps, conveyors) overlaid with live tag values
- Color coding follows established conventions (e.g., ISA-101) — commonly grayscale/neutral backgrounds for normal states, with color reserved for abnormal conditions, to reduce alarm fatigue and cognitive load caused by unnecessary color saturation
- Alarm indicators are prioritized by severity (critical, high, low, informational) with distinct visual treatment for each tier
- Situational awareness design principles emphasize showing process state and trend direction, not just instantaneous values, since a single number without context provides limited diagnostic value to an operator

**Example**

A simplified process mimic element structure (conceptual, not rendered):



```
Tank_101:
  fill_level: 78% (normal band: 20-90%)
  color_state: neutral (in-band)
  temperature: 82°C (alarm threshold: 90°C)
  color_state: neutral, trending toward high (yellow trend arrow)
```

### Operational (Real-Time) Dashboards

**Key Points**

- Prioritize low latency over historical depth; typically display the last few minutes to hours of data
- Common visual elements: live gauges, sparkline trends, digital readouts, alarm banners
- Often built on the same time-series database used for the process historian, querying the most recent window directly
- Must remain legible under time pressure — high information density is generally avoided in favor of a small number of critical metrics per screen

```mermaid
flowchart LR
    A[Live Tag Stream] --> B[Dashboard Backend
WebSocket/Polling]
    B --> C[Gauge Widget]
    B --> D[Sparkline Trend]
    B --> E[Alarm Banner]
```

### Tactical and Executive Dashboards

**Key Points**

- Built primarily from the data warehouse or Gold layer of the data lake, using pre-aggregated KPIs rather than raw tag streams
- Common metrics: OEE, downtime Pareto charts, scrap/yield rates, energy consumption per unit produced, safety incident counts
- Visualization emphasizes comparison (line-over-line, shift-over-shift, site-over-site) and trend over time rather than instantaneous state
- Typically built with BI tools (Power BI, Tableau, Grafana, Looker) connected to the warehouse via scheduled or near-real-time refresh

**Example**

$$OEE = \text{Availability} \times \text{Performance} \times \text{Quality}$$

A tactical dashboard would typically present this decomposed into its three factors as a stacked or waterfall visualization, allowing a supervisor to identify which factor is the primary driver of an OEE shortfall, rather than presenting the single composite number alone.

### Choosing Visual Encodings

| Data Characteristic | Recommended Visual | Rationale |
| --- | --- | --- |
| Trend over time | Line chart / sparkline | Preserves temporal ordering and rate-of-change perception |
| Categorical comparison (downtime causes) | Pareto / bar chart | Ranks contributors by magnitude |
| Proportion of a whole | Stacked bar (avoid pie for >3-4 categories) | Pie charts degrade in readability with more categories or close values |
| Current value vs. threshold | Gauge / bullet chart | Communicates state relative to a target band at a glance |
| Two correlated variables | Scatter plot | Reveals relationship/correlation visually |
| Process flow with live values | Mimic diagram / schematic overlay | Maps values to physical spatial context |
| Multivariate asset health | Heatmap / radar chart | Surfaces patterns across many dimensions simultaneously |

### Alarm Management and Visual Alerting

**Key Points**

- ISA 18.2 provides the standard alarm management lifecycle and philosophy for industrial systems, addressing alarm rationalization, prioritization, and suppression of nuisance alarms
- Poorly designed alarm systems suffer from alarm flooding, where a single root-cause event triggers cascading secondary alarms that obscure the actual cause
- Visual alarm design typically separates alarms by priority tier (e.g., critical/high/medium/low) with distinct color, shape, and audible cues, and supports operator acknowledgment workflows
- Alarm rationalization (removing redundant or low-value alarms) is generally treated as a prerequisite to effective dashboard alarm visualization, since visualization design cannot compensate for an over-alarmed underlying configuration

### Dashboard Architecture Pattern

```mermaid
flowchart TD
    A[Time-Series DB] --> D[Dashboard/BI Layer]
    B[Data Warehouse] --> D
    C[Digital Twin State Service] --> D
    D --> E[Operator HMI View]
    D --> F[Supervisor Tactical View]
    D --> G[Executive Strategic View]
    D --> H[Mobile/Remote View]
```

**Example**

Grafana dashboard panel query against a time-series backend:

```sql
SELECT
  time_bucket('1m', ts) AS time,
  AVG(value) AS avg_vibration
FROM sensor_data
WHERE asset_id = 'motor7' AND ts > now() - interval '1 hour'
GROUP BY time
ORDER BY time;
```

### Digital Twin Visualization Integration

Digital twin platforms often extend dashboard visualization beyond 2D charts into 3D spatial representations, overlaying live sensor data onto a 3D model of the physical asset or facility. This allows an operator to visually correlate an anomaly with its physical location (e.g., a highlighted-red bearing within a 3D motor model) rather than interpreting an abstract tag name, which can reduce the cognitive translation step between data and physical reality. [Inference: the incremental diagnostic benefit of 3D visualization over well-designed 2D mimics is context-dependent and varies with asset complexity and operator familiarity.]

### Mobile and Remote Visualization

**Key Points**

- Increasingly, tactical and alarm-notification dashboards extend to mobile devices for on-call maintenance and management personnel
- Design constraints differ from control-room displays: smaller screens require progressive disclosure (summary view with drill-down) rather than dense simultaneous displays
- Push notifications for critical alarms are commonly integrated with dashboard platforms to reduce response latency for off-shift personnel

### Common Pitfalls

- Overloading operational dashboards with excessive color, causing critical alarms to lose visual salience against a noisy background (violates ISA-101 principles)
- Using pie charts for categorical comparisons with many or closely-valued categories, where a bar/Pareto chart would communicate ranking more clearly
- Building tactical/executive dashboards directly against raw historian data instead of pre-aggregated warehouse tables, causing slow load times and inconsistent metric definitions across reports
- Deploying dashboards without addressing underlying alarm rationalization, resulting in visually well-designed displays that still suffer from alarm flooding
- Refreshing executive-tier dashboards at operational-tier frequency, adding infrastructure cost without a corresponding decision-making benefit at that audience level

**Related Topics**

- ISA-101 human-machine interface design standards
- ISA 18.2 alarm management lifecycle and rationalization
- OEE decomposition and Pareto analysis for downtime
- 3D visualization and spatial data integration in digital twins
- BI tool architecture (Power BI, Tableau, Grafana) for industrial KPIs
- Situational awareness and cognitive load in control room design