## Mental Workload and Fatigue Measurement


### Definition and Scope

Mental workload is the proportion of an operator's finite cognitive processing capacity consumed by a task at a given moment, relative to the total capacity available. Fatigue is the cumulative, time-dependent degradation of cognitive and physiological resources resulting from sustained workload exposure, distinct from momentary workload in that it persists and compounds across a work period rather than fluctuating instantaneously with task demand. In HRC, both constructs are load-bearing design inputs: mental workload determines how much attentional capacity remains for monitoring and reacting to robot behavior (extending the workload sources introduced under Cognitive Ergonomics), while fatigue determines how that capacity erodes over the course of a shift, independent of any single task moment.

### Key Points

- **Workload and fatigue are distinct time-scales**: workload is instantaneous/task-driven; fatigue is cumulative/time-driven. A low-workload task can still be performed under high fatigue, and a high-workload task can be performed well early in a shift under low fatigue.
- **The Yerkes-Dodson relationship**: performance is not monotonic with workload — both under-load (boredom, vigilance decrement) and over-load (cognitive saturation) degrade performance, with an intermediate optimal zone.
- **Fatigue has both cognitive and physical components** that interact — physical fatigue (see Physical Ergonomics) accelerates cognitive fatigue accumulation and vice versa.
- **Vigilance decrement**: sustained low-workload monitoring (e.g., watching a mostly-autonomous robot) produces measurable attention lapses over time, a specific fatigue-related failure mode distinct from overload.
- **Measurement must be continuous or repeated**, not single-point, because both workload and fatigue vary meaningfully within a shift.

### The Workload-Performance Relationship

```mermaid
flowchart LR
    A[Low Workload: Underload] --> B[Vigilance Decrement / Boredom]
    C[Moderate Workload: Optimal Zone] --> D[Peak Performance]
    E[High Workload: Overload] --> F[Cognitive Saturation / Errors]
    B --> G[Performance Degradation]
    F --> G
    D --> H[Sustained Performance]
```

`[Unverified]` The inverted-U (Yerkes-Dodson-derived) relationship between arousal/workload and performance is widely referenced in human factors literature; the precise shape and optimal-zone width are task- and individual-dependent rather than fixed constants.

### Measurement Methods

#### Subjective Instruments

| Instrument | Dimensions | Notes |
| --- | --- | --- |
| NASA-TLX | Mental, Physical, Temporal Demand, Performance, Effort, Frustration | Most widely used; weighted or unweighted (Raw TLX) variants exist |
| SWAT | Time load, Mental effort load, Psychological stress load | Card-sort based, less common in recent HRC studies |
| Karolinska Sleepiness Scale (KSS) | Single-item drowsiness rating | Targets fatigue specifically, not momentary workload |
| Samn-Perelli Fatigue Scale | Single-item fatigue rating (7-point) | Common in shift-work and occupational fatigue studies |

`[Unverified]` NASA-TLX subscale weighting (the original paired-comparison weighting step) is often omitted in practice in favor of Raw TLX (unweighted averaging); both variants appear in published HRC studies without universal consensus on which is preferable.

#### Objective Physiological Measures

- **Eye-based metrics**: blink rate and blink duration (PERCLOS — percentage of eyelid closure over the pupil over time) as a validated fatigue indicator; pupil diameter and gaze-fixation variability as workload proxies.
- **Cardiovascular metrics**: heart rate variability (HRV), particularly reduced high-frequency HRV power, associated with increased mental workload; heart rate itself is a coarser, more confounded measure.
- **EEG**: frontal theta power increase and parietal alpha power decrease commonly associated with workload increase in controlled studies; alpha power increase associated with drowsiness/fatigue specifically.
- **Galvanic skin response (GSR/EDA)**: sympathetic arousal proxy, sensitive to workload but easily confounded by ambient temperature and movement artifacts in industrial settings.

`[Unverified]` PERCLOS is comparatively well-validated for drowsiness/fatigue detection in applied settings (e.g., driver monitoring); the same is not uniformly true for every EEG-band correlate of workload, whose robustness outside controlled lab conditions is less established.

#### Performance-Based / Secondary-Task Measures

