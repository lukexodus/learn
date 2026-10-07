## Alarm Rationalization


### Overview

**Alarm rationalization** is the structured review of every configured alarm to decide whether it should exist, and if so, what its priority, setpoint, classification, expected operator response, and documentation should be. It is the step in alarm management where the alarm system is turned from an accumulation of "every signal that could alarm" into a deliberately designed set of alarms, each with a reason to exist.

In PLC and batch/sequential systems, alarms are often created cheaply: a programmer adds a bit, a tag, or a comparison, and a new alarm appears. Over the years this produces alarm floods, nuisance alarms, and alarms that nobody knows how to respond to. Operators then lose trust in the alarm list, so genuinely important alarms are missed. Rationalization is the disciplined countermeasure.

This reference covers the alarm management background needed to understand rationalization, the justification criteria, consequence-based prioritization, setpoint and response-time calculation, the master alarm database, rationalization for batch and sequential control (state-based alarming), PLC implementation patterns, performance metrics, and the sustaining processes that keep the result from decaying. Benchmarks and terminology follow ANSI/ISA-18.2 and IEC 62682 (and the older EEMUA 191 guidance), but editions, thresholds, and site conventions vary, so confirm them against the current standards and the site's alarm philosophy document.

**Safety note:** An alarm is an *operator notification*, not a protective function. Hazards that must be prevented with high reliability need independent protection such as a safety instrumented function (SIF) designed to IEC 61511 or IEC 61508, or a hardwired device. Rationalization must never remove or downgrade an alarm that a hazard analysis relies on as a protection layer, unless that analysis is revisited under management of change.

### Foundations

#### What Counts as an Alarm

ISA-18.2 defines an alarm as an audible and/or visible means of indicating to the operator an equipment malfunction, process deviation, or abnormal condition requiring a response. The definition has two essential tests: the condition is **abnormal**, and it **requires a response**. Notifications that fail either test are not alarms.

| Notification type | Purpose | Requires operator action? | Typical handling |
| --- | --- | --- | --- |
| **Alarm** | Abnormal condition needing a timely response | Yes | Annunciated, prioritized, acknowledged |
| **Alert / prompt** | Information or a request to confirm or enter data | Sometimes, but not because of an abnormal condition | Separate display area, distinct from alarms |
| **Event** | Record of something that happened (state change, operator action, phase complete) | No | Logged in the event journal |
| **Status / indication** | Current state of equipment | No | Shown on displays |
| **Maintenance notification** | Condition for maintenance personnel (calibration due, filter differential) | Not by the operator | Routed to maintenance system |

Many rationalization outcomes are simply *reclassification*: a "pump running" or "phase complete" message that was configured as an alarm becomes an event.

#### Alarm Management Lifecycle

The ISA-18.2 lifecycle treats alarm management as a continuing process rather than a one-time project. A refresher of its stages:

```mermaid
flowchart TD
    A["Philosophy: rules for alarm design, priority, and metrics"] --> B["Identification: collect candidate alarms from HAZOP, P&IDs, incidents"]
    B --> C["Rationalization: justify, classify, prioritize, set limits, document"]
    C --> D["Detailed design: configure alarm attributes, displays, suppression logic"]
    D --> E["Implementation: build, test, train, commission"]
    E --> F["Operation: annunciate, acknowledge, respond"]
    F --> G["Maintenance: test alarms, repair instruments, manage shelving"]
    G --> H["Monitoring and assessment: KPIs, bad actor analysis"]
    H --> I["Management of change: authorize alarm changes"]
    I --> C
    H --> J["Audit: periodic review of the whole system"]
    J --> A
```

Rationalization sits between identification and detailed design, and it is revisited whenever monitoring shows a problem, a process changes, or an incident occurs. The **alarm philosophy** is the governing document: it defines what an alarm is at this site, the priority scheme, the classification scheme, the required documentation, and the performance targets. Without an approved philosophy, rationalization decisions are inconsistent between reviewers.

#### Problem Alarm Categories

Rationalization targets the following recognizable patterns.

| Problem | Description | Typical cause | Typical remedy |
| --- | --- | --- | --- |
| **Nuisance alarm** | Annunciates excessively, or does not need action | Setpoint too tight, noise, wrong alarm type | Retune limit, add deadband or delay, or remove |
| **Chattering alarm** | Repeatedly transitions between active and normal in a short time (commonly 3 or more times in a minute) | Signal hovering near setpoint, no deadband | Deadband, on-delay/off-delay, filtering |
| **Fleeting alarm** | Becomes active and clears before an operator could respond | Noise spikes, very short disturbances | On-delay, filtering, or remove |
| **Stale (standing) alarm** | Remains active for a long time (commonly more than 24 hours) | Nobody acts, failed instrument, alarm not applicable | Fix cause, make state-based, or remove |
| **Duplicate / redundant alarm** | Several alarms demand the same action for the same cause | Multiple thresholds, multiple sources for one event | Keep the most useful one |
| **Consequential alarm** | Follows automatically from another alarm (for example, low flow after pump trip) | Alarm on every effect | Suppress by design, or keep only root cause |
| **Alarm flood** | Rate exceeds what an operator can manage (commonly more than 10 alarms in 10 minutes) | Upsets, cascading alarms, poor design | Priority, grouping, state-based suppression |
| **Orphan alarm** | No documented response, owner, or purpose | Unmanaged additions | Rationalize or remove |
| **Unnecessary priority** | Everything is "high" | Fear of missing something | Consequence-based prioritization |

