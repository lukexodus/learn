## Service Level Objectives for Robot Fleets


A Service Level Objective (SLO) is a measurable reliability target for a service, expressed as a proportion of "good" events over a time window. For web services, an SLO usually covers request success and latency. For robot fleets, the "service" is physical work: missions completed, pallets moved, floors cleaned, inspections finished. The system spans on-robot software, edge gateways, wireless networks, cloud planners, and human operators. This reference covers how to define, measure, alert on, and govern SLOs for that kind of system.

### Why Robot Fleets Need Their Own SLO Practice

SLO practice from site reliability engineering (SRE) transfers well, but robot fleets break several assumptions of cloud services:

- **Intermittent connectivity.** A robot in a freezer, elevator, or Wi-Fi dead zone is legitimately offline. Silence in telemetry does not always mean failure, and continuous presence does not always mean health.
- **Physical, non-retryable outcomes.** A failed HTTP request can be retried invisibly. A dropped tote or a blocked aisle cannot.
- **Heterogeneity.** A fleet mixes hardware revisions, firmware versions, sites, maps, and payloads. A healthy fleet-wide average can hide one failing cohort.
- **Low and bursty event volume.** A fleet may complete a few hundred missions per day, not millions of requests per second. Ratios are noisy over short windows.
- **Attribution ambiguity.** A failed mission may be caused by the robot, the cloud planner, the network, a blocked aisle, or an operator abort. The SLI must define which causes count.
- **Safety is not negotiable.** Reliability targets must never be traded against safety functions (see the Safety Boundaries section).
- **Shift-driven duty cycles.** Idle nights and weekends make time-based "per minute" alerting less meaningful than event-based accounting.

### Core Vocabulary

**Service Level Indicator (SLI):** a quantitative measurement of one aspect of service quality, normally a ratio of good events to valid events.

$$\text{SLI} = \frac{\text{good events}}{\text{valid events}}$$

**Service Level Objective (SLO):** a target value for an SLI over a window, such as "98% of valid missions succeed over a rolling 28 days."

**Service Level Agreement (SLA):** a contractual commitment, usually with financial or legal consequences. SLOs should be stricter than any SLA so that internal alarms fire before contractual breach.

**Error budget:** the amount of unreliability the SLO permits.

$$\text{error budget} = 1 - \text{SLO}$$

For a 98% SLO, 2% of valid events may be bad. Over a window with $N$ valid events, the budget in events is $(1 - \text{SLO}) \times N$.

**Burn rate:** how fast the budget is being consumed relative to a steady spend that would exhaust it exactly at the end of the window.

$$\text{burn rate} = \frac{1 - \text{SLI}_{\text{measured}}}{1 - \text{SLO}}$$

A burn rate of $1$ exhausts the budget exactly at window end. A burn rate of $10$ exhausts it in one tenth of the window.

The fraction of the whole-period budget consumed by a burst follows from the burn rate:

$$\text{budget consumed} = \text{burn rate} \times \frac{\text{burst duration}}{\text{SLO period}}$$

**Valid event:** an event that counts toward the SLI at all. Excluded events (planned maintenance, deliberate operator aborts) are not valid and appear in neither numerator nor denominator.

### Reliability Model of a Robot Fleet

A mission depends on several layers. Each layer can have its own SLIs, and the top-level mission SLO is the user-facing one.

```mermaid
flowchart LR
    subgraph Edge["Robot and site"]
        R["Robot software stack"] --> A["On-robot agent: events, heartbeats, local buffer"]
        A --> GW["Site gateway"]
    end
    GW -->|"store-and-forward, idempotent event IDs"| ING["Fleet ingestion API"]
    ING --> ES["Event store and metrics TSDB"]
    ES --> SLI["SLI computation: good, valid, excluded"]
    SLI --> SLO["SLO evaluation: budget and burn rate"]
    SLO --> AL["Burn-rate alerts: page or ticket"]
    SLO --> POL["Error budget policy: gate OTA rollouts and releases"]
    SLO --> DASH["Dashboards and reliability reviews"]
```

When a mission requires several layers in series, availability multiplies. For cloud planner availability $A_c$, robot availability $A_r$, and network availability $A_n$, assuming independent failures:

$$A_{\text{mission}} = A_c \cdot A_r \cdot A_n$$

