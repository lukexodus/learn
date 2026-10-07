## Health Monitoring and Diagnostic Data Collection


### Overview

Health monitoring and diagnostic data collection is the infrastructure layer that aggregates, structures, and retains the signals produced by a robot's individual fault-detection and self-test mechanisms into a coherent, queryable picture of system state — both for real-time operational decision-making and for retrospective diagnosis. Where fault isolation techniques focus on *containing* a failure's blast radius and built-in self-test focuses on a *module's own* internal verification, this topic addresses the system-wide layer that collects, correlates, and exposes the resulting health signals so that both the robot itself and human operators (via RoboOps, covered elsewhere) can act on them coherently rather than as scattered, module-local data.

### The Health Monitoring Data Model

A robot's health state is naturally hierarchical: individual signals (a single sensor reading, a single BIST check result) roll up into module-level health status, which in turn rolls up into subsystem and overall system health — and monitoring infrastructure must preserve this hierarchy rather than flattening it into an undifferentiated stream.

```mermaid
flowchart TD
    A[Raw Signals - Sensor Readings, BIST Results, Heartbeats] --> B[Module-Level Health Status]
    B --> C[Subsystem-Level Health Aggregation]
    C --> D[System-Level Health Summary]
    D --> E[Operator Dashboard / Automated Decision Logic]
    A --> F[Raw Diagnostic Log Store - Full Fidelity Retained]
```

Critically, the raw signal layer (F) is retained independently of the aggregated summary layers, since a system-level "healthy" status is a lossy compression of much richer underlying data — retrospective root-cause investigation typically needs to descend back through this hierarchy from a system-level anomaly down to the specific raw signal that caused it.

### Health Status Representation

A well-designed health monitoring schema represents status at each level with enough structure to support both quick operational glance-ability and deeper diagnostic drill-down:

```yaml
# Example module-level health status message
module_id: motor_controller_front_left
timestamp: "2026-09-28T03:14:22.501Z"
overall_status: DEGRADED  # HEALTHY | DEGRADED | FAULTED | UNKNOWN
checks:
  - check_id: encoder_consistency
    status: PASS
  - check_id: current_sensor_offset
    status: PASS
  - check_id: thermal_margin
    status: WARN
    detail: "Temperature 78C, warning threshold 75C, critical 90C"
  - check_id: watchdog_circuit
    status: PASS
uptime_seconds: 14382
firmware_version: "fw-2.4.1"
```

The distinction between `DEGRADED` and `FAULTED` (rather than a simple binary healthy/unhealthy) is a deliberate modeling choice: it allows downstream fault-response logic and operator dashboards to distinguish a module that is still functioning but trending toward failure (informing predictive maintenance, as covered under RoboOps) from one that has genuinely failed and requires immediate response — collapsing this distinction into a binary status discards exactly the information most useful for proactive intervention.

### Aggregation Strategy: Avoiding Both Under- and Over-Aggregation

Rolling many module-level statuses up into a system-level summary requires a deliberate aggregation policy, since naive approaches fail in opposite directions:

```mermaid
flowchart TD
    A[Module Statuses] --> B{Aggregation Policy}
    B -- Naive "Any Fault = System Fault" --> C[Over-Aggregation: Non-Critical Module Fault Halts Entire System]
    B -- Naive "Majority Healthy = System Healthy" --> D[Under-Aggregation: Masks Single Critical Module Fault]
    B -- Criticality-Weighted Aggregation --> E[Correctly Distinguishes Critical vs Non-Critical Module Impact]
```

A criticality-weighted approach — where each module's contribution to system-level status is weighted by its actual safety/mission criticality, established at design time — avoids both failure modes: a faulted non-critical module (e.g., an auxiliary status LED driver) should not halt the system, while a faulted safety-critical module (e.g., the emergency stop circuit) should dominate the aggregate status regardless of how many other modules report healthy.

$$S_{system} = f(w_1 S_1, w_2 S_2, \ldots, w_n S_n), \quad w_i \propto \text{criticality}_i$$

Here the aggregation function $f$ (often a maximum-severity or weighted-threshold function rather than a simple average) combines per-module status $S_i$ using criticality weights $w_i$ established during system design — the specific weighting scheme is a design decision that should trace directly back to a safety/criticality analysis of each module's role, not be assigned arbitrarily.

### Diagnostic Data Retention and Fidelity Tiers

Given the volume of raw diagnostic data a fleet can generate, retention strategy typically differentiates by fidelity and duration, balancing storage cost against diagnostic value:

| Data Class | Typical Retention Pattern | Rationale |
| --- | --- | --- |
| Aggregated health status (module/system level) | Long-term, low storage cost per sample | Small data volume, needed for long-term trend analysis (predictive maintenance) |
| Structured event/fault logs | Medium-term, full fidelity | Moderate volume, essential for incident investigation |
| High-frequency raw sensor/telemetry streams | Short-term rolling buffer, unless anomaly-triggered | High volume; continuous full-fidelity retention across a fleet is often cost-prohibitive |
| Anomaly-triggered high-fidelity capture | Retained indefinitely once triggered | Captures exactly the data most likely needed for the specific incident it was triggered by |

