## Operational Design Domain Specification


### Definition and Purpose

An **Operational Design Domain (ODD)** is the set of operating conditions under which a given automated system, or one of its features, is specifically designed to function. It defines *where*, *when*, and *under which circumstances* the system is intended to work, and by implication where it is **not** intended to work. An **ODD Specification** is the documented, structured, and verifiable statement of that domain.

The term was popularized by SAE J3016 (driving automation levels), where the ODD is defined as the operating conditions under which a driving automation system or feature is specifically designed to function, including but not limited to environmental, geographical, and time-of-day restrictions, and the presence or absence of certain traffic or roadway characteristics. The concept has since been generalized across robotics and automation: autonomous mobile robots (AMRs), agricultural machines, drones, mining vehicles, inspection robots, and service robots all benefit from an explicit ODD.

**Key Points**

- The ODD is a property of a **system or feature**, not of the environment alone. The same environment can fall inside one robot's ODD and outside another's.
- It is a **design-time contract** that constrains requirements, verification, validation, safety argumentation, and operations.
- An ODD is only useful if it is **observable at runtime**: the system (or its operators) must be able to determine whether current conditions are inside or outside the ODD.
- It supports a clear **ODD exit strategy**: what the system must do when conditions leave the ODD, or are predicted to.
- Relevant references include SAE J3016, ISO 34503 (taxonomy for ODD in road vehicle automation), ASAM OpenODD (machine-readable ODD format under development), BSI PAS 1883 (ODD taxonomy for automated driving systems), UL 4600 (safety case for autonomous products), and ISO 21448 (SOTIF). Some of these are automotive in origin; applying them to other robotic domains typically requires adaptation. Confirm current editions before citing.

### ODD vs. Related Concepts

| Concept | Scope | Question Answered | Typical Owner |
| --- | --- | --- | --- |
| **Operational Design Domain (ODD)** | Conditions the system is designed to handle | Under what conditions is the system intended to operate? | Systems / safety engineering |
| **Concept of Operations (ConOps)** | Stakeholder-level operational vision | How will the system be used, by whom, and why? | Systems engineering with stakeholders |
| **Operating Environment** | Actual conditions that exist | What conditions actually occur at the site? | Site / domain experts |
| **Operational Envelope** | Physical or performance limits of the machine | What are the machine's capability limits (speed, payload, slope)? | Mechanical / controls engineering |
| **Scenario Catalog** | Specific situations within or beyond the ODD | Which concrete situations must be handled? | Verification / test engineering |
| **Operational Domain (OD)** | Broader domain in which the system might be encountered | Where might the system end up in reality (including outside ODD)? | Safety engineering |

The relationship is often depicted as nested sets: the **ODD** is a subset of the real **operating environment** the system may encounter. Everything outside the ODD but plausibly reachable must have a defined mitigation (detection, minimal risk maneuver, handover, or prevention).

```mermaid
flowchart TD
    A[Stakeholder Needs and ConOps] --> B[ODD Definition]
    B --> C[ODD Specification Document]
    C --> D[System Requirements]
    C --> E[Safety Analysis: Hazards, SOTIF, FMEA]
    C --> F[Scenario Catalog and Test Plan]
    C --> G[Runtime ODD Monitor Requirements]
    D --> H[Design and Implementation]
    E --> H
    G --> H
    F --> I[Verification and Validation]
    H --> I
    I -->|Findings| B
    G --> J[Operations: ODD Exit Handling]
    J -->|Field data| B
```

### Why ODD Specification Matters in Robotics and Automation

Robotic systems operate in the physical world, where unbounded variability makes exhaustive verification impossible. The ODD makes the problem tractable:

- **Bounds the verification space**: tests, simulations, and safety arguments target a defined domain rather than "everything".
- **Prevents unintended use**: operators and integrators know what the robot is and is not designed for.
- **Drives requirements**: perception range, braking distance, thermal tolerance, and localization accuracy all depend on the ODD.
- **Supports safety cases**: standards such as UL 4600 expect an explicit statement of the operating context in the safety argument.
- **Enables runtime safety**: an ODD monitor can trigger degraded modes or safe stops when the system leaves its domain.
- **Supports regulatory and customer communication**: a precise ODD clarifies liability boundaries and approval scope.
- **Enables incremental expansion**: teams can grow the ODD in controlled steps (for example, from indoor dry floors to mixed indoor/outdoor) with traceable evidence.

### Structure of an ODD Specification

A complete ODD specification typically includes the following parts. Section names vary by organization.

