## Time Studies and Activity Sampling

### Overview

Time studies and activity sampling are direct-observation techniques used to measure how long tasks actually take and how work time is actually distributed across activities, rather than relying on self-reported estimates. In a Total Cost of Ownership (TCO) or Make-or-Buy analysis, these techniques convert observed labor time into a defensible cost figure by combining measured duration with a fully loaded labor rate, producing inputs that are generally more objective than interview- or survey-derived estimates, though considerably more resource-intensive to collect.

**Key Points**

- Time studies measure the duration of specific, defined tasks through direct or recorded observation.
- Activity sampling measures the proportion of time spent across categories of work through intermittent, randomized observation of a population over an extended period.
- Both techniques originate in industrial engineering (Taylorist "scientific management" and later statistical quality-control methods) and have been adapted to knowledge-work and IT operations cost analysis.
- Output feeds directly into the labor-cost component of a TCO model: $C_{labor} = t \times r \times f$, where $t$ is measured task time, $r$ is the loaded hourly rate, and $f$ is task frequency.

### Time Studies

#### Purpose

A time study measures the actual elapsed time required to complete a well-defined task, typically through direct observation with a stopwatch or timestamped system logs, in order to establish a reliable per-unit time figure for a recurring cost driver.

#### Method

1. **Task definition**: Decompose the process into discrete, observable elements with clear start/end points (e.g., "log a new support ticket" begins when the ticket form opens and ends when it is submitted).
2. **Sampling**: Observe the task across multiple performers and multiple instances to control for individual variation and learning-curve effects.
3. **Rating/normalization**: In classical industrial-engineering time study, the observer applies a "performance rating" to normalize observed time to a standard pace (a fast worker's time is scaled up, a slow worker's time is scaled down) before adding an allowance for fatigue, delay, and personal time.
4. **Standard time calculation**:

$$T_{standard} = T_{observed} \times R_{rating} \times (1 + A_{allowance})$$

Where $T_{observed}$ is mean observed time, $R_{rating}$ is the performance rating factor (1.0 = normal pace), and $A_{allowance}$ is the fractional allowance for fatigue/delay/personal needs (commonly 10–20% in classical industrial engineering contexts). [Unverified] The specific allowance percentage is domain- and organization-dependent and should be validated against internal labor standards rather than assumed universal.

#### Data Collection Modes

- **Direct/manual observation**: An analyst times the task live, typically using a stopwatch or timer app, recording each occurrence.
- **Video/screen-recording analysis**: Recorded sessions (screen capture for digital tasks) reviewed afterward, allowing frame-accurate timing and repeat review; reduces observer-presence effects relative to live observation.
- **System-log-based timing**: For digital/IT tasks, application or system logs (timestamps of ticket creation, form submission, login/logout) can substitute for manual timing, removing observer bias entirely where instrumentation exists.

**Example**

Timing the "provision a new user account" task across 15 observed instances performed by 3 different administrators (manual process, candidate for automation in a build vs. buy decision):

| Administrator | Observations | Mean time (min) | Std. dev. |
| --- | --- | --- | --- |
| Admin A | 5 | 12.4 | 2.1 |
| Admin B | 5 | 9.8 | 1.6 |
| Admin C | 5 | 14.2 | 3.0 |
| **Pooled** | 15 | **12.1** | 2.6 |

Applying a fully loaded rate of $45/hour and an annual frequency of 400 provisioning events:

$$C_{annual} = \frac{12.1}{60} \times 45 \times 400 = \$3{,}630$$

This figure becomes a direct labor-cost line in the status-quo TCO baseline, comparable against a vendor's quoted automation cost in the buy scenario.

#### Strengths and Limitations

