## Overall Equipment Effectiveness and Shop-Floor KPIs


### Definition and Scope

Overall Equipment Effectiveness (OEE) is the primary composite metric used to quantify manufacturing productivity by combining equipment availability, performance speed, and output quality into a single percentage figure. Beyond OEE itself, a broader ecosystem of shop-floor Key Performance Indicators (KPIs) provides the quantitative foundation for manufacturing decision-making, benchmarking, and continuous improvement within smart factory environments. These metrics are typically computed within the Manufacturing Execution System from real-time production, downtime, and quality data, and increasingly draw on digital twin telemetry for greater granularity and accuracy than manual data collection allows.

### OEE Formula and Components

**Key Points**

A brief refresher: OEE is calculated as the product of three component factors:

$$OEE = Availability \times Performance \times Quality$$



$$Availability = \frac{Run\ Time}{Planned\ Production\ Time}$$



$$Performance = \frac{Ideal\ Cycle\ Time \times Total\ Count}{Run\ Time}$$



$$Quality = \frac{Good\ Count}{Total\ Count}$$

This section extends beyond the core formula to cover the broader loss taxonomy, related KPIs, and practical implementation considerations for computing these metrics reliably at scale.

### The Six Big Losses

**Key Points**

OEE's three factors are traditionally decomposed into six specific loss categories, a standard framework widely used in Total Productive Maintenance (TPM) and OEE improvement programs:

**Availability Losses:**

- **Breakdowns/equipment failure**: Unplanned downtime due to equipment malfunction.
- **Setup and adjustment**: Planned downtime for changeovers, tooling changes, or calibration.

**Performance Losses:**

- **Idling and minor stops**: Brief interruptions (typically under a few minutes) that don't register as full downtime events but reduce effective run time.
- **Reduced speed**: Operating below the ideal/rated cycle time due to wear, suboptimal settings, or operator-paced work.

**Quality Losses:**

- **Process defects**: Defective units produced during steady-state, normal running conditions.
- **Reduced yield/startup rejects**: Defects occurring during startup, warmup, or changeover transition periods before the process stabilizes.

```mermaid
flowchart TD
    OEE[OEE]
    OEE --> AVAIL[Availability]
    OEE --> PERF[Performance]
    OEE --> QUAL[Quality]

    AVAIL --> L1[Breakdowns]
    AVAIL --> L2[Setup and Adjustment]

    PERF --> L3[Idling and Minor Stops]
    PERF --> L4[Reduced Speed]

    QUAL --> L5[Process Defects]
    QUAL --> L6[Startup/Yield Losses]
```

### Related Shop-Floor KPIs

**Key Points**

Beyond OEE, several complementary metrics are commonly tracked to provide a fuller picture of shop-floor performance:

- **Total Effective Equipment Performance (TEEP)**: Extends OEE by including Utilization (the ratio of planned production time to total calendar time), capturing loss from time the equipment was not even scheduled to run: $TEEP = Availability \times Performance \times Quality \times Utilization$.
- **Mean Time Between Failures (MTBF) and Mean Time To Repair (MTTR)**: Reliability metrics that decompose the Availability factor further, distinguishing failure frequency from repair duration, as established in reliability engineering fundamentals.
- **First Pass Yield (FPY)**: The percentage of units that complete the process correctly the first time without requiring rework, a more granular quality metric than the aggregate Quality factor in OEE.
- **Throughput**: Units produced per unit time, a direct output volume metric often used alongside OEE rather than as a replacement for it.
- **Schedule Adherence**: The percentage of planned production volume or sequence actually achieved within the scheduled window, connecting shop-floor execution back to the production scheduling process.

### KPI Relationship Hierarchy

```mermaid
flowchart LR
    UTIL[Utilization] --> TEEP[TEEP]
    OEE2[OEE] --> TEEP
    AVAIL2[Availability] --> OEE2
    PERF2[Performance] --> OEE2
    QUAL2[Quality] --> OEE2
    MTBF[MTBF/MTTR] -.->|decomposes| AVAIL2
    FPY[First Pass Yield] -.->|refines| QUAL2
```

### Practical Example: Multi-Shift OEE and Loss Tracking

**Scenario**: A production line operator tracks OEE across three shifts, with automated data capture from the operational twin feeding downtime and cycle time events directly rather than relying on manual logging.

**Example** (simplified aggregation and loss categorization):

