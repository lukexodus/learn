## Root Cause Analysis Across Module Boundaries


### Overview

Root cause analysis (RCA) across module boundaries is the systematic process of tracing an observed system-level failure back to its originating cause, when that cause may lie in a module far removed — architecturally or temporally — from where the failure was first observed. This is the analytical discipline that consumes the outputs of the preceding topics in this chapter: health monitoring data collection supplies the raw signals, fault isolation techniques determine how far a fault's symptoms propagated before containment, and built-in self-test supplies module-internal evidence — but none of these individually answer "why did this actually happen," which requires deliberately reasoning across the boundaries between them.

### Why Cross-Boundary RCA Is Structurally Difficult

In a modular system, the module where a failure is *observed* is frequently not the module where the failure *originated*, because fault isolation (by design) contains and transforms a fault as it propagates — a downstream module's degraded-mode entry is often the first visible symptom of a failure that actually began several modules upstream.

```mermaid
flowchart LR
    A[Module A - Actual Fault Origin] -->|Fault Propagates as Stale/Invalid Data| B[Module B - Detects Staleness, Enters Degraded Mode]
    B -->|Degraded Output| C[Module C - Observes Unexpected Behavior, Alerts Operator]
    C -.->|Naive Investigation Starts Here| D[Misdirected Root Cause Search]
    A -.->|Correct Investigation Must Trace Back Here| E[Actual Root Cause]
```

The operator or engineer typically first observes the symptom at C, the outermost visible layer — but a naive investigation anchored there risks treating C's local behavior as the defect, when C is in fact behaving exactly as designed given the degraded input it received from B. Effective cross-boundary RCA requires deliberately tracing backward through this propagation chain rather than stopping at the first module where anomalous behavior became visible.

### The Five Whys Adapted to Modular Systems

The "five whys" technique — repeatedly asking why an observed condition occurred until reaching a root cause — is a useful discipline for cross-boundary tracing specifically because each "why" typically crosses one module boundary in a modular system, making the technique's structure map naturally onto the architecture:

```mermaid
flowchart TD
    A["Why did the robot stop unexpectedly?"] --> B["Because Module C entered emergency stop"]
    B --> C["Why did Module C enter emergency stop?"]
    C --> D["Because it received a stale pose estimate from Module B"]
    D --> E["Why was Module B's pose estimate stale?"]
    E --> F["Because Module A stopped publishing sensor data"]
    F --> G["Why did Module A stop publishing?"]
    G --> H["Because a firmware watchdog reset was triggered by a memory fault"]
```

Each transition in this chain corresponds to a module boundary crossing, and the chain terminates only when the answer no longer points to another module's externally-observable behavior but to an actual originating defect (here, a firmware memory fault) — stopping the chain prematurely at any intermediate module (e.g., concluding "Module C's emergency stop logic is the problem") produces a technically true but practically unhelpful finding, since fixing C's response to stale data would not address why the data went stale in the first place.

### Correlating Health Monitoring Data Across the Propagation Chain

Executing this cross-boundary tracing in practice depends directly on the synchronized timestamping and correlation infrastructure described under health monitoring and diagnostic data collection: without a common timeline across modules, the "why" chain above cannot be empirically verified, only hypothesized.

```python
def reconstruct_fault_propagation_chain(incident_timestamp, correlation_id):
    # Query every module's health status in a window preceding the incident,
    # using the synchronized timestamp base established by monitoring infra
    window_start = incident_timestamp - timedelta(seconds=30)
    all_module_status = query_health_history(
        start=window_start,
        end=incident_timestamp,
        correlation_id=correlation_id
    )
    # Order by earliest onset of ANY non-healthy status, not by observation order
    chain = sorted(
        [s for s in all_module_status if s.overall_status != HealthStatus.HEALTHY],
        key=lambda s: s.timestamp
    )
    return chain
```