The anomaly-triggered capture row is a particularly important pattern: rather than choosing between "retain everything" (prohibitively expensive at fleet scale) and "retain only summaries" (insufficient for deep diagnosis), the system maintains a rolling high-fidelity buffer that is promoted to long-term retention specifically when an anomaly is detected — capturing the detailed pre-fault context that would otherwise have been discarded by the time a human investigator became involved.

```mermaid
flowchart LR
    A[Continuous High-Frequency Telemetry] --> B[Rolling Buffer - Fixed Duration]
    B --> C{Anomaly Detected?}
    C -- No --> D[Buffer Overwritten - Not Retained]
    C -- Yes --> E[Promote Buffer Window to Long-Term Storage]
```

### Correlation Across Data Sources

Meaningful diagnosis frequently requires correlating signals across data classes that may originate from entirely different subsystems and logging mechanisms — a raw sensor anomaly, a BIST failure, and a state machine transition may all be facets of the same underlying incident, but only if they can be aligned on a common timeline:

- **Synchronized timestamping**: all health and diagnostic data across modules is timestamped against a common, synchronized clock reference (not each module's independent local clock), since correlating events across modules is meaningless if their timestamps cannot be reliably compared.
- **Correlation identifiers**: a triggering event (e.g., an anomaly detection) can be tagged with a correlation ID propagated to all related diagnostic captures triggered by that same event, allowing an investigator to retrieve every relevant data source for one incident with a single query rather than manually reconstructing the timeline across independent log stores.
- **Cross-module causal chain reconstruction**: health monitoring infrastructure ideally supports querying "what was every module's status in the N seconds preceding this fault," which requires the synchronized timestamping and retention strategy above to actually be queryable in that form, not merely stored.

### Real-Time vs. Retrospective Consumption

Health monitoring data serves two distinct consumption patterns that shape infrastructure design differently:

```mermaid
flowchart TD
    A[Health Monitoring Data] --> B[Real-Time Consumption]
    A --> C[Retrospective Consumption]
    B --> D[Onboard Fault-Response Logic - Low Latency Required]
    B --> E[Live Operator Dashboards - Seconds-Scale Latency Acceptable]
    C --> F[Post-Incident Root-Cause Investigation]
    C --> G[Fleet-Wide Trend Analysis for Predictive Maintenance]
```

Real-time consumption (particularly onboard fault-response logic feeding the degraded-mode contracts described under fault isolation techniques) demands low-latency, often locally-processed data paths that cannot depend on round-trip connectivity to a remote fleet monitoring service — this is a key architectural constraint: the *onboard* health aggregation layer must be self-sufficient for safety-relevant decisions, with the fleet-wide telemetry pipeline (as covered under RoboOps) serving the retrospective and trend-analysis consumption patterns rather than the real-time safety loop.

### Health Monitoring Schema Evolution

As modules and subsystems evolve, the health monitoring schema itself requires versioning discipline analogous to the message contract versioning described under integration testing strategies, since a schema change that breaks a consuming dashboard or automated aggregation function silently reduces monitoring coverage rather than failing loudly:

- New health check types added to a module should be additive to the schema (new optional fields) rather than altering the meaning of existing fields, preserving backward compatibility for aggregation logic and dashboards built against the prior schema.
- Deprecating a health check should follow an explicit deprecation period (still reported, marked deprecated) rather than silent removal, giving downstream consumers (dashboards, automated alerting rules) time to adapt.

### Common Pitfalls

- **Flattening the health hierarchy into a single system-level boolean**: discarding module- and subsystem-level granularity in favor of a single aggregate status removes the information needed for both criticality-appropriate response and root-cause diagnosis, forcing investigators to reconstruct detail that was available but not retained.
- **Uniform-criticality aggregation**: treating every module's fault as equally significant to system-level status, rather than weighting by actual criticality, produces either an over-sensitive system (halting for trivial faults) or an under-sensitive one (masking critical faults among many healthy non-critical modules).
- **No anomaly-triggered high-fidelity retention**: retaining only coarse summaries by default, with no mechanism to promote detailed data around a detected anomaly, leaves investigators without the fine-grained context most needed exactly when it matters most.
- **Unsynchronized timestamps across modules**: independent, unsynchronized local clocks per module make cross-module event correlation unreliable or impossible, undermining root-cause investigation that depends on establishing a precise causal timeline.

**Related Topics:**

- Criticality-weighted health status aggregation design
- Anomaly-triggered diagnostic data promotion and rolling buffer architecture
- Synchronized timestamping and correlation identifier design across distributed modules
- Health monitoring schema versioning and backward-compatible evolution
- Relationship between onboard real-time health aggregation and fleet-wide RoboOps telemetry
- Predictive maintenance modeling from long-term aggregated health trend data