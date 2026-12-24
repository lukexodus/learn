## Dashboards and Visualization with Grafana and Power BI


### Overview

**Key Points**

- A **dashboard** is a purpose-built, glanceable visual interface for monitoring, diagnosing, and deciding. In Cyber-Physical Systems (CPS) and Industry 4.0, dashboards sit on top of the data pipeline and make machine, process, and business state interpretable to humans. They are observation tools, not control tools.
- **Grafana** is an open-source visualization and alerting platform that queries data where it lives, at view time. It is strongest for time-series, operational views and engineer-facing diagnosis.
- **Power BI** is Microsoft's business intelligence platform. It combines a governed **semantic model** (tables, relationships, DAX measures) with reports and apps. It is strongest for governed KPIs, cross-domain joins (ERP, MES, quality, maintenance), and management audiences.
- The two tools are complementary. A common pattern uses Grafana for live operations and Power BI for shift, daily, and monthly analytics, both fed from the same contextualized data.
- A dashboard is only as trustworthy as the data underneath it. Asset identifiers, units, quality flags, and a consistent time base (context) must be solved before visualization.

| Term | Definition |
| --- | --- |
| Dashboard | Single-screen or few-screen composition of panels or visuals answering a defined set of questions for an audience |
| Panel (Grafana) / Visual (Power BI) | One chart, table, or indicator bound to a query or measure |
| Data source (Grafana) | Plugin-backed connection to a store such as PostgreSQL, Prometheus, or InfluxDB |
| Semantic model (Power BI) | Tabular model of tables, relationships, measures, and security rules (formerly called a dataset) |
| Variable (Grafana) / Slicer (Power BI) | User-selectable filter that parameterizes queries or measures |
| Alert rule | Condition evaluated on a schedule that triggers notifications |
| Provisioning | Declarative, file- or API-based creation of data sources and dashboards (dashboards as code) |
| Unified Namespace (UNS) | Architecture pattern in which a single hierarchical topic namespace, typically on an MQTT broker, serves as the shared real-time source of truth for plant state |

### Purpose and Audience of Industrial Dashboards

| Tier | Audience | Typical Questions | Typical Refresh | Typical Tool Fit |
| --- | --- | --- | --- | --- |
| Real-time operational | Operators, line leads | Is the line running? Which alarm is active? | 1 to 10 s | HMI/SCADA primary, Grafana for read-only extensions |
| Diagnostic | Process, maintenance, controls engineers | Why did temperature drift? What changed before the stop? | Seconds to minutes, ad hoc | Grafana (dashboards and Explore) |
| Tactical | Supervisors, quality, planners | Shift OEE, scrap by cause, schedule adherence | Minutes to hourly | Grafana or Power BI |
| Strategic | Plant managers, executives | OEE trend, cost per unit, on-time delivery | Daily to monthly | Power BI |

**Dashboards versus HMI/SCADA.** HMI/SCADA systems provide deterministic acknowledgement workflows, control writes, and (in combination with safety systems) safety functions. Dashboards are read-only, broad-audience views that aggregate across machines and domains. Dashboards must not become an unmanaged write path into the control network. Under the IEC 62443 series, the dashboard tier belongs in a separate zone, reached through controlled conduits, with data flowing outward from the control zone.

### Visualization Principles for Industrial Data

1. **Decision first.** Each dashboard states its audience and decisions. Each panel answers one question.
2. **Inverted pyramid.** Put summary indicators (stat, state) at the top-left, trends in the middle, and detail tables at the bottom. Link to drill-down dashboards instead of crowding one screen.
3. **Shared time axis.** Use one time range per dashboard and enable shared crosshair and tooltip so correlated signals can be compared at one instant.
4. **Show context on the chart.** Display units, setpoints, limits, thresholds, and annotations for batch, recipe, maintenance, and state changes.
5. **Color encodes exceptions.** Use neutral or gray tones for normal operation and reserve saturated amber and red for abnormal states. This follows the high-performance HMI guidance of ISA-101.
6. **Avoid decoration.** Avoid 3D, avoid pie charts beyond three categories, start bar charts at zero, and label dual axes explicitly or avoid them. Do not smooth signals in a way that hides faults.
7. **Missing data is data.** Visually distinguish a gap (no samples), stale data (old last sample), bad-quality data, and a true zero.
8. **Time zones.** Store UTC. Display in an explicit, labeled zone. Test daylight-saving transitions for shift-based KPIs.
9. **Accessibility.** Do not rely on red versus green alone. Aim for text contrast of at least 4.5:1 (WCAG 2.x AA) and use large type for displays read from a distance.
10. **Performance is a feature.** A dashboard that takes 20 seconds to load is not used. Pre-aggregate and limit panel count.

**Chart selection**

| Question | Preferred Visual | Notes |
| --- | --- | --- |
| How does a signal evolve? | Time series line | Show min/max envelope when downsampling |
| What state was a machine in over time? | State timeline | Map numeric states to names and colors |
| What is the current value against limits? | Stat or gauge with thresholds | Prefer stat; gauges consume space |
| Which categories contribute most? | Sorted bar, Pareto | Pareto combines bars with cumulative percentage |
| Is a process in statistical control? | Control chart (individual values with limit lines) | Baseline period matters |
| How is a value distributed? | Histogram | Useful for cycle times and dimensions |
| Where and when do events cluster? | Heatmap | Hour of day versus day of week |
| How do two variables relate? | Scatter or XY chart | Color by batch or state |
| Where is it on the plant floor? | Schematic (Grafana canvas), map | Bind elements to live values |
| Exact values and identifiers | Table | Last resort for scanning; keep rows few |

### Core KPIs and Their Formulas

| KPI | Formula | Notes |
| --- | --- | --- |
| Availability | $A = \dfrac{T_{run}}{T_{planned}}$ | State classification (productive, standby, downtime) is a plant policy |
| Performance | $P = \dfrac{N_{total}\, t_{ideal}}{T_{run}}$ | $t_{ideal}$ is ideal cycle time per unit |
| Quality | $Q = \dfrac{N_{good}}{N_{total}}$ | Counts must come from the same time window |
| OEE | $OEE = A \cdot P \cdot Q = \dfrac{N_{good}\, t_{ideal}}{T_{planned}}$ | Same definition must be reused by every dashboard |
| MTBF | $MTBF = \dfrac{T_{op}}{N_f}$ | $N_f$ is the number of failures |
| MTTR | $MTTR = \dfrac{T_{repair}}{N_f}$ | Include only repair time under a consistent definition |
| Inherent availability | $A_i = \dfrac{MTBF}{MTBF + MTTR}$ |  |
| First pass yield | $FPY = \dfrac{N_{pass\,first\,time}}{N_{started}}$ |  |
| Scrap rate | $\dfrac{N_{scrap}}{N_{total}}$ |  |
| Energy per unit | $\dfrac{E_{kWh}}{N_{good}}$ |  |

**Supporting statistics**

Exponential moving average for smoothing (smaller $\alpha$ smooths more):

$$y_t = \alpha x_t + (1-\alpha)\, y_{t-1}, \quad 0 < \alpha \le 1$$

Shewhart-style control limits from a baseline mean $\bar{x}$ and standard deviation $\sigma$:

$$UCL = \bar{x} + 3\sigma, \qquad LCL = \bar{x} - 3\sigma$$

For an individuals chart, $\sigma$ is commonly estimated from the average moving range $\overline{MR}$ of consecutive points (the constant 1.128 is $d_2$ for subgroup size 2):

$$\hat{\sigma} = \frac{\overline{MR}}{1.128}$$

Pareto cumulative share for categories sorted by descending contribution $d_i$:

$$C_k = \frac{\sum_{i=1}^{k} d_i}{\sum_{i=1}^{n} d_i}$$

**Averaging pre-aggregated data.** Combining per-minute averages $\bar{x}_i$ with sample counts $n_i$ must use a weighted mean. A plain average of averages is wrong when counts differ (for example after outages):

