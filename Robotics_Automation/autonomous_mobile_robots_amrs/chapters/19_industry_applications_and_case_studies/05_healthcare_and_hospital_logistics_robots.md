## Healthcare and Hospital Logistics Robots


### Scope and Motivation

Healthcare and hospital logistics robots are Autonomous Mobile Robots (AMRs) that move materials, specimens, medications, meals, linens, waste, and supplies through clinical buildings, or that perform related facility services such as disinfection and telepresence. They operate in **dynamic, human-dense, safety-critical, regulated indoor environments**: shared corridors, elevators, automatic doors, patient rooms, and strict infection-control zones.

Main drivers:

- **Workforce relief**: nurses and support staff spend significant time on non-clinical transport and fetching tasks.
- **Reliability and traceability**: timestamped, authenticated, chain-of-custody deliveries for medications and specimens.
- **Infection control**: reduced human handling in clean and soiled flows, and automated disinfection.
- **Throughput and cost**: predictable delivery times and 24/7 availability for night shifts and low-staffing periods.
- **Safety**: fewer strain injuries from pushing heavy carts.

**Key Points**

- Hospital AMRs are more building-integration problems than navigation problems. Elevators, doors, access control, and clinical information systems determine whether a deployment works.
- Safe behavior around vulnerable people (patients on crutches, children, visually impaired visitors, staff rushing) is a first-class requirement.
- Most logistics robots are not medical devices, but some functions (telepresence, UV-C disinfection) may fall under medical-device or radiation-safety regulation. [Unverified] Classification depends on jurisdiction and intended-use claims.
- Fleet management, priority handling, and graceful degradation matter as much as onboard autonomy.

### Robot Categories

| Category | Typical Payload or Function | Key Design Features | Example Uses |
| --- | --- | --- | --- |
| Delivery robots with lockable drawers | Medications, specimens, small supplies | Badge/PIN authentication, tamper logs, optional temperature control | Pharmacy to ward, ward to lab |
| Tugs (tow robots) | Carts, bins, linen and meal trolleys | Cart-coupling mechanism, high towed load | Linen, meals, waste, sterile supplies |
| Autonomous cart or shelf-lifting platforms | Shelves, totes | Lift mechanism, compact footprint | Central sterile supply, pharmacy |
| Mobile manipulators | Fetching items, opening drawers, pressing buttons | Arm, gripper, perception for clinical objects | Supply fetching, stocking rooms |
| UV-C disinfection robots | Disinfection of rooms | UV-C source, occupancy detection, interlocks | Discharge room turnover, operating rooms |
| Telepresence robots | Remote physician or family presence | Camera, display, audio, stable driving | Remote consults, isolation wards |
| Guidance and reception robots | Wayfinding and information | Speech, display, route escort | Visitor guidance |
| Patient-transport platforms | Beds, wheelchairs | Heavy load, strict safety | Mostly pilots and niche deployments |

Example product lines include hospital tug robots (for instance the long-established TUG family), elevator-riding delivery robots, UV-C disinfection robots, and mobile manipulators for nursing support tasks. [Unverified] Company ownership, product names, and availability change frequently, so verify the current market before relying on any specific vendor.

### Operating Environment and Constraints

| Constraint | Why It Matters | Design Response |
| --- | --- | --- |
| Elevators | Multi-floor deliveries depend on shared, often crowded elevators | Elevator API or relay integration, wait-time modeling, off-peak routing, dedicated service-elevator priority |
| Automatic and fire doors | Doors block routes and are life-safety devices | Door controller integration, fire-alarm awareness, never obstruct fire doors |
| Narrow corridors and crowds | Beds, gurneys, visitors, and staff share space | Human-aware navigation, yielding, pull-over behavior, speed limits |
| Clean vs. soiled flows | Cross-contamination risk | Route zoning, separate robots or bins, decontamination procedures |
| Wireless dead spots and interference | Elevators and shielded rooms weaken connectivity | Roaming Wi-Fi, offline-capable autonomy, conservative timeouts |
| Flooring and thresholds | Elevator gaps, thresholds, wet floors | Wheel and suspension design, threshold detection, slip-aware speed |
| Quiet and patient-sensitive areas | Noise and movement can disturb patients | Quiet-hours behavior, reduced audible alerts, restricted zones |
| Privacy | Cameras near patients | Minimized data retention, blurring, policy and consent review |