1. **Scope and System Identification**: system, feature, version, and intended purpose.
2. **ODD Taxonomy and Attributes**: the structured list of conditions (see next section).
3. **In-ODD and Out-of-ODD Definitions**: explicit boundaries, including thresholds and units.
4. **ODD Monitoring Concept**: how conditions are sensed or inferred at runtime.
5. **ODD Exit and Degradation Strategy**: required behavior on exit or on predicted exit.
6. **Assumptions and Dependencies**: infrastructure, operator behavior, supporting systems.
7. **Verification and Validation Coverage Mapping**: which scenarios and tests cover which ODD regions.
8. **Change Management and Versioning**: how the ODD evolves under configuration control.
9. **Traceability**: links to stakeholder needs, hazards, requirements, and tests.

### ODD Taxonomy: Attribute Categories

An ODD is decomposed into **attributes** organized in categories. The classification below is adapted from the automotive taxonomies (ISO 34503, BSI PAS 1883) and generalized to robotics and automation. Choose the categories relevant to the application.

| Category | Example Attributes (Robotics and Automation) |
| --- | --- |
| **Physical Infrastructure / Terrain** | Floor type (concrete, epoxy, tile), flatness, slope limits, ramps, thresholds, door types, aisle width, elevators, uneven ground, stairs (present/absent) |
| **Environmental Conditions** | Temperature range, humidity, precipitation, wind, dust, fog, ambient light level, sunlight glare, vibration, EMI, altitude |
| **Objects and Dynamic Elements** | Presence of humans, forklifts, other robots, animals, pallets, carts; object size/speed ranges; reflective or transparent objects |
| **Connectivity and Digital Infrastructure** | Wi-Fi/5G coverage, latency bounds, GNSS availability, fiducial or beacon availability, map availability and freshness |
| **Operational Constraints** | Speed limits, payload range, operating hours, shift patterns, mission types, geofenced zones, operator presence requirements |
| **Human Factors and Organization** | Operator training level, supervision mode, bystander training, site rules |
| **Task and Process Conditions** | Product types, batch sizes, tolerances, changeover frequency, workpiece variability |
| **System State and Health (Enabling Conditions)** | Battery state of charge, sensor health, calibration validity, software version, payload secured |

Note that **system state and health** conditions are sometimes treated as *enabling conditions* separate from the environmental ODD. Distinguishing the two clarifies whether a boundary violation stems from the world or from the machine. [Inference] Practitioners differ on where to draw this line; document the convention you adopt.

### Attribute Specification: Making Boundaries Precise

Each attribute should be specified so it can be **verified** and, where possible, **monitored**. A good attribute entry includes:

- **Name and category**
- **Type**: enumerated, numeric range, boolean, or spatial
- **Allowed values or range** with units
- **Boundary handling**: inclusive or exclusive limits, hysteresis, dwell time
- **Observability**: how it is measured or inferred at runtime, with expected accuracy
- **Source of truth**: sensor, map, infrastructure, operator declaration, or external service
- **Rationale**: why the limit exists
- **Out-of-range behavior**: reference to the exit strategy

**Example ODD attribute table for a warehouse AMR**

| ID | Category | Attribute | In-ODD Definition | Observability | Out-of-Range Response |
| --- | --- | --- | --- | --- | --- |
| ODD-ENV-01 | Environment | Ambient temperature | $5\,^\circ\mathrm{C} \le T \le 40\,^\circ\mathrm{C}$ | On-board thermistor | Reduce duty, then stop and notify |
| ODD-ENV-02 | Environment | Ambient lighting | Indoor lighting $\ge 50$ lux at floor level | Camera exposure statistics, site survey | Slow speed, then stop if localization degrades |
| ODD-INF-01 | Infrastructure | Floor slope | $\le 3^\circ$ along travel path | Mapped and IMU-verified | Mark zone as excluded in map |
| ODD-INF-02 | Infrastructure | Floor surface | Dry sealed concrete or epoxy | Site declaration, wheel-slip estimator | Reduce speed; stop on persistent slip |
| ODD-DYN-01 | Dynamic objects | Personnel presence | Trained personnel and unaccompanied visitors permitted in shared aisles | Safety-rated sensing | Speed-and-separation behavior |
| ODD-CON-01 | Connectivity | Wi-Fi latency | Round-trip $\le 200\,\mathrm{ms}$ 95th percentile | Heartbeat monitoring | Continue autonomous local task, then hold |
| ODD-OPS-01 | Operations | Payload mass | $0\,\mathrm{kg}$ to $250\,\mathrm{kg}$ | Load cell | Refuse job above limit |
| ODD-HLT-01 | System health | Localization confidence | Above configured threshold | Localization estimator covariance | Stop and request assistance |

All numeric values here are illustrative and not universal; actual values must come from stakeholder needs, hazard analysis, and system capability evidence.