$$\bar{x} = \frac{\sum_i n_i\, \bar{x}_i}{\sum_i n_i}$$

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 450" width="820" height="450" font-family="sans-serif" font-size="12">
<title>Dashboard Data Paths (svg_diagram)</title>
<text x="410" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Dashboard Data Paths (svg_diagram)</text>
<rect x="330" y="34" width="480" height="108" rx="6" fill="none" stroke="#3b82c4" stroke-dasharray="5 4" />
<rect x="330" y="236" width="480" height="140" rx="6" fill="none" stroke="#e08a1e" stroke-dasharray="5 4" />
<rect x="20" y="58" width="130" height="140" rx="5" fill="#808080" fill-opacity="0.15" stroke="#808080" />
<text x="85" y="82" text-anchor="middle" font-weight="bold" fill="currentColor">Sources</text>
<text x="85" y="108" text-anchor="middle" fill="currentColor">PLC · sensors</text>
<text x="85" y="126" text-anchor="middle" fill="currentColor">CNC · robots</text>
<text x="85" y="144" text-anchor="middle" fill="currentColor">SCADA</text>
<rect x="180" y="58" width="130" height="140" rx="5" fill="#808080" fill-opacity="0.15" stroke="#808080" />
<text x="245" y="82" text-anchor="middle" font-weight="bold" fill="currentColor">Edge and transport</text>
<text x="245" y="108" text-anchor="middle" fill="currentColor">OPC UA</text>
<text x="245" y="126" text-anchor="middle" fill="currentColor">MQTT / UNS</text>
<text x="245" y="144" text-anchor="middle" fill="currentColor">Modbus · Kafka</text>
<rect x="340" y="58" width="130" height="70" rx="5" fill="#3b82c4" fill-opacity="0.2" stroke="#3b82c4" />
<text x="405" y="80" text-anchor="middle" font-weight="bold" fill="currentColor">Stream ingest</text>
<text x="405" y="98" text-anchor="middle" fill="currentColor">Telegraf or</text>
<text x="405" y="114" text-anchor="middle" fill="currentColor">custom connector</text>
<rect x="500" y="58" width="140" height="70" rx="5" fill="#8a5cc4" fill-opacity="0.2" stroke="#8a5cc4" />
<text x="570" y="80" text-anchor="middle" font-weight="bold" fill="currentColor">Time-series store</text>
<text x="570" y="98" text-anchor="middle" fill="currentColor">TimescaleDB</text>
<text x="570" y="114" text-anchor="middle" fill="currentColor">Prometheus · Influx</text>
<rect x="670" y="58" width="130" height="70" rx="5" fill="#2e9e6b" fill-opacity="0.2" stroke="#2e9e6b" />
<text x="735" y="88" text-anchor="middle" font-weight="bold" fill="currentColor">Grafana</text>
<text x="735" y="108" text-anchor="middle" fill="currentColor">operational view</text>
<rect x="20" y="250" width="130" height="110" rx="5" fill="#808080" fill-opacity="0.15" stroke="#808080" />
<text x="85" y="276" text-anchor="middle" font-weight="bold" fill="currentColor">Business systems</text>
<text x="85" y="302" text-anchor="middle" fill="currentColor">ERP · MES</text>
<text x="85" y="320" text-anchor="middle" fill="currentColor">CMMS · LIMS</text>
<rect x="340" y="250" width="130" height="110" rx="5" fill="#3b82c4" fill-opacity="0.2" stroke="#3b82c4" />
<text x="405" y="276" text-anchor="middle" font-weight="bold" fill="currentColor">Batch pipelines</text>
<text x="405" y="302" text-anchor="middle" fill="currentColor">ELT · dbt · Spark</text>
<text x="405" y="320" text-anchor="middle" fill="currentColor">dataflows</text>
<rect x="500" y="250" width="140" height="110" rx="5" fill="#8a5cc4" fill-opacity="0.2" stroke="#8a5cc4" />
<text x="570" y="276" text-anchor="middle" font-weight="bold" fill="currentColor">Lakehouse / DWH</text>
<text x="570" y="302" text-anchor="middle" fill="currentColor">star schema</text>
<text x="570" y="320" text-anchor="middle" fill="currentColor">semantic model</text>
<rect x="670" y="250" width="130" height="110" rx="5" fill="#e08a1e" fill-opacity="0.2" stroke="#e08a1e" />
<text x="735" y="298" text-anchor="middle" font-weight="bold" fill="currentColor">Power BI</text>
<text x="735" y="318" text-anchor="middle" fill="currentColor">analytical view</text>
<g stroke="currentColor" stroke-width="1.5" fill="none" marker-end="url(#arrDash)">
<line x1="150" y1="128" x2="180" y2="128" />
<line x1="310" y1="93" x2="340" y2="93" />
<line x1="470" y1="93" x2="500" y2="93" />
<line x1="640" y1="93" x2="670" y2="93" />
<line x1="310" y1="190" x2="340" y2="285" />
<line x1="150" y1="320" x2="340" y2="320" />
<line x1="470" y1="305" x2="500" y2="305" />
<line x1="640" y1="305" x2="670" y2="305" />
<line x1="570" y1="128" x2="570" y2="250" />
</g>
<text x="335" y="156" font-size="11" fill="currentColor">Operational path: seconds to minutes</text>
<text x="335" y="392" font-size="11" fill="currentColor">Analytical path: minutes to days</text>
<text x="578" y="200" font-size="11" fill="currentColor">aggregates / export</text>
<text x="410" y="430" text-anchor="middle" font-size="11" fill="currentColor">Both paths should consume the same contextualized data: asset IDs, units, quality, time base</text>
</svg>

**Grafana panel query lifecycle**

```mermaid
sequenceDiagram
    participant U as Browser
    participant G as Grafana Server
    participant P as Data Source Plugin
    participant D as Database
    U->>G: POST /api/ds/query (queries, time range, maxDataPoints, intervalMs)
    G->>G: Authorize, resolve variables and macros
    G->>P: QueryData request
    P->>D: Native query (SQL, PromQL, and so on)
    D-->>P: Rows or samples
    P-->>G: Data frames
    G-->>U: JSON data frames
    U->>U: Apply transformations, field config, render
```

**Power BI scheduled refresh path (Import mode, on-premises source)**

```mermaid
sequenceDiagram
    participant S as Power BI Service
    participant GW as On-premises Data Gateway
    participant SRC as Data Source
    participant M as Semantic Model (VertiPaq)
    S->>GW: Refresh trigger (outbound connection held by gateway)
    GW->>SRC: Query per table or partition
    SRC-->>GW: Result sets
    GW-->>S: Compressed data stream
    S->>M: Process partitions, rebuild dictionaries and relationships
    M-->>S: Model ready, cached query results invalidated
```

### Data Volume, Resolution, and Latency Budgeting

**Row-rate arithmetic.** For $n_{tags}$ signals sampled at frequency $f_s$ over duration $T$:

$$N = n_{tags} \cdot f_s \cdot T$$

Example: 200 tags at 1 Hz for 30 days:

$$N = 200 \times 1 \times 86{,}400 \times 30 = 518{,}400{,}000 \text{ rows}$$

Aggregating to 1-minute buckets reduces rows by a factor of $f_s \cdot \Delta t = 60$:

$$N_{1\,min} = 200 \times 1{,}440 \times 30 = 8{,}640{,}000 \text{ rows}$$

A screen with a 1,000-pixel-wide panel cannot display more than roughly 1,000 distinct points per series, so rendering raw data is wasteful. Grafana derives the query interval from the time range and panel width:

$$\Delta t_{interval} \approx \left\lceil \frac{t_{to} - t_{from}}{\text{maxDataPoints}} \right\rceil$$

The effective interval is then clamped to the data source's configured minimum interval.

**Spike preservation.** Averaging hides short excursions. For fault-finding, return `min`, `max`, and `avg` per bucket and render the envelope.

**Staleness and latency.** End-to-end pipeline latency is the sum of acquisition, transport, ingest, query, and render latency:

$$L_{pipeline} = L_{acq} + L_{transport} + L_{ingest} + L_{query} + L_{render}$$

With a refresh period $T_{refresh}$ and a viewer opening the page at a random time, expected and worst-case data age are:

$$\mathbb{E}[\text{age}] \approx L_{pipeline} + \frac{T_{refresh}}{2}, \qquad \text{age}_{max} \approx L_{pipeline} + T_{refresh}$$