### System Architecture

```mermaid
flowchart TD
    subgraph CLIN["Clinical and Facility Systems"]
        EHR["EHR and order systems"]
        LIS["Laboratory system"]
        PHARM["Pharmacy system"]
        WMS["Supply and logistics system"]
        BMS["Building systems: elevators, doors, fire alarm"]
    end
    subgraph FLEET["Fleet Management"]
        API["Integration gateway"]
        TASK["Task queue and priority manager"]
        ALLOC["Task allocator"]
        TRAFFIC["Traffic and resource manager"]
        AUDIT["Audit and chain-of-custody log"]
    end
    subgraph ROBOT["On-Robot Autonomy"]
        SENSE["Sensors: LiDAR, depth cameras, bumpers, cliff sensors"]
        LOC["Localization and map"]
        PLAN["Global and local planners"]
        SOCIAL["Human-aware behaviors"]
        SAFETY["Safety controller"]
        PAYLOAD["Payload module: locks, authentication, temperature"]
    end
    EHR --> API
    LIS --> API
    PHARM --> API
    WMS --> API
    API --> TASK --> ALLOC --> TRAFFIC
    TRAFFIC --> PLAN
    BMS <--> TRAFFIC
    SENSE --> LOC --> PLAN
    SENSE --> SOCIAL --> PLAN
    PLAN --> SAFETY
    PAYLOAD --> AUDIT
    SAFETY --> AUDIT
```

Design principles:

- **Separation of concerns**: the fleet manager decides *what* to do and in what order. The robot decides *how* to move safely. The safety controller can always override both.
- **Offline tolerance**: a robot that loses connectivity should finish or safely hold its current task instead of freezing in a corridor.
- **Idempotent, auditable tasks**: each task has a unique ID, state transitions, and timestamps, so retries do not cause duplicate deliveries.
- **Fail-safe payloads**: drawers stay locked unless the authenticated recipient is present.

### Sensing, Localization, and Navigation

#### Sensor Suite

| Sensor | Role | Hospital-Specific Considerations |
| --- | --- | --- |
| 2D/3D LiDAR | Localization, obstacle detection | Glass walls and reflective floors cause artifacts |
| Depth cameras | Low obstacles, overhanging objects (IV poles, bed rails) | Lighting variation, transparent objects |
| Cliff and floor sensors | Stairs, elevator gaps | Essential near elevators and stairwells |
| Bumpers and contact sensors | Last-resort collision detection | Soft, cleanable materials |
| Wheel encoders and IMU | Odometry | Smooth flooring reduces slip, but thresholds disturb IMU |
| Wi-Fi, BLE, or fiducials (optional) | Localization aids in featureless corridors | Coverage and maintenance overhead |
| Microphones and speakers | Announcements, human interaction | Volume limits, patient sensitivity |

#### Mapping and Localization

Typical practice is to build a map with SLAM (Simultaneous Localization and Mapping) once, curate it, and then localize against it with a particle-filter or scan-matching method (for example AMCL, Adaptive Monte Carlo Localization). Curation adds:

- **Virtual walls and keep-out zones** (operating rooms, isolation rooms, construction areas).
- **Speed zones** (slow near nurse stations, pediatric areas, and intersections).
- **Semantic waypoints** (pharmacy dock, elevator lobby, ward pickup points).
- **One-way or preferred-direction corridors** to reduce head-on conflicts.

Maps need maintenance because layouts change (temporary equipment, renovations). Deployments usually include a process for detecting map drift and remapping.

#### Human-Aware Navigation

Static costmaps are insufficient in corridors full of people. Common techniques:

- **Inflation layers**: cost decays with distance $d$ from an obstacle, for example $c(d) = c_{max}\,e^{-\alpha (d - r_{robot})}$ for $d > r_{robot}$, with $\alpha$ tuned for comfort margins.
- **Proxemics-based social layers**: higher cost in front of and beside detected people than behind them.
- **Yielding and pull-over behaviors**: stop or move aside when a bed, gurney, or fast-moving group approaches.
- **Predictable motion**: smooth velocities and consistent side-of-corridor preference, which make the robot's intentions legible to staff.

#### Speed and Stopping Distance

A safe maximum speed follows from the stopping distance, where $v$ is speed, $t_r$ is system reaction time, and $a$ is braking deceleration:

$$d_{stop} = v\,t_r + \frac{v^2}{2a}$$

Example: $v = 1.0\text{ m/s}$, $t_r = 0.3\text{ s}$, $a = 0.5\text{ m/s}^2$ gives $d_{stop} = 0.3 + 1.0 = 1.3\text{ m}$. This must be smaller than the distance at which the sensors reliably detect a person, including the worst sensing conditions and the payload mass. Towed carts and heavy payloads increase stopping distance and require lower speeds.

### Building and Clinical Systems Integration

#### Elevators

Elevator use is the most failure-prone part of a deployment. Common integration patterns:

1. **Vendor API or dispatcher interface**: the fleet manager requests a car, receives assignment and door state, and commands floor selection.
2. **Relay or dry-contact panel**: a controller module triggers hall and car calls electrically.
3. **Physical button pressing**: a mobile manipulator presses buttons. This is the most flexible and the least reliable.

The robot must handle: waiting for the correct car, boarding with people present, safe positioning inside, detecting floor arrival, and exiting. During elevator transit, localization must switch from the floor map to an elevator-car context and then to the destination floor map (map switching with pose re-initialization).

#### Doors, Access Control, and Alarms

- **Automatic doors**: triggered via door controllers or access-control integration.
- **Restricted areas**: authorization rules for pharmacy, isolation, and sterile areas.
- **Fire and evacuation events**: the robot must not block exits, must stop or retreat from fire-door zones on alarm, and should follow a defined emergency behavior. [Unverified] Specific requirements vary with local fire codes and the hospital's safety policy.

#### Clinical and Logistics Information Systems

Typical interfaces:

- **HL7 v2 messages** (for example admission-discharge-transfer and order messages) and **HL7 FHIR** REST resources for orders, patients, and locations.
- Laboratory and pharmacy systems for specimen and medication requests.
- Hospital logistics or asset systems for supplies, linens, and meals.
- A **staff-facing app or kiosk** for ad-hoc requests, confirmations, and status.

Integrations should exchange the minimum data needed: a task ID, pickup and drop-off locations, priority, and a recipient role or authentication token, instead of unnecessary patient details.

#### Multi-Vendor Interoperability

Hospitals often run robots from several vendors. Open-RMF (Robotics Middleware Framework) is an open-source effort to coordinate heterogeneous fleets and shared infrastructure (doors, lifts, traffic lanes), with origins tied to healthcare deployments in Singapore. [Unverified] Adoption level and supported integrations vary by version and vendor.

```mermaid
sequenceDiagram
    participant Staff as Ward Staff
    participant Fleet as Fleet Manager
    participant Robot as Delivery Robot
    participant Lift as Elevator Controller
    participant Log as Audit Log
    Staff->>Fleet: "Request medication delivery (task ID, priority)"
    Fleet->>Robot: "Assign task, route to pharmacy"
    Robot->>Fleet: "Arrived at pharmacy"
    Fleet->>Robot: "Pharmacist loads drawer and authenticates"
    Robot->>Log: "Drawer locked, load recorded"
    Robot->>Fleet: "Request elevator to floor 3"
    Fleet->>Lift: "Call car, hold doors"
    Lift-->>Fleet: "Car arrived, doors open"
    Fleet->>Robot: "Board and select floor 3"
    Robot->>Lift: "Floor 3 selected"
    Lift-->>Robot: "Arrived floor 3"
    Robot->>Staff: "Arrived, request badge or PIN"
    Staff->>Robot: "Authenticate"
    Robot->>Log: "Drawer unlocked, recipient recorded"
    Robot->>Fleet: "Task complete, return to dock"
```