- **Strengths**: Produces objective, quantifiable duration data; largely immune to the recall and estimation biases that affect surveys and interviews; system-log-based variants can achieve full population coverage at near-zero marginal cost.
- **Limitations**: Live observation is resource-intensive (an observer's time cost must itself be included in the data-collection budget); the Hawthorne effect — [Inference] performers may work at an atypical pace when they know they are being observed — can bias live-observed results; only practical for well-defined, repeatable tasks, not for variable or judgment-heavy knowledge work.

### Activity Sampling

#### Purpose

Also called work sampling, this technique estimates the proportion of time a population spends on each of several predefined activity categories by taking many brief, randomly timed observations, rather than continuously timing a single task. It is used where continuous time-study observation of every task is impractical — for example, estimating what fraction of a support team's day is spent on manual, automatable work versus higher-value activity.

#### Method

1. **Define activity categories**: Mutually exclusive, collectively exhaustive categories covering all observable states (e.g., "ticket resolution," "manual data entry," "meetings," "idle/waiting," "training").
2. **Determine sample size**: Based on the statistical precision required. The standard formula for required sample size at a given confidence level:

$$n = \frac{Z^2 \times p(1-p)}{e^2}$$

Where $Z$ is the z-score for the desired confidence level (e.g., 1.96 for 95%), $p$ is the estimated proportion of time spent on the activity of interest, and $e$ is the desired margin of error.

3. **Randomize observation times**: Observations are scheduled at random points across the study period (not fixed intervals) to avoid observer or subject anticipation, which would bias results.
4. **Record instantaneous state**: At each randomly scheduled moment, the observer (or an automated instrumentation tool) records which activity category the subject is engaged in at that instant — no duration timing is involved, only a category tally.
5. **Compute proportions**: The percentage of total observations falling into each category is used as an unbiased estimator of the percentage of total time spent in that category, given a sufficiently large and properly randomized sample.

**Example**

A 4-week activity sampling study of a 10-person IT operations team, with 200 randomized instantaneous observations collected via a lightweight self-logging prompt:

| Activity category | Observations | Estimated % of time |
| --- | --- | --- |
| Manual data entry / repetitive tasks | 62 | 31% |
| Incident resolution (non-routine) | 54 | 27% |
| Meetings/coordination | 40 | 20% |
| Documentation | 24 | 12% |
| Idle/waiting/other | 20 | 10% |

If the team's fully loaded annual cost is $700,000, the 31% attributable to manual, potentially automatable data entry represents approximately $217,000/year — a figure that becomes a central input to the Make-or-Buy business case for an automation tool or outsourced service.

#### Strengths and Limitations

- **Strengths**: Far less labor-intensive than continuous time study for measuring how time is allocated across many activities; scales well across a team or department; statistically grounded, with quantifiable confidence intervals.
- **Limitations**: Does not produce precise per-task duration data, only proportional allocation; requires a sufficiently large number of observations to achieve acceptable statistical precision, which can extend the study period to several weeks; self-logged variants (where subjects record their own activity) reintroduce some self-report bias that pure observer-recorded sampling avoids.

### Comparing Time Studies and Activity Sampling

| Dimension | Time Study | Activity Sampling |
| --- | --- | --- |
| Measures | Precise duration of a specific task | Proportion of time across activity categories |
| Observation style | Continuous, per-occurrence timing | Instantaneous, randomized snapshots |
| Best suited for | Costing a single, well-defined, repeatable task | Understanding overall time allocation across a role or team |
| Statistical basis | Descriptive statistics (mean, std. dev.) per task | Proportion estimation with confidence intervals |
| Typical TCO application | Per-unit labor cost for a specific process | Total labor cost breakdown by category (e.g., automatable vs. non-automatable work) |
| Resource intensity | High per task studied | Lower per data point, but requires sustained collection period |

### Data Collection Workflow

```mermaid
flowchart TD
    A[Define task or activity categories] --> B{Task-level duration needed?}
    B -- Yes --> C[Time Study: direct/video/log-based timing]
    B -- No, need allocation across categories --> D[Activity Sampling: randomized instantaneous observations]
    C --> E[Compute standard time per task]
    D --> F[Compute proportion of time per category]
    E --> G[Apply loaded labor rate and frequency]
    F --> G
    G --> H[Labor cost input to TCO model]
```

### Instrumentation Considerations for Digital/IT Environments

For software systems under a Make-or-Buy evaluation, system logs and application telemetry can substitute for manual observation in both techniques:

- **Time study substitute**: Timestamped event logs (ticket open/close, API call duration, workflow step transitions) provide task duration without an observer present.
- **Activity sampling substitute**: Application usage telemetry (active window tracking, feature-usage logging) can generate activity-category tallies automatically, though this raises data-privacy and employee-monitoring considerations that must be reviewed against organizational policy and applicable labor law before deployment.

### Common Pitfalls

- Failing to randomize activity-sampling observation times, which introduces systematic bias if subjects can anticipate or influence when they are observed.
- Applying a time study to tasks that are too variable or judgment-dependent to have a meaningful "standard time."
- Omitting the allowance factor (fatigue, delay, personal time) from standard time calculations, understating true labor cost.
- Under-sampling in activity sampling studies, producing wide confidence intervals that are then reported as if they were precise point estimates.
- Ignoring the Hawthorne effect when observed subjects know the purpose of the study is to justify outsourcing or automation, which [Inference] may cause them to behave atypically during the observation period.
- Treating employee monitoring/telemetry data collection as cost-free, when in practice it carries its own implementation, legal-review, and change-management costs that belong in the TCO model.

**Next Steps / Related Topics**

- Interviews, Surveys, and Workshops
- Fully Loaded Labor Rate Calculation
- Cost Breakdown Structure (CBS) Development
- Three-Point (PERT) and Monte Carlo Cost Estimation
- Building the Baseline (Status-Quo) Cost Model
- Process Mining and System Log Analysis for Cost Discovery
- Employee Monitoring: Legal and Ethical Considerations in Data Collection