**Example:** $0.999 \times 0.97 \times 0.995 \approx 0.964$. The independence assumption is a simplification, and correlated failures such as a site-wide Wi-Fi outage make real behavior worse. On-robot autonomy that lets a robot finish its current mission during a cloud outage turns a hard serial dependency into a soft one. That design choice improves the mission SLO more than any alerting change does.

### Choosing SLIs

#### Event-Based vs Time-Based SLIs

- **Event-based:** count good and valid events (missions, teleoperation sessions, OTA updates). Event-based SLIs are robust to idle periods because no events means no ratio and no budget spend.
- **Time-based:** measure the fraction of time a condition holds, such as a robot being mission-capable. These suit availability-style questions and should be measured in robot-minutes or robot-hours.

#### Aggregation Level

| Level | Question answered | Risk |
| --- | --- | --- |
| Per mission | Did this unit of work succeed? | Needs clear success criteria |
| Per robot | Is this robot reliable enough to keep in service? | Small samples per robot |
| Per cohort (site, hardware revision, firmware) | Is one segment degraded? | More series to maintain |
| Fleet-wide | Is the product meeting its promise? | Hides cohort-level failure |

Compute fleet-wide SLIs from summed counts, not averages of per-robot ratios, so that a robot with 5 missions does not weigh as much as one with 500.

#### Candidate SLI Catalog

The targets below are illustrative starting points. Derive real targets from business requirements, historical baselines, and customer commitments.

| Category | SLI (good / valid) | Illustrative SLO | Window | Notes |
| --- | --- | --- | --- | --- |
| Mission success | Missions completed successfully / missions ended, excluding out-of-scope causes | 98% | 28d rolling | Primary user-facing SLI |
| Mission dispatch latency | Missions dispatched within 30 s of request / missions requested | 95% | 28d | Covers cloud planner, queueing, robot readiness |
| Mission completion time | Missions finished within 120% of planned duration / missions finished | 90% | 28d | Detects congestion and slow degradation |
| Fleet availability | Robot-minutes mission-capable / robot-minutes in service | 95% | 28d | Excludes scheduled maintenance |
| Telemetry freshness | Connected robots with heartbeat age under 30 s / connected robots | 99% | 7d | Observability health, not mission health |
| Ingestion API | Successful ingestion requests / valid requests | 99.9% | 28d | Classic cloud SLI |
| Teleoperation setup | Sessions established within 5 s / session attempts | 99% | 28d | Human-in-the-loop recovery path |
| OTA update | Updates completed without rollback within the rollout wave deadline / updates attempted | 99% | per release wave | Gates further rollout |
| Localization quality | Mission-seconds with localization confidence above threshold / mission-seconds | 99% | 28d | Leading indicator for mission failure |
| Human intervention | Missions completed with zero interventions / missions completed | 97% | 28d | Captures operational toil |
| Docking and charging | Docking attempts succeeding on first try / docking attempts | 98% | 28d | Logistics-critical |

#### Defining "Good" and "Valid"

Write the definition as an explicit rule table and version it with the SLO definition:

| Mission outcome | Counts as | Rationale |
| --- | --- | --- |
| `success` | Good | Work completed |
| `failed_robot` | Bad | Robot software or hardware fault |
| `failed_cloud` | Bad | Planner, dispatcher, or API fault |
| `failed_environment` | Excluded | Blocked aisle, closed door, site-caused |
| `aborted_operator` | Excluded | Deliberate human decision |

Because exclusions are a classification judgment, they are open to gaming. Track the excluded share as its own indicator (for example, "excluded missions must stay under 5% of all ended missions") and review misattribution regularly.

### Robot-Specific Measurement Problems

#### Offline Robots and the Denominator

For time-based availability, the denominator must come from an authoritative fleet registry, not from "robots currently sending telemetry." Otherwise, a robot that goes silent disappears from both numerator and denominator and the fleet looks healthier. Model robot state explicitly:

| State | Treatment in availability SLI |
| --- | --- |
| `mission_capable` | Good |
| `charging` (within plan) | Good (design choice; document it) |
| `degraded`, `faulted`, `offline_unexpected` | Bad |
| `maintenance`, `decommissioned` | Excluded |

Distinguish `offline_unexpected` from `offline_expected` (for example, a scheduled network-dead task area) using the registry or a planned-offline flag.

#### Store-and-Forward and Late Data

