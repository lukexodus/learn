## Cleaning and Facility Service Robots


### Scope and Motivation

Cleaning and facility service robots are Autonomous Mobile Robots (AMRs) that perform recurring building-maintenance and site-service tasks: vacuuming, scrubbing, mopping, window and facade cleaning, solar-panel cleaning, pool cleaning, lawn mowing, security patrol, inventory scanning, and light delivery. They are among the largest commercial AMR categories by unit volume, driven largely by consumer robot vacuums and a growing commercial floor-scrubber segment.

What makes the domain distinctive:

- **Area coverage, not point-to-point navigation**: success is measured by the fraction of a surface serviced, with minimal redundancy.
- **Repetitive, scheduled work**: the same map is revisited daily, so map persistence, consumable management, and reporting matter.
- **Cost sensitivity**: consumer robots must hit low bill-of-materials targets, which constrains sensing and compute. Commercial robots trade cost against uptime and labor savings.
- **Co-working with people**: robots operate in offices, airports, hospitals, retail stores, warehouses, and homes, sometimes during business hours.
- **Consumable and maintenance loops**: water, detergent, filters, brushes, squeegees, bags, and batteries define the operational workflow.

**Key Points**

- Coverage path planning, cleaning-subsystem design, and docking/consumable logistics are the core technical differentiators from other AMRs.
- Consumer products emphasize low cost, cliff safety, and home mapping. Commercial products emphasize throughput (m²/h), route repeatability, fleet management, and proof-of-clean reporting.
- Safety centers on slip hazards (wet floors), falls (stairs), pinch and entanglement (brushes), battery safety, and behavior around people and pets.
- Facility service robots extend the same autonomy stack to security, inventory, delivery, and outdoor maintenance.

### Robot Categories

| Category | Typical Environment | Core Function | Key Technical Features |
| --- | --- | --- | --- |
| Consumer robot vacuums and mops | Homes | Dry vacuuming, light wet mopping | LiDAR or camera SLAM, cliff sensors, auto-dock, sometimes self-emptying or self-washing bases |
| Commercial floor scrubbers | Retail, airports, warehouses, hospitals | Wet scrubbing and drying of large hard floors | Brushes, solution and recovery tanks, squeegee, teach-and-repeat or map-based coverage, fleet software |
| Commercial vacuums and sweepers | Offices, hotels, malls | Carpet and hard-floor vacuuming, sweeping | Higher suction, larger dust bins, elevator integration |
| Disinfection robots | Hospitals, transit, schools | UV-C exposure or sprayed disinfectant | Occupancy interlocks, dose planning |
| Window and facade robots | Buildings | Glass and facade cleaning | Suction or cable-suspended platforms, edge sensing, fall protection |
| Solar-panel cleaning robots | Solar farms | Dust and soiling removal | Rail-guided or free-moving, often waterless brushes, night operation |
| Pool cleaning robots | Residential and commercial pools | Floor, wall, and waterline cleaning | Underwater navigation via gyro and sensors, filtration |
| Robotic lawn mowers | Residential and commercial grounds | Mowing | Boundary wire or GNSS/vision boundary, blade safety |
| Security patrol robots | Campuses, parking lots, facilities | Patrol, anomaly detection | Cameras, thermal, alerting, remote monitoring |
| Inventory and shelf-scanning robots | Retail | Shelf-image capture | Cameras, barcode or product recognition, planogram comparison |
| Hotel and building delivery robots | Hotels, offices | Item delivery | Elevator integration, compartments |

Commercial examples include scrubber robots from major floor-care manufacturers, autonomy kits that retrofit manual scrubbers, consumer vacuum brands, solar-cleaning and window-cleaning specialists, and security-patrol vendors. [Unverified] Company names, product lines, ownership, and availability change quickly, so verify current offerings before depending on any specific product.

### Operating Environments and Requirements