Ordering by **earliest onset of degraded status**, rather than by the order in which anomalies were reported or escalated to an operator, is the specific technique that lets this reconstruction surface the true originating module — a downstream module's alert may reach a human operator's attention first (because it's the one configured to page on-call), while an upstream module's degraded status, timestamped earlier, is the one that actually explains it.

### Distinguishing Root Cause From Contributing Factors and Symptoms

Cross-boundary RCA should explicitly categorize findings into three tiers, since conflating them leads to fixes that address the wrong layer:

| Category | Definition | Example |
| --- | --- | --- |
| Root cause | The originating defect whose correction prevents recurrence | Firmware memory fault triggering a watchdog reset |
| Contributing factor | A condition that worsened impact or delayed detection, without being the origin | No staleness timeout configured on the pose consumer, extending the propagation window |
| Symptom | An observed effect of the root cause, not itself the defect | The robot's emergency stop and operator alert |

A thorough RCA report distinguishes all three explicitly: fixing only the symptom (e.g., tuning the emergency stop logic) leaves the actual root cause (the firmware memory fault) unaddressed and likely to recur; but identifying only the root cause while ignoring contributing factors (the missing staleness timeout) misses an opportunity to reduce future propagation distance even when some root cause eventually does recur.

### Fault Injection as a Root Cause Verification Technique

A hypothesized root cause derived from log correlation remains a hypothesis until independently verified — the strongest verification technique available in a modular system is deliberately reproducing the hypothesized originating fault in isolation and confirming the same downstream propagation chain results:

```mermaid
flowchart TD
    A[Hypothesized Root Cause from Log Correlation] --> B[Reproduce Fault in Isolation - SIL/HIL Environment]
    B --> C{Same Downstream Propagation Chain Observed?}
    C -- Yes --> D[Root Cause Hypothesis Confirmed]
    C -- No --> E[Hypothesis Rejected - Return to Correlation Analysis]
```

This connects RCA directly back to the SIL and HIL testing infrastructure covered earlier in this curriculum: the same simulation and hardware-in-the-loop environments used for pre-deployment verification are frequently repurposed post-incident specifically to reproduce and confirm a hypothesized fault chain under controlled, repeatable conditions — a capability that ad-hoc field investigation alone cannot provide.

### Cross-Configuration Root Cause Localization

When an incident occurs on a modular platform with multiple deployed configurations (as covered under continuous regression testing across modular configurations), RCA can additionally leverage configuration-diversity as an investigative signal:

```mermaid
flowchart TD
    A[Incident Observed] --> B{Does Incident Occur Across All Configurations Sharing This Module?}
    B -- Yes, All Sharing This Module Affected --> C[Strong Evidence: Root Cause Localized to Shared Module]
    B -- No, Only One Specific Configuration Affected --> D[Root Cause Likely in Configuration-Specific Interaction, Not the Shared Module Alone]
```

If a fault occurs only on robots using a specific sensor suite variant, while other configurations sharing the same downstream planning and control modules remain unaffected, this strongly localizes the root cause to that sensor variant's driver or interface rather than the shared downstream logic — a diagnostic shortcut only available because the fleet's configuration diversity provides a natural set of comparison points.

### Documentation and Organizational Learning

A root cause finding that is not captured in a form the organization can act on provides limited lasting value beyond resolving the immediate incident:

- **Structured RCA reports** distinguishing root cause, contributing factors, and symptoms (per the table above) as separate, explicitly labeled fields, rather than a single freeform narrative that conflates them.
- **Traceability back to the engineering backlog**: as emphasized under RoboOps's feedback loop into engineering, a root cause finding should generate a corresponding backlog item addressing the actual originating defect, not merely a closed incident ticket.
- **Pattern libraries for recurring root cause classes**: over time, an organization can build a reference library of previously-diagnosed propagation chains (e.g., "stale sensor data causing downstream emergency stop" as a recognized pattern), accelerating future RCA by allowing investigators to check new incidents against previously-seen chains before starting analysis from scratch. [Inference: the practical value of such a pattern library scales with fleet size and incident volume — for a small fleet with few incidents, the overhead of formally maintaining one may exceed its benefit relative to case-by-case investigation.]

### Common Pitfalls

- **Anchoring investigation on the module where the failure was first observed**: as the propagation chain diagram illustrates, the module that raises the loudest alert is frequently a downstream victim behaving correctly given bad input, not the actual origin — investigation should default to tracing backward rather than assuming the alerting module is at fault.
- **Stopping the "why" chain at the first plausible-sounding answer**: halting cross-boundary tracing before reaching an actual originating defect (e.g., stopping at "Module B received stale data" without asking why the data was stale) produces a fix that addresses a contributing factor or symptom while leaving the true root cause to recur.
- **Treating an unverified correlation as a confirmed root cause**: log correlation can suggest a plausible causal chain, but presenting this as confirmed without fault-injection verification (where feasible) risks acting on a coincidental correlation rather than genuine causation.
- **No organizational mechanism connecting RCA findings to engineering prioritization**: performing rigorous RCA that concludes in a report no one acts on provides no more protection against recurrence than performing no RCA at all — the analytical rigor only pays off if it changes what gets built or fixed next.

**Related Topics:**

- Synchronized timestamping and correlation ID infrastructure as RCA prerequisites
- Fault injection as a root-cause verification technique using SIL/HIL environments
- Cross-configuration failure correlation for root cause localization
- Structured incident reporting: distinguishing root cause, contributing factors, and symptoms
- Organizational feedback loops connecting RCA findings to engineering backlogs
- Pattern libraries and recurring fault chain recognition at fleet scale