### Alarm System Performance Metrics

Rationalization is judged by its measurable effect. The metrics below are widely used, and the targets are commonly cited guidance from ISA-18.2 and EEMUA 191, not legal limits, so each site should set targets in its philosophy.

| Metric | Commonly cited target | Notes |
| --- | --- | --- |
| **Average annunciated alarms per operator position per 10 minutes** | About 1 (up to about 2 is "manageable") | Long-term average |
| **Average alarms per operator per day** | About 150 target (up to about 300 as a maximum manageable value) | Depends on shift length and process |
| **Peak alarm rate in any 10-minute period** | Not more than about 10 | Above this is a flood condition |
| **Percentage of time in flood** | Below about 1% | Time when the rate exceeds the flood threshold |
| **Top 5 most frequent alarms' share of total** | Commonly targeted well below 5% | A few "bad actors" often produce most alarms |
| **Stale alarms** | Fewer than about 5 on any day | Standing for more than the site-defined time |
| **Chattering and fleeting alarms** | None (or minimal), fixed quickly | Should be zero after remediation |
| **Priority distribution** (three priorities) | About 80% low, 15% medium, 5% high | A distribution guide to detect priority inflation |
| **Alarm shelving** | Few, time-limited, reviewed | High counts indicate unresolved nuisance alarms |

A quick sanity check shows why the daily and per-10-minute targets agree. A 24 h day contains $24 \times 6 = 144$ ten-minute periods, so:

$$\text{rate per 10 min} = \frac{150}{144} \approx 1.04$$

**Example:** An operator position averages 900 alarms per 12 h shift. A 12 h shift has $12 \times 6 = 72$ ten-minute periods:

$$\frac{900}{72} = 12.5\ \text{alarms per 10 min}$$

This is well over the "manageable" range, so the operator is in a permanent flood. If a Pareto analysis shows that 5 alarms produce 540 of the 900 (60%), fixing those five (a bad actor analysis) would drop the average to $360/72 = 5$ per 10 minutes before any other work.

**Output (interpretation):** Alarm data, not opinion, shows where rationalization effort pays off first. [Inference] Fixing the highest-frequency alarms typically yields the fastest improvement, but their causes still need engineering review, since a frequent alarm may also be a symptom of a real process problem.

### Inputs and Team

**Inputs to a rationalization review:**

- Approved alarm philosophy (definitions, priority matrix, classes, documentation requirements)
- Piping and instrumentation diagrams (P&IDs), process descriptions, and operating procedures
- Hazard analyses (HAZOP, LOPA) and safety requirement specifications, since some alarms were created as protection layers
- Cause-and-effect matrices and interlock lists
- Alarm and event history (frequency, duration, acknowledgement times), plus operator logs and incident reports
- Equipment data (limits, design pressure and temperature, response times)
- The current alarm list exported from the PLC/DCS/SCADA (tag, description, limit, current priority)

**Team:** A rationalization workshop works best with operations (the people who respond), process engineering (who know consequences and dynamics), control/automation engineering (who know how the alarm is built), safety/environmental representation (for consequence severity and protection layers), and maintenance or instrumentation (for reliability). A facilitator applies the philosophy consistently and records decisions. Operators are essential, because an alarm design nobody has tried to operate against is untested.

### The Rationalization Process

```mermaid
flowchart TD
    A["Candidate alarm"] --> B{"Is the condition abnormal?"}
    B -->|"No"| X1["Reclassify as event or status"]
    B -->|"Yes"| C{"Does the operator need to act?"}
    C -->|"No"| X2["Route to maintenance, journal, or remove"]
    C -->|"Yes"| D{"Is there a defined, documented response?"}
    D -->|"No"| X3["Define response or remove"]
    D -->|"Yes"| E{"Can control automate the response?"}
    E -->|"Yes, and safe"| X4["Automate; keep only a failure-to-act alarm if needed"]
    E -->|"No"| F{"Unique? Not duplicate or consequential?"}
    F -->|"No"| X5["Merge, suppress by design, or keep root cause only"]
    F -->|"Yes"| G{"Enough time from alarm to consequence?"}
    G -->|"No"| X6["Move limit earlier, change design, or use automatic protection"]
    G -->|"Yes"| H["Classify, assign priority, set limit, deadband, and delays"]
    H --> I["Record in master alarm database and approve"]
```

#### Step 1: Justify the Alarm

Each candidate must pass justification. A typical set of questions:

1. **Abnormal condition:** Is this a departure from normal operation, and not just a status?
2. **Operator action:** Is there something the operator can and should *do*? If the operator will only note it, it is an event.
3. **Documented response:** Is the response written down (corrective action, procedure reference)?
4. **Consequence:** What happens if the operator does not respond? If nothing important, the alarm is not needed.
5. **Uniqueness:** Does this alarm duplicate another that requires the same action for the same cause?
6. **Time:** Is there enough time between the alarm and the consequence for the operator to act effectively?
7. **Alternatives:** Could the situation be prevented through design, automated control, or a better-conditioned signal?

The outcome can be *keep*, *modify*, *reclassify* (event, alert, maintenance notification), *automate*, *merge*, or *remove*.

#### Step 2: Determine Consequences and Response

For each retained alarm, the team records:

- **Consequence of inaction:** the worst credible outcome if the operator does nothing, in terms of the philosophy's consequence categories.
- **Corrective action:** the specific action the operator takes (for example, "open cooling water valve TV-102, confirm temperature falls").
- **Allowable response time:** the maximum time between alarm annunciation and operator action for the consequence to be avoided.
- **Probable cause(s)** to help diagnosis.

#### Step 3: Classify and Prioritize

**Classification** groups alarms by the kind of management they need (independent of priority). Common classes include safety-related, environmental, product quality, regulatory/compliance, and general. A class drives requirements such as testing frequency, training, change approval rigor, and who may modify or shelve the alarm.

**Priority** expresses how urgently the operator must respond. ISA-18.2 recommends a small number of priorities (typically three, sometimes four including a "critical" level). Priority is normally derived from two factors: the **severity of the consequence** and the **allowable response time**.

**Illustrative consequence severity definitions** (each site sets its own thresholds):

| Severity | Personnel safety | Environment | Product / production | Equipment / asset |
| --- | --- | --- | --- | --- |
| **Minor** | First aid | Contained, no reporting | Small quality deviation | Minor damage, quick repair |
| **Moderate** | Medical treatment or lost time | Release within site, reportable to site management | Batch reprocess or short production loss | Repairable damage, limited downtime |
| **Major** | Serious injury | Reportable release off-site | Batch loss or extended production loss | Major damage, long outage |
| **Severe** | Fatality or multiple serious injuries | Major off-site impact | Prolonged plant loss or major recall | Destruction of major equipment |

**Illustrative priority matrix:**

| Allowable response time \ Severity | Minor | Moderate | Major | Severe |
| --- | --- | --- | --- | --- |
| **More than 20 min** | Low | Low | Medium | Medium |
| **5 to 20 min** | Low | Medium | Medium | High |
| **Less than 5 min** | Medium | Medium | High | High |

Notes on using the matrix:

- The matrix is a starting point, and the philosophy defines the real one, including whether a "no alarm" cell exists for very minor consequences.
- Use the **worst credible consequence *if the operator fails to act***, and do not count protection layers that would prevent it, otherwise every alarm looks minor. (A hazard analysis counts protection layers separately.)
- If the allowable response time is only a few minutes or less, an operator is unlikely to respond reliably, so the philosophy usually calls for automatic action or a safety function rather than relying on the alarm alone.
- Compare the resulting distribution with the guide (about 80/15/5). A heavy skew toward high priority signals priority inflation, and it destroys the meaning of priority.

**Alarms and layers of protection.** Layer of protection analysis (LOPA) sometimes credits operator response to an alarm as an *independent protection layer* (commonly with a risk reduction factor on the order of 10, but this is site- and method-specific). Such credit generally requires that the alarm is independent of the initiating cause, that the operator has enough time (often 10 to 20 minutes or more), that the response is trained and documented, and that the alarm is tested. Any alarm claimed as a protection layer is a **safety-related alarm class** and must not be modified without the same rigor as the hazard analysis itself.

#### Step 4: Set the Limit, Deadband, and Delays

**Setpoint determination** balances two opposing constraints.

- **Upper bound (early enough):** the alarm must annunciate early enough that the operator can act before the consequence limit is reached.
- **Lower bound (late enough):** the alarm must sit far enough from normal operation that it does not trigger during ordinary disturbances and noise.

For a variable rising toward a consequence limit $L_{cons}$ at a worst-credible rate $\dot{x}$, the time available after annunciation is:

$$t_{avail} = \frac{L_{cons} - SP}{\dot{x}}$$

The total operator response time is:

$$t_{resp} = t_{delay} + t_{detect} + t_{diagnose} + t_{act} + t_{effect}$$

where $t_{delay}$ is any annunciation delay (on-delay), $t_{detect}$ is the time to notice and acknowledge, $t_{diagnose}$ the time to understand the situation, $t_{act}$ the time to carry out the action, and $t_{effect}$ the process lag before the action takes effect. The alarm is workable if $t_{avail} \ge t_{resp}$, which gives the setpoint bounds:

$$x_{normal,max} + \Delta_{noise} + \Delta_{disturbance} \;\le\; SP \;\le\; L_{cons} - \dot{x}\cdot t_{resp}$$

