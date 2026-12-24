## Alarm Key Performance Indicators

### Overview

Alarm key performance indicators (KPIs) are quantitative measures that describe how well an alarm system supports the operator. They convert the raw alarm event log into a small set of numbers that can be compared against targets, trended over time, and used to decide where improvement effort should go. Without KPIs, alarm management relies on anecdote. With them, an organization can detect degradation early, verify that changes actually helped, and demonstrate compliance with its alarm philosophy.

ANSI/ISA-18.2 and IEC 62682 place **monitoring and assessment** as a dedicated stage of the alarm management lifecycle, and ISA-TR18.2.5 provides detailed guidance on the metrics themselves. EEMUA 191 supplies the widely cited benchmark values.

In a PLC-based system, KPIs are almost always computed **offline** from the HMI/SCADA alarm log or a historian, because the calculations need long histories, per-operator segmentation, and sorting that are unsuited to deterministic controller logic. The controller's role is to produce accurate, time-stamped, consistent alarm events, and optionally a small number of real-time counters (for example a flood flag). This reference covers KPI definitions, formulas, benchmarks, data requirements, calculation methods, reporting, targets, worked examples, PLC-side support logic, and pitfalls.

### Foundational Concepts

- **Annunciated alarm**: an alarm presented to the operator. KPIs are computed on annunciated alarms, not on internal condition changes that were never shown.
- **Alarm activation (occurrence)**: the transition of an alarm from Normal into an active alarm state. Counting activations is the basis of most rate metrics.
- **Operator position (console)**: the unit of responsibility for which rates are measured. KPIs are meaningful per operator position, not per plant.
- **Alarm rate**: the number of annunciated alarms per unit time for one operator position.
- **Alarm flood**: a period in which the alarm rate exceeds the flood threshold. ISA-18.2 defines this as more than 10 annunciated alarms in 10 minutes, ending when the rate falls below 5 in 10 minutes.
- **Chattering alarm**: an alarm that activates repeatedly in a short time, commonly three or more activations within a minute.
- **Repeating (fleeting) alarm**: an alarm that activates and clears many times over a longer period without useful operator action.
- **Stale alarm**: an alarm that remains active for an extended period, commonly more than 24 hours.
- **Bad actor**: an alarm that contributes disproportionately to the total alarm count.
- **Standing alarm**: an alarm that is currently active.
- **Acknowledgment time**: the interval between alarm activation and operator acknowledgment.
- **Baseline**: a measured reference period used to judge later change.
- **Target**: the value the alarm philosophy defines as acceptable for a KPI.

### Standards and Guidelines

| Document | Relevance |
| --- | --- |
| ANSI/ISA-18.2 (2009, revised 2016) | Defines the lifecycle including monitoring and assessment, and defines flood, chattering, and stale alarm concepts |
| IEC 62682 | International counterpart to ISA-18.2 |
| ISA-TR18.2.5 | Technical report on alarm system monitoring, assessment, and auditing, with recommended metrics and reporting |
| EEMUA 191 | Guidance with widely cited alarm-rate benchmarks and alarm system performance recommendations |
| NAMUR NA 102 | Process-industry guidance on alarm management |
| ISA-101 | HMI design, relevant to how KPIs and alarm summaries are displayed |

**Note:** Numeric benchmarks differ between documents and editions, and some are guidelines rather than compliance thresholds. Confirm the values adopted in your site alarm philosophy.

### Purpose of KPIs

- **Detect degradation**: alarm systems tend to drift toward higher counts as alarms are added and rarely removed.
- **Prioritize improvement**: ranking tags and causes shows where effort has the largest effect.
- **Verify changes**: before-and-after comparison confirms whether a tuning or rationalization change achieved its goal.
- **Support audit and compliance**: documented, repeatable measurement supports internal audits and regulatory expectations.
- **Communicate with management**: a small set of trended indicators allows non-specialists to see performance.
- **Link to risk**: floods, high acknowledgment times, and stale alarms correlate with elevated operator-response risk.

### KPI Categories

| Category | Question answered | Typical KPIs |
| --- | --- | --- |
| Load | How many alarms does the operator receive? | Average rate, peak rate, alarms per day |
| Flood | How often and how severely is the operator overloaded? | Time in flood, number of floods, alarms per flood |
| Quality | How many alarms are low-value? | Chattering, repeating, stale, top-N share |
| Priority | Is prioritization meaningful? | Priority distribution of configured and annunciated alarms |
| Response | How does the operator react? | Acknowledgment time, time to return to normal |
| Hidden alarms | What is out of view? | Shelved, suppressed, out-of-service counts |
| Configuration | Is the system under control? | Changes outside management of change, alarm count per operator |
| Diagnostic | Is the system itself healthy? | Instrument-fault alarm share, system alarm share |

### Core KPI Definitions and Formulas

#### Average Alarm Rate

The average alarm rate over a period of $T_{min}$ minutes, expressed per 10-minute interval:

$$R_{10} = \frac{N_{alarms}}{T_{min}/10}$$

where $N_{alarms}$ is the number of annunciated alarms for the operator position during the period.

**Example:** An operator console records 288 annunciated alarms in 24 hours, so $T_{min} = 1440$:

$$R_{10} = \frac{288}{1440/10} = \frac{288}{144} = 2\ \text{alarms per 10 min}$$

Alarms per hour and alarms per day are equivalent restatements:

$$R_{hour} = \frac{N_{alarms}}{T_{hours}},\qquad R_{day} = \frac{N_{alarms}}{T_{days}}$$

#### Peak Alarm Rate

The peak rate is the maximum number of annunciated alarms in any sliding 10-minute window during the reporting period:

$$R_{peak} = \max_{t}\ N(t),\qquad N(t) = \left|\{ a_i : t - 600 < t_i \leq t \}\right|$$

where $t_i$ are activation times in seconds. Peak rate reveals upsets that the average conceals.

#### Percentage of Time in Flood

$$P_{flood} = \frac{T_{flood}}{T_{total}} \times 100\%$$

where $T_{flood}$ is the total time during which the operator position was in a flood state, and $T_{total}$ is the reporting period.

**Example:** Over a 30-day month ($T_{total} = 43{,}200$ min), floods total 864 minutes:

$$P_{flood} = \frac{864}{43200} \times 100\% = 2\%$$

#### Number of Floods and Average Flood Duration

$$\bar{d}_{flood} = \frac{T_{flood}}{N_{floods}}$$

**Example:** 864 minutes of flood across 12 floods gives $\bar{d}_{flood} = 72$ minutes per flood.

#### Alarms per Flood

The count of annunciated alarms between flood start and flood end, averaged over the period:

$$\bar{n}_{flood} = \frac{\sum_{k=1}^{N_{floods}} n_k}{N_{floods}}$$

where $n_k$ is the number of alarms in the $k$-th flood.

#### Percentage of Hours with More Than a Threshold of Alarms

A related measure counts hours in which the alarm count exceeds a limit (for example 30 alarms in an hour):

$$P_{hours>L} = \frac{H_{>L}}{H_{total}} \times 100\%$$

where $H_{>L}$ is the number of hours exceeding the limit.

#### Pareto Share of the Most Frequent Alarms

Rank tags by activation count in descending order. The cumulative share of the top $m$ tags is:

$$C_m = \frac{\sum_{i=1}^{m} n_i}{\sum_{i=1}^{N} n_i} \times 100\%$$

where $n_i$ is the count of the $i$-th most frequent tag and $N$ is the number of tags with activations.

**Example:** A system had 5,000 activations in a month. The top 10 tags produced 2,250.

$$C_{10} = \frac{2250}{5000} \times 100\% = 45\%$$

Tuning those ten tags first could remove up to 45% of the monthly load.

#### Chattering Alarm Count

A tag is chattering during a window $W$ if its activation count meets or exceeds $k$:

$$\text{Chatter if } N_{act}(W) \geq k,\quad \text{commonly } k = 3,\ W = 60\ \text{s}$$

The KPI is the number of tags flagged, and optionally the share of total alarms they contribute.

#### Stale Alarm Count

An alarm is stale when its continuous active duration exceeds a threshold:

$$d > T_{stale},\quad \text{commonly } T_{stale} = 24\ \text{h}$$

The KPI is the average (or maximum) number of stale alarms present at any moment, sampled regularly.

#### Priority Distribution

The proportion of alarms at priority $i$, computed separately for **configured** alarms and **annunciated** alarms:

$$p_i = \frac{N_i}{\sum_j N_j} \times 100\%$$

A commonly cited guideline for configured alarms is roughly 5% High, 15% Medium, and 80% Low. Compare the annunciated distribution to the configured one. A High share that is much larger in annunciation than in configuration indicates that high-priority alarms are being triggered more often than the design assumed.

#### Acknowledgment Time

For alarm occurrence $j$ with activation time $t_{act,j}$ and acknowledgment time $t_{ack,j}$:

$$\Delta t_{ack,j} = t_{ack,j} - t_{act,j}$$

Summary statistics include the mean, median, and a high percentile such as the 90th:

$$\bar{\Delta t}_{ack} = \frac{1}{n}\sum_{j=1}^{n} \Delta t_{ack,j}$$

The median and percentile are preferred over the mean because a few very long values distort the mean. Acknowledgment time must be interpreted carefully, because mass acknowledgment produces misleadingly short values.

#### Hidden Alarm Fraction

The share of the configured alarm population that is shelved, suppressed by design, or out of service at a given time:

$$f_{hidden} = \frac{N_{shelved} + N_{suppressed} + N_{OOS}}{N_{configured}} \times 100\%$$

**Example:** 600 configured alarms, with 9 shelved, 24 suppressed by design, and 4 out of service:

$$f_{hidden} = \frac{9 + 24 + 4}{600} \times 100\% = 6.2\%$$

The suppressed-by-design count varies legitimately with plant state, so the trend in shelved and out-of-service counts is usually the more informative.

#### Alarm Count per Operator

The number of configured alarms assigned to an operator position, which indicates the potential load:

$$N_{cfg,op} = \sum_{\text{tags in console}} 1$$

Very large configured counts per operator usually correlate with high alarm rates and are a flag for rationalization.

#### Reduction Achieved by an Improvement

To verify a change, compare before and after:

$$\Delta_{\%} = \frac{R_{before} - R_{after}}{R_{before}} \times 100\%$$

**Example:** The average rate falls from 2.2 to 1.4 alarms per 10 minutes:

$$\Delta_{\%} = \frac{2.2 - 1.4}{2.2} \times 100\% \approx 36.4\%$$

### Benchmarks and Targets

The following guideline values are commonly cited (EEMUA 191 and ISA-TR18.2.5 style). They are reference points rather than compliance thresholds, and should be adapted in the alarm philosophy.

| KPI | Commonly cited guideline |
| --- | --- |
| Average alarm rate, steady state | About 1 per 10 minutes very likely acceptable. About 2 per 10 minutes likely manageable |
| Alarm rate that is likely excessive | More than about 5 per 10 minutes |
| Peak rate outside upsets | At or below 10 per 10 minutes |
| Maximum alarms in the first 10 minutes after a major upset | Roughly 10 or fewer |
| Alarms per operator per day | Approximately 150 to 300 are often cited as manageable [Inference, site-dependent] |
| Time in flood | Commonly targeted below about 1% [Inference, site-dependent] |
| Stale alarms | Typically fewer than about 5 at any time [Inference, site-dependent] |
| Top 10 most frequent alarms | Commonly targeted to contribute no more than about 1% to 5% of the total load [Inference, site-dependent] |
| Priority distribution (configured) | Roughly 5% High, 15% Medium, 80% Low |
| Chattering alarms | Target of zero |
| Shelved alarms | Target defined per site, with long-duration shelving investigated |
| Acknowledgment time | Targets vary by priority and class. Define in the philosophy |

A tiered rating scheme turns numbers into action. The table below is illustrative only.

| Rating | Average alarms per 10 min | Typical response |
| --- | --- | --- |
| Target | 1 or fewer | Maintain, periodic review |
| Acceptable | Above 1 up to 2 | Review top contributors |
| Needs attention | Above 2 up to 5 | Planned improvement project |
| Unacceptable | Above 5 | Priority remediation |

### Data Requirements

KPIs are only as good as the event data. The alarm log should contain, for every alarm event:

| Field | Purpose |
| --- | --- |
| Tag and description | Identification |
| Timestamp (with consistent time base) | Ordering and duration. Prefer UTC or a synchronized source |
| Event type | Activation, acknowledgment, return to normal, shelve, unshelve, suppress, out of service, return to service, priority or limit change |
| Priority | Priority KPIs |
| Class | Class-based reporting |
| Operator position / console / area | Per-operator segmentation |
| Operator identifier | Acknowledgment and shelving attribution |
| Alarm state after the event | State analysis |
| Value at event | Context for tuning |
| Plant state or mode (if available) | State-based analysis |

Data quality rules:

- **Synchronized clocks** between controllers and the HMI are required so that ordering and durations are correct.
- **Annunciated versus internal events**: ensure that the log distinguishes alarms presented to the operator from internal state changes.
- **No dropped events**: confirm that the logging path does not lose events during floods, which is exactly when the data is most important.
- **Consistent tag mapping** to operator positions, maintained under change control.
- **Retention** long enough to support trend analysis and audits, according to site and regulatory requirements.

### KPI Calculation Workflow

```mermaid
flowchart TD
    A["Controller and HMI generate time-stamped alarm events"] --> B["Collect into alarm log or historian"]
    B --> C["Validate data: clocks, gaps, duplicates"]
    C --> D["Filter to annunciated alarms per operator position"]
    D --> E["Compute load KPIs: average and peak rate"]
    D --> F["Compute flood KPIs: sliding window and thresholds"]
    D --> G["Compute quality KPIs: chatter, repeat, stale, Pareto"]
    D --> H["Compute response KPIs: acknowledgment time"]
    D --> I["Compute hidden alarm KPIs: shelved, suppressed, OOS"]
    E --> J["Compare with targets"]
    F --> J
    G --> J
    H --> J
    I --> J
    J --> K["Report and trend"]
    K --> L["Select improvement actions"]
    L --> M["Implement under management of change"]
    M --> N["Re-measure"]
    N --> D
```

### Reporting Structure

Different audiences need different views.

| Audience | Frequency | Content |
| --- | --- | --- |
| Operators and shift supervisors | Daily or per shift | Top 5 to 10 alarms, floods during the shift, shelved alarms and reasons |
| Operations and control engineers | Weekly | Per-console rates, bad actors, chattering and stale lists, actions in progress |
| Alarm system owner / management | Monthly | KPI summary versus targets, trends, improvement results, compliance |
| Audit and compliance | Per audit cycle | Configuration versus master alarm database, shelving and OOS history, change records |

A one-page dashboard typically shows the following, with trends over at least 12 months:

- Average alarms per 10 minutes per console.
- Peak 10-minute count.
- Percentage of time in flood.
- Top 10 alarms and their cumulative share.
- Chattering, repeating, and stale counts.
- Priority distribution, configured and annunciated.
- Shelved and out-of-service counts, and long-duration items.