Actual values depend on network, hardware, and software stack and must be measured per deployment.

**Query load.** In Grafana, each open dashboard issues its queries independently from each viewer's browser session. Steady-state load is approximately:

$$Q \approx \frac{N_{viewers} \cdot N_{panels}}{T_{refresh}} \text{ queries per second}$$

Example: 50 viewers, 20 panels, 10 s refresh gives $Q = 50 \times 20 / 10 = 100$ queries per second. Mitigations are shared queries across panels, longer refresh periods, query caching where available, continuous aggregates or recording rules, and fewer panels per dashboard.

### Grafana

#### Architecture and Editions

- Grafana is a Go backend with a TypeScript/React frontend. It stores its own metadata (users, dashboards, alert rules) in an internal database. SQLite is the default, and PostgreSQL or MySQL is recommended for production and high availability.
- **Editions** (licensing and feature sets change over time, so verify current terms): Grafana OSS (open source, AGPLv3), Grafana Enterprise (self-managed, adds features such as enterprise data source plugins, fine-grained RBAC, SAML, reporting, caching, and audit), and Grafana Cloud (managed service).
- The wider Grafana ecosystem includes Prometheus-compatible Mimir, Loki (logs), Tempo (traces), Pyroscope (profiling), and Alloy (telemetry collector). For industrial work, the time-series store and the data source plugin are the main architectural choices.
- Data source access should use **server (proxy) mode**, so the browser never connects directly to the database and credentials remain on the server.

#### Data Sources for Industrial Workloads

| Data Source | Query Language | Industrial Fit |
| --- | --- | --- |
| PostgreSQL / TimescaleDB | SQL with Grafana macros | Joins time-series with asset, batch, and order tables; one store can also feed Power BI |
| Prometheus (and compatible stores) | PromQL | Pull-based metrics, strong alerting ecosystem, requires exporters or a gateway for PLC data |
| InfluxDB | InfluxQL, SQL, or Flux depending on the major version | Common historian-like store; query language support differs by version |
| Microsoft SQL Server, MySQL | SQL | Existing MES and historian databases |
| MQTT data source plugin | Topic subscription | Live view of Unified Namespace topics without a database |
| Infinity data source | JSON, CSV, XML, GraphQL over HTTP | REST endpoints such as MES APIs |
| OPC UA and Modbus plugins | Plugin-specific | Direct protocol access; licensing, maintenance, and feature levels vary, so evaluate each plugin |
| Mixed and Dashboard data sources | Panel-level combination or reuse | Combine sources or reuse a query result across panels |

Third-party plugins may be unsigned. Loading unsigned plugins is a supply-chain risk, so review the source and keep `allow_loading_unsigned_plugins` restricted to specific plugin IDs.

#### Data Model

Grafana normalizes query results into **data frames**: columns (fields) of typed values, each with optional configuration (unit, thresholds, mappings). Time-series data arrives in one of two shapes:

- **Wide**: one time field and one value field per series.
- **Long**: one time field, one or more label (dimension) fields, and a value field.

SQL data sources in "Time series" format convert a long result with a `metric` column into series automatically. A transformation such as *Prepare time series* converts between shapes.

#### Query Patterns

**Example** (PostgreSQL/TimescaleDB data source, time series panel)

```sql
SELECT
  $__timeGroupAlias(bucket, $__interval),
  asset_id || ' ' || property AS metric,
  avg(avg_v) AS value
FROM telemetry_1m
WHERE $__timeFilter(bucket)
  AND asset_id IN ($asset)
  AND property = '$property'
GROUP BY 1, 2
ORDER BY 1
```

Key macros for SQL data sources: `$__timeFilter(col)` expands to a range predicate on the dashboard time range, `$__timeGroupAlias(col, interval)` buckets time and aliases it as `time`, and `$__interval` is derived from the range and panel width. A multi-value or include-all variable expands to a quoted, comma-separated list for PostgreSQL (suitable for `IN (...)`), whereas a single-value variable expands unquoted, so it needs surrounding quotes as in `'$property'`. Verify expansion in the Query Inspector for your version.

**Example** (rolling control limits as columns, for a control chart)

```sql
SELECT ts AS time,
       value,
       avg(value) OVER w                         AS mean,
       avg(value) OVER w + 3 * stddev_samp(value) OVER w AS ucl,
       avg(value) OVER w - 3 * stddev_samp(value) OVER w AS lcl
FROM telemetry
WHERE $__timeFilter(ts)
  AND asset_id = '$single_asset'
  AND property = 'product_temperature'
  AND quality = 'good'
WINDOW w AS (ORDER BY ts ROWS BETWEEN 299 PRECEDING AND CURRENT ROW)
ORDER BY ts
```

Rolling limits chase drift, so a slowly degrading process can hide inside its own moving limits. A proper control chart computes limits from a defined in-control baseline period.

**Example** (PromQL)

```promql
sum by (line) (rate(parts_produced_total{asset=~"$asset"}[$__rate_interval]))
```

```promql
avg_over_time(product_temperature_celsius{asset="filler01"}[$__interval])
```

`$__rate_interval` is a Grafana variable that sizes the range window from the scrape interval so `rate()` always has enough samples.

**Example** (state timeline source query)

```sql
SELECT start_ts AS time, state
FROM machine_state
WHERE $__timeFilter(start_ts) AND asset_id = '$single_asset'
ORDER BY start_ts
```

#### Variables and Templating

| Variable Type | Purpose | Example |
| --- | --- | --- |
| Query | Populate from a data source | `SELECT asset_id FROM dim_asset ORDER BY 1` |
| Custom | Fixed list | `line1,line2,line3` |
| Interval | User-selectable aggregation window | `1m,5m,15m,1h` |
| Data source | Switch between instances of the same data source type | Per-site data source |
| Text box, Constant | Free input, hidden constant | Threshold override, shared prefix |
| Ad hoc filters | Dynamic key/value filters for supported sources | Add `batch_id = B-1001` on the fly |

Syntax is `$var`, `${var}`, or `${var:format}` with formats such as `csv`, `pipe`, `regex`, `sqlstring`, `singlequote`, and `json`. Chained variables (line, then asset, then property) keep selectors relevant. Enable **repeat** on a panel or row by a multi-value variable to create one panel per asset from a single definition.

#### Panels and Field Configuration

| Panel | Typical Use |
| --- | --- |
| Time series | Continuous signals, setpoint versus actual |
| Stat, Gauge, Bar gauge | Current value, OEE, limits |
| State timeline, Status history | Machine states over time, run/stop patterns |
| Table | Event lists, work orders, last-seen status |
| Histogram, Heatmap | Distributions, time-of-day patterns |
| XY chart, Candlestick, Trend | Correlation, ranges, non-time x axis |
| Canvas | Schematic or P&ID-like views with data-bound elements |
| Geomap | Multi-site or fleet locations |
| Node graph | Topology and dependencies |
| Logs, Alert list, Text | Event context, alert state, documentation |

**Field config** is where unit, decimals, min/max, thresholds, value mappings, and overrides live. Thresholds can be absolute or percentage-based. Overrides apply configuration to specific fields by name, regex, or type.

**Example** (value mappings for machine state; numeric IDs depend on the PLC implementation, so confirm against your machine)

```json
"mappings": [
  { "type": "value", "options": {
      "6": { "text": "Execute", "color": "green",  "index": 0 },
      "4": { "text": "Idle",    "color": "yellow", "index": 1 },
      "2": { "text": "Stopped", "color": "orange", "index": 2 },
      "9": { "text": "Aborted", "color": "red",    "index": 3 }
  } }
]
```

#### Transformations

Transformations run in the browser on query results after the data source returns them. They are convenient but do not reduce database load, so push heavy aggregation into the query.

| Transformation | Use |
| --- | --- |
| Join by field, Merge | Combine results from several queries |
| Organize fields, Rename by regex | Clean names and ordering |
| Calculate field | Binary operations, cumulative functions, window functions |
| Group by, Reduce | Aggregate rows or series to summary rows |
| Filter data by value | Hide rows with bad quality or out-of-range values |
| Convert field type | Time strings to time, strings to numbers |
| Partition by values | Split a long frame into multiple series |
| Config from query results | Drive thresholds and limits from a query |