If the bounds cross (the lower exceeds the upper), **no setpoint works**, and the alarm cannot do its job. The remedies are to slow the process, improve the response (procedure, automation), add a faster independent protection, or accept that the alarm is only informative.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" font-family="Arial, sans-serif" font-size="12">
<title>Alarm Setpoint and Operator Response Time Budget (svg_diagram)</title>
<rect width="760" height="350" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Alarm Setpoint and Operator Response Time Budget (svg_diagram)</text>
<line x1="80" y1="270" x2="700" y2="270" stroke="#333333" stroke-width="2" />
<line x1="80" y1="50" x2="80" y2="270" stroke="#333333" stroke-width="2" />
<text x="390" y="312" text-anchor="middle" fill="#111111">Time after alarm annunciation (min)</text>
<text x="20" y="160" text-anchor="middle" fill="#111111" transform="rotate(-90 20 160)">Temperature (deg C)</text>
<line x1="80" y1="86.7" x2="700" y2="86.7" stroke="#b00020" stroke-width="2" />
<text x="700" y="80" text-anchor="end" fill="#b00020">Consequence limit / independent trip 110</text>
<line x1="80" y1="196.7" x2="700" y2="196.7" stroke="#e65100" stroke-width="2" stroke-dasharray="6,4" />
<text x="700" y="190" text-anchor="end" fill="#e65100">Alarm setpoint 95</text>
<line x1="80" y1="233.3" x2="235" y2="233.3" stroke="#2e7d32" stroke-width="2" stroke-dasharray="3,3" />
<text x="90" y="256" fill="#2e7d32">Normal maximum 90</text>
<line x1="80" y1="240.7" x2="622.5" y2="86.7" stroke="#1a56b0" stroke-width="3" />
<text x="350" y="205" fill="#1a56b0" transform="rotate(-15.9 350 205)">Loss of cooling: rise 1.5 deg C/min</text>
<line x1="235" y1="60" x2="235" y2="270" stroke="#555555" stroke-dasharray="4,4" />
<text x="235" y="286" text-anchor="middle" fill="#111111">0: alarm</text>
<line x1="553" y1="60" x2="553" y2="270" stroke="#555555" stroke-dasharray="4,4" />
<text x="553" y="286" text-anchor="middle" fill="#111111">8.2: action effective</text>
<line x1="622.5" y1="60" x2="622.5" y2="270" stroke="#555555" stroke-dasharray="4,4" />
<text x="640" y="286" text-anchor="start" fill="#111111">10: limit if no action</text>
<line x1="235" y1="140" x2="553" y2="140" stroke="#111111" stroke-width="2" />
<text x="394" y="132" text-anchor="middle" fill="#111111">Operator response, about 8.2 min</text>
<text x="394" y="156" text-anchor="middle" fill="#333333">delay + detect + diagnose + act + process effect</text>
<line x1="553" y1="108" x2="622.5" y2="108" stroke="#2e7d32" stroke-width="2" />
<text x="588" y="100" text-anchor="middle" fill="#2e7d32">Margin</text>
<text x="588" y="124" text-anchor="middle" fill="#2e7d32">about 1.8 min</text>
</svg>

**Example: high reactor temperature alarm**

A reactor normally operates up to $90\ °C$. If cooling is lost, the temperature rises at a worst-credible $1.5\ °C/min$. The consequence limit (where an independent trip acts and the batch is lost) is $110\ °C$. Measurement noise is about $\pm 0.75\ °C$, and ordinary disturbances add up to $2\ °C$. The corrective action is to restore cooling water flow, and the response budget is: on-delay $10\ s \approx 0.17$ min, detect/diagnose/act $5$ min, and process effect lag $3$ min, so $t_{resp} \approx 8.2$ min.

Upper bound:

$$SP \le 110 - 1.5 \times 8.2 = 110 - 12.3 = 97.7\ °C$$

Lower bound:

$$SP \ge 90 + 0.75 + 2 = 92.75\ °C$$

A setpoint between roughly $93$ and $97.7\ °C$ is feasible. Choosing $95\ °C$ gives:

$$t_{avail} = \frac{110 - 95}{1.5} = 10\ \text{min}$$

which exceeds $t_{resp} = 8.2$ min by about $1.8$ min of margin.

**Output (interpretation):** The setpoint is not chosen from "10% below the trip" or habit, but from the worst-case rate and the response budget. Consequence severity (batch loss, "Major") together with a response time in the 5 to 20 minute range gives **Medium** priority under the illustrative matrix. Rates, delays, and limits are process specific, and the calculation should use the worst credible case, not the average.

**Deadband (hysteresis)** prevents chatter around the setpoint. The alarm clears only when the signal has moved back by the deadband. A common rule is that the deadband should exceed the peak-to-peak noise, for example:

$$\Delta_{db} \ge 2 \cdot \Delta_{noise} = 2 \times 0.75 = 1.5\ °C$$

and it is often expressed as a percentage of the instrument range, so it scales with the measurement. Too large a deadband delays clearance and can make an alarm appear stuck, so use the smallest value that prevents chatter.

**On-delay and off-delay:**

- An **on-delay** requires the condition to persist before annunciation. It rejects fleeting spikes, and it also delays a real alarm, so include it in $t_{resp}$. Delays are typically seconds for fast signals such as flow and pressure, and longer for slow signals such as temperature and level.
- An **off-delay** holds the alarm briefly after the condition clears, which reduces rapid re-triggering.
- **Filtering** the input can substitute for delay, but too much filtering slows the measured response and hides real events.

**Other alarm types and when to use them:**

| Alarm type | Use | Caution |
| --- | --- | --- |
| **Absolute high / low** | Direct limit violations | Setpoint depends on operating mode |
| **High-high / low-low** | Second level, usually with a stronger consequence | Do not add a second level unless it requires a *different* or more urgent action |
| **Deviation** | PV differs from setpoint (controller tracking) | Suppress during setpoint changes and startup |
| **Rate of change** | Detects fast excursions before absolute limits | Sensitive to noise, filter and delay |
| **Discrepancy / feedback mismatch** | Command versus feedback (valve commanded open but not open) | Allow for travel time |
| **Bad quality / instrument fault** | Signal invalid | Route to maintenance where the operator cannot fix it |
| **Controller output saturation** | Loop cannot control | Verify it is operationally meaningful |

**Multiple thresholds on one variable.** Having "high" and "high-high" both requires justification. A second alarm is warranted only if the operator response, the priority, or the urgency really differs. Otherwise, the extra threshold merely doubles the alarm count on the same event.

### The Master Alarm Database

