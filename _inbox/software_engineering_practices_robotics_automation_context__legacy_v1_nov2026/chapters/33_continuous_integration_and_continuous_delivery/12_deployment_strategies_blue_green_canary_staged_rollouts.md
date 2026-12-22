## Deployment Strategies (Blue Green, Canary, Staged Rollouts)


### Overview and Motivation

A **deployment strategy** defines *how* a new version of software replaces the running version: in what order, to which targets, with what traffic or population exposed, under what health criteria, and with what path back. The goal is to reduce three risks at once:

- **Downtime risk**: users or robots lose service during the transition.
- **Defect exposure risk**: a faulty version reaches everyone before the fault is noticed (the **blast radius** is the set of users, robots, or sites affected by a defect at any moment).
- **Recovery risk**: reverting takes too long or is impossible.

Three strategies dominate modern practice:

- **Blue-green deployment**: run two complete environments, the current one ("blue") and the new one ("green"), and switch traffic between them in a single, reversible step.
- **Canary deployment**: expose the new version to a small, representative subset first, compare its health to the existing version, and expand only if it is healthy.
- **Staged (ring-based) rollout**: advance the new version through an ordered series of cohorts (rings) of increasing size and criticality, with a waiting period (soak time) and a health gate between rings.

These are often combined: a canary is the first stage of a staged rollout, and blue-green switching may be the traffic-shifting mechanism inside a canary step.

In robotics and automation, the "environment" can be a cloud service (fleet manager, mission planner, telemetry pipeline), an edge gateway, or the software on each robot. Robots add physical consequences, intermittent connectivity, long-lived missions that must not be interrupted, hardware diversity, and fleets that run **mixed versions** for extended periods.

**Key Points**

- **Deployment** (putting code on targets) is distinct from **release** (exposing behavior to users or the physical process). Strategies and feature flags let the two be separated.
- Blue-green optimizes for **fast switchover and rollback**; canary optimizes for **limiting exposure while gathering evidence**; staged rollouts optimize for **controlled fleet-wide propagation**.
- Every strategy depends on the same prerequisites: **health signals you trust**, **automated abort criteria**, **backward-compatible data and interfaces**, and a **tested rollback path**.
- Missing or ambiguous data must **fail closed**: the rollout holds or reverts rather than advancing.
- For robot fleets, cohort design (site, hardware revision, workload) and **robot-state preconditions** (idle, docked, battery level) are as important as the percentage.

---

### Core Vocabulary

| Term | Meaning |
| --- | --- |
| Deployment vs release | Deployment installs a version on targets; release makes its behavior active for users or the process. A version can be deployed but dormant behind a flag |
| Progressive delivery | Umbrella term for strategies that expand exposure gradually under automated analysis (canary, rings, flags) |
| Traffic shifting | Changing the share of requests routed to each version (weights) |
| Baseline | The reference version or metric values used to judge the new version |
| Canary | The new version instances (or robot cohort) under evaluation |
| Soak time (bake time) | Minimum observation period at a stage before advancing, long enough for time-dependent defects to appear |
| Guardrail metric | A metric that must not degrade (errors, latency, safety events) regardless of the feature's goals |
| Abort criteria | Predefined conditions that stop the rollout and trigger rollback |
| Health check | Automated probe or metric evaluation deciding whether a target is functioning correctly |
| SLO | Service level objective: a target for a service-level indicator (for example, 99.9% of requests succeed) |
| Version skew | Several versions running concurrently in the same system |
| Expand/contract | Schema-change pattern: first *expand* (add new structures while still supporting old), later *contract* (remove old once no supported version needs it) |

---

### Strategy Landscape

| Strategy | Mechanism | Downtime | Extra resources | Rollback speed | Blast radius | Complexity | Typical fit |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Recreate | Stop old, start new | Yes | None | Slow (redeploy) | 100% | Low | Dev/test, systems that cannot run two versions |
| Rolling | Replace instances gradually | None if capacity suffices | Small surge | Moderate (roll back gradually) | Grows as rollout proceeds | Low | Stateless services with compatible versions |
| Blue-green | Full parallel environment, switch traffic | None | ~2x during switch | Very fast (switch back) | 100% after switch | Medium | Need instant cutover and rollback, strong pre-switch validation |
| Canary | Small share of traffic or targets first | None | Small | Fast (route away) | Small, controlled | Medium to high | Risky changes, need real-world evidence |
| Staged / ring rollout | Ordered cohorts with gates | None | None to small | Per ring | Limited by ring | Medium | Fleets, edge devices, multi-site deployments |
| A/B testing | Variants compared for a *business* outcome | None | Small | Fast | Controlled | High (statistics) | Product experiments, not primarily safety |
| Shadow / dark launch | New version receives copies of real input, outputs discarded | None | Duplicate compute | n/a | None (no effect on outputs) | Medium | Validating perception or planning on real data |
| Feature flag | Runtime switch on code paths | None | None | Instant (flip flag) | Controlled by flag targeting | Medium | Decoupling deploy from release |

#### Rolling Update Baseline