(svg_diagram) of the delivery task lifecycle:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" role="img" aria-label="Delivery task lifecycle (svg_diagram)">
<rect x="0" y="0" width="760" height="230" fill="#ffffff" />
<text x="380" y="24" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Delivery Task Lifecycle (svg_diagram)</text>
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#13293d">
<rect x="12" y="70" width="110" height="70" rx="6" fill="#dceaf7" stroke="#1f4e79" stroke-width="1.5" />
<text x="67" y="100">Request</text>
<text x="67" y="115">EHR, LIS, app</text>
<rect x="137" y="70" width="110" height="70" rx="6" fill="#dceaf7" stroke="#1f4e79" stroke-width="1.5" />
<text x="192" y="100">Prioritize and</text>
<text x="192" y="115">allocate robot</text>
<rect x="262" y="70" width="110" height="70" rx="6" fill="#dceaf7" stroke="#1f4e79" stroke-width="1.5" />
<text x="317" y="100">Load and</text>
<text x="317" y="115">lock payload</text>
<rect x="387" y="70" width="110" height="70" rx="6" fill="#dceaf7" stroke="#1f4e79" stroke-width="1.5" />
<text x="442" y="100">Navigate,</text>
<text x="442" y="115">doors, elevator</text>
<rect x="512" y="70" width="110" height="70" rx="6" fill="#dceaf7" stroke="#1f4e79" stroke-width="1.5" />
<text x="567" y="100">Authenticate</text>
<text x="567" y="115">and hand over</text>
<rect x="637" y="70" width="110" height="70" rx="6" fill="#dceaf7" stroke="#1f4e79" stroke-width="1.5" />
<text x="692" y="100">Return, charge,</text>
<text x="692" y="115">decontaminate</text>
</g>
<g stroke="#1f4e79" stroke-width="2" marker-end="url(#arrowhead)">
<line x1="122" y1="105" x2="136" y2="105" />
<line x1="247" y1="105" x2="261" y2="105" />
<line x1="372" y1="105" x2="386" y2="105" />
<line x1="497" y1="105" x2="511" y2="105" />
<line x1="622" y1="105" x2="636" y2="105" />
</g>
<g font-family="sans-serif" font-size="10" text-anchor="middle" fill="#444444">
<text x="380" y="175">Every transition is timestamped in the audit log.</text>
<text x="380" y="192">Failures (blocked route, elevator timeout, failed authentication) trigger retry, reroute, or staff escalation.</text>
</g>
</svg>

### Fleet Management and Task Allocation

#### Task Model

A task usually carries: ID, pickup and drop-off locations, priority class (for example STAT, urgent, routine, scheduled), required payload capability (locked drawer, cart tow, temperature control), earliest and latest times, authentication requirement, and state (queued, assigned, in progress, blocked, completed, failed).

#### Allocation

Common approaches:

- **Priority queue plus nearest capable robot**: simple and explainable. Used in the example below.
- **Cost-matrix assignment (Hungarian algorithm)**: minimizes total cost across simultaneous tasks and robots.
- **Auction or market-based allocation**: robots bid using cost estimates, which scales well and tolerates failures.
- **Scheduling with time windows**: for recurring flows such as meal and linen rounds.

A typical cost for assigning robot $i$ to task $j$ is:

$$c_{ij} = w_1\,t^{pick}_{ij} + w_2\,t^{carry}_{j} + w_3\,\max(0,\;t^{eta}_{ij} - t^{deadline}_{j}) + w_4\,\Delta b_{ij}$$

where $t^{pick}$ is travel time to the pickup, $t^{carry}$ is delivery travel time, the third term penalizes lateness, and $\Delta b$ is battery consumption. Hard constraints (capability, authorization, minimum battery reserve) exclude infeasible pairs before the optimization.

#### Traffic Management