```python
def calculate_oee_with_losses(planned_time_min, downtime_events, cycle_times_sec,
                                ideal_cycle_time_sec, total_count, good_count):
    breakdown_min = sum(e["duration_min"] for e in downtime_events if e["type"] == "breakdown")
    setup_min = sum(e["duration_min"] for e in downtime_events if e["type"] == "setup")

    run_time_min = planned_time_min - breakdown_min - setup_min
    availability = run_time_min / planned_time_min

    ideal_cycle_min = ideal_cycle_time_sec / 60
    performance = (ideal_cycle_min * total_count) / run_time_min

    quality = good_count / total_count

    oee = availability * performance * quality

    return {
        "availability": round(availability, 4),
        "performance": round(performance, 4),
        "quality": round(quality, 4),
        "oee": round(oee, 4),
        "loss_breakdown_min": {
            "breakdowns": breakdown_min,
            "setup_adjustment": setup_min,
        }
    }

result = calculate_oee_with_losses(
    planned_time_min=1440,
    downtime_events=[
        {"type": "breakdown", "duration_min": 45},
        {"type": "setup", "duration_min": 60},
    ],
    cycle_times_sec=[],
    ideal_cycle_time_sec=25,
    total_count=2900,
    good_count=2842
)
```

**Output**: Across the 24-hour, three-shift period, this yields Availability of approximately 92.7%, Performance of approximately 86.6%, and Quality of approximately 98%, producing an overall OEE of roughly 78.7%, with the loss breakdown identifying breakdowns and setup/adjustment time as the specific contributors to availability loss, directing improvement focus toward those two categories rather than treating the aggregate OEE figure as the only actionable signal.

### Benchmark Reference Table

| Metric | Typical "World-Class" Benchmark | Notes |
| --- | --- | --- |
| OEE | ~85% | Widely cited rule-of-thumb; [Inference] actual appropriate targets vary substantially by industry, process type, and equipment age |
| Availability | ~90% | Component of the 85% OEE benchmark |
| Performance | ~95% | Component of the 85% OEE benchmark |
| Quality | ~99% | Component of the 85% OEE benchmark |
| First Pass Yield | Process-dependent | No single universal benchmark; compared against internal historical baseline |

### Digital Twin Contribution to KPI Accuracy

**Key Points**

Operational twins substantially improve OEE and related KPI accuracy over traditional manual data collection methods by providing automated, high-frequency capture of machine state transitions (running, idle, down) and cycle completion events, removing the observer bias and granularity limitations inherent in manual shift-log-based tracking. Performance twins additionally enable a more nuanced Performance factor calculation by distinguishing genuine speed loss from expected, condition-related cycle time variation (e.g., a machine legitimately running slower due to a known, not-yet-critical degradation state, as opposed to an anomalous, correctable speed loss).

### Common Pitfalls

- **Inconsistent ideal cycle time definitions across shifts or lines**: If different teams use different reference values for ideal cycle time, OEE figures become incomparable across the organization, undermining the metric's value for benchmarking and prioritization.
- **Treating OEE as the sole KPI**: Focusing exclusively on the aggregate OEE percentage without decomposing into the six big losses often obscures which specific improvement action would have the greatest impact, since two very different loss profiles can produce the same OEE figure.
- **Manual data collection gaps**: Shift-log-based downtime and quality tracking is prone to underreporting minor stops and idling losses specifically, since brief interruptions are the most likely to go unlogged manually, systematically inflating the reported Performance factor relative to actual line behavior.
- **Comparing OEE across fundamentally different equipment types without context**: A high-precision, low-volume machining operation and a high-speed packaging line have very different natural OEE ceilings; direct cross-comparison without accounting for process characteristics can lead to misdirected improvement prioritization.

### Illustrative Diagram: TEEP vs OEE vs Availability Scope

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" font-family="sans-serif">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle">TEEP, OEE, and Availability Scope (svg_diagram)</text>
<rect x="60" y="60" width="580" height="50" fill="#ece3f6" stroke="#6a3fa0" stroke-width="1.5" />
<text x="350" y="90" font-size="12" text-anchor="middle" font-weight="bold">All Calendar Time (TEEP scope)</text>
<rect x="60" y="120" width="440" height="50" fill="#dbe9f6" stroke="#2c5f8a" stroke-width="1.5" />
<text x="280" y="150" font-size="12" text-anchor="middle" font-weight="bold">Planned Production Time (OEE scope)</text>
<rect x="60" y="180" width="330" height="50" fill="#d9f0da" stroke="#3a8a3a" stroke-width="1.5" />
<text x="225" y="210" font-size="12" text-anchor="middle" font-weight="bold">Run Time (Availability scope)</text>
</svg>

### Related Topics

- Total Productive Maintenance (TPM) methodology and six big losses framework
- Manufacturing execution systems core functions
- Reliability engineering fundamentals (MTBF, MTTR)
- Zero-defect manufacturing and in-line quality control
- Operational and performance twins as automated KPI data sources
- Continuous improvement and root cause analysis for loss reduction
- Production scheduling and digital twin-based optimization