A rolling update with $N$ desired replicas, a maximum surge $s$, and a maximum unavailable count $u$ keeps the number of ready replicas at or above $N-u$ and the total replicas at or below $N+s$ at all times. In Kubernetes Deployments, `maxSurge` and `maxUnavailable` default to 25% each (rounded; surge up, unavailable down), though defaults and rounding should be checked against the documentation for your version.

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: telemetry-ingest
spec:
  replicas: 8
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 2
      maxUnavailable: 0     # never reduce capacity during update
  selector:
    matchLabels: { app: telemetry-ingest }
  template:
    metadata:
      labels: { app: telemetry-ingest }
    spec:
      containers:
        - name: ingest
          image: ghcr.io/acme/telemetry-ingest@sha256:<digest>
          readinessProbe:
            httpGet: { path: /healthz, port: 8080 }
            periodSeconds: 5
```

Rolling updates provide no explicit evaluation point: the new version is mixed with the old for the duration of the roll, and "rollback" is another rolling update. Blue-green and canary add structure to exactly those weaknesses.

---

### Blue-Green Deployment

#### Mechanism

Two production-grade environments exist. At any time one is **live** (receives traffic) and the other is **idle** or **staging**.

1. Blue is live on version $v_1$.
2. Deploy version $v_2$ to green, with the same capacity, configuration, and dependencies as blue.
3. Validate green **without user traffic**: health checks, smoke tests, synthetic transactions, warm-up of caches and connection pools.
4. **Switch** traffic from blue to green in one operation.
5. Observe. If healthy, keep blue idle for a retention period; if not, switch back.
6. After the retention window, blue becomes the staging environment for the next release (or is decommissioned).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 310" role="img" aria-label="Blue-green and canary traffic routing">
<title>Blue-Green and Canary Traffic Routing (svg_diagram)</title>
<rect x="0" y="0" width="820" height="310" fill="#ffffff" />
<text x="410" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Blue-Green and Canary Traffic Routing (svg_diagram)</text>

<text x="20" y="52" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#111111`">Blue-Green</text>

<rect x="20" y="70" width="130" height="70" rx="8" fill="`#eef2f7`" stroke="`#333333`" />

<text x="85" y="102" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Router</text>

<text x="85" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">LB / selector / mesh</text>

<rect x="330" y="60" width="170" height="40" rx="6" fill="`#bbdefb`" stroke="`#333333`" />

<text x="415" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Blue (v1, live)</text>

<rect x="330" y="112" width="170" height="40" rx="6" fill="`#c8e6c9`" stroke="`#333333`" />

<text x="415" y="137" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Green (v2, idle)</text>

<line x1="150" y1="95" x2="328" y2="80" stroke="`#333333`" stroke-width="2.5" marker-end="url(#arw)" />

<line x1="150" y1="115" x2="328" y2="132" stroke="`#333333`" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arw)" />

<text x="240" y="76" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">100% to 0%</text>

<text x="240" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">0% to 100%</text>

<text x="520" y="110" font-family="sans-serif" font-size="12" fill="`#111111`">Atomic switch; rollback = switch back</text>

<text x="20" y="190" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#111111`">Canary</text>

<rect x="20" y="205" width="130" height="70" rx="8" fill="`#eef2f7`" stroke="`#333333`" />

<text x="85" y="237" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Router</text>

<text x="85" y="257" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">weighted split</text>

<rect x="330" y="195" width="170" height="40" rx="6" fill="`#bbdefb`" stroke="`#333333`" />

<text x="415" y="220" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Stable (v1)</text>

<rect x="330" y="247" width="170" height="40" rx="6" fill="`#fff9c4`" stroke="`#333333`" />

<text x="415" y="272" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Canary (v2)</text>

<line x1="150" y1="230" x2="328" y2="215" stroke="`#333333`" stroke-width="2.5" marker-end="url(#arw)" />

<line x1="150" y1="250" x2="328" y2="267" stroke="`#333333`" stroke-width="1.5" marker-end="url(#arw)" />

<text x="240" y="211" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">95% to 50% to 0%</text>

<text x="240" y="283" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">5% to 50% to 100%</text>

<text x="520" y="245" font-family="sans-serif" font-size="12" fill="`#111111`">Gradual shift, each step gated by health analysis</text>

</svg>

#### Switching Mechanisms

| Mechanism | How it works | Considerations |
| --- | --- | --- |
| Load balancer target-group swap | Change which pool receives traffic | Fast and atomic; existing connections may drain or persist depending on configuration |
| Service selector change (Kubernetes) | Change the label selector of a Service | New connections follow immediately; established connections can persist [Inference: exact behavior depends on proxy mode and connection tracking] |
| Service mesh / ingress routing | Change route weights to 100/0 or 0/100 | Fine control; also enables canary using the same mechanism |
| DNS record change | Point name at the other environment | Slow and unpredictable due to resolver and client caching (TTL not always honored); rollback inherits the same delay |
| Reverse-proxy configuration reload | Edit upstream definition | Simple for small deployments |
| Router/gateway at the edge for robots | Fleet API endpoint changes | Robots with cached endpoints may continue contacting the old environment; they must tolerate both |

#### Handling State

Blue-green is easiest for **stateless** services. State complicates it:

- **Shared database**: both environments typically use the same database. Schema changes must be backward compatible with *both* versions (expand/contract), otherwise rollback after the switch corrupts or breaks data access.
- **Sessions and connections**: long-lived connections (WebSocket, gRPC streams, MQTT sessions from robots) persist to the old environment unless drained. Use connection draining with a timeout and ensure clients reconnect gracefully.
- **Caches**: a cold cache in green causes a latency spike after switching; warm it before cutover.
- **Message queues and consumers**: during overlap, both environments might consume the same queue, causing double-processing or order changes; define which consumers are active and make handlers idempotent.
- **Scheduled jobs**: ensure cron-like jobs do not run in both environments simultaneously.
- **External side effects**: validation traffic must not trigger real-world effects (dispatching a robot, charging a customer). Use test tenants or simulated robots.

#### Example: Kubernetes Blue-Green with a Service Selector

```yaml
apiVersion: v1
kind: Service
metadata:
  name: planner-api
spec:
  selector:
    app: planner-api
    version: blue          # switch target
  ports:
    - port: 80
      targetPort: 8080
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: planner-api-green
spec:
  replicas: 3
  selector:
    matchLabels:
      app: planner-api
      version: green
  template:
    metadata:
      labels:
        app: planner-api
        version: green
    spec:
      containers:
        - name: planner-api
          image: ghcr.io/acme/planner-api@sha256:<digest>
          ports:
            - containerPort: 8080
          readinessProbe:
            httpGet: { path: /healthz, port: 8080 }
            periodSeconds: 5
```

A `planner-api-blue` Deployment is identical except for the `version: blue` labels and its image.

```bash
# 1. Deploy green and wait until ready
kubectl apply -f planner-api-green.yaml
kubectl rollout status deployment/planner-api-green

# 2. Validate green without production traffic
kubectl port-forward deployment/planner-api-green 8080:8080 &
curl -fsS http://localhost:8080/healthz && ./ci/smoke_tests.sh http://localhost:8080

# 3. Switch traffic
kubectl patch service planner-api \
  -p '{"spec":{"selector":{"app":"planner-api","version":"green"}}}'

# 4. Roll back instantly if needed
kubectl patch service planner-api \
  -p '{"spec":{"selector":{"app":"planner-api","version":"blue"}}}'
```

Placeholders such as `<digest>` must be replaced; resource names and API behavior may vary by cluster version and configuration.

#### Strengths, Weaknesses, and Fit

| Strengths | Weaknesses |
| --- | --- |
| Near-instant cutover and rollback | Roughly double the capacity during the transition |
| Full pre-switch validation in a production-like environment | All users or robots exposed at the switch (no gradual evidence) |
| Simple mental model | Data and schema compatibility burden; two environments can drift apart |
| No mixed-version traffic after the switch | Cold caches, connection draining, and long-lived sessions need handling |

**Blue-green in robotics**

- **Cloud and edge services** (fleet manager, task allocator, map server, API gateway) fit blue-green well, provided robot clients tolerate reconnecting and both versions speak a compatible protocol during overlap.
- **A/B partition updates on a robot** are a form of blue-green on a single device: the inactive slot receives the new image, the bootloader switches slots, and the old slot remains available for fallback (described under *Robot-Side Update Mechanics* below).
- **Redundant controllers**: where hardware supports a hot standby, the standby can be updated and validated first, then promoted. Whether this is acceptable depends on the safety architecture and certification constraints.

---

### Canary Deployment

#### Mechanism

A canary deployment sends a **small fraction** of production exposure to the new version while the rest stays on the stable version. Metrics from the canary are compared with a baseline. The decision for each step is one of: **promote** (increase exposure), **hold** (continue observing), or **roll back** (remove exposure).

```mermaid
flowchart TD
    A["Deploy canary version at low exposure"] --> B["Verify canary is ready and healthy"]
    B --> C["Observe for soak time"]
    C --> D{"Enough data collected?"}
    D -->|"no"| C
    D -->|"yes"| E{"Canary within guardrails vs baseline?"}
    E -->|"no"| F["Roll back: remove canary exposure"]
    E -->|"yes"| G{"Final step reached?"}
    G -->|"no"| H["Increase exposure"]
    H --> C
    G -->|"yes"| I["Promote canary to stable"]
    F --> J["Record findings and fix forward"]
```

#### Cohort Selection

| Selection method | Description | Notes |
| --- | --- | --- |
| Random percentage of requests | Router sends x% of requests to canary | Simple; one user may bounce between versions unless made sticky |
| Sticky by user/session/device | Hash identifier to assign consistently | Prevents flapping behavior; keeps experience coherent |
| By site, region, or customer tier | Choose less critical sites first | Good for fleets; correlated within a site |
| By hardware revision or configuration | Representative sampling across variants | Catches hardware-specific defects early |
| Employees / internal robots first | Internal cohort acts as canary | Low external risk; may be unrepresentative |
| Risk-based | Start with robots in low-hazard tasks or environments | Appropriate for physical systems |

A **stable hash** gives deterministic, monotonic cohorts: increasing the percentage only *adds* members, never reshuffles them. See the controller example below.

#### Canary versus Baseline Comparison

