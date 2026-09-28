## Fault Tree Analysis


### Overview

Fault Tree Analysis (FTA) is a deductive, top-down reliability analysis technique that starts from a specific undesired system-level event (the "top event," typically a critical failure or hazard) and systematically works backward to identify the combinations of lower-level component failures, human errors, and environmental conditions that could cause it. Where Failure Mode and Effects Analysis works inductively — bottom-up, from individual component failure modes forward to their effects — Fault Tree Analysis works in the opposite direction, making the two techniques natural complements within a comprehensive reliability engineering program.

### Key Points

- FTA begins with a defined **top event** (an undesired outcome, such as "complete pump system failure" or "unplanned reactor shutdown") and constructs a logical tree of contributing causes beneath it.
- The tree is built using standard **logic gates** — principally **AND gates** (all inputs must occur for the output to occur) and **OR gates** (any single input is sufficient for the output to occur) — connecting intermediate events down to **basic events** (individual component failures or root causes) at the tree's lowest level.
- FTA can be evaluated **qualitatively** (identifying which combinations of basic events, called **cut sets**, can cause the top event) or **quantitatively** (calculating the top event's probability from the probabilities of basic events, given known failure rates).
- The **Minimal Cut Set** — the smallest combination of basic events that together are sufficient to cause the top event — is a central analytical output, directly highlighting the most efficient points for risk-reduction intervention.

### Constructing a Fault Tree

**Key Points**

- **Step 1 — Define the top event**: precisely specify the undesired outcome being analyzed, at an appropriate level of system abstraction.
- **Step 2 — Identify immediate, necessary, and sufficient causes**: determine what combination of intermediate failures or conditions would directly produce the top event.
- **Step 3 — Connect via logic gates**: represent whether the immediate causes must all occur together (AND gate) or whether any single one is sufficient (OR gate) to produce the level above.
- **Step 4 — Decompose further**: repeat the process for each intermediate event, continuing to decompose downward until reaching **basic events** — individual component failures, human errors, or external conditions that are not further decomposed within the analysis.
- **Step 5 — Evaluate the tree**: perform qualitative (cut set identification) and/or quantitative (probability calculation) analysis.

### Fault Tree Logic Gates

| Gate | Symbol Meaning | Output Occurs When | Probability Calculation (independent events) |
| --- | --- | --- | --- |
| AND | All inputs required | Every input event occurs | $P(\text{output}) = P(A) \times P(B) \times \dots$ |
| OR | Any input sufficient | At least one input event occurs | $P(\text{output}) = 1 - \prod_i(1 - P(i))$ |

**Key Points**

- An **AND gate** represents redundancy in the system being analyzed from a failure perspective: if a top event requires two independent failures to occur simultaneously (e.g., a primary system fails AND its backup also fails), this indicates a more robust, lower-probability failure path.
- An **OR gate** represents a lack of redundancy: if any single one of several possible causes is sufficient to produce the top event, the system has multiple independent vulnerabilities, each capable of triggering the undesired outcome on its own.
- The overall probability of the top event is highly sensitive to whether contributing paths are connected via AND versus OR logic — a system dominated by OR-gate logic (many single points of failure) will generally have a substantially higher top-event probability than one dominated by AND-gate logic (requiring multiple simultaneous failures), all else being equal.

### Example Fault Tree: Pump System Failure

```mermaid
flowchart TD
    A["Top Event: Complete Loss of Pumping Capacity (svg_diagram)"] -->|AND gate| B["Primary Pump Fails (svg_diagram)"]
    A -->|AND gate| C["Backup Pump Fails to Start (svg_diagram)"]
    B -->|OR gate| D[Bearing Seizure]
    B -->|OR gate| E[Motor Winding Failure]
    B -->|OR gate| F[Impeller Damage]
    C -->|OR gate| G[Backup Motor Failure]
    C -->|OR gate| H[Control System Fails to Signal Startup]
    C -->|OR gate| I[Backup Pump Not Maintained/Available]
```

**Key Points**

- In this illustrative structure, the top event requires *both* the primary pump to fail *and* the backup pump to fail to start — an AND gate reflecting the redundancy designed into the system.
- Beneath each of those two branches, an OR gate connects several independent basic events, any one of which is sufficient to cause that branch's failure — reflecting that each pump itself has multiple distinct, non-redundant failure modes.
- This structure directly illustrates why redundancy (the AND gate at the top) is a powerful reliability design principle, while simultaneously showing that redundancy's benefit is undermined if the backup system's own failure modes (the OR-gate branch beneath it) are not also independently addressed — for instance, "Backup Pump Not Maintained/Available" is a basic event that could just as easily result from an organizational/process failure as a technical one.

### Quantitative Fault Tree Evaluation

**Key Points**

- Given known or estimated failure probabilities for each basic event (often derived from the failure rate / MTBF analysis and bathtub-curve-informed reliability modeling discussed elsewhere in this curriculum), the top event probability can be calculated by propagating probabilities up through the tree's logic gates.
- This calculation assumes the basic events are statistically **independent**; when basic events share common underlying causes (a condition termed a **common cause failure**, e.g., both primary and backup pumps failing due to the same contaminated lubricant batch or the same power supply interruption), naive independent-probability calculation will substantially underestimate the true top event probability — specialized common-cause-failure modeling techniques exist specifically to address this limitation.

**Example**

```python
def calculate_and_gate_probability(input_probabilities):
    """AND gate: probability all input events occur (assuming independence)."""
    result = 1.0
    for p in input_probabilities:
        result *= p
    return result

def calculate_or_gate_probability(input_probabilities):
    """OR gate: probability at least one input event occurs (assuming independence)."""
    prob_none_occur = 1.0
    for p in input_probabilities:
        prob_none_occur *= (1 - p)
    return 1 - prob_none_occur

# Basic event probabilities (illustrative annual failure probabilities)
p_bearing_seizure = 0.02
p_motor_winding_failure = 0.015
p_impeller_damage = 0.01

p_backup_motor_failure = 0.02
p_control_signal_failure = 0.01
p_backup_not_available = 0.03

# Primary pump failure: OR gate over its basic events
p_primary_pump_fails = calculate_or_gate_probability(
    [p_bearing_seizure, p_motor_winding_failure, p_impeller_damage]
)

# Backup pump fails to start: OR gate over its basic events
p_backup_fails_to_start = calculate_or_gate_probability(
    [p_backup_motor_failure, p_control_signal_failure, p_backup_not_available]
)

# Top event: AND gate (both primary AND backup must fail)
p_top_event = calculate_and_gate_probability([p_primary_pump_fails, p_backup_fails_to_start])

print(f"P(Primary pump fails) = {p_primary_pump_fails:.4f}")
print(f"P(Backup fails to start) = {p_backup_fails_to_start:.4f}")
print(f"P(Complete loss of pumping capacity) = {p_top_event:.6f}")
```

### Minimal Cut Sets

**Key Points**

- A **cut set** is any combination of basic events that, if they all occur, is sufficient to cause the top event; a **minimal cut set** is a cut set that contains no smaller subset which is itself also sufficient — it represents the smallest, most "efficient" combination of failures leading to the top event.
- Identifying minimal cut sets is a central qualitative output of fault tree analysis, since it directly reveals **single points of failure** (minimal cut sets of size one — a single basic event whose occurrence alone is sufficient to cause the top event) as the highest-priority candidates for risk-reduction investment, including targeted predictive maintenance monitoring.
- In the pump example above, each individual basic event beneath the primary pump's OR gate (e.g., "Bearing Seizure" alone) is *not* by itself a cut set for the overall top event, since the AND gate above it requires the backup to also fail — but each combination of one primary-pump basic event together with one backup-pump basic event (e.g., "Bearing Seizure" AND "Backup Motor Failure") does constitute a minimal cut set of size two for the top event.

### FTA vs. FMEA — Complementary Directions of Analysis

| Property | Fault Tree Analysis (FTA) | Failure Mode and Effects Analysis (FMEA) |
| --- | --- | --- |
| Analysis direction | Top-down (deductive): from undesired event to causes | Bottom-up (inductive): from failure mode to effects |
| Primary question | "What combinations of failures could cause this specific bad outcome?" | "What are all the ways this component could fail, and what happens?" |
| Best suited for | Analyzing a specific, well-defined critical event or hazard | Systematically cataloging all failure modes across a system |
| Key output | Minimal cut sets, top event probability | Risk Priority Number (RPN) per failure mode |
| Typical combined use | Often applied to top-priority failure modes/events identified by FMEA, for deeper causal analysis | Provides the systematic failure-mode inventory that can seed FTA's top events |

### FTA's Relevance to Predictive Maintenance

**Key Points**

- Fault trees make explicit which basic events (component failure modes) are the most consequential contributors to a critical system-level failure, directly informing where predictive maintenance sensing and RUL-forecasting investment will have the greatest system-level risk-reduction impact, rather than treating all monitorable components as equally important in isolation.
- A basic event identified as part of a minimal cut set of size one (a single point of failure) is a particularly strong candidate for predictive maintenance investment, since successfully forecasting and preventing that single failure mode directly and substantially reduces the overall top event probability.
- Quantitative FTA, combined with condition-monitoring-derived, individually-forecasted failure probabilities (rather than static historical basic-event probabilities), allows the top event probability itself to be dynamically updated in near-real-time as component health degrades — an advanced integration point between classical reliability engineering and modern predictive maintenance data streams. [Inference: the practical maturity and prevalence of this specific dynamic FTA/PdM integration varies considerably across industries and organizations, and should not be assumed to be a universally standard practice.]

### Common Pitfalls

- Assuming independence between basic events when common-cause failure mechanisms are actually present (shared power supply, shared environmental exposure, shared maintenance error), leading to a substantially underestimated top event probability.
- Constructing an incomplete fault tree that omits relevant human-error or organizational/process basic events (e.g., "Backup Pump Not Maintained"), focusing exclusively on technical/mechanical failure modes and thereby missing important real-world contributing factors.
- Failing to identify minimal cut sets of size one (single points of failure) due to an overly coarse or incomplete tree structure, missing the most critical risk-reduction opportunities the analysis is specifically designed to reveal.
- Treating FTA and FMEA as redundant or interchangeable techniques rather than recognizing their complementary top-down/bottom-up analytical directions, potentially missing insights that only the combined application of both would reveal.

**Related Topics**

- Failure Mode and Effects Analysis
- Reliability Centered Maintenance Principles
- Bathtub Curve and Failure Rate Analysis
- Common Cause Failure Analysis and Redundancy Design
- Root Cause Analysis Techniques
- Mean Time Between Failures and Mean Time To Repair
- Common Failure Mechanisms in Rotating Machinery (Bearings, Gears, Shafts)