- **Dual-task paradigms**: an inserted secondary task's degradation quantifies spare capacity on the primary task — capacity consumed by the primary task reduces secondary-task performance measurably.
- **Reaction time to probes**: response latency to an occasional, low-demand probe stimulus as an indirect index of available attentional capacity.
- **Primary task error rate and completion time drift**: rising error rate or slowing completion time across a shift, without an external cause, as a fatigue proxy.

### Fatigue Accumulation Model (Conceptual)

```mermaid
flowchart TD
    A[Shift Start: Baseline Capacity] --> B[Task Workload Exposure]
    B --> C[Instantaneous Workload Measurement]
    C --> D[Cumulative Fatigue Accumulator]
    D --> E{Fatigue Threshold Exceeded?}
    E -- Yes --> F[Trigger Rest Break / Task Rotation]
    E -- No --> G[Continue Current Task Assignment]
    F --> H[Recovery Period]
    H --> A
    G --> B
```

### Practical Example: Fatigue-Aware Task Rotation (Pseudocode)

```python
def update_fatigue_estimate(current_fatigue: float, workload_sample: float,
                             time_elapsed_min: float, recovery_rate: float = 0.02) -> float:
    """
    Simplified cumulative fatigue model combining workload exposure
    with a passive recovery term (e.g., during low-demand periods).

    current_fatigue: running fatigue estimate [0.0-1.0]
    workload_sample: instantaneous workload reading [0.0-1.0], e.g. from NASA-TLX
                      or a physiological proxy normalized to this range
    time_elapsed_min: minutes since last update
    recovery_rate: passive fatigue decay per minute during low workload
    """
    accumulation = workload_sample * (time_elapsed_min / 60.0) * 0.15
    recovery = recovery_rate * time_elapsed_min * (1.0 - workload_sample)
    new_fatigue = current_fatigue + accumulation - recovery
    return max(0.0, min(1.0, new_fatigue))


def recommend_intervention(fatigue_estimate: float) -> str:
    """Maps cumulative fatigue estimate to an operational intervention."""
    if fatigue_estimate > 0.8:
        return "mandatory_break"
    elif fatigue_estimate > 0.6:
        return "rotate_to_lower_demand_task"
    elif fatigue_estimate < 0.2:
        return "monitor_for_vigilance_decrement"  # underload risk
    return "continue_nominal"
```

`[Inference]` The specific accumulation/recovery coefficients (0.15, 0.02) and fatigue thresholds (0.6, 0.8, 0.2) shown are illustrative parameters for demonstrating model structure, not values derived from a validated fatigue model; real deployments calibrate these against measured physiological and performance data for the specific task population.

### Design Interventions Informed by Workload/Fatigue Measurement

- **Dynamic task allocation**: shifting sub-tasks between human and robot in response to measured (not merely scheduled) operator workload, closing the loop back into robot behavior adaptation as in Physical Ergonomics.
- **Rest-break scheduling**: data-driven break timing based on cumulative fatigue estimates rather than fixed-interval breaks alone.
- **Underload countermeasures**: introducing brief active-monitoring prompts or task micro-variation during low-workload autonomous robot phases to counteract vigilance decrement.
- **Shift/pacing design**: aligning robot cycle time with sustainable workload levels across a full shift rather than optimizing only for peak throughput.

### Common Pitfalls

- Using only subjective end-of-shift ratings (single NASA-TLX administration) and missing within-shift workload/fatigue fluctuation that a continuous or repeated-measures design would capture.
- Treating workload and fatigue as interchangeable, leading to interventions mismatched to the actual problem (e.g., a rest break addresses fatigue but not a momentary overload spike from a specific task step).
- Relying on a single physiological channel (e.g., heart rate alone) without triangulating against subjective or performance-based measures, given the confounds each channel carries individually.
- Ignoring underload/vigilance-decrement risk entirely by optimizing exclusively against overload, despite both ends of the Yerkes-Dodson curve degrading performance.

**Related Topics**

- Physical Ergonomics and Workload Assessment
- Vigilance Decrement in Supervisory Control of Autonomous Robots
- Dynamic Task Allocation Between Human and Cobot
- PERCLOS and Eye-Based Fatigue Detection Systems
- Shift Scheduling and Break Optimization in HRC Cells
- Trust Calibration in Human-Robot Teams