- **Reservation of shared resources**: elevators, narrow corridors, doorways, and charging docks.
- **Deadlock and livelock prevention**: corridor reservation, priority rules, pull-over bays, and timeouts with re-planning. Multi-robot path-finding methods such as Conflict-Based Search are often adapted to lane-based hospital maps.
- **Charging strategy**: opportunistic charging during idle time, with a reserve threshold so that a robot never runs out of battery mid-delivery.

#### Fleet Sizing

For task arrival rate $\lambda$ (tasks per hour), average task cycle time $T_c$ (hours, including pickup, delivery, waiting, and return), and target utilization $\rho_{target}$:

$$N = \left\lceil \frac{\lambda\,T_c}{\rho_{target}} \right\rceil$$

Example: $\lambda = 40$ tasks/h and $T_c = 12$ min give an offered load of $40 \times 0.2 = 8$ robots. At $\rho_{target} = 0.7$, the fleet size is $N = \lceil 8/0.7 \rceil = 12$. Utilization targets below 100 % leave headroom for bursts, charging, and failures. For deadline-sensitive flows, queueing models (Erlang-C) or discrete-event simulation with realistic elevator delays give better estimates than this first-order formula.

**Example**

The following Python program runs a simplified dispatcher on a small hospital graph with an elevator wait penalty, capability and battery constraints, and priorities, then computes fleet size.

```python
import heapq, math

EDGES = {
    ("Pharmacy", "CorrA"): 30, ("Lab", "CorrA"): 25, ("CorrA", "ElevL1"): 20,
    ("ElevL1", "ElevL3"): 45, ("ElevL3", "CorrW3"): 20,
    ("CorrW3", "Ward3A"): 30, ("CorrW3", "Ward3B"): 35, ("CorrA", "Dock"): 40,
}
GRAPH = {}
for (a, b), w in EDGES.items():
    GRAPH.setdefault(a, {})[b] = w
    GRAPH.setdefault(b, {})[a] = w

ELEVATOR_WAIT_S = 40          # expected wait when boarding an elevator
DRAIN_PCT_PER_S = 0.004       # battery drain while driving
MIN_RESERVE_PCT = 20.0

def shortest(src, dst):
    dist = {src: 0.0}
    pq = [(0.0, src)]
    while pq:
        d, u = heapq.heappop(pq)
        if u == dst:
            return d
        if d > dist.get(u, math.inf):
            continue
        for v, w in GRAPH[u].items():
            nd = d + w + (ELEVATOR_WAIT_S if (v == "ElevL1" and u == "CorrA")
                          or (v == "ElevL3" and u == "CorrW3") else 0)
            if nd < dist.get(v, math.inf):
                dist[v] = nd
                heapq.heappush(pq, (nd, v))
    return math.inf

robots = {
    "R1": {"at": "Pharmacy", "batt": 85.0, "caps": {"locked", "cart"}},
    "R2": {"at": "Lab",      "batt": 30.0, "caps": {"locked"}},
    "R3": {"at": "Dock",     "batt": 95.0, "caps": {"cart"}},
}
tasks = [
    {"id": "T1", "prio": 1, "t": 0, "src": "Lab",      "dst": "Pharmacy", "need": "locked"},
    {"id": "T2", "prio": 2, "t": 1, "src": "Pharmacy", "dst": "Ward3A",   "need": "locked"},
    {"id": "T3", "prio": 3, "t": 2, "src": "Dock",     "dst": "Ward3B",   "need": "cart"},
    {"id": "T4", "prio": 3, "t": 3, "src": "Dock",     "dst": "Ward3A",   "need": "cart"},
]

def dispatch(tasks, robots):
    plan = []
    for task in sorted(tasks, key=lambda x: (x["prio"], x["t"])):
        best = None
        for rid, r in robots.items():
            if task["need"] not in r["caps"]:
                continue
            to_pick = shortest(r["at"], task["src"])
            carry = shortest(task["src"], task["dst"])
            back = shortest(task["dst"], "Dock")
            need_pct = (to_pick + carry + back) * DRAIN_PCT_PER_S
            if r["batt"] - need_pct < MIN_RESERVE_PCT:
                continue
            eta = to_pick + carry
            if best is None or eta < best[0]:
                best = (eta, rid, to_pick, carry, need_pct)
        if best is None:
            plan.append((task["id"], None, None, "deferred (no eligible robot)"))
            continue
        eta, rid, to_pick, carry, need_pct = best
        r = robots[rid]
        r["at"] = task["dst"]
        r["batt"] -= (to_pick + carry) * DRAIN_PCT_PER_S
        plan.append((task["id"], rid, eta, f"pickup {to_pick:.0f}s + carry {carry:.0f}s"))
    return plan

def fleet_size(tasks_per_hour, cycle_minutes, target_util):
    offered = tasks_per_hour * cycle_minutes / 60.0
    return offered, math.ceil(offered / target_util)

if __name__ == "__main__":
    for tid, rid, eta, note in dispatch(tasks, robots):
        print(f"{tid} -> {rid}  ETA={eta if eta is None else round(eta)}s  ({note})")
    print({k: (v["at"], round(v["batt"], 1)) for k, v in robots.items()})
    offered, n = fleet_size(40, 12, 0.7)
    print(f"offered load={offered:.1f} robots, fleet size={n}")
```