### Visualizing the ODD and Its Boundaries

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 460" width="100%" role="img" aria-label="Nested domains: Operating Environment, ODD, and Nominal Operation (svg_diagram)">
<title>Nested Domains: Operating Environment, ODD, and Nominal Operation (svg_diagram)</title>
<rect x="0" y="0" width="780" height="460" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">Nested Domains: Operating Environment, ODD, and Nominal Operation (svg_diagram)</text>
<ellipse cx="390" cy="240" rx="340" ry="180" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="390" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Reachable Operating Environment (outside ODD requires detection or prevention)</text>
<ellipse cx="390" cy="250" rx="240" ry="120" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="390" y="155" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Operational Design Domain (ODD)</text>
<ellipse cx="390" cy="260" rx="130" ry="60" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="390" y="255" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold">Nominal Operation</text>
<text x="390" y="273" text-anchor="middle" font-family="sans-serif" font-size="11">(full performance)</text>
<text x="180" y="370" text-anchor="middle" font-family="sans-serif" font-size="11">Outside ODD: safe state,</text>
<text x="180" y="386" text-anchor="middle" font-family="sans-serif" font-size="11">refusal to operate, or handover</text>
<text x="600" y="345" text-anchor="middle" font-family="sans-serif" font-size="11">ODD edge: degraded mode,</text>
<text x="600" y="361" text-anchor="middle" font-family="sans-serif" font-size="11">reduced speed, warnings</text>
<text x="390" y="435" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Conceptual diagram; region sizes are not to scale</text>
</svg>

### Static, Dynamic, and Derived ODD Elements

Attributes differ in how quickly they change and how they are determined:

- **Static (scenery) elements**: rarely change during a mission (floor plan, slopes, fixed racks). Often captured in maps and site surveys.
- **Dynamic elements**: change during operation (people, vehicles, doors opening, temperature drift, lighting changes).
- **Digital and infrastructure elements**: communications, positioning services, and map currency.
- **Derived conditions**: computed from combinations (for example, "low-traction condition" from surface type plus moisture plus wheel-slip estimate).

Distinguishing these helps decide *who* checks a condition (site acceptance test, commissioning, or runtime monitor) and *how often*.

### Expressing ODD Boundaries Formally

An ODD can be represented as a predicate over an attribute vector $\mathbf{x}$ describing current conditions:

$$\text{InODD}(\mathbf{x}) = \bigwedge_{i=1}^{n} \left( x_i \in \mathcal{D}_i \right)$$

where $\mathcal{D}_i$ is the allowed domain (interval, set, or region) for attribute $i$. Real ODDs often include **conditional** or **coupled** constraints, for example a lower maximum speed in low-light, giving domains that depend on other attributes:

$$v_{\max}(\mathbf{x}) = \begin{cases} v_{\text{nominal}} & \text{if } E \ge E_{\text{high}} \\ v_{\text{reduced}} & \text{if } E_{\text{low}} \le E < E_{\text{high}} \\ 0 & \text{if } E < E_{\text{low}} \end{cases}$$

where $E$ is illuminance. To avoid chatter at boundaries, monitors typically use **hysteresis** with distinct entry and exit thresholds, so a condition that exits the ODD at threshold $\theta_{\text{exit}}$ re-enters only past $\theta_{\text{enter}}$, where $\theta_{\text{enter}}$ is stricter than $\theta_{\text{exit}}$ in the safe direction.

**Example (Python) of a simple ODD predicate with hysteresis**

```python
from dataclasses import dataclass, field

@dataclass
class HysteresisBand:
    """Boolean condition with separate enter/exit thresholds (higher is safer)."""
    exit_below: float    # leave ODD when value drops below this
    enter_above: float   # re-enter only when value rises above this
    inside: bool = True

    def update(self, value: float) -> bool:
        if self.inside and value < self.exit_below:
            self.inside = False
        elif not self.inside and value > self.enter_above:
            self.inside = True
        return self.inside

@dataclass
class OddMonitor:
    lux: HysteresisBand = field(default_factory=lambda: HysteresisBand(40.0, 55.0))
    temp_min_c: float = 5.0
    temp_max_c: float = 40.0
    max_payload_kg: float = 250.0

    def evaluate(self, lux: float, temp_c: float, payload_kg: float,
                 localization_ok: bool) -> dict:
        checks = {
            "lighting": self.lux.update(lux),
            "temperature": self.temp_min_c <= temp_c <= self.temp_max_c,
            "payload": 0.0 <= payload_kg <= self.max_payload_kg,
            "localization": localization_ok,
        }
        checks["in_odd"] = all(checks.values())
        return checks

if __name__ == "__main__":
    monitor = OddMonitor()
    print(monitor.evaluate(lux=80, temp_c=22, payload_kg=120, localization_ok=True))
    print(monitor.evaluate(lux=35, temp_c=22, payload_kg=120, localization_ok=True))
    print(monitor.evaluate(lux=50, temp_c=22, payload_kg=120, localization_ok=True))
    print(monitor.evaluate(lux=60, temp_c=22, payload_kg=120, localization_ok=True))
```