### KPI Dashboard Layout Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img" aria-label="Alarm KPI dashboard layout (svg_diagram)">
<title>Alarm KPI Dashboard Layout (svg_diagram)</title>
<rect width="720" height="400" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Alarm KPI Dashboard Layout (svg_diagram)</text>
<rect x="20" y="45" width="165" height="90" fill="#eef3f8" stroke="#555555" />
<text x="102" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Average rate</text>
<text x="102" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="24" font-weight="bold" fill="#1f4e79">1.8</text>
<text x="102" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">alarms per 10 min</text>
<rect x="195" y="45" width="165" height="90" fill="#eef3f8" stroke="#555555" />
<text x="277" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Peak rate</text>
<text x="277" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="24" font-weight="bold" fill="#1f4e79">34</text>
<text x="277" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">alarms in 10 min</text>
<rect x="370" y="45" width="165" height="90" fill="#eef3f8" stroke="#555555" />
<text x="452" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Time in flood</text>
<text x="452" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="24" font-weight="bold" fill="#1f4e79">2.1%</text>
<text x="452" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">of reporting period</text>
<rect x="545" y="45" width="155" height="90" fill="#eef3f8" stroke="#555555" />
<text x="622" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Stale alarms</text>
<text x="622" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="24" font-weight="bold" fill="#1f4e79">7</text>
<text x="622" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">average standing</text>
<rect x="20" y="150" width="340" height="230" fill="#ffffff" stroke="#555555" />
<text x="190" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Top 10 alarms (Pareto)</text>
<rect x="40" y="190" width="200" height="14" fill="#d9534f" />
<rect x="40" y="212" width="160" height="14" fill="#d9534f" />
<rect x="40" y="234" width="130" height="14" fill="#f0ad4e" />
<rect x="40" y="256" width="105" height="14" fill="#f0ad4e" />
<rect x="40" y="278" width="85" height="14" fill="#f0ad4e" />
<rect x="40" y="300" width="65" height="14" fill="#9ecae1" />
<rect x="40" y="322" width="50" height="14" fill="#9ecae1" />
<rect x="40" y="344" width="40" height="14" fill="#9ecae1" />
<text x="250" y="202" font-family="Arial, sans-serif" font-size="11" fill="#444444">Tag A</text>
<text x="210" y="224" font-family="Arial, sans-serif" font-size="11" fill="#444444">Tag B</text>
<text x="180" y="246" font-family="Arial, sans-serif" font-size="11" fill="#444444">Tag C</text>
<text x="155" y="268" font-family="Arial, sans-serif" font-size="11" fill="#444444">Tag D</text>
<text x="135" y="290" font-family="Arial, sans-serif" font-size="11" fill="#444444">Tag E</text>
<rect x="370" y="150" width="330" height="110" fill="#ffffff" stroke="#555555" />
<text x="535" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Average rate trend (12 months)</text>
<polyline points="390,240 430,232 470,236 510,222 550,214 590,208 630,200 680,196" fill="none" stroke="#1f4e79" stroke-width="2.5" />
<line x1="390" y1="215" x2="680" y2="215" stroke="#6aa84f" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="680" y="209" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#274e13">Target</text>
<rect x="370" y="270" width="330" height="110" fill="#ffffff" stroke="#555555" />
<text x="535" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Priority distribution</text>
<rect x="390" y="310" width="30" height="20" fill="#d9534f" />
<rect x="420" y="310" width="80" height="20" fill="#f0ad4e" />
<rect x="500" y="310" width="180" height="20" fill="#9ecae1" />
<text x="405" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">High</text>
<text x="460" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Medium</text>
<text x="590" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Low</text>
</svg>

The values shown are placeholders to illustrate layout, not measured data.

### Calculation Examples with Code

Most organizations compute KPIs with historian tools, vendor alarm analytics, or scripts. The following Python sketch computes several KPIs from a list of annunciated activation events. It is an analysis illustration, not production code.

```python
from bisect import bisect_right
from collections import Counter

def average_rate_per_10min(times, period_seconds):
    """times: activation times in seconds. Returns average alarms per 10 minutes."""
    if period_seconds <= 0:
        return 0.0
    return len(times) / (period_seconds / 600.0)

def peak_count_10min(times):
    """times: sorted activation times in seconds. Returns max count in any sliding 10 min window."""
    peak = 0
    for t in times:
        lo = bisect_right(times, t - 600)
        hi = bisect_right(times, t)
        peak = max(peak, hi - lo)
    return peak

def pareto_share(tags, top_n=10):
    """tags: list of tag names, one per activation. Returns cumulative share of top_n tags in percent."""
    counts = Counter(tags)
    total = sum(counts.values())
    if total == 0:
        return 0.0
    top = sum(c for _, c in counts.most_common(top_n))
    return 100.0 * top / total

def chattering_tags(events, k=3, window=60):
    """events: list of (time_seconds, tag) sorted by time.
    Returns the set of tags with at least k activations inside any window of the given length."""
    by_tag = {}
    for t, tag in events:
        by_tag.setdefault(tag, []).append(t)
    flagged = set()
    for tag, ts in by_tag.items():
        for i in range(len(ts)):
            j = bisect_right(ts, ts[i] + window - 1e-9)
            if j - i >= k:
                flagged.add(tag)
                break
    return flagged

def flood_intervals(times, window=600, start_thr=10, end_thr=5):
    """Returns a list of (start, end, peak) using start and end thresholds with hysteresis."""
    floods, in_flood, start, peak = [], False, None, 0
    checkpoints = sorted(set(times + [t + window for t in times]))
    for t in checkpoints:
        n = bisect_right(times, t) - bisect_right(times, t - window)
        if not in_flood and n > start_thr:
            in_flood, start, peak = True, t, n
        elif in_flood:
            peak = max(peak, n)
            if n < end_thr:
                floods.append((start, t, peak))
                in_flood = False
    if in_flood:
        floods.append((start, checkpoints[-1], peak))
    return floods

def percent_time_in_flood(floods, period_seconds):
    total = sum(end - start for start, end, _ in floods)
    return 100.0 * total / period_seconds if period_seconds > 0 else 0.0
```