**Output**

```text
T1 -> R2  ETA=55s  (pickup 0s + carry 55s)
T2 -> R1  ETA=185s  (pickup 0s + carry 185s)
T3 -> R3  ETA=200s  (pickup 0s + carry 200s)
T4 -> R1  ETA=390s  (pickup 195s + carry 195s)
{'R1': ('Ward3A', 82.7), 'R2': ('Pharmacy', 29.8), 'R3': ('Ward3B', 94.2)}
offered load=8.0 robots, fleet size=12
```

The STAT task (T1) is served first, even by the lower-battery robot, because battery feasibility is checked against the full task including the return leg. The greedy dispatcher is sequential, so later tasks use the updated robot positions. The elevator wait is modeled only when boarding. A real system would model car availability, time-varying demand, and traffic conflicts.

### Payload Handling, Security, and Chain of Custody

- **Authentication**: badge, PIN, or integration with the hospital identity system, with role-based rules (for example only licensed staff can open a controlled-substance drawer).
- **Tamper evidence**: locks, door sensors, and logs of every open and close event with user identity and timestamp.
- **Specimen integrity**: vibration, shock, orientation, temperature, and elapsed-time limits. Some specimens have maximum transport times, so dispatch should treat these as deadlines.
- **Controlled and hazardous materials**: additional handling rules for controlled substances, cytotoxic drugs, and biohazard waste. [Unverified] Requirements differ by jurisdiction and institution.
- **Clean and soiled separation**: dedicated robots or bins for each flow, with documented cleaning between uses.
- **Cleanability**: smooth, sealed, wipe-down surfaces and materials compatible with hospital disinfectants.

### Disinfection Robots

UV-C disinfection robots emit germicidal ultraviolet light (commonly around 254 nm for mercury lamps, or broadband pulsed xenon) while stationary or moving in an unoccupied room.

**Dose.** The delivered UV dose is irradiance multiplied by exposure time:

$$D = I\,t$$

With units of $\text{mJ/cm}^2$ for dose and $\text{mW/cm}^2$ for irradiance. For an idealized point source with radiated UV-C power $P$, irradiance falls with the square of distance $r$:

$$I \approx \frac{P}{4\pi r^2}$$

Example: $P = 20\text{ W}$ at $r = 1\text{ m}$ gives $I \approx 1.59\text{ W/m}^2 = 0.159\text{ mW/cm}^2$. A target dose of $40\text{ mJ/cm}^2$ would then need about $t \approx 251\text{ s}$. Real sources are extended, rooms have shadowed surfaces, and reflectivity varies, so practical protocols rely on manufacturer-validated cycles and dosimetry or indicator measurements. The required dose varies by organism and surface, and published effectiveness evidence varies. [Unverified] Clinical infection-reduction outcomes depend on the study and setting.

**Safety.** UV-C can injure skin and eyes. Typical safeguards are occupancy detection (motion and camera or radar), door interlocks or warning signage, immediate shutoff on detected presence, and compliance with photobiological safety standards such as IEC 62471. Materials such as plastics and fabrics can degrade under repeated UV exposure.