Robots buffer events during disconnection and upload later. Consequences:

- Use **event time** (when the event occurred on the robot) rather than ingestion time for SLI windows.
- Give every event a unique ID (for example, `mission_id` plus a sequence number) so retried uploads are deduplicated.
- Expect SLI values for recent windows to be revised as late data arrives. Pick a finalization delay (for example, evaluate paging alerts on provisional data and finalize reports after a lateness watermark).
- Robot clocks drift. Prefer synchronized time (NTP or PTP) on the robot and record both device time and receive time so skew can be audited.
- Out-of-order sample ingestion into a time-series database may be rejected or require specific configuration, and the behavior varies by product and version. An event-store pipeline (with SLIs computed by queries) tolerates late data better than a pure metrics pipeline.

#### Cohorting

Compute and store SLIs per cohort with a small, bounded label set (`site`, `hw_rev`, `fw_version`, `map_version`). A fleet-wide 98.5% can coexist with one firmware cohort at 91%. Per-robot identifiers generally belong in logs or an event store, not in metric labels, because very high label cardinality may strain a metrics backend (behavior depends on the backend and its limits).

#### Low Event Volume

When a window contains few valid events, a single failure moves the ratio sharply. Mitigations:

- Use longer windows, and use weekly multiples (7, 14, 28 days) to align with operating cycles.
- Add a minimum-volume guard to alert rules so they only fire when enough events exist.
- Run synthetic canary missions in a test cell or simulator to generate a steady baseline signal. Simulation exercises the cloud and planning path but not real-world physical failures, so treat it as a complement.

### Setting Targets and Budgets

Work backward from reality, not aspiration:

1. Measure the current SLI over several weeks of historical data.
2. Identify the lowest level that customers or downstream operations tolerate.
3. Set the SLO between the two, slightly below current performance if the baseline is unstable, with a plan to ratchet up.
4. Keep the SLO tighter than any SLA.

**Budget arithmetic examples:**

- Time-based: a 95% availability SLO over 28 days (40,320 minutes) allows $0.05 \times 40320 = 2016$ bad minutes per robot. For 200 robots this is $403{,}200$ bad robot-minutes fleet-wide.
- Event-based: a 98% mission SLO with 12,000 valid missions allows $0.02 \times 12000 = 240$ bad missions.

A rolling 28-day window is a common choice because it contains exactly four weekly cycles. Calendar-month windows make the first days of each month artificially volatile.

### Specifying SLOs as Code

Store SLO definitions in version control next to alert rules and dashboards. The OpenSLO specification is one vendor-neutral format. Field names and supported keys may differ by spec version, so verify against the version your tooling supports.

**Example**

```yaml
apiVersion: openslo/v1
kind: SLO
metadata:
  name: mission-success
  displayName: Mission Success Ratio
spec:
  service: warehouse-amr-fleet
  description: >-
    Share of valid missions that complete successfully. Excludes
    environment-caused failures and deliberate operator aborts.
  indicator:
    metadata:
      name: mission-success-ratio
    spec:
      ratioMetric:
        counter: true
        good:
          metricSource:
            type: Prometheus
            spec:
              query: sum(increase(fleet_missions_total{outcome="success"}[1m]))
        total:
          metricSource:
            type: Prometheus
            spec:
              query: sum(increase(fleet_missions_total{outcome=~"success|failed_robot|failed_cloud"}[1m]))
  timeWindow:
    - duration: 28d
      isRolling: true
  budgetingMethod: Occurrences
  objectives:
    - displayName: 98% of valid missions succeed
      target: 0.98
```

Pair each SLO with an owner, a rationale, an exclusion rule table, and a review date.

### Instrumentation: ROS 2 Mission Event Exporter

The exporter below subscribes to mission-end events published by a mission manager, validates them, deduplicates retries, and exposes Prometheus counters and a duration histogram. It uses a JSON payload in `std_msgs/String` for brevity. A production system should define a typed custom message or action result instead.

**Example**