Notes:

- Window alignment, handling of simultaneous alarms, and per-operator separation affect results. Document these choices so that numbers are comparable from one period to the next.
- Flood intervals computed this way are evaluated at event times, so their start and end are approximate to the event resolution.
- Commercial tools may use slightly different definitions. Confirm that their definitions match the philosophy before comparing numbers.

### Worked Example

A packaging line console shows the following for a 30-day month. The configured alarm count is 480, with 22 High, 83 Medium, and 375 Low.

**Step 1: Raw data**

- Annunciated alarms in the month: 7,200
- Reporting period: $T_{min} = 43{,}200$ min
- Peak 10-minute count: 41
- Floods: 9, totaling 648 minutes
- The 10 most frequent tags: 2,520 activations
- Chattering tags: 6
- Average standing stale alarms: 8

**Step 2: Load**

$$R_{10} = \frac{7200}{43200/10} = \frac{7200}{4320} \approx 1.67\ \text{alarms per 10 min}$$

This falls in the "acceptable" band of the illustrative scheme, and the average conceals the upsets.

**Step 3: Flood**

$$P_{flood} = \frac{648}{43200} \times 100\% = 1.5\%$$



$$\bar{d}_{flood} = \frac{648}{9} = 72\ \text{min per flood}$$

Time in flood is above a typical target of about 1%, and the average flood is long, which suggests a slow recovery or a sustained abnormal condition rather than brief spikes.

**Step 4: Pareto**

$$C_{10} = \frac{2520}{7200} \times 100\% = 35\%$$

The top 10 tags produce 35% of the load. This is far above the commonly targeted range, so focused tuning is likely to be effective.

**Step 5: Configured priority distribution**

$$p_{High} = \frac{22}{480} \times 100\% \approx 4.6\%,\quad p_{Medium} = \frac{83}{480} \times 100\% \approx 17.3\%,\quad p_{Low} = \frac{375}{480} \times 100\% \approx 78.1\%$$

This is close to the 5% / 15% / 80% guideline, so the configured prioritization looks reasonable.

**Step 6: Interpretation**

| KPI | Value | Assessment |
| --- | --- | --- |
| Average rate | 1.67 per 10 min | Acceptable on average |
| Peak count | 41 per 10 min | Floods occur during upsets |
| Time in flood | 1.5% | Above a typical target |
| Top 10 share | 35% | Strong concentration, bad actors present |
| Chattering tags | 6 | Should be zero |
| Stale alarms | 8 | Above a typical target |
| Configured priority split | 4.6 / 17.3 / 78.1 | Close to guideline |

**Step 7: Actions**

1. Tune the six chattering tags with deadbands, filters, and on-delays after a time-available check.
2. Investigate the top 10 tags for chronic process or instrument causes.
3. Review the eight stale alarms for removal, limit correction, or maintenance action.
4. Analyze the nine floods for initiating events, and apply consequential suppression and state-based alarming where justified.

**Step 8: Verification after changes**

After the changes, a second month of data gives an average rate of 1.1 alarms per 10 minutes:

$$\Delta_{\%} = \frac{1.67 - 1.1}{1.67} \times 100\% \approx 34.1\%$$

**Output**

| KPI | Before | After |
| --- | --- | --- |
| Annunciated alarms per month | 7,200 | 4,750 |
| Average alarms per 10 min | 1.67 | 1.1 |
| Peak 10-minute count | 41 | 22 |
| Time in flood | 1.5% | 0.5% |
| Top 10 share | 35% | 14% |
| Chattering tags | 6 | 0 |
| Average stale alarms | 8 | 3 |

The after values are illustrative results of a validated improvement cycle, not guaranteed outcomes. Actual results vary with the plant and the quality of rationalization.

### Controller-Side Support Logic

Although KPIs are computed offline, the controller can provide a few real-time indicators and keep the data clean. The following IEC 61131-3 Structured Text examples are vendor-neutral patterns. Syntax details vary between platforms, so adapt to your environment.

#### Real-Time Alarm Counters