The result of rationalization is recorded in a **master alarm database (MADB)**, the single authoritative record of the design. It is used to configure the control system, to verify that the running configuration matches the intent, and to support audits and change control.

| Attribute | Description | Example |
| --- | --- | --- |
| **Tag / alarm ID** | Unique identifier | TAH-102 |
| **Description** | Short, operator-friendly text | Reactor R-101 temperature high |
| **Area / unit** | Assignment to an operator position | Reactor area |
| **Alarm type** | High, low, deviation, and so on | High |
| **Limit (setpoint)** | Value and unit | 95 °C |
| **Deadband** | Clearing hysteresis | 1.5 °C |
| **On-delay / off-delay** | Timing | 10 s / 0 s |
| **Priority** | Assigned priority | Medium |
| **Classification** | Class | Product quality |
| **Consequence of inaction** | Documented severity and outcome | Batch loss |
| **Corrective action** | Operator response | Restore cooling water flow (TV-102), confirm temperature falls |
| **Allowable response time** | Maximum time to act | About 10 min |
| **Probable cause** | Diagnosis aids | Cooling valve failure, pump trip |
| **Suppression conditions** | Design suppression logic | Not applicable when the unit is empty |
| **Related protection** | Linked interlocks or SIF | Independent trip at 110 °C |
| **Response owner** | Role responsible | Reactor operator |
| **Test method / interval** | How and when verified | Simulated signal, yearly |
| **Approval / change history** | Who approved what and when | Change record number |
| **Alarm text and response procedure reference** | Link to the guidance shown to the operator | Procedure reference |

**Documentation quality matters.** The most important attribute is the *corrective action*. An alarm whose response cannot be written down concisely is a strong candidate for reclassification or removal.

### Rationalization Techniques and Outcomes

Rationalization uses a repertoire of techniques, roughly in order of preference.

| Technique | What it does | Example |
| --- | --- | --- |
| **Eliminate** | Remove an alarm that fails justification | "Mixer running" alarm on a normal state |
| **Reclassify** | Move to event, alert, status, or maintenance notification | "Phase complete" becomes an event |
| **Automate** | Let control act, and alarm only on failure of the automatic action | Automatic switchover to standby pump, alarm if switchover fails |
| **Merge / consolidate** | Combine alarms with the same cause and action | One "Pump P-101 fault" from several trips |
| **Root-cause only** | Keep the causal alarm, suppress consequences | Pump overload kept, low flow suppressed |
| **Retune** | Adjust limit, deadband, delay, or filtering | Add deadband to stop chatter |
| **Re-prioritize** | Correct priority using the consequence matrix | Move nuisance "high" to "low" |
| **Suppress by design** | Automatically inhibit the alarm while it is not applicable | Low flow alarm inactive when the pump is off |
| **Dynamic (state-based) limits** | Change limits or priority with process state | Different limits during heat-up and hold |
| **Redesign** | Fix the underlying process or instrument problem | Replace a noisy transmitter |

**Suppression categories (ISA-18.2).** Three kinds of suppression are distinguished, and they have very different rules:

| Category | Who / what controls it | Duration | Intent |
| --- | --- | --- | --- |
| **Suppression by design** | Logic, based on process or equipment state, defined during rationalization | Automatic, while the state applies | The alarm is not relevant in this state |
| **Shelving** | The operator temporarily suppresses a nuisance alarm | Time-limited, auto-unshelves, logged | Buy time to fix a temporary problem |
| **Out-of-service** | Maintenance personnel remove an alarm from service | For the maintenance period, under authorization and tracking | Equipment is being repaired or removed |

Suppression by design must be justified in the rationalization record (why the condition is truly not applicable) and tested. Shelving and out-of-service must be visible to operators and reported.

### Rationalization in Batch and Sequential Control

Batch and sequential processes make static alarm limits a poor fit. A pump that is legitimately off between phases has a "low flow" reading that is normal. A reactor heated through a recipe passes through many temperatures. Alarm design for these systems benefits from **state awareness**.

A refresher on the relevant structure: an *equipment phase* in an ISA-88 batch system is a state machine in the PLC (with states such as Idle, Running, Holding, Held, Stopping, Aborting) that performs a minimal task, and a *recipe* supplies its parameters. Alarms should recognize the phase and equipment state.

**State-based alarm design questions:**

- **Is the alarm applicable in each phase?** A low-flow alarm applies only while the transfer phase is Running and the pump has settled.
- **Do limits depend on the recipe?** A temperature alarm limit may track the recipe's setpoint plus a fixed band, rather than an absolute number.
- **What happens during Hold, Stop, and Abort?** Alarms should reflect the new state. During Hold, deviation alarms about a deliberately paused step may be irrelevant, while safety-related alarms must remain.
- **Startup and shutdown.** Conditions that are abnormal in steady operation are expected during startup, so alarms often need a start-up suppression window, with a defined maximum duration.
- **Setpoint changes.** When a recipe step changes the setpoint, a deviation or tracking alarm can trigger falsely. A brief, time-limited suppression or a ramped limit avoids this.
- **Material-dependent limits.** Different products may need different limits, and the recipe or product code selects the alarm attributes.
- **Consequential alarms during a trip.** When a unit-level trip occurs, dozens of downstream alarms are consequences, and suppression by design should show the operator the root cause.

