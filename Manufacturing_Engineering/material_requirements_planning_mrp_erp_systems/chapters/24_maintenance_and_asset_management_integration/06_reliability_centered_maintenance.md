## Reliability Centered Maintenance

### Overview

Reliability Centered Maintenance (RCM) is a structured analytical methodology for determining the optimal maintenance strategy for each asset based on its specific failure modes, consequences, and criticality — rather than applying uniform maintenance policies across an equipment fleet. Originally developed in the commercial aviation industry and formalized under standards such as SAE JA1011, RCM provides the analytical foundation that determines which assets should receive preventive maintenance, predictive maintenance, or run-to-failure treatment, directly informing the maintenance strategy decisions covered in PM/PdM/CM planning.

### Core Concepts

**Failure Mode**

The specific manner in which an asset or component fails to perform its intended function (e.g., "bearing seizes due to lubrication breakdown").

**Failure Mode and Effects Analysis (FMEA)**

A structured technique identifying potential failure modes, their causes, effects, and severity, forming the analytical foundation of RCM.

**Functional Failure**

The inability of an asset to fulfill a specified function to a desired standard of performance — RCM analysis begins by defining functions and functional failures before examining failure modes.

**Failure Consequence Categories**

RCM classifies failure consequences into distinct categories that determine appropriate maintenance response:

- **Hidden failure** — not evident to operators during normal duties (e.g., a backup safety device)
- **Safety/environmental consequence** — failure could cause injury or environmental harm
- **Operational consequence** — failure affects production, output, or operating costs
- **Non-operational consequence** — failure has only direct repair cost, no broader operational impact

**P-F Curve**

A conceptual model showing asset condition degrading from a Potential failure point (P, where degradation becomes detectable) to Functional failure (F, where the asset can no longer perform its function), with the P-F interval determining feasibility of condition-based (predictive) maintenance.

### RCM Decision Logic

```mermaid
flowchart TD
    A[Define Asset Function] --> B[Identify Functional Failures]
    B --> C[Identify Failure Modes - FMEA]
    C --> D[Assess Failure Effects]
    D --> E{Failure Consequence Category}
    E -->|Hidden Failure| F{Is a Failure-Finding Task Feasible?}
    E -->|Safety/Environmental| G{Is a Task Feasible That Reduces Risk to Acceptable Level?}
    E -->|Operational| H{Is Task Cost-Effective vs. Consequence Cost?}
    E -->|Non-Operational| I{Is Task Cost-Effective vs. Repair Cost?}
    F -->|Yes| J[Scheduled Failure-Finding Task]
    F -->|No| K[Redesign Required]
    G -->|Yes| L{Condition-Based Task Feasible?}
    H -->|Yes| L
    I -->|Yes| L
    L -->|Yes, Detectable P-F Interval| M[Predictive/Condition-Based Maintenance]
    L -->|No, but Age-Related Wearout| N[Scheduled Preventive Maintenance]
    L -->|No Applicable Task| O[Run-to-Failure / Redesign Consideration]
    G -->|No Feasible Task| K
```

### The Seven RCM Questions (SAE JA1011)

RCM analysis is structured around answering seven questions for each significant asset/system:

1. What are the functions and associated performance standards of the asset?
2. In what ways can it fail to fulfill its functions (functional failures)?
3. What causes each functional failure (failure modes)?
4. What happens when each failure occurs (failure effects)?
5. In what way does each failure matter (failure consequences)?
6. What can be done to predict or prevent each failure (proactive tasks)?
7. What should be done if a suitable proactive task cannot be found (default actions)?

### Maintenance Task Selection Outcomes

| Task Type | When Applicable | Example |
| --- | --- | --- |
| Condition-Based (Predictive) | Detectable P-F interval exists, cost-effective to monitor | Vibration monitoring on rotating equipment |
| Scheduled Restoration | Age-related wearout pattern identified, restoration is effective and cost-justified | Overhaul at fixed interval based on known wear life |
| Scheduled Discard | Component has a defined safe-life limit | Replace seal at fixed interval regardless of condition |
| Failure-Finding | Hidden failure, periodic function test feasible | Test emergency stop circuit monthly |
| Run-to-Failure | No consequence-justified proactive task exists | Replace inexpensive indicator lamp only upon failure |
| Redesign | No task adequately reduces risk to acceptable level | Modify safety-critical component design |

### Integration with EAM/CMMS and ERP

- **Asset Criticality Ranking** — RCM analysis output populates the criticality classification field on the equipment master, which downstream drives spare parts inventory policy (insurance spares vs. standard reorder point) and maintenance priority default
- **Maintenance Plan Generation** — Task selection outcomes (condition-based, scheduled restoration, scheduled discard) directly determine which maintenance plan type is configured in the EAM/CMMS for each asset — feeding the PM/PdM scheduling engine
- **Failure Mode Coding** — RCM-derived failure modes populate the downtime/notification reason code taxonomy, ensuring downtime data capture aligns with the analytical framework used to justify maintenance strategy
- **Spare Parts Criticality** — Failure consequence severity from RCM directly informs which spare parts are classified as Class A insurance spares versus standard-managed inventory

### Example: RCM Analysis Applied

**Asset:** Cooling fan on a critical control cabinet

**Function:** Maintain cabinet temperature below 40°C to prevent electronics failure

**Functional Failure:** Fan fails to circulate sufficient airflow

**Failure Mode:** Bearing wear leading to fan seizure

**Failure Effect:** Cabinet overheats; PLC controlling the production line faults; unplanned line stop

**Consequence Category:** Operational (significant production impact, no direct safety risk)

**Task Feasibility Assessment:** Bearing wear exhibits a detectable P-F interval via vibration/temperature trending → condition-based task is feasible and cost-effective given the operational consequence severity

**Selected Task:** Predictive maintenance — quarterly vibration check plus continuous cabinet temperature monitoring with alert threshold

This RCM outcome directly generates: a PdM sensor/monitoring requirement, a criticality flag on the fan's spare part (justifying stocking a spare fan assembly despite low usage frequency), and a failure mode code for downtime tracking.

### Key Points

- RCM is a function-first methodology — it begins with what the asset must *do*, not with the asset itself, which prevents over-maintaining components that don't affect critical functions
- Not all failures justify a proactive task; RCM explicitly validates run-to-failure as a legitimate, deliberate outcome for low-consequence failures, avoiding maintenance over-investment
- Hidden failures require distinct treatment (failure-finding tasks) since their consequence is only realized in combination with a second, triggering failure (e.g., a backup pump failing silently, then being unavailable when the primary pump fails)
- RCM output is the analytical justification layer beneath PM/PdM/CM strategy assignment — it explains *why* an asset receives a particular maintenance policy rather than treating the policy as a default
- Full RCM analysis is resource-intensive; many organizations apply "RCM-lite" or "streamlined RCM" approaches focusing rigorous analysis on high-criticality assets only, defaulting lower-criticality assets to simpler classification schemes

[Inference] The degree of formality (full SAE JA1011-compliant RCM vs. streamlined/informal criticality workshops) varies significantly by industry and regulatory context; aviation and nuclear sectors typically mandate more rigorous documentation than general manufacturing.

### Related Topics

- Failure Mode and Effects Analysis (FMEA) Methodology
- P-F Curve and Predictive Maintenance Feasibility
- Preventive, Predictive, and Corrective Maintenance Strategy
- Spare Parts Criticality Classification and Insurance Spares
- Asset Criticality Ranking Frameworks
- Root Cause Analysis (RCA) for Recurring Failures