#### Annotations

Annotations overlay events on time-series panels. Query-based annotations pull rows from a data source (columns `time`, optional `timeend`, `text`, `tags`) to display batch changeovers, recipe changes, maintenance windows, alarms, and deployments. They turn "temperature rose at 08:15" into "temperature rose when batch B-1002 started".

#### Alerting

Grafana Alerting is multi-dimensional: one rule can produce one alert instance per label set (for example per asset).

| Concept | Meaning |
| --- | --- |
| Alert rule | Queries, expressions (reduce, math, threshold), evaluation interval, `for` duration |
| Alert states | Normal, Pending, Alerting, No Data, Error |
| Contact point | Destination such as email, chat, on-call tool, or webhook |
| Notification policy | Tree of label matchers with grouping and timing (group wait, group interval, repeat interval) |
| Silence, Mute timing | Temporary or scheduled suppression (maintenance windows) |

**Example** (rule shape: query, reduce, threshold; field names can differ between Grafana versions, so export a rule from the UI to confirm [Unverified])

```yaml
apiVersion: 1
groups:
  - orgId: 1
    name: filler-alerts
    folder: Plant
    interval: 1m
    rules:
      - uid: filler-temp-high
        title: Filler product temperature high
        condition: C
        for: 5m
        noDataState: NoData
        execErrState: Error
        labels: { severity: warning, line: line1 }
        annotations:
          summary: "Product temperature above 90 degC for 5 minutes"
          runbook_url: "https://wiki.example.org/runbooks/filler-temp"
        data:
          - refId: A
            relativeTimeRange: { from: 600, to: 0 }
            datasourceUid: plant-timescale
            model:
              refId: A
              format: time_series
              rawQuery: true
              rawSql: |
                SELECT ts AS time, value
                FROM telemetry
                WHERE ts > now() - interval '10 minutes'
                  AND asset_id = 'filler01'
                  AND property = 'product_temperature'
                  AND quality = 'good'
                ORDER BY ts
          - refId: B
            datasourceUid: __expr__
            model: { type: reduce, expression: A, reducer: mean, refId: B }
          - refId: C
            datasourceUid: __expr__
            model:
              type: threshold
              expression: B
              refId: C
              conditions:
                - evaluator: { type: gt, params: [90] }
```

**Design rules**

- Alert on conditions that require action, attach a runbook link, and use severity labels for routing.
- Use the `for` duration and separate set/clear thresholds to avoid flapping.
- Add a **stale data** rule (no samples within an expected window) so a dead pipeline is not mistaken for a healthy process.
- Grafana alerts provide operational awareness. They are not safety-rated alarms. Safety and process alarms belong in the control system under an alarm management lifecycle (ISA-18.2 and, in some regions, EEMUA 191). Those documents cite steady-state targets on the order of one to two alarms per operator per 10 minutes. Verify the exact figures against the standard text.

#### Dashboards as Code

Dashboards are JSON documents (the **dashboard model**). Treat them as source code.

| Approach | Description |
| --- | --- |
| File provisioning | YAML provider loads JSON dashboards from disk; data sources and alert rules are also provisionable |
| HTTP API and service account tokens | Programmatic create/update, for CI pipelines |
| Terraform provider | Declarative management of folders, data sources, dashboards, alert rules |
| Jsonnet (Grafonnet), Foundation SDK, Grizzly | Generate dashboards from code or templates, reduce JSON duplication |
| Linting | Validate dashboards in CI (for example, with a dashboard linter) for missing units, hard-coded data source UIDs, and inconsistent refresh |

Recent Grafana releases have introduced a newer dashboard schema and Git-based synchronization features. Their maturity and exact behavior vary by version [Unverified], so check release notes before standardizing on them.

**Example** (data source provisioning, `provisioning/datasources/plant.yaml`)

```yaml
apiVersion: 1
datasources:
  - name: PlantTimescale
    uid: plant-timescale
    type: grafana-postgresql-datasource   # older versions use "postgres"
    access: proxy
    url: timescaledb:5432
    user: grafana_ro
    secureJsonData:
      password: ${GF_DB_PASSWORD}
    jsonData:
      database: plantdb
      sslmode: require
      timescaledb: true
      postgresVersion: 1600
      maxOpenConns: 10
      maxIdleConns: 5
```

**Example** (dashboard provider, `provisioning/dashboards/plant.yaml`)

```yaml
apiVersion: 1
providers:
  - name: plant-dashboards
    orgId: 1
    folder: Plant
    type: file
    disableDeletion: true
    allowUiUpdates: false
    updateIntervalSeconds: 30
    options:
      path: /var/lib/grafana/dashboards
      foldersFromFilesStructure: true
```

**Example** (trimmed dashboard JSON with a repeated stat panel; `schemaVersion` differs by Grafana version)

```json
{
  "uid": "filler-overview",
  "title": "Filler Overview",
  "tags": ["packaging", "operations"],
  "timezone": "browser",
  "refresh": "10s",
  "time": { "from": "now-6h", "to": "now" },
  "templating": {
    "list": [
      {
        "name": "asset",
        "type": "query",
        "datasource": { "type": "grafana-postgresql-datasource", "uid": "plant-timescale" },
        "query": "SELECT asset_id FROM dim_asset ORDER BY 1",
        "refresh": 2,
        "multi": true,
        "includeAll": true
      }
    ]
  },
  "panels": [
    {
      "id": 1,
      "type": "stat",
      "title": "Product temperature: $asset",
      "repeat": "asset",
      "repeatDirection": "h",
      "maxPerRow": 4,
      "gridPos": { "x": 0, "y": 0, "w": 6, "h": 4 },
      "datasource": { "type": "grafana-postgresql-datasource", "uid": "plant-timescale" },
      "targets": [
        {
          "refId": "A",
          "format": "table",
          "rawQuery": true,
          "editorMode": "code",
          "rawSql": "SELECT value FROM telemetry WHERE asset_id IN ($asset) AND property = 'product_temperature' AND quality = 'good' AND $__timeFilter(ts) ORDER BY ts DESC LIMIT 1"
        }
      ],
      "fieldConfig": {
        "defaults": {
          "unit": "celsius",
          "decimals": 1,
          "thresholds": {
            "mode": "absolute",
            "steps": [
              { "color": "green", "value": null },
              { "color": "orange", "value": 85 },
              { "color": "red", "value": 95 }
            ]
          }
        },
        "overrides": []
      },
      "options": { "reduceOptions": { "calcs": ["lastNotNull"] }, "colorMode": "background" }
    }
  ],
  "schemaVersion": 39
}
```

#### Access Control and Security

- **Authentication**: built-in users, LDAP, OAuth/OIDC, JWT, auth proxy, and SAML (Enterprise/Cloud). Prefer SSO against the corporate identity provider.
- **Authorization**: organizations, teams, folder and dashboard permissions, and basic roles (Viewer, Editor, Admin). Enterprise RBAC adds fine-grained custom roles. Use **service accounts** with scoped tokens for automation.
- **Data access**: Grafana permissions control who may use a data source, but they do not provide row-level security inside a query. For per-site or per-line isolation, use separate data sources with separate database roles, separate organizations, or enforce restrictions in the database.
- **Database credentials**: use a read-only role with a statement timeout, for example:

```sql
CREATE ROLE grafana_ro LOGIN PASSWORD :'pw';
GRANT USAGE ON SCHEMA public TO grafana_ro;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO grafana_ro;
ALTER ROLE grafana_ro SET statement_timeout = '30s';
```

- **Transport and embedding**: terminate TLS (directly or at a reverse proxy), set secure cookies, and enable `allow_embedding` only when needed. Anonymous access with the Viewer role is a convenient pattern for shop-floor kiosks but exposes data to anyone who can reach the URL, so restrict it by network segment.
- **Network zoning (IEC 62443)**: place Grafana and its data store outside the control zone, with outbound-only data flow from the control network.

#### Performance Tuning