Comparing the canary to the *existing production fleet* can mislead, because the two populations differ in age (long-running instances accumulate state), load, and traffic mix. A more rigorous approach deploys a fresh **baseline** group running the *old* version alongside the canary, started at the same time with the same configuration and receiving comparable traffic, then compares canary against that baseline. Automated canary analysis systems (such as Kayenta, used with Spinnaker) follow this pattern, using statistical comparison of metric distributions [verify capabilities against current documentation].

#### What to Measure

| Category | Examples |
| --- | --- |
| Service golden signals | Latency percentiles, request rate, error rate, saturation (CPU, memory, queue depth) |
| Robot behavior | Mission success rate, task completion time, number of protective stops or e-stops, localization faults, path-planning failures, collision-avoidance interventions |
| Real-time health | Control-loop period and jitter, deadline misses, sensor-driver restarts |
| Resource and energy | CPU and memory per node, battery drain per mission, thermal throttling |
| Data quality | Message drop rate, timestamp anomalies, perception confidence distributions |
| Business | Throughput (items moved per hour), downtime, operator interventions |

Mix **leading indicators** (errors, restarts, resource anomalies) that appear quickly with **lagging indicators** (mission success, battery wear) that need longer soak. Some defects are time- or condition-dependent (battery cycles, thermal conditions, shift patterns, rare obstacles), so soak time must cover the relevant cycle.

#### Statistical Basis

**Detection probability.** If a defect causes failure with probability $q$ per unit (robot, request-batch, or mission) and the canary has $n$ independent units, then:

$$P(\text{detect}) = 1 - (1-q)^n$$

The canary size needed for detection probability $P$ is:

$$n \ge \frac{\ln(1-P)}{\ln(1-q)}$$

For $q = 0.02$ and $P = 0.95$:

$$n \ge \frac{\ln(0.05)}{\ln(0.98)} \approx 148.3$$

so about 149 units are required. This assumes independence; correlated failures (shared site, firmware batch, network segment) make real detection less reliable [Inference].

**Comparing failure rates.** To test whether the canary's failure proportion $\hat p_c$ (from $n_c$ units) exceeds the baseline's $\hat p_b$ (from $n_b$ units), a one-sided two-proportion z-test uses the pooled proportion $\hat p$:

$$z = \frac{\hat p_c - \hat p_b}{\sqrt{\hat p(1-\hat p)\left(\frac{1}{n_c} + \frac{1}{n_b}\right)}}$$