### Telepresence and Patient-Facing Robots

- **Telepresence robots** combine a video endpoint with a mobile base, letting specialists and family members join a bedside remotely. Key technical issues are latency, video and audio quality, stable low-speed driving in corridors, secure encrypted communication, and privacy rules for recording.
- **Guidance and companion robots** need speech, clear displays, and accessible interaction for elderly, pediatric, and disabled users. User acceptance and appropriate expectations matter as much as technical capability.
- **Mobile manipulators** for clinical support tasks (fetching supplies, delivering items, opening doors and drawers) add perception and manipulation challenges, such as handling varied objects safely near people. [Unverified] Capabilities in live hospital settings often remain narrower than in demonstrations.
- **Patient-transport and lifting robots** involve physical human contact and carry the highest safety burden. Most are pilots or specialized systems, and they fall under personal-care or medical-device requirements.

### Safety, Regulation, and Security

Applicable frameworks depend on the robot type, intended use, and jurisdiction. Commonly relevant ones:

| Area | Examples of Relevant Standards or Regimes | Notes |
| --- | --- | --- |
| Mobile robot safety | ISO 3691-4 (driverless industrial trucks), ISO 13849 (control system safety) | Often applied to tugs and heavy platforms |
| Personal care robots | ISO 13482 | Relevant for robots in close physical contact with people |
| Electromedical equipment | IEC 60601-1, IEC 60601-1-2 (EMC) | Applies if the robot is medical electrical equipment or is used with it |
| Medical device software | IEC 62304 | Applies where the robot or function is a regulated medical device |
| Photobiological safety | IEC 62471 | UV-C and other optical emitters |
| Cybersecurity | Regulator guidance and hospital IT policy | Network segmentation, signed updates, access control |
| Privacy | HIPAA (US), GDPR (EU), and local rules | Cameras, audio, and any patient data exchanged |

[Unverified] Which of these actually apply to a given robot is a regulatory determination that depends on the manufacturer's intended-use claims and the jurisdiction, so this table is a starting point for discussion with regulatory and compliance specialists.

Practical safety measures:

- Safety-rated emergency stops (on the robot and through a staff-accessible wireless path) and bumpers.
- A safety controller independent of the navigation software that enforces speed limits and protective stops.
- Conservative behavior near vulnerable users (reduced speed, larger clearances, stopping rather than squeezing through).
- Fire-alarm integration and defined emergency behavior.
- Electromagnetic compatibility with medical equipment, plus wireless coexistence testing.

Security measures:

- Segmented network (separate VLAN or equivalent) with least-privilege access to clinical systems.
- Mutual TLS or equivalent between robots, fleet manager, and integrations, plus signed firmware and updates.
- Logging, vulnerability management, and a software bill of materials.
- Secure handling of any camera or audio data, including retention limits.

### Human Factors and Deployment Practice

- **Staff acceptance**: involve nurses, porters, pharmacists, and facilities staff early, because adoption determines whether a robot is used or ignored.
- **Legible behavior**: lights, sounds, and predictable movement that communicate intent (turning, stopping, waiting).
- **Escalation paths**: a clear way for staff to send a stuck robot to a safe location, cancel a task, or summon support.
- **Quiet and sensitive zones**: lower volume, slower speeds, and scheduled restrictions.
- **Change management**: train staff, define etiquette (do not block the robot, do not use it as a cart), and set policies for lost, damaged, or contaminated payloads.
- **Phased rollout**: start with low-risk flows (linen, meals, waste, supplies), prove reliability, then expand to medications and specimens.

### Performance Metrics

| Metric | Definition | Typical Use |
| --- | --- | --- |
| On-time delivery rate | Share of tasks delivered within the target window | Service level, especially for STAT tasks |
| Mean and 95th-percentile delivery time | Request-to-handover time | Finds slow routes and elevator bottlenecks |
| Fleet utilization | Share of time robots are productively working | Sizing and cost |
| Interventions per 100 operating hours | Human rescues or resets | Reliability and staff burden |
| Elevator wait and failure rate | Delay and failure of elevator interactions | Integration quality |
| Authentication failure and custody exceptions | Failed or bypassed handovers | Security and compliance |
| Safety events and near-misses | Collisions, contacts, protective stops | Safety case monitoring |
| Return on investment | Net annual benefit relative to total cost | Business case |