```st
FUNCTION_BLOCK FB_AlarmCounters
VAR_INPUT
    NewHigh     : INT;          // number of newly annunciated High alarms this scan
    NewMed      : INT;          // number of newly annunciated Medium alarms this scan
    NewLow      : INT;          // number of newly annunciated Low alarms this scan
    ResetCmd    : BOOL;         // engineering reset of counters
END_VAR
VAR_OUTPUT
    CountHigh   : UDINT;
    CountMed    : UDINT;
    CountLow    : UDINT;
    CountTotal  : UDINT;
END_VAR
VAR
    rtReset : R_TRIG;
END_VAR

rtReset(CLK := ResetCmd);
IF rtReset.Q THEN
    CountHigh := 0; CountMed := 0; CountLow := 0;
END_IF;

CountHigh  := CountHigh + INT_TO_UDINT(NewHigh);
CountMed   := CountMed  + INT_TO_UDINT(NewMed);
CountLow   := CountLow  + INT_TO_UDINT(NewLow);
CountTotal := CountHigh + CountMed + CountLow;
```

Counting by the number of new alarms per scan, instead of a single Boolean pulse, avoids undercounting when several alarms annunciate in the same scan. These counters are cumulative and are sampled by the historian, which computes rates from differences between samples. Conversion function names vary by platform.

#### Sliding-Window Rate Monitor and Flood Flag

```st
FUNCTION_BLOCK FB_RateWindow
VAR_INPUT
    NewAlarms   : INT;                    // newly annunciated alarms this scan
    TickMs      : UDINT;                  // free-running millisecond counter (wraps at 2^32)
    WindowMs    : UDINT := 600000;        // 10 minutes
    StartThr    : INT   := 10;
    EndThr      : INT   := 5;
END_VAR
VAR_OUTPUT
    CountInWindow : INT;
    InFlood       : BOOL;
    PeakInFlood   : INT;
    FloodStart    : BOOL;                 // one-scan pulse
    FloodEnd      : BOOL;                 // one-scan pulse
    Overflow      : BOOL;                 // diagnostic, buffer saturated
END_VAR
VAR CONSTANT
    BUF_SIZE : INT := 64;
END_VAR
VAR
    stamp   : ARRAY[0..63] OF UDINT;
    qty     : ARRAY[0..63] OF INT;        // number of alarms recorded at each timestamp
    head    : INT;
    used    : INT;
    idx     : INT;
    total   : INT;
    k       : INT;
END_VAR

FloodStart := FALSE;
FloodEnd   := FALSE;
Overflow   := FALSE;

// Drop entries older than the window (unsigned subtraction tolerates a single wrap)
WHILE used > 0 DO
    IF (TickMs - stamp[head]) > WindowMs THEN
        head := (head + 1) MOD BUF_SIZE;
        used := used - 1;
    ELSE
        EXIT;
    END_IF;
END_WHILE;

// Add this scan's alarms as one entry
IF NewAlarms > 0 THEN
    IF used < BUF_SIZE THEN
        idx        := (head + used) MOD BUF_SIZE;
        stamp[idx] := TickMs;
        qty[idx]   := NewAlarms;
        used       := used + 1;
    ELSE
        Overflow := TRUE;
    END_IF;
END_IF;

// Sum quantities inside the window
total := 0;
FOR k := 0 TO used - 1 DO
    idx   := (head + k) MOD BUF_SIZE;
    total := total + qty[idx];
END_FOR;
CountInWindow := total;

// Flood state with hysteresis
IF NOT InFlood THEN
    IF total > StartThr THEN
        InFlood     := TRUE;
        FloodStart  := TRUE;
        PeakInFlood := total;
    END_IF;
ELSE
    IF total > PeakInFlood THEN PeakInFlood := total; END_IF;
    IF total < EndThr THEN
        InFlood  := FALSE;
        FloodEnd := TRUE;
    END_IF;
END_IF;
```

Implementation notes:

- Use one instance per **operator position**. Rates measured across a whole plant are not comparable with per-operator benchmarks.
- The block must run in a task with a consistent period, and the tick source must be monotonic.
- A buffer sized for 64 entries is adequate for typical use. If the buffer saturates, the diagnostic flag is set. Because the count is then a lower bound, the result is still above any flood threshold in a genuine flood.
- Loop-exit syntax, unsigned arithmetic behavior, and conversion function names differ between runtimes. Verify on the target controller.

#### Acknowledgment Time Measurement

```st
FUNCTION_BLOCK FB_AckTimer
VAR_INPUT
    Active      : BOOL;       // alarm active (annunciated)
    Acked       : BOOL;       // alarm acknowledged
    TickMs      : UDINT;
END_VAR
VAR_OUTPUT
    AckTimeMs   : UDINT;      // last measured acknowledgment time
    NewResult   : BOOL;       // one-scan pulse when a result is available
END_VAR
VAR
    rtActive    : R_TRIG;
    rtAcked     : R_TRIG;
    tStart      : UDINT;
    waiting     : BOOL;
END_VAR

rtActive(CLK := Active);
rtAcked(CLK := Acked);
NewResult := FALSE;

IF rtActive.Q THEN
    tStart  := TickMs;
    waiting := TRUE;
END_IF;

IF waiting AND rtAcked.Q THEN
    AckTimeMs := TickMs - tStart;
    NewResult := TRUE;
    waiting   := FALSE;
END_IF;

// An alarm that returns to normal before acknowledgment stops the measurement
IF waiting AND NOT Active AND NOT Acked THEN
    waiting := FALSE;
END_IF;
```