1. Push aggregation into the database (continuous aggregates, materialized views, recording rules) and query pre-aggregated tables for long ranges.
2. Use `$__interval` and `$__timeFilter` so queries scale with range and benefit from partition (chunk) pruning.
3. Set the data source minimum interval to the real sampling or aggregation interval. Querying finer than the data is wasteful.
4. Avoid `SELECT *`, unbounded regex matchers on high-cardinality labels, and per-panel duplicate queries. Reuse results with the Dashboard data source.
5. Keep panel count moderate. Grafana loads off-screen panels lazily, but each visible panel still costs a query per refresh.
6. Set refresh no faster than the data actually changes. The server-side `min_refresh_interval` setting prevents accidental 1-second refreshes.
7. Tune connection pool limits to the database's capacity.
8. Use the Query Inspector and the database's `EXPLAIN` output to find slow queries.

#### Shop-Floor Display and Embedding

- Kiosk mode (for example, `/d/<uid>/<slug>?orgId=1&kiosk&refresh=10s`) hides navigation for wall displays. The exact parameter has changed across versions.
- Playlists rotate dashboards. Snapshots and public dashboards share a view externally, so treat them as data disclosure and review them before enabling.
- Use a dedicated read-only account or organization for displays. Check display browsers for auto-refresh, sleep settings, and failure behavior when the network drops.

### Power BI

#### Architecture and Components

| Component | Role |
| --- | --- |
| Power BI Desktop | Windows authoring tool: Power Query (M), model view, DAX, report view |
| Power BI Service | Cloud: workspaces, semantic models, reports, dashboards, apps, refresh, sharing |
| Semantic model | Tabular in-memory (VertiPaq) or DirectQuery model with relationships, measures, security |
| Report | Multi-page visual canvas bound to one semantic model |
| Dashboard (Service) | Pinboard of tiles from multiple reports; different from a Grafana dashboard |
| App | Packaged, audience-targeted distribution of reports |
| Dataflow | Reusable, cloud-based Power Query transformations |
| Paginated report | Pixel-perfect, printable RDL reports such as shift handover PDFs |
| On-premises data gateway | Outbound-connection bridge from the Service to private data sources |
| Power BI Report Server | On-premises report hosting with a different feature cadence |
| Microsoft Fabric | Unified analytics platform (OneLake, lakehouse, warehouse, Real-Time Intelligence) that hosts and extends Power BI |

Licensing tiers (free, per-user, per-user Premium, capacity-based) determine features such as XMLA write access, deployment pipelines, model size, and refresh limits. Verify current licensing for any design.

#### Connectivity and Storage Modes

| Mode | Data Location | Latency | Strengths | Limits |
| --- | --- | --- | --- | --- |
| Import | In-memory VertiPaq copy | Fast queries, stale until refresh | Full DAX and Power Query features, best interactivity | Refresh schedule, model size limits depend on license |
| DirectQuery | Source database | Source-query latency | Fresh data, no copy | Slower, source load per interaction, limits on some DAX and M features, row-return limits per query |
| Dual | Either, chosen per query | Mixed | Dimension tables in composite models | Added modeling complexity |
| Live connection | Remote model (Analysis Services or another Power BI model) | Remote | Reuse a governed model | No local model changes |
| Direct Lake (Fabric) | Delta tables in OneLake | Near Import speed without a copy refresh | Large data with fresh files | Requires Fabric capacity and supported source layout |
| Composite model | Mix of the above | Mixed | Aggregations over detail | Governance and debugging complexity |

For industrial time-series, a robust default is Import for pre-aggregated facts (for example 1-minute or 1-hour grain) plus DirectQuery or a drill-through to the detail store for the few views that need raw data.

#### Real-Time and Near-Real-Time Options

- **Automatic page refresh (APR)** re-queries DirectQuery sources on a timer (fixed interval) or when a change-detection measure changes. Minimum intervals are constrained by license, capacity, and administrator settings [Unverified: verify current limits].
- **Streaming and push datasets** (real-time dashboards from REST or event feeds) are a legacy mechanism that Microsoft has announced for retirement [Unverified: verify the retirement timeline before using them in new designs].
- **Fabric Real-Time Intelligence** is the current Microsoft path for sub-minute data. It includes Eventstream (ingestion), Eventhouse (KQL database), Real-Time Dashboards, and Activator (event-driven actions). Power BI reports can also connect to an Eventhouse.
- **Recommended design rule**: if the requirement is "sub-minute freshness for operators", evaluate Grafana or a real-time dashboard on a streaming store first. Power BI's strengths are modeling, governance, and analytics, not sub-second push.

**Example** (KQL query for an Eventhouse table)

```kusto
Telemetry
| where Timestamp > ago(1h) and AssetId == "filler01" and Property == "product_temperature"
| summarize avg(Value), min(Value), max(Value) by bin(Timestamp, 1m)
| render timechart
```

#### Data Preparation with Power Query (M)

Power Query shapes data before it enters the model. **Query folding** means Power Query translates steps into the source's native query so the source does the work. Verify folding with *View Native Query* on each step, because a non-folding step can force all rows to be pulled first.

**Example** (PostgreSQL source with incremental-refresh filter)

```m
let
    Source = PostgreSQL.Database("timescaledb.plant.local:5432", "plantdb"),
    Telemetry1m = Source{[Schema = "public", Item = "telemetry_1m"]}[Data],
    Filtered = Table.SelectRows(
        Telemetry1m,
        each [bucket] >= RangeStart and [bucket] < RangeEnd
    ),
    Typed = Table.TransformColumnTypes(Filtered, {{"avg_v", type number}, {"n", Int64.Type}})
in
    Typed
```

**Incremental refresh** requires two Date/Time parameters named exactly `RangeStart` and `RangeEnd`, a filter on a Date/Time column using `>=` on the start and `<` on the end, and a policy defining how much history to store and how much recent data to refresh. The filter column type must match the parameter type (the PostgreSQL connector may map `timestamptz` to a time-zone-aware type, so check). Partitions then refresh independently, which keeps refresh times short as history grows.

#### Semantic Modeling

- **Star schema**: narrow fact tables (state intervals, production counts, aggregated telemetry) surrounded by dimension tables (asset, line, product, shift, state, date, time). This is the single most important performance and correctness practice.
- **Relationships**: one-to-many from dimension to fact, single-direction filtering by default. Avoid bi-directional filtering except for deliberate cases such as dynamic security.
- **Date and time tables**: create an explicit date table marked as a date table. For sub-day analysis, add a separate time-of-day (or minute) dimension.
- **Cardinality control**: VertiPaq compresses by column dictionary, so high-cardinality columns dominate model size. A datetime column at minute resolution over 30 days has up to 43,200 distinct values. Splitting it into a date column (30 values) and a time-of-day column (1,440 values) leaves 1,470 distinct values in total. In general, the bound falls from $D \cdot T$ to $D + T$.
- **Measures versus columns**: prefer measures (calculated at query time on the filtered context) to calculated columns (stored per row).
- **Disable auto date/time** in Desktop options to avoid hidden date tables per date column.
- **Calculation groups and field parameters** reduce duplicated measures (for example, one set of time-intelligence variants).
- **Aggregations**: user-defined aggregation tables let a model answer most queries from an in-memory aggregate and fall back to DirectQuery detail.

#### DAX Measures

**Example** (OEE, assuming `fact_machine_state`, `fact_production`, `dim_state`, and `dim_asset` related one-to-many from dimensions)

```dax
Run Time (s) =
CALCULATE (
    SUM ( fact_machine_state[duration_s] ),
    dim_state[state_class] = "productive"
)

Planned Time (s) =
CALCULATE (
    SUM ( fact_machine_state[duration_s] ),
    dim_state[state_class] <> "planned_stop"
)

Total Count = SUM ( fact_production[total_count] )
Good Count  = SUM ( fact_production[good_count] )

Ideal Time (s) =
SUMX ( dim_asset, [Total Count] * dim_asset[ideal_cycle_s] )

Availability = DIVIDE ( [Run Time (s)], [Planned Time (s)] )
Performance  = DIVIDE ( [Ideal Time (s)], [Run Time (s)] )
Quality      = DIVIDE ( [Good Count], [Total Count] )
OEE          = [Availability] * [Performance] * [Quality]
```