The approximation requires adequate counts of failures and successes in both groups; with few failures, exact methods (Fisher's exact test, Poisson or binomial tests) are more appropriate.

**Required sample size per group** to detect a true rate change from $p_0$ to $p_1$ with one-sided significance level $\alpha$ and power $1-\beta$:

$$n = \frac{\left(z_{1-\alpha} + z_{1-\beta}\right)^2 \left[p_0(1-p_0) + p_1(1-p_1)\right]}{(p_1 - p_0)^2}$$

Example: detecting an increase from $p_0 = 0.02$ to $p_1 = 0.04$ with $\alpha = 0.05$ ($z = 1.645$) and power 0.8 ($z = 0.8416$):

$$n = \frac{(2.4866)^2 \times 0.058}{0.0004} \approx 897$$

per group. This shows why small canaries cannot detect small regressions quickly: either the canary must be larger, the soak longer, or the guardrail threshold coarser.

**Multiple comparisons and peeking.** Evaluating many metrics at many time points inflates false alarms; repeatedly testing and stopping at the first significant result inflates error rates. Mitigate with a small set of pre-registered guardrail metrics, practical-significance thresholds (not only statistical), and sequential testing methods when continuous monitoring is required.

```python
from math import erf, sqrt


def two_proportion_z(fail_c: int, n_c: int, fail_b: int, n_b: int):
    """One-sided test: is the canary failure rate higher than baseline?
    Returns (z, p_value). Normal approximation; use exact tests for small counts."""
    p_c, p_b = fail_c / n_c, fail_b / n_b
    pooled = (fail_c + fail_b) / (n_c + n_b)
    se = sqrt(pooled * (1 - pooled) * (1 / n_c + 1 / n_b))
    if se == 0:
        return 0.0, 0.5
    z = (p_c - p_b) / se
    p_value = 0.5 * (1 - erf(z / sqrt(2)))   # P(Z >= z)
    return z, p_value


z, p = two_proportion_z(fail_c=6, n_c=200, fail_b=40, n_b=2000)
print(f"z={z:.3f}, p={p:.3f}")
```

**Output**

```text
z=0.942, p=0.173
```

A 3% canary failure rate versus a 2% baseline is not statistically distinguishable at these sample sizes, yet may still be practically important for a safety-relevant failure. The decision policy must state whether "not proven worse" is sufficient to proceed.

#### Example: Weighted Routing with a Service Mesh (Istio)

```yaml
apiVersion: networking.istio.io/v1beta1
kind: VirtualService
metadata:
  name: fleet-manager
spec:
  hosts:
    - fleet-manager
  http:
    - route:
        - destination:
            host: fleet-manager
            subset: stable
          weight: 95
        - destination:
            host: fleet-manager
            subset: canary
          weight: 5
```

A matching `DestinationRule` defines the `stable` and `canary` subsets by pod labels. API versions and field names depend on the mesh version.

#### Example: Automated Canary with Argo Rollouts

```yaml
apiVersion: argoproj.io/v1alpha1
kind: Rollout
metadata:
  name: fleet-manager
spec:
  replicas: 10
  selector:
    matchLabels: { app: fleet-manager }
  template:
    metadata:
      labels: { app: fleet-manager }
    spec:
      containers:
        - name: fleet-manager
          image: ghcr.io/acme/fleet-manager@sha256:<digest>
  strategy:
    canary:
      canaryService: fleet-manager-canary
      stableService: fleet-manager-stable
      trafficRouting:
        istio:
          virtualService:
            name: fleet-manager
            routes: [primary]
      steps:
        - setWeight: 5
        - pause: { duration: 10m }
        - analysis:
            templates:
              - templateName: error-rate
        - setWeight: 25
        - pause: { duration: 30m }
        - setWeight: 50
        - pause: {}              # wait for manual promotion
        - setWeight: 100
---
apiVersion: argoproj.io/v1alpha1
kind: AnalysisTemplate
metadata:
  name: error-rate
spec:
  metrics:
    - name: http-error-rate
      interval: 1m
      count: 5
      failureLimit: 1
      successCondition: result[0] < 0.02
      provider:
        prometheus:
          address: http://prometheus.monitoring:9090
          query: |
            sum(rate(http_requests_total{app="fleet-manager",status=~"5.."}[5m]))
            /
            sum(rate(http_requests_total{app="fleet-manager"}[5m]))
```

If an analysis step fails, the controller aborts the rollout and returns traffic to the stable version. Fields, defaults, and supported traffic routers vary between Argo Rollouts versions, so confirm against current documentation. Flagger is an alternative controller with similar functionality.

#### Canary Pitfalls

- **Too little traffic or too few units** to detect realistic regressions.
- **Unrepresentative cohort** (only one site, one hardware revision, or only internal users).
- **Confounded comparison** (canary versus aged production rather than a fresh baseline).
- **Metric lag**: advancing before slow indicators have time to appear.
- **Flapping sessions**: users or robots alternate between versions without stickiness, producing inconsistent behavior and corrupted analysis.
- **Shared dependencies**: a canary that writes data in a new format poisons the shared database for the stable version.
- **Silent data absence**: no data interpreted as "no problems".

---

### Staged (Ring-Based) Rollouts

#### Mechanism

A **staged rollout** (also called a phased or ring-based rollout) moves a release through ordered **rings**. Each ring is a cohort of targets, typically growing in size and criticality. Between rings sits a **gate**: a minimum soak time, a minimum amount of data, and health criteria. A failed gate halts and usually reverts the rollout.

| Ring | Typical members | Purpose |
| --- | --- | --- |
| Ring 0 | Developer and test robots, simulation, HIL rigs | Catch obvious failures; maximum observability |
| Ring 1 | Internal or friendly-customer robots, low-risk sites | Real environments with tolerant operators |
| Ring 2 | Canary share of customer fleet across hardware revisions | Representative evidence at small blast radius |
| Ring 3..n | Increasing percentages, region by region | Gradual expansion with checks |
| Final ring | Remaining fleet, critical sites last | Complete adoption |

#### Designing Rings

- **Percentage-based** rings (1%, 5%, 25%, 100%) scale easily; **cohort-based** rings (site A, region B) match organizational and risk boundaries. Combine them: percentage within selected sites.
- **Representativeness**: each early ring should include the diversity of hardware revisions, environments, and workloads present in the fleet; otherwise defects specific to a variant first appear in a late ring.
- **Critical systems last**: robots in safety-critical, high-value, or hard-to-access locations are updated only after wide evidence.
- **Time-zone or shift-based waves**: update when sites are idle or during maintenance windows; stagger across regions so a defect is detected before the next region begins.
- **Soak time per ring** should cover at least one full operating cycle relevant to the risk (shift, charging cycle, thermal cycle).
- **Eligibility preconditions**: robots update only when idle or docked, battery above threshold, no active safety-critical mission, and connectivity stable.
- **Catch-up for ineligible or offline robots**: a robot that is busy or offline when its ring starts must be updated later, under the same release and ring rules, without bypassing gates.
- **Kill switch and pause**: operators must be able to pause or abort any stage immediately, and automation must halt on its own when abort criteria trigger.

#### Declarative Policy Example

```yaml
release: fleet-2026.10.1
rings:
  - name: internal
    select: { group: test-robots }
    soak: 4h
    min_samples: 20
    abort_if: { failure_rate_gt: 0.05 }
  - name: canary
    select: { percent: 2, stratify_by: [hardware_rev, site_type] }
    soak: 24h
    min_samples: 100
    abort_if: { failure_rate_gt: 0.02, estop_rate_increase_gt: 0.5 }
  - name: wave-1
    select: { percent: 25 }
    soak: 24h
    min_samples: 500
    abort_if: { failure_rate_gt: 0.02 }
  - name: general
    select: { percent: 100, exclude: { group: critical-sites } }
    soak: 12h
  - name: critical
    select: { group: critical-sites }
    require_manual_approval: true
preconditions:
  robot_state: [idle, docked]
  battery_min_percent: 40
  update_window: "22:00-05:00 local"
on_insufficient_data: hold
on_abort: revert_updated_robots
```

#### Example: Ring Controller with Stable-Hash Cohorts

```python
import hashlib
import time
from dataclasses import dataclass
from typing import Iterable, Protocol


def bucket(robot_id: str, salt: str, buckets: int = 10_000) -> int:
    digest = hashlib.sha256(f"{salt}:{robot_id}".encode()).digest()
    return int.from_bytes(digest[:8], "big") % buckets


def in_cohort(robot_id: str, salt: str, percent: float) -> bool:
    """Monotonic: raising `percent` only adds robots, never reshuffles them.
    Using the release id as salt gives each release a different canary group."""
    return bucket(robot_id, salt) < int(percent / 100 * 10_000)


class Fleet(Protocol):
    def robot_ids(self) -> list[str]: ...
    def safe_to_update(self, robot_id: str) -> bool: ...


class Deployer(Protocol):
    def assign(self, robot_ids: Iterable[str], release: str) -> None: ...
    def revert(self, robot_ids: Iterable[str]) -> None: ...


class Metrics(Protocol):
    def outcomes(self, robot_ids: Iterable[str], release: str) -> tuple[int, int]:
        """Return (failures, total) for health checks or missions on `release`."""


@dataclass
class Ring:
    name: str
    percent: float
    soak_s: float
    max_failure_rate: float
    min_samples: int


class RolloutController:
    def __init__(self, release: str, rings: list[Ring], fleet: Fleet,
                 deployer: Deployer, metrics: Metrics, poll_s: float = 30.0):
        self.release, self.rings = release, rings
        self.fleet, self.deployer, self.metrics = fleet, deployer, metrics
        self.poll_s = poll_s
        self.updated: set[str] = set()

    def _catch_up(self, percent: float) -> None:
        """Assign robots that are in the cohort and currently safe to update.
        Re-evaluated every poll so robots that were busy get updated later."""
        for rid in self.fleet.robot_ids():
            if rid in self.updated or not in_cohort(rid, self.release, percent):
                continue
            if self.fleet.safe_to_update(rid):
                self.deployer.assign([rid], self.release)
                self.updated.add(rid)

    def run(self) -> dict:
        for ring in self.rings:
            deadline = time.monotonic() + ring.soak_s
            while True:
                self._catch_up(ring.percent)
                failures, total = self.metrics.outcomes(self.updated, self.release)
                if (total > 0 and total >= ring.min_samples
                        and failures / total > ring.max_failure_rate):
                    self.deployer.revert(sorted(self.updated))
                    return {"status": "rolled_back", "ring": ring.name,
                            "failures": failures, "total": total}
                if time.monotonic() >= deadline:
                    break
                time.sleep(self.poll_s)
            if total < ring.min_samples:       # fail closed: no data, no progress
                return {"status": "halted_insufficient_data",
                        "ring": ring.name, "total": total}
        return {"status": "completed", "updated": len(self.updated)}
```

**Example configuration**

```python
rings = [
    Ring("internal", percent=1,   soak_s=4 * 3600,  max_failure_rate=0.05, min_samples=20),
    Ring("canary",   percent=5,   soak_s=24 * 3600, max_failure_rate=0.02, min_samples=100),
    Ring("wave-1",   percent=25,  soak_s=24 * 3600, max_failure_rate=0.02, min_samples=500),
    Ring("general",  percent=100, soak_s=0,         max_failure_rate=0.02, min_samples=0),
]
```

**Output** (illustrative)

```text
{'status': 'halted_insufficient_data', 'ring': 'canary', 'total': 61}
```

**Design notes**

- The release identifier as hash salt rotates which robots serve as canaries across releases, spreading risk instead of repeatedly burdening the same robots; the trade-off is that a given robot's history of canary participation varies.
- When data is insufficient the controller **holds** rather than advancing; the robots already updated stay on the new version unless policy requires reverting.
- `revert` should itself be gated by robot state: a robot mid-mission is reverted at the next safe moment.
- Production implementations also need persistence of controller state, idempotent assignment, rate limiting of downloads, audit logging, and manual approval hooks.

#### Bandwidth and Load Management

Updating many robots simultaneously creates a **thundering herd** on artifact servers and networks. Use randomized jitter in download start times, content delivery networks or site-local caches/mirrors, delta updates, rate limits per site, and separate the *download* phase (any time) from the *apply* phase (restricted to safe windows).

---

### Robot-Side Update Mechanics

Fleet strategies ultimately depend on how a single robot applies an update. A common design is **A/B (dual-slot) updating**, which provides device-level blue-green behavior.

```mermaid
stateDiagram-v2
    [*] --> RunningSlotA
    RunningSlotA --> Downloading: update assigned and preconditions met
    Downloading --> Verifying: image written to inactive slot B
    Verifying --> RunningSlotA: signature or hash check failed
    Verifying --> Rebooting: image verified
    Rebooting --> TrialBootSlotB: bootloader selects slot B and increments boot counter
    TrialBootSlotB --> RunningSlotB: health checks pass and slot B marked good
    TrialBootSlotB --> RollbackReboot: health fails or boot counter exceeded
    RollbackReboot --> RunningSlotA: bootloader reverts to slot A
    RunningSlotB --> [*]
```

Key elements:

- **Inactive-slot write**: the running system is never modified during download.
- **Verification** of cryptographic signature and checksum before switching.
- **Trial boot with a boot counter**: the bootloader attempts the new slot a limited number of times; if the OS or application does not confirm health, it reverts automatically (for example, U-Boot environment variables such as a boot counter and an "upgrade available" flag are commonly used for this pattern).
- **Health confirmation** by an application-level check: critical services up, sensors detected, safety controller communicating, network reachable.
- **Preconditions**: robot idle or docked, battery above threshold, no safety-critical task, update window respected.
- **Persistent data compatibility** so the old slot can still run after rollback (calibration, maps, configuration, databases).

Frameworks such as Mender, RAUC, SWUpdate, and OSTree-based systems implement variants of this; features and configuration differ, so verify against current documentation.

#### Pull-Based Desired-State Reconciliation

Robots are often offline or busy, so **push** deployment is brittle. A common alternative: the fleet service stores a **desired release** per robot (or cohort). A robot-side agent periodically *pulls* its desired state, applies it when preconditions allow, and reports the *actual* state and health. This naturally supports catch-up, offline robots, retries, and staged exposure by changing which desired release each cohort sees.

---

### Robotics-Specific Considerations

| Constraint | Implication for strategy |
| --- | --- |
| Physical consequences | Prefer more rings, longer soak, simulation and HIL before any real robot, and reduced-authority modes (lower speed, geofenced area, supervisor present) for early cohorts |
| Mixed-version fleets | Interfaces between robots, fleet services, and infrastructure must be backward and forward compatible across all concurrently supported versions; test the skew matrix |
| Missions in progress | Never interrupt a task; update at safe states; define behavior for update requests during missions |
| Intermittent connectivity | Use pull-based reconciliation, resumable downloads, and eventual consistency |
| Hardware diversity | Stratify rings by hardware revision, sensor suite, and firmware level |
| Correlated failure domains | Sites, networks, and hardware batches fail together; avoid putting a whole failure domain in the same early ring, and avoid concentrating all early rings in one domain |
| Slow-appearing defects | Include battery wear, thermal, and long-duration indicators; extend soak time accordingly |
| Safety certification | Changes to safety functions may require re-validation before any rollout; keep safety-certified components on a separate, stricter release track |
| Data and map formats | Use expand/contract migrations so rollback remains possible |
| Limited observability on edge | Ensure each ring has enough telemetry (and enough local buffering if offline) to judge health |
| Human operators | Notify operators of updates and provide a path to halt local updates |

**Pre-canary techniques** reduce exposure before real robots receive a build:

- **Simulation regression** and **fault-injection** suites on the exact artifact.
- **Hardware-in-the-loop** testing on representative rigs.
- **Shadow mode**: run the new perception or planning module on live sensor data on real robots while its outputs are logged and compared but not executed, then promote to active control only after agreement criteria are met.
- **Restricted-authority first run**: the new version initially operates with reduced speed or in a limited zone under supervision.

---

### Health Evaluation and Automated Decisions

#### Decision Logic

For each stage the controller should evaluate, in order:

1. **Liveness and readiness**: are the new instances or robots running and reporting?
2. **Data sufficiency**: have at least `min_samples` events or the minimum soak time been reached?
3. **Guardrails vs. baseline**: error rate, latency, resource use, mission success, safety events within thresholds?
4. **Safety triggers**: any protective-stop, collision-avoidance, or safety-controller anomaly beyond threshold causes immediate abort regardless of other metrics.
5. **Outcome**: promote, hold, or roll back.

| Situation | Policy |
| --- | --- |
| Guardrail breached | Roll back automatically |
| Metrics ambiguous or borderline | Hold and extend soak; escalate to human review |
| No data or telemetry gap | Hold (fail closed), alert |
| Safety-relevant event | Immediate abort and revert, incident review |
| Healthy for full soak | Promote to next stage |

#### Practical Threshold Guidance

- Define thresholds **before** the rollout, not during.
- Use **relative** thresholds (canary versus baseline) and **absolute** floors (never allow an error rate above a fixed limit).
- Prefer **rates per unit of exposure** (failures per mission, per hour of operation) rather than raw counts, because ring sizes differ.
- Exclude known-unrelated noise (for example, scheduled maintenance, a network outage at one site) with documented rules, not ad-hoc judgment.

---

### Rollback and Recovery Design

| Mechanism | Used by | Speed | Requirement |
| --- | --- | --- | --- |
| Switch traffic back | Blue-green, canary | Seconds | Old environment still running and compatible with current data |
| Reduce canary weight to 0 | Canary | Seconds to minutes | Stable version unaffected |
| Slot revert | On-robot A/B update | Reboot time | Old slot intact and data compatible |
| Redeploy previous digest | Any | Minutes | Previous artifact retained and verified |
| Flag kill switch | Feature flags | Seconds | Flag evaluated at runtime; default-safe |
| Fix forward | Any | Hours | Rollback impossible or riskier (irreversible migration) |

Rollback principles:

- **Test rollback** regularly, including under realistic conditions and on robots with updated data.
- **Retain** the previous known-good artifacts and manifest for the support window.
- **Backward-compatible persistence**: schema, map, and calibration changes use expand/contract so the previous version can still read data written by the new version during the transition.
- **Mixed outcome handling**: after a partial rollback, the fleet briefly contains robots on both versions; this combination must itself be a supported state.
- **Automatic versus manual**: automate rollback for clear, fast-appearing failures (crash loops, failed health checks, safety triggers); keep humans in the loop for ambiguous or business-impacting decisions.

---

### Related Techniques: Feature Flags, Dark Launches, and A/B Testing

| Technique | Purpose | Notes |
| --- | --- | --- |
| Feature flag | Ship code deactivated and enable at runtime for chosen targets | Separates deployment from release; each flag doubles the states to test; remove stale flags |
| Dark launch | Run new code path in production without user-visible effect | Used to measure load and correctness before exposure |
| Shadow traffic / shadow mode | Mirror real inputs to the new version; compare outputs | Output side effects must be suppressed; doubled compute cost |
| A/B test | Randomly assign variants to measure an outcome metric | Statistical inference for product decisions; not a substitute for safety canarying |
| Kill switch | Immediate disablement of a feature | Needs a safe default and must work without redeploy or network if possible |

For robots, a flag that changes motion behavior is a **safety-relevant configuration**: it needs the same review, testing, and audit trail as a code change, and a defined safe default if the flag service is unreachable.

---

### Choosing a Strategy

| Scenario | Suggested approach | Reason |
| --- | --- | --- |
| Stateless cloud service, need instant rollback | Blue-green | Atomic cutover, full pre-validation |
| Risky change to a high-traffic service | Canary with automated analysis | Limits exposure and provides evidence |
| Fleet of robots across many sites | Staged rollout with rings, stratified cohorts, pull-based updates | Controls blast radius over long-lived heterogeneous fleet |
| New perception or planning algorithm | Simulation, then shadow mode, then restricted-authority canary | Validate behavior without physical risk first |
| Firmware or OS image on each robot | A/B slot update inside a staged rollout | Device-level rollback plus fleet-level gating |
| Breaking protocol change between robots and cloud | Expand/contract plus version negotiation; support both versions during transition | Avoids a flag day |
| Small team, low risk, simple service | Rolling update with good readiness probes | Lowest overhead |
| Safety-certified function change | Separate release track with re-validation, then conservative staged rollout | Compliance and risk |

---

### Common Pitfalls and Best Practices

**Pitfalls**

- **Treating the switch as the only risk**: ignoring data and schema compatibility makes rollback after cutover unsafe.
- **Unvalidated green**: switching without smoke tests, warm-up, or dependency checks.
- **Canary without success criteria**: "watch the dashboards" instead of pre-defined, automated guardrails.
- **Advancing on absent data**: silence interpreted as health.
- **Unrepresentative or correlated cohorts**: early rings from one site or hardware revision.
- **Insufficient soak** for slow, condition-dependent defects.
- **Rebuilding artifacts per stage** rather than promoting one verified artifact.
- **Updating robots mid-mission** or at low battery.
- **Untested rollback**: reversion paths exercised for the first time during an incident.
- **Unsupported version skew**: assuming the fleet is uniform.
- **Flag sprawl**: undocumented flags that create untested combinations.
- **No human override**: inability to pause, abort, or exclude specific robots or sites quickly.

**Best Practices**

- Promote one **immutable, signed artifact** (referenced by digest) through all stages.
- Define **abort criteria, guardrail metrics, and soak times** in version-controlled policy before starting.
- Use **fail-closed** logic for missing or conflicting data.
- Design cohorts with **stable hashing** and **stratification** across hardware, site, and workload; place critical systems last.
- Validate with **simulation, HIL, fault injection, and shadow mode** before real-world exposure.
- Make **compatibility** a first-class property: version negotiation, expand/contract data changes, and tested skew matrices.
- Prefer **pull-based desired-state reconciliation** for fleets with intermittent connectivity.
- **Rehearse rollback**, and retain previous artifacts and manifests.
- Record every rollout (who, what, when, which rings, outcomes) for **audit and learning**, and convert each incident into an automated check or a policy change.

---

**Conclusion**

Blue-green, canary, and staged rollouts are complementary tools for controlling the risk of change. Blue-green delivers fast, reversible cutover after thorough pre-switch validation; canary limits exposure while gathering evidence through baseline comparison and statistical analysis; staged rollouts propagate a release across a heterogeneous fleet through gated rings. For robotic systems the same ideas must be adapted to physical risk, robot state, mixed-version operation, intermittent connectivity, and safety certification, using device-level A/B updates, pull-based reconciliation, stratified cohorts, shadow and restricted-authority stages, and automated fail-closed health gates.

**Related Topics**

- Progressive delivery controllers (Argo Rollouts, Flagger, Spinnaker)
- Service mesh traffic management and weighted routing
- Automated canary analysis and sequential statistical testing
- Feature flag management and kill switches
- OTA update frameworks, A/B partitions, and bootloader rollback
- Fleet management and desired-state reconciliation
- Database and data-schema migrations (expand/contract)
- Shadow mode and dark launching for perception and planning
- Observability: SLOs, golden signals, and robot telemetry
- Fault injection and chaos engineering for rollout validation
- Release manifests, artifact signing, and provenance
- Incident response, rollback drills, and post-incident reviews