**Output**

```plaintext
{'lighting': True, 'temperature': True, 'payload': True, 'localization': True, 'in_odd': True}
{'lighting': False, 'temperature': True, 'payload': True, 'localization': True, 'in_odd': False}
{'lighting': False, 'temperature': True, 'payload': True, 'localization': True, 'in_odd': False}
{'lighting': True, 'temperature': True, 'payload': True, 'localization': True, 'in_odd': True}
```

The third evaluation remains outside the ODD at 50 lux because re-entry requires exceeding the stricter `enter_above` threshold of 55 lux. The example is a teaching sketch, not a safety-certified implementation.

### ODD Exit and Degradation Strategy

For every attribute or combination that can leave the ODD, the specification should state what the system does. Typical response tiers:

1. **Prevent**: refuse to start a mission if pre-conditions are outside the ODD (for example, payload above limit).
2. **Warn and adapt**: reduce speed, increase safety margins, or restrict to a subset of tasks.
3. **Degrade**: operate with reduced functionality (for example, single-lane, teleoperated, or slow mode).
4. **Request intervention**: alert an operator or remote supervisor and wait, when timing allows.
5. **Minimal Risk Condition (MRC)**: bring the system to a state with acceptably low residual risk, such as a controlled stop at a safe location or parking brake engaged. For automated driving, SAE J3016 formalizes this as the *minimal risk condition* achieved by a *minimal risk maneuver*; robotics practice uses analogous concepts, often called a *safe state* in machinery safety.
6. **Emergency stop / protective stop**: immediate safety-rated stop when hazards are imminent.

```mermaid
stateDiagram-v2
    [*] --> InODD_Nominal
    InODD_Nominal --> InODD_Nominal: Conditions stable
    InODD_Nominal --> ODD_Boundary: Attribute approaches limit
    ODD_Boundary --> InODD_Nominal: Conditions recover (hysteresis satisfied)
    ODD_Boundary --> Degraded: Limit crossed, degraded capability available
    ODD_Boundary --> MinimalRiskManeuver: Limit crossed, no safe degraded mode
    Degraded --> InODD_Nominal: Conditions restored and validated
    Degraded --> MinimalRiskManeuver: Further degradation or timeout
    MinimalRiskManeuver --> MinimalRiskCondition: Safe state achieved
    MinimalRiskCondition --> AwaitingIntervention: Operator notified
    AwaitingIntervention --> InODD_Nominal: Verified recovery and authorized restart
    InODD_Nominal --> ProtectiveStop: Imminent hazard detected
    Degraded --> ProtectiveStop: Imminent hazard detected
    ProtectiveStop --> AwaitingIntervention: Safe reset procedure
```

The specification should define, for each transition, the **trigger condition**, **maximum reaction time** (a requirement derived from hazard analysis), and **authority** (system, operator, or remote supervisor).

### Runtime ODD Monitoring

An ODD is only enforceable if the system can tell whether it is inside it. Common monitoring approaches:

- **Direct sensing**: temperature, illuminance, payload, tilt, battery state.
- **Map and geofence checks**: zone-based restrictions from a validated map.
- **Infrastructure signals**: beacons, RFID, door interlocks, area scanners, and site control systems.
- **Inference**: estimating conditions such as surface friction or lighting adequacy from indirect measurements (wheel slip, image statistics). Such estimates carry uncertainty that must be characterized. [Inference] Uncertainty bounds generally need to be established empirically for each platform and environment.
- **Operator declaration**: humans certify conditions that cannot be sensed (for example, "area cleared of non-trained personnel").
- **Health monitoring**: sensor diagnostics, calibration checks, software integrity, and watchdogs.

Design questions for each monitored attribute:

- What is the **measurement accuracy** and how does it map to boundary margins?
- What is the **detection latency**, and does it fit within the required reaction time?
- What is the **failure mode of the monitor itself** (false positives cause nuisance stops; false negatives cause unsafe operation)?
- Does the monitor need **independence** from the function it supervises (a safety-integrity consideration to be decided during safety analysis)?

### Deriving Requirements from the ODD

Each ODD attribute typically produces requirements across disciplines. Maintain **traceability** from attribute to requirement to test.