| Factor | Consumer Home | Commercial Facility |
| --- | --- | --- |
| Area | Tens of m² per room | Hundreds to tens of thousands of m² |
| Obstacles | Cables, socks, toys, pet waste, furniture legs | Pallets, carts, wet-floor signs, customers, displays |
| Floor types | Hardwood, tile, carpet, rugs | Polished concrete, VCT, tile, terrazzo, carpet |
| Users | Untrained residents | Janitorial staff plus the general public |
| Operation | Scheduled or on-demand, mostly unattended | Night shift or off-peak, sometimes during business hours |
| Connectivity | Home Wi-Fi, cloud app | Managed Wi-Fi or cellular, enterprise fleet portal |
| Reliability expectation | "Usually works" | Measured uptime and cleaning-hour commitments |
| Regulation | Product safety, radio, privacy | Product safety, workplace safety, facility rules |

### System Architecture

```mermaid
flowchart TD
    subgraph SENS["Sensing"]
        LIDAR["LiDAR or ToF"]
        CAM["Camera or depth sensor"]
        CLIFF["Cliff and floor sensors"]
        BUMP["Bumpers and wheel-drop switches"]
        IMU["IMU and wheel odometry"]
        DIRT["Dirt and surface sensors"]
    end
    subgraph AUTO["Autonomy"]
        SLAM["SLAM and relocalization"]
        MAP["Persistent semantic map and no-go zones"]
        COV["Coverage planner"]
        NAV["Local planner and obstacle avoidance"]
        SAFE["Safety supervisor"]
    end
    subgraph CLEAN["Cleaning Subsystem"]
        BRUSH["Brush, mop, or squeegee"]
        VAC["Vacuum or suction"]
        LIQ["Solution and recovery tanks"]
        CONS["Consumable monitoring"]
    end
    subgraph POWER["Power and Service"]
        BATT["Battery and BMS"]
        DOCK["Dock, charge, empty, refill"]
    end
    subgraph CLOUD["Fleet and Cloud"]
        SCHED["Scheduling and zones"]
        REPORT["Reports and coverage proof"]
        OTA["Remote monitoring and updates"]
    end
    LIDAR --> SLAM
    CAM --> SLAM
    IMU --> SLAM
    SLAM --> MAP --> COV --> NAV
    CLIFF --> SAFE
    BUMP --> SAFE
    CAM --> NAV
    LIDAR --> NAV
    DIRT --> COV
    NAV --> SAFE
    SAFE --> BRUSH
    SAFE --> VAC
    COV --> LIQ
    CONS --> DOCK
    BATT --> DOCK
    SCHED --> COV
    SAFE --> REPORT
    OTA --> MAP
```

### Sensing and Perception

| Sensor | Role | Typical Limitation |
| --- | --- | --- |
| 2D LiDAR | Mapping, localization, obstacle detection | Misses low or thin obstacles below the scan plane, reflective or glass surfaces |
| Time-of-flight (ToF) and structured-light depth | Low-obstacle detection, close-range mapping | Sunlight, dark or transparent surfaces |
| Cameras (visual SLAM, obstacle recognition) | Localization and recognition of cables, socks, pet waste | Low light, privacy concerns in homes, compute load |
| IR cliff sensors | Detect stairs and drop-offs | Very dark or light-absorbing floors can be misread as a cliff, and some surfaces can hide a real drop |
| Bumpers and contact switches | Last-resort collision sensing | Only trigger after contact |
| Wheel-drop and wheel-current sensors | Lift and stuck detection, carpet detection | Indirect inference |
| IMU and encoders | Odometry, tilt, slip | Drift and slip on wet floors |
| Acoustic or optical dirt sensors | Adaptive re-cleaning | Coarse estimate of dirt level |
| Ultrasonic and radar (some platforms) | Glass and mirror detection, presence sensing | Low resolution |

Practical perception challenges:

- **Glass walls and mirrors**: LiDAR and cameras can mislead, so systems add cliff-style or contact cues, virtual walls, or semantic restrictions.
- **Dynamic obstacles**: people, carts, wet-floor signs, and pets require predictable slow-down and avoidance behaviors.
- **Low-lying hazards**: cables, pet waste, and small objects motivate learned obstacle recognition in consumer products.
- **Wet or reflective floors**: reflections produce spurious depth readings and wheel slip corrupts odometry.