**Caution:** State-based suppression is powerful and dangerous. An alarm suppressed by a faulty state condition is an alarm that is silently missing. Design suppression conditions conservatively (suppress only in states that are *positively confirmed*), include a maximum suppression time where appropriate, keep safety-related alarms outside state-based suppression unless the hazard analysis permits it, and display suppressed alarms on a dedicated list so their status is visible.

### Implementation in the PLC

The following IEC 61131-3 Structured Text examples are illustrative. Timer behavior, data types, and how alarms are passed to the HMI/SCADA differ between platforms, and many platforms provide built-in alarm objects that should be used where available. The examples show the logic that a rationalization record turns into.

#### Alarm Function Block with Deadband, Delays, Suppression, Shelving, and Acknowledgement

The block implements a high alarm with a hysteresis deadband, an on-delay and off-delay, suppression by design, time-limited shelving, out-of-service handling, an ISA-18.2 style acknowledgement state machine, and a chatter counter.

```iecst
TYPE E_AlarmState :
(
    AL_NORMAL       := 0,
    AL_ACTIVE_UNACK := 1,
    AL_ACTIVE_ACK   := 2,
    AL_RTN_UNACK    := 3
);
END_TYPE

FUNCTION_BLOCK FB_AlarmHigh
VAR_INPUT
    pv           : REAL;
    pvValid      : BOOL;                 (* measurement quality *)
    sp           : REAL;                 (* alarm limit from the alarm database *)
    deadband     : REAL;                 (* clearing deadband, engineering units *)
    onDelay      : TIME := T#2S;
    offDelay     : TIME := T#0S;
    applicable   : BOOL := TRUE;         (* suppression-by-design condition, TRUE = alarm relevant *)
    shelveReq    : BOOL;                 (* operator shelve request *)
    shelveMax    : TIME := T#8H;         (* maximum shelve time *)
    outOfService : BOOL;                 (* maintenance out-of-service, controlled *)
    ack          : BOOL;                 (* operator acknowledge *)
    chatterLimit : UINT := 3;            (* activations per 60 s window that mean chattering *)
END_VAR
VAR_OUTPUT
    state       : E_AlarmState := AL_NORMAL;
    annunciate  : BOOL;                  (* alarm is active and not suppressed *)
    shelved     : BOOL;
    suppressed  : BOOL;                  (* suppressed by design or out of service *)
    chattering  : BOOL;
    badPV       : BOOL;                  (* raise the instrument-fault alarm from this *)
    activations : UDINT;                 (* total activation count for KPI reporting *)
END_VAR
VAR
    beyond      : BOOL;                  (* hysteresis state of the raw condition *)
    cond        : BOOL;
    tonOn       : TON;
    tofOff      : TOF;
    tonShelve   : TON;
    tonWindow   : TON;
    rtAnn       : R_TRIG;
    rtAck       : R_TRIG;
    windowCount : UINT;
END_VAR

badPV := NOT pvValid;

(* 1. Hysteresis on the raw condition; hold the last state on bad quality,
      because the bad-quality condition is alarmed separately *)
IF pvValid THEN
    IF pv >= sp THEN
        beyond := TRUE;
    ELSIF pv < (sp - deadband) THEN
        beyond := FALSE;
    END_IF;
END_IF;

(* 2. On-delay rejects fleeting spikes; off-delay reduces rapid re-triggering *)
tonOn(IN := beyond, PT := onDelay);
tofOff(IN := tonOn.Q, PT := offDelay);
cond := tofOff.Q;

(* 3. Suppression: shelving expires automatically *)
tonShelve(IN := shelveReq, PT := shelveMax);
shelved    := shelveReq AND NOT tonShelve.Q;
suppressed := (NOT applicable) OR outOfService;
annunciate := cond AND NOT shelved AND NOT suppressed;

(* 4. Acknowledgement state machine *)
rtAnn(CLK := annunciate);
rtAck(CLK := ack);

CASE state OF
    AL_NORMAL:
        IF annunciate THEN state := AL_ACTIVE_UNACK; END_IF;
    AL_ACTIVE_UNACK:
        IF rtAck.Q THEN
            state := AL_ACTIVE_ACK;
        ELSIF NOT annunciate THEN
            state := AL_RTN_UNACK;
        END_IF;
    AL_ACTIVE_ACK:
        IF NOT annunciate THEN state := AL_NORMAL; END_IF;
    AL_RTN_UNACK:
        IF annunciate THEN
            state := AL_ACTIVE_UNACK;
        ELSIF rtAck.Q THEN
            state := AL_NORMAL;
        END_IF;
END_CASE;

(* 5. Activation count and chatter detection over fixed 60 s windows *)
IF rtAnn.Q THEN
    activations := activations + 1;
    windowCount := windowCount + 1;
END_IF;

tonWindow(IN := NOT tonWindow.Q, PT := T#60S);   (* self-restarting window timer *)
IF tonWindow.Q THEN
    chattering  := (windowCount >= chatterLimit);
    windowCount := 0;
END_IF;
END_FUNCTION_BLOCK
```

**Output (expected behavior):** With `sp = 95`, `deadband = 1.5`, and `onDelay = T#10S`, a temperature that reaches $95\ °C$ and stays there for 10 s moves the alarm to `AL_ACTIVE_UNACK`. An acknowledgement moves it to `AL_ACTIVE_ACK`. The alarm does not clear until the temperature falls below $93.5\ °C$, and it then returns to normal (or to `AL_RTN_UNACK` if it was never acknowledged). A noise spike shorter than 10 s produces no annunciation. If `applicable` is FALSE, or the alarm is shelved or out of service, `annunciate` stays FALSE. Shelving lapses automatically after `shelveMax`. If the alarm activates three or more times within a 60 s window, `chattering` is set, which flags it for remediation.