| ODD Attribute | Example Derived Requirement (illustrative) |
| --- | --- |
| ODD-ENV-01 Temperature range | "The system shall meet its performance requirements across the specified ambient temperature range." |
| ODD-INF-01 Floor slope | "The drive system shall traverse the maximum specified slope with maximum payload while maintaining stopping performance." |
| ODD-DYN-01 Personnel presence | "The system shall detect personnel in the protective field and stop before contact within the derived stopping distance." |
| ODD-CON-01 Wi-Fi latency | "The system shall enter a defined hold state if heartbeat is lost for longer than the configured timeout." |
| ODD-HLT-01 Localization confidence | "The system shall stop and request assistance when localization confidence falls below the specified threshold for longer than the configured duration." |

Also derive **monitoring requirements** (for example, "The system shall determine ODD compliance at least every X ms") and **exit behavior requirements** (for example, "The system shall achieve a safe state within Y seconds of ODD exit"). Specific numeric values come from hazard analysis and performance studies, not from the ODD document alone.

### ODD and Safety Analysis

The ODD interacts closely with safety engineering:

- **Hazard analysis and risk assessment (for example, ISO 12100, HARA in ISO 26262, HAZOP)** should be performed *within* the ODD and at its boundaries. Hazards at boundaries and just outside are often the most critical.
- **SOTIF (ISO 21448)** concerns hazards arising from functional insufficiencies and reasonably foreseeable misuse, not just faults. ODD boundaries and triggering conditions (for example, unusual lighting) are central to SOTIF thinking. ISO 21448 originates in road vehicles; robotics practitioners often adapt its concepts.
- **Safety cases (UL 4600)** ask for an explicit argument that the operational context is well characterized and that the system detects and handles departures from it.
- **Foreseeable misuse** analysis asks how users might operate the system beyond its ODD, and what design measures (physical, procedural, informational) discourage or prevent this.

### Verification and Validation Coverage

Testing should demonstrate correct behavior **inside** the ODD, at its **edges**, and in **defined exit** scenarios.

**Coverage dimensions**

- **Attribute coverage**: each attribute exercised across its range, including boundary values (boundary-value analysis).
- **Combinatorial coverage**: interactions between attributes (for example, low light and wet floor and high payload). Full Cartesian coverage is generally infeasible, so techniques such as pairwise or $t$-way combinatorial testing, risk-weighted sampling, and scenario-based sampling are used.
- **Scenario coverage**: concrete scenarios from the scenario catalog mapped to ODD regions.
- **Exit and recovery coverage**: transitions to degraded and safe states, and recovery.
- **Monitor coverage**: verification that ODD monitors correctly detect exits, including sensor faults and edge cases.

The size of a full factorial test space grows multiplicatively:

$$N_{\text{full}} = \prod_{i=1}^{n} |L_i|$$

where $|L_i|$ is the number of discretized levels for attribute $i$. For example, 8 attributes with 5 levels each give $5^8 = 390{,}625$ combinations, which illustrates why sampling strategies are needed.

**Example (Python) of pairwise-style reduction concept using a greedy selection**

```python
import itertools
import random

def all_pairs(params: dict) -> set:
    pairs = set()
    keys = list(params)
    for a, b in itertools.combinations(keys, 2):
        for va in params[a]:
            for vb in params[b]:
                pairs.add(((a, va), (b, vb)))
    return pairs

def covered_pairs(case: dict) -> set:
    items = list(case.items())
    return {(items[i], items[j]) for i in range(len(items)) for j in range(i + 1, len(items))}

def greedy_pairwise(params: dict, candidates: int = 200, seed: int = 0) -> list:
    rng = random.Random(seed)
    remaining = all_pairs(params)
    suite = []
    while remaining:
        best_case, best_gain = None, -1
        for _ in range(candidates):
            case = {k: rng.choice(v) for k, v in params.items()}
            gain = len(covered_pairs(case) & remaining)
            if gain > best_gain:
                best_case, best_gain = case, gain
        suite.append(best_case)
        remaining -= covered_pairs(best_case)
    return suite

if __name__ == "__main__":
    odd_levels = {
        "lighting": ["low", "medium", "high"],
        "floor": ["dry", "damp"],
        "payload": ["empty", "half", "full"],
        "people": ["none", "sparse", "dense"],
        "wifi": ["good", "degraded"],
    }
    suite = greedy_pairwise(odd_levels)
    full = 1
    for v in odd_levels.values():
        full *= len(v)
    print(f"Full factorial: {full} cases; greedy pairwise suite: {len(suite)} cases")
```

**Output**

```plaintext
Full factorial: 108 cases; greedy pairwise suite: 12 cases
```