`DIVIDE` returns blank on division by zero instead of an error. `SUMX` over `dim_asset` applies each asset's ideal cycle time with context transition on `[Total Count]`.

**Example** (weighted average over 1-minute aggregates)

```dax
Weighted Avg Value =
DIVIDE (
    SUMX ( fact_telemetry_1m, fact_telemetry_1m[avg_v] * fact_telemetry_1m[n] ),
    SUM ( fact_telemetry_1m[n] )
)
```

**Example** (rolling 15-minute average; DAX date arithmetic treats 1 as one day)

```dax
Avg Value 15m =
VAR _t = MAX ( dim_time[ts_minute] )
RETURN
    CALCULATE (
        [Weighted Avg Value],
        REMOVEFILTERS ( dim_time ),
        dim_time[ts_minute] > _t - 15 / 1440,
        dim_time[ts_minute] <= _t
    )
```

**Example** (Pareto cumulative percentage of downtime by reason)

```dax
Downtime Cum % =
VAR _cur = [Downtime (s)]
VAR _tbl = ADDCOLUMNS ( ALLSELECTED ( dim_reason[reason] ), "@v", [Downtime (s)] )
RETURN
    DIVIDE (
        SUMX ( FILTER ( _tbl, [@v] >= _cur ), [@v] ),
        SUMX ( _tbl, [@v] )
    )
```