Notes on the example: the fixed 60 s window can miss a burst that straddles two windows, so it approximates the standard definition of chattering, and a sliding window or platform alarm statistics are more precise. The state machine is simplified. Real systems add latching alarms, repeat annunciation, and separate indications for each suppression type. Where the platform's native alarm objects provide these, use them and drive their attributes from the master alarm database.

#### State-Based Alarm Limits in a Batch Unit

This snippet applies the block above with a recipe-tracking limit and design suppression. The alarm is applicable only when the unit holds product and a phase is active, and it is briefly suppressed after each setpoint change to avoid false alarms during a deliberate step.

```iecst
VAR
    alTempHigh       : FB_AlarmHigh;
    tofSpChange      : TOF;
    prevSetpoint     : REAL;
    spChanged        : BOOL;
    setpointStepping : BOOL;
    tempAlarmApplic  : BOOL;
END_VAR

(* Detect a recipe setpoint change and hold suppression for a settling time *)
spChanged    := (recipeActive.tempSet.value <> prevSetpoint);
prevSetpoint := recipeActive.tempSet.value;
tofSpChange(IN := spChanged, PT := T#5M);
setpointStepping := tofSpChange.Q;

(* Applicable only when product is present, a phase is active, and no setpoint step is settling.
   Suppression conditions come from the rationalization record and are positively confirmed. *)
tempAlarmApplic := unitHasProduct
                   AND (phaseState <> ST_IDLE)
                   AND NOT setpointStepping;

alTempHigh(
    pv         := reactorTemp_C,
    pvValid    := reactorTempGood,
    sp         := recipeActive.tempSet.value + 5.0,   (* band defined in the alarm record *)
    deadband   := 1.5,
    onDelay    := T#10S,
    applicable := tempAlarmApplic,
    shelveReq  := hmiShelveTempHigh,
    ack        := hmiAckTempHigh);
```

**Output (expected behavior):** When a recipe step lowers the setpoint (for example from $90\ °C$ to $60\ °C$ for a cooling step), the alarm limit drops with it. Without the settling suppression, the reactor (still near $90\ °C$) would immediately exceed the new limit and raise a false alarm. The suppression lasts five minutes after the change, so the process has time to cool. A separate alarm (for example, a maximum-time-in-step or an absolute limit that is never suppressed) should guard against the reactor failing to cool at all. An absolute high limit and the independent trip stay active regardless of this state logic.

### Worked Rationalization Example

The table shows an illustrative review of candidate alarms for a mixing vessel with a feed pump. It is an example of the reasoning, and real outcomes depend on the site's philosophy and the process.

| Candidate alarm | Decision | Rationale and resulting design | Priority |
| --- | --- | --- | --- |
| **LAH-101 level high (85%)** | Keep | Overflow if feed continues. Operator stops feed pump and closes feed valve. About 8 min available at worst fill rate | Medium |
| **LAHH-101 level high-high (95%)** | Keep as trip status | Independent safety trip closes the feed valve. Operator must know it has tripped and investigate. Handled as a safety-related class | High |
| **TAH-102 temperature high (95 °C)** | Keep, retune | Limit computed from rate and response time (see the earlier calculation), with deadband and 10 s on-delay | Medium |
| **Agitator M-101 running** | Reclassify | A normal state. Shown as status and logged as an event | None (event) |
| **Agitator M-101 overload** | Keep | Requires action (reset and inspect). Root cause of several downstream alarms | Medium |
| **Agitator M-101 trip** | Suppress by design | Consequence of overload, shown in the alarm summary as a linked indication only | None |
| **Low agitator speed deviation** | Make state-based | Applicable only when the agitator is commanded on and after a 15 s settling time | Low |
| **FIT-103 low flow during charge** | Make state-based | Applicable only in the charge phase with the pump running and settled | Medium |
| **Pump P-101 failed to start (command versus feedback)** | Keep | Real failure with defined response (start standby pump). Timeout matches contactor response | Medium |
| **PIT-104 bad quality (wire break)** | Keep, reclassify response | An instrument fault. Operator switches to manual or a redundant signal per procedure, and maintenance is notified. Downstream alarms from this signal are suppressed while bad | Low |
| **Batch phase complete** | Reclassify | A prompt or event, not an abnormal condition | None (alert/event) |
| **Door switch on panel open** | Reclassify | Maintenance notification, not an operator response | None |

**Output (interpretation):** Of 12 candidate alarms, seven remain as alarms with a documented purpose and response. The rest are reclassified, suppressed by design, or made state-based. The resulting priority mix (few high, some medium, some low) can then be compared against the philosophy's distribution guide, and adjusted if it drifts toward priority inflation.

### After the Review: Implementation and Sustainment

**Implementation:**

- Update the control system configuration to match the master alarm database, and *verify* that the running configuration equals the approved database (an automated comparison is preferred).
- Update alarm text so it is clear and action-oriented, and link each alarm to its response guidance.
- Update displays so alarm information, suppression status, and shelved alarms are visible.
- Test changed alarms, including state-based logic, timing, and priority.
- Train operators on the changes and the rationale, since alarms that change without explanation erode trust.