### Mapping, Localization, and Semantic Maps

Typical approaches:

- **LiDAR SLAM** (scan matching, pose-graph optimization) for consistent 2D maps in homes and facilities.
- **Visual SLAM** (ceiling or forward-facing camera) on cost-constrained consumer platforms.
- **Teach-and-repeat** on commercial scrubbers: an operator drives a cleaning route once, and the robot repeats it. This gives predictable coverage and simple operator training, but is less adaptive than full-area planning. [Unverified] Many commercial platforms offer both route-based and zone-based modes.
- **Relocalization** after being picked up, carried, or restarted, using the stored map.

The persistent map usually carries semantic layers:

- Rooms or zones with names and cleaning schedules.
- **No-go zones and virtual walls**.
- **Speed and brush-mode zones** (for example carpet versus tile).
- **Docking and service points** (charger, water fill, waste dump).
- Multi-floor maps with elevator transitions in large buildings.

### Coverage Path Planning

#### Coverage Patterns

| Strategy | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Boustrophedon (serpentine) | Parallel back-and-forth strips | Simple, low redundancy in open areas | Many turns in cluttered spaces |
| Boustrophedon cellular decomposition | Split the free space into cells, each covered by strips | Handles obstacles systematically | Needs cell ordering and transitions |
| Spanning-tree coverage | Cover a coarse grid along a spanning tree | Guarantees complete coverage in cell space | Tends toward winding paths |
| Spiral | Inward or outward spiral | Good for open rooms | Poor around obstacles |
| Wall and edge following | Follow boundaries | Cleans edges and corners | Redundant if used alone |
| Random or reactive bounce | Bump-and-turn | No map needed | Inefficient and uneven, mostly legacy |

A typical commercial plan combines a perimeter pass (edges) with serpentine strips inside each cell, then visits cells in an order that minimizes transit.

#### Coverage Metrics and Equations

For working width $w$, overlap fraction $o$, and speed $v$:

$$s = w\,(1 - o)\qquad C_{th} = v\,w\qquad C_{eff} = v\,w\,\eta$$

where $s$ is strip spacing, $C_{th}$ is theoretical coverage rate, $C_{eff}$ is effective coverage rate, and $\eta$ is path efficiency (productive cleaning time divided by total time, accounting for turns, detours, transit, and pauses).

Total mission time, where $L$ is total path length and $n_{turns}$ is the number of turns with mean turn time $t_{turn}$:

$$T = \frac{L}{v} + n_{turns}\,t_{turn}$$

Completeness and redundancy:

$$\text{coverage} = \frac{|\text{cleaned cells}|}{|\text{free cells}|}\qquad \text{redundancy} = \frac{\text{revisited cells}}{|\text{free cells}|}$$

Example: $v = 0.6\text{ m/s}$, $w = 0.5\text{ m}$, $\eta = 0.7$ gives $C_{th} = 0.3\text{ m}^2/\text{s} = 1080\text{ m}^2/\text{h}$ and $C_{eff} \approx 756\text{ m}^2/\text{h}$. A $1000\text{ m}^2$ area then takes about $1.32\text{ h}$.

### Cleaning Subsystem Engineering

#### Wet Scrubbing

A commercial scrubber typically combines a solution tank, a dosing pump, one or more rotating brushes or pads, a squeegee, a vacuum motor, and a recovery tank. Key design trade-offs:

- **Solution rate** versus cleaning quality and floor drying. Too little leaves floors dirty, and too much overwhelms the squeegee.
- **Brush pressure** versus floor and brush wear, and motor load.
- **Squeegee geometry** and vacuum level to leave the floor dry enough to be safe.
- **Tank sizes** versus machine mass, maneuverability, and refill interval.

Tank range follows from the solution consumption per meter. With flow rate $q$ (L/min) and speed $v$ (m/min):

$$q_d = \frac{q}{v}\qquad d_{tank} = \frac{V_{tank}}{q_d}$$