```python
#!/usr/bin/env python3
"""Export mission SLI counters from ROS 2 mission-end events."""
import json
from collections import OrderedDict

import rclpy
from prometheus_client import Counter, Histogram, start_http_server
from rclpy.node import Node
from rclpy.qos import DurabilityPolicy, QoSProfile, ReliabilityPolicy
from std_msgs.msg import String

VALID_OUTCOMES = {
    "success",
    "failed_robot",
    "failed_cloud",
    "failed_environment",
    "aborted_operator",
}

MISSIONS = Counter(
    "fleet_missions_total",
    "Ended missions by outcome",
    ["outcome", "site", "hw_rev", "fw_version"],
)
MISSION_DURATION = Histogram(
    "fleet_mission_duration_seconds",
    "Mission wall-clock duration",
    ["site", "hw_rev"],
    buckets=(30, 60, 120, 300, 600, 1200, 1800, 3600),
)
INVALID_EVENTS = Counter(
    "fleet_mission_events_invalid_total",
    "Mission events rejected by validation",
)


class MissionSliExporter(Node):
    def __init__(self) -> None:
        super().__init__("mission_sli_exporter")
        self.declare_parameter("site", "unknown")
        self.declare_parameter("hw_rev", "unknown")
        self.declare_parameter("fw_version", "unknown")
        self.declare_parameter("metrics_port", 9105)

        self._site = self.get_parameter("site").value
        self._hw_rev = self.get_parameter("hw_rev").value
        self._fw = self.get_parameter("fw_version").value

        # Bounded LRU set of seen mission IDs for idempotent handling of retries.
        self._seen: "OrderedDict[str, None]" = OrderedDict()
        self._seen_cap = 10_000

        qos = QoSProfile(
            depth=50,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL,
        )
        self.create_subscription(String, "mission_events", self._on_event, qos)
        start_http_server(int(self.get_parameter("metrics_port").value))
        self.get_logger().info("Mission SLI exporter ready")

    def _on_event(self, msg: String) -> None:
        try:
            event = json.loads(msg.data)
            mission_id = str(event["mission_id"])
            outcome = event["outcome"]
            if outcome not in VALID_OUTCOMES:
                raise ValueError(f"unknown outcome {outcome!r}")
        except (ValueError, KeyError, TypeError) as exc:
            INVALID_EVENTS.inc()
            self.get_logger().warning(f"Rejected mission event: {exc}")
            return

        if mission_id in self._seen:
            return  # duplicate delivery
        self._seen[mission_id] = None
        if len(self._seen) > self._seen_cap:
            self._seen.popitem(last=False)

        MISSIONS.labels(outcome, self._site, self._hw_rev, self._fw).inc()
        duration = event.get("duration_s")
        if isinstance(duration, (int, float)) and duration >= 0:
            MISSION_DURATION.labels(self._site, self._hw_rev).observe(duration)


def main() -> None:
    rclpy.init()
    node = MissionSliExporter()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Key Points**

- Prometheus-style scraping assumes the exporter is reachable. For robots with intermittent links, run the exporter on a site gateway, or have an on-robot agent push events or remote-write aggregates over a buffered channel.
- Prometheus counters reset on process restart. Functions such as `rate()` and `increase()` handle resets, but the in-memory dedupe set above does not survive restarts, so a durable event ID check in the ingestion layer is more robust.
- Label values must come from a small, closed set.

### Prometheus Recording Rules and Alerts

**Example**

```yaml
groups:
  - name: slo-mission-success-sli
    interval: 30s
    rules:
      # Error ratio over multiple windows. Repeat the same pattern for 30m, 6h, 3d.
      - record: slo:mission_error_ratio:rate5m
        expr: |
          sum(rate(fleet_missions_total{outcome=~"failed_robot|failed_cloud"}[5m]))
          /
          sum(rate(fleet_missions_total{outcome=~"success|failed_robot|failed_cloud"}[5m]))
      - record: slo:mission_error_ratio:rate1h
        expr: |
          sum(rate(fleet_missions_total{outcome=~"failed_robot|failed_cloud"}[1h]))
          /
          sum(rate(fleet_missions_total{outcome=~"success|failed_robot|failed_cloud"}[1h]))
      - record: slo:mission_valid_events:increase1h
        expr: sum(increase(fleet_missions_total{outcome=~"success|failed_robot|failed_cloud"}[1h]))

  - name: slo-fleet-availability-sli
    interval: 30s
    rules:
      # fleet_robot_state is a registry-driven gauge: 1 for the robot's current state.
      - record: slo:fleet_availability:ratio
        expr: |
          sum(fleet_robot_state{state=~"mission_capable|charging"})
          /
          sum(fleet_robot_state{state=~"mission_capable|charging|degraded|faulted|offline_unexpected"})

  - name: slo-mission-success-alerts
    rules:
      - alert: MissionSuccessFastBurn
        expr: |
          slo:mission_error_ratio:rate1h  > (14.4 * 0.02)
          and
          slo:mission_error_ratio:rate5m  > (14.4 * 0.02)
          and
          slo:mission_valid_events:increase1h > 20
        labels:
          severity: page
        annotations:
          summary: "Mission success budget burning at more than 14.4x"
      - alert: MissionSuccessSlowBurn
        expr: |
          slo:mission_error_ratio:rate6h  > (6 * 0.02)
          and
          slo:mission_error_ratio:rate30m > (6 * 0.02)
        labels:
          severity: page
        annotations:
          summary: "Mission success budget burning at more than 6x"
      - alert: MissionSuccessBudgetDrift
        expr: |
          slo:mission_error_ratio:rate3d  > (1 * 0.02)
          and
          slo:mission_error_ratio:rate6h  > (1 * 0.02)
        labels:
          severity: ticket
        annotations:
          summary: "Mission success budget on course to be exhausted"