In most systems the HMI/SCADA alarm server already records activation and acknowledgment timestamps, so acknowledgment time is computed offline from the log. Controller-side measurement is useful only where the PLC is the authoritative annunciator.

#### Stale Alarm Detector

```st
FUNCTION_BLOCK FB_StaleDetect
VAR_INPUT
    Active      : BOOL;
    StaleTime   : TIME := T#24h;
END_VAR
VAR_OUTPUT
    IsStale     : BOOL;
END_VAR
VAR
    tonStale : TON;
END_VAR

tonStale(IN := Active, PT := StaleTime);
IsStale := tonStale.Q;
```

A `TIME` value of 24 hours is well within the range of the IEC `TIME` type on most platforms, but the maximum value and the timer behavior across a controller restart differ. In practice, stale analysis is usually done offline from the log, which survives restarts.

#### Exposing KPI Data to the Historian

```st
TYPE ST_AlarmKpiTags :
STRUCT
    CountTotal    : UDINT;   // cumulative annunciated alarms
    CountHigh     : UDINT;
    CountMed      : UDINT;
    CountLow      : UDINT;
    CountInWindow : INT;     // alarms in the last 10 minutes
    InFlood       : BOOL;
    PeakInFlood   : INT;
    LastAckMs     : UDINT;
    ShelvedCount  : INT;
    SuppressedCnt : INT;
    OosCount      : INT;
END_STRUCT
END_TYPE
```

Mapping these to historian tags with a defined sampling interval gives continuous trends. Keep the structure under change control, with documented tag names, so reports remain consistent over time.

### Interpreting KPIs

KPIs should be read together, because a single value can mislead.

| Observation | Possible interpretation | Next step |
| --- | --- | --- |
| Low average rate, high peak rate | Alarm system acceptable in steady state but overloaded in upsets | Analyze floods, consequential and state-based alarming |
| High average rate, low peak | Chronic nuisance or too many configured alarms | Pareto, rationalization, chattering remediation |
| High Pareto concentration | A few bad actors dominate | Fix those tags first |
| Many stale alarms | Alarms that cannot be cleared, or incorrect limits | Review limit, process condition, maintenance backlog |
| Very short acknowledgment times | Possibly genuine fast response, or mass acknowledgment | Check how acknowledgments are performed |
| Long acknowledgment times for High alarms | Alarms not noticed or not trusted | Review audible, presentation, workload |
| Annunciated High share far above configured | High-priority alarms firing often | Review limits and root causes |
| Rising shelved count | Shelving used as a workaround | Rationalize the shelved alarms |
| Rate falls suddenly with no change effort | Possible data loss or suppression | Validate logging and check hidden alarm lists |
| Rate rises after a modification | New configuration introduced nuisance | Review the change |

### KPIs for Different Plant Situations

- **Continuous process plants**: use 10-minute rates and flood metrics as described. Compare steady-state and upset periods separately.
- **Batch processes**: alarm rates depend strongly on the batch phase. Compute KPIs per phase and per recipe as well as overall, because phase-related alarms can create predictable bursts.
- **Discrete manufacturing**: events may be frequent and short. Separate machine faults from process alarms, and report downtime-related alarms separately. A fault that stops a machine may be expected and may require a different benchmark.
- **Multiple operator positions**: report per position, since operators are not interchangeable load absorbers.
- **Start-up and shutdown**: report separately from normal operation, so that planned transitions do not obscure steady-state performance.

### Limitations and Caveats of KPIs

- **KPIs measure the alarm system, not the operator or the plant**. High rates may reflect a genuine problem in the process.
- **Benchmarks are guidelines**. A low count does not prove that the alarm system is effective, and a higher count in a complex process may still be manageable.
- **Alarm count alone does not measure alarm quality**. An alarm system can have a low count and still miss critical alarms.
- **Gaming**: if KPIs become targets, behaviors such as excessive suppression, delays, or shelving can improve the numbers while degrading safety. Pair rate KPIs with hidden-alarm, suppression, and configuration-change KPIs.
- **Time-in-flood depends on thresholds and windowing**, so results differ between tools [Inference].
- **Averaging hides distribution**, so always report peaks, percentiles, and per-period trends.
- **Data quality**: poor timestamps, lost events, or wrong operator mapping can invalidate every KPI.

### Common Pitfalls

- **Reporting only the average rate**: this hides floods and upsets.
- **Measuring per plant instead of per operator position**: results cannot be compared with benchmarks.
- **Counting internal events instead of annunciations**: inflates counts and misrepresents operator load.
- **Inconsistent definitions** between tools or periods, which makes trends meaningless.
- **Unsynchronized clocks** that corrupt durations and ordering.
- **Dropped events during floods**: the logging path saturates exactly when the data matters most.
- **No targets**: numbers are collected but never compared with defined thresholds.
- **No action loop**: KPIs are reported every month but bad actors are never fixed.
- **Mass acknowledgment unnoticed**: acknowledgment-time KPIs look excellent because operators acknowledge in bulk.
- **Improving numbers through suppression** rather than through genuine rationalization.
- **Ignoring hidden alarms**: shelved, suppressed, and out-of-service alarms are excluded from the load KPIs and therefore must be monitored separately.
- **Ignoring operating states**: start-up, shutdown, and batch phases skew the overall figures.
- **Not tracking configuration changes**: a KPI shift cannot be explained without a change history.
- **Over-reliance on benchmarks** without considering the process and the operator's actual experience.