Example: $V_{tank} = 12\text{ L}$, $q = 0.3\text{ L/min}$, $v = 36\text{ m/min}$ ($0.6\text{ m/s}$) gives $q_d \approx 0.0083\text{ L/m}$ and $d_{tank} = 1440\text{ m}$, which is about $720\text{ m}^2$ at $w = 0.5\text{ m}$, ignoring overlap. The recovery tank may fill first, so the planner should track whichever tank limits the mission.

#### Vacuuming

Vacuum robots trade suction power (air watts), brush-roll design, and filtration against battery draw and noise. Carpet detection (for example from brush or wheel motor current) lets the robot raise suction on carpet and lower it on hard floors to save energy.

#### Effectiveness

A simple pick-up efficiency measure is:

$$\eta_{pickup} = \frac{m_{collected}}{m_{applied}} \times 100\%$$

Standardized test methods exist for household robotic vacuum cleaning performance, and commercial users often rely on productivity figures and site audits instead. [Unverified] Specific standard numbers and their current editions should be checked for the target market.

### Energy, Docking, and Service Logistics

**Runtime.** Average power is the sum of the drive, brush or pad, vacuum or pump, and compute loads:

$$P_{avg} = P_{drive} + P_{brush} + P_{vac} + P_{compute}$$

and runtime follows from usable battery energy:

$$t_{run} \approx \frac{E_{batt}\,\eta_{usable}}{P_{avg}}$$

Example: $E_{batt} = 1.2\text{ kWh}$, $\eta_{usable} = 0.8$, $P_{avg} = 300\text{ W}$ gives $t_{run} = 3.2\text{ h}$. Actual draw varies with floor type, mode, and load.

**Docking and service.** Consumer docks often charge, empty the bin, and sometimes wash and dry the mop. Commercial scrubbers typically require a service station for charging, water fill, and waste dump, though some use automated fill and drain stations. The mission planner must:

- Return to charge with enough reserve to reach the dock, including transit through crowded areas.
- Split a large job into sessions, and resume at the interrupted point after servicing.
- Track consumables (tank levels, bin fill, brush and filter wear) and schedule maintenance alerts.
- Handle charging contention when multiple robots share docks.

```mermaid
stateDiagram-v2
    [*] --> Docked
    Docked --> Cleaning: "Scheduled start or user command"
    Cleaning --> Returning: "Low battery, full tank, or job complete"
    Cleaning --> Paused: "Person, obstacle, or sensor fault"
    Paused --> Cleaning: "Path clear"
    Paused --> Assist: "Blocked beyond timeout"
    Assist --> Cleaning: "Operator clears and resumes"
    Returning --> Servicing: "Reached service station"
    Servicing --> Cleaning: "Job unfinished, resume"
    Servicing --> Docked: "Job complete"
    Cleaning --> SafeStop: "Cliff, e-stop, or critical fault"
    Paused --> SafeStop: "Critical fault"
    SafeStop --> Docked: "Manual reset"
```

(svg_diagram) of a serpentine coverage pattern around obstacles:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 330" role="img" aria-label="Serpentine coverage with obstacle detour (svg_diagram)">
<rect x="0" y="0" width="520" height="330" fill="#ffffff" />
<text x="260" y="24" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Serpentine Coverage with Obstacle Detour (svg_diagram)</text>
<rect x="40" y="45" width="440" height="245" fill="#f2f6fa" stroke="#34495e" stroke-width="2" />
<rect x="200" y="148" width="80" height="44" fill="#b9c4cf" stroke="#5d6d7e" stroke-width="1.5" />
<text x="240" y="174" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Desk</text>
<circle cx="370" cy="187" r="12" fill="#b9c4cf" stroke="#5d6d7e" stroke-width="1.5" />
<text x="370" y="168" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#222222">Pillar</text>
<polyline points="60,75 460,75 460,120 60,120 60,165 185,165 185,140 290,140 290,165 460,165 460,210 60,210 60,255 460,255" fill="none" stroke="#1f77b4" stroke-width="3" stroke-linejoin="round" />
<rect x="44" y="49" width="22" height="22" fill="#2ca02c" stroke="#1b6e1b" stroke-width="1.5" />
<text x="55" y="64" font-family="sans-serif" font-size="9" text-anchor="middle" fill="#ffffff">D</text>
<circle cx="60" cy="75" r="4" fill="#d62728" />
<text x="260" y="312" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">D = dock and start. Blue = cleaning path. Path detours above the desk and continues the strip.</text>
<text x="260" y="278" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#555555">Strip spacing s = w(1 - o)</text>
</svg>