```

**Key Points**

- When a window has no valid missions, the division yields `NaN` and comparisons evaluate false, so the alert stays quiet. This is acceptable for idle periods but means a total outage that stops all missions never triggers a ratio alert. Add a separate "missions stalled" alert when requests exist but no missions end.
- Alert thresholds use the error-budget fraction $0.02 = 1 - 0.98$ multiplied by the burn rate.
- Rule syntax, evaluation behavior, and out-of-order handling may vary by Prometheus version and configuration.

### Worked Example: Budget and Burn Rate Calculation

**Example**

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Counts:
    success: int
    failed_robot: int
    failed_cloud: int
    failed_environment: int = 0   # out of scope: excluded from the SLI
    aborted_operator: int = 0     # deliberate: excluded from the SLI

    @property
    def good(self) -> int:
        return self.success

    @property
    def bad(self) -> int:
        return self.failed_robot + self.failed_cloud

    @property
    def valid(self) -> int:
        return self.good + self.bad

    @property
    def excluded(self) -> int:
        return self.failed_environment + self.aborted_operator


def sli(c: Counts) -> float:
    return c.good / c.valid


def burn_rate(c: Counts, slo: float) -> float:
    return (c.bad / c.valid) / (1.0 - slo)


SLO = 0.98
window = Counts(success=11_640, failed_robot=150, failed_cloud=60,
                failed_environment=100, aborted_operator=90)
last_hour = Counts(success=54, failed_robot=4, failed_cloud=2)

budget_events = (1.0 - SLO) * window.valid
consumed = window.bad / budget_events
remaining = budget_events - window.bad
excluded_share = window.excluded / (window.valid + window.excluded)
hours_left = remaining / last_hour.bad  # last_hour.bad is bad events per hour

print("28-day window")
print(f"  valid missions         : {window.valid:,}")
print(f"  excluded missions      : {window.excluded:,} ({excluded_share:.1%} of ended)")
print(f"  SLI (mission success)  : {sli(window):.3%}")
print(f"  SLO target             : {SLO:.3%}")
print(f"  error budget (events)  : {budget_events:.1f}")
print(f"  bad events             : {window.bad}")
print(f"  budget consumed        : {consumed:.1%}")
print(f"  burn rate (window)     : {burn_rate(window, SLO):.3f}")
print()
print("last 1 hour")
print(f"  valid missions         : {last_hour.valid}")
print(f"  burn rate              : {burn_rate(last_hour, SLO):.3f}")
print(f"  budget remaining       : {remaining:.1f} events")
print(f"  time to exhaustion     : {hours_left:.1f} h at current bad-event rate")
```

**Output**

```text
28-day window
  valid missions         : 11,850
  excluded missions      : 190 (1.6% of ended)
  SLI (mission success)  : 98.228%
  SLO target             : 98.000%
  error budget (events)  : 237.0
  bad events             : 210
  budget consumed        : 88.6%
  burn rate (window)     : 0.886

last 1 hour
  valid missions         : 60
  burn rate              : 5.000
  budget remaining       : 27.0 events
  time to exhaustion     : 4.5 h at current bad-event rate
```

The fleet currently meets its SLO, but 88.6% of the budget is already spent and the last hour is burning at $5\times$. The remaining 27 bad events would be consumed in about 4.5 hours if that rate continued.