The suite size printed by the greedy algorithm can vary with the random seed and candidate count. Dedicated tools (for example, NIST ACTS, PICT) generate more compact covering arrays. Pairwise coverage is a heuristic that catches many but not all interaction faults; safety-critical interactions may require higher-strength coverage or targeted tests.

**Simulation and field evidence**

- Use simulation to explore edges safely and at scale, with the caveat that simulator fidelity limits what conclusions can be drawn (the "sim-to-real gap").
- Use controlled physical trials for boundary conditions that simulation cannot represent well.
- Collect **operational data** from deployments to confirm that assumed ODD conditions match reality and to detect frequent ODD exits.

### Machine-Readable ODD Representations

Structured ODD descriptions enable automated consistency checking, test generation, runtime configuration, and traceability. Formats range from simple YAML/JSON to emerging standards such as **ASAM OpenODD** (a domain-specific language for formalizing ODDs, primarily developed for automotive but conceptually reusable). Verify the current status and syntax of OpenODD against the ASAM documentation before adopting it.

**Example (YAML) generic ODD description**

```yaml
odd:
  id: ODD-AMR-WH-001
  version: 1.2.0
  system: Warehouse AMR, Feature: Autonomous Tote Transport
  status: draft
  attributes:
    environment:
      ambient_temperature_c: {min: 5, max: 40}
      illuminance_lux_floor: {min: 50}
      humidity_rh_percent: {max: 85, condensing: false}
    infrastructure:
      floor_surface: [sealed_concrete, epoxy]
      max_slope_deg: 3
      min_aisle_width_m: 1.8
    dynamic_objects:
      personnel: {allowed: true, training_required: false, mode: shared_aisles}
      manual_forklifts: {allowed: true, crossing_zones_only: true}
    connectivity:
      wifi_rtt_ms_p95: {max: 200}
      map_age_days: {max: 30}
    operations:
      payload_kg: {min: 0, max: 250}
      max_speed_mps: 1.5
      hours: "24x7"
  enabling_conditions:
    battery_soc_percent: {min: 20}
    localization_confidence: {min_level: nominal}
    sensor_health: all_safety_sensors_ok
  exit_strategy:
    - trigger: illuminance_lux_floor < 50
      response: reduce_speed_then_stop_if_localization_degrades
    - trigger: wifi_rtt_ms_p95 > 200
      response: continue_local_task_then_hold
    - trigger: personnel_in_protective_field
      response: protective_stop
  traceability:
    needs: [SN-03, SN-07]
    hazards: [HAZ-004, HAZ-011]
    requirements: [SYS-041, SYS-112]
```

**Example (Python) schema-style validation of the ODD file**

```python
import yaml

REQUIRED_TOP = {"id", "version", "system", "attributes", "exit_strategy", "traceability"}
REQUIRED_TRACE = {"needs", "hazards", "requirements"}

def validate_odd(path: str) -> list[str]:
    with open(path) as f:
        doc = yaml.safe_load(f)["odd"]
    errors = []
    missing = REQUIRED_TOP - doc.keys()
    if missing:
        errors.append(f"missing top-level keys: {sorted(missing)}")
    trace = doc.get("traceability", {})
    for key in REQUIRED_TRACE:
        if not trace.get(key):
            errors.append(f"traceability.{key} is empty")
    if not doc.get("exit_strategy"):
        errors.append("no exit strategy defined")
    for i, rule in enumerate(doc.get("exit_strategy", [])):
        if not {"trigger", "response"} <= rule.keys():
            errors.append(f"exit_strategy[{i}] lacks trigger or response")
    return errors

if __name__ == "__main__":
    for e in validate_odd("odd_amr_wh_001.yaml"):
        print("ERROR:", e)
    print("Validation complete")
```

**Output**

```plaintext
Validation complete
```

(Output shown assumes the YAML above is complete and valid; with omissions, `ERROR:` lines would print before the final line.)

### Process for Developing an ODD Specification

```mermaid
flowchart LR
    A[Review ConOps and stakeholder needs] --> B[Survey sites and candidate environments]
    B --> C[Select relevant taxonomy categories]
    C --> D[Define attributes, ranges, and units]
    D --> E[Define monitoring and observability per attribute]
    E --> F[Define exit and degradation strategy]
    F --> G[Hazard analysis at and beyond boundaries]
    G -->|New hazards or gaps| D
    G --> H[Review with stakeholders, safety, and test teams]
    H -->|Changes needed| D
    H -->|Approved| I[Baseline and version ODD]
    I --> J[Derive requirements and test coverage]
    J --> K[Operate, collect field data, and refine]
    K -->|Expansion or correction| D
```

**Practical steps**