### Management of Change

- The KPI definitions, thresholds, target values, reporting periods, and operator-position mapping are part of the alarm management program and should be documented in the alarm philosophy or a monitoring procedure.
- Changes to those definitions should be recorded and approved, and the effective date noted on trends, so that step changes are explained.
- Changes made as a result of KPI findings (limits, deadbands, delays, suppression, priorities) are alarm configuration changes and follow the site's management of change process.
- Changes affecting Safety, Environmental, or Quality class alarms normally require additional review.
- After any change, re-measure the relevant KPIs for a defined period and record whether the expected improvement occurred.
- Keep the master alarm database as the single authoritative source and reconcile the deployed configuration against it periodically.

### Audit and Review Cycle

```mermaid
flowchart LR
    A["Define KPIs and targets in the philosophy"] --> B["Collect and validate data"]
    B --> C["Compute and report KPIs"]
    C --> D["Review against targets"]
    D --> E{"Targets met?"}
    E -- Yes --> F["Maintain and continue monitoring"]
    E -- No --> G["Analyze bad actors, floods, hidden alarms"]
    G --> H["Plan improvements"]
    H --> I["Implement under management of change"]
    I --> J["Verify results"]
    J --> B
    F --> B
```

This loop corresponds to the monitoring, assessment, and management-of-change stages of the ISA-18.2 lifecycle, and it is continuous rather than a one-time project. Periodic audits additionally compare the deployed configuration against the master alarm database and review the shelving, suppression, and out-of-service history.

### Platform Notes

Behavior and features differ between products and versions. Confirm against vendor documentation for your exact version.

- **Rockwell Automation Logix (FactoryTalk Alarms and Events)**: alarm history can be logged to a database and reported on. Built-in reports and the exact metric definitions are version-dependent [Unverified]. Consult the product documentation.
- **Siemens (TIA Portal / WinCC)**: alarm logging and archiving can feed reporting tools. Available analysis features differ between WinCC variants [Unverified].
- **CODESYS-based controllers**: the Alarm Manager supports alarm history in some configurations. KPI computation is generally done in external tools or custom application code.
- **Dedicated alarm analytics software and historians**: commonly compute floods, chattering, Pareto rankings, and KPI dashboards from exported event logs. Check that their definitions (window alignment, flood thresholds, treatment of simultaneous alarms) match the alarm philosophy before comparing results.
- **Time synchronization**: use a common time source (for example NTP or PTP, depending on the platform) so that timestamps are consistent across controllers and the HMI.
- **General rule**: keep controller logic limited to deterministic counting, flags, and clean time-stamped events, perform heavy analytics offline, and maintain one authoritative alarm event record.

**Key Points**

- Alarm KPIs turn the alarm event log into measurable indicators for **load, flooding, quality, priority, response, and hidden alarms**.
- Core KPIs include **average alarm rate per 10 minutes**, **peak 10-minute count**, **percentage of time in flood**, **top-N (Pareto) share**, **chattering, repeating, and stale counts**, **priority distribution**, **acknowledgment time**, and **shelved, suppressed, and out-of-service counts**.
- ISA-18.2 defines a flood as more than 10 annunciated alarms in 10 minutes per operator, ending below 5. Benchmarks such as about 1 to 2 alarms per 10 minutes are guidelines, not compliance thresholds.
- Always measure **per operator position**, count **annunciated** alarms, and report **peaks and distributions**, not just averages.
- Data quality drives everything: synchronized clocks, no dropped events, consistent tag-to-console mapping, and defined event types.
- KPIs are computed **offline** from the alarm log or historian. The PLC contributes clean events and, optionally, cumulative counters, a flood flag, and simple detectors.
- Read KPIs together, guard against gaming by monitoring hidden alarms and configuration changes alongside rates, and close the loop by fixing bad actors and re-measuring.
- Define KPIs, thresholds, and reporting in the alarm philosophy, and manage changes to both definitions and alarm configuration under management of change.

**Conclusion**

Alarm key performance indicators make the health of an alarm system visible and actionable. A small, consistently defined set of measures, covering load, floods, nuisance alarms, prioritization, operator response, and hidden alarms, allows engineers and managers to see where the system is failing the operator, to choose the improvements that matter most, and to prove that those improvements worked. Reliable KPIs depend on accurate, synchronized, per-operator event data, on definitions that stay stable over time, and on a disciplined review loop that turns numbers into controlled configuration changes. When KPIs are paired with safeguards against gaming and are interpreted in the context of the process, they sustain the alarm system's performance long after the initial rationalization effort ends.

**Related Topics**

- Alarm philosophy and rationalization methodology
- Alarm priority and classification
- Alarm limits, deadbands, and delays
- Alarm shelving and suppression
- Alarm floods and nuisance alarms
- Alarm annunciation sequences
- Historian-based alarm analytics and Pareto analysis
- Operator response analysis and training
- Alarm audit and compliance reporting
- Sequence-of-events (SOE) recording and time synchronization
- HMI dashboard design and ISA-101 presentation
- Management of change for alarm configuration