A simple payback calculation uses $\text{payback (years)} = \frac{C_{capital}}{B_{annual} - C_{operating}}$, where $B_{annual}$ is the annual value of saved labor and avoided delays, and $C_{operating}$ is maintenance, licensing, and support. Benefits are sensitive to how much staff time is actually redirected, not just theoretically saved.

### Challenges and Limitations

- **Elevator and door dependence**: a single failing integration can stall a whole flow.
- **Crowded, unpredictable corridors**: beds, equipment, and visitors create frequent blockages that require patient, conservative behavior.
- **Changing layouts**: construction and temporary equipment invalidate maps.
- **Connectivity gaps**: elevators and shielded areas require robust offline behavior.
- **Validation burden**: proving safety and reliability near vulnerable people is slow, and regulatory paths can be unclear.
- **Interoperability**: multiple vendors, legacy building systems, and hospital IT policies complicate integration.
- **Economics**: high upfront cost, ongoing support, and benefits that depend on staff workflow change.
- **Trust and acceptance**: one visible failure can reduce staff confidence.

### Design Checklist

1. Map the intended flows (what moves, from where to where, how often, with what urgency) and quantify demand, peak load, and deadlines.
2. Survey the building: elevators, doors, corridors, thresholds, Wi-Fi coverage, and restricted zones.
3. Decide integration depth (elevator and door control, clinical system interfaces) before choosing robots.
4. Define payload requirements (authentication, temperature, cleanability, chain of custody).
5. Set the safety case: speed and stopping distance limits, emergency behavior, and regulatory classification.
6. Design the fleet layer: priority model, allocation method, traffic rules, charging strategy, and fleet size.
7. Plan for degraded operation: elevator failure, network loss, blocked corridors, and low battery.
8. Design security and privacy controls, including data retention for cameras and logs.
9. Roll out in phases with staff training, escalation procedures, and clear metrics.
10. Review metrics and incidents regularly, then retune speeds, routes, and staffing processes.

**Key Points**

- Hospital logistics robots succeed or fail on integration (elevators, doors, clinical systems), human-aware behavior, and fleet operations, not only on navigation.
- Safe speed is bounded by stopping distance: $d_{stop} = v\,t_r + \frac{v^2}{2a}$.
- Fleet size follows from offered load and target utilization: $N = \lceil \lambda T_c / \rho_{target} \rceil$, refined with simulation or queueing models.
- Payload design (authentication, tamper evidence, clean and soiled separation) is as important as mobility.
- UV-C disinfection depends on dose ($D = I\,t$) and geometry, and needs strict occupancy safeguards.
- Regulatory classification and cybersecurity obligations depend on intended use and jurisdiction, and should be settled early.

**Conclusion**

Healthcare and hospital logistics robots apply standard AMR technology (localization, planning, obstacle avoidance, fleet orchestration) under unusually demanding conditions: shared spaces with vulnerable people, strict infection control, life-safety building systems, and regulated data. The best results come from treating the deployment as a socio-technical system in which building integration, staff workflow, safety, and security are designed together with the robot itself.

**Related Topics**

- Multi-robot path planning and conflict-based search
- Elevator and door integration for mobile robots
- Human-aware and socially compliant navigation
- Open-RMF and multi-vendor fleet interoperability
- HL7 and FHIR integration for robotics
- Functional safety for mobile robots (ISO 13849, ISO 3691-4, ISO 13482)
- Medical-device software and cybersecurity (IEC 62304 and regulator guidance)
- UV-C disinfection systems and photobiological safety
- Mobile manipulation for clinical support tasks
- Telepresence system design and privacy
- Discrete-event simulation for fleet sizing
- Warehouse and pharmacy automation in hospitals