Tied values need an explicit tie-breaker (for example, add the reason's sort key) to produce a strictly monotonic cumulative line.

#### Visuals and Report Design

| Need | Visual |
| --- | --- |
| Current KPI with target and trend | Card or KPI visual with conditional formatting |
| Trend with comparison | Line chart, area chart, small multiples |
| State by asset | Matrix with conditional formatting, or a Gantt-like custom visual |
| Root cause of downtime | Decomposition tree, Pareto (combo chart plus cumulative measure) |
| Control chart or advanced statistics | Custom visual (for example Deneb with Vega-Lite), or a Python/R visual |
| Plant or site view | Map visuals; schematic via SVG measures in an image-capable visual |

Report design practices: an overview page, drill-through pages per asset, tooltip pages for detail on hover, bookmarks for saved views, consistent themes, a phone layout for mobile users, and "Edit interactions" to prevent unintended cross-filtering. Limit the number of visuals per page, because each visual issues queries.

**Example** (theme file, `plant-theme.json`)

```json
{
  "name": "Plant Operations",
  "dataColors": ["#4C78A8", "#F58518", "#54A24B", "#B279A2", "#9D755D", "#BAB0AC"],
  "background": "#FFFFFF",
  "foreground": "#252423",
  "tableAccent": "#4C78A8",
  "good": "#2E7D32",
  "neutral": "#F9A825",
  "bad": "#C62828",
  "textClasses": { "title": { "fontFace": "Segoe UI Semibold", "fontSize": 14 } }
}
```

#### Refresh, Gateways, and Alerts

- **Scheduled refresh** frequency limits depend on license and capacity (documented limits have included about 8 refreshes per day on shared capacity and 48 on Premium or Fabric capacity) [Unverified: verify current limits]. Longer-running or more frequent needs point to incremental refresh, DirectQuery, or Direct Lake.
- **On-premises data gateway**: install in standard mode (shared, multi-user) for production, cluster it for high availability, and keep it on a host with network access to the data source. It uses outbound connections only. Do not use personal mode for shared production datasets.
- **Credentials and privacy levels**: set them deliberately, because incorrect privacy levels can block query folding or combine data in unintended ways.
- **Data alerts** on dashboard tiles notify on numeric thresholds. For event-driven automation, use Fabric Activator or Power Automate. As with Grafana, these are operational notifications and not safety alarms.

#### Security

| Mechanism | Purpose |
| --- | --- |
| Workspace roles (Admin, Member, Contributor, Viewer) | Authoring and content permissions; RLS applies to Viewers, while roles with write access bypass it |
| Row-level security (RLS) | DAX filters on tables that restrict rows per role or user |
| Object-level security (OLS) | Hide tables or columns from roles |
| Sensitivity labels and endorsement | Classification and certification (promoted, certified) of trusted models |
| Tenant settings, audit logs | Governance and monitoring |

**Example** (dynamic RLS on `dim_line`, driven by a mapping table of users to lines)

```dax
dim_line[line_id] IN
    SELECTCOLUMNS (
        FILTER ( security_user_line, security_user_line[user_email] = USERPRINCIPALNAME () ),
        "line_id", security_user_line[line_id]
    )
```

Test roles with "View as" in Desktop and in the Service. Recipes, process parameters, and cost data crossing from the plant to a cloud tenant can be commercially sensitive, so classify and filter data before it leaves the plant network.

#### Lifecycle and DevOps

- **Power BI Project (PBIP)** saves a model and report as folders of text files: the model as TMDL and the report in a per-visual JSON format (PBIR). These formats work with Git diff and review. Their status (preview or general availability) has changed across releases, so check the current documentation [Unverified].
- **Fabric Git integration** syncs workspace items with a Git repository. **Deployment pipelines** promote content across development, test, and production with parameter rules for data sources.
- **XMLA endpoint** (on capacities that support it) enables external tools for model editing, scripting, and partition management, for example Tabular Editor and ALM Toolkit.
- **REST API and PowerShell cmdlets** automate refresh, workspace, and permission management.
- **Quality tooling**: Best Practice Analyzer rules, DAX Studio, and VertiPaq Analyzer for model analysis, and DAX queries run in CI against a test model to verify KPI definitions.

#### Performance Tuning

1. Remove unused columns and tables, and reduce column cardinality (split datetime, round numeric measures to useful precision).
2. Use integer surrogate keys and a clean star schema.
3. Aggregate time-series to the grain the audience needs, and keep raw detail in the source.
4. Avoid bi-directional relationships and complex many-to-many patterns.
5. Prefer measures to calculated columns, and use variables (`VAR`) to avoid repeated evaluation.
6. Use Performance Analyzer in Desktop to see per-visual DAX and render time.
7. For DirectQuery, index source tables, keep M steps foldable, and use composite aggregations for the most common visuals.
8. Limit visuals and high-cardinality slicers per page.

### Comparison and Selection

| Dimension | Grafana | Power BI |
| --- | --- | --- |
| Primary strength | Operational, time-series, engineer-facing views | Governed KPIs, cross-domain analysis, business reporting |
| Data access model | Queries sources at view time (no mandatory copy) | Import copy (VertiPaq), DirectQuery, Direct Lake |
| Typical freshness | Seconds to minutes | Minutes to days (sub-minute needs Fabric Real-Time Intelligence or similar) |
| Query language | Native per data source (SQL, PromQL, and others) | M for preparation, DAX for measures, optional SQL or KQL in sources |
| Cross-source joins | Limited (Mixed data source, transformations) | Strong (relationships, composite models) |
| Metric governance | Convention and shared queries or views | Semantic model measures, endorsement, certified models |
| Alerting | Built-in, multi-dimensional, label-routed | Tile alerts, Fabric Activator, Power Automate |
| Authoring | Browser UI, JSON, code generation | Desktop (Windows), web authoring, text-based project files |
| Hosting | Self-hosted or managed | Microsoft cloud, or on-premises Report Server |
| Licensing model | Open source core plus commercial tiers | Commercial per-user and capacity licensing |
| Embedding | Iframe, public dashboards, kiosk | Embedded analytics for organization or customers |
| Best fit | Live monitoring, diagnostics, edge and plant-network dashboards | Shift, daily, monthly performance, finance-linked KPIs |

Capabilities and licensing in both products change quickly, so verify against current documentation before committing.

**Selection flow**

```mermaid
flowchart TD
    A["Dashboard requirement"] --> B{"Data freshness needed under 1 minute?"}
    B -- Yes --> C{"Source is a time-series store or broker?"}
    C -- Yes --> G["Grafana on time-series store"]
    C -- No --> F["Fabric Real-Time Intelligence or custom streaming path"]
    B -- No --> D{"Needs cross-domain joins, governed KPIs, business audience?"}
    D -- Yes --> P["Power BI semantic model"]
    D -- No --> E{"Needs alerting and ad hoc exploration by engineers?"}
    E -- Yes --> G
    E -- No --> P
    G --> H["Optionally add Power BI for management reporting"]
    P --> I["Optionally add Grafana for live operations"]
```

**Hybrid pattern.** Store contextualized telemetry once in a time-series database such as TimescaleDB. Grafana queries raw and aggregated tables directly for operations. A scheduled pipeline (or continuous aggregates) publishes hourly and shift-level facts to a warehouse or lakehouse, and Power BI imports those with ERP and quality dimensions. KPI definitions (state classes, ideal cycle times, planned-time rules) live in one governed place and both tools reference them, so OEE is identical across screens.

### Hands-On Lab

The lab builds one TimescaleDB store that serves both Grafana and Power BI. Pin image versions to tested releases in real use, and keep credentials in environment variables or a secret store.

**Example** (`docker-compose.yml`)

```yaml
services:
  mosquitto:
    image: eclipse-mosquitto:2          # pin a tested tag
    ports: ["1883:1883"]
    volumes:
      - ./mosquitto.conf:/mosquitto/config/mosquitto.conf:ro
  timescaledb:
    image: timescale/timescaledb:latest-pg16   # pin a tested tag
    environment:
      POSTGRES_PASSWORD: ${PG_PASSWORD}
      POSTGRES_DB: plantdb
    ports: ["5432:5432"]
    volumes:
      - tsdata:/var/lib/postgresql/data
      - ./init.sql:/docker-entrypoint-initdb.d/init.sql:ro
  grafana:
    image: grafana/grafana-oss:latest   # pin a tested tag
    ports: ["3000:3000"]
    environment:
      GF_SECURITY_ADMIN_PASSWORD: ${GF_ADMIN_PASSWORD}
      GF_DB_PASSWORD: ${GF_DB_PASSWORD}
    volumes:
      - ./provisioning:/etc/grafana/provisioning:ro
      - ./dashboards:/var/lib/grafana/dashboards:ro
      - gdata:/var/lib/grafana
    depends_on: [timescaledb]
volumes:
  tsdata:
  gdata:
```

`mosquitto.conf` for a lab only (anonymous access is unsuitable beyond a local sandbox):

```text
listener 1883
allow_anonymous true
```

**Example** (`init.sql`: schema, aggregate, and seed data)

```sql
CREATE EXTENSION IF NOT EXISTS timescaledb;

CREATE TABLE dim_asset (
  asset_id text PRIMARY KEY, line_id text, area text, site text, ideal_cycle_s double precision
);

CREATE TABLE telemetry (
  ts timestamptz NOT NULL,
  asset_id text NOT NULL,
  property text NOT NULL,
  value double precision,
  unit text,
  quality text NOT NULL DEFAULT 'good',
  batch_id text
);
SELECT create_hypertable('telemetry', 'ts');
CREATE UNIQUE INDEX ON telemetry (asset_id, property, ts);

CREATE TABLE machine_state (
  asset_id text NOT NULL, state text NOT NULL, state_class text NOT NULL,
  start_ts timestamptz NOT NULL, end_ts timestamptz
);

CREATE TABLE production_count (
  ts_hour timestamptz NOT NULL, asset_id text NOT NULL, total_count int, good_count int
);

CREATE MATERIALIZED VIEW telemetry_1m
WITH (timescaledb.continuous) AS
SELECT time_bucket('1 minute', ts) AS bucket, asset_id, property,
       avg(value) AS avg_v, min(value) AS min_v, max(value) AS max_v, count(*) AS n
FROM telemetry
WHERE quality = 'good'
GROUP BY bucket, asset_id, property
WITH NO DATA;

SELECT add_continuous_aggregate_policy('telemetry_1m',
  start_offset => INTERVAL '1 hour',
  end_offset => INTERVAL '1 minute',
  schedule_interval => INTERVAL '1 minute');

-- Seed data (24 hours)
INSERT INTO dim_asset VALUES
  ('filler01', 'line1', 'packaging', 'planta', 2.0),
  ('capper01', 'line1', 'packaging', 'planta', 2.0);

INSERT INTO telemetry (ts, asset_id, property, value, unit, quality)
SELECT g, a.asset_id, 'product_temperature',
       80 + 5 * sin(extract(epoch FROM g) / 1800.0) + random(), 'degC', 'good'
FROM generate_series(now() - interval '24 hours', now(), interval '5 seconds') AS g
CROSS JOIN dim_asset a;

INSERT INTO machine_state (asset_id, state, state_class, start_ts, end_ts)
SELECT 'filler01',
       CASE WHEN n % 5 = 0 THEN 'Held' WHEN n % 7 = 0 THEN 'Stopped' ELSE 'Execute' END,
       CASE WHEN n % 5 = 0 THEN 'standby' WHEN n % 7 = 0 THEN 'downtime' ELSE 'productive' END,
       date_trunc('hour', now()) - (n || ' hours')::interval,
       date_trunc('hour', now()) - ((n - 1) || ' hours')::interval
FROM generate_series(1, 24) AS n;

INSERT INTO production_count (ts_hour, asset_id, total_count, good_count)
SELECT h, 'filler01', t, t - (random() * 30)::int
FROM (SELECT date_trunc('hour', now()) - (n || ' hours')::interval AS h,
             1500 + (random() * 200)::int AS t
      FROM generate_series(1, 24) AS n) q;

CALL refresh_continuous_aggregate('telemetry_1m', NULL, NULL);

CREATE VIEW oee_hourly AS
WITH st AS (
  SELECT asset_id, date_trunc('hour', start_ts) AS ts_hour,
         COALESCE(SUM(EXTRACT(EPOCH FROM (end_ts - start_ts)))
                  FILTER (WHERE state_class = 'productive'), 0) AS run_s,
         SUM(EXTRACT(EPOCH FROM (end_ts - start_ts)))
                  FILTER (WHERE state_class <> 'planned_stop')  AS planned_s
  FROM machine_state GROUP BY 1, 2
)
SELECT st.asset_id, st.ts_hour,
       st.run_s / NULLIF(st.planned_s, 0)                       AS availability,
       (p.total_count * a.ideal_cycle_s) / NULLIF(st.run_s, 0)  AS performance,
       p.good_count::double precision / NULLIF(p.total_count, 0) AS quality
FROM st
JOIN production_count p USING (asset_id, ts_hour)
JOIN dim_asset a USING (asset_id);
```

The `CALL refresh_continuous_aggregate` statement may need to run outside the initialization transaction on some TimescaleDB versions. If initialization reports an error, run it manually after startup. Behavior varies by TimescaleDB version.

**Example** (live ingest from a Unified Namespace; subscribes to contextualized JSON messages and batch-inserts)

```python
import json, os, queue, threading, time
from datetime import datetime
import paho.mqtt.client as mqtt     # written for the paho-mqtt 2.x callback API
import psycopg                       # psycopg 3

DSN = os.environ["PG_DSN"]
buf: "queue.Queue[tuple]" = queue.Queue(maxsize=100_000)

def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe("acme/+/+/+/+/+", qos=1)

def on_message(client, userdata, msg):
    try:
        p = json.loads(msg.payload)
        buf.put_nowait((
            datetime.fromisoformat(p["source_ts"].replace("Z", "+00:00")),
            p["asset_id"], p["property"], p.get("value"), p.get("unit"),
            p.get("quality", "good"), (p.get("context") or {}).get("batch_id"),
        ))
    except (KeyError, ValueError, queue.Full):
        pass   # production code should count and log rejected messages

def writer():
    sql = ("INSERT INTO telemetry (ts, asset_id, property, value, unit, quality, batch_id) "
           "VALUES (%s, %s, %s, %s, %s, %s, %s) ON CONFLICT DO NOTHING")
    with psycopg.connect(DSN, autocommit=True) as conn:
        while True:
            rows = [buf.get()]
            deadline = time.monotonic() + 1.0
            while len(rows) < 5000 and time.monotonic() < deadline:
                try:
                    rows.append(buf.get(timeout=0.1))
                except queue.Empty:
                    pass
            with conn.cursor() as cur:
                cur.executemany(sql, rows)

threading.Thread(target=writer, daemon=True).start()
client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
client.on_connect = on_connect
client.on_message = on_message
client.connect("localhost", 1883)
client.loop_forever()
```

The unique index plus `ON CONFLICT DO NOTHING` makes the ingest idempotent, which matters because retained MQTT messages are redelivered on every new subscription.

Publish a test message:

```bash
mosquitto_pub -h localhost -r \
  -t "acme/planta/packaging/line1/filler01/product_temperature" \
  -m '{"asset_id":"filler01","property":"product_temperature","value":84.11,"unit":"degC","quality":"good","source_ts":"2026-10-06T08:00:01Z","context":{"batch_id":"B-2026-1001"}}'
```

**Output** (query in `psql`)

```text
         ts             | asset_id |      property       | value | unit | quality |  batch_id
------------------------+----------+---------------------+-------+------+---------+-------------
 2026-10-06 08:00:01+00 | filler01 | product_temperature | 84.11 | degC | good    | B-2026-1001
```

**Grafana steps**

1. Create `grafana_ro` (as in the security section), place the provisioning files, and run `docker compose up -d`.
2. Open Grafana at port 3000, confirm the `PlantTimescale` data source passes *Save & test*.
3. Create a time series panel with the `telemetry_1m` query, a state timeline panel with value mappings, and a bar gauge on `oee_hourly` with thresholds.
4. Add variables `asset` (multi-value) and `property`, enable repeat on the stat panel, and add an annotation query on batch changes.
5. Export the dashboard JSON to `./dashboards` and verify that provisioning reloads it.
6. Create the alert rule from the earlier YAML and send a test notification to a contact point.

**Power BI steps**

1. In Power BI Desktop, *Get Data* → PostgreSQL, enter `localhost:5432` and database `plantdb`, and import `dim_asset`, `machine_state`, `production_count`, and `telemetry_1m`.
2. Build a `dim_state` table (state to state class), and a date and time table. Create one-to-many relationships from dimensions to facts.
3. Add the OEE, weighted average, and Pareto measures from the DAX section. Check them against the `oee_hourly` view.
4. Build an overview page (cards, trend, state matrix) and a drill-through page per asset. Apply the theme file.
5. Add incremental-refresh parameters for `telemetry_1m`, publish to a workspace, configure a gateway if the source is private, and set a refresh schedule.
6. Add an RLS role on `dim_line` and test with *View as*.

### Troubleshooting

| Symptom | Likely Cause | Check or Fix |
| --- | --- | --- |
| Grafana panel shows "No data" | Time range outside data, macro mismatch, wrong time column type, unquoted variable | Query Inspector, run the expanded SQL manually, check time zone |
| Gaps or flat lines in Grafana | Null handling, sparse aggregation, stale ingest | Set connect-null option deliberately, check freshness stat, check `$__interval` against data rate |
| Slow Grafana dashboard | Raw-data queries over long ranges, many panels, missing indexes | Query continuous aggregates, reduce panels, `EXPLAIN` the query |
| Alert never fires or fires constantly | Wrong reducer, `for` too short or long, No Data handling | Alert rule preview, state history, evaluate expression chain step by step |
| Grafana time shifted by hours | Dashboard timezone versus UTC storage, naive timestamps | Store `timestamptz`, set dashboard timezone explicitly |
| Power BI refresh fails | Gateway offline, credential or privacy-level problem, source timeout | Gateway logs, refresh history details, test connection in Desktop |
| Power BI measure returns blank | Missing relationship, filter context removes all rows, division by zero | DAX Studio query, check relationship direction and cardinality |
| Wrong KPI values | Average of averages, double counting from many-to-many, wrong state classification | Use weighted mean, check relationships, validate against SQL view |
| DirectQuery visuals slow | Non-folding M, no source indexes, too many visuals | Native query inspection, add indexes, aggregations |
| Incremental refresh loads everything | Filter does not fold or wrong parameter types | View Native Query, confirm Date/Time types |

### Common Pitfalls and Anti-Patterns

1. **Dashboards without a defined audience or decision.** They accumulate every available signal and serve nobody.
2. **Duplicated KPI logic.** Three dashboards computing OEE with three definitions make comparison meaningless. Define metrics once in a view, a semantic model measure, or a shared query.
3. **Averages that hide the problem.** Averaging over wide buckets masks spikes. Show min and max envelopes for fault diagnosis.
4. **Ignoring data quality.** Plotting bad or uncertain values as normal produces false conclusions. Filter or flag them visibly.
5. **Unit-less or mixed-unit charts.** Always display and verify units, and convert to a canonical unit before visualization.
6. **Raw high-frequency data in Import models.** Model size and refresh time grow without improving the view. Aggregate to the grain the question needs.
7. **Browser-side heavy lifting.** Using many Grafana transformations on large results moves work to every viewer's browser. Aggregate in the database.
8. **Treating dashboards as safety systems.** Dashboard alerts depend on a chain of network, database, and server and are not a substitute for alarm management.
9. **Uncontrolled editing in production.** Allow UI edits only in development. Use provisioning, Git, and deployment pipelines for production.
10. **Over-broad access.** Anonymous or shared accounts, public snapshots, and unrestricted data source credentials expose process data and recipes.
11. **Ambiguous time handling.** Mixing ingest time with event time, or local time with UTC, shifts events relative to batches and states.
12. **Alert fatigue.** Every threshold crossing becoming a notification trains people to ignore alerts. Group, route by severity, and review alert quality.

### Practice and Self-Check

**Exercises**

1. Compute the row counts for 500 tags at 2 Hz for 90 days, and at 1-minute aggregation. State the reduction factor.
2. Write a SQL query for a 1-hour OEE view by asset, and reproduce the same result as DAX measures. Compare the values.
3. Create a Grafana dashboard with a repeated stat panel, a state timeline with value mappings, and a Pareto of downtime reasons. Provision it from files.
4. Add a stale-data alert and a high-temperature alert. Simulate a stopped publisher and confirm only the stale-data alert fires.
5. Configure incremental refresh on a Power BI table and confirm in the refresh history that only recent partitions are processed.
6. Define an RLS role that restricts a user to one line and verify with *View as*.

**Self-check questions**

- Why can averaging per-minute averages produce a wrong result, and how does a weighted mean fix it?
- When would you choose DirectQuery or Direct Lake over Import for plant data?
- What does `$__interval` do in Grafana, and why does setting a minimum interval matter?
- Why must alerts distinguish a healthy process from a dead data pipeline?
- Why does splitting a datetime column often shrink a Power BI model?
- Which parts of the KPI logic should live below the visualization layer, and why?

**Conclusion**

Grafana and Power BI solve different problems on the same data. Grafana queries live stores and excels at time-series operations, diagnosis, and alerting for engineers and operators. Power BI builds governed, relationship-rich semantic models and excels at KPIs, cross-domain analysis, and distribution to business audiences. Strong dashboards in CPS and Industry 4.0 share common foundations: contextualized data (asset IDs, units, quality, time base), pre-aggregation at the right grain, a single definition per KPI, explicit handling of missing and stale data, version-controlled dashboards and models, least-privilege access, and a clear separation between observation dashboards and control or safety systems. Choose by freshness, audience, and governance needs, and combine both when the plant needs both a live view and a trusted analytical record.

**Related Topics**

- Time-series database design: hypertables, continuous aggregates, retention, and compression
- SQL for industrial analytics: window functions, interval joins, event frames
- PromQL and Prometheus exporters for industrial data
- Grafana alerting design and on-call integration
- Dashboards as code: Terraform, Jsonnet, Foundation SDK, CI validation
- DAX performance engineering and the VertiPaq storage engine
- Power Query folding, incremental refresh, and hybrid tables
- Fabric Real-Time Intelligence: Eventstream, Eventhouse, KQL, Activator
- Alarm management (ISA-18.2) and high-performance HMI design (ISA-101)
- Statistical process control charts and capability analysis
- Embedded analytics and multi-tenant reporting
- Data contracts and semantic layers for KPI governance
- Industrial cybersecurity zoning (IEC 62443) for analytics platforms