**Example**

The following Python program builds a serpentine coverage route on a small occupancy grid with obstacles, links strips using breadth-first-search detours, and estimates distance, turns, redundancy, time, and solution consumption.

```python
from collections import deque
import math

LAYOUT = [
    "............",
    "..##........",
    "..##....#...",
    "........#...",
    "............",
    ".....###....",
    ".....###....",
    "............",
]
CELL_M = 0.6          # cell edge = cleaning width (m)
SPEED = 0.5           # m/s
TURN_S = 2.0          # seconds per 90-degree heading change
TANK_L = 6.0
USE_L_PER_M = 0.05

grid = [list(r) for r in LAYOUT]
H, W = len(grid), len(grid[0])
free = {(r, c) for r in range(H) for c in range(W) if grid[r][c] == "."}

def neighbors(p):
    r, c = p
    for dr, dc in ((0, 1), (1, 0), (0, -1), (-1, 0)):
        q = (r + dr, c + dc)
        if q in free:
            yield q

def bfs_path(src, dst):
    prev = {src: None}
    dq = deque([src])
    while dq:
        u = dq.popleft()
        if u == dst:
            break
        for v in neighbors(u):
            if v not in prev:
                prev[v] = u
                dq.append(v)
    path, u = [], dst
    while u is not None:
        path.append(u)
        u = prev[u]
    return path[::-1]

def serpentine_order():
    order = []
    for r in range(H):
        cols = range(W) if r % 2 == 0 else range(W - 1, -1, -1)
        order += [(r, c) for c in cols if (r, c) in free]
    return order

def plan(start=(0, 0)):
    targets = serpentine_order()
    route = [start]
    cleaned = {start}
    for t in targets:
        if t in cleaned:
            continue
        seg = bfs_path(route[-1], t)
        for p in seg[1:]:
            route.append(p)
            cleaned.add(p)
    return route, cleaned

def count_turns(route):
    turns, prev = 0, None
    for a, b in zip(route, route[1:]):
        d = (b[0] - a[0], b[1] - a[1])
        if prev is not None and d != prev:
            turns += 1
        prev = d
    return turns

if __name__ == "__main__":
    route, cleaned = plan()
    steps = len(route) - 1
    dist = steps * CELL_M
    turns = count_turns(route)
    visits = {}
    for p in route:
        visits[p] = visits.get(p, 0) + 1
    revisits = sum(v - 1 for v in visits.values())
    t_s = dist / SPEED + turns * TURN_S
    area = len(free) * CELL_M**2
    eff = len(free) / (steps + 1)
    print(f"free cells={len(free)} area={area:.1f} m2 coverage={len(cleaned)/len(free):.0%}")
    print(f"steps={steps} distance={dist:.1f} m turns={turns} revisits={revisits}")
    print(f"path efficiency={eff:.3f} est. time={t_s:.0f} s")
    print(f"solution used={dist*USE_L_PER_M:.2f} L of {TANK_L} L tank -> refills={math.floor(dist*USE_L_PER_M/TANK_L)}")
```

**Output**

```text
free cells=84 area=30.2 m2 coverage=100%
steps=107 distance=64.2 m turns=38 revisits=24
path efficiency=0.778 est. time=204 s
solution used=3.21 L of 6.0 L tank -> refills=0
```

The serpentine order leaves strips broken by obstacles, so the planner detours through already-cleaned cells to reach the next uncleaned cell. That produces 24 revisits and a path efficiency of about 0.78 on this small cluttered layout. Production planners reduce this with cell decomposition, better strip ordering, and orientation selection. This grid model also ignores robot footprint, curvature limits, brush overhang, and edge cleaning.

### Fleet Management and Facility Integration

Commercial deployments rely on fleet software for:

- **Scheduling**: assign zones and times (for example after closing), and handle shift changes.
- **Monitoring**: live status, location, battery, tank levels, alarms, and stuck or blocked events.
- **Proof of clean**: coverage maps, run duration, area cleaned, and exception reports for facility managers or contractors.
- **Remote assistance**: staff or vendor support can view sensor data, clear faults, or re-route.
- **Elevators and doors**: integration for multi-floor buildings, using the same patterns as other indoor AMRs.
- **Multi-robot coordination**: zone partitioning so robots do not overlap or block each other, plus shared docks.
- **Updates and configuration**: over-the-air firmware, map, and policy updates with rollback.

Useful operational data flows both ways: the fleet sends schedules and zone rules, and robots send run logs, faults, consumable state, and sampled sensor data for diagnostics.

### Other Facility Service Robots

- **Security patrol**: scheduled routes with cameras, thermal sensing, license-plate or anomaly detection, and alerting. The key issues are false-alarm rates, privacy, and handling of interactions with the public. [Unverified] Legal limits on recording and on the use of force or deterrence vary by jurisdiction.
- **Inventory scanning**: shelf-imaging runs that compare shelves against planograms and feed restocking systems. The hard parts are consistent imaging, product recognition at scale, and aisle congestion.
- **Hotel and building delivery**: compartment robots using elevator integration, similar in architecture to hospital logistics robots.
- **Window and facade cleaning**: suspended or crawling platforms that require fall protection, edge detection, and wind limits.
- **Solar-panel cleaning**: rail-guided or carrier-based robots, often waterless or night-time, tuned to soiling rates and panel geometry.
- **Lawn mowing and grounds care**: boundary definition (wire, GNSS, or vision), rain and slope handling, and blade safety.
- **Pool cleaning**: underwater navigation using gyro, wall detection, and pattern-based coverage.

### Safety, Standards, and Compliance

| Hazard | Mitigation |
| --- | --- |
| Wet-floor slips | Squeegee and vacuum performance targets, floor-dryness checks, wet-floor signaling, restricted operating hours |
| Falls down stairs | Redundant cliff sensing, conservative behavior near unknown drops, physical edge protection in some sites |
| Collisions with people | Speed limits, bumpers, safety-rated scanning on larger machines, audible and visual signaling |
| Brush and pad entanglement and pinching | Guards, overload detection, automatic stop on jam |
| Battery hazards | Battery management system, certified cells, thermal protection, safe charging |
| Chemical handling | Closed-loop dosing, compatible materials, safe refill procedures |
| UV exposure (disinfection robots) | Occupancy detection and shutoff, interlocks, signage |
| Privacy (cameras in homes and offices) | On-device processing where possible, data minimization, clear consent and retention policies |
| Cybersecurity | Signed updates, authenticated cloud links, network segmentation for facility deployments |

Relevant standards families often cited:

- Household and commercial appliance safety (the IEC 60335 series, including particular parts for vacuum cleaners and floor-treatment machines).
- UL 3300 for service, communication, information, education, and entertainment robots.
- ISO 13482 for personal-care robots and ISO 3691-4 for driverless industrial trucks (often relevant to larger commercial machines).
- Battery and transport safety (for example IEC 62133-2 and UN 38.3 testing for lithium batteries).
- Photobiological safety (IEC 62471) for UV-C devices.
- EMC and radio regulations for the target markets.

[Unverified] Which standards apply depends on product category, intended use, and market. Confirm the applicable set with a compliance laboratory or regulatory specialist.

### Performance Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Effective coverage rate (m²/h) | Area cleaned per unit time | Productivity and labor comparison |
| Coverage completeness | Share of target area actually serviced | Quality and proof of clean |
| Redundancy or overlap ratio | Share of area passed more than once | Path efficiency |
| Autonomy ratio | Autonomous cleaning time over total mission time | Labor savings |
| Interventions per 100 operating hours | Human rescues, resets, or manual clears | Reliability |
| Mean time between failures | Average runtime between faults | Maintenance planning |
| Uptime or availability | Share of scheduled time the robot is ready | Service-level agreements |
| Cost per cleaned m² | Total cost of ownership divided by area | Business case |
| Near-miss and safety-event rate | Contacts, cliff events, protective stops | Safety monitoring |
| Customer or staff satisfaction | Survey and adoption indicators | Acceptance |