**Monitoring and continuous improvement:**

- Track the metrics listed earlier on a regular schedule (at least monthly), with a report per operator position.
- Run a **bad actor analysis**: rank alarms by frequency, duration, or contribution. A small number of alarms usually accounts for a large share, and each gets a root cause investigation.
- Investigate alarm floods after each upset. Identify the initiating event, the alarms that were useful, and the alarms that were consequential.
- Review shelved and out-of-service alarms, and stale alarms.
- Feed lessons from incidents back into rationalization.

**Management of change:** Every alarm attribute change (limit, priority, deadband, suppression) goes through a change process whose rigor depends on the alarm's class. Safety-related alarms require approval consistent with the hazard analysis. Unauthorized "quick fixes" (raising a limit to stop nuisance alarms without analysis) are among the most common causes of alarm system decay.

**Periodic audit:** Compare the running system to the master alarm database, sample the documented responses against actual operator behavior, and re-run rationalization on areas where the process or the operating mode has changed.

### Common Pitfalls

- **Rationalizing without operators.** Alarms designed without the people who respond miss real operating conditions.
- **Priority inflation.** Assigning "high" to anything important-sounding destroys the meaning of priority. Use the consequence and response-time matrix.
- **Ignoring response time.** A limit set without a time budget may leave the operator seconds to act.
- **Fixing symptoms only.** Raising a limit to silence a nuisance alarm hides a real process or instrument problem.
- **Removing alarms that are protection layers.** An alarm credited in a hazard analysis is safety-related and cannot be removed casually.
- **Undefined responses.** Alarms with no documented corrective action generate confusion and delay.
- **Unsafe state-based suppression.** Suppressing on a faulty or unverified state condition can silence real hazards. Suppress only on confirmed states and keep suppressed alarms visible.
- **Alarm on every consequence.** A trip should produce one clear root-cause alarm, not fifty.
- **Alarming on instruments the operator cannot influence.** Route them to maintenance.
- **Static limits in dynamic processes.** In batch operations, fixed limits misfire across phases.
- **No deadband or delay.** Signals with noise chatter around the limit.
- **Excessive shelving.** Shelving is meant to be temporary, and heavy use points to unresolved nuisance alarms.
- **Configuration drift.** The running configuration diverging from the master alarm database over time.
- **Treating rationalization as a one-time project.** Without monitoring and change control, the alarm system decays again.
- **Unclear alarm text.** Text that does not tell the operator what is wrong and what to do.

**Key Points**

- An alarm signals an **abnormal condition that requires an operator response**. Events, status, prompts, and maintenance notices are not alarms.
- Rationalization decides, alarm by alarm, whether an alarm should exist and what its **priority, class, limit, deadband, delays, consequence, corrective action, and response time** are, and records the result in a **master alarm database**.
- The **justification test** asks: abnormal, actionable, documented response, real consequence, unique, and enough time.
- **Priority** derives from consequence severity and allowable response time, using a small number of levels. A skewed distribution (many high priorities) signals priority inflation.
- **Setpoints** must satisfy both bounds: above normal operation plus noise, and below the consequence limit minus (rate multiplied by the total response time). If no feasible setpoint exists, redesign or automate.
- Use **deadband, on-delay, off-delay, and filtering** to prevent chattering and fleeting alarms, and include delays in the response-time budget.
- Preferred remedies, in order, include eliminating, reclassifying, automating, merging or keeping only the root cause, retuning, and state-based suppression.
- In **batch and sequential control**, alarms should be aware of phase, equipment state, recipe setpoints, and setpoint changes. Suppress only on positively confirmed states, and keep safety-related alarms outside routine suppression.
- **Suppression by design, shelving, and out-of-service** are distinct mechanisms with different controls, and all must be visible and tracked.
- Standard PLC alarms are not safety functions. Alarms credited as protection layers are safety-related and need controlled change management.
- Sustain the result with **KPIs, bad actor analysis, management of change, configuration verification, and periodic audit**. Benchmarks are guidance, so confirm targets against the site alarm philosophy and current standards.

**Conclusion**

Alarm rationalization turns an accumulated list of signals into a designed system in which every alarm has a purpose, a priority based on consequence, a limit that gives the operator time to act, and a documented response. The work is as much about removing, reclassifying, and automating as about tuning, and it depends on the combined knowledge of operations, process, control, and safety personnel. In batch and sequential systems, adding awareness of phase, equipment state, and recipe context makes alarms relevant to what the process is actually doing, provided suppression is designed conservatively and kept visible. The lasting benefit comes from treating the master alarm database as a controlled document, measuring alarm performance continuously, and revisiting the design whenever the process, the equipment, or the operating experience changes.

**Related Topics**

- Alarm philosophy development and alarm management lifecycle (ANSI/ISA-18.2, IEC 62682)
- Alarm performance monitoring, KPIs, and bad actor analysis
- Alarm flood analysis and consequential alarm suppression
- Shelving, suppression by design, and out-of-service management
- Layers of protection analysis and alarms as independent protection layers
- Safety instrumented systems and the boundary between alarms and trips (IEC 61511)
- Interlocks and permissives design
- Phase logic and state models for batch equipment
- Recipe-driven parameters and dynamic alarm limits
- High-performance HMI design and alarm display principles (ISA-101)
- Operator response modeling and human factors in control rooms
- Management of change and configuration verification for alarm databases