### Burn-Rate Alerting Strategy

Alerting on a raw threshold ("success below 98%") reacts too slowly to severe incidents and too noisily to small blips. Multi-window, multi-burn-rate alerting pairs a long window (is the burn sustained?) with a short window (is it still happening?), and pages only when both exceed the threshold.

| Severity | Long window | Short window | Burn rate | Budget consumed at trigger (30d period) |
| --- | --- | --- | --- | --- |
| Page | 1 h | 5 min | 14.4 | 2% |
| Page | 6 h | 30 min | 6 | 5% |
| Ticket | 3 d | 6 h | 1 | 10% |

The consumption column follows from the budget formula, for example $14.4 \times \frac{1\,\text{h}}{720\,\text{h}} = 0.02$. For a 28-day (672 h) period, the same burn rates consume about 2.1%, 5.4%, and 10.7% respectively. Tune these to your fleet's volume and on-call model. Fleets without 24/7 staffing may route the "page" tier to a daytime queue.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-labelledby="burn-title burn-desc">
<title id="burn-title">Error Budget Burn-Down (svg_diagram)</title>
<desc id="burn-desc">Line chart of remaining error budget over a 28-day window comparing a constant burn rate of one against an actual curve with a fast-burn incident around day 16.</desc>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Error Budget Burn-Down (svg_diagram)</text>
<line x1="60" y1="40" x2="60" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="300" x2="600" y2="300" stroke="currentColor" stroke-width="1.5" />
<text x="54" y="44" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">100%</text>
<text x="54" y="174" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">50%</text>
<text x="54" y="304" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0%</text>
<text x="60" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">0</text>
<text x="195" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">7</text>
<text x="330" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">14</text>
<text x="465" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">21</text>
<text x="600" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">28</text>
<text x="330" y="344" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Day of 28-day window</text>
<text transform="rotate(-90)" x="-170" y="18" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Error budget remaining</text>
<line x1="60" y1="40" x2="600" y2="300" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" opacity="0.6" />
<polyline points="60,40 195,66 330,92 369,113 388,209 465,235 600,269" fill="none" stroke="#2b7de9" stroke-width="2.5" />
<line x1="362" y1="196" x2="385" y2="206" stroke="#d33" stroke-width="1.5" />
<text x="358" y="200" text-anchor="end" font-family="sans-serif" font-size="12" fill="#d33">Fast-burn incident</text>
<line x1="400" y1="56" x2="430" y2="56" stroke="#2b7de9" stroke-width="2.5" />
<text x="438" y="60" font-family="sans-serif" font-size="12" fill="currentColor">Actual budget remaining</text>
<line x1="400" y1="76" x2="430" y2="76" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" opacity="0.6" />
<text x="438" y="80" font-family="sans-serif" font-size="12" fill="currentColor">Constant 1x burn (reference)</text>
</svg>

The steep drop around day 16 is the kind of event a fast-burn page should catch within the first hour, long before the budget runs out.

### Error Budget Policy

An SLO is useful only if crossing its thresholds changes behavior. Agree on a written policy with product, operations, and engineering. An example:

| Budget consumed in window | Required action |
| --- | --- |
| Under 50% | Normal operations; routine releases proceed |
| 50% to 75% | Reliability review of top failure causes; increased canary soak time for firmware releases |
| 75% to 100% | Freeze non-critical OTA rollouts; prioritize reliability fixes; require rollback plans on all changes |
| Above 100% | Feature release freeze for the affected service or cohort; blameless postmortem; reliability work takes priority until the SLI recovers |

**Rollout gating with budgets.** For staged OTA releases, compare the canary cohort's SLIs against the baseline cohort. Advance to the next wave only if the canary's mission success, intervention rate, and localization-quality SLIs stay within agreed tolerance for the soak period. Roll back automatically when a fast-burn threshold is breached on the canary cohort.

### Safety Boundaries

Error budgets are for reliability trade-offs, such as how much unreliability the business accepts in exchange for faster feature delivery. They must never be used to "spend" safety.

- Safety functions (emergency stop, protective stops, speed-and-separation monitoring, safety-rated controllers) are governed by applicable functional-safety and robot-safety standards for the domain, for example ISO 10218 for industrial robots, ISO 3691-4 for driverless industrial trucks, ISO 13849-1 for safety-related control systems, and IEC 61508 for functional safety. Compliance is established by design, verification, and validation, not by an error-budget ratio.
- Observability still matters for safety. Track protective-stop counts, near-miss events, and safety-controller faults as monitored indicators with investigation triggers. A rising protective-stop rate warrants analysis even when no mission-success SLO is breached.
- Never let a reliability alert or error-budget policy automatically relax a safety limit, disable a safety check, or bypass a safety-rated function.
- Consult the standards and the safety engineering function applicable to your product; this reference does not substitute for a safety case.

### Operating the SLO Program

#### Dashboards

A useful SLO dashboard shows, for each SLO: current SLI, target, budget remaining, burn rate over the paging windows, a breakdown by cohort (site, hardware revision, firmware), and the excluded-event share. Link each panel to the underlying mission events for drill-down.

#### Backtesting

Before enforcing a new SLO or alert, replay historical event data to answer three questions:

- Would the SLO have been breached during known past incidents?
- How many pages would the alert policy have generated per month?
- Does the SLI move when operators report degraded service?

If the answer to the last question is no, the SLI does not capture what users experience and needs redefinition.

#### Review Cadence

- Weekly: review budget consumption, top failure causes, and open reliability work.
- Monthly or quarterly: review whether targets still reflect customer needs, adjust exclusions, retire unused SLOs, and add SLIs for new capabilities.
- After each significant incident: check whether alerts fired at the right time and whether the SLI reflected the impact.

#### Ownership

Every SLO has a named owning team. Cross-layer SLOs (such as end-to-end mission success) need a single accountable owner, with contributing layers holding their own supporting SLOs (planner latency, gateway ingestion, on-robot localization).

### Common Pitfalls

- **Counting what is easy rather than what matters.** CPU usage and battery voltage are diagnostics, not SLIs. Prefer outcomes that the customer or operator experiences.
- **Averaging per-robot ratios.** This overweights low-activity robots. Sum good and valid counts, then divide.
- **Silent denominators.** Letting robots that stop reporting drop out of availability calculations inflates the SLI.
- **Too many SLOs.** A handful of well-chosen SLOs per service (typically mission success, latency, availability) is easier to act on than dozens.
- **Unbounded exclusions.** Without a guard on the excluded share, failures drift into "environment" or "operator" categories.
- **Ignoring cohorts.** A fleet average can mask a failing site, hardware revision, or firmware.
- **Targets of 100%.** A perfect target leaves no budget for change and is unattainable for physical systems.
- **Treating the budget as a license for risk.** A budget measures acceptable unreliability, not a quota to be used up.
- **Alerting on provisional data without a volume guard.** Late-arriving events and tiny denominators cause both false alarms and missed incidents.

**Key Points**

- Define SLIs as good-over-valid ratios of outcomes that matter to operators and customers, with explicit exclusion rules.
- Use the error budget $1 - \text{SLO}$ and burn rate to decide when to alert and when to slow releases.
- Build the pipeline for intermittent connectivity: event-time windows, idempotent event IDs, a registry-based denominator, and tolerance for late data.
- Aggregate from summed counts and slice by cohort to prevent healthy averages from hiding failing segments.
- Use multi-window, multi-burn-rate alerts with minimum-volume guards for small fleets.
- Keep safety functions outside the error budget mechanism.
- Store SLOs, alert rules, and dashboards as code, and review them on a regular cadence.

**Conclusion**

SLOs give robot-fleet teams a shared, quantitative definition of "reliable enough." The practice needs adaptation for physical operations: SLIs defined around missions rather than requests, careful handling of offline robots and late data, transparent attribution rules, and per-cohort visibility. With burn-rate alerting and a clear error budget policy, the same measurements drive both incident response and release decisions, while safety remains governed separately by its own engineering discipline.

**Related Topics**

- Metrics, logs, and traces for ROS 2 systems (OpenTelemetry integration)
- Telemetry pipelines with store-and-forward and offline buffering
- Staged OTA rollouts, canary analysis, and automated rollback
- Fleet health models and robot state machines
- Incident response and blameless postmortems for robotic operations
- Synthetic canary missions and simulation-based probes
- Capacity planning and fleet utilization analysis
- Functional safety monitoring and safety-event analytics
- Data retention, privacy, and cost control for fleet telemetry