A simple payback estimate uses $\text{payback (years)} = \frac{C_{capital}}{B_{annual} - C_{operating}}$, where $B_{annual}$ is the annual value of labor redirected plus quality gains, and $C_{operating}$ covers service contracts, consumables, and software fees. The benefit depends on whether staff time is actually redeployed, not just theoretically freed.

### Challenges and Limitations

- **Cluttered, changing spaces**: chairs, carts, and temporary displays make maps stale and strips fragmented.
- **Edge and corner cleaning**: round brushes and footprints leave uncleaned edges that still need manual work.
- **Glass, mirrors, and dark floors**: sensing failures create unsafe or incomplete behavior.
- **Mixed floor types and soil types**: one cleaning setting rarely fits all surfaces.
- **Consumable logistics**: tank and bin limits and refill effort can erase the labor savings if not designed around.
- **Verification**: proving a floor is actually clean (versus covered) is difficult, so proof-of-clean is usually a coverage proxy.
- **Staff workflow**: operator training, route setup, and exception handling determine real-world utilization.
- **Cost and ROI**: upfront price, service contracts, and uneven site conditions vary widely.
- **Privacy and trust**: camera-equipped robots in homes, offices, and healthcare buildings raise data-governance concerns.

### Design Checklist

1. Define the job: area, floor types, cleaning mode, schedule, occupancy during operation, and required quality.
2. Choose the platform and sensing suite against the environment (glass, dark floors, low obstacles, crowds).
3. Choose the mapping approach: full-area SLAM with zones, teach-and-repeat routes, or both.
4. Select the coverage strategy (cell decomposition plus strips plus perimeter pass) and tune strip overlap and turning behavior.
5. Size the tanks, bin, and battery with the runtime and tank-range equations, and plan service stations and charge logistics.
6. Define safety behavior: speed limits, cliff redundancy, person detection, wet-floor policy, and emergency stop.
7. Design fleet operations: schedules, zones, elevator and door integration, remote assistance, and reporting.
8. Set data, privacy, and cybersecurity controls, including camera data handling and update security.
9. Validate across floors, lighting, clutter levels, and failure injections (sensor occlusion, network loss, stuck events).
10. Track metrics (coverage, interventions, uptime, cost per m²) and retune routes, schedules, and consumables after rollout.

**Key Points**

- Area coverage efficiency, $\eta$, governs productivity: $C_{eff} = v\,w\,\eta$, and obstacle-induced redundancy is the main loss.
- Consumable capacity (solution, recovery, bin, battery) often limits mission length more than navigation does.
- Commercial value depends on fleet management, reporting, and integration with building systems and staff workflow.
- Safety is dominated by slip, fall, entanglement, battery, and privacy concerns, and requires layered design.
- Standards and regulations depend on product type and market, and should be confirmed early.

**Conclusion**

Cleaning and facility service robots are area-coverage AMRs whose success depends on more than navigation: coverage planning around clutter, the cleaning subsystem itself, consumable and battery logistics, and dependable fleet operations. Consumer products optimize cost and simplicity, while commercial deployments optimize throughput, repeatability, and proof of performance. The same autonomy stack extends to security, inventory, delivery, and outdoor maintenance robots with different payloads and safety profiles.

**Related Topics**

- Coverage path planning algorithms (boustrophedon decomposition, spanning-tree coverage)
- SLAM for low-cost consumer robots (LiDAR and visual)
- Teach-and-repeat navigation
- Cliff detection and floor-type classification
- Battery management and charging strategies for mobile robots
- Fleet management and multi-robot zone allocation
- Elevator and door integration for indoor AMRs
- Functional and product safety (IEC 60335, UL 3300, ISO 13482)
- UV-C disinfection and photobiological safety
- Learned obstacle recognition for household clutter
- Privacy and cybersecurity for camera-equipped robots
- Solar-panel and facade cleaning robot design