1. **Start from the ConOps**: extract the intended missions, sites, users, and constraints.
2. **Characterize real environments**: site surveys, measurements (lux, slope, floor friction, Wi-Fi maps), and interviews with operators.
3. **Choose granularity**: enough detail to be verifiable, not so much that it becomes unmaintainable.
4. **Define each attribute precisely** with units, limits, and rationale.
5. **Decide observability**: what can be measured on board, in infrastructure, or declared by humans.
6. **Design exit behavior** alongside the boundaries, not as an afterthought.
7. **Cross-check with hazard analysis**: adjust the ODD if hazards at the boundary cannot be mitigated.
8. **Review with stakeholders** including operators, maintainers, safety officers, and customers.
9. **Baseline and control changes** through configuration management.
10. **Plan ODD expansion** as staged, evidence-backed increments.

### Worked Example: Outdoor Agricultural Inspection Robot

**System**: A tracked robot that autonomously traverses orchard rows to collect imagery for crop health assessment.

**Intended purpose**: Autonomous row traversal and image capture with supervisory oversight from a remote operator.

**Selected ODD attributes (illustrative)**

| Category | Attribute | In-ODD Definition | Monitor | Out-of-Range Response |
| --- | --- | --- | --- | --- |
| Terrain | Row surface | Compacted soil or grass, no standing water | Terrain classifier plus operator declaration | Skip row and notify |
| Terrain | Side slope | $\le 10^\circ$ | IMU tilt with map slope | Stop and hold; request assistance |
| Environment | Rain | None to light drizzle | Rain sensor | Return to shelter or halt |
| Environment | Wind | $\le 10\,\mathrm{m/s}$ | Anemometer or weather feed | Halt mission |
| Environment | Illumination | Daylight, avoiding low sun angle glare toward cameras | Time and sun-angle model, camera exposure | Pause imaging or reschedule |
| Objects | People | Trained workers only, expected outside travel rows | Perception plus geofenced work zones | Slow, stop, and announce |
| Objects | Animals | Small animals tolerated; large animals trigger stop | Perception | Stop and hold |
| Connectivity | GNSS | RTK fix or float quality above threshold | GNSS status | Reduce speed; stop if positioning degrades below threshold |
| Health | Battery | State of charge sufficient to return to base | Battery model | Return to base |

**Exit behavior example**: on loss of RTK-quality positioning inside a tree row (where canopy can obstruct signals), the robot reduces speed, attempts fallback localization (for example, row-following with local sensing), and if confidence remains insufficient, stops in the row, activates lights and audio alerts, and notifies the supervisor. Whether row-following fallback provides adequate safety is a design judgment that requires validation for the specific orchard geometry. [Inference]

**Excluded from the ODD (explicit non-ODD statements)**: public roads, steep terraces beyond the slope limit, heavy rain, unsupervised public access areas, and night operation (unless later added via a validated ODD extension).

Explicit **non-ODD statements** are as valuable as inclusions: they prevent assumptions of capability and support foreseeable-misuse analysis.

### ODD Extension and Evolution

Products are commonly deployed with a narrow initial ODD and expanded over time.

**Extension workflow**

1. Propose the change (new floor type, higher speed, night operation).
2. Perform impact analysis on hazards, requirements, monitors, and tests.
3. Update the ODD specification and version identifier.
4. Execute additional verification and validation for the new region.
5. Update safety case and operator documentation.
6. Release with configuration control so that deployed units know which ODD version they operate under.

Track **ODD version** alongside software and hardware versions so that field incidents can be tied to the exact ODD the system was released under.

Metrics that can inform whether the ODD matches reality:

- **ODD exit rate**: frequency of exits per operating hour, by attribute.
- **Nuisance stop rate**: exits that later prove to be false alarms.
- **Intervention rate**: how often humans must assist after exits.
- **Coverage of encountered conditions**: how much of observed field data falls within tested regions.

A simple exit rate metric is:

$$\lambda_{\text{exit},i} = \frac{N_{\text{exit},i}}{T_{\text{op}}}$$

where $N_{\text{exit},i}$ is the number of exits attributed to attribute $i$ over total operating time $T_{\text{op}}$. Persistently high $\lambda_{\text{exit},i}$ suggests either an overly optimistic ODD or an inadequate design for that region.

### Common Pitfalls

- **Vague attributes** (for example, "good lighting", "flat floor"): unverifiable and unmonitorable. Use quantities, units, and measurement methods.
- **ODD defined by the environment only**: ignoring that capability depends on the system, so the same site may be in-ODD for one robot and out-of-ODD for another.
- **No exit strategy**: boundaries without defined responses leave behavior undefined exactly when risk rises.
- **Unobservable boundaries**: specifying conditions the system cannot detect leads to silent violations.
- **Ignoring coupled conditions**: individual attributes may be acceptable while combinations (wet floor and high payload and slope) are not.
- **Overstated ODD to satisfy commercial pressure**: evidence must match the claimed domain.
- **Static documents**: unversioned ODDs drift from deployed reality.
- **Confusing ODD with operational envelope**: machine limits (maximum torque) are not the same as environmental applicability, although they interact.
- **Neglecting human and organizational conditions**: operator training, site rules, and supervision assumptions belong in the ODD or its assumptions, otherwise safety arguments rest on unstated premises.
- **Treating the ODD as purely a safety artifact**: it also drives performance, reliability, maintenance, and commercial positioning.

### Quality Checklist for an ODD Specification

| Criterion | Question |
| --- | --- |
| Completeness | Are all relevant categories addressed, including human and infrastructure factors? |
| Precision | Does each attribute have units, ranges, and boundary semantics? |
| Observability | Is there a defined way to determine each attribute's state at runtime or at commissioning? |
| Consistency | Do attributes, exit strategies, and assumptions agree with each other and with the ConOps? |
| Exit coverage | Does every boundary have a defined response and reaction time? |
| Traceability | Are attributes linked to needs, hazards, requirements, and tests? |
| Testability | Can each attribute region be exercised in simulation or physical tests? |
| Versioning | Is the ODD baselined, versioned, and change-controlled? |
| Explicit exclusions | Are non-ODD conditions and foreseeable misuse addressed? |
| Evidence | Is there data or analysis supporting each limit? |

### Tooling and Ecosystem

| Purpose | Common Options |
| --- | --- |
| ODD description formats | YAML/JSON schemas, ASAM OpenODD, SysML models, spreadsheets |
| Simulation for ODD coverage | Gazebo, NVIDIA Isaac Sim, Webots, CoppeliaSim, CARLA (automotive-focused), vendor simulators |
| Scenario description | ASAM OpenSCENARIO, custom scenario DSLs, behavior-tree-based test scripts |
| Combinatorial test generation | NIST ACTS, Microsoft PICT, custom covering-array generators |
| Requirements management | IBM DOORS, Jama Connect, Polarion, Codebeamer, Doorstop |
| Runtime monitoring frameworks | ROS 2 diagnostics and lifecycle nodes, custom safety monitors, PLC-based safety logic |
| Model-based systems engineering | Cameo Systems Modeler, Capella, Enterprise Architect |

Tool features and standard maturity change over time; confirm against current documentation. [Unverified] The degree of ASAM OpenODD adoption outside automotive is not well established.

### Relevant Standards and References

- **SAE J3016**: Taxonomy and definitions for driving automation systems (origin of the ODD concept in its modern form).
- **ISO 34503**: Road vehicles, test scenarios for automated driving systems, specification for operational design domain.
- **BSI PAS 1883**: Operational Design Domain taxonomy for an automated driving system.
- **ASAM OpenODD**: Concept and language for machine-readable ODD specification.
- **ISO 21448 (SOTIF)**: Safety of the intended functionality.
- **UL 4600**: Standard for safety for the evaluation of autonomous products.
- **ISO 12100**: Safety of machinery, risk assessment and risk reduction.
- **ISO 10218-1/-2**: Safety requirements for industrial robots.
- **ISO 3691-4**: Driverless industrial trucks and their systems.
- **ISO 13849-1 and IEC 62061**: Safety-related control system performance and functional safety of machinery.
- **ISO/IEC/IEEE 29148**: Requirements engineering processes and products.

Applicability depends on domain, jurisdiction, and product type; confirm current editions and local regulations.

### Conclusion

An Operational Design Domain Specification converts an informal statement of "where the robot should work" into a precise, verifiable, and monitorable contract between stakeholders, engineers, safety assessors, and operators. By decomposing conditions into well-defined attributes, defining explicit boundaries and non-ODD exclusions, specifying runtime observability and exit behavior, and maintaining traceability to hazards, requirements, and tests, teams can bound verification effort, strengthen safety arguments, and expand capability in controlled, evidence-based increments. A well-maintained ODD remains a living artifact, refined by field data and controlled through versioned change management.

### Related Topics

**Next Steps**

- Concept of Operations development
- Stakeholder requirements elicitation and analysis
- Hazard analysis and risk assessment for robotic systems (HAZOP, FMEA, STPA)
- Safety of the Intended Functionality (SOTIF) and triggering conditions
- Minimal risk condition and safe-state design
- Runtime monitoring and safety supervisor architectures
- Scenario-based testing and scenario catalog engineering
- Combinatorial and risk-based test coverage strategies
- Simulation fidelity and sim-to-real validation
- Safety case construction (UL 4600, GSN)
- Requirements traceability and configuration management
